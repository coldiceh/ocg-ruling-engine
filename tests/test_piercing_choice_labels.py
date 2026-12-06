import json
import os
import unittest
from pathlib import Path

from ocgrepro.api import reproduce

ROOT = Path(__file__).resolve().parents[1]
ENGINE = Path(os.environ.get("OCG_REPRO_ROOT", ROOT / "build/out"))
CASES = ROOT / "issues" / "18887" / "cases"


class PiercingChoiceTests(unittest.TestCase):
    def test_each_label_selects_its_own_damage(self):
        labels = {28016193 * 16: "山铜狂战士的双倍贯穿伤害",
                  97687912 * 16: "流星直击的通常贯穿伤害"}
        for filename, code, amount in (("auto-a-after.json", 97687912, 900),
                                       ("choose-double-piercing.json", 28016193, 1800)):
            with self.subTest(filename=filename):
                case = json.loads((CASES / filename).read_bytes())
                out = reproduce(str(ENGINE), case["scenario"], case["actions"])
                self.assertEqual(out["status"], "replayed")
                menus = [d for d in out["decisions"] if d["decision"]["kind"] == "select_option"]
                self.assertEqual(len(menus), 1)
                menu = menus[0]
                opts = menu["decision"]["options"]
                self.assertEqual({v["option"]: v["desc_text"] for v in opts}, labels)
                self.assertEqual(opts[menu["choice"][0]]["option"], code * 16)
                self.assertEqual(out["state"]["players"]["1"]["lp"], 8000 - amount)
