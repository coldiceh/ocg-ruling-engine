"""Scenario validation and compilation to puzzle Lua (Debug.* API of the pinned core).

The compiled Lua is exactly what the engine runs, and is offered for download.
Player labels: the scenario's player indices are labels from the question; the core always
gives turn 1 to its player 0, so label = (core_player + first_player) % 2.
"""
import hashlib
import json

from . import jsonschema_lite

TYPE_MONSTER, TYPE_SPELL, TYPE_TRAP = 0x1, 0x2, 0x4
TYPE_FUSION, TYPE_SYNCHRO, TYPE_XYZ, TYPE_LINK = 0x40, 0x2000, 0x800000, 0x4000000
TYPE_TOKEN, TYPE_FIELD, TYPE_PENDULUM = 0x4000, 0x80000, 0x1000000
EXTRA_TYPES = TYPE_FUSION | TYPE_SYNCHRO | TYPE_XYZ | TYPE_LINK

SUMMON_CONST = {"normal": "SUMMON_TYPE_NORMAL", "advance": "SUMMON_TYPE_ADVANCE", "flip": "SUMMON_TYPE_FLIP",
                "special": "SUMMON_TYPE_SPECIAL", "fusion": "SUMMON_TYPE_FUSION", "ritual": "SUMMON_TYPE_RITUAL",
                "synchro": "SUMMON_TYPE_SYNCHRO", "xyz": "SUMMON_TYPE_XYZ", "pendulum": "SUMMON_TYPE_PENDULUM",
                "link": "SUMMON_TYPE_LINK"}
LOC_CONST = {"hand": "LOCATION_HAND", "deck": "LOCATION_DECK", "grave": "LOCATION_GRAVE",
             "removed": "LOCATION_REMOVED", "extra": "LOCATION_EXTRA"}
MZONE_POS = {"faceup_attack": "POS_FACEUP_ATTACK", "faceup_defense": "POS_FACEUP_DEFENSE",
             "facedown_defense": "POS_FACEDOWN_DEFENSE"}
ST_POS = {"faceup": "POS_FACEUP", "facedown": "POS_FACEDOWN"}

DUEL_FLAGS_LUA = "DUEL_ATTACK_FIRST_TURN+DUEL_PSEUDO_SHUFFLE"
DUEL_FLAGS = 0x02 | 0x10
# "first_turn_attack": false -> the normal rule: the player who goes first cannot conduct the Battle Phase
# on turn 1 (no DUEL_ATTACK_FIRST_TURN; processor.cpp process_idle_command / field::is_able_to_enter_bp)
DUEL_FLAGS_LUA_NORMAL = "DUEL_PSEUDO_SHUFFLE"
DUEL_FLAGS_NORMAL = 0x10
# Zones that are empty at a real duel start ("opening_hand"): the engine deals the hand itself.
OPENING_EMPTY_ZONES = ("hand", "grave", "removed", "mzone", "szone", "fzone", "pzone", "extra_faceup")
DUEL_RULE = 5  # MASTER_RULE_2020
DEFAULT_SEED = 1

_SCHEMA = None


class ScenarioError(Exception):
    """kind: 'schema' (malformed input), 'identity' (unknown card), 'unrepresentable'."""

    def __init__(self, kind, problems):
        super().__init__(f"{kind}: " + "; ".join(problems))
        self.kind = kind
        self.problems = list(problems)


def schema():
    global _SCHEMA
    if _SCHEMA is None:
        _SCHEMA = jsonschema_lite.load("scenario.schema.json")
    return _SCHEMA


