import lzma
import struct
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools.rulings import export_replay as yrp


class PuzzleRecordingTests(unittest.TestCase):
    def sample(self, path, compressed):
        script = b"./single/example.lua"
        data = bytes(96) + struct.pack("<H", len(script)) + script + b"\x04\x01\x00\x00\x00"
        flags = yrp.REPLAY_SINGLE_MODE | yrp.REPLAY_UNIFORM
        length = 0
        props = bytes(8)
        if compressed:
            flags |= yrp.REPLAY_COMPRESSED
            length = len(data)
            props = bytes([2*45 + 2]) + struct.pack("<I", 1 << 20) + bytes(3)
            data = lzma.compress(data, format=lzma.FORMAT_RAW, filters=[
                dict(id=lzma.FILTER_LZMA1, dict_size=1 << 20, lc=2, lp=0, pb=2)])
        header = struct.pack("<6I", yrp.REPLAY_ID_YRP2, yrp.PRO_VERSION, flags, 0, length, 0)
        path.write_bytes(header + props + bytes(48) + data)

    def test_client_and_compressed_headers(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "example.yrp"
            for compressed in (True, False):
                with self.subTest(compressed=compressed):
                    self.sample(p, compressed)
                    result = yrp.read_yrp(p)
                    self.assertEqual(result["script"], "./single/example.lua")
                    self.assertEqual(result["responses"], [struct.pack("<i", 1)])
            p.write_bytes(p.read_bytes()[:-1])
            with self.assertRaises(ValueError):
                yrp.read_yrp(p)

    def test_divergent_replay_does_not_pass_export(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "in.json"
            p.write_text('{"scenario": {}, "actions": {}}', encoding="utf-8")
            original = dict(status="replayed", puzzle_lua="-- fixture", responses=[], log=[{"type": "win"}])
            with patch.object(yrp, "reproduce", return_value=original), \
                 patch.object(yrp, "replay_responses", return_value={"log": []}):
                self.assertFalse(yrp.export(p, tmp, tmp)["ok"])
