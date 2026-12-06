import json
import os
import unittest
from pathlib import Path

from ocgrepro.api import reproduce

ROOT = Path(__file__).resolve().parents[1]
ENGINE = str(Path(os.environ.get("OCG_REPRO_ROOT", ROOT / "build/out")))
CASES = ROOT / "other-bugs" / "3307"


class FusionMaterialTests(unittest.TestCase):
    def play(self, name):
        c = json.loads((CASES / (name + ".json")).read_bytes())
        actions = dict(c["actions"])
        actions.pop("snapshots", None)  # Extra observation request for tools/rulings/run_case.py
        result = reproduce(ENGINE, c["scenario"], actions)
        self.assertEqual(result["status"], "replayed")
        return result

    def test_sunrise_in_official_question(self):
        for name, offered in (("sunrise-field", False), ("sunrise-grave", True)):
            with self.subTest(name=name):
                r = self.play(name)
                prompt, = [d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "select_card"
                           and any(o.get("card") == 3642509 for o in d["decision"]["options"])]
                self.assertEqual(22908820 in [o.get("card") for o in prompt["options"]], offered)
                summoned = [e.get("card") for e in r["log"] if e["type"] == "spsummoning"]
                self.assertEqual(22908820 in summoned, offered)

    def test_super_polymerization_has_legal_materials(self):
        r = self.play("shared-dark")
        idle = next(d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "idle"
                    and d["decision"]["phase"] == "main1" and d["decision"]["player"] == 0)
        self.assertFalse(any(o.get("card") == 48130397 and o["cmd"] == "activate" for o in idle["options"]))
        r = self.play("phoenix-cyber-end")
        material = sorted(e["card"] for e in r["log"] if e["type"] == "move" and "material" in e.get("reason", []))
        self.assertEqual(material, sorted([60461804, 1546123]))
        self.assertIn(33166263, [e.get("card") for e in r["log"] if e["type"] == "spsummoning"])
