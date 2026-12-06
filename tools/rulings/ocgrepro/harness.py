"""Engine-independent replay harness: setup steps, probes, fail-closed rules.

Replay rules, applied at every decision (docs/ENGINE_INTERFACE.md, "Replay rules"):
  1. Match the next setup step against the current decision. Exactly one distinct match ->
     execute it. Several distinct matches -> action_mismatch ("not unique").
  2. No match and the decision is passable -> decline it and log it with its legal options.
  3. No match and not passable -> a pending required choice is action_mismatch, even after
     setup is exhausted. A settled idle/battle window or a currently matched explicit probe
     can end the replay without making a choice.
  4. The engine rejects a response (MSG_RETRY) -> the run is void (action_mismatch).
Lua errors / protocol errors -> engine_error. Limits -> budget_exceeded.

Probes: {after: k, player, decision_kind, target}. The observation interval runs from after
setup step k until setup step k+1 is executed (the decision step k+1 matches is included).
Results, checked in this order:
  present_auto  for chain probes only: a CHAINING by `player` of the target card with no
                earlier decision listing it
  present       some decision of decision_kind for `player` listed the target (for kind
                "chain", an activation-offer EFFECTYN whose activator is the target card counts too;
                EFFECTYN has no effect identity, so it is matched by card code and the result is
                marked card_level_only when the target names an effect)
  absent        at least one decision of decision_kind for `player` was seen, never listing it
  not_reached   no such decision and no such CHAINING -> the run is action_mismatch

An inquiry probe may opt into until="chain_end". It stays open across subsequent setup
steps until an actual CHAIN_END, after observed chain activity. Only that observed end can
establish absence without an inquiry window; neither exhausted steps nor duel end can.
If at is specified, that timing must also be observed within the interval to prove absence.
"""
import time

from .adapter import ACTIVATION_OFFER_DESCS, BudgetError, RetryError
from .core import EngineError
from .scenario import ScenarioError
from . import jsonschema_lite

ACTIONS_SCHEMA = None
INTERCHANGEABLE_ZONES = ("hand", "deck", "extra", "grave", "removed")
# A step that names the cards to choose is one action whatever prompt form the engine uses:
# one-shot (select_card / select_tribute / select_sum) or one card per prompt (select_unselect).
CARD_SELECTION = ("select_card", "select_tribute", "select_sum", "select_unselect")


def _kind_matches(step, d):
    if step["decision"] == d["kind"]:
        return True
    return (step["decision"] in CARD_SELECTION and d["kind"] in CARD_SELECTION
            and bool(step["choose"].get("cards")))


def _timing_matches(item, d):
    """A setup step or probe with "at" applies only to decisions taken at that battle timing."""
    if "at" not in item:
        return True
    return (d.get("timing") or {}).get("at") == item["at"]


def _chain_state_matches(step, d):
    """A setup step with "chain_links" / "after_chain_end" applies only to decisions asked in that chain state."""
    return all(k not in step or d.get(k) == step[k] for k in ("chain_links", "after_chain_end"))


def _step_matches(step, d):
    return (step["player"] == d["player"] and _kind_matches(step, d) and _timing_matches(step, d)
            and _chain_state_matches(step, d))


def _expands_per_prompt(step, d):
    """True when a card list must be chosen across several one-card select_unselect prompts.
    A select_unselect step naming exactly one card keeps the explicit one-step-per-prompt form."""
    cards = step["choose"].get("cards") or []
    if d["kind"] != "select_unselect" or not cards:
        return False
    return step["decision"] != "select_unselect" or len(cards) > 1


def actions_schema():
    global ACTIONS_SCHEMA
    if ACTIONS_SCHEMA is None:
        ACTIONS_SCHEMA = jsonschema_lite.load("actions.schema.json")
    return ACTIONS_SCHEMA


class Mismatch(Exception):
    def __init__(self, reason, decision=None, step=None, detail=None):
        super().__init__(reason)
        self.reason = reason
        self.decision = decision
        self.step = step
        self.detail = detail


# ---------------------------------------------------------------------------
# option matching
def _opt_matches(o, f):
    for key in ("cmd", "card", "controller", "from", "seq", "desc"):
        if key in f and f[key] is not None:
            if key == "cmd" and f[key] == "chain" and o.get("cmd") == "chain":
                continue
            if o.get(key) != f[key]:
                return False
    return True


