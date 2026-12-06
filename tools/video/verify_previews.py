"""Read GIF frame times and check each issue's previews against the source recordings."""
import hashlib
import json
import struct


def gif_timing(data):
    if len(data) < 14 or data[:6] not in (b"GIF87a", b"GIF89a"):
        raise ValueError("Invalid GIF header")
    w, h, packed = struct.unpack_from("<HHB", data, 6)
    pos = 13 + (3 << ((packed & 7) + 1) if packed & 128 else 0)
    delays = []
    delay = loop = None

    def blocks(at):
        while at < len(data):
            n = data[at]
            at += 1
            if n == 0:
                return at
            at += n
        raise ValueError("Truncated GIF data")

    while pos < len(data):
        tag = data[pos]
        pos += 1
        if tag == 0x3B:
            if pos != len(data) or not w or not h or len(delays) < 2 or loop != 0:
                raise ValueError("Expected a complete looping animation")
            return sum(delays) / 100, len(delays)
        if tag == 0x21 and pos < len(data):
            label = data[pos]
            pos += 1
            if label == 0xF9:
                if data[pos:pos+1] != b"\x04" or pos + 6 > len(data) or data[pos+5]:
                    raise ValueError("Invalid GIF graphic control")
                delay = int.from_bytes(data[pos+2:pos+4], "little")
            elif label == 0xFF and data[pos:pos+12] in (b"\x0bNETSCAPE2.0", b"\x0bANIMEXTS1.0"):
                if data[pos+12:pos+14] != b"\x03\x01" or pos + 17 > len(data):
                    raise ValueError("Invalid GIF loop block")
                loop = int.from_bytes(data[pos+14:pos+16], "little")
        elif tag == 0x2C and pos + 9 < len(data):
            flags = data[pos+8]
            pos += 10 + (3 << ((flags & 7) + 1) if flags & 128 else 0)
            if not delay:
                raise ValueError("Missing GIF frame delay")
            delays.append(delay)
            delay = None
        else:
            raise ValueError("Unrecognized or incomplete GIF block")
        pos = blocks(pos)
    raise ValueError("Missing GIF trailer")


def movie_duration(data):
    def boxes(start, end):
        while start + 8 <= end:
            size, typ = struct.unpack_from(">I4s", data, start)
            hdr = 8
            if size == 1:
                if start + 16 > end:
                    raise ValueError("Truncated MP4 box")
                size = struct.unpack_from(">Q", data, start+8)[0]
                hdr = 16
            if size == 0:
                size = end-start
            if not hdr <= size <= end-start:
                raise ValueError("Invalid MP4 box length")
            yield typ, start+hdr, start+size
            start += size

    for typ, lo, hi in boxes(0, len(data)):
        if typ != b"moov":
            continue
        for typ, pos, end in boxes(lo, hi):
            if typ != b"mvhd" or pos >= end:
                continue
            version = data[pos]
            offset, fmt = (20, ">IQ") if version == 1 else (12, ">II")
            if version not in (0, 1) or pos+offset+struct.calcsize(fmt) > end:
                raise ValueError("Invalid MP4 movie header")
            scale, duration = struct.unpack_from(fmt, data, pos+offset)
            if not scale or not duration:
                raise ValueError("MP4 has no duration")
            return duration / scale
    raise ValueError("Missing MP4 movie header")


def check_previews(folder):
    meta = folder / "video.json"
    records = json.loads(meta.read_bytes()) if meta.exists() else None
    result = {}
    variants = {"before": {}, "after": {}} if records is None else {k: records[k] for k in ("before", "after")}
    for name, record in (records or {}).get("alternatives", {}).items():
        if not name.startswith("after-") or not all(c.isascii() and (c.islower() or c.isdigit() or c == "-") for c in name):
            raise ValueError(f"{folder.name}: invalid alternate recording name")
        variants[name] = record
    for side, rec in variants.items():
        gif_name = side + ".gif"
        source = rec.get("gif_source_file", side + ".mp4")
        if source not in (side+".mp4", "interactive_"+side+".mp4"):
            raise ValueError(f"{folder.name}/{side}: wrong source recording")
        b, src = (folder/gif_name).read_bytes(), (folder/source).read_bytes()
        elapsed, frames = gif_timing(b)
        total = movie_duration(src)
        start = rec.get("gif_start_seconds", 0)
        span = rec.get("gif_source_length_seconds", rec.get("gif_length_seconds", total))
        if not (0 <= start < total and 0 < span and start + span <= total + 0.15):
            raise ValueError(f"{folder.name}/{side}: GIF range outside its recording")
        if (rec.get("gif_playback_rate", 1) not in (1, "1", "1/1") or abs(elapsed - span) > 0.15
                or abs(elapsed - rec.get("gif_length_seconds", elapsed)) > 0.15):
            raise ValueError(f"{folder.name}/{side}: GIF and recording speeds differ")
        if records is not None:
            for name, content in ((gif_name, b), (source, src)):
                expected = rec["files"][name]
                if len(content) != expected["bytes"] or hashlib.sha256(content).hexdigest() != expected["sha256"]:
                    raise ValueError(f"{folder.name}/{name}: file differs from its metadata")
        result[side] = (elapsed, frames)
    return result
