"""Run one sweep case and print a compact JSON summary.

usage: python3 run_case.py CASE.json [--full]
env:   OCG_REPRO_ROOT = engine build output (default build/out in this checkout)
       OCG_REPRO_SRC  = ocg-sim-core source dir   (default tools/rulings in this checkout)

CASE.json = {
  "qa_id": 24345,
  "scenario": {...ocg-repro-scenario/v1...},
  "actions":  {...ocg-repro-actions/v1...},
  "evidence":   [assertions proving the question's key situation really happened],
  "assertions": [assertions encoding the OFFICIAL answer]
}
Assertion types: everything in ocgrepro/assertions.py, plus
  {"type": "card_state", "card": C, "player": 0, "location": "mzone", "field": "attack", "value": 1500}
       optional "seq"; field is any key of a card in result["state"] (attack, defense, level, rank,
       position, disabled, counters, overlay, equip_target, controller, race, attribute, ...)
       bit flags: "has_bits": N and/or "lacks_bits": N instead of "value" (e.g. field type, lacks_bits 4 = not a Trap)
  {"type": "card_absent", "card": C}              card is in no location of either player
  {"type": "probe_offered", "index": 0, "value": false}  target offered (present/present_auto) or not (absent/not_reached)
  {"type": "offered_at_step", "step": 2, "card": C, "controller": 1, "location": "removed", "value": false}
       is C among the options of the decision consumed at setup step 2 (0-based)? (selectable range)
       optional exact filters on the option: "cmd", "seq", "direct" (attack options), "desc", "option";
       "match": {field: value} compares any other option field (e.g. announce options);
       "card" may be omitted: {"type":"offered_at_step","step":0,"cmd":"to_bp","value":false} = cannot enter the battle phase
  {"type": "event_match", "event": "win", "fields": {"player": 0}, "present": true}
       an event of that type whose listed fields all equal the values (who won, values carried by an event)
Added 2026-11-24 (HARNESS_V5.md):
  {"type": "decision_at_step", "step": 3, "prompt": 0, "match": {"min": 1, "max": 3, "cancelable": false, "finishable": false}}
       properties of the decision consumed at setup step `step` (prompt = which prompt of a step answered over
       several select_unselect prompts, default 0): any decision key (kind, player, min, max, cancelable,
       finishable, count, desc, passable ...) plus options_count / selected_count; or "field" + "value"
  {"type": "event_order", "first": SEL, "then": SEL}   SEL `first` happened before SEL `then`
  {"type": "prompt_between", "after": SEL, "before": SEL, "player": 0, "kinds": ["effect_yn"],
   "target": {"card": C}, "value": false}   check the recorded menus between two observed events
  {"type": "event_count", "event": "damage", ..., "after": SEL, "before": SEL, "count": 0}
       SEL = {"event": type, "fields": {...} (dict values match partially), "card": C, "turn": t, "phase": p,
              "at": battle timing, "seen_by": [players], "msg": "confirm_decktop", "nth": k}
             or an anchor {"snapshot": name} / {"step": k} (the moment that decision was asked)
  "snapshot": NAME on card_state / card_absent / card_count / lp / phase: check that snapshot's board
       (actions.snapshots: [{"name": NAME, "before_step": k} | {"name": NAME, "after_step": k}])
The summary never hides a failure: status, reason, every assertion with what the engine actually had.
"""
import json
import os
import sys

# The harness package (ocgrepro) comes from the ocg-sim-core working tree; the engine build stays the
# pinned sim-latest one (TASK.md). Both can be overridden with the environment variables.
SRC = os.environ.get("OCG_REPRO_SRC", os.path.dirname(os.path.abspath(__file__)))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "build", "out")))
sys.path.insert(0, SRC)
from ocgrepro.api import reproduce  # noqa: E402
from ocgrepro.assertions import check as base_check  # noqa: E402

LOCS = ("mzone", "szone", "hand", "grave", "removed", "extra", "deck")


def _cards(state, player, location):
    return [c for c in state["players"][str(player)][location] if c]


SNAPSHOT_TYPES = ("card_state", "card_absent", "card_count", "lp", "phase")
CONTEXT_KEYS = ("turn", "phase", "at", "msg")


def _partial(got, want):
    """want's dict values match a sub-dict (move.to = {"location": "removed"}); other values must be equal."""
    if isinstance(want, dict):
        return isinstance(got, dict) and all(_partial(got.get(k), w) for k, w in want.items())
    return got == want


def _info(result, i):
    info = result.get("log_info") or []
    return info[i] if i < len(info) else {}