def _identity(o):
    on_field = o.get("from") in ("mzone", "szone")
    return (o.get("cmd"), o.get("card"), o.get("controller"), o.get("from"),
            o.get("seq") if on_field else None, o.get("desc"), o.get("position"))


def pick_unique(options, f):
    """Return (option, note) or raise Mismatch('not_found' | 'not_unique').

    f["nth"] (2026-11-24) picks the nth (0-based, in the engine's listing order) of options that share one
    identity and so cannot be told apart by any filter, e.g. one card's effect listed twice because it was
    triggered twice, or one card listed once per special summon procedure. It never chooses between
    options that differ in some identity field: those still need a filter."""
    found = [o for o in options if _opt_matches(o, f)]
    if not found:
        raise Mismatch("not_found")
    groups = {}
    for o in found:
        groups.setdefault(_identity(o), []).append(o)
    if len(groups) > 1:
        raise Mismatch("not_unique", detail=[g[0] for g in groups.values()])
    group = next(iter(groups.values()))
    if f.get("nth") is not None:
        k = f["nth"]
        if k >= len(group):
            raise Mismatch("not_found", detail=f"nth={k}, but only {len(group)} identical option(s) are listed")
        return group[k], f"{len(group)} identical options; took nth={k}"
    if len(group) > 1:
        # same identity: interchangeable copies only if they are different physical cards
        physical = {(o.get("controller"), o.get("from"), o.get("seq")) for o in group}
        if len(physical) < len(group) or group[0].get("from") not in INTERCHANGEABLE_ZONES:
            raise Mismatch("not_unique", detail=group)
        return group[0], f"{len(group)} interchangeable copies; took the first"
    return group[0], None


