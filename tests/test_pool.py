"""The MyCard card pool (build/layers.py): pool.json agrees with script/ and db/; with the optional
888 / pre-release layers (2026-11-10 to 11-13), every card from them loads without a Lua error and
the cards op reports the pre-release twin of an unconverted card; without them (the stable pool), a
card MyCard has data but no script for reports "script": null and no twin.

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_pool
"""
import json
import os
import unittest

from ocgrepro import service
from ocgrepro.api import reproduce
from ocgrepro.core import Runtime

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
POOL = os.path.join(ROOT, "pool.json")
TYPE_MONSTER, TYPE_NORMAL, TYPE_TOKEN, TYPE_PENDULUM = 0x1, 0x10, 0x4000, 0x1000000
EXTRA_DECK_TYPES = 0x40 | 0x2000 | 0x800000 | 0x4000000
FILLER = 15025844   # 圣精灵, a vanilla monster
ASH = 14558127      # 灰流丽


@unittest.skipUnless(os.path.isfile(POOL), "no pool.json in this build")
class Pool(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rt = Runtime.get(ROOT)
        with open(POOL, encoding="utf-8") as f:
            cls.pool = json.load(f)

    def test_layers_match_files(self):
        for layer, names in self.pool["script_layers"].items():
            for name in names:
                self.assertTrue(os.path.isfile(os.path.join(self.rt.script_dir, name)), f"{layer}: {name}")
        for code in self.pool["card_layers"]["prerelease"] + self.pool["card_layers"]["prerelease_update"]:
            self.assertIsNotNone(self.rt.db.get(code), code)
            self.assertIn(code, self.rt.db.text, code)

    def test_stable_pool_card_without_script(self):
        # A released card MyCard's database has and MyCard has no script for yet reports "script": null and no
        # twin. Which cards those are changes with every MyCard update (魔法卡「敌人操纵器」 was one until MyCard
        # scripted it in 2026-11, which kept the daily sync pull request red for two weeks; the pool of
        # 2026-11-30 has none), so the card is looked for in the pool itself.
        if self.pool["card_layers"]["prerelease"]:
            self.skipTest("pool carries the pre-release layer")
        self.assertEqual(service.handle({"op": "cards", "codes": [ASH]}, ROOT)["cards"][0]["script"], "stable")
        unscripted = next((code for code, d in sorted(self.rt.db.data.items())
                           if not d["alias"] and not d["type"] & TYPE_TOKEN and code in self.rt.db.text
                           and not (d["type"] & TYPE_MONSTER and d["type"] & TYPE_NORMAL and not d["type"] & TYPE_PENDULUM)
                           and self.rt.script_source(code) is None), None)
        if unscripted is None:
            self.skipTest("every card of this pool that needs a script has one")
        card = service.handle({"op": "cards", "codes": [unscripted]}, ROOT)["cards"][0]
        self.assertTrue(card["exists"])
        self.assertIsNone(card["script"])
        self.assertNotIn("twin", card)

    def test_twins(self):
        self.assertFalse(self.pool["twins_ambiguous"])
        for official, pre in self.pool["twins"].items():
            official = int(official)
            self.assertIsNone(self.rt.script_source(official), official)
            self.assertEqual(self.rt.script_source(pre), "prerelease", pre)
            self.assertEqual(self.rt.db.name(official), self.rt.db.name(pre))

    def test_cards_op_reports_script_and_twin(self):
        if not self.pool["twins"]:
            self.skipTest("no pre-release twins in this pool")
        official, pre = next(iter(self.pool["twins"].items()))
        cards = service.handle({"op": "cards", "codes": [int(official), pre, FILLER, 999]}, ROOT)["cards"]
        self.assertEqual((cards[0]["script"], cards[0]["twin"]), (None, pre))
        self.assertEqual(cards[1]["script"], "prerelease")
        self.assertNotIn("twin", cards[1])
        self.assertEqual(cards[2]["script"], None)      # vanilla: no script, no twin
        self.assertNotIn("twin", cards[2])
        self.assertEqual(cards[3], {"code": 999, "exists": False})

    def test_versions(self):
        v = self.rt.versions()
        for key in ("core", "scripts", "database", "lua"):
            self.assertTrue(v.get(key), key)
        # the optional layers are reported exactly when the pool carries them
        self.assertEqual("scripts_888" in v, bool(self.pool["script_layers"]["888"]))
        self.assertEqual("prerelease" in v, bool(self.pool["card_layers"]["prerelease"]))

    def test_layer_cards_load(self):
        codes = set(self.pool["card_layers"]["prerelease"])
        for name in self.pool["script_layers"]["888"] + self.pool["script_layers"]["prerelease"]:
            if name.startswith("c") and name[1:-4].isdigit():
                codes.add(int(name[1:-4]))
        failed = []
        for code in sorted(codes):
            d = self.rt.db.get(code)
            if d is None or d["type"] & TYPE_TOKEN:
                continue
            p0 = {"lp": 8000, "draw_count": 0, "deck": [FILLER] * 3, "hand": [], "extra": []}
            extra = d["type"] & TYPE_MONSTER and d["type"] & EXTRA_DECK_TYPES
            p0["extra" if extra else "hand"].append(code)
            scenario = {"schema": "ocg-repro-scenario/v1", "seed": 7, "first_player": 0,
                        "players": [p0, {"lp": 8000, "draw_count": 0, "deck": [FILLER] * 3, "hand": []}]}
            r = reproduce(ROOT, scenario, {"schema": "ocg-repro-actions/v1", "setup": [], "probes": []})
            errors = [t for k, t in self.rt.log_messages if k == "lua_error"]
            if r["status"] != "replayed" or errors:
                failed.append((code, self.rt.db.name(code), r["status"], errors[:1] or r.get("errors")))
        self.assertFalse(failed, failed[:10])


if __name__ == "__main__":
    unittest.main()