def _sel_match(e, info, s):
    if e.get("type") != s.get("event"):
        return False
    if not all(_partial(e.get(k), v) for k, v in (s.get("fields") or {}).items()):
        return False
    if "card" in s:
        listed = [x.get("card") if isinstance(x, dict) else x for x in (e.get("cards") or [])]
        if e.get("card") != s["card"] and s["card"] not in listed:
            return False
    if any(k in s and info.get(k) != s[k] for k in CONTEXT_KEYS):
        return False
    if "seen_by" in s and sorted(info.get("seen_by") or []) != sorted(s["seen_by"]):
        return False
    return True


def _sel_hits(result, s):
    log = result.get("log") or []
    return [i for i, e in enumerate(log) if _sel_match(e, _info(result, i), s)]


def _sel_pos(result, s):
    """Position of a selector on the log: the index of its nth matching event, or, for an anchor, the
    moment a decision was asked (between log events log_pos-1 and log_pos, i.e. log_pos - 0.5). None = not found."""
    if "snapshot" in s:
        sn = (result.get("snapshots") or {}).get(s["snapshot"])
        return None if sn is None else sn["log_pos"] - 0.5
    if "step" in s:
        recs = [r for r in result.get("decisions") or [] if r.get("by") == "setup" and r.get("step") == s["step"]]
        return None if not recs else recs[0]["log_pos"] - 0.5
    hits = _sel_hits(result, s)
    k = s.get("nth", 0)
    return hits[k] if k < len(hits) else None


def _decision_view(d):
    view = {k: v for k, v in d.items() if k != "options"}
    opts = d.get("options") or []
    view["options_count"] = len(opts)
    view["selected_count"] = sum(1 for o in opts if o.get("selected"))
    return view


