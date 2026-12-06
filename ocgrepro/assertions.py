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
        optional "card_level_only", "declined_only", "automatic" (booleans), "declined_step" and
        "chosen_step" (int, or null for none), "chosen_forced" (boolean)
  {"type": "probe_same_card", "index": 0, "present": true, ...}
        an entry of the probe's same_card list with every given field: "kind" or "event", "player",
        "cmd" (of one of its options), "desc", "offered_desc", "offered_source", "origin"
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
        if "declined_only" in a:
            ok = ok and bool(p.get("declined_only")) == a["declined_only"]
        if "declined_step" in a:
            ok = ok and (p.get("declined") or {}).get("step") == a["declined_step"]
        if "automatic" in a:
            ok = ok and bool(p.get("automatic")) == a["automatic"]
        if "chosen_step" in a:
            ok = ok and (p.get("chosen") or {}).get("step") == a["chosen_step"]
        if "chosen_forced" in a:
            ok = ok and bool((p.get("chosen") or {}).get("forced")) == a["chosen_forced"]
        return ok, (f"probe {a['index']}: {p['result']} card_level_only={bool(p.get('card_level_only'))} "
                    f"declined_only={bool(p.get('declined_only'))} declined={p.get('declined')} "
                    f"automatic={bool(p.get('automatic'))} chosen={p.get('chosen')}")
    if t == "probe_same_card":
        seen = result["probes"][a["index"]].get("same_card") or []

        def fits(x):
            offered = x.get("offered") or {}
            return (all(x.get(k) == a[k] for k in ("kind", "event", "player", "desc", "origin") if k in a)
                    and ("cmd" not in a or any(o.get("cmd") == a["cmd"] for o in x.get("options", [])))
                    and ("offered_desc" not in a or offered.get("desc") == a["offered_desc"])
                    and ("offered_source" not in a or offered.get("source") == a["offered_source"]))
        return any(fits(x) for x in seen) == a.get("present", True), seen
    if t == "phase":
        got = st["phase"]
        return got == a["value"], got
    if t == "probe_window":
        # optional "offered": {"desc", "source"} of that window (what an activation offer was for)
        wins = result["probes"][a["index"]]["windows"]
        offered = lambda w: {k: (w.get("offered") or {}).get(k) for k in ("desc", "source")}
        got = [(w["kind"], w["contains_target"], offered(w)) for w in wins]
        return any(w["kind"] == a["kind"] and w["contains_target"] == a["contains_target"]
                   and ("offered" not in a or offered(w) == a["offered"]) for w in wins), got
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
    if t == "completion":
        got = (result.get("completion") or {}).get("kind")
        return got == a["kind"], got
    if t == "pending":
        # the decision the replay stopped at without an answer: null, or whether it has to be answered,
        # its kind, and (optionally) the card it names, its description number, the cards it offers
        pd = result.get("pending")
        if a.get("none"):
            return pd is None, pd
        d = (pd or {}).get("decision") or {}
        got = {"required": (pd or {}).get("required"), "decision_kind": d.get("kind"), "player": d.get("player"),
               "card": (d.get("card") or {}).get("card"), "desc": d.get("desc"),
               "offers": sorted(o["card"] for o in d.get("options", []) if o.get("card"))}
        return all(got[k] == a[k] for k in got if k in a), got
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
