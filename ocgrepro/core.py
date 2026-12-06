"""ctypes binding to libocgcore.so (mycard/ygopro-core, Fluorohydride C API).

The C callbacks (script reader, card reader, message handler) are process-global in this
API, so one Runtime exists per process and one duel runs at a time. The service runs each
reproduction in its own subprocess.
"""
import ctypes
import json
import os
import struct

from .cards import CardDB, Strings
from .messages import (LOC_NAME, POS_NAME, PROCESSOR_FLAG_MASK, ProtocolError, parse_messages,
                       split_info)

SEED_COUNT = 8
SIZE_RETURN_VALUE = 256
MESSAGE_BUFFER = 0x10000
QUERY_BUFFER = 0x40000

# Wire flags and field order: pinned mycard/ygopro-core 3209cd8 common.h and
# card.cpp card::get_infos. In particular QUERY_LINK writes TWO uint32 values.
QUERY_CODE, QUERY_POSITION, QUERY_ALIAS, QUERY_TYPE = 0x1, 0x2, 0x4, 0x8
QUERY_LEVEL, QUERY_RANK, QUERY_ATTRIBUTE, QUERY_RACE = 0x10, 0x20, 0x40, 0x80
QUERY_ATTACK, QUERY_DEFENSE, QUERY_BASE_ATTACK, QUERY_BASE_DEFENSE = 0x100, 0x200, 0x400, 0x800
QUERY_REASON, QUERY_REASON_CARD, QUERY_EQUIP_CARD, QUERY_TARGET_CARD = 0x1000, 0x2000, 0x4000, 0x8000
QUERY_OVERLAY_CARD, QUERY_COUNTERS, QUERY_OWNER, QUERY_STATUS = 0x10000, 0x20000, 0x40000, 0x80000
QUERY_LSCALE, QUERY_RSCALE, QUERY_LINK = 0x200000, 0x400000, 0x800000
QUERY_ALL = (QUERY_CODE | QUERY_POSITION | QUERY_ALIAS | QUERY_TYPE | QUERY_LEVEL | QUERY_RANK |
             QUERY_ATTRIBUTE | QUERY_RACE | QUERY_ATTACK | QUERY_DEFENSE | QUERY_BASE_ATTACK |
             QUERY_BASE_DEFENSE | QUERY_REASON | QUERY_REASON_CARD | QUERY_EQUIP_CARD |
             QUERY_TARGET_CARD | QUERY_OVERLAY_CARD | QUERY_COUNTERS | QUERY_OWNER | QUERY_STATUS |
             QUERY_LSCALE | QUERY_RSCALE | QUERY_LINK)
LEN_EMPTY = 4
LUA_ERROR = 1
LUA_DEBUG_MESSAGE = 2


class CardData(ctypes.Structure):
    _fields_ = [("code", ctypes.c_uint32), ("alias", ctypes.c_uint32), ("setcode", ctypes.c_uint16 * 16),
                ("type", ctypes.c_uint32), ("level", ctypes.c_uint32), ("attribute", ctypes.c_uint32),
                ("race", ctypes.c_uint32), ("attack", ctypes.c_int32), ("defense", ctypes.c_int32),
                ("lscale", ctypes.c_uint32), ("rscale", ctypes.c_uint32), ("link_marker", ctypes.c_uint32),
                ("rule_code", ctypes.c_uint32)]


assert ctypes.sizeof(CardData) == 80

SCRIPT_READER_T = ctypes.CFUNCTYPE(ctypes.c_void_p, ctypes.c_char_p, ctypes.POINTER(ctypes.c_int))
CARD_READER_T = ctypes.CFUNCTYPE(ctypes.c_uint32, ctypes.c_uint32, ctypes.POINTER(CardData))
MSG_HANDLER_T = ctypes.CFUNCTYPE(ctypes.c_uint32, ctypes.c_void_p, ctypes.c_uint32)


class EngineError(Exception):
    """Lua error, protocol error or any other engine failure: the reproduction is void."""