def check(result, a):
    t = a["type"]
    if "snapshot" in a and t in SNAPSHOT_TYPES:
        sn = (result.get("snapshots") or {}).get(a["snapshot"])
        if sn is None:
            return False, f"snapshot {a['snapshot']!r} was not taken"
        result = dict(result, state=sn["state"])
    if t == "decision_at_step":
        recs = [r for r in result.get("decisions") or [] if r.get("by") == "setup" and r.get("step") == a["step"]]
        k = a.get("prompt", 0)
        if k >= len(recs):
            return False, f"setup step {a['step']} prompt {k} was not reached ({len(recs)} prompt(s))"
        view = _decision_view(recs[k]["decision"])
        if "field" in a:
            got = view.get(a["field"])
            return got == a["value"], got
        got = {key: view.get(key) for key in a["match"]}
        return all(_partial(view.get(key), v) for key, v in a["match"].items()), got
    if t == "event_order":
        pf, pt = _sel_pos(result, a["first"]), _sel_pos(result, a["then"])
        return pf is not None and pt is not None and pf < pt, {"first": pf, "then": pt}
    if t == "prompt_between":
        from ocgrepro.harness import _probe_target_in, _prompt_target
        lo, hi = _sel_pos(result, a["after"]), _sel_pos(result, a["before"])
        if lo is None or hi is None or lo >= hi or not result.get("decisions"):
            return False, "the recorded decisions do not span both ordered anchors"
        kinds = set(a["kinds"])
        if not kinds or kinds - {"chain", "effect_yn", "yesno"} or "card" not in a["target"]:
            return False, "a card and at least one supported prompt kind are required"
        hits = []
        for row in result["decisions"]:
            d = row["decision"]
            if lo < row["log_pos"] - 0.5 < hi and d["player"] == a["player"] and d["kind"] in kinds:
                match = _probe_target_in if d["kind"] == "chain" else _prompt_target
                if match(d, a["target"])[0]:
                    hits.append(d["index"])
        return bool(hits) == a["value"], {"after": lo, "before": hi, "prompts": hits}
    if t == "event_count":
        sel = {k: v for k, v in a.items() if k not in ("type", "after", "before", "count")}
        lo = _sel_pos(result, a["after"]) if "after" in a else float("-inf")
        hi = _sel_pos(result, a["before"]) if "before" in a else float("inf")
        if lo is None or hi is None or lo >= hi:
            return False, "after/before anchors were missing or out of order"
        hits = [i for i in _sel_hits(result, sel) if lo < i < hi]
        return len(hits) == a["count"], {"count": len(hits), "at": hits[:8]}
    st = result.get("state")
    if t == "card_state":
        cs = [c for c in _cards(st, a["player"], a["location"]) if c["card"] == a["card"]
              and ("seq" not in a or c.get("seq") == a["seq"])]
        if not cs:
            return False, "card not found at that location"
        got = cs[0].get(a["field"])
        if "has_bits" in a or "lacks_bits" in a:
            # bit flags (type, attribute, race, position ...): all has_bits set, none of lacks_bits set
            if not isinstance(got, int):
                return False, got
            hb, lb = a.get("has_bits", 0), a.get("lacks_bits", 0)
            return (got & hb) == hb and not (got & lb), hex(got)
        return got == a["value"], got
    if t == "probe_offered":
        # value true: the target was offered (listed or chained automatically) in the probe interval;
        # value false: it was not (absent, or no window for that player/kind ever opened: not_reached)
        res = result["probes"][a["index"]]["result"]
        if res == "incomplete":
            return False, "incomplete (the interval did not finish; cannot decide)"
        offered = res in ("present", "present_auto")
        return offered == a["value"], res
    if t == "offered_at_step":
        # whether a card is among the options of the decision consumed at setup step `step` (0-based)
        recs = [r for r in result.get("decisions") or [] if r.get("by") == "setup" and r.get("step") == a["step"]]
        if not recs:
            return False, f"setup step {a['step']} was not reached"
        opts = recs[0]["decision"].get("options", [])
        hit = [o for o in opts if ("card" not in a or o.get("card") == a["card"])
               and ("controller" not in a or o.get("controller") == a["controller"])
               and ("location" not in a or o.get("from", o.get("location")) == a["location"])
               and all(o.get(k) == a[k] for k in ("cmd", "seq", "direct", "desc", "option") if k in a)
               and all(o.get(k) == v for k, v in (a.get("match") or {}).items())]
        listed = [(o.get("cmd"), o.get("card"), o.get("from", o.get("location")), o.get("controller")) for o in opts][:20]
        if "count" in a:   # 2026-11-24: how many options match (e.g. one effect offered twice)
            return len(hit) == a["count"], {"count": len(hit), "options": listed}
        return bool(hit) == a["value"], listed
    if t == "card_absent":
        where = [(p, loc) for p in ("0", "1") for loc in LOCS
                 for c in st["players"][p][loc] if c and c["card"] == a["card"]]
        return not where, where
    if t == "event_match":
        log = result.get("log") or []
        hits = [e for e in log if e["type"] == a["event"] and all(e.get(k) == v for k, v in a.get("fields", {}).items())]
        return bool(hits) == a.get("present", True), [{k: e.get(k) for k in list(a.get("fields", {}))[:6]} for e in
                                                     [x for x in log if x["type"] == a["event"]][:5]]
    if t == "event" and "card" in a:
        log = result.get("log") or []
        hits = [e for e in log if e["type"] == a["event"] and (e.get("card") == a["card"] or a["card"] in (e.get("cards") or []))]
        return bool(hits) == a["present"], len(hits)
    return base_check(result, a)


def check_all(result, assertions):
    out = []
    for a in assertions or []:
        try:
            ok, got = check(result, a)
        except (KeyError, TypeError, IndexError, ValueError) as e:
            ok, got = False, f"error: {e!r}"
        out.append({"a": a, "ok": ok, "got": got})
    return out


def board(state):
    if not state:
        return None
    b = {"turn": state["turn"], "turn_player": state["turn_player"], "phase": state["phase"]}
    for p in ("0", "1"):
        ps = state["players"][p]
        row = {"lp": ps["lp"]}
        for loc in LOCS:
            cs = [c for c in ps[loc] if c]
            if not cs or loc == "deck":
                if loc == "deck":
                    row["deck_n"] = len(cs)
                continue
            items = []
            for c in cs:
                s = f'{c["name"]}#{c["card"]}'
                if loc in ("mzone", "szone"):
                    s += f'@{c["seq"]}:{c["position"]}'
                    if c.get("attack") is not None:
                        s += f' {c["attack"]}/{c["defense"]}'
                    if c.get("disabled"):
                        s += " [无效]"
                    if c.get("overlay"):
                        s += f' X{len(c["overlay"])}'
                    if c.get("counters"):
                        s += f' C{c["counters"]}'
                items.append(s)
            row[loc] = items
        b["P" + p] = row
    return b


