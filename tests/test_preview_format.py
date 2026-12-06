import struct
import unittest
from tools.video.verify_previews import gif_timing, movie_duration


def animation(delay=8):
    header = b"GIF89a" + struct.pack("<HHBBB", 1, 1, 128, 0, 0) + bytes(6)
    loop = b"\x21\xff\x0bNETSCAPE2.0\x03\x01\x00\x00\x00"
    frame = b"\x21\xf9\x04\x00" + struct.pack("<H", delay) + b"\x00\x00"
    frame += b"\x2c" + struct.pack("<HHHHB", 0, 0, 1, 1, 0) + b"\x02\x02\x44\x01\x00"
    return header + loop + frame * 2 + b"\x3b"


class PreviewFormatTests(unittest.TestCase):
    def test_reads_encoded_frame_times(self):
        self.assertEqual(gif_timing(animation()), (0.16, 2))
        self.assertEqual(gif_timing(animation(24)), (0.48, 2))

    def test_rejects_truncation_and_zero_delay(self):
        for data in (animation()[:-1], animation(0), animation()[:32]):
            with self.subTest(size=len(data)), self.assertRaises(ValueError):
                gif_timing(data)

    def test_movie_header_versions(self):
        def box(tag, data):
            return struct.pack(">I4s", len(data)+8, tag) + data
        for v, framing in ((0, bytes(12)+struct.pack(">II", 1000, 1250)),
                           (1, bytes([1])+bytes(19)+struct.pack(">IQ", 1000, 1250))):
            with self.subTest(version=v):
                self.assertEqual(movie_duration(box(b"moov", box(b"mvhd", framing))), 1.25)
