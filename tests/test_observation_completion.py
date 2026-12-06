"""Mechanical replay completion: required choices, exact probes and bounded chain observations."""
import unittest

from ocgrepro.harness import Run
from ocgrepro.scenario import ScenarioError


CARD = 100
DESC = CARD * 16 + 2


def decision(kind, index, *, player=0, options=None, passable=False, **fields):
    return {"kind": kind, "index": index, "player": player, "phase": "main1", "turn": 1,
            "turn_player": 0, "passable": passable, "options": options or [], "timing": None,
            "chain_links": 0, "in_activation": False, "in_resolution": False, **fields}


def idle(index):
    return decision("idle", index, options=[{"id": 0, "cmd": "activate", "card": CARD}])


def prompt(index, card=CARD):
    return decision("yesno", index, desc=card * 16 + 2,
                    options=[{"id": 0, "cmd": "yes", "answer": True},
                             {"id": 1, "cmd": "no", "answer": False}], in_resolution=True)


def chaining(card=CARD):
    return {"type": "chaining", "player": 0, "card": card, "desc": card * 16 + 1,
            "link": 1, "activated_from": {"player": 0, "location": "mzone", "seq": 0}}


def probe(*, after=0, until=None, kind="yesno", card=CARD, desc=DESC, at=None):
    item = {"after": after, "player": 0, "decision_kind": kind, "target": {"card": card}}
    if desc is not None:
        item["target"]["desc"] = desc
    if until is not None:
        item["until"] = until
    if at is not None:
        item["at"] = at
    return item


def actions(setup=None, probes=None):
    return {"schema": "ocg-repro-actions/v1", "setup": setup or [], "probes": probes or []}


class ScriptedSession:
    """Fixed protocol transcript; apply only advances to the next recorded decision."""
    def __init__(self, frames):
        self.frames = frames
        self.cursor = 0
        self.loaded = False
        self.events = []
        self.event_timing = []
        self.applied = []

    def legal_actions(self):
        if self.cursor >= len(self.frames):
            return None
        frame = self.frames[self.cursor]
        events, d = frame[:2]
        if not self.loaded:
            self.events.extend(events)
            self.event_timing.extend(frame[2] if len(frame) > 2 else [None] * len(events))
            self.loaded = True
        return d

    def apply(self, d, choice):
        self.applied.append((d["index"], choice))
        self.cursor += 1
        self.loaded = False

    def log(self):
        return self.events

    def responses(self):
        return self.applied


