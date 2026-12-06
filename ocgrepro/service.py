"""Engine-side JSON operations (the contract the HTTP service will expose).

    python3 -m ocgrepro api < request.json > response.json

Requests:
  {"op": "versions"}
  {"op": "cards", "codes": [int, ...]}            card facts from the pinned cdb (no model, no fuzzy matching);
                                                   "script": stable | 888 | prerelease | null, and "twin": the
                                                   pre-release code to use when an official card has no script
  {"op": "names", "names": [str, ...]}             exact zh-CN name -> codes (identity checks only)
  {"op": "setnames", "names": [str, ...]}          exact match against strings.conf !setname
  {"op": "related", "codes": [int, ...]}           names quoted 「…」 in these cards' cdb text: exact card-name
                                                   matches and !setname archetype members (mechanical, no fuzzy matching)
  {"op": "reproduce", "scenario": {...}, "actions": {...}, "limits": {...}}   isolated run + Chinese rendering

The engine side holds no model keys and never sees the question text.
"""
import json
import os
import re
import sys

from .core import Runtime

TYPE_BITS = [(0x1, "怪兽"), (0x2, "魔法"), (0x4, "陷阱"), (0x10, "通常"), (0x20, "效果"), (0x40, "融合"),
             (0x80, "仪式"), (0x200, "灵魂"), (0x400, "同盟"), (0x800, "二重"), (0x1000, "调整"), (0x2000, "同调"),
             (0x4000, "衍生物"), (0x10000, "速攻"), (0x20000, "永续"), (0x40000, "装备"), (0x80000, "场地"),
             (0x100000, "反击"), (0x200000, "反转"), (0x400000, "卡通"), (0x800000, "超量"), (0x1000000, "灵摆"),
             (0x2000000, "特殊召唤"), (0x4000000, "连接")]
ATTRIBUTE = {0x1: "地", 0x2: "水", 0x4: "炎", 0x8: "风", 0x10: "光", 0x20: "暗", 0x40: "神"}
RACE = {0x1: "战士", 0x2: "魔法师", 0x4: "天使", 0x8: "恶魔", 0x10: "不死", 0x20: "机械", 0x40: "水", 0x80: "炎",
        0x100: "岩石", 0x200: "鸟兽", 0x400: "植物", 0x800: "昆虫", 0x1000: "雷", 0x2000: "龙", 0x4000: "兽",
        0x8000: "兽战士", 0x10000: "恐龙", 0x20000: "鱼", 0x40000: "海龙", 0x80000: "爬虫类", 0x100000: "念动力",
        0x200000: "幻神兽", 0x400000: "创造神", 0x800000: "幻龙", 0x1000000: "电子界", 0x2000000: "幻想魔"}
EXTRA_DECK_TYPES = 0x40 | 0x2000 | 0x800000 | 0x4000000


def _card(db, strings, code):
    d = db.get(code)
    t = db.text.get(code)
    if d is None or t is None:
        return {"code": code, "exists": False}
    ctype = d["type"]
    out = {"code": code, "exists": True, "name": t["name"],
           "types": [label for bit, label in TYPE_BITS if ctype & bit],
           "extra_deck": bool(ctype & 0x1 and ctype & EXTRA_DECK_TYPES)}
    if d["alias"]:
        out["alias_of"] = d["alias"]
    if ctype & 0x1:
        if ctype & 0x4000000:
            out["link_rating"] = d["level"]
            out["atk"] = d["attack"]
        else:
            out["rank" if ctype & 0x800000 else "level"] = d["level"]
            out["atk"], out["def"] = d["attack"], d["defense"]
        out["attribute"] = ATTRIBUTE.get(d["attribute"], hex(d["attribute"]))
        out["race"] = RACE.get(d["race"], hex(d["race"]))
        if ctype & 0x1000000:
            out["scale"] = d["lscale"]
    sets = []
    for sc in d["setcode"]:
        v = strings.setname.get(sc)
        if v:
            sets.append(v.split("\t")[0])
    if sets:
        out["setnames"] = sets
    out["effect_descs"] = [{"desc": code * 16 + i, "text": s} for i, s in enumerate(t["str"]) if s]
    return out


