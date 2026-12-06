"""Cards a scenario puts in the graveyard (and face-up banished cards) count as properly summoned.

A question's monster in the graveyard was normally on the field before. A Link (or any Extra Deck /
Special-Summon-only) monster placed there without the "procedure complete" status cannot be revived by any
effect, its own included, so a premise such as "the opponent's 赐炎之咎姬 in the graveyard activates ③ and
Special Summons itself" could never be built (the trigger is not even offered).

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_scenario_proc
"""
import os
import unittest

from ocgrepro.api import reproduce

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
KYUUKI = 2772337          # 赐炎之咎姬 (Link-3): ③ in the GY when a monster is Special Summoned to the opponent's field
SOSEI = 83764718          # 死者苏生
CHARCOAL = 13179332       # 大木炭18 (FIRE normal monster, filler)


def scenario():
    return {"schema": "ocg-repro-scenario/v1", "seed": 2026, "first_player": 0, "players": [
        {"lp": 8000, "draw_count": 0, "hand": [SOSEI], "grave": [CHARCOAL],
         "mzone": [{"seq": 0, "code": KYUUKI, "position": "faceup_attack"}]},
        {"lp": 8000, "draw_count": 0, "grave": [KYUUKI],
         "mzone": [{"seq": 0, "code": CHARCOAL, "position": "faceup_attack"}]}]}


SETUP = [
    {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": SOSEI}},
    {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "szone", "seq": 0}}},
    {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": CHARCOAL, "controller": 0, "from": "grave"}]}},
    {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "mzone", "seq": 1}}},
    {"player": 0, "decision": "select_position", "choose": {"position": "faceup_attack"}},
    # the opponent's graveyard 赐炎之咎姬 ③ (lone optional trigger, no chain: an EFFECTYN prompt)
    {"player": 1, "decision": "effect_yn", "choose": {"answer": True}},
    {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": CHARCOAL, "controller": 1, "from": "mzone"}]}},
    {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": KYUUKI, "controller": 0, "from": "mzone"}]}},
    {"player": 1, "decision": "select_place", "choose": {"place": {"player": 1, "zone": "mzone", "seq": 1}}},
]


class GraveyardProcedureCompleteTest(unittest.TestCase):
    def test_a_link_monster_in_the_graveyard_revives_itself(self):
        probes = [
            # ours, destroyed by that same resolution: its ③ is not offered (the script's "already in the GY"
            # check); a chain probe sees the empty window after the chain, an effect_yn probe sees no prompt
            {"after": len(SETUP), "player": 0, "decision_kind": "chain", "target": {"card": KYUUKI, "from": "grave"}},
            {"after": len(SETUP), "player": 0, "decision_kind": "effect_yn", "target": {"card": KYUUKI}},
        ]
        r = reproduce(ROOT, scenario(), {"schema": "ocg-repro-actions/v1", "setup": SETUP, "probes": probes})
        self.assertEqual(r["status"], "not_reproduced", r.get("failure"))   # only because probe 2 is not reached
        self.assertEqual(r["failure"]["reason"], "probe_not_reached")
        self.assertEqual([p["result"] for p in r["probes"]], ["absent", "not_reached"])
        moves = [(e["name"], e["from"]["location"], e["to"]["location"], e["to"]["player"])
                 for e in r["log"] if e["type"] == "move"]
        self.assertIn(("赐炎之咎姬", "mzone", "grave", 0), moves)
        self.assertIn(("赐炎之咎姬", "grave", "mzone", 1), moves, "the opponent's copy came back from the graveyard")
        self.assertIn('c=Debug.AddCard(2772337,1,1,LOCATION_GRAVE,0,POS_FACEUP,true)', r["puzzle_lua"])

    def test_face_down_banished_cards_are_not_marked(self):
        sc = scenario()
        sc["players"][1]["removed"] = [{"code": KYUUKI, "position": "facedown"}, {"code": CHARCOAL, "position": "faceup"}]
        r = reproduce(ROOT, sc, {"schema": "ocg-repro-actions/v1", "setup": [], "probes": []})
        self.assertIn("LOCATION_REMOVED,0,POS_FACEDOWN) -- banished", r["puzzle_lua"])
        self.assertIn("LOCATION_REMOVED,0,POS_FACEUP,true) -- banished", r["puzzle_lua"])


if __name__ == "__main__":
    unittest.main()
