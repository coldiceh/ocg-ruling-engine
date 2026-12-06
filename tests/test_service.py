"""Engine JSON operations used by the stage-2 batch (and later the HTTP service)."""
import os
import unittest

from ocgrepro.service import handle

ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(os.path.dirname(__file__), "..", "build", "out"))


class ServiceTest(unittest.TestCase):
    def test_cards(self):
        cards = handle({"op": "cards", "codes": [14558127, 99999999]}, ROOT)["cards"]
        self.assertEqual(cards[0]["name"], "灰流丽")
        self.assertIn("调整", cards[0]["types"])
        self.assertFalse(cards[1]["exists"])

    def test_exact_names_and_setnames(self):
        self.assertEqual(handle({"op": "names", "names": ["激流葬"]}, ROOT)["names"]["激流葬"], [53582587])
        self.assertEqual(handle({"op": "names", "names": ["增援的军队"]}, ROOT)["names"]["增援的军队"], [])
        got = handle({"op": "setnames", "names": ["斩机", "不存在的字段"]}, ROOT)["setnames"]
        self.assertEqual(got, {"斩机": True, "不存在的字段": False})

    def test_related_is_exact_only(self):
        rel = handle({"op": "related", "codes": [73090586]}, ROOT)["related"]
        refs = {e["ref"]: e for e in rel}
        self.assertIn("盈彩月夜", refs)
        self.assertEqual(refs["盈彩月夜"]["kind"], "archetype")
        self.assertNotIn(73090586, [c["code"] for c in refs["盈彩月夜"]["cards"]])

    def test_reproduce_isolated(self):
        import json
        with open(os.path.join(os.path.dirname(__file__), "frozen", "probe", "P02.json"), encoding="utf-8") as f:
            doc = json.load(f)
        res = handle({"op": "reproduce", "scenario": doc["scenario"], "actions": doc["actions"]}, ROOT)["result"]
        self.assertEqual(res["status"], "replayed")
        self.assertEqual(res["probes"][0]["result"], "present")
        self.assertIn("【引擎复现】", res["rendered_zh"])


if __name__ == "__main__":
    unittest.main()