def _resolve_step(decision, step):
    """Map a setup step to an engine choice. Returns (choice, note) or raises Mismatch('not_found'...)."""
    kind = decision["kind"]
    ch = step["choose"]
    opts = decision["options"]
    if ch.get("pass"):
        if not decision["passable"]:
            raise Mismatch("not_found", detail="choose.pass on a decision that cannot be passed")
        return "pass", None
    if kind in ("idle", "battle"):
        if "cmd" not in ch:
            raise Mismatch("bad_step", detail="idle/battle steps need choose.cmd")
        o, note = pick_unique(opts, ch)
        return [o["id"]], note
    if kind == "chain":
        o, note = pick_unique(opts, {k: v for k, v in ch.items() if k != "cmd"})
        return [o["id"]], note
    if kind == "effect_yn":
        if "answer" not in ch:
            raise Mismatch("bad_step", detail="effect_yn steps need choose.answer")
        if "card" in ch and decision["card"]["card"] != ch["card"]:
            raise Mismatch("not_found")
        if "desc" in ch and decision["desc"] != ch["desc"]:
            raise Mismatch("not_found")
        return [0 if ch["answer"] else 1], None
    if kind == "yesno":
        if "answer" not in ch:
            raise Mismatch("bad_step", detail="yesno steps need choose.answer")
        if "desc" in ch and decision["desc"] != ch["desc"]:
            raise Mismatch("not_found")
        return [0 if ch["answer"] else 1], None
    if kind == "select_option":
        if "option" not in ch:
            raise Mismatch("bad_step", detail="select_option steps need choose.option")
        hits = [o for o in opts if o["option"] == ch["option"]]
        if not hits:
            raise Mismatch("not_found")
        if len(hits) > 1:
            raise Mismatch("not_unique", detail=hits)
        return [hits[0]["id"]], None
    if kind in ("select_card", "select_tribute", "select_sum", "sort_card"):
        if kind == "sort_card":
            if "order" not in ch:
                raise Mismatch("bad_step", detail="sort_card steps need choose.order")
            return {"order": ch["order"]}, None
        if ch.get("cancel"):
            if not decision.get("cancelable"):
                raise Mismatch("not_found", detail="selection cannot be cancelled")
            return {"cancel": True}, None
        refs = ch.get("cards")
        if not refs:
            raise Mismatch("bad_step", detail="selection steps need choose.cards")
        chosen, notes, remaining = [], [], list(opts)
        for ref in refs:
            o, note = pick_unique(remaining, ref)
            chosen.append(o["id"])
            remaining = [x for x in remaining if x["id"] != o["id"]]
            if note:
                notes.append(note)
        if kind != "select_sum" and not (decision["min"] <= len(chosen) <= decision["max"]):
            raise Mismatch("not_found", detail=f"needs {decision['min']}-{decision['max']} cards, step gives {len(chosen)}")
        return chosen, "; ".join(notes) or None
    if kind == "select_unselect":
        if ch.get("finish"):
            if not decision.get("finishable"):
                raise Mismatch("not_found", detail="selection cannot be finished at this point")
            return {"finish": True}, None
        if ch.get("cancel"):
            if not decision.get("cancelable"):
                raise Mismatch("not_found", detail="selection cannot be cancelled")
            return {"cancel": True}, None
        refs = ch.get("cards") or []
        if len(refs) != 1:
            raise Mismatch("bad_step", detail="select_unselect steps pick exactly one card (one step per prompt)")
        o, note = pick_unique(opts, refs[0])
        return [o["id"]], note
    if kind in ("select_place", "select_disfield"):
        if "place" not in ch:
            raise Mismatch("bad_step", detail="select_place steps need choose.place")
        if decision.get("count", 1) > 1:
            raise Mismatch("not_found", detail="multi-zone selection is not supported yet")
        hits = [o for o in opts if o["place"] == ch["place"]]
        if not hits:
            raise Mismatch("not_found")
        return [hits[0]["id"]], None
    if kind == "select_position":
        hits = [o for o in opts if o["position"] == ch.get("position")]
        if not hits:
            raise Mismatch("not_found")
        return [hits[0]["id"]], None
    if kind == "select_counter":
        if "counts" not in ch or len(ch["counts"]) != len(opts):
            raise Mismatch("bad_step", detail="select_counter needs one count per offered card")
        return {"counts": ch["counts"]}, None
    if kind in ("announce_race", "announce_attrib", "announce_number", "announce_card", "rps"):
        if "value" not in ch:
            raise Mismatch("bad_step", detail=f"{kind} steps need choose.value")
        value = ch["value"]
        if kind == "announce_number" and value not in (decision.get("values") or []):
            raise Mismatch("not_found", detail=f"offered numbers: {decision.get('values')}")
        if kind in ("announce_race", "announce_attrib"):
            available, count = decision.get("available", 0), decision.get("count", 1)
            if value & ~available or bin(value).count("1") != count:
                raise Mismatch("not_found", detail=f"declare {count} of available bits 0x{available:x}")
        return {"value": value}, None
    raise Mismatch("bad_step", detail=f"unsupported decision kind {kind}")


# ---------------------------------------------------------------------------
def public_decision(d):
    """Decision as stored in the log (no engine internals)."""
    out = {k: v for k, v in d.items() if k not in ("raw",)}
    out["options"] = [{k: v for k, v in o.items() if not k.startswith("_")} for o in d["options"]]
    return out


def _probe_target_in(decision, target):
    """Options of a decision that list the probe target. Returns (hits, card_level_only).

    When the target names an effect (desc) but the engine option carries no effect identity
    (desc 0: the script never called SetDescription), the option can only be matched by card."""
    hits = [o for o in decision["options"] if _opt_matches(o, target)]
    if hits or "desc" not in target:
        return hits, False
    by_card = {k: v for k, v in target.items() if k != "desc"}
    loose = [o for o in decision["options"] if _opt_matches(o, by_card) and not o.get("desc")]
    return loose, bool(loose)


def _prompt_target(decision, target):
    """Whether a yes/no prompt (effect_yn, yesno) is about the probe target. Returns (hits, card_level_only).

    Its options are only yes and no. EFFECTYN names the card it asks about; SELECT_YESNO only has a
    description, which names a card when it is one of the card's own strings (code * 16 + index). A
    target desc must equal the prompt's description; a generic prompt (0 / 221) can only confirm the card."""
    desc = decision.get("desc") or 0
    if decision["kind"] == "effect_yn":
        card = decision.get("card") or {}
        keys = ("card", "controller", "from", "seq")
    else:
        card = {"card": desc >> 4} if desc >= 16 else {}
        keys = ("card",)                       # SELECT_YESNO names no location or controller
    if not card or not _opt_matches(card, {k: v for k, v in target.items() if k in keys}):
        return [], False
    generic = decision["kind"] == "effect_yn" and desc in ACTIVATION_OFFER_DESCS
    if "desc" in target and target["desc"] is not None and desc != target["desc"] and not generic:
        return [], False
    return [card], generic


