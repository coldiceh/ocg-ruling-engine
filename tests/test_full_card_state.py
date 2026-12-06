"""Full card state from the pinned engine, including the HTTP response boundary.

The existing frozen replay corpus is unchanged. These scenarios exercise current
query values, not card-database substitutes, and keep question player labels when
the second player takes the first turn.
"""
import json
import os
import threading
import unittest
import urllib.request
from http.server import ThreadingHTTPServer

from ocgrepro.api import reproduce
from ocgrepro.core import Runtime
from ocgrepro.http_service import Config, make_handler


HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
HUNTER, CHARCOAL = 1184620, 13179332
VEIL, HAUNTED = 12735388, 97077563
BREAKER, UTOPIA = 71413901, 84013237
KYUUKI, ODD_EYES, SLIFER = 2772337, 16178681, 10000020
SOSEI = 83764718
ALBION, KRAGEN, PLASMA = 38811586, 67557908, 47247792
SHRINK, CHANGE_OF_HEART = 55713623, 4031928
FIELDS = {
    "card", "name", "seq", "position", "controller", "owner", "type", "attribute", "race",
    "level", "rank", "link", "link_marker", "attack", "defense", "base_attack", "base_defense",
    "lscale", "rscale", "disabled", "counters", "overlay", "equip_target", "targets",
}
ZONES = ("mzone", "szone", "hand", "grave", "removed", "extra", "deck")


def scenario(players, first_player=0):
    return {"schema": "ocg-repro-scenario/v1", "seed": 2026, "first_player": first_player,
            "players": [{"lp": 8000, "draw_count": 0, **p} for p in players]}


def actions(setup=()):
    return {"schema": "ocg-repro-actions/v1", "setup": list(setup), "probes": []}


def find_card(result, player, zone, code):
    return next(c for c in result["state"]["players"][str(player)][zone] if c and c["card"] == code)


def all_zones_scenario():
    return scenario([
        {},
        {"hand": [SOSEI], "deck": [CHARCOAL], "grave": [SLIFER],
         "removed": [{"code": HUNTER, "position": "faceup"},
                     {"code": CHARCOAL, "position": "facedown"}],
         "extra": [KYUUKI, UTOPIA], "extra_faceup": [ODD_EYES],
         "mzone": [{"seq": 0, "code": HUNTER, "position": "faceup_attack"},
                   {"seq": 5, "code": KYUUKI, "position": "faceup_attack"}],
         "szone": [{"seq": 1, "code": HAUNTED, "position": "facedown"}],
         "pzone": [{"code": ODD_EYES}, None]},
    ], first_player=1)


def counter_scenario():
    return scenario([{"mzone": [{"seq": 0, "code": BREAKER, "position": "faceup_attack",
                                  "counters": [{"type": "0x1", "count": 1}]}]}, {}])


def overlay_scenario():
    return scenario([{"mzone": [{"seq": 0, "code": UTOPIA, "position": "faceup_attack",
                                  "overlay": [HUNTER, CHARCOAL]}]}, {}])


def equip_scenario():
    return scenario([
        {"mzone": [{"seq": 2, "code": HUNTER, "position": "faceup_attack"}]},
        {"szone": [{"seq": 1, "code": VEIL, "position": "faceup",
                    "equip_to": {"player": 0, "zone": "mzone", "seq": 2}},
                   {"seq": 3, "code": HAUNTED, "position": "faceup",
                    "targets": [{"player": 0, "zone": "mzone", "seq": 2}]}]},
    ], first_player=1)


def attribute_scenario():
    """Albion's second effect revives both continuous attribute effects together."""
    return scenario([
        {"mzone": [{"seq": 0, "code": ALBION, "position": "faceup_attack"}], "grave": [KRAGEN]},
        {"grave": [PLASMA]},
    ], first_player=1)


ATTRIBUTE_SETUP = [
    {"player": 0, "decision": "chain", "choose": {"card": ALBION, "desc": ALBION * 16}},
    {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": KRAGEN}, {"card": PLASMA}]}},
    {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": KRAGEN}]}},
    {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "mzone", "seq": 1}}},
    {"player": 0, "decision": "select_position", "choose": {"position": "faceup_attack"}},
    {"player": 0, "decision": "select_place", "choose": {"place": {"player": 1, "zone": "mzone", "seq": 0}}},
    {"player": 0, "decision": "select_position", "choose": {"position": "faceup_attack"}},
]


