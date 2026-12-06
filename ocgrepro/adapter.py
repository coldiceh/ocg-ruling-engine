"""ocgcore implementation of the engine adapter interface (docs/ENGINE_INTERFACE.md).

    session = OcgcoreSession(runtime, scenario)
    decision = session.legal_actions()   # next decision, or None when the duel ended
    session.apply(decision, choice)      # choice: "pass" or a list of option ids
    session.log()                        # engine-independent events
    session.state()                      # board snapshot
    session.version()

Everything leaving this module uses the question's player labels (P0/P1), not core indices.
Engine-specific rule knowledge lives here: which decisions may be declined (passable), how a
choice is encoded, which EFFECTYN prompts are activation offers.
"""
import struct
import time

from . import scenario as S
from .cards import TYPE_LINK, TYPE_MONSTER, TYPE_PENDULUM, TYPE_XYZ
from .core import Duel, EngineError
from .messages import (DECISION_MSGS, HINT_EVENT, HINT_SELECTMSG, LOC_NAME, MSG, PROCESSOR_END)

POS_LABEL = {0x1: "faceup_attack", 0x2: "facedown_attack", 0x4: "faceup_defense", 0x8: "facedown_defense",
             0x5: "faceup", 0xa: "facedown"}
REASONS = [(0x1, "destroy"), (0x2, "release"), (0x4, "temporary"), (0x8, "material"), (0x10, "summon"),
           (0x20, "battle"), (0x40, "effect"), (0x80, "cost"), (0x100, "adjust"), (0x200, "lost_target"),
           (0x400, "rule"), (0x800, "spsummon"), (0x1000, "dissummon"), (0x2000, "flip"), (0x4000, "discard"),
           (0x8000, "rdamage"), (0x10000, "rrecover"), (0x20000, "return"), (0x40000, "fusion"),
           (0x80000, "synchro"), (0x100000, "ritual"), (0x200000, "xyz"), (0x1000000, "replace"),
           (0x2000000, "draw"), (0x4000000, "redirect"), (0x8000000, "reveal"), (0x10000000, "link"),
           (0x40000000, "maintenance"), (0x80000000, "action")]
STATUS_DISABLED = 0x0001             # common.h; the core reports DISABLED | FORBIDDEN | PROC_COMPLETE (card::get_infos)
ACTIVATION_OFFER_DESCS = (0, 221)   # processor.cpp process_phase_event / process_point_event
# Battle timings. During the battle and damage steps the core sends no MSG_NEW_PHASE: a decision's "phase"
# is battle_start until the first battle command, battle_step from then on (see _decision). The timing
# within the battle step is taken from:
#   MSG_ATTACK -> attack_declaration: the attack declaration window (EVENT_ATTACK_ANNOUNCE point event,
#     processor.cpp process_battle_command case 8) has no HINT_EVENT of its own;
#   HINT_EVENT 24 ("战斗阶段中") precedes the second, free-chain window of the same attack (case 9),
#     still before the damage step, so it keeps attack_declaration;
#   HINT_EVENT 40-44 precede the damage step windows (process_damage_step).
# An effect that conducts damage calculation (Duel.CalculateDamage, processor.cpp process_damage_step)
# writes its own MSG_ATTACK and damage step inside a chain resolution: the surrounding timing is kept
# aside and restored when that damage step ends, instead of being replaced by attack_declaration.
# It is cleared by a new turn, a new phase, the end of a battle's damage step and every action choice
# (idle / battle command), which is never inside one of these windows. A setup step or a probe can name a
# timing in "at" to match only decisions taken at that timing.
TIMING_AT = {24: "attack_declaration", 40: "damage_step_start", 41: "before_damage_calc", 42: "damage_calc",
             43: "after_damage_calc", 44: "damage_step_end"}
DAMAGE_STEP_AT = frozenset(("damage_step_start", "before_damage_calc", "damage_calc", "after_damage_calc", "damage_step_end"))
ATTACK_DECLARATION_TIMING = {"id": None, "text": "攻击宣言时", "at": "attack_declaration"}
ON_FIELD = ("mzone", "szone")
STATE_ZONES = (("mzone", 0x04), ("szone", 0x08), ("hand", 0x02), ("grave", 0x10),
               ("removed", 0x20), ("extra", 0x40), ("deck", 0x01))
