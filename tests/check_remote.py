"""Run every frozen test against a running engine service (for example the Cloud Run deployment)
and compare assertions and log digests with the frozen values.

  ENGINE_URL=https://... ENGINE_SHARED_SECRET=... python3 -m tests.check_remote

The secret is read from the environment only (never pass it as an argument). Exit status 0 when
every file passes; the report lists each file with its result. No model calls are made.
"""
import glob
import json
import os
import sys
import urllib.error
import urllib.request

from ocgrepro.assertions import check_all

HERE = os.path.dirname(os.path.abspath(__file__))
FILES = sorted(glob.glob(os.path.join(HERE, "frozen", "**", "*.json"), recursive=True))


def post(url, secret, op, body, timeout=90):
    req = urllib.request.Request(f"{url.rstrip('/')}/v1/{op}", data=json.dumps(body).encode("utf-8"), method="POST",
                                 headers={"content-type": "application/json", "x-engine-secret": secret})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return json.loads(resp.read().decode("utf-8"))


def main():
    url = os.environ.get("ENGINE_URL", "").strip()
    secret = os.environ.get("ENGINE_SHARED_SECRET", "")
    if not url or not secret:
        print("set ENGINE_URL and ENGINE_SHARED_SECRET in the environment", file=sys.stderr)
        return 2
    with urllib.request.urlopen(f"{url.rstrip('/')}/health", timeout=60) as resp:
        health = json.loads(resp.read().decode("utf-8"))
    v = health.get("versions") or {}
    print(f"health ok={health.get('ok')} core={str(v.get('core'))[:7]} scripts={str(v.get('scripts'))[:7]} "
          f"scripts_888={str(v.get('scripts_888'))[:7]} prerelease={str(v.get('prerelease'))[:7]} "
          f"database={str(v.get('database'))[:7]} lua={v.get('lua')} schemas={health.get('schemas')}")
    failures = 0
    results = {}
    for path in FILES:
        with open(path, encoding="utf-8") as f:
            t = json.load(f)
        try:
            res = post(url, secret, "reproduce", {"scenario": t["scenario"], "actions": t["actions"]})["result"]
        except (urllib.error.URLError, KeyError, ValueError) as e:
            failures += 1
            print(f"FAIL {t['id']}: request failed ({type(e).__name__})")
            continue
        results[t["id"]] = res
        failed = [x for x in check_all(res, t["assertions"]) if not x["ok"]]
        digest_ok = res.get("log_sha256") == t["expected_log_sha256"]
        if failed or not digest_ok:
            failures += 1
            print(f"FAIL {t['id']}: assertions {failed or 'ok'}; log digest {'ok' if digest_ok else 'differs'}")
        else:
            print(f"ok   {t['id']}")
    print(f"{len(FILES) - failures}/{len(FILES)} frozen tests passed against {url}")
    live_failures = live_checks(url, secret, results)
    return 0 if failures == 0 and live_failures == 0 else 1


KURIBOH, GUNNER, CROSSOUT, UMI, OCEAN = 40640057, 85087012, 65681983, 22702055, 295517


def _scenario(p0):
    base = {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 3}
    return {"schema": "ocg-repro-scenario/v1", "seed": 7, "first_player": 0, "players": [{**base, **p0}, dict(base)]}


def _actions(*steps):
    return {"schema": "ocg-repro-actions/v1", "setup": list(steps), "probes": []}