def _compact(db, strings, code):
    c = _card(db, strings, code)
    out = {"code": code, "name": c["name"], "types": "/".join(c["types"])}
    for key in ("level", "rank", "link_rating", "atk", "def", "attribute", "race"):
        if key in c:
            out[key] = c[key]
    return out


def _in_set(card_setcodes, setcode):
    return any((sc & 0xfff) == (setcode & 0xfff) and (sc & setcode) == setcode for sc in card_setcodes)


def related(db, strings, codes, per_archetype=20):
    """Names quoted 「…」 in the given cards' engine text, resolved by exact card name or exact
    archetype name. Context for the planner only; never used to judge anything."""
    out, seen = [], set()
    for code in codes:
        t = db.text.get(code)
        if not t:
            continue
        for ref in re.findall(r"「([^「」]+)」", t["desc"]):
            if ref in seen:
                continue
            seen.add(ref)
            entry = {"ref": ref, "from_card": code}
            exact = [c for c in db.exact(ref) if not db.get(c)["alias"] and c not in codes]
            if exact:
                entry["kind"] = "card"
                entry["cards"] = [_compact(db, strings, c) for c in sorted(exact)[:3]]
            else:
                sets = [sc for sc, v in strings.setname.items() if ref in (x.strip() for x in v.split("\t"))]
                if sets:
                    members = sorted(c for c, d in db.data.items()
                                     if not d["alias"] and not (d["type"] & 0x4000) and c not in codes
                                     and any(_in_set(d["setcode"], sc) for sc in sets))
                    entry["kind"] = "archetype"
                    entry["total"] = len(members)
                    entry["cards"] = [_compact(db, strings, c) for c in members[:per_archetype]]
                else:
                    continue
            out.append(entry)
    return out


def handle(req, root):
    op = req.get("op")
    rt = Runtime.get(root)
    if op == "versions":
        return {"ok": True, "versions": rt.versions()}
    if op == "cards":
        cards = [_card(rt.db, rt.strings, int(c)) for c in req.get("codes", [])]
        for c in cards:
            if c.get("exists"):
                c["script"] = rt.script_source(c["code"])
                twin = rt.twin(c["code"])
                if c["script"] is None and twin is not None:
                    c["twin"] = twin
        if req.get("with_text"):
            for c in cards:
                if c.get("exists"):
                    c["text"] = rt.db.text[c["code"]]["desc"]
        return {"ok": True, "cards": cards}
    if op == "names":
        return {"ok": True, "names": {n: sorted(rt.db.exact(n)) for n in req.get("names", [])}}
    if op == "setnames":
        return {"ok": True, "setnames": {n: rt.strings.setname_exists(n) for n in req.get("names", [])}}
    if op == "related":
        return {"ok": True, "related": related(rt.db, rt.strings, [int(c) for c in req.get("codes", [])])}
    if op == "reproduce":
        from .worker import run_isolated
        lim = req.get("limits") or {}
        res = run_isolated(root, req["scenario"], req["actions"], cpu_seconds=int(lim.get("cpu_seconds", 10)),
                           memory_mb=int(lim.get("memory_mb", 1024)), wall_seconds=int(lim.get("wall_seconds", 20)),
                           max_decisions=int(lim.get("max_decisions", 400)), render=True)
        res.setdefault("versions", rt.versions())
        return {"ok": True, "result": res}
    return {"ok": False, "error": f"unknown op {op!r}"}


def main(root):
    req = json.loads(sys.stdin.buffer.read().decode("utf-8"))
    out = handle(req, root)
    sys.stdout.buffer.write(json.dumps(out, ensure_ascii=False).encode("utf-8"))
    return 0 if out.get("ok") else 2
