"""Resolve the seven Fusion effects flagged by upstream-sync in PR #9, including material movement."""
import os
import unittest
from pathlib import Path

from ocgrepro.api import reproduce
from ocgrepro.core import Runtime

ENGINE = os.environ.get("OCG_REPRO_ROOT", str(Path(__file__).resolve().parents[1] / "build/out"))


def step(kind, **choice):
    return {"player": 0, "decision": kind, "choose": choice}


def pick(code):
    return step("select_card", cards=[{"card": code}])


def attack():
    return step("select_position", position="faceup_attack")


class PrereleaseFusion(unittest.TestCase):
    def fuse(self, card, monster, player, materials, before=()):
        rt = Runtime.get(ENGINE)
        # Temporary codes disappear when a card graduates to the official pool. A missing
        # script for a card still in the database must fail, not silently skip the test.
        if card >= 100_000_000 and rt.db.get(card) is None and f"c{card}.lua" not in rt.script_layers:
            self.skipTest(f"pre-release card {card} is outside this pool")
        filler = [32864] * 3
        scenario = {"schema": "ocg-repro-scenario/v1", "seed": 1, "first_player": 0, "players": [
            {"lp": 8000, "draw_count": 0, "extra": [monster], "deck": filler, **player},
            {"lp": 8000, "draw_count": 0, "deck": filler}]}
        picks = [{"card": code, "from": zone} for code, zone, _ in materials]
        setup = [step("idle", cmd="activate", card=card), *before, pick(monster),
                 step("select_card", cards=picks), attack()]
        r = reproduce(ENGINE, scenario, {"schema": "ocg-repro-actions/v1", "setup": setup, "probes": []})
        self.assertEqual(r["status"], "replayed", r.get("errors") or r.get("failure"))
        self.assertEqual(r["setup_consumed"], len(setup))
        self.assertFalse([msg for kind, msg in r["lua_messages"] if kind == "lua_error"])

        log = r["log"]
        self.assertEqual([e["card"] for e in log if e["type"] == "chaining"], [card])
        moved = [(e["card"], e["from"]["location"], (e["to"] or {}).get("location")) for e in log
                 if e["type"] == "move" and {"material", "fusion"} <= set(e["reason"])]
        self.assertCountEqual(moved, materials)
        summoned = [e["card"] for e in log if e["type"] == "spsummoning"]
        self.assertIn(monster, summoned)
        events = [e["type"] for e in log]
        self.assertEqual(events.count("spsummoned"), len(summoned))
        self.assertLess(events.index("chain_solved"), events.index("chain_end"))
        self.assertIn(monster, [m["card"] for m in r["state"]["players"]["0"]["mzone"] if m])
        return summoned

    def test_future_vision(self):
        # 对未来的希望 — discard, then use Neos on the field and Avian from the deck.
        self.fuse(100270003, 22908820, {
            "szone": [{"code": 100270003, "seq": 0, "position": "facedown"}],
            "mzone": [{"code": 89943723, "seq": 0, "position": "faceup_attack"}],
            "hand": [83764718], "deck": [21844576, 32864, 32864, 32864]},
            [(89943723, "mzone", "grave"), (21844576, "deck", "grave")], [pick(83764718)])

    def test_cubic_thunder(self):
        # 方界雷霆 (formerly 100275004) — revive Vijam, then choose the optional Fusion.
        summoned = self.fuse(35848331, 28395288, {
            "grave": [35848331, 15610297], "hand": [30270176, 30270176]},
            [(15610297, "mzone", "grave"), (30270176, "hand", "grave"), (30270176, "hand", "grave")],
            [pick(15610297), attack(), step("yesno", answer=True)])
        self.assertEqual(summoned, [15610297, 28395288])

    def test_high_speed_chant(self):
        # 高速咏唱 (formerly 100275009) — choose Fusion, paying with the spare card.
        self.fuse(93509597, 35809262, {
            "szone": [{"code": 93509597, "seq": 0, "position": "facedown"}],
            "hand": [83764718, 21844576, 58932615]},
            [(21844576, "hand", "grave"), (58932615, "hand", "grave")],
            [step("select_option", option=93509597 * 16 + 2), pick(83764718)])

    def test_neo_chaos_form(self):
        # 真混沌形态 — Blue-Eyes White Dragons from different locations.
        self.fuse(101308050, 2129638, {"hand": [101308050, 89631139], "grave": [89631139]},
                  [(89631139, "hand", "deck"), (89631139, "grave", "deck")],
                  [step("select_option", option=101308050 * 16 + 1)])

    def test_circle_grave_effect(self):
        # 皮呐圆环 — the Token vanishes as material.
        self.fuse(101308057, 101308031, {
            "grave": [101308057], "mzone": [
                {"code": 101308014, "seq": 0, "position": "faceup_attack"},
                {"code": 101308157, "seq": 1, "position": "faceup_defense"}]},
            [(101308157, "mzone", None), (101308014, "mzone", "grave")])

    def test_amazoness_pride(self):
        # 亚马逊的骄傲
        self.fuse(101308061, 4591250, {"hand": [101308061, 15951532, 94004268]},
                  [(15951532, "hand", "deck"), (94004268, "hand", "deck")])

    def test_cyberload_fusion(self):
        # 电子负载融合 — also available in the stable pool.
        self.fuse(55704856, 74157028, {
            "hand": [55704856], "mzone": [{"code": 70095154, "seq": 0, "position": "faceup_attack"}],
            "removed": [{"code": 70095154, "position": "faceup"}]},
            [(70095154, "mzone", "deck"), (70095154, "removed", "deck")])
