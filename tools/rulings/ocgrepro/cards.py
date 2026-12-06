"""Card database and strings, read the same way the MyCard client does.

Card data follows mycard/ygopro gframe/data_manager.cpp at client commit 0d76e26 (the
client build that pins ocgcore 3209cd8 / scripts b83db1c):
  - link monsters: link_marker = def, def = 0
  - level column packs level | rscale<<16 | lscale<<24
  - rule_code: code 5405695, or a non-token card whose alias is not an alternate artwork
    (|code - alias| >= 20), moves alias into rule_code; afterwards non-token cards with an
    alias inherit the rule_code of the aliased card
  - extra setcodes for 8512558 and 55088578
"""
import sqlite3

# mycard/ygopro-core 3209cd8 common.h (the version pinned in build/versions.json).
TYPE_MONSTER = 0x1
TYPE_TOKEN = 0x4000
TYPE_XYZ = 0x800000
TYPE_PENDULUM = 0x1000000
TYPE_LINK = 0x4000000
CARD_ARTWORK_VERSIONS_OFFSET = 20
SIZE_SETCODE = 16
EXTRA_SETCODE = {
    8512558: [0x8f, 0x54, 0x59, 0x82, 0x13a],
    55088578: [0x8f, 0x54, 0x59, 0x82, 0x13a],
}


def _is_alternative(code, alias):
    return bool(alias) and alias < code + CARD_ARTWORK_VERSIONS_OFFSET and code < alias + CARD_ARTWORK_VERSIONS_OFFSET


def _setcode_list(value):
    out = []
    while value:
        if value & 0xffff:
            out.append(value & 0xffff)
        value >>= 16
    return out[:SIZE_SETCODE]


class CardDB:
    def __init__(self, path):
        conn = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
        self.data = {}
        self.text = {}
        for row in conn.execute(
                "select id, ot, alias, setcode, type, atk, def, level, race, attribute, category from datas"):
            code, ot, alias, setcode, ctype, atk, df, level, race, attribute, category = row
            alias = alias or 0
            d = dict(code=code, alias=alias, setcode=_setcode_list(setcode or 0), type=ctype or 0,
                     attack=atk, defense=df, link_marker=0, level=(level or 0) & 0xff,
                     lscale=((level or 0) >> 24) & 0xff, rscale=((level or 0) >> 16) & 0xff,
                     race=race or 0, attribute=attribute or 0, rule_code=0, ot=ot, category=category)
            if d["type"] & TYPE_LINK:
                d["link_marker"] = df
                d["defense"] = 0
            if code == 5405695:
                d["rule_code"], d["alias"] = d["alias"], 0
            elif alias and not (d["type"] & TYPE_TOKEN) and not _is_alternative(code, alias):
                d["rule_code"], d["alias"] = alias, 0
            self.data[code] = d
        for d in self.data.values():
            if d["rule_code"] or not d["alias"] or (d["type"] & TYPE_TOKEN):
                continue
            src = self.data.get(d["alias"])
            if src is not None:
                d["rule_code"] = src["rule_code"]
        for code, lst in EXTRA_SETCODE.items():
            if code in self.data and 0 < len(lst) <= SIZE_SETCODE:
                sc = list(self.data[code]["setcode"])
                sc[:len(lst)] = lst
                self.data[code]["setcode"] = sc
        for row in conn.execute("select * from texts"):
            code, name, desc = row[0], row[1], row[2]
            strs = [s or "" for s in row[3:19]]
            self.text[code] = dict(name=name or "", desc=desc or "", str=strs)
        conn.close()

    def get(self, code):
        return self.data.get(code)

    def name(self, code):
        t = self.text.get(code)
        return t["name"] if t and t["name"] else f"#{code}"

    def effect_text(self, desc):
        """desc = code*16 + index (aux.Stringid). Returns the card's str[index] or None."""
        if desc < 16:
            return None
        t = self.text.get(desc >> 4)
        if not t:
            return None
        s = t["str"][desc & 0xf]
        return s or None

    def exact(self, name):
        """Exact-name lookup used for identity resolution (no fuzzy matching)."""
        return [c for c, t in self.text.items() if t["name"] == name]


class Strings:
    """strings.conf: !system / !victory / !counter / !setname."""

    def __init__(self, path):
        self.system, self.victory, self.counter, self.setname = {}, {}, {}, {}
        with open(path, encoding="utf-8") as f:
            for line in f:
                line = line.rstrip("\n")
                if not line.startswith("!"):
                    continue
                parts = line.split(" ", 2)
                if len(parts) < 3:
                    continue
                kind, key, value = parts
                table = {"!system": self.system, "!victory": self.victory,
                         "!counter": self.counter, "!setname": self.setname}.get(kind)
                if table is None:
                    continue
                try:
                    table[int(key, 0)] = value
                except ValueError:
                    continue

    def setname_exists(self, name):
        """Exact match of an archetype name against !setname values (identity check only)."""
        name = name.strip()
        for v in self.setname.values():
            # line format: "!setname 0x132 斩机<TAB>斬機" (zh name, then ja name)
            if name in (part.strip() for part in v.split("\t")):
                return True
        return False