KIND_OF_MSG = {
    MSG["SELECT_IDLECMD"]: "idle", MSG["SELECT_BATTLECMD"]: "battle", MSG["SELECT_CHAIN"]: "chain",
    MSG["SELECT_EFFECTYN"]: "effect_yn", MSG["SELECT_YESNO"]: "yesno", MSG["SELECT_OPTION"]: "select_option",
    MSG["SELECT_CARD"]: "select_card", MSG["SELECT_TRIBUTE"]: "select_tribute",
    MSG["SELECT_UNSELECT_CARD"]: "select_unselect", MSG["SELECT_SUM"]: "select_sum",
    MSG["SELECT_PLACE"]: "select_place", MSG["SELECT_DISFIELD"]: "select_disfield",
    MSG["SELECT_POSITION"]: "select_position", MSG["SELECT_COUNTER"]: "select_counter",
    MSG["SORT_CARD"]: "sort_card", MSG["ANNOUNCE_RACE"]: "announce_race",
    MSG["ANNOUNCE_ATTRIB"]: "announce_attrib", MSG["ANNOUNCE_CARD"]: "announce_card",
    MSG["ANNOUNCE_NUMBER"]: "announce_number", MSG["ROCK_PAPER_SCISSORS"]: "rps",
}
IDLE_KEYS = {"summon": 0, "spsummon": 1, "repos": 2, "mset": 3, "sset": 4, "activate": 5}


class RetryError(Exception):
    """The core rejected the last response (MSG_RETRY)."""


class BudgetError(Exception):
    pass


def reason_names(r):
    return [n for bit, n in REASONS if r & bit]