def events(log, limit=60, info=None):
    keep = []
    for i, e in enumerate(log or []):
        t = e.get("type")
        if t in ("reload_field",):
            continue
        s = {k: v for k, v in e.items() if k in ("type", "card", "name", "player", "from", "to", "reason",
                                                  "phase", "turn", "amount", "chain", "cards", "lp")}
        if t == "confirm" and info and i < len(info):
            s.update({k: info[i][k] for k in ("msg", "seen_by") if k in info[i]})
        keep.append(s)
    if len(keep) > limit:
        keep = keep[:limit // 2] + [{"type": f"... {len(keep) - limit} events omitted ..."}] + keep[-limit // 2:]
    return keep


def _short_failure(f):
    if not f:
        return None
    d = f.get("decision") or {}
    opts = [{k: o[k] for k in ("id", "cmd", "card", "name", "from", "controller", "seq", "desc", "place", "option") if k in o}
            for o in (d.get("options") or [])][:25]
    return {"reason": f.get("reason"), "step": f.get("step"), "step_spec": f.get("step_spec"), "detail": f.get("detail"),
            "pending_decision": {"kind": d.get("kind"), "player": d.get("player"), "hint": (d.get("hint") or {}).get("text"),
                                 "phase": d.get("phase"), "in_activation": d.get("in_activation"),
                                 "in_resolution": d.get("in_resolution"), "options": opts} if d else None,
            "probes": f.get("probes")}


def main(argv):
    path = argv[0]
    case = json.load(open(path, encoding="utf-8"))
    out = evaluate(case, ROOT, with_events="--events" in argv, full="--full" in argv)
    _print(out, argv)


def evaluate(case, root, with_events=False, full=False):
    r = reproduce(root, case["scenario"], case["actions"])
    argv = (["--events"] if with_events else []) + (["--full"] if full else [])
    out = {
        "qa_id": case.get("qa_id"),
        "status": r["status"],
        "reason_code": r.get("reason_code"),
        "errors": r.get("errors"),
        "failure": _short_failure(r.get("failure")),
        "decisions": len(r.get("decisions") or []),
        "probes": [{"result": p.get("result"), "card_level_only": p.get("card_level_only")} for p in (r.get("probes") or [])],
        "evidence": check_all(r, case.get("evidence")),
        "assertions": check_all(r, case.get("assertions")),
        "board": board(r.get("state")),
        "events": events(r.get("log"), info=r.get("log_info")) if "--events" in argv else f"{len(r.get('log') or [])} log entries (add --events to list them)",
        "versions": {k: (v[:7] if isinstance(v, str) else v) for k, v in (r.get("versions") or {}).items()
                     if k in ("core", "scripts", "database")},
    }
    if "snapshots" in r:   # only cases that ask for snapshots get this key
        out["snapshots"] = {name: {"at": {k: sn.get(k) for k in ("before_step", "after_step", "decision_kind",
                                                                 "decision_player", "log_pos") if k in sn},
                                   "board": board(sn["state"])} for name, sn in r["snapshots"].items()}
    # "this prompt never appears" cases: a probe that never saw its window may count as "not offered",
    # but only if the case asks for it and every setup step was actually executed
    f = r.get("failure") or {}
    if (r["status"] != "replayed" and case.get("allow_unreached_probes") and f.get("reason") == "probe_not_reached"
            and r.get("setup_consumed") == len(case["actions"].get("setup", []))):
        out["status"] = r["status"] = "replayed"
        out["note"] = "probe not reached accepted (allow_unreached_probes): read as 'never offered'"
        out["evidence"] = check_all(r, case.get("evidence"))
        out["assertions"] = check_all(r, case.get("assertions"))
    ev_ok = all(x["ok"] for x in out["evidence"]) and bool(out["evidence"])
    as_ok = all(x["ok"] for x in out["assertions"]) and bool(out["assertions"])
    if r["status"] != "replayed":
        verdict = "NOT_REPLAYED"
    elif not ev_ok:
        verdict = "EVIDENCE_FAILED"
    elif as_ok:
        verdict = "PASS"
    else:
        verdict = "MISMATCH"
    out["verdict"] = verdict
    if "--full" in argv:
        out["result"] = r
    return out


def _print(out, argv):
    if "--json" in argv:
        print(json.dumps(out, ensure_ascii=False, default=str))
        return
    for k, v in out.items():
        if k == "result":
            continue
        if k in ("evidence", "assertions"):
            print(f"{k}:")
            for x in v:
                print(f"  {'OK ' if x['ok'] else 'NG '} {json.dumps(x['a'], ensure_ascii=False, separators=(',', ':'))}  got={json.dumps(x['got'], ensure_ascii=False, default=str, separators=(',', ':'))[:300]}")
        else:
            print(f"{k}: {json.dumps(v, ensure_ascii=False, default=str, separators=(',', ':'))}")


if __name__ == "__main__":
    main(sys.argv[1:])
