"""Export a sweep case as a YGOPro/MyCard single-mode puzzle (.lua) + replay (.yrp), then verify the replay.

usage: python3 export_replay.py CASE.json OUTDIR [--root ENGINE_BUILD_OUT] [--name NAME] [--tag before|after]

The replay is written in the client's own format (gframe/replay.h, PRO_VERSION 0x1362, checked against
mycard/ygopro 0d76e26): ExtendedReplayHeader (YRP2) + LZMA1 raw stream of host/client names, start LP,
start hand, draw count, duel options, the puzzle path "./single/<name>.lua", then every response the
engine received (u8 length + bytes). On playback the client loads ./single/<name>.lua and replays the
responses, so the puzzle file must sit in the client's single/ folder.

Verification: the .yrp is decoded again and its responses are fed back into the engine with
replay_responses(); the resulting event log must be identical to the original run.
"""
import json
import lzma
import os
import struct
import sys
import time

# harness package from the ocg-sim-core working tree; engine build default stays sim-latest (see run_case.py)
SRC = os.environ.get("OCG_REPRO_SRC", os.path.dirname(os.path.abspath(__file__)))
DEFAULT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "build", "out"))
sys.path.insert(0, SRC)
from ocgrepro import scenario as S  # noqa: E402
from ocgrepro.api import reproduce, replay_responses  # noqa: E402

REPLAY_ID_YRP2 = 0x32707279
PRO_VERSION = 0x1362
REPLAY_COMPRESSED, REPLAY_SINGLE_MODE, REPLAY_UNIFORM = 0x1, 0x8, 0x10


def _name16(s):
    b = s.encode("utf-16-le")[:38]
    return b.ljust(40, b"\0")


def _resp_bytes(kind, value):
    return struct.pack("<i", int(value)) if kind == "i" else bytes.fromhex(value)


def write_yrp(path, name, responses, seed_seq, opt, host="Player1", client="Player2"):
    script = f"./single/{name}.lua".encode()
    data = _name16(host) + _name16(client) + struct.pack("<iiii", 8000, 0, 0, opt)
    data += struct.pack("<H", len(script)) + script
    for kind, value in responses:
        r = _resp_bytes(kind, value)
        if len(r) > 255:
            raise ValueError("A replay response exceeds the YRP length field")
        data += struct.pack("<B", len(r)) + r
    filters = [{"id": lzma.FILTER_LZMA1, "dict_size": 1 << 24, "lc": 3, "lp": 0, "pb": 2, "nice_len": 32,
                "mf": lzma.MF_BT4, "preset": 5}]
    comp = lzma.compress(data, format=lzma.FORMAT_RAW, filters=filters)
    props = bytes([(2 * 5 + 0) * 9 + 3]) + struct.pack("<I", 1 << 24) + b"\0\0\0"
    base = struct.pack("<IIIIII", REPLAY_ID_YRP2, PRO_VERSION, REPLAY_UNIFORM | REPLAY_SINGLE_MODE | REPLAY_COMPRESSED,
                       0, len(data), int(time.time())) + props
    ext = struct.pack("<8I", *seed_seq) + struct.pack("<IIII", 1, 0, 0, 0)
    with open(path, "wb") as f:
        f.write(base + ext + comp)


def read_yrp(path):
    with open(path, "rb") as stream:
        raw = stream.read()
    if len(raw) < 80:
        raise ValueError("Incomplete YRP2 header")
    rid, version, flags, _, size, _ = struct.unpack_from("<6I", raw)
    if rid != REPLAY_ID_YRP2 or not flags & REPLAY_SINGLE_MODE or flags & 2:
        raise ValueError("Expected a single-player YRP2 puzzle")
    seed = list(struct.unpack_from("<8I", raw, 32))
    data = raw[80:]
    if flags & REPLAY_COMPRESSED:
        props = raw[24]
        filters = [{"id": lzma.FILTER_LZMA1, "dict_size": struct.unpack_from("<I", raw, 25)[0],
                    "lc": props % 9, "lp": props // 9 % 5, "pb": props // 45}]
        data = lzma.LZMADecompressor(format=lzma.FORMAT_RAW, filters=filters).decompress(data, max_length=size+1)
        if len(data) != size:
            raise ValueError("Replay payload size differs from header")
    elif size and len(data) != size:
        raise ValueError("Replay payload size differs from header")
    o = 80 + 16
    if len(data) < o + 2:
        raise ValueError("Incomplete puzzle header")
    slen = struct.unpack("<H", data[o:o + 2])[0]
    o += 2
    if not slen or o + slen > len(data):
        raise ValueError("Incomplete puzzle path")
    script = data[o:o + slen].decode()
    o += slen
    resp = []
    while o < len(data):
        ln = data[o]
        o += 1
        if o + ln > len(data):
            raise ValueError("Incomplete replay response")
        resp.append(data[o:o + ln])
        o += ln
    return {"version": version, "flag": flags, "seed": seed, "script": script, "responses": resp}


def export(case_path, out_dir, root=None, name=None, tag="before"):
    root = root or os.environ.get("OCG_REPRO_ROOT", DEFAULT_ROOT)
    with open(case_path, encoding="utf-8") as src:
        case = json.load(src)
    stem = os.path.splitext(os.path.basename(case_path))[0]
    name = name or f"qa{stem}_{tag}"
    r = reproduce(root, case["scenario"], case["actions"])
    if r.get("status") != "replayed" or not r.get("puzzle_lua"):
        return {"case": stem, "ok": False, "why": f"not replayed: {r.get('status')} {r.get('reason_code')}"}
    os.makedirs(out_dir, exist_ok=True)
    lua_path = os.path.join(out_dir, name + ".lua")
    with open(lua_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(r["puzzle_lua"])
    seed_seq = [int(x) & 0xffffffff for x in (list(S.seed_sequence(case["scenario"].get("seed", S.DEFAULT_SEED))) + [0] * 8)[:8]]
    yrp_path = os.path.join(out_dir, name + ".yrp")
    write_yrp(yrp_path, name, r["responses"], seed_seq, S.start_options(case["scenario"]))
    # verify: decode the file and replay its responses; the event log must match the original run
    y = read_yrp(yrp_path)
    if y["responses"] != [_resp_bytes(k, v) for k, v in r["responses"]]:
        return {"case": stem, "ok": False, "why": "decoded replay responses differ from the original run"}
    kinds = [k for k, _ in r["responses"]]
    back = [("i", struct.unpack("<i", b)[0]) if k == "i" else ("b", b.hex()) for k, b in zip(kinds, y["responses"])]
    rr = replay_responses(root, case["scenario"], back)
    same = json.dumps(rr.get("log"), sort_keys=True, default=str) == json.dumps(r.get("log"), sort_keys=True, default=str) \
        if isinstance(rr, dict) and "log" in rr else None
    return {"case": stem, "ok": same is True, "lua": lua_path, "yrp": yrp_path, "responses": len(r["responses"]),
            "verified_same_log": same, "versions": {k: str(v)[:7] for k, v in (r.get("versions") or {}).items()
                                                    if k in ("core", "scripts", "database")}}


if __name__ == "__main__":
    a = sys.argv[1:]
    opts = dict(zip(a[2::2], a[3::2]))
    print(json.dumps(export(a[0], a[1], opts.get("--root"), opts.get("--name"), opts.get("--tag", "before")),
                     ensure_ascii=False))
