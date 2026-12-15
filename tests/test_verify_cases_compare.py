"""tools/verify_cases.py --compare: of the issues that also pass without the fixes, which still carry a
change of this repository (the fix may be withdrawn) and which carry none any more (nothing to withdraw)."""
import tempfile
import unittest
from pathlib import Path

from tools.verify_cases import fix_paths, still_carried


class StillCarriedTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.engine, self.other = Path(self.tmp.name) / "engine", Path(self.tmp.name) / "other"
        for root in (self.engine, self.other):
            (root / "script").mkdir(parents=True)
            (root / "src" / "core").mkdir(parents=True)
            (root / "script" / "c1.lua").write_bytes(b"same script")
            (root / "src" / "core" / "field.cpp").write_bytes(b"same core")

    def test_same_files_carry_nothing(self):
        self.assertFalse(still_carried(["script/c1.lua", "src/core/field.cpp"], self.engine, self.other))

    def test_changed_script_is_carried(self):
        (self.engine / "script" / "c1.lua").write_bytes(b"fixed script")
        self.assertTrue(still_carried(["script/c1.lua"], self.engine, self.other))

    def test_one_changed_file_of_several_is_carried(self):
        (self.engine / "src" / "core" / "field.cpp").write_bytes(b"fixed core")
        self.assertTrue(still_carried(["script/c1.lua", "src/core/field.cpp"], self.engine, self.other))

    def test_what_cannot_be_compared_counts_as_carried(self):
        self.assertTrue(still_carried([], self.engine, self.other))
        self.assertTrue(still_carried(["script/c2.lua"], self.engine, self.other))
        (self.engine / "script" / "c2.lua").write_bytes(b"only in the fixed build")
        self.assertTrue(still_carried(["script/c2.lua"], self.engine, self.other))


class FixPathsTests(unittest.TestCase):
    def test_scripts_and_core_files(self):
        self.assertEqual(fix_paths("14833"), ["script/c2295831.lua"])
        paths = fix_paths("12645")
        for expected in ("script/utility.lua", "src/core/libeffect.cpp", "src/core/scriptlib.h"):
            self.assertIn(expected, paths)


if __name__ == "__main__":
    unittest.main()