class ObservationCompletionTest(unittest.TestCase):
    def run_transcript(self, frames, ac):
        session = ScriptedSession(frames)
        return Run(session, ac).run(), session

    def test_consumed_steps_do_not_complete_a_required_place_choice(self):
        d = decision("select_place", 0, options=[{"id": 0, "place": {"player": 0, "zone": "mzone", "seq": 0}}])
        result, session = self.run_transcript([([], d)], actions())
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(result["setup_consumed"], 0)
        self.assertEqual(result["failure"]["decision"]["kind"], "select_place")
        self.assertEqual(session.applied, [], "no default choice is sent")

    def test_matching_prompt_is_an_explicit_observation_stop(self):
        result, session = self.run_transcript([([], prompt(0))], actions(probes=[probe()]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["completion"], {"kind": "probe_window", "decision_index": 0, "probe_indices": [0]})
        self.assertEqual(result["probes"][0]["result"], "present")
        self.assertEqual(session.applied, [])

    def test_another_prompt_does_not_authorize_stopping_at_a_required_choice(self):
        result, _ = self.run_transcript([([], prompt(0, CARD + 1))], actions(probes=[probe()]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(result["probes"][0]["result"], "incomplete")

    def test_chaining_cannot_satisfy_a_card_only_yesno_or_effect_yn_probe(self):
        for kind in ("yesno", "effect_yn", "idle", "battle"):
            with self.subTest(kind=kind):
                result, _ = self.run_transcript([([chaining(), {"type": "chain_end"}], idle(0))],
                                                actions(probes=[probe(kind=kind, desc=None)]))
                self.assertNotEqual(result["probes"][0]["result"], "present_auto")

    def test_chain_probe_retains_automatic_activation(self):
        result, _ = self.run_transcript([([chaining(), {"type": "chain_end"}], idle(0))],
                                        actions(probes=[probe(kind="chain", desc=None)]))
        self.assertEqual(result["probes"][0]["result"], "present_auto")

    def test_chain_interval_spans_later_explicit_steps_and_proves_no_prompt(self):
        choose = decision("select_card", 1, options=[{"id": 0, "card": 200}], min=1, max=1,
                          in_resolution=True)
        setup = [{"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CARD}},
                 {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": 200}]}}]
        result, _ = self.run_transcript([([], idle(0)), ([chaining()], choose),
                                        ([{"type": "chain_end"}], idle(2))],
                                       actions(setup, [probe(after=1, until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["setup_consumed"], 2)
        p = result["probes"][0]
        self.assertEqual(p["result"], "absent")
        self.assertEqual(p["windows"], [])
        self.assertEqual(p["interval"], {"end": "chain_end", "completed": True, "log_index": 1})

    def test_end_without_observed_chain_activity_cannot_prove_absence(self):
        result, _ = self.run_transcript([([{"type": "chain_end"}], idle(0))],
                                        actions(probes=[probe(until="chain_end")]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "probe_interval_incomplete")
        self.assertFalse(result["probes"][0]["interval"]["completed"])
        self.assertEqual(result["probes"][0]["result"], "not_reached")

    def test_closed_interval_excludes_a_later_chain_inquiry(self):
        setup = [{"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CARD}},
                 {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CARD}},
                 {"player": 0, "decision": "yesno", "choose": {"answer": False}}]
        result, _ = self.run_transcript([([], idle(0)),
                                        ([chaining(), {"type": "chain_end"}], idle(1)),
                                        ([chaining()], prompt(2)),
                                        ([{"type": "chain_end"}], idle(3))],
                                       actions(setup, [probe(after=1, until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        p = result["probes"][0]
        self.assertEqual(p["result"], "absent")
        self.assertEqual(p["windows"], [])
        self.assertEqual(p["interval"]["log_index"], 1)

    def test_later_inquiry_cannot_authorize_a_stop_for_a_closed_interval(self):
        setup = [{"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CARD}},
                 {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CARD}}]
        result, session = self.run_transcript([([], idle(0)),
                                              ([chaining(), {"type": "chain_end"}], idle(1)),
                                              ([chaining()], prompt(2))],
                                             actions(setup, [probe(after=1, until="chain_end")]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(result["probes"][0]["result"], "absent")
        self.assertEqual(result["probes"][0]["windows"], [])
        self.assertEqual(len(session.applied), 2)

    def test_a_question_that_came_is_a_result_without_the_end_of_its_chain(self):
        # review 2026-12-04: the probe that waits for the end of the chain had its question, and the run was
        # void all the same (probe_interval_incomplete). The wait is for saying the question never came.
        result, session = self.run_transcript([([chaining()], prompt(0))],
                                              actions(probes=[probe(), probe(until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        self.assertIsNone(result["failure"])
        self.assertEqual(result["completion"], {"kind": "probe_window", "decision_index": 0, "probe_indices": [0, 1]})
        self.assertEqual([p["result"] for p in result["probes"]], ["present", "present"])
        self.assertFalse(result["probes"][1]["interval"]["completed"])
        self.assertEqual(session.applied, [], "the question is not answered for the plan")

    def test_unclosed_interval_of_another_question_still_fails_when_a_probe_matches_the_stop(self):
        # the stop is one probe's question; the other probe waits for a question that has not come and whose
        # chain has not ended: "never asked" stays open, so the run is not complete
        result, _ = self.run_transcript([([chaining()], prompt(0))],
                                        actions(probes=[probe(), probe(until="chain_end", card=CARD + 1, desc=None)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "probe_interval_incomplete")
        self.assertEqual(result["failure"]["probes"], [1])
        self.assertIsNone(result["completion"])
        self.assertEqual(result["probes"][0]["result"], "present")
        self.assertEqual(result["probes"][1]["result"], "incomplete")
        self.assertFalse(result["probes"][1]["interval"]["completed"])

    def test_chain_interval_can_reach_a_later_timing_in_another_players_decision(self):
        d = decision("chain", 0, player=1, passable=True,
                     timing={"at": "after_damage_calc"}, in_resolution=True, chain_links=1)
        result, _ = self.run_transcript([([chaining()], d, ["attack_declaration"]),
                                        ([{"type": "chain_end"}], idle(1), ["damage_step_end"])],
                                       actions(probes=[probe(until="chain_end", at="after_damage_calc")]))
        self.assertEqual(result["status"], "completed")
        p = result["probes"][0]
        self.assertEqual(p["result"], "absent")
        self.assertEqual(p["windows"], [])
        self.assertTrue(p["interval"]["completed"])

    def test_chain_interval_timing_can_be_reached_by_an_event_without_a_decision(self):
        events = [chaining(), {"type": "chain_solving"}, {"type": "chain_end"}]
        timings = ["attack_declaration", "after_damage_calc", "damage_step_end"]
        result, _ = self.run_transcript([(events, idle(0), timings)],
                                        actions(probes=[probe(until="chain_end", at="after_damage_calc")]))
        self.assertEqual(result["status"], "completed")
        p = result["probes"][0]
        self.assertEqual(p["result"], "absent")
        self.assertTrue(p["interval"]["completed"])

    def test_chain_end_without_reaching_the_requested_timing_is_not_absence(self):
        events = [chaining(), {"type": "chain_end"}]
        result, _ = self.run_transcript([(events, idle(0), ["attack_declaration"] * 2)],
                                        actions(probes=[probe(until="chain_end", at="damage_step_end")]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "probe_not_reached")
        p = result["probes"][0]
        self.assertEqual(p["result"], "not_reached")
        self.assertTrue(p["interval"]["completed"])

    def test_timing_events_and_decisions_after_interval_closure_do_not_count(self):
        events = [chaining(), {"type": "chain_end"}, {"type": "damage_step_end"}]
        timings = ["attack_declaration", "attack_declaration", "damage_step_end"]
        d = decision("battle", 0, timing={"at": "damage_step_end"})
        result, _ = self.run_transcript([(events, d, timings)],
                                        actions(probes=[probe(until="chain_end", at="damage_step_end")]))
        self.assertEqual(result["failure"]["reason"], "probe_not_reached")
        p = result["probes"][0]
        self.assertEqual(p["result"], "not_reached")
        self.assertEqual(p["interval"]["log_index"], 1)

    def test_duel_end_does_not_stand_in_for_chain_end(self):
        result, _ = self.run_transcript([([chaining()], None)], actions(probes=[probe(until="chain_end")]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "probe_interval_incomplete")
        self.assertFalse(result["probes"][0]["interval"]["completed"])
        self.assertEqual(result["probes"][0]["result"], "incomplete")

    def test_the_question_a_chain_interval_probe_asks_about_ends_the_replay(self):
        # review 2026-12-04 (was: required_decision_pending). A plan that asks "is this question put to the
        # player while the chain resolves" cannot write the answer first: whether the question comes is what
        # it asks. The question is the probe's result, and the replay may end at it like at any probe's.
        result, session = self.run_transcript([([chaining()], prompt(0))],
                                              actions(probes=[probe(until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        self.assertIsNone(result["failure"])
        self.assertEqual(result["completion"], {"kind": "probe_window", "decision_index": 0, "probe_indices": [0]})
        self.assertEqual(result["probes"][0]["result"], "present")
        self.assertFalse(result["probes"][0]["interval"]["completed"])
        self.assertEqual(session.applied, [])

    def test_a_step_that_answers_the_question_carries_the_chain_to_its_end(self):
        setup = [{"player": 0, "decision": "yesno", "choose": {"answer": True}}]
        result, session = self.run_transcript([([chaining()], prompt(0)), ([{"type": "chain_end"}], idle(1))],
                                              actions(setup, [probe(until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["completion"], {"kind": "action_window", "decision_index": 1})
        self.assertEqual(result["probes"][0]["result"], "present")
        self.assertTrue(result["probes"][0]["interval"]["completed"])
        self.assertEqual(session.applied, [(0, [0])])

    def test_a_question_seen_earlier_does_not_excuse_another_pending_choice(self):
        # the probe has its result, but the replay stops at a required choice that is not its question
        place = decision("select_position", 1, options=[{"id": 0, "position": "faceup_attack"}], in_resolution=True)
        setup = [{"player": 0, "decision": "yesno", "choose": {"answer": True}}]
        result, _ = self.run_transcript([([chaining()], prompt(0)), ([], place)],
                                        actions(setup, [probe(until="chain_end")]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(result["failure"]["decision"]["kind"], "select_position")
        self.assertEqual(result["probes"][0]["result"], "present")

    def test_a_chain_that_ends_without_the_question_is_still_absence(self):
        result, _ = self.run_transcript([([chaining(), {"type": "chain_end"}], idle(0))],
                                        actions(probes=[probe(until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["probes"][0]["result"], "absent")
        self.assertTrue(result["probes"][0]["interval"]["completed"])

    def test_until_is_only_supported_for_inquiry_probes(self):
        with self.assertRaises(ScenarioError):
            Run(ScriptedSession([]), actions(probes=[probe(kind="chain", until="chain_end")]))

    def test_no_until_keeps_missing_prompt_unknown(self):
        result, _ = self.run_transcript([([chaining(), {"type": "chain_end"}], idle(0))],
                                        actions(probes=[probe()]))
        self.assertEqual(result["failure"]["reason"], "probe_not_reached")
        self.assertEqual(result["probes"][0]["result"], "not_reached")

    def test_multi_selection_completes_before_following_events_are_observed(self):
        setup = [{"player": 0, "decision": "select_card", "choose": {"cards": [{"card": 200}]}}]
        choose = decision("select_unselect", 0, options=[{"id": 0, "card": 200}],
                          finishable=False, in_resolution=True)
        result, _ = self.run_transcript([([chaining()], choose),
                                        ([{"type": "chain_end"}], idle(1))],
                                       actions(setup, [probe(after=1, until="chain_end")]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["setup_consumed"], 1)
        self.assertEqual(result["probes"][0]["result"], "absent")
        self.assertEqual(result["probes"][0]["interval"]["log_index"], 1)


if __name__ == "__main__":
    unittest.main()
