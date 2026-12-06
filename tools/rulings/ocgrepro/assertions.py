"""Declarative assertions for frozen tests, evaluated on a reproduce() result.

Forms (players are question labels):
  {"type": "status", "value": "replayed"}
  {"type": "lp", "player": 0, "value": 7000}
  {"type": "card_count", "card": C, "player": 0, "location": "grave", "count": 1}
        location in mzone/szone/hand/grave/removed/extra/deck; optional "position"
  {"type": "event", "event": "chain_disabled", "present": true}          optional "card"
  {"type": "chaining_count", "card": C, "player": 0, "count": 2}
  {"type": "draw_count", "player": 1, "count": 1}
  {"type": "probe", "index": 0, "result": "absent"}
  {"type": "phase", "value": "main2"}
"""


def _count(state, card, player, location, position=None):
    n = 0
    for c in state["players"][str(player)][location]:
        if c and c["card"] == card and (position is None or c["position"] == position):
            n += 1
    return n


def check(result, a):
    t = a["type"]
    if t == "status":
        got = result["status"]
        return got == a["value"], got
    st = result.get("state")
    log = result.get("log") or []
    if t == "lp":
        got = st["players"][str(a["player"])]["lp"]
        return got == a["value"], got
    if t == "card_count":
        got = _count(st, a["card"], a["player"], a["location"], a.get("position"))
        return got == a["count"], got
    if t == "event":
        hits = [e for e in log if e["type"] == a["event"] and ("card" not in a or e.get("card") == a["card"])]
        return bool(hits) == a["present"], len(hits)
    if t == "chaining_count":
        got = sum(1 for e in log if e["type"] == "chaining" and e["card"] == a["card"]
                  and ("player" not in a or e["player"] == a["player"]))
        return got == a["count"], got
    if t == "draw_count":
        got = sum(len(e["cards"]) for e in log if e["type"] == "draw" and e["player"] == a["player"])
        return got == a["count"], got
    if t == "probe":
        p = result["probes"][a["index"]]
        ok = p["result"] == a["result"]
        if "card_level_only" in a:
            ok = ok and bool(p.get("card_level_only")) == a["card_level_only"]
        return ok, f"probe {a['index']}: {p['result']} card_level_only={bool(p.get('card_level_only'))}"
    if t == "phase":
        got = st["phase"]
        return got == a["value"], got
    if t == "probe_window":
        wins = result["probes"][a["index"]]["windows"]
        got = [(w["kind"], w["contains_target"]) for w in wins]
        return any(w["kind"] == a["kind"] and w["contains_target"] == a["contains_target"] for w in wins), got
    if t == "failure":
        f = result.get("failure") or {}
        dec = f.get("decision") or {}
        got = {"reason": f.get("reason"), "decision_kind": dec.get("kind"),
               "forced_options": sum(1 for o in dec.get("options", []) if o.get("forced"))}
        ok = got["reason"] == a["reason"] and ("decision_kind" not in a or got["decision_kind"] == a["decision_kind"]) \
            and ("forced_options" not in a or got["forced_options"] == a["forced_options"])
        return ok, got
    if t == "chaining_order":
        got = [e["card"] for e in log if e["type"] == "chaining"]
        return got == a["cards"], got
    raise ValueError(f"unknown assertion type {t}")


def check_all(result, assertions):
    out = []
    for a in assertions:
        try:
            ok, got = check(result, a)
        except (KeyError, TypeError, IndexError) as e:
            ok, got = False, f"error: {e!r}"
        out.append({"assertion": a, "ok": ok, "got": got})
    return out
