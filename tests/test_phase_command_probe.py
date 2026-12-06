"""Probe targets that are phase commands (review 2026-12-02): {cmd: to_bp | to_m2 | to_ep} without a card.

The replay itself is frozen in tests/frozen/regression/R24.json; these tests hold the request checks."""
import os
import unittest

from ocgrepro.api import reproduce
from ocgrepro.core import Runtime
from ocgrepro.render_zh import render

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
FILL = [13179332, 756652, 1761063, 1184620, 549481]
LIZARD, VOLCANIC = 15480588, 32543380


def scenario():
    side = lambda code: {"mzone": [{"seq": 0, "code": code, "position": "faceup_attack"}], "lp": 8000,
                         "draw_count": 0, "deck": list(FILL)}
    return {"schema": "ocg-repro-scenario/v1", "seed": 2026, "first_player": 1, "players": [side(VOLCANIC), side(LIZARD)]}


def probe_only(target, kind="idle"):
    return {"schema": "ocg-repro-actions/v1", "setup": [],
            "probes": [{"after": 0, "player": 1, "decision_kind": kind, "target": target}]}


class PhaseCommandProbeTest(unittest.TestCase):
    def test_scenario_first_turn_battle_phase_and_default(self):
        for flag, expected in ((None, True), (True, True), (False, False)):
            with self.subTest(first_turn_attack=flag):
                sc = scenario()
                if flag is not None:
                    sc["first_turn_attack"] = flag
                ac = {"schema": "ocg-repro-actions/v1", "setup": [
                    {"player": 1, "decision": "idle", "choose": {"cmd": "to_ep"}}], "probes": []}
                out = reproduce(ROOT, sc, ac)
                self.assertEqual(out["status"], "replayed")
                idle = next(d["decision"] for d in out["decisions"]
                            if d["decision"]["kind"] == "idle" and d["decision"]["turn"] == 1)
                self.assertEqual("to_bp" in [x["cmd"] for x in idle["options"]], expected)

    def test_phase_command_without_card_is_observed(self):
        r = reproduce(ROOT, scenario(), probe_only({"cmd": "to_ep"}))
        self.assertEqual(r["status"], "replayed")
        self.assertEqual(r["probes"][0]["result"], "present")
        self.assertNotIn("same_card", {k for k, v in r["probes"][0].items() if v})

    def test_the_summary_names_the_phase_command(self):
        # the worker renders every result; a probe without a card crashed it (engine_error) before 2026-12-02
        r = reproduce(ROOT, scenario(), probe_only({"cmd": "to_ep"}))
        text = render(r, Runtime.get(ROOT).db)
        self.assertIn("进入结束阶段", text)

    def test_a_target_without_card_must_be_a_phase_command(self):
        r = reproduce(ROOT, scenario(), probe_only({"cmd": "summon"}))
        self.assertEqual(r["status"], "invalid_input")
        self.assertTrue(any("does not match any allowed form" in e for e in r["errors"]), r["errors"])

    def test_a_phase_command_names_no_card(self):
        r = reproduce(ROOT, scenario(), probe_only({"cmd": "to_ep", "card": LIZARD}))
        self.assertEqual(r["status"], "invalid_input")
        self.assertTrue(any("names no card" in e for e in r["errors"]), r["errors"])

    def test_a_phase_command_the_window_never_offers_is_refused(self):
        r = reproduce(ROOT, scenario(), probe_only({"cmd": "to_m2"}))
        self.assertEqual(r["status"], "invalid_input")
        self.assertTrue(any("never offered by a decision of kind idle" in e for e in r["errors"]), r["errors"])


if __name__ == "__main__":
    unittest.main()