class Runtime:
    _instances = {}

    @classmethod
    def get(cls, root):
        root = os.path.abspath(root)
        if root not in cls._instances:
            cls._instances[root] = Runtime(root)
        return cls._instances[root]

    def __init__(self, root):
        self.root = root
        with open(os.path.join(root, "manifest.json"), encoding="utf-8") as f:
            self.manifest = json.load(f)
        self.db = CardDB(os.path.join(root, "db", "cards.cdb"))
        self.strings = Strings(os.path.join(root, "db", "strings.conf"))
        self.script_dir = os.path.join(root, "script")
        # pool.json (build/layers.py): which scripts came from 888 / the pre-release repo, and twins
        pool_path = os.path.join(root, "pool.json")
        pool = {}
        if os.path.isfile(pool_path):
            with open(pool_path, encoding="utf-8") as f:
                pool = json.load(f)
        self.script_layers = {name: layer for layer, names in pool.get("script_layers", {}).items() for name in names}
        self.twins = {int(k): v for k, v in pool.get("twins", {}).items()}
        self.virtual = {}           # in-memory scripts, e.g. the compiled puzzle
        self.log_messages = []      # (kind, text) from the core's message handler
        self.scripts_read = []      # names served, for diagnostics
        self._script_buf = None
        lib = ctypes.CDLL(os.path.join(root, "libocgcore.so"))
        lib.create_duel_v2.restype = ctypes.c_void_p
        lib.create_duel_v2.argtypes = [ctypes.POINTER(ctypes.c_uint32)]
        lib.start_duel.argtypes = [ctypes.c_void_p, ctypes.c_uint32]
        lib.end_duel.argtypes = [ctypes.c_void_p]
        lib.set_player_info.argtypes = [ctypes.c_void_p, ctypes.c_int32, ctypes.c_int32, ctypes.c_int32, ctypes.c_int32]
        lib.get_log_message.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
        lib.get_message.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
        lib.get_message.restype = ctypes.c_int32
        lib.process.argtypes = [ctypes.c_void_p]
        lib.process.restype = ctypes.c_uint32
        lib.query_field_card.argtypes = [ctypes.c_void_p, ctypes.c_uint8, ctypes.c_uint8, ctypes.c_uint32,
                                         ctypes.c_char_p, ctypes.c_int32]
        lib.query_field_card.restype = ctypes.c_int32
        lib.query_field_info.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
        lib.query_field_info.restype = ctypes.c_int32
        lib.set_responsei.argtypes = [ctypes.c_void_p, ctypes.c_int32]
        lib.set_responseb.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
        lib.preload_script.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
        lib.preload_script.restype = ctypes.c_int32
        self._cb_script = SCRIPT_READER_T(self._script_reader)
        self._cb_card = CARD_READER_T(self._card_reader)
        self._cb_msg = MSG_HANDLER_T(self._message_handler)
        lib.set_script_reader(self._cb_script)
        lib.set_card_reader(self._cb_card)
        lib.set_message_handler(self._cb_msg)
        self.lib = lib

    # ---- callbacks -------------------------------------------------------
    def _resolve_script(self, name):
        n = name[2:] if name.startswith("./") else name
        if n in self.virtual:
            return self.virtual[n]
        if not n.startswith("script/"):
            return None
        rel = n[len("script/"):]
        if not rel.endswith(".lua") or "/" in rel or "\\" in rel or rel.startswith("."):
            return None
        path = os.path.join(self.script_dir, rel)
        if not os.path.isfile(path):
            return None
        with open(path, "rb") as f:
            return f.read()

    def _script_reader(self, name_p, len_p):
        name = name_p.decode("utf-8", "replace") if name_p else ""
        data = self._resolve_script(name)
        self.scripts_read.append(name)
        if data is None:
            return None
        self._script_buf = ctypes.create_string_buffer(data, len(data))
        len_p[0] = len(data)
        return ctypes.addressof(self._script_buf)

    def _card_reader(self, code, pdata):
        d = pdata.contents
        ctypes.memset(ctypes.addressof(d), 0, ctypes.sizeof(CardData))
        row = self.db.get(code)
        if not row:
            return 0
        d.code = row["code"]
        d.alias = row["alias"]
        for i, sc in enumerate(row["setcode"][:16]):
            d.setcode[i] = sc
        d.type = row["type"]
        d.level = row["level"]
        d.attribute = row["attribute"]
        d.race = row["race"]
        d.attack = row["attack"]
        d.defense = row["defense"]
        d.lscale = row["lscale"]
        d.rscale = row["rscale"]
        d.link_marker = row["link_marker"]
        d.rule_code = row["rule_code"]
        return 0

    def _message_handler(self, pduel, msg_type):
        buf = ctypes.create_string_buffer(4096)
        self.lib.get_log_message(pduel, buf)
        text = buf.value.decode("utf-8", "replace")
        self.log_messages.append(("lua_error" if msg_type == LUA_ERROR else "debug_message", text))
        return 0

    def script_source(self, code):
        """Where the script the core loads for this card comes from ("stable", "888", "prerelease"),
        or None when there is none (vanilla monsters, or a card MyCard has data but no script for).
        The core loads data.get_original_code(): the alias of an alternative artwork, else the code."""
        d = self.db.get(code)
        if d is None:
            return None
        name = f"c{d['alias'] or code}.lua"
        if not os.path.isfile(os.path.join(self.script_dir, name)):
            return None
        return self.script_layers.get(name, "stable")

    def twin(self, code):
        """Pre-release code with a script for an official card that has none (same name; build/layers.py)."""
        return self.twins.get(code)

    def versions(self):
        m = self.manifest
        out = {"core": m["core"], "scripts": m["scripts"]}
        for key in ("scripts_888", "prerelease"):
            if m.get(key):
                out[key] = m[key]
        out.update({"database": m["database"], "lua": m["lua"], "sha256": m["sha256"]})
        for key in ("profile", "source_sha256"):
            if m.get(key):
                out[key] = m[key]
        return out


