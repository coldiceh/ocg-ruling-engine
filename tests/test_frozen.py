"""Frozen tests: every tests/frozen/**/*.json must
  1. satisfy all its assertions,
  2. produce the recorded log digest (expected_log_sha256),
  3. produce the same log when run a second time, and
  4. produce the same log when replayed from the recorded response bytes alone.

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_frozen
"""
import glob
import json
import os
import unittest

from ocgrepro.api import replay_responses, reproduce
from ocgrepro.assertions import check_all
from ocgrepro.core import Runtime

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
FILES = sorted(glob.glob(os.path.join(HERE, "frozen", "**", "*.json"), recursive=True))


def setUpModule():
    v = Runtime.get(ROOT).versions()
    print(f"\nversions: core {v['core']} | scripts {v['scripts']} | database {v['database']} | lua {v['lua']}")
    print(f"libocgcore.so sha256 {v['sha256']['libocgcore.so']}")


class Frozen(unittest.TestCase):
    pass


def _make(path):
    def test(self):
        with open(path, encoding="utf-8") as f:
            t = json.load(f)
        r1 = reproduce(ROOT, t["scenario"], t["actions"])
        failed = [x for x in check_all(r1, t["assertions"]) if not x["ok"]]
        self.assertFalse(failed, f"{t['id']} assertions failed: {failed}")
        self.assertEqual(r1["log_sha256"], t["expected_log_sha256"], f"{t['id']}: log differs from the frozen digest")
        r2 = reproduce(ROOT, t["scenario"], t["actions"])
        self.assertEqual(r1["log_sha256"], r2["log_sha256"], f"{t['id']}: second run differs")
        self.assertEqual(r1["responses"], r2["responses"], f"{t['id']}: response bytes differ between runs")
        rep = replay_responses(ROOT, t["scenario"], r1["responses"])
        self.assertEqual(rep["log_sha256"], r1["log_sha256"], f"{t['id']}: replay from responses differs")
    return test


for _p in FILES:
    _name = "test_" + os.path.relpath(_p, os.path.join(HERE, "frozen")).replace(os.sep, "_").replace(".json", "")
    setattr(Frozen, _name, _make(_p))


if __name__ == "__main__":
    unittest.main()
