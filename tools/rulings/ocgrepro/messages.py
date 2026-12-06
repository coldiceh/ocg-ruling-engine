"""Message constants and parser for mycard/ygopro-core (Fluorohydride lineage).

Every layout here was checked against the pinned core source (build/versions.json),
mainly playerop.cpp (decisions), processor.cpp / operations.cpp / field.cpp (events).
The parser is fail-closed: a buffer must be consumed exactly, otherwise ProtocolError.
"""
import struct

LOCATION = dict(deck=0x01, hand=0x02, mzone=0x04, szone=0x08, grave=0x10, removed=0x20,
                extra=0x40, overlay=0x80, fzone=0x100, pzone=0x200)
LOC_NAME = {0x01: "deck", 0x02: "hand", 0x04: "mzone", 0x08: "szone", 0x10: "grave",
            0x20: "removed", 0x40: "extra", 0x80: "overlay"}
POS = dict(faceup_attack=0x1, facedown_attack=0x2, faceup_defense=0x4, facedown_defense=0x8)
POS_NAME = {v: k for k, v in POS.items()}
PHASE_NAME = {0x01: "draw", 0x02: "standby", 0x04: "main1", 0x08: "battle_start", 0x10: "battle_step",
              0x20: "damage", 0x40: "damage_calc", 0x80: "battle", 0x100: "main2", 0x200: "end"}

PROCESSOR_FLAG_MASK = 0xf0000000
PROCESSOR_WAITING = 0x10000000
PROCESSOR_END = 0x20000000

DUEL_ATTACK_FIRST_TURN = 0x02
DUEL_PSEUDO_SHUFFLE = 0x10
DUEL_SIMPLE_AI = 0x40
MASTER_RULE_2020 = 5

MSG = dict(
    RETRY=1, HINT=2, WAITING=3, START=4, WIN=5, UPDATE_DATA=6, UPDATE_CARD=7, REQUEST_DECK=8,
    SELECT_BATTLECMD=10, SELECT_IDLECMD=11, SELECT_EFFECTYN=12, SELECT_YESNO=13, SELECT_OPTION=14,
    SELECT_CARD=15, SELECT_CHAIN=16, SELECT_PLACE=18, SELECT_POSITION=19, SELECT_TRIBUTE=20,
    SORT_CHAIN=21, SELECT_COUNTER=22, SELECT_SUM=23, SELECT_DISFIELD=24, SORT_CARD=25,
    SELECT_UNSELECT_CARD=26, CONFIRM_DECKTOP=30, CONFIRM_CARDS=31, SHUFFLE_DECK=32, SHUFFLE_HAND=33,
    REFRESH_DECK=34, SWAP_GRAVE_DECK=35, SHUFFLE_SET_CARD=36, REVERSE_DECK=37, DECK_TOP=38,
    SHUFFLE_EXTRA=39, NEW_TURN=40, NEW_PHASE=41, CONFIRM_EXTRATOP=42, MOVE=50, POS_CHANGE=53, SET=54,
    SWAP=55, FIELD_DISABLED=56, SUMMONING=60, SUMMONED=61, SPSUMMONING=62, SPSUMMONED=63,
    FLIPSUMMONING=64, FLIPSUMMONED=65, CHAINING=70, CHAINED=71, CHAIN_SOLVING=72, CHAIN_SOLVED=73,
    CHAIN_END=74, CHAIN_NEGATED=75, CHAIN_DISABLED=76, CARD_SELECTED=80, RANDOM_SELECTED=81,
    BECOME_TARGET=83, DRAW=90, DAMAGE=91, RECOVER=92, EQUIP=93, LPUPDATE=94, UNEQUIP=95,
    CARD_TARGET=96, CANCEL_TARGET=97, PAY_LPCOST=100, ADD_COUNTER=101, REMOVE_COUNTER=102,
    ATTACK=110, BATTLE=111, ATTACK_DISABLED=112, DAMAGE_STEP_START=113, DAMAGE_STEP_END=114,
    MISSED_EFFECT=120, BE_CHAIN_TARGET=121, CREATE_RELATION=122, RELEASE_RELATION=123,
    TOSS_COIN=130, TOSS_DICE=131, ROCK_PAPER_SCISSORS=132, HAND_RES=133, ANNOUNCE_RACE=140,
    ANNOUNCE_ATTRIB=141, ANNOUNCE_CARD=142, ANNOUNCE_NUMBER=143, CARD_HINT=160, TAG_SWAP=161,
    RELOAD_FIELD=162, AI_NAME=163, SHOW_HINT=164, PLAYER_HINT=165, MATCH_KILL=170, CUSTOM_MSG=180,
)
MSG_NAME = {v: k for k, v in MSG.items()}

