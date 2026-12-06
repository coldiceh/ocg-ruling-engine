import tempfile
import unittest
from pathlib import Path

from tools.verify_release import check_source_mirror


class ReleaseSourceMirrorTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)
        self.base = {"src/core/field.cpp": b"old", "script/unchanged.lua": b"keep",
                     "script/removed.lua": b"removed"}
        self.built = {"src/core/field.cpp": b"new", "script/unchanged.lua": b"keep",
                      "script/new.lua": b"added", "db/cards.cdb": b"updated database"}
        for name, data in [("core/field.cpp", b"new"), ("script/new.lua", b"added")]:
            target = self.root / name
            target.parent.mkdir()
            target.write_bytes(data)

    def test_exact_copy_of_changed_sources(self):
        self.assertEqual(check_source_mirror(self.root, self.base, self.built), 2)

    def test_stale_copy_of_core(self):
        (self.root / "core/field.cpp").write_bytes(b"old")
        with self.assertRaisesRegex(ValueError, "field.cpp differs"):
            check_source_mirror(self.root, self.base, self.built)

    def test_missing_and_extra_files(self):
        (self.root / "script/new.lua").rename(self.root / "script/removed.lua")
        with self.assertRaisesRegex(ValueError, r"Missing .*script/new.lua.*extra .*script/removed.lua"):
            check_source_mirror(self.root, self.base, self.built)
