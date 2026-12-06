"""The end-of-replay state says whether each card on the field has its effects negated (`disabled`, from the
core's STATUS_DISABLED). A question about a result ("after the attack is cancelled, is that monster still
negated?") is answered by the state where the replay stops, so the flag has to be there.

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_state_disabled
"""
import os
import unittest

from ocgrepro.api import reproduce

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
VEIL = 12735388           # 虹之衣: the monster the equipped monster battles is negated during the Battle Phase
RED_DRAGON = 70902743     # 红莲魔龙 (an effect monster to attack)
HAUNTED = 97077563        # 活死人的呼声: a monster special summoned during the attack makes the attack replay
HUNTER, CHARCOAL = 1184620, 13179332    # 魔物狩人, 大木炭18 (filler)


def scenario():
    return {"schema": "ocg-repro-scenario/v1", "seed": 2026, "first_player": 0, "players": [
        {"lp": 8000, "draw_count": 0, "mzone": [{"seq": 0, "code": HUNTER, "position": "faceup_attack"}],
         "szone": [{"seq": 0, "code": VEIL, "position": "faceup", "equip_to": {"player": 0, "zone": "mzone", "seq": 0}}]},
        {"lp": 8000, "draw_count": 0, "grave": [CHARCOAL],
         "mzone": [{"seq": 0, "code": RED_DRAGON, "position": "faceup_defense"}],
         "szone": [{"seq": 0, "code": HAUNTED, "position": "facedown"}]}]}


ATTACK = [
    {"player": 0, "decision": "idle", "choose": {"cmd": "to_bp"}},
    {"player": 0, "decision": "battle", "choose": {"cmd": "attack", "card": HUNTER}},
    {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": RED_DRAGON, "controller": 1}]}},
]
REPLAY_THEN_CANCEL = [
    {"player": 1, "decision": "chain", "choose": {"card": HAUNTED}},
    {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": CHARCOAL, "controller": 1, "from": "grave"}]}},
    {"player": 1, "decision": "select_place", "choose": {"place": {"player": 1, "zone": "mzone", "seq": 1}}},
    {"player": 0, "decision": "yesno", "choose": {"answer": False}},      # 战斗回卷，是否继续攻击？ -> no
]


def run(setup):
    return reproduce(ROOT, scenario(), {"schema": "ocg-repro-actions/v1", "setup": setup, "probes": []})


def card(result, player, code):
    return next(c for c in result["state"]["players"][str(player)]["mzone"] if c and c["card"] == code)


class StateDisabledTest(unittest.TestCase):
    def test_negation_stays_after_the_attack_is_cancelled_on_replay(self):
        r = run(ATTACK + REPLAY_THEN_CANCEL)
        self.assertEqual(r["status"], "replayed", r.get("failure"))
        last = r["decisions"][-1]
        self.assertEqual((last["by"], last["decision"]["kind"], last["decision"]["player"]), ("end", "battle", 0),
                         "the replay stops at our battle command after the attack was cancelled")
        self.assertIs(card(r, 1, RED_DRAGON)["disabled"], True)
        self.assertIs(card(r, 1, CHARCOAL)["disabled"], False)
        self.assertIs(card(r, 0, HUNTER)["disabled"], False)
        self.assertIs(next(c for c in r["state"]["players"]["0"]["szone"] if c)["disabled"], False)

    def test_not_negated_before_the_attack(self):
        r = run([])
        self.assertIs(card(r, 1, RED_DRAGON)["disabled"], False)
        self.assertIs(r["state"]["players"]["1"]["grave"][0]["disabled"], False,
                      "the complete-state contract also reports status outside the field")


if __name__ == "__main__":
    unittest.main()