class Run:
    def __init__(self, session, actions, max_decisions=400, time_limit=None):
        errs = jsonschema_lite.validate(actions, actions_schema())
        if errs:
            raise ScenarioError("schema", errs[:20])
        n = len(actions["setup"])
        for i, p in enumerate(actions["probes"]):
            if p["after"] > n:
                raise ScenarioError("schema", [f"probes[{i}].after = {p['after']} exceeds setup length {n}"])
            if p.get("until") and p["decision_kind"] not in ("yesno", "effect_yn"):
                raise ScenarioError("schema", [f"probes[{i}].until is only supported for yesno/effect_yn inquiries"])
        names = [sn["name"] for sn in actions.get("snapshots", [])]
        if len(set(names)) != len(names):
            raise ScenarioError("schema", ["snapshots: names must be unique"])
        for i, sn in enumerate(actions.get("snapshots", [])):
            which = [k for k in ("before_step", "after_step") if k in sn]
            if len(which) != 1:
                raise ScenarioError("schema", [f"snapshots[{i}]: give exactly one of before_step / after_step"])
            if sn[which[0]] >= n:
                raise ScenarioError("schema", [f"snapshots[{i}].{which[0]} = {sn[which[0]]} is not a setup step index (setup has {n} steps)"])
        self.s = session
        self.setup = actions["setup"]
        self.probes = actions["probes"]
        # Board snapshots at decision points (2026-11-24): {name, before_step | after_step}. Taken only when
        # asked; querying the board does not advance the duel.
        self.snapshot_specs = list(actions.get("snapshots", []))
        self.snapshots = {}
        self.max_decisions = max_decisions
        self.deadline = (time.monotonic() + time_limit) if time_limit else None
        self.next_step = 0
        self.decisions = []       # chronological record
        self.multi = None         # card list being chosen one card per select_unselect prompt
        self.seen_at = (None, set())   # (pending step index, battle timings seen while it was pending)
        self.probe_obs = [dict(windows=[], listed=False, chained=False, ambiguous=False) for _ in self.probes]
        self.chain_active = False

    def _open_probes(self):
        # Legacy intervals end at the next setup step. Explicit chain intervals instead
        # include all subsequent choices until their observed chain end.
        return [i for i, p in enumerate(self.probes)
                if (p["after"] <= self.next_step and not self.probe_obs[i].get("interval_completed"))
                if p.get("until") or p["after"] == self.next_step]

    def _start_chain_intervals(self):
        for i in self._open_probes():
            p, ob = self.probes[i], self.probe_obs[i]
            if p.get("until") and self.chain_active:
                ob["chain_seen"] = True

    def _observe_interval_timing(self, at):
        # A timing restriction filters inquiries, not the start of their enclosing chain.
        # Its absence is meaningful only if that timing occurs while the interval is open.
        for i in self._open_probes():
            p = self.probes[i]
            if p.get("until") and "at" in p and p["at"] == at:
                self.probe_obs[i]["timing_seen"] = True

    def _observe_decision(self, d):
        self._observe_interval_timing((d.get("timing") or {}).get("at"))
        for i in self._open_probes():
            p = self.probes[i]
            if d["player"] != p["player"] or not _timing_matches(p, d):
                continue
            ob = self.probe_obs[i]
            kind_ok = d["kind"] == p["decision_kind"]
            offer_ok = (p["decision_kind"] == "chain" and d["kind"] == "effect_yn" and d.get("activation_offer"))
            if not (kind_ok or offer_ok):
                continue
            card_level = False
            if offer_ok:
                # EFFECTYN carries only the activating card, its location and a generic prompt
                # (0 or 221): it is matched by the activator's code and can only confirm the card.
                hit = d["card"]["card"] == p["target"]["card"]
                hits = [d["card"]] if hit else []
                card_level = hit
            elif d["kind"] in ("effect_yn", "yesno"):
                hits, card_level = _prompt_target(d, p["target"])
            else:
                hits, card_level = _probe_target_in(d, p["target"])
            if len(hits) > 1 and len({_identity(h) for h in hits}) > 1:
                ob["ambiguous"] = True
            if hits:
                ob["listed"] = True
                if card_level:
                    ob["card_level_only"] = True
            w = {"decision": d["index"], "kind": d["kind"], "phase": d["phase"], "timing": d.get("timing"),
                 "hint": d.get("hint"), "hint_timing": d.get("hint_timing"),
                 "options": public_decision(d)["options"], "contains_target": bool(hits),
                 "chain_links": d.get("chain_links"), "after_chain_end": d.get("after_chain_end"),
                 "in_activation": d.get("in_activation"), "in_resolution": d.get("in_resolution")}
            if d["kind"] == "effect_yn":
                w["card"] = d.get("card")
            if d["kind"] in ("effect_yn", "yesno"):
                w["desc"] = d.get("desc")
                w["desc_text"] = d.get("desc_text")
            if card_level and hits:
                w["card_level_only"] = True
            ob["windows"].append(w)

    def _observe_events(self, start):
        log = self.s.log()
        timings = getattr(self.s, "event_timing", [])
        self._start_chain_intervals()
        for pos in range(start, len(log)):
            e = log[pos]
            at = timings[pos] if pos < len(timings) else None
            self._observe_interval_timing(at)
            if e["type"] in ("chaining", "chained", "chain_solving", "chain_solved"):
                self.chain_active = True
                self._start_chain_intervals()
            elif e["type"] == "chain_end":
                for i in self._open_probes():
                    p, ob = self.probes[i], self.probe_obs[i]
                    if p.get("until") and ob.get("chain_seen"):
                        ob["interval_completed"] = True
                        ob["interval_log_index"] = pos
                self.chain_active = False
            if e["type"] != "chaining":
                continue
            for i in self._open_probes():
                p = self.probes[i]
                if p["decision_kind"] != "chain":
                    continue
                if "at" in p and at != p["at"]:
                    continue
                t = p["target"]
                # CHAINING carries the effect's description; when it is 0 the effect can only be
                # confirmed by card
                desc_ok = "desc" not in t or e["desc"] == t["desc"] or not e["desc"]
                where = e.get("activated_from") or {}
                where_ok = all(t.get(k) is None or where.get(w) == t[k]
                               for k, w in (("controller", "player"), ("from", "location"), ("seq", "seq")))
                if e["player"] == p["player"] and e["card"] == t["card"] and desc_ok and where_ok:
                    ob = self.probe_obs[i]
                    if not ob["listed"]:
                        ob["chained"] = True
                        ob["auto_desc"] = e["desc"]
                        if "desc" in t and not e["desc"]:
                            ob["card_level_only"] = True

    def run(self):
        status, failure = "completed", None
        completion = None
        ev_index = 0
        try:
            while True:
                if self.deadline and time.monotonic() > self.deadline:
                    raise BudgetError("time limit")
                d = self.s.legal_actions()
                # Some per-card selections close automatically after their final card.
                # Their following events belong AFTER that whole setup step, not before it.
                if (self.multi is not None and not self.multi["pending"]
                        and (d is None or d["kind"] != "select_unselect" or d["player"] != self.multi["player"])):
                    self.multi = None
                    self.next_step += 1
                self._take_snapshots("after_step", self.next_step - 1, d)
                self._observe_events(ev_index)
                ev_index = len(self.s.log())
                if d is None:
                    completion = {"kind": "duel_end"}
                    break
                if len(self.decisions) >= self.max_decisions:
                    raise BudgetError(f"more than {self.max_decisions} decisions")
                self._observe_decision(d)
                rec = {"decision": public_decision(d), "log_pos": len(self.s.log())}
                if self.multi is not None:
                    if self._continue_multi(d, rec):
                        continue
                step = self.setup[self.next_step] if self.next_step < len(self.setup) else None
                if step is not None and "at" in step:
                    if self.seen_at[0] != self.next_step:
                        self.seen_at = (self.next_step, set())
                    self.seen_at[1].add((d.get("timing") or {}).get("at"))
                choice, note = None, None
                if step is not None and _step_matches(step, d) and _expands_per_prompt(step, d):
                    self.multi = {"step": self.next_step, "player": d["player"],
                                  "pending": list(step["choose"]["cards"]), "total": len(step["choose"]["cards"])}
                    self._take_snapshots("before_step", self.next_step, d)
                    self._continue_multi(d, rec)
                    continue
                if step is not None and _step_matches(step, d):
                    try:
                        choice, note = _resolve_step(d, step)
                    except Mismatch as mm:
                        if mm.reason in ("not_unique", "bad_step"):
                            raise Mismatch(mm.reason, decision=d, step=self.next_step, detail=mm.detail)
                        if not d["passable"]:
                            raise Mismatch("not_found", decision=d, step=self.next_step, detail=mm.detail)
                        choice = None
                if choice is not None:
                    if step["decision"] != d["kind"]:
                        mapped = f"setup 写的是 {step['decision']}，引擎询问的是 {d['kind']}，按同一组卡执行"
                        note = f"{note}; {mapped}" if note else mapped
                    rec.update(by="setup", step=self.next_step, choice=choice, note=note)
                    self.decisions.append(rec)
                    self._take_snapshots("before_step", self.next_step, d)
                    self.next_step += 1
                    try:
                        self.s.apply(d, choice)
                    except RetryError:
                        raise
                    continue
                if d["passable"]:
                    rec.update(by="pass", choice="pass")
                    self.decisions.append(rec)
                    self.s.apply(d, "pass")
                    continue
                if step is not None:
                    raise Mismatch("not_found", decision=d, step=self.next_step, detail=self._at_detail(step))
                settled_action = (d["kind"] in ("idle", "battle") and not d.get("in_activation")
                                  and not d.get("in_resolution") and not d.get("chain_links"))
                matching_probes = [i for i in self._open_probes() if not self.probes[i].get("until")
                                   and any(w["decision"] == d["index"] and w["contains_target"]
                                           for w in self.probe_obs[i]["windows"])]
                if settled_action:
                    completion = {"kind": "action_window", "decision_index": d["index"]}
                elif matching_probes:
                    completion = {"kind": "probe_window", "decision_index": d["index"],
                                  "probe_indices": matching_probes}
                else:
                    raise Mismatch("required_decision_pending", decision=d, step=self.next_step)
                rec.update(by="end", choice=None)
                self.decisions.append(rec)
                break
        except Mismatch as mm:
            status = "action_mismatch"
            failure = {"reason": mm.reason, "step": mm.step,
                       "step_spec": self.setup[mm.step] if mm.step is not None and mm.step < len(self.setup) else None,
                       "decision": public_decision(mm.decision) if mm.decision else None,
                       "detail": mm.detail}
        except RetryError as e:
            status = "action_mismatch"
            last = self.decisions[-1] if self.decisions else None
            failure = {"reason": "engine_rejected_response", "message": str(e),
                       "last_decision": last, "last_response": self.s.responses()[-1:] or None}
        except BudgetError as e:
            status = "budget_exceeded"
            failure = {"reason": str(e)}
        except EngineError as e:
            status = "engine_error"
            failure = {"reason": str(e)}
        if status == "completed" and self.next_step < len(self.setup):
            status = "action_mismatch"
            failure = {"reason": "setup_not_consumed", "step": self.next_step,
                       "step_spec": self.setup[self.next_step],
                       "message": "the duel ended before this setup step could be applied"}
            if self._at_detail(self.setup[self.next_step]):
                failure["detail"] = self._at_detail(self.setup[self.next_step])
        probes = self._probe_results(status)
        unclosed = [p["index"] for p in probes if p.get("until") and not p["interval"]["completed"]]
        if status == "completed" and unclosed:
            status = "action_mismatch"
            failure = {"reason": "probe_interval_incomplete", "probes": unclosed, "step": self.next_step}
        elif status == "completed" and any(p["result"] == "not_reached" for p in probes):
            status = "action_mismatch"
            failure = {"reason": "probe_not_reached",
                       "probes": [i for i, p in enumerate(probes) if p["result"] == "not_reached"]}
        out = {"status": status, "failure": failure, "decisions": self.decisions, "probes": probes,
               "setup_consumed": self.next_step, "completion": completion if status == "completed" else None}
        if self.snapshot_specs:
            out["snapshots"] = self.snapshots
        return out

    def _take_snapshots(self, kind, step_index, d):
        """Record the board for every requested snapshot due now.

        before_step k: at the decision setup step k consumes (its first prompt), before the answer is sent.
        after_step k:  at the first decision after step k was fully executed (whatever that decision is,
                       also one that is then declined), or when the duel ends there."""
        for sn in self.snapshot_specs:
            if sn["name"] in self.snapshots or kind not in sn:
                continue
            due = sn[kind] == step_index if kind == "before_step" else sn[kind] <= step_index
            if not due:
                continue
            self.snapshots[sn["name"]] = {
                "name": sn["name"], kind: sn[kind],
                "decision_index": d["index"] if d else None, "decision_kind": d["kind"] if d else None,
                "decision_player": d["player"] if d else None,
                "log_pos": len(self.s.log()), "state": self.s.state()}

    def _at_detail(self, step):
        """Why a step restricted to one battle timing was not executed: the timings it saw."""
        if "at" not in step:
            return None
        seen = sorted(t for t in (self.seen_at[1] if self.seen_at[0] == self.next_step else set()) if t)
        return (f"step restricted to at={step['at']}; battle timings of the decisions seen while it was pending: "
                f"{', '.join(seen) if seen else 'none'}")

    def _continue_multi(self, d, rec):
        """Advance a card list chosen one card per select_unselect prompt. Returns True when the
        decision was consumed; False when the selection ended and d must be handled normally."""
        m = self.multi
        if d["kind"] == "select_unselect" and d["player"] == m["player"]:
            if m["pending"]:
                selectable = [o for o in d["options"] if not o.get("selected")]
                try:
                    o, note = pick_unique(selectable, m["pending"][0])
                except Mismatch as mm:
                    raise Mismatch(mm.reason, decision=d, step=m["step"], detail=mm.detail)
                m["pending"].pop(0)
                k = m["total"] - len(m["pending"])
                tag = f"逐张选卡 {k}/{m['total']}"
                rec.update(by="setup", step=m["step"], choice=[o["id"]], note=f"{tag}; {note}" if note else tag)
                self.decisions.append(rec)
                self.s.apply(d, [o["id"]])
                return True
            if d.get("finishable"):
                rec.update(by="setup", step=m["step"], choice={"finish": True}, note="已选完 setup 列出的卡，结束选择")
                self.decisions.append(rec)
                self.s.apply(d, {"finish": True})
                self.multi = None
                self.next_step += 1
                return True
            raise Mismatch("not_found", decision=d, step=m["step"],
                           detail="the engine needs more cards than the step lists")
        if m["pending"]:
            raise Mismatch("not_found", decision=d, step=m["step"],
                           detail="the selection ended before every listed card was chosen")
        # the engine closed the selection itself once enough cards were chosen
        self.multi = None
        self.next_step += 1
        return False

    def _probe_results(self, status):
        out = []
        for i, p in enumerate(self.probes):
            ob = self.probe_obs[i]
            closed = self.next_step > p["after"] or status == "completed"
            if ob["listed"]:
                res = "present"
            elif ob["chained"]:
                res = "present_auto"
            elif p.get("until"):
                if ob.get("interval_completed"):
                    res = "absent" if "at" not in p or ob.get("timing_seen") else "not_reached"
                else:
                    res = "incomplete" if ob.get("chain_seen") or ob["windows"] else "not_reached"
            elif ob["windows"]:
                res = "absent" if closed else "incomplete"
            else:
                res = "not_reached" if closed else "incomplete"
            r = {"index": i, "after": p["after"], "player": p["player"], "decision_kind": p["decision_kind"],
                 "target": p["target"], "result": res, "windows": ob["windows"],
                 "ambiguous": ob["ambiguous"]}
            if "at" in p:
                r["at"] = p["at"]
            if p.get("until"):
                r["until"] = p["until"]
                r["interval"] = {"end": p["until"], "completed": bool(ob.get("interval_completed"))}
                if ob.get("interval_completed"):
                    r["interval"]["log_index"] = ob["interval_log_index"]
            if res == "present_auto":
                r["auto_desc"] = ob.get("auto_desc")
            if res in ("present", "present_auto") and ob.get("card_level_only"):
                r["card_level_only"] = True
            out.append(r)
        return out