class Duel:
    """One duel. Thin wrapper; all rule decisions are left to the core."""

    def __init__(self, rt, seed):
        self.rt = rt
        self.lib = rt.lib
        rt.log_messages.clear()
        rt.scripts_read.clear()
        seq = list(seed) + [0] * SEED_COUNT
        arr = (ctypes.c_uint32 * SEED_COUNT)(*[int(x) & 0xffffffff for x in seq[:SEED_COUNT]])
        self.seed = list(arr)
        self.pduel = self.lib.create_duel_v2(arr)
        if not self.pduel:
            raise EngineError("create_duel_v2 failed")
        self.responses = []
        self._mbuf = ctypes.create_string_buffer(MESSAGE_BUFFER)
        self._qbuf = ctypes.create_string_buffer(QUERY_BUFFER)
        self.process_calls = 0

    def lua_errors(self):
        return [t for k, t in self.rt.log_messages if k == "lua_error"]

    def load_puzzle(self, lua_text, name="puzzle/scenario.lua"):
        self.rt.virtual[name] = lua_text.encode("utf-8")
        try:
            ok = self.lib.preload_script(self.pduel, ("./" + name).encode())
        finally:
            del self.rt.virtual[name]
        if not ok or self.lua_errors():
            raise EngineError("puzzle script failed to load: " + "; ".join(self.lua_errors() or ["preload_script returned 0"]))

    def start(self, options):
        self.lib.start_duel(self.pduel, options)

    def process(self):
        """One process() call. Returns (flag, messages)."""
        self.process_calls += 1
        r = self.lib.process(self.pduel)
        length = r & ~PROCESSOR_FLAG_MASK & 0xffffffff
        flag = r & PROCESSOR_FLAG_MASK
        msgs = []
        if length:
            n = self.lib.get_message(self.pduel, self._mbuf)
            try:
                msgs = parse_messages(self._mbuf.raw[:n])
            except ProtocolError as e:
                raise EngineError(f"protocol: {e}") from None
        return flag, msgs

    def respond_int(self, value):
        self.responses.append(("i", int(value)))
        self.lib.set_responsei(self.pduel, int(value))

    def respond_bytes(self, data):
        data = bytes(data)
        if len(data) > SIZE_RETURN_VALUE:
            raise EngineError("response too long")
        self.responses.append(("b", data.hex()))
        # duel::set_responseb copies exactly SIZE_RETURN_VALUE (256) bytes
        buf = ctypes.create_string_buffer(data.ljust(SIZE_RETURN_VALUE, b"\0"), SIZE_RETURN_VALUE)
        self.lib.set_responseb(self.pduel, buf)

    def end(self):
        if self.pduel:
            self.lib.end_duel(self.pduel)
            self.pduel = None

    # ---- queries ---------------------------------------------------------
    def field_info(self):
        n = self.lib.query_field_info(self.pduel, self._qbuf)
        try:
            msgs = parse_messages(self._qbuf.raw[:n])
        except ProtocolError as e:
            raise EngineError(f"field info: {e}") from None
        if len(msgs) != 1 or msgs[0]["msg"] != "RELOAD_FIELD":
            raise EngineError("field info: unexpected layout")
        return msgs[0]

    def cards(self, player, location_mask):
        n = self.lib.query_field_card(self.pduel, player, location_mask, QUERY_ALL, self._qbuf, 0)
        data = self._qbuf.raw[:n]
        out, o = [], 0
        while o < n:
            ln = struct.unpack_from("<i", data, o)[0]
            if ln == LEN_EMPTY:
                out.append(None)
                o += 4
                continue
            if ln < 8 or o + ln > n:
                raise EngineError("query: bad card length")
            out.append(_parse_card(data[o + 8:o + ln], struct.unpack_from("<I", data, o + 4)[0]))
            o += ln
        if o != n:
            raise EngineError("query: buffer not consumed exactly")
        return out