class FullCardStateTest(unittest.TestCase):
    def run_scenario(self, sc, setup=()):
        r = reproduce(ROOT, sc, actions(setup))
        self.assertEqual(r["status"], "replayed", r.get("failure"))
        return r

    def assert_full_card(self, c):
        self.assertTrue(FIELDS <= c.keys(), f"missing state fields: {FIELDS - c.keys()}")
        self.assertIsInstance(c["type"], int)
        self.assertIsInstance(c["disabled"], bool)
        self.assertIn(c["owner"], (0, 1))
        for key in ("counters", "overlay", "targets"):
            self.assertIsInstance(c[key], list, key)

    def test_all_seven_zones_have_complete_state_and_empty_lists(self):
        r = self.run_scenario(all_zones_scenario())
        player = r["state"]["players"]["1"]
        for zone in ZONES:
            cards = [c for c in player[zone] if c]
            self.assertTrue(cards, zone)
            for c in cards:
                with self.subTest(zone=zone, card=c["card"]):
                    self.assert_full_card(c)
                    self.assertEqual(c["owner"], 1)
                    self.assertEqual(c["controller"], 1)
                    self.assertEqual(c["counters"], [])
                    self.assertEqual(c["overlay"], [])
                    self.assertEqual(c["targets"], [])
                    self.assertIsNone(c["equip_target"])
        self.assertEqual([c["position"] for c in player["removed"]], ["faceup", "facedown"])
        self.assertEqual(find_card(r, 1, "extra", KYUUKI)["position"], "facedown_defense")
        self.assertEqual(find_card(r, 1, "extra", ODD_EYES)["position"], "faceup")

    def test_link_pendulum_xyz_and_spell_inapplicable_fields(self):
        r = self.run_scenario(all_zones_scenario())
        link = find_card(r, 1, "mzone", KYUUKI)
        self.assertEqual(link["link"], 3)
        self.assertEqual(link["link_marker"], 0x8 | 0x2 | 0x20)
        for key in ("level", "rank", "defense", "base_defense", "lscale", "rscale"):
            self.assertIsNone(link[key], key)
        xyz = find_card(r, 1, "extra", UTOPIA)
        self.assertEqual(xyz["rank"], 4)
        for key in ("level", "link", "link_marker"):
            self.assertIsNone(xyz[key], key)
        pendulum = find_card(r, 1, "extra", ODD_EYES)
        self.assertEqual((pendulum["lscale"], pendulum["rscale"]), (4, 4))
        pzone = find_card(r, 1, "szone", ODD_EYES)
        self.assertTrue(pzone["type"] & 0x2)
        self.assertEqual((pzone["lscale"], pzone["rscale"]), (4, 4))
        spell = find_card(r, 1, "hand", SOSEI)
        for key in ("attribute", "race", "level", "rank", "link", "link_marker", "attack", "defense",
                    "base_attack", "base_defense", "lscale", "rscale"):
            self.assertIsNone(spell[key], key)
        unknown = find_card(r, 1, "grave", SLIFER)
        self.assertLess(unknown["base_attack"], 0)
        self.assertLess(unknown["base_defense"], 0)

    def test_counter_names_and_current_attack_are_engine_values(self):
        r = self.run_scenario(counter_scenario())
        c = find_card(r, 0, "mzone", BREAKER)
        self.assert_full_card(c)
        self.assertEqual(c["counters"], [{"type": 1, "count": 1, "name": Runtime.get(ROOT).strings.counter[1]}])
        self.assertEqual(c["attack"], 1900)
        self.assertEqual(c["base_attack"], 1600)

    def test_xyz_materials_keep_card_codes_names_and_order(self):
        r = self.run_scenario(overlay_scenario())
        c = find_card(r, 0, "mzone", UTOPIA)
        self.assert_full_card(c)
        self.assertEqual(c["overlay"], [{"card": code, "name": Runtime.get(ROOT).db.name(code)}
                                         for code in (HUNTER, CHARCOAL)])
        self.assertEqual(c["rank"], 4)
        self.assertIsNone(c["level"])

    def test_equips_and_continuous_targets_use_question_player_labels(self):
        r = self.run_scenario(equip_scenario())
        target = {"player": 0, "location": "mzone", "seq": 2, "card": HUNTER}
        equip = find_card(r, 1, "szone", VEIL)
        self.assertEqual(equip["equip_target"], target)
        self.assertEqual(equip["equip_to"], {"player": 0, "location": "mzone", "seq": 2,
                                            "position": "faceup_attack"})
        self.assertEqual(equip["owner"], 1)
        trap = find_card(r, 1, "szone", HAUNTED)
        self.assertEqual(trap["targets"], [target])

    def test_effect_changes_base_attack_rather_than_using_database_value(self):
        sc = scenario([{"hand": [SHRINK], "mzone": [{"seq": 0, "code": HUNTER,
                                                      "position": "faceup_attack"}]}, {}])
        r = self.run_scenario(sc, [
            {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": SHRINK}},
            {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
            {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": HUNTER}]}},
        ])
        c = find_card(r, 0, "mzone", HUNTER)
        self.assertEqual(Runtime.get(ROOT).db.get(HUNTER)["attack"], 1500)
        self.assertEqual((c["attack"], c["base_attack"]), (750, 750))

    def test_name_changed_by_an_effect_is_reported_as_the_current_name(self):
        # 青眼亚白龙①: on the field and in the GY its name is treated as 「青眼白龙」 (review 2026-12-02)
        alt_white, bewd = 38517737, 89631139
        r = self.run_scenario(scenario([{"hand": [alt_white], "mzone": [
            {"seq": 0, "code": alt_white, "position": "faceup_attack"}]}, {}]))
        field = find_card(r, 0, "mzone", alt_white)
        self.assertEqual((field["code_now"], field["name_now"]), (bewd, "青眼白龙"))
        hand = find_card(r, 0, "hand", alt_white)
        self.assertEqual((hand["code_now"], hand["name_now"]), (None, None))

    def test_unknown_printed_stats_remain_signed_off_field(self):
        r = self.run_scenario(scenario([{"hand": [SLIFER], "mzone": [
            {"seq": 0, "code": SLIFER, "position": "faceup_attack"}]}, {}]))
        hand = find_card(r, 0, "hand", SLIFER)
        field = find_card(r, 0, "mzone", SLIFER)
        self.assertEqual((hand["base_attack"], hand["base_defense"]), (-2, -2))
        self.assertEqual((field["base_attack"], field["base_defense"]), (0, 0),
                         "get_base_atk_def resolves unknown base values to zero on the field")

    def test_owner_survives_control_change_when_player_one_starts(self):
        sc = scenario([{"mzone": [{"seq": 0, "code": HUNTER, "position": "faceup_attack"}]},
                       {"hand": [CHANGE_OF_HEART]}], first_player=1)
        r = self.run_scenario(sc, [
            {"player": 1, "decision": "idle", "choose": {"cmd": "activate", "card": CHANGE_OF_HEART}},
            {"player": 1, "decision": "select_place", "choose": {"place": {"player": 1, "zone": "szone", "seq": 0}}},
            {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": HUNTER}]}},
            {"player": 1, "decision": "select_place", "choose": {"place": {"player": 1, "zone": "mzone", "seq": 1}}},
        ])
        c = find_card(r, 1, "mzone", HUNTER)
        self.assertEqual((c["owner"], c["controller"]), (0, 1))

    def test_albion_simultaneous_revival_reports_three_current_attributes(self):
        r = self.run_scenario(attribute_scenario(), ATTRIBUTE_SETUP)
        cards = [find_card(r, p, "mzone", code) for p, code in ((0, ALBION), (0, KRAGEN), (1, PLASMA))]
        self.assertEqual(len([e for e in r["log"] if e["type"] == "move" and
                              e["card"] in (KRAGEN, PLASMA) and e["to"]["location"] == "mzone"]), 2)
        for c in cards:
            self.assert_full_card(c)
            self.assertIsInstance(c["attribute"], int)
            self.assertGreater(c["attribute"], 0)
            self.assertEqual(c["attribute"] & ~0x7f, 0)
        # This verifies observation transport, not an official ruling for this combination.
        self.assertEqual(len({c["attribute"] for c in cards}), 1)

    def test_http_reproduce_returns_full_state(self):
        cfg = Config({"OCG_REPRO_ROOT": ROOT, "ENGINE_SHARED_SECRET": "test-only", "PORT": "0"})
        server = ThreadingHTTPServer(("127.0.0.1", 0), make_handler(cfg))
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            req = urllib.request.Request(f"http://127.0.0.1:{server.server_address[1]}/v1/reproduce",
                data=json.dumps({"scenario": attribute_scenario(), "actions": actions(ATTRIBUTE_SETUP)}).encode(),
                headers={"Content-Type": "application/json", "X-Engine-Secret": "test-only"})
            with urllib.request.urlopen(req, timeout=30) as response:
                body = json.loads(response.read())
            self.assertTrue(body["ok"])
            r = body["result"]
            self.assertEqual(r["status"], "replayed", r.get("failure"))
            for player, code in ((0, ALBION), (0, KRAGEN), (1, PLASMA)):
                self.assert_full_card(find_card(r, player, "mzone", code))
        finally:
            server.shutdown()
            server.server_close()


if __name__ == "__main__":
    unittest.main()
