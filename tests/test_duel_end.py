"""The duel-end event names why the duel ended (strings.conf !victory; review 2026-12-02).

The replay is frozen in tests/frozen/regression/R25.json (a monster Special Summoned by 魂之接力 leaves the field)."""
import json
import os
import unittest

from ocgrepro.api import reproduce

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))


class DuelEndTest(unittest.TestCase):
    def test_win_event_carries_the_reason(self):
        with open(os.path.join(HERE, "frozen", "regression", "R25.json"), encoding="utf-8") as f:
            t = json.load(f)
        r = reproduce(ROOT, t["scenario"], t["actions"])
        wins = [e for e in r["log"] if e["type"] == "win"]
        self.assertEqual(len(wins), 1)
        self.assertEqual(wins[0]["winner"], 1)
        self.assertEqual(wins[0]["win_type"], 0x1a)
        self.assertEqual(wins[0]["reason"], "「魂之接力」特殊胜利")


if __name__ == "__main__":
    unittest.main()