def live_checks(url, secret, results):
    """Behaviour no frozen test covers (2026-10-18, tests/test_announce.py): an announce_number step declares
    the number it names, and the Chinese replay writes declarations and probe chain states; later additions
    are dated in each block."""
    checks = []
    try:
        gunner = post(url, secret, "reproduce", {
            "scenario": _scenario({"deck": [KURIBOH] * 6, "mzone": [{"seq": 0, "code": GUNNER, "position": "faceup_attack"}]}),
            "actions": _actions({"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": GUNNER}},
                                {"player": 0, "decision": "announce_number", "choose": {"value": 1}})})["result"]
        sent = sum(1 for e in gunner.get("log") or [] if e.get("type") == "move"
                   and (e.get("from") or {}).get("location") == "deck" and (e.get("to") or {}).get("location") == "grave")
        checks.append(("announce_number 1 sends one card, replay says 宣言数字 → 1",
                       gunner.get("status") == "replayed" and sent == 1 and "宣言数字 → 1" in gunner.get("rendered_zh", "")))
        crossout = post(url, secret, "reproduce", {
            "scenario": _scenario({"hand": [CROSSOUT], "deck": [OCEAN] + [KURIBOH] * 4}),
            "actions": _actions(
                {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CROSSOUT}},
                {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
                {"player": 0, "decision": "announce_card", "choose": {"value": UMI}},
                {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": OCEAN, "from": "deck"}]}})})["result"]
        checks.append(("announce_card written as 「海」",
                       crossout.get("status") == "replayed" and "宣言卡名 → 「海」" in crossout.get("rendered_zh", "")))
    except (urllib.error.URLError, KeyError, ValueError) as e:
        checks.append((f"declaration requests ({type(e).__name__})", False))
    p08 = (results.get("P08") or {}).get("rendered_zh", "")
    checks.append(("P08 probe windows show 连锁 1 处理前 / 连锁处理完毕后",
                   "伤害计算前，连锁 1 处理前" in p08 and "伤害计算前，连锁处理完毕后" in p08))
    try:
        p02 = json.load(open(os.path.join(HERE, "frozen", "probe", "P02.json"), encoding="utf-8"))
        acts = json.loads(json.dumps(p02["actions"]))
        acts["probes"][0]["decision_kind"] = "effect_yn"
        res = post(url, secret, "reproduce", {"scenario": p02["scenario"], "actions": acts})["result"]
        checks.append(("an effect_yn probe finds the asked card (P02 as effect_yn)",
                       [p.get("result") for p in res.get("probes") or []] == ["present"]))
    except (OSError, urllib.error.URLError, KeyError, ValueError) as e:
        checks.append((f"effect_yn probe request ({type(e).__name__})", False))
    try:
        # a probe target naming where the card is (2026-10-18; earlier engines answer invalid_input):
        # 神艺学的厚涂-夺还- answering 增殖的G needs a face-up Fusion monster to banish
        recapture, sophia, maxx = 44654994, 74631897, 23434538
        seen = []
        for position in ("facedown_defense", "faceup_attack"):
            sc = _scenario({"deck": [KURIBOH] * 5, "mzone": [{"seq": 0, "code": sophia, "position": position}],
                            "szone": [{"seq": 0, "code": recapture, "position": "facedown"}]})
            sc["players"][1] = {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 5, "hand": [maxx]}
            acts = _actions({"player": 0, "decision": "idle", "choose": {"cmd": "to_bp"}},
                            {"player": 1, "decision": "chain", "choose": {"card": maxx, "from": "hand"}})
            acts["probes"] = [{"after": 2, "player": 0, "decision_kind": "chain", "target": {"card": recapture, "from": "szone"}}]
            res = post(url, secret, "reproduce", {"scenario": sc, "actions": acts})["result"]
            seen.append([p.get("result") for p in res.get("probes") or []])
        checks.append(("a probe target may name the card's zone (夺还: face-down absent, face-up present)",
                       seen == [["absent"], ["present"]]))
    except (urllib.error.URLError, KeyError, ValueError) as e:
        checks.append((f"probe target zone request ({type(e).__name__})", False))
    try:
        # graveyard cards count as properly summoned (2026-10-19; earlier engines never offer the trigger, the
        # setup stops at step 6 with not_found): the opponent's 赐炎之咎姬 ③ revives the Link monster itself
        from tests.test_scenario_proc import SETUP, scenario as kyuuki_scenario
        acts = {"schema": "ocg-repro-actions/v1", "setup": SETUP, "probes": [
            {"after": len(SETUP), "player": 0, "decision_kind": "chain", "target": {"card": 2772337, "from": "grave"}}]}
        res = post(url, secret, "reproduce", {"scenario": kyuuki_scenario(), "actions": acts})["result"]
        revived = any(e.get("type") == "move" and e.get("card") == 2772337 and (e.get("from") or {}).get("location") == "grave"
                      and (e.get("to") or {}).get("location") == "mzone" for e in res.get("log") or [])
        checks.append(("a Link monster in the graveyard revives itself (赐炎之咎姬 ③; ours not offered: absent)",
                       res.get("status") == "replayed" and revived and [p.get("result") for p in res.get("probes") or []] == ["absent"]))
    except (urllib.error.URLError, KeyError, ValueError) as e:
        checks.append((f"graveyard revival request ({type(e).__name__})", False))
    try:
        # the end state says whether a field card is negated (2026-10-20; earlier engines have no `disabled`):
        # 虹之衣's negation of the attacked monster stays after the attack is cancelled on replay
        from tests.test_state_disabled import ATTACK, REPLAY_THEN_CANCEL, RED_DRAGON, scenario as veil_scenario
        res = post(url, secret, "reproduce", {"scenario": veil_scenario(), "actions": {
            "schema": "ocg-repro-actions/v1", "setup": ATTACK + REPLAY_THEN_CANCEL, "probes": []}})["result"]
        dragon = next((c for c in ((res.get("state") or {}).get("players") or {}).get("1", {}).get("mzone") or []
                       if c and c.get("card") == RED_DRAGON), {})
        checks.append(("the end state marks a negated monster (虹之衣 after a cancelled replay: disabled true)",
                       res.get("status") == "replayed" and dragon.get("disabled") is True))
    except (urllib.error.URLError, KeyError, ValueError) as e:
        checks.append((f"negation state request ({type(e).__name__})", False))
    try:
        # Use a normal monster for the scriptless case. An effect card can acquire a script upstream.
        cards = post(url, secret, "cards", {"codes": [13179332, 14558127]})["cards"]
        checks.append(("a normal monster has no script or twin; Ash Blossom uses its stable script",
                       cards[0].get("code") == 13179332 and cards[0].get("exists") is True
                       and "通常" in cards[0].get("types", []) and cards[0].get("script", "missing") is None
                       and "twin" not in cards[0] and cards[1].get("code") == 14558127
                       and cards[1].get("script") == "stable"))
    except (urllib.error.URLError, KeyError, ValueError, IndexError) as e:
        checks.append((f"stable pool request ({type(e).__name__})", False))
    for name, ok in checks:
        print(f"{'ok  ' if ok else 'FAIL'} live: {name}")
    failed = sum(1 for _, ok in checks if not ok)
    print(f"{len(checks) - failed}/{len(checks)} live checks passed")
    return failed


if __name__ == "__main__":
    sys.exit(main())