def _parse_card(b, flag):
    c, o = {}, 0

    def u32():
        nonlocal o
        v = struct.unpack_from("<I", b, o)[0]
        o += 4
        return v

    def i32():
        nonlocal o
        v = struct.unpack_from("<i", b, o)[0]
        o += 4
        return v

    if flag & QUERY_CODE: c["code"] = u32()
    if flag & QUERY_POSITION:
        info = split_info(u32())
        c["controller"], c["location"], c["sequence"] = info["c"], LOC_NAME.get(info["l"], info["l"]), info["s"]
        c["position"] = POS_NAME.get(info["ss"], info["ss"])
    if flag & QUERY_ALIAS: c["alias"] = u32()
    if flag & QUERY_TYPE: c["type"] = u32()
    if flag & QUERY_LEVEL: c["level"] = u32()
    if flag & QUERY_RANK: c["rank"] = u32()
    if flag & QUERY_ATTRIBUTE: c["attribute"] = u32()
    if flag & QUERY_RACE: c["race"] = u32()
    if flag & QUERY_ATTACK: c["attack"] = i32()
    if flag & QUERY_DEFENSE: c["defense"] = i32()
    if flag & QUERY_BASE_ATTACK: c["base_attack"] = i32()
    if flag & QUERY_BASE_DEFENSE: c["base_defense"] = i32()
    if flag & QUERY_REASON: c["reason"] = u32()
    if flag & QUERY_REASON_CARD: c["reason_card"] = split_info(u32())
    if flag & QUERY_EQUIP_CARD: c["equip_to"] = split_info(u32())
    if flag & QUERY_TARGET_CARD: c["targets"] = [split_info(u32()) for _ in range(i32())]
    if flag & QUERY_OVERLAY_CARD: c["overlay"] = [u32() for _ in range(i32())]
    if flag & QUERY_COUNTERS:
        c["counters"] = {}
        for _ in range(i32()):
            v = u32()
            c["counters"][f"0x{v & 0xffff:x}"] = v >> 16
    if flag & QUERY_OWNER: c["owner"] = i32()
    if flag & QUERY_STATUS: c["status"] = u32()
    if flag & QUERY_LSCALE: c["lscale"] = u32()
    if flag & QUERY_RSCALE: c["rscale"] = u32()
    if flag & QUERY_LINK:
        c["link"] = u32()
        c["link_marker"] = u32()
    if o != len(b):
        raise EngineError(f"query: card record not consumed exactly ({o} of {len(b)}, flag {flag:#x})")
    return c