def canonical(obj):
    return json.dumps(obj, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def scenario_sha256(sc):
    return hashlib.sha256(canonical(sc).encode("utf-8")).hexdigest()


def seed_sequence(seed):
    h = hashlib.sha256(f"ocg-repro-seed:{int(seed)}".encode()).digest()
    return [int.from_bytes(h[i:i + 4], "little") for i in range(0, 32, 4)]


def first_turn_attack(sc):
    """Default true: turn 1 may attack (stands for any later turn)."""
    return sc.get("first_turn_attack", True) is not False


def duel_flags(sc=None):
    return DUEL_FLAGS if sc is None or first_turn_attack(sc) else DUEL_FLAGS_NORMAL


def opening_hand(sc):
    """Cards the engine deals to each player at duel start (core start_count); 0 = hand is preset."""
    return int(sc.get("opening_hand", 0) or 0)


def core_player(label, first_player):
    return (label - first_player) % 2


def label_player(core, first_player):
    return (core + first_player) % 2


def validate(sc, db):
    errs = jsonschema_lite.validate(sc, schema())
    if errs:
        raise ScenarioError("schema", errs[:20])
    unknown, problems = [], []

    def need(code, where):
        if db.get(code) is None:
            unknown.append(f"{where}: card {code} not in the card database")
            return None
        return db.get(code)

    for p, ps in enumerate(sc["players"]):
        P = f"players[{p}]"
        for loc in ("hand", "deck", "grave"):
            for i, code in enumerate(ps.get(loc, [])):
                d = need(code, f"{P}.{loc}[{i}]")
                if d and loc in ("hand", "deck") and d["type"] & EXTRA_TYPES:
                    problems.append(f"{P}.{loc}[{i}]: {code} is an extra deck monster")
                if d and d["type"] & TYPE_TOKEN:
                    problems.append(f"{P}.{loc}[{i}]: tokens cannot be placed there")
        for i, code in enumerate(ps.get("extra", [])):
            d = need(code, f"{P}.extra[{i}]")
            if d and not (d["type"] & EXTRA_TYPES):
                problems.append(f"{P}.extra[{i}]: {code} is not an extra deck monster")
        for i, code in enumerate(ps.get("extra_faceup", [])):
            d = need(code, f"{P}.extra_faceup[{i}]")
            if d and not (d["type"] & TYPE_PENDULUM and d["type"] & TYPE_MONSTER):
                problems.append(f"{P}.extra_faceup[{i}]: {code} is not a pendulum monster")
        for i, rc in enumerate(ps.get("removed", [])):
            d = need(rc["code"], f"{P}.removed[{i}]")
            if d and d["type"] & TYPE_TOKEN:
                problems.append(f"{P}.removed[{i}]: tokens cannot be banished as a starting state")
        seen = set()
        for i, m in enumerate(ps.get("mzone", [])):
            d = need(m["code"], f"{P}.mzone[{i}]")
            if m["seq"] in seen:
                problems.append(f"{P}.mzone: zone {m['seq']} used twice")
            seen.add(m["seq"])
            if d and not (d["type"] & TYPE_MONSTER):
                problems.append(f"{P}.mzone[{i}]: {m['code']} is not a monster")
            if d and d["type"] & TYPE_LINK and m["position"] != "faceup_attack":
                problems.append(f"{P}.mzone[{i}]: link monsters can only be in face-up attack position")
            if d and d["type"] & TYPE_TOKEN and m["position"] == "facedown_defense":
                problems.append(f"{P}.mzone[{i}]: tokens cannot be face-down")
            for j, code in enumerate(m.get("overlay", [])):
                need(code, f"{P}.mzone[{i}].overlay[{j}]")
            if m.get("overlay") and d and not (d["type"] & TYPE_XYZ):
                problems.append(f"{P}.mzone[{i}]: only Xyz monsters can have overlay material")
            if m.get("overlay") and m["position"] == "facedown_defense":
                problems.append(f"{P}.mzone[{i}]: a face-down monster cannot have overlay material")
        sseen = set()
        for i, s in enumerate(ps.get("szone", [])):
            d = need(s["code"], f"{P}.szone[{i}]")
            if s["seq"] in sseen:
                problems.append(f"{P}.szone: zone {s['seq']} used twice")
            sseen.add(s["seq"])
            if d and not (d["type"] & (TYPE_SPELL | TYPE_TRAP)):
                problems.append(f"{P}.szone[{i}]: {s['code']} is not a spell/trap card "
                                f"(monsters treated as spells/traps cannot be preset)")
            if d and d["type"] & TYPE_FIELD:
                problems.append(f"{P}.szone[{i}]: field spells go in fzone")
            if "equip_to" in s and s["position"] != "faceup":
                problems.append(f"{P}.szone[{i}]: an equip card must be face-up")
        pz = ps.get("pzone")
        if pz:
            for side, ent in enumerate(pz):
                if ent is None:
                    continue
                d = need(ent["code"], f"{P}.pzone[{side}]")
                if d and not (d["type"] & TYPE_PENDULUM):
                    problems.append(f"{P}.pzone[{side}]: {ent['code']} is not a pendulum card")
                zone = 0 if side == 0 else 4
                if zone in sseen:
                    problems.append(f"{P}.pzone[{side}] occupies spell/trap zone {zone}, which is also used in szone")
        fz = ps.get("fzone")
        if fz:
            d = need(fz["code"], f"{P}.fzone")
            if d and not (d["type"] & TYPE_FIELD):
                problems.append(f"{P}.fzone: {fz['code']} is not a field spell")
    n_open = opening_hand(sc)
    if n_open:
        # a real duel start: the engine deals the opening hands from the top of each deck (start_count)
        for p, ps in enumerate(sc["players"]):
            used = [z for z in OPENING_EMPTY_ZONES
                    if (any(x is not None for x in ps.get(z) or []) if z == "pzone" else ps.get(z))]
            if used:
                problems.append(f"players[{p}]: opening_hand starts at the beginning of the duel, "
                                f"where {', '.join(used)} must be empty")
            if len(ps.get("deck", [])) < n_open:
                problems.append(f"players[{p}].deck: {len(ps.get('deck', []))} cards, fewer than opening_hand {n_open}")
    # extra monster zones are shared: P0 zone 5 is P1 zone 6 and vice versa
    m0 = {m["seq"] for m in sc["players"][0].get("mzone", [])}
    m1 = {m["seq"] for m in sc["players"][1].get("mzone", [])}
    if 5 in m0 and 6 in m1:
        problems.append("extra monster zone used by both players (P0 zone 5 = P1 zone 6)")
    if 6 in m0 and 5 in m1:
        problems.append("extra monster zone used by both players (P0 zone 6 = P1 zone 5)")
    for p, ps in enumerate(sc["players"]):
        mz = {m["seq"]: m for m in ps.get("mzone", [])}
        for i, s in enumerate(ps.get("szone", [])):
            refs = ([s["equip_to"]] if "equip_to" in s else []) + s.get("targets", [])
            for r in refs:
                tgt = {m["seq"]: m for m in sc["players"][r["player"]].get("mzone", [])} if r["zone"] == "mzone" \
                    else {x["seq"]: x for x in sc["players"][r["player"]].get("szone", [])}
                if r["seq"] not in tgt:
                    problems.append(f"players[{p}].szone[{i}]: referenced {r['zone']} {r['seq']} of P{r['player']} is empty")
            if "equip_to" in s:
                r = s["equip_to"]
                if r["zone"] != "mzone":
                    problems.append(f"players[{p}].szone[{i}]: equip target must be a monster")
                else:
                    tm = {m["seq"]: m for m in sc["players"][r["player"]].get("mzone", [])}.get(r["seq"])
                    if tm and tm["position"] == "facedown_defense":
                        problems.append(f"players[{p}].szone[{i}]: equip target must be face-up")
    if unknown:
        raise ScenarioError("identity", unknown)
    if problems:
        raise ScenarioError("unrepresentable", problems)


def compile_lua(sc, db, versions=None):
    """Return the puzzle Lua text for a validated scenario."""
    fp = sc["first_player"]
    seed = sc.get("seed", DEFAULT_SEED)
    lines = [
        "--[[ ocg-repro puzzle (generated; this is the exact engine input)",
        f"  scenario sha256: {scenario_sha256(sc)}",
        f"  seed: {seed}  first player (label): P{fp}  -> core player 0",
    ]
    if versions:
        extra = "".join(f"  {key.replace('_', ' ')} {versions[key][:7]}" for key in ("scripts_888", "prerelease")
                        if versions.get(key))
        lines.append(f"  core {versions['core'][:7]}  scripts {versions['scripts'][:7]}{extra}  "
                     f"database {versions['database'][:7]}  lua {versions['lua']}")
    lines.append("  Player labels in comments are the question's P0/P1; the Debug.* calls use core players.")
    if first_turn_attack(sc):
        lines.append("  DUEL_ATTACK_FIRST_TURN: turn 1 may attack (stands for any later turn).")
    else:
        lines.append("  first_turn_attack false: normal rule, the first player cannot enter the Battle Phase on turn 1.")
    lines.append("  DUEL_PSEUDO_SHUFFLE: decks keep the listed order.")
    n_open = opening_hand(sc)
    if n_open:
        lines.append(f"  opening_hand {n_open}: start_count {n_open}, the engine deals each opening hand from the top of the deck.")
    lines += [
        "]]",
        f"Debug.ReloadFieldBegin({DUEL_FLAGS_LUA if first_turn_attack(sc) else DUEL_FLAGS_LUA_NORMAL},{DUEL_RULE})",
    ]
    for label in (0, 1):
        ps = sc["players"][label]
        c = core_player(label, fp)
        lines.append(f"Debug.SetPlayerInfo({c},{ps['lp']},{n_open},{ps.get('draw_count', 1)})")
    lines.append("local c,t")
    lines.append("local placed={[0]={},[1]={}}")
    for label in (0, 1):
        ps = sc["players"][label]
        c = core_player(label, fp)
        lines.append(f"-- P{label} (core player {c})")

        def add(code, loc, seq, pos, proc=False, comment=None):
            name = db.name(code).replace("\n", " ")
            lines.append(f"c=Debug.AddCard({code},{c},{c},{loc},{seq},{pos}{',true' if proc else ''})"
                         f" -- {comment or ''}{name}")
            lines.append("if not c then error(\"AddCard failed: " + str(code) + "\") end")

        for code in reversed(ps.get("deck", [])):
            add(code, "LOCATION_DECK", 0, "POS_FACEDOWN", comment="deck ")
        for code in ps.get("hand", []):
            add(code, "LOCATION_HAND", 0, "POS_FACEDOWN", comment="hand ")
        # Cards in the graveyard and face-up banished cards count as properly summoned (STATUS_PROC_COMPLETE):
        # a question's monster there was normally on the field before, and an Extra Deck or Special-Summon-only
        # monster that never completed its procedure cannot be revived by any effect, its own included.
        for code in ps.get("grave", []):
            add(code, "LOCATION_GRAVE", 0, "POS_FACEUP", proc=True, comment="grave ")
        for rc in ps.get("removed", []):
            add(rc["code"], "LOCATION_REMOVED", 0, ST_POS[rc["position"]], proc=rc["position"] == "faceup",
                comment="banished ")
        for code in ps.get("extra", []):
            add(code, "LOCATION_EXTRA", 0, "POS_FACEDOWN_DEFENSE", comment="extra ")
        for code in ps.get("extra_faceup", []):
            add(code, "LOCATION_EXTRA", 0, "POS_FACEUP", comment="extra face-up ")
        for m in sorted(ps.get("mzone", []), key=lambda x: x["seq"]):
            add(m["code"], "LOCATION_MZONE", m["seq"], MZONE_POS[m["position"]], proc=True,
                comment=f"monster zone {m['seq']} ")
            lines.append(f"placed[{c}][\"m{m['seq']}\"]=c")
            if "summon" in m:
                frm = m["summon"].get("from")
                loc = f",{LOC_CONST[frm]}" if frm else ""
                lines.append(f"Debug.PreSummon(c,{SUMMON_CONST[m['summon']['type']]}{loc})")
            for ct in m.get("counters", []):
                lines.append(f"Debug.PreAddCounter(c,{int(ct['type'], 16)},{ct['count']})")
            for code in m.get("overlay", []):
                lines.append(f"t=Debug.AddCard({code},{c},{c},LOCATION_MZONE,{m['seq']},POS_FACEUP_ATTACK)"
                             f" -- overlay {db.name(code)}")
                lines.append("if not t then error(\"overlay AddCard failed: " + str(code) + "\") end")
        for s in sorted(ps.get("szone", []), key=lambda x: x["seq"]):
            add(s["code"], "LOCATION_SZONE", s["seq"], ST_POS[s["position"]], comment=f"spell/trap zone {s['seq']} ")
            lines.append(f"placed[{c}][\"s{s['seq']}\"]=c")
            for ct in s.get("counters", []):
                lines.append(f"Debug.PreAddCounter(c,{int(ct['type'], 16)},{ct['count']})")
        if ps.get("fzone"):
            fz = ps["fzone"]
            add(fz["code"], "LOCATION_SZONE", 5, ST_POS[fz["position"]], comment="field zone ")
            for ct in fz.get("counters", []):
                lines.append(f"Debug.PreAddCounter(c,{int(ct['type'], 16)},{ct['count']})")
        for side, ent in enumerate(ps.get("pzone") or []):
            if ent is None:
                continue
            add(ent["code"], "LOCATION_PZONE", side, "POS_FACEUP", proc=True,
                comment=("left" if side == 0 else "right") + " pendulum zone ")
            for ct in ent.get("counters", []):
                lines.append(f"Debug.PreAddCounter(c,{int(ct['type'], 16)},{ct['count']})")
    # equips and continuous targets after every card exists
    for label in (0, 1):
        ps = sc["players"][label]
        c = core_player(label, fp)
        for s in ps.get("szone", []):
            src = f"placed[{c}][\"s{s['seq']}\"]"
            if "equip_to" in s:
                r = s["equip_to"]
                lines.append(f"if not Debug.PreEquip({src},placed[{core_player(r['player'], fp)}][\"m{r['seq']}\"]) "
                             f"then error(\"PreEquip failed: P{label} szone {s['seq']}\") end")
            for r in s.get("targets", []):
                key = ("m" if r["zone"] == "mzone" else "s") + str(r["seq"])
                lines.append(f"Debug.PreSetTarget({src},placed[{core_player(r['player'], fp)}][\"{key}\"])")
    lines.append("Debug.ReloadFieldEnd()")
    return "\n".join(lines) + "\n"


def start_options(sc=None):
    """Options for start_duel (and the .yrp header). sc=None keeps the historical default."""
    return (DUEL_RULE << 16) | duel_flags(sc)