DECISION_MSGS = frozenset(MSG[k] for k in (
    "SELECT_BATTLECMD", "SELECT_IDLECMD", "SELECT_EFFECTYN", "SELECT_YESNO", "SELECT_OPTION",
    "SELECT_CARD", "SELECT_CHAIN", "SELECT_PLACE", "SELECT_POSITION", "SELECT_TRIBUTE",
    "SELECT_COUNTER", "SELECT_SUM", "SELECT_DISFIELD", "SORT_CARD", "SELECT_UNSELECT_CARD",
    "ROCK_PAPER_SCISSORS", "ANNOUNCE_RACE", "ANNOUNCE_ATTRIB", "ANNOUNCE_CARD", "ANNOUNCE_NUMBER"))

# HINT types (common.h)
HINT_EVENT = 1
HINT_MESSAGE = 2
HINT_SELECTMSG = 3
HINT_OPSELECTED = 4
HINT_EFFECT = 5

FIELD_ONLY_FLAG = 0x80000000


class ProtocolError(Exception):
    """The engine produced bytes that do not match the pinned layouts."""


class _Reader:
    __slots__ = ("b", "o")

    def __init__(self, b):
        self.b = b
        self.o = 0

    def _need(self, n):
        if self.o + n > len(self.b):
            raise ProtocolError(f"buffer overrun at {self.o} (+{n}) of {len(self.b)}")

    def u8(self):
        self._need(1)
        v = self.b[self.o]
        self.o += 1
        return v

    def u16(self):
        self._need(2)
        v = struct.unpack_from("<H", self.b, self.o)[0]
        self.o += 2
        return v

    def u32(self):
        self._need(4)
        v = struct.unpack_from("<I", self.b, self.o)[0]
        self.o += 4
        return v

    def i32(self):
        self._need(4)
        v = struct.unpack_from("<i", self.b, self.o)[0]
        self.o += 4
        return v

    def skip(self, n):
        self._need(n)
        self.o += n

    def raw(self, n):
        self._need(n)
        v = self.b[self.o:self.o + n]
        self.o += n
        return v

    def done(self):
        return self.o >= len(self.b)


def split_info(info):
    """info_location: controller | location<<8 | sequence<<16 | position(or overlay seq)<<24."""
    return {"c": info & 0xff, "l": (info >> 8) & 0xff, "s": (info >> 16) & 0xff, "ss": (info >> 24) & 0xff}


def _cls(r):
    return {"c": r.u8(), "l": r.u8(), "s": r.u8()}


def _activatable(r):
    raw = r.u32()
    e = {"code": raw & ~FIELD_ONLY_FLAG & 0xffffffff, "field_only": bool(raw & FIELD_ONLY_FLAG)}
    e.update(_cls(r))
    e["desc"] = r.u32()
    return e


