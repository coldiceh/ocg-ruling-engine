"""Battle timings ("at" on setup steps and probes; decision.timing).

During the battle and damage steps the core sends no MSG_NEW_PHASE, so a decision's "phase" stays
at the last announced phase. The core does send a HINT_EVENT before each battle window; the
adapter keeps it as decision.timing and a step or probe can name it in "at".

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_timing
"""
import copy
import json
import os
import unittest

from ocgrepro.api import reproduce

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
HONEST = 37742478
MIRROR_FORCE, EVACUATION, CYBER, ORION, KURIBOH = 44095762, 94192409, 70095154, 2971090, 40640057


def p08():
    with open(os.path.join(HERE, "frozen", "probe", "P08.json"), encoding="utf-8") as f:
        return json.load(f)


def honest_decision(result):
    return next(d for d in result["decisions"] if d.get("by") == "setup" and d["decision"]["kind"] == "chain")


class TimingTest(unittest.TestCase):
    def test_damage_step_windows_carry_their_timing_while_phase_stays(self):
        doc = p08()
        r = reproduce(ROOT, doc["scenario"], doc["actions"])
        chain = [d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "chain"]
        seen = [(d.get("timing") or {}).get("at") for d in chain]
        for at in ("attack_declaration", "damage_step_start", "before_damage_calc", "damage_calc",
                   "after_damage_calc", "damage_step_end"):
            self.assertIn(at, seen, at)
        # the core announces no battle or damage step: from the first battle command on, the engine reports
        # the battle step itself (review 2026-12-02)
        self.assertEqual({d["phase"] for d in chain if (d.get("timing") or {}).get("at")}, {"battle_step"})
        battle = [d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "battle"]
        self.assertTrue(battle and all(d["phase"] == "battle_step" for d in battle))
        self.assertEqual(honest_decision(r)["decision"]["timing"]["id"], 41)
        self.assertEqual(honest_decision(r)["decision"]["timing"]["text"], "伤害计算前")

    def test_without_at_the_first_window_offering_the_card_is_used(self):
        doc = p08()
        actions = copy.deepcopy(doc["actions"])
        del actions["setup"][3]["at"]
        actions["probes"] = []
        r = reproduce(ROOT, doc["scenario"], actions)
        self.assertEqual(r["status"], "replayed")
        self.assertEqual(honest_decision(r)["decision"]["timing"]["at"], "damage_step_start")

    def test_unknown_at_value_is_invalid_input(self):
        doc = p08()
        actions = copy.deepcopy(doc["actions"])
        actions["setup"][3]["at"] = "main_phase"
        r = reproduce(ROOT, doc["scenario"], actions)
        self.assertEqual(r["status"], "invalid_input")

    def test_attack_declaration_is_set_by_the_attack_and_cleared_by_the_next_action_choice(self):
        # The first attack is bounced in its attack declaration window; the next battle command has no
        # timing, and the second attack's declaration window is attack_declaration again.
        scenario = {"schema": "ocg-repro-scenario/v1", "seed": 7, "first_player": 0, "players": [
            {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 3,
             "mzone": [{"seq": 0, "code": CYBER, "position": "faceup_attack"}, {"seq": 1, "code": ORION, "position": "faceup_attack"}]},
            {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 3,
             "szone": [{"seq": 0, "code": EVACUATION, "position": "facedown"}, {"seq": 1, "code": MIRROR_FORCE, "position": "facedown"}]}]}
        actions = {"schema": "ocg-repro-actions/v1", "setup": [
            {"player": 0, "decision": "idle", "choose": {"cmd": "to_bp"}},
            {"player": 0, "decision": "battle", "choose": {"cmd": "attack", "card": CYBER}},
            {"player": 1, "decision": "chain", "choose": {"card": EVACUATION, "from": "szone"}, "at": "attack_declaration"},
            {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": CYBER, "controller": 0, "from": "mzone"}]}},
            {"player": 0, "decision": "battle", "choose": {"cmd": "attack", "card": ORION}}],
            "probes": [{"after": 5, "player": 1, "decision_kind": "chain", "target": {"card": MIRROR_FORCE},
                        "at": "attack_declaration"}]}
        r = reproduce(ROOT, scenario, actions)
        self.assertEqual(r["status"], "replayed")
        battle = [d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "battle"]
        self.assertEqual([d.get("timing") for d in battle], [None] * len(battle))
        self.assertEqual(r["probes"][0]["result"], "present")
        self.assertEqual({(w.get("timing") or {}).get("at") for w in r["probes"][0]["windows"]}, {"attack_declaration"})

    def test_an_effect_conducting_damage_calculation_keeps_the_surrounding_timing(self):
        # 攻击诱导铠甲 at attack declaration redirects the attack and conducts damage calculation during its
        # resolution (Duel.CalculateDamage writes its own MSG_ATTACK and damage step). Its damage step windows
        # carry their own timings; afterwards the attack declaration windows are attack_declaration again.
        armor, doron = 3103067, 756652
        scenario = {"schema": "ocg-repro-scenario/v1", "seed": 7, "first_player": 0, "players": [
            {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 3, "mzone": [{"seq": 0, "code": CYBER, "position": "faceup_attack"}]},
            {"lp": 8000, "draw_count": 0, "deck": [KURIBOH] * 3,
             "mzone": [{"seq": 0, "code": ORION, "position": "faceup_attack"}, {"seq": 1, "code": doron, "position": "faceup_attack"}],
             "szone": [{"seq": 0, "code": armor, "position": "facedown"}]}]}
        actions = {"schema": "ocg-repro-actions/v1", "setup": [
            {"player": 0, "decision": "idle", "choose": {"cmd": "to_bp"}},
            {"player": 0, "decision": "battle", "choose": {"cmd": "attack", "card": CYBER}},
            {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": ORION, "controller": 1, "from": "mzone"}]}},
            {"player": 1, "decision": "chain", "choose": {"card": armor, "from": "szone"}, "at": "attack_declaration"},
            {"player": 1, "decision": "select_option", "choose": {"option": armor * 16 + 1}},
            {"player": 1, "decision": "select_card", "choose": {"cards": [{"card": doron, "controller": 1, "from": "mzone"}]}}],
            "probes": []}
        r = reproduce(ROOT, scenario, actions)
        self.assertEqual(r["status"], "replayed")
        self.assertEqual(sum(1 for e in r["log"] if e["type"] == "attack"), 2, "the effect writes its own MSG_ATTACK")
        chain = [d["decision"] for d in r["decisions"] if d["decision"]["kind"] == "chain" and d["decision"]["turn"] == 1
                 and d["decision"]["phase"] in ("battle_start", "battle_step")]
        seen = [(d.get("timing") or {}).get("at") for d in chain]
        self.assertEqual(seen, ["attack_declaration"] * 4 + ["after_damage_calc"] * 2 + ["damage_step_end"] * 2
                         + ["attack_declaration"] * 2)

        # The interval follows the active chain independently of its starting timing.
        # This core emits CHAIN_END before these later timing windows: the interval closes,
        # but timings reached afterwards cannot turn their missing inquiries into absence.
        actions["probes"] = [{"after": 4, "player": 1, "decision_kind": "yesno",
                              "target": {"card": armor}, "until": "chain_end", "at": at}
                             for at in ("after_damage_calc", "damage_step_end")]
        bounded = reproduce(ROOT, scenario, actions)
        self.assertEqual(bounded["status"], "not_reproduced")
        self.assertEqual(bounded["failure"]["reason"], "probe_not_reached")
        for p in bounded["probes"]:
            self.assertEqual(p["result"], "not_reached")
            self.assertEqual(p["windows"], [])
            self.assertTrue(p["interval"]["completed"])
            self.assertEqual(bounded["log"][p["interval"]["log_index"]]["type"], "chain_end")
            matching = [d for d in bounded["decisions"]
                        if (d["decision"].get("timing") or {}).get("at") == p["at"]]
            self.assertTrue(matching)
            self.assertTrue(all(d["log_pos"] > p["interval"]["log_index"] for d in matching))
        self.assertEqual(bounded["log"], r["log"])
        self.assertEqual(bounded["state"], r["state"])

    def test_a_step_whose_timing_never_comes_reports_the_timings_it_saw(self):
        doc = p08()
        actions = copy.deepcopy(doc["actions"])
        actions["setup"][3]["at"] = "damage_calc"      # Honest cannot be activated during damage calculation
        actions["probes"] = []
        r = reproduce(ROOT, doc["scenario"], actions)
        self.assertEqual((r["status"], r["reason_code"]), ("not_reproduced", "action_mismatch"))
        self.assertEqual(r["failure"]["step"], 3)
        detail = r["failure"]["detail"]
        self.assertIn("at=damage_calc", detail)
        for at in ("attack_declaration", "damage_step_start", "before_damage_calc", "damage_calc"):
            self.assertIn(at, detail)


if __name__ == "__main__":
    unittest.main()