class OcgcoreSession:
    engine_id = "ocgcore"

    def __init__(self, rt, scenario, max_process_calls=50000):
        S.validate(scenario, rt.db)
        self.rt = rt
        self.db = rt.db
        self.sc = scenario
        self.fp = scenario["first_player"]
        self.puzzle_lua = S.compile_lua(scenario, rt.db, rt.versions())
        self.max_process_calls = max_process_calls
        self.deadline = None           # time.monotonic() value after which the core is not advanced any more
        self.events = []
        self.pending = None
        self.ended = None
        self.decision_count = 0
        self.activation_depth = 0      # inside MSG_CHAINING .. MSG_CHAINED
        self.resolving_depth = 0       # inside MSG_CHAIN_SOLVING .. MSG_CHAIN_SOLVED
        self.chain_links = 0           # links on the chain not yet resolved (decision.chain_links)
        self.chain_end_at = None       # (turn, phase, battle timing) of the last MSG_CHAIN_END, until an action choice
        self.last_hint = None
        self.last_hint_at = None       # decision_count when last_hint arrived (a hint belongs to the next decision)
        self.timing = None             # current battle timing (see TIMING_AT)
        self.timing_stack = []         # timings set aside while an effect conducts its own damage calculation
        self.event_timing = []         # timing name ("at" value) current when each log event was recorded
        self.phase = None
        self.turn = 0
        self.turn_player = None
        self.duel = Duel(rt, S.seed_sequence(scenario.get("seed", S.DEFAULT_SEED)))
        self.duel.load_puzzle(self.puzzle_lua)
        self.duel.start(S.start_options(scenario))

    # ---- helpers -----------------------------------------------------------
    def L(self, core_player):
        return S.label_player(core_player, self.fp)

    def C(self, label):
        return S.core_player(label, self.fp)

    def name(self, code):
        return self.db.name(code)

    def desc_text(self, desc):
        if desc == 0:
            return None
        if desc < 0x10000 and desc in self.rt.strings.system:
            return self.rt.strings.system[desc]
        return self.db.effect_text(desc)

    def where(self, info):
        loc = LOC_NAME.get(info["l"] & 0x7f, info["l"])
        if info["l"] & 0x80:
            loc = "overlay"
        w = {"player": self.L(info["c"]), "location": loc, "seq": info["s"]}
        if loc in ON_FIELD and not (info["l"] & 0x80):
            w["position"] = POS_LABEL.get(info["ss"], info["ss"])
        return w

    def version(self):
        return self.rt.versions()

    def close(self):
        self.duel.end()

    # ---- running -------------------------------------------------------------
    def legal_actions(self):
        """Advance the core until the next decision. Returns the decision dict or None (duel over)."""
        if self.pending is not None:
            return self.pending
        while self.ended is None:
            if self.duel.process_calls >= self.max_process_calls:
                raise BudgetError(f"process() called {self.duel.process_calls} times")
            if self.deadline is not None and time.monotonic() >= self.deadline:
                raise BudgetError("time limit")
            flag, msgs = self.duel.process()
            errs = self.duel.lua_errors()
            if errs:
                raise EngineError("Lua error: " + " | ".join(errs))
            decision = None
            for m in msgs:
                if m["id"] == MSG["RETRY"]:
                    raise RetryError("engine rejected the last response")
                if m["id"] in DECISION_MSGS:
                    decision = self._decision(m)
                else:
                    self._event(m)
            if decision is not None:
                self.decision_count += 1
                decision["index"] = self.decision_count
                self.pending = decision
                return decision
            if flag == PROCESSOR_END:
                self.ended = self.ended or {"reason": "processor_end"}
        return None

    def apply(self, decision, choice):
        """choice: "pass" or list of option ids (see the decision's 'answer' spec)."""
        if self.pending is None or decision is not self.pending:
            raise EngineError("apply() without the current pending decision")
        resp = self._encode(decision, choice)
        self.pending = None
        if isinstance(resp, int):
            self.duel.respond_int(resp)
        else:
            self.duel.respond_bytes(resp)
        return resp

    def responses(self):
        return list(self.duel.responses)

    def log(self):
        return list(self.events)

    # ---- events --------------------------------------------------------------
    def _card(self, code, info=None):
        d = {"card": code, "name": self.name(code)}
        if info is not None:
            d.update(self.where(info))
        return d

    def _event(self, m):
        k = m["msg"]
        e = None
        if k == "NEW_TURN":
            self.timing, self.timing_stack = None, []
            self.turn += 1
            self.turn_player = self.L(m["player"])
            e = {"type": "turn", "turn": self.turn, "player": self.turn_player}
        elif k == "NEW_PHASE":
            self.timing, self.timing_stack = None, []
            self.phase = m["phase"]
            e = {"type": "phase", "phase": m["phase"]}
        elif k == "HINT":
            if m["type"] == HINT_EVENT:
                self.timing = {"id": m["data"], "text": self.desc_text(m["data"]), "at": TIMING_AT.get(m["data"])}
            if m["type"] in (HINT_SELECTMSG, HINT_EVENT):
                self.last_hint = {"player": self.L(m["player"]), "hint_type": m["type"], "id": m["data"],
                                  "text": self.desc_text(m["data"])}
                self.last_hint_at = self.decision_count
            return
        elif k == "DRAW":
            e = {"type": "draw", "player": self.L(m["player"]), "cards": [self._card(c) for c in m["codes"]]}
        elif k == "CHAINING":
            self.activation_depth += 1
            self.chain_links = m["link"]
            e = {"type": "chaining", "link": m["link"], "player": self.L(m["controller"]),
                 "desc": m["desc"], "desc_text": self.desc_text(m["desc"]), **self._card(m["code"], m["loc"])}
            e["activated_from"] = {"player": self.L(m["controller"]),
                                   "location": LOC_NAME.get(m["location"], m["location"]), "seq": m["sequence"]}
        elif k == "CHAINED":
            self.activation_depth = max(0, self.activation_depth - 1)
            e = {"type": "chained", "link": m["link"]}
        elif k == "CHAIN_SOLVING":
            self.resolving_depth += 1
            self.chain_links = max(0, m["link"] - 1)
            e = {"type": "chain_solving", "link": m["link"]}
        elif k == "CHAIN_SOLVED":
            self.resolving_depth = max(0, self.resolving_depth - 1)
            e = {"type": "chain_solved", "link": m["link"]}
        elif k in ("CHAIN_NEGATED", "CHAIN_DISABLED"):
            e = {"type": k.lower(), "link": m["link"]}
        elif k == "CHAIN_END":
            self.activation_depth = 0
            self.resolving_depth = 0
            self.chain_links = 0
            # while an effect conducts its own damage calculation the surrounding timing is set aside;
            # the chain belongs to that timing, which returns after the effect's damage step
            timing = self.timing_stack[0] if self.timing_stack else self.timing
            self.chain_end_at = (self.turn, self.phase, (timing or {}).get("at"))
            e = {"type": "chain_end"}
        elif k == "MOVE":
            e = {"type": "move", "card": m["code"], "name": self.name(m["code"]),
                 "from": self.where(m["from"]) if m["from"]["l"] else None,
                 "to": self.where(m["to"]) if m["to"]["l"] else None,
                 "reason": reason_names(m["reason"])}
        elif k in ("SUMMONING", "SPSUMMONING", "FLIPSUMMONING"):
            e = {"type": k.lower(), **self._card(m["code"], m["loc"])}
        elif k in ("SUMMONED", "SPSUMMONED", "FLIPSUMMONED", "ATTACK_DISABLED",
                   "DAMAGE_STEP_START", "DAMAGE_STEP_END"):
            e = {"type": k.lower()}
        elif k == "SET":
            e = {"type": "set", **self._card(m["code"], m["loc"])}
        elif k == "POS_CHANGE":
            e = {"type": "pos_change", **self._card(m["code"], {"c": m["c"], "l": m["l"], "s": m["s"], "ss": m["cur"]}),
                 "from_position": POS_LABEL.get(m["prev"], m["prev"])}
        elif k in ("DAMAGE", "RECOVER", "PAY_LPCOST"):
            e = {"type": {"DAMAGE": "damage", "RECOVER": "recover", "PAY_LPCOST": "pay_lp"}[k],
                 "player": self.L(m["player"]), "value": m["value"]}
        elif k == "LPUPDATE":
            e = {"type": "lp_set", "player": self.L(m["player"]), "value": m["value"]}
        elif k == "ATTACK":
            if self.resolving_depth > 0 or (self.timing or {}).get("at") in DAMAGE_STEP_AT:
                self.timing_stack.append(self.timing)      # an effect's own damage calculation
                self.timing = None
            else:
                self.timing = dict(ATTACK_DECLARATION_TIMING)
            e = {"type": "attack", "attacker": self.where(m["attacker"]),
                 "target": self.where(m["target"]) if m["target"]["l"] else None}
        elif k == "BATTLE":
            e = {"type": "battle", "attacker": self.where(m["attacker"]),
                 "attacker_atk": m["atk_a"], "target": self.where(m["target"]) if m["target"]["l"] else None,
                 "target_atk": m["atk_t"], "target_def": m["def_t"]}
        elif k == "MISSED_EFFECT":
            e = {"type": "missed_timing", **self._card(m["code"], m["loc"])}
        elif k == "BECOME_TARGET":
            e = {"type": "become_target", "cards": [self.where(i) for i in m["locs"]]}
        elif k in ("CARD_TARGET", "CANCEL_TARGET", "EQUIP"):
            e = {"type": k.lower(), "a": self.where(m["a"]), "b": self.where(m["b"])}
        elif k == "UNEQUIP":
            e = {"type": "unequip", "a": self.where(m["a"])}
        elif k in ("ADD_COUNTER", "REMOVE_COUNTER"):
            e = {"type": k.lower(), "counter_type": f"0x{m['counter_type']:x}", "count": m["count"],
                 "at": self.where({"c": m["c"], "l": m["l"], "s": m["s"], "ss": 0})}
        elif k in ("TOSS_COIN", "TOSS_DICE"):
            e = {"type": k.lower(), "player": self.L(m["player"]), "results": m["results"]}
        elif k == "WIN":
            self.ended = {"reason": "win", "winner": self.L(m["player"]) if m["player"] < 2 else None,
                          "win_type": m["type"]}
            e = {"type": "win", "winner": self.ended["winner"], "win_type": m["type"]}
            reason = self.rt.strings.victory.get(m["type"])   # strings.conf !victory: why the duel ended
            if reason:
                e["reason"] = reason
        elif k in ("CONFIRM_CARDS", "CONFIRM_DECKTOP", "CONFIRM_EXTRATOP"):
            e = {"type": "confirm", "player": self.L(m["player"]),
                 "cards": [self._card(c["code"], {"c": c["c"], "l": c["l"], "s": c["s"], "ss": 0}) for c in m["cards"]]}
        elif k == "FIELD_DISABLED":
            e = {"type": "field_disabled", "flag": m["flag"]}
        elif k in ("SHUFFLE_DECK", "SHUFFLE_HAND", "SHUFFLE_EXTRA", "SWAP_GRAVE_DECK", "REVERSE_DECK"):
            e = {"type": k.lower(), "player": self.L(m["player"]) if "player" in m else None}
        elif k == "RELOAD_FIELD":
            e = {"type": "reload_field", "lp": {self.L(i): p["lp"] for i, p in enumerate(m["players"])}}
        elif k == "DECK_TOP":
            e = {"type": "deck_top", "player": self.L(m["player"]), "seq": m["seq"], "card": m["code"] & 0x7fffffff}
        elif k in ("SWAP", "CARD_HINT", "PLAYER_HINT", "SHUFFLE_SET_CARD", "CARD_SELECTED", "RANDOM_SELECTED",
                   "HAND_RES", "MATCH_KILL", "AI_NAME", "SHOW_HINT", "REFRESH_DECK"):
            e = {"type": k.lower()}
        if e is not None:
            self.events.append(e)
            self.event_timing.append(self.timing["at"] if self.timing else None)
        if k == "DAMAGE_STEP_END":
            self.timing = self.timing_stack.pop() if self.timing_stack else None

    # ---- decisions -----------------------------------------------------------
    def _opt_card(self, oid, code, c, l, s, ss=None, **extra):
        loc = LOC_NAME.get(l & 0x7f, l)
        if l & 0x80:
            loc = "overlay"
        o = {"id": oid, "card": code, "name": self.name(code), "controller": self.L(c), "from": loc, "seq": s}
        if loc == "overlay" and ss is not None:
            # which material of the monster in mzone[seq]: copies of one card attached to the same monster
            # are told apart only by this (harness.pick_unique treats them as interchangeable copies)
            o["overlay_seq"] = ss
        o.update(extra)
        return o

    def _placed_card(self):
        """The card a zone is being chosen for: the code of a selection hint sent since the previous decision."""
        hint = self.last_hint
        if not hint or self.last_hint_at != self.decision_count or hint["hint_type"] != HINT_SELECTMSG:
            return None
        code = hint["id"]
        if code in self.rt.strings.system or self.db.get(code) is None:
            return None
        return {"card": code, "name": self.name(code)}

    def _decision(self, m):
        mid = m["id"]
        kind = KIND_OF_MSG[mid]
        if kind in ("idle", "battle"):
            self.timing, self.timing_stack = None, []   # an action choice is never inside a battle timing window
            self.chain_end_at = None
        if kind == "battle" and self.phase == "battle_start":
            # The core enters the battle step without MSG_NEW_PHASE (processor.cpp process_phase case 11 sets
            # infos.phase = PHASE_BATTLE_STEP silently), and the battle command is only asked there: from the
            # first battle command on, decisions are in the battle step (review 2026-12-02: a battle step
            # choice was reported as "战斗阶段开始").
            self.phase = "battle_step"
        player = self.L(m["player"]) if "player" in m else None
        in_activation, in_resolution = self.activation_depth > 0, self.resolving_depth > 0
        at = (self.timing or {}).get("at")
        d = {"kind": kind, "msg": m["msg"], "player": player, "passable": False, "options": [],
             "hint": self.last_hint, "phase": self.phase, "timing": dict(self.timing) if self.timing else None,
             "turn": self.turn, "turn_player": self.turn_player,
             "in_activation": in_activation, "in_resolution": in_resolution,
             # chain state when asked: links not yet resolved, and whether a chain has just been resolved at
             # this same turn, phase and battle timing (no action choice since)
             "chain_links": self.chain_links,
             "after_chain_end": (self.chain_links == 0 and not in_activation and not in_resolution
                                 and self.chain_end_at == (self.turn, self.phase, at)),
             "raw": m}
        opts = d["options"]
        if kind == "idle":
            for key in ("summon", "spsummon", "repos", "mset", "sset", "activate"):
                for i, e in enumerate(m[key]):
                    extra = {"cmd": key, "index": i}
                    if key == "activate":
                        extra.update(desc=e["desc"], desc_text=self.desc_text(e["desc"]), field_only=e["field_only"])
                    opts.append(self._opt_card(len(opts), e["code"], e["c"], e["l"], e["s"], **extra))
            for cmd, ok in (("to_bp", m["to_bp"]), ("to_ep", m["to_ep"]), ("shuffle", m["can_shuffle"])):
                if ok:
                    opts.append({"id": len(opts), "cmd": cmd})
        elif kind == "battle":
            for i, e in enumerate(m["activate"]):
                opts.append(self._opt_card(len(opts), e["code"], e["c"], e["l"], e["s"], cmd="activate", index=i,
                                           desc=e["desc"], desc_text=self.desc_text(e["desc"]), field_only=e["field_only"]))
            for i, e in enumerate(m["attack"]):
                opts.append(self._opt_card(len(opts), e["code"], e["c"], e["l"], e["s"], cmd="attack", index=i,
                                           direct=bool(e["direct"])))
            for cmd, ok in (("to_m2", m["to_m2"]), ("to_ep", m["to_ep"])):
                if ok:
                    opts.append({"id": len(opts), "cmd": cmd})
        elif kind == "chain":
            for i, e in enumerate(m["chains"]):
                opts.append(self._opt_card(len(opts), e["code"], e["c"], e["l"], e["s"], cmd="chain", index=i,
                                           desc=e["desc"], desc_text=self.desc_text(e["desc"]), forced=e["forced"]))
            d["passable"] = not any(e["forced"] for e in m["chains"])
            d["hint_timing"] = m["hint_timing"]
            d["spe_count"] = m["spe_count"]
        elif kind == "effect_yn":
            info = m["loc"]
            d["card"] = self._opt_card(None, m["code"], info["c"], info["l"], info["s"])
            d["desc"] = m["desc"]
            d["desc_text"] = self.desc_text(m["desc"])
            d["activation_offer"] = (m["desc"] in ACTIVATION_OFFER_DESCS and not d["in_activation"]
                                     and not d["in_resolution"])
            opts.append({"id": 0, "cmd": "yes", "answer": True})
            opts.append({"id": 1, "cmd": "no", "answer": False})
            d["passable"] = d["activation_offer"]
        elif kind == "yesno":
            d["desc"] = m["desc"]
            d["desc_text"] = self.desc_text(m["desc"])
            opts.append({"id": 0, "cmd": "yes", "answer": True})
            opts.append({"id": 1, "cmd": "no", "answer": False})
        elif kind == "select_option":
            for i, desc in enumerate(m["options"]):
                opts.append({"id": i, "cmd": "option", "option": desc, "desc_text": self.desc_text(desc)})
        elif kind in ("select_card", "select_tribute"):
            for i, e in enumerate(m["cards"]):
                pos = e.get("ss") if kind == "select_card" else None
                extra = {"cmd": "card"}
                if pos is not None and LOC_NAME.get(e["l"]) in ON_FIELD:
                    extra["position"] = POS_LABEL.get(pos, pos)
                opts.append(self._opt_card(i, e["code"], e["c"], e["l"], e["s"], ss=e.get("ss"), **extra))
            d.update(min=m["min"], max=m["max"], cancelable=bool(m["cancelable"]))
        elif kind == "select_unselect":
            for e in m["cards"]:
                opts.append(self._opt_card(len(opts), e["code"], e["c"], e["l"], e["s"], ss=e.get("ss"), cmd="card",
                                           selected=False))
            for e in m["unselect"]:
                opts.append(self._opt_card(len(opts), e["code"], e["c"], e["l"], e["s"], ss=e.get("ss"), cmd="card",
                                           selected=True))
            d.update(min=m["min"], max=m["max"], cancelable=bool(m["cancelable"]), finishable=bool(m["finishable"]))
        elif kind == "select_sum":
            d["must"] = [self._opt_card(None, e["code"], e["c"], e["l"], e["s"], param=e["param"]) for e in m["must"]]
            for i, e in enumerate(m["cards"]):
                opts.append(self._opt_card(i, e["code"], e["c"], e["l"], e["s"], ss=e.get("ss"), cmd="card", param=e["param"]))
            d.update(sum=m["sum"], min=m["min"], max=m["max"], mode=m["mode"])
        elif kind in ("select_place", "select_disfield"):
            flag = m["flag"]
            me = m["player"]
            for bit in range(32):
                if flag & (1 << bit):
                    continue
                rel_opp = bit >= 16
                b = bit % 16
                zone, seq = ("mzone", b) if b < 8 else ("szone", b - 8)
                if zone == "mzone" and seq > 6:
                    continue
                if zone == "szone" and seq > 7:
                    continue
                core_p = (1 - me) if rel_opp else me
                opts.append({"id": len(opts), "cmd": "place", "place": {"player": self.L(core_p), "zone": zone, "seq": seq},
                             "_core": [core_p, 0x04 if zone == "mzone" else 0x08, seq]})
            d["count"] = m["count"]
            # The core's own "where does this card go" prompt (summon, set, activation, move to field,
            # control change: operations.cpp) sends HINT_SELECTMSG with the card's code right before
            # MSG_SELECT_PLACE. A zone a script asks for (Duel.SelectField) carries a system string or
            # no fresh hint, and gets no card here.
            placed = self._placed_card() if kind == "select_place" else None
            if placed is not None:
                d["card"] = placed
        elif kind == "select_position":
            d["card"] = {"card": m["code"], "name": self.name(m["code"])}
            for bit, nm in ((0x1, "faceup_attack"), (0x2, "facedown_attack"), (0x4, "faceup_defense"),
                            (0x8, "facedown_defense")):
                if m["positions"] & bit:
                    opts.append({"id": len(opts), "cmd": "position", "position": nm, "_value": bit})
        elif kind == "select_counter":
            for i, e in enumerate(m["cards"]):
                opts.append(self._opt_card(i, e["code"], e["c"], e["l"], e["s"], cmd="counter", available=e["num"]))
            d.update(counter_type=f"0x{m['counter_type']:x}", count=m["count"])
        elif kind == "sort_card":
            for i, e in enumerate(m["cards"]):
                opts.append(self._opt_card(i, e["code"], e["c"], e["l"], e["s"], cmd="card"))
        elif kind in ("announce_race", "announce_attrib"):
            d.update(count=m["count"], available=m["available"])
        elif kind in ("announce_card", "announce_number"):
            d["values"] = m["values"]
        return d

    def _encode(self, d, choice):
        kind = d["kind"]
        if choice == "pass":
            if not d["passable"]:
                raise EngineError(f"{kind} cannot be declined")
            return -1 if kind == "chain" else 0     # chain: no activation; effect_yn: no
        if kind == "cancel":
            raise EngineError("bad choice")
        if isinstance(choice, dict) and "cancel" in choice:
            if not d.get("cancelable"):
                raise EngineError(f"{kind} cannot be cancelled")
            return -1
        if isinstance(choice, dict) and "finish" in choice:
            if not d.get("finishable"):
                raise EngineError(f"{kind} cannot be finished now")
            return -1
        if isinstance(choice, dict) and "value" in choice:
            value = int(choice["value"])
            if kind == "announce_number":
                # The core answers MSG_ANNOUNCE_NUMBER with the position of the declared number in the
                # offered list (field::announce_number); a step names the number itself.
                values = d.get("values") or []
                if value not in values:
                    raise EngineError(f"{value} is not one of the offered numbers")
                return values.index(value)
            return value
        if isinstance(choice, dict) and "counts" in choice:
            return b"".join(struct.pack("<H", int(v)) for v in choice["counts"])
        if isinstance(choice, dict) and "order" in choice:
            return bytes(int(v) for v in choice["order"])
        ids = list(choice)
        opts = d["options"]
        if kind in ("idle", "battle"):
            (oid,) = ids
            o = opts[oid]
            if kind == "idle":
                fixed = {"to_bp": 6, "to_ep": 7, "shuffle": 8}
                return fixed[o["cmd"]] if o["cmd"] in fixed else (o["index"] << 16) | IDLE_KEYS[o["cmd"]]
            fixed = {"to_m2": 2, "to_ep": 3}
            if o["cmd"] in fixed:
                return fixed[o["cmd"]]
            return (o["index"] << 16) | (0 if o["cmd"] == "activate" else 1)
        if kind == "chain":
            (oid,) = ids
            return opts[oid]["index"]
        if kind in ("effect_yn", "yesno"):
            (oid,) = ids
            return 1 if opts[oid]["answer"] else 0
        if kind == "select_option":
            (oid,) = ids
            return oid
        if kind in ("select_card", "select_tribute"):
            return bytes([len(ids)] + ids)
        if kind == "select_unselect":
            (oid,) = ids
            return bytes([1, oid])
        if kind == "select_sum":
            mcount = len(d["must"])
            return bytes([mcount + len(ids)] + list(range(mcount)) + ids)
        if kind in ("select_place", "select_disfield"):
            out = []
            for oid in ids:
                out += opts[oid]["_core"]
            return bytes(out)
        if kind == "select_position":
            (oid,) = ids
            return opts[oid]["_value"]
        raise EngineError(f"no encoder for {kind}")

    # ---- state ---------------------------------------------------------------
    def _state_ref(self, ref, lookup):
        """Resolve a packed QUERY_*_CARD location using this same stopped snapshot."""
        loc = LOC_NAME.get(ref["l"] & 0x7f, ref["l"] & 0x7f)
        target = lookup.get((ref["c"], loc, ref["s"]))
        if target is None:
            raise EngineError(f"state: unresolved card reference {ref}")
        out = {"player": self.L(ref["c"]), "location": loc, "seq": ref["s"], "card": target["code"]}
        if ref["l"] & 0x80:
            # get_info_location packs the host's sequence and the material's index.
            materials = target["overlay"]
            if ref["ss"] >= len(materials):
                raise EngineError(f"state: unresolved overlay reference {ref}")
            out.update(location="overlay", card=materials[ref["ss"]], overlay_seq=ref["ss"])
        return out

    def _state_card(self, c, lookup):
        """Expose queried values, using null only for fields inapplicable to current type.

        get_infos is queried with use_cache=0. Only QUERY_EQUIP_CARD is omitted
        when absent; all other requested fields must be present in the raw record.
        Do not fill current values from cards.cdb: effects can change them.
        """
        ctype = c["type"]
        monster = bool(ctype & TYPE_MONSTER)
        xyz = bool(ctype & TYPE_XYZ)
        link = bool(ctype & TYPE_LINK)
        pendulum = bool(ctype & TYPE_PENDULUM)
        # QUERY_ALIAS is the core's card::get_code(): the name the card has now, after effects that change
        # its name ("卡名当作…", a copied name). Null when it is the card's own (review 2026-12-02).
        now = c.get("alias") or c["code"]
        e = {"card": c["code"], "name": self.name(c["code"]), "seq": c["sequence"],
             "code_now": now if now != c["code"] else None, "name_now": self.name(now) if now != c["code"] else None,
             "position": POS_LABEL.get(c["position"], c["position"]),
             "controller": self.L(c["controller"]), "owner": self.L(c["owner"]),
             "type": ctype,
             "attribute": c["attribute"] if monster else None,
             "race": c["race"] if monster else None,
             # A queried zero level also covers STATUS_NO_LEVEL; that status is
             # not included in QUERY_STATUS by the pinned core.
             "level": c["level"] if monster and not (xyz or link) and c["level"] else None,
             "rank": c["rank"] if monster and xyz else None,
             "link": c["link"] if monster and link else None,
             "link_marker": c["link_marker"] if monster and link else None,
             "attack": c["attack"] if monster else None,
             "defense": c["defense"] if monster and not link else None,
             # These are signed QUERY_BASE_* values, not printed database stats.
             # Preserve negative '?' values; on-field values may be resolved to
             # zero or changed by effects by card::get_base_atk_def itself.
             "base_attack": c["base_attack"] if monster else None,
             "base_defense": c["base_defense"] if monster and not link else None,
             "lscale": c["lscale"] if pendulum else None,
             "rscale": c["rscale"] if pendulum else None,
             "disabled": bool(c["status"] & STATUS_DISABLED),
             "counters": [{"type": int(kind, 16), "count": count,
                           "name": self.rt.strings.counter.get(int(kind, 16))}
                          for kind, count in c["counters"].items()],
             "overlay": [{"card": code, "name": self.name(code)} for code in c["overlay"]],
             "equip_target": self._state_ref(c["equip_to"], lookup) if "equip_to" in c else None,
             "targets": [self._state_ref(ref, lookup) for ref in c["targets"]]}
        if c["counters"]:
            # The complete-state contract uses a list. Keep the former nonempty
            # hex-keyed dictionary separately for clients migrating that shape.
            e["counters_legacy"] = dict(c["counters"])
        if "equip_to" in c:
            # Preserve the previous field, including its position member.
            e["equip_to"] = self.where(c["equip_to"])
        return e

    def state(self):
        info = self.duel.field_info()
        out = {"turn": self.turn, "turn_player": self.turn_player, "phase": self.phase, "players": {}}
        # Read each region exactly once before resolving cross-player equipment
        # and persistent targets. No duel processing occurs between these reads.
        snapshots = {core_p: {loc: self.duel.cards(core_p, mask) for loc, mask in STATE_ZONES}
                     for core_p in (0, 1)}
        lookup = {(c["controller"], loc, c["sequence"]): c
                  for zones in snapshots.values() for loc, cards in zones.items()
                  for c in cards if c is not None}
        for core_p in (0, 1):
            lab = self.L(core_p)
            p = {"lp": info["players"][core_p]["lp"]}
            for loc, cards in snapshots[core_p].items():
                p[loc] = [self._state_card(c, lookup) if c is not None else None for c in cards]
            out["players"][str(lab)] = p
        return out