def _parse_one(mid, r):
    m = {"msg": MSG_NAME.get(mid, str(mid)), "id": mid}
    M = MSG
    if mid == M["RETRY"]:
        pass
    elif mid == M["HINT"]:
        m["type"] = r.u8(); m["player"] = r.u8(); m["data"] = r.u32()
    elif mid == M["WIN"]:
        m["player"] = r.u8(); m["type"] = r.u8()
    elif mid == M["SELECT_BATTLECMD"]:
        m["player"] = r.u8()
        m["activate"] = [_activatable(r) for _ in range(r.u8())]
        atk = []
        for _ in range(r.u8()):
            e = {"code": r.u32()}; e.update(_cls(r)); e["direct"] = r.u8(); atk.append(e)
        m["attack"] = atk
        m["to_m2"] = r.u8(); m["to_ep"] = r.u8()
    elif mid == M["SELECT_IDLECMD"]:
        m["player"] = r.u8()
        for key in ("summon", "spsummon", "repos", "mset", "sset"):
            lst = []
            for _ in range(r.u8()):
                e = {"code": r.u32()}; e.update(_cls(r)); lst.append(e)
            m[key] = lst
        m["activate"] = [_activatable(r) for _ in range(r.u8())]
        m["to_bp"] = r.u8(); m["to_ep"] = r.u8(); m["can_shuffle"] = r.u8()
    elif mid == M["SELECT_EFFECTYN"]:
        m["player"] = r.u8(); m["code"] = r.u32(); m["loc"] = split_info(r.u32()); m["desc"] = r.u32()
    elif mid == M["SELECT_YESNO"]:
        m["player"] = r.u8(); m["desc"] = r.u32()
    elif mid == M["SELECT_OPTION"]:
        m["player"] = r.u8(); m["options"] = [r.u32() for _ in range(r.u8())]
    elif mid == M["SELECT_CARD"]:
        m["player"] = r.u8(); m["cancelable"] = r.u8(); m["min"] = r.u8(); m["max"] = r.u8()
        m["cards"] = [dict(code=r.u32(), **split_info(r.u32())) for _ in range(r.u8())]
    elif mid == M["SELECT_TRIBUTE"]:
        m["player"] = r.u8(); m["cancelable"] = r.u8(); m["min"] = r.u8(); m["max"] = r.u8()
        cards = []
        for _ in range(r.u8()):
            e = {"code": r.u32()}; e.update(_cls(r)); e["release_param"] = r.u8(); cards.append(e)
        m["cards"] = cards
    elif mid == M["SELECT_UNSELECT_CARD"]:
        m["player"] = r.u8(); m["finishable"] = r.u8(); m["cancelable"] = r.u8(); m["min"] = r.u8(); m["max"] = r.u8()
        m["cards"] = [dict(code=r.u32(), **split_info(r.u32())) for _ in range(r.u8())]
        m["unselect"] = [dict(code=r.u32(), **split_info(r.u32())) for _ in range(r.u8())]
    elif mid == M["SELECT_CHAIN"]:
        m["player"] = r.u8(); cnt = r.u8(); m["spe_count"] = r.u8()
        m["hint_timing"] = r.u32(); m["hint_timing_other"] = r.u32()
        chains = []
        for _ in range(cnt):
            edesc = r.u8(); forced = r.u8(); code = r.u32(); loc = split_info(r.u32()); desc = r.u32()
            chains.append(dict(edesc=edesc, forced=bool(forced), code=code, desc=desc, **loc))
        m["chains"] = chains
    elif mid in (M["SELECT_PLACE"], M["SELECT_DISFIELD"]):
        m["player"] = r.u8(); m["count"] = r.u8(); m["flag"] = r.u32()
    elif mid == M["SELECT_POSITION"]:
        m["player"] = r.u8(); m["code"] = r.u32(); m["positions"] = r.u8()
    elif mid == M["SELECT_COUNTER"]:
        m["player"] = r.u8(); m["counter_type"] = r.u16(); m["count"] = r.u16()
        cards = []
        for _ in range(r.u8()):
            e = {"code": r.u32()}; e.update(_cls(r)); e["num"] = r.u16(); cards.append(e)
        m["cards"] = cards
    elif mid == M["SELECT_SUM"]:
        m["mode"] = r.u8(); m["player"] = r.u8(); m["sum"] = r.u32(); m["min"] = r.u8(); m["max"] = r.u8()
        for key in ("must", "cards"):
            lst = []
            for _ in range(r.u8()):
                e = {"code": r.u32()}; e.update(_cls(r)); e["param"] = r.u32(); lst.append(e)
            m[key] = lst
    elif mid == M["SORT_CARD"]:
        m["player"] = r.u8()
        cards = []
        for _ in range(r.u8()):
            e = {"code": r.u32()}; e.update(_cls(r)); cards.append(e)
        m["cards"] = cards
    elif mid in (M["CONFIRM_DECKTOP"], M["CONFIRM_EXTRATOP"]):
        m["player"] = r.u8()
        cards = []
        for _ in range(r.u8()):
            e = {"code": r.u32()}; e.update(_cls(r)); cards.append(e)
        m["cards"] = cards
    elif mid == M["CONFIRM_CARDS"]:
        m["player"] = r.u8(); m["skip_panel"] = r.u8()
        cards = []
        for _ in range(r.u8()):
            e = {"code": r.u32()}; e.update(_cls(r)); cards.append(e)
        m["cards"] = cards
    elif mid in (M["SHUFFLE_DECK"], M["SWAP_GRAVE_DECK"], M["NEW_TURN"]):
        m["player"] = r.u8()
    elif mid in (M["SHUFFLE_HAND"], M["SHUFFLE_EXTRA"]):
        m["player"] = r.u8(); m["codes"] = [r.u32() for _ in range(r.u8())]
    elif mid == M["REFRESH_DECK"]:
        m["player"] = r.u8()
    elif mid == M["REVERSE_DECK"]:
        pass
    elif mid == M["DECK_TOP"]:
        m["player"] = r.u8(); m["seq"] = r.u8(); m["code"] = r.u32()
    elif mid == M["SHUFFLE_SET_CARD"]:
        m["location"] = r.u8(); cnt = r.u8()
        m["before"] = [split_info(r.u32()) for _ in range(cnt)]
        m["after"] = [split_info(r.u32()) for _ in range(cnt)]
    elif mid == M["NEW_PHASE"]:
        ph = r.u16(); m["phase"] = PHASE_NAME.get(ph, hex(ph))
    elif mid == M["MOVE"]:
        m["code"] = r.u32(); m["from"] = split_info(r.u32()); m["to"] = split_info(r.u32()); m["reason"] = r.u32()
    elif mid == M["POS_CHANGE"]:
        m["code"] = r.u32(); m.update(_cls(r)); m["prev"] = r.u8(); m["cur"] = r.u8()
    elif mid == M["SET"]:
        m["code"] = r.u32(); m["loc"] = split_info(r.u32())
    elif mid == M["SWAP"]:
        m["code1"] = r.u32(); m["loc1"] = split_info(r.u32()); m["code2"] = r.u32(); m["loc2"] = split_info(r.u32())
    elif mid == M["FIELD_DISABLED"]:
        m["flag"] = r.u32()
    elif mid in (M["SUMMONING"], M["SPSUMMONING"], M["FLIPSUMMONING"]):
        m["code"] = r.u32(); m["loc"] = split_info(r.u32())
    elif mid in (M["SUMMONED"], M["SPSUMMONED"], M["FLIPSUMMONED"], M["CHAIN_END"],
                 M["ATTACK_DISABLED"], M["DAMAGE_STEP_START"], M["DAMAGE_STEP_END"]):
        pass
    elif mid == M["CHAINING"]:
        m["code"] = r.u32(); m["loc"] = split_info(r.u32())
        m["controller"] = r.u8(); m["location"] = r.u8(); m["sequence"] = r.u8()
        m["desc"] = r.u32(); m["link"] = r.u8()
    elif mid in (M["CHAINED"], M["CHAIN_SOLVING"], M["CHAIN_SOLVED"], M["CHAIN_NEGATED"], M["CHAIN_DISABLED"]):
        m["link"] = r.u8()
    elif mid in (M["CARD_SELECTED"], M["RANDOM_SELECTED"]):
        m["player"] = r.u8(); m["locs"] = [split_info(r.u32()) for _ in range(r.u8())]
    elif mid == M["BECOME_TARGET"]:
        m["locs"] = [split_info(r.u32()) for _ in range(r.u8())]
    elif mid == M["DRAW"]:
        m["player"] = r.u8(); m["codes"] = [r.u32() & 0x7fffffff for _ in range(r.u8())]
    elif mid in (M["DAMAGE"], M["RECOVER"], M["LPUPDATE"], M["PAY_LPCOST"]):
        m["player"] = r.u8(); m["value"] = r.i32()
    elif mid in (M["EQUIP"], M["CARD_TARGET"], M["CANCEL_TARGET"]):
        m["a"] = split_info(r.u32()); m["b"] = split_info(r.u32())
    elif mid == M["UNEQUIP"]:
        m["a"] = split_info(r.u32())
    elif mid in (M["ADD_COUNTER"], M["REMOVE_COUNTER"]):
        m["counter_type"] = r.u16(); m.update(_cls(r)); m["count"] = r.u16()
    elif mid == M["ATTACK"]:
        m["attacker"] = split_info(r.u32()); m["target"] = split_info(r.u32())
    elif mid == M["BATTLE"]:
        m["attacker"] = split_info(r.u32()); m["atk_a"] = r.i32(); m["def_a"] = r.i32(); m["flag_a"] = r.u8()
        m["target"] = split_info(r.u32()); m["atk_t"] = r.i32(); m["def_t"] = r.i32(); m["flag_t"] = r.u8()
    elif mid == M["MISSED_EFFECT"]:
        m["loc"] = split_info(r.u32()); m["code"] = r.u32()
    elif mid in (M["TOSS_COIN"], M["TOSS_DICE"]):
        m["player"] = r.u8(); m["results"] = [r.u8() for _ in range(r.u8())]
    elif mid == M["ROCK_PAPER_SCISSORS"]:
        m["player"] = r.u8()
    elif mid == M["HAND_RES"]:
        m["result"] = r.u8()
    elif mid in (M["ANNOUNCE_RACE"], M["ANNOUNCE_ATTRIB"]):
        m["player"] = r.u8(); m["count"] = r.u8(); m["available"] = r.u32()
    elif mid in (M["ANNOUNCE_CARD"], M["ANNOUNCE_NUMBER"]):
        m["player"] = r.u8(); m["values"] = [r.u32() for _ in range(r.u8())]
    elif mid == M["CARD_HINT"]:
        m["loc"] = split_info(r.u32()); m["type"] = r.u8(); m["value"] = r.u32()
    elif mid == M["PLAYER_HINT"]:
        m["player"] = r.u8(); m["type"] = r.u8(); m["value"] = r.u32()
    elif mid == M["MATCH_KILL"]:
        m["code"] = r.u32()
    elif mid in (M["AI_NAME"], M["SHOW_HINT"]):
        ln = r.u16(); m["text"] = r.raw(ln).decode("utf-8", "replace"); r.skip(1)
    elif mid == M["RELOAD_FIELD"]:
        m["duel_rule"] = r.u8()
        players = []
        for _ in range(2):
            p = {"lp": r.i32(), "mzone": [], "szone": []}
            for _ in range(7):
                p["mzone"].append({"pos": r.u8(), "overlay": r.u8()} if r.u8() else None)
            for _ in range(8):
                p["szone"].append({"pos": r.u8()} if r.u8() else None)
            p["counts"] = dict(zip(("deck", "hand", "grave", "removed", "extra", "extra_p"), (r.u8() for _ in range(6))))
            players.append(p)
        m["players"] = players
        chains = []
        for _ in range(r.u8()):
            chains.append(dict(code=r.u32(), loc=split_info(r.u32()), controller=r.u8(), location=r.u8(),
                               sequence=r.u8(), desc=r.u32()))
        m["chain"] = chains
    else:
        raise ProtocolError(f"unsupported message id {mid}")
    return m


def parse_messages(buf):
    """Parse one get_message() buffer into a list of message dicts. Must consume the buffer exactly."""
    r = _Reader(bytes(buf))
    out = []
    while not r.done():
        start = r.o
        mid = r.u8()
        try:
            m = _parse_one(mid, r)
        except ProtocolError as e:
            raise ProtocolError(f"{MSG_NAME.get(mid, mid)} at offset {start}: {e}; bytes={r.b[start:start + 32].hex()}") from None
        out.append(m)
    if r.o != len(r.b):
        raise ProtocolError(f"buffer not consumed exactly: {r.o} of {len(r.b)}")
    return out
