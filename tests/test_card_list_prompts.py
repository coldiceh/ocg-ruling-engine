"""One list of cards, however many prompts (review 2026-12-04).

A setup step that lists the cards to choose is one action. The engine may ask for them in one prompt, one
card per prompt (select_unselect), or in several prompts of different kinds one after the other: a Synchro
Summon by the core's procedure asks for the Tuner in a select_card that offers only Tuners and takes one
card, then for the other materials in a select_sum. A step that listed both materials was refused at the
first prompt ("needs 1-1 cards, step gives 2"), although the planner prompt tells the planner to list the
materials in one step. These tests run fixed decision transcripts; tests/frozen/regression/R26.json is the
same rule on the real engine.
"""
import unittest

from ocgrepro.harness import Run
from tests.test_observation_completion import ScriptedSession, actions, chaining, decision, idle, probe

A, B, C, D = 201, 202, 203, 204


def card(oid, code, seq=None, where="mzone"):
    return {"id": oid, "cmd": "card", "card": code, "controller": 0, "from": where,
            "seq": oid if seq is None else seq}


def select(kind, index, cards, *, low=1, high=1, **fields):
    extra = {"must": [], "sum": 0, "mode": 0} if kind == "select_sum" else {}
    if kind == "select_unselect":
        extra = {"finishable": False, "cancelable": False}
    return decision(kind, index, options=cards, min=low, max=high, **extra, **fields)


def step(*codes, kind="select_card"):
    return {"player": 0, "decision": kind, "choose": {"cards": [{"card": code} for code in codes]}}


class CardListAcrossPrompts(unittest.TestCase):
    def run_transcript(self, frames, ac):
        session = ScriptedSession(frames)
        return Run(session, ac).run(), session

    def test_tuner_prompt_then_sum_prompt_take_one_step(self):
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, B)], high=7)),
                  ([], idle(2))]
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["setup_consumed"], 1)
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        notes = [r.get("note") for r in result["decisions"] if r.get("by") == "setup"]
        self.assertEqual(notes, ["选卡分几次询问 1/2", "选卡分几次询问 2/2"])
        self.assertEqual({r["step"] for r in result["decisions"] if r.get("by") == "setup"}, {0})

    def test_the_second_prompt_takes_the_rest_in_one_answer(self):
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, B), card(1, C), card(2, D)], high=7)),
                  ([], idle(2))]
        result, session = self.run_transcript(frames, actions([step(A, C, B)]))
        self.assertEqual(result["status"], "completed")
        # the answer lists the cards in the order the step lists them
        self.assertEqual(session.applied, [(0, [0]), (1, [1, 0])])

    def test_the_first_listed_card_goes_to_the_first_prompt_and_the_other_to_the_next(self):
        # both listed cards are offered where one is taken: the first listed goes here, the other to the next prompt
        frames = [([], select("select_card", 0, [card(0, A), card(1, C)])),
                  ([], select("select_card", 1, [card(0, A), card(1, B)])),
                  ([], idle(2))]
        result, session = self.run_transcript(frames, actions([step(C, A)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [1]), (1, [0])])

    def test_a_list_the_prompt_takes_whole_is_one_answer_as_before(self):
        frames = [([], select("select_card", 0, [card(0, A), card(1, B)], low=2, high=2)), ([], idle(1))]
        result, session = self.run_transcript(frames, actions([step(B, A)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [1, 0])])
        self.assertIsNone(result["decisions"][0].get("note"))

    def test_then_one_card_per_prompt(self):
        # the rest of the list is asked for one card per prompt (select_unselect), and the engine closes the
        # selection itself after the last card
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_unselect", 1, [card(0, B), card(1, C)], low=2, high=2)),
                  ([], select("select_unselect", 2, [card(0, C)], low=2, high=2)),
                  ([], idle(3))]
        result, session = self.run_transcript(frames, actions([step(A, B, C)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["setup_consumed"], 1)
        self.assertEqual(session.applied, [(0, [0]), (1, [0]), (2, [0])])

    def test_the_step_after_the_list_gets_the_next_selection(self):
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, B)], high=7)),
                  ([], select("select_card", 2, [card(0, D)])),
                  ([], idle(3))]
        result, session = self.run_transcript(frames, actions([step(A, B), step(D)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["setup_consumed"], 2)
        self.assertEqual([(r["decision"]["index"], r["step"]) for r in result["decisions"] if r.get("by") == "setup"],
                         [(0, 0), (1, 0), (2, 1)])

    def test_a_one_card_per_prompt_selection_after_the_list_is_another_selection(self):
        # the list was used up by a prompt that takes its cards in one answer, so the step is done: a
        # select_unselect prompt that follows is not "finish this selection", it is the next step's
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, B)], high=7)),
                  ([], decision("select_unselect", 2, options=[card(0, D)], min=1, max=1, finishable=True, cancelable=False)),
                  ([], idle(3))]
        result, session = self.run_transcript(frames, actions([step(A, B), step(D, kind="select_unselect")]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0]), (2, [0])])
        # without a step for it, it is a pending required choice: nothing is finished for the plan
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])

    def test_what_follows_the_selection_belongs_after_the_step(self):
        # the chain that starts once the last listed card is chosen is seen by a probe that looks after the step
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, B)], high=7)),
                  ([chaining(), {"type": "chain_end"}], idle(2))]
        result, _ = self.run_transcript(frames, actions([step(A, B)], [probe(after=1, until="chain_end", desc=None)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["probes"][0]["result"], "absent")
        self.assertTrue(result["probes"][0]["interval"]["completed"])

    def test_a_listed_card_no_prompt_offers_is_still_a_mismatch(self):
        # B is never offered: the Tuner prompt takes A, and the selection is over before B was chosen
        frames = [([], select("select_card", 0, [card(0, A)])), ([], idle(1))]
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["failure"]["step"], 0)
        self.assertEqual(result["failure"]["detail"], "the selection ended before every listed card was chosen")
        self.assertEqual(result["failure"]["decision"]["kind"], "idle")
        self.assertEqual(session.applied, [(0, [0])])

    def test_the_next_prompt_offering_none_of_the_rest_is_a_mismatch_there(self):
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, C), card(1, D)], high=7))]
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["failure"]["decision"]["index"], 1)
        self.assertEqual(result["failure"]["detail"], "none of the cards the step still lists is offered here")
        self.assertEqual(session.applied, [(0, [0])], "nothing is chosen for the plan at the second prompt")

    def test_a_prompt_that_offers_no_listed_card_is_refused_as_before(self):
        frames = [([], select("select_card", 0, [card(0, C)]))]
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["failure"]["decision"]["index"], 0)
        self.assertEqual(session.applied, [])

    def test_fewer_listed_cards_than_the_prompt_needs_is_a_mismatch(self):
        # the prompt needs two of its cards and the step lists one of them (and one it does not offer)
        frames = [([], select("select_card", 0, [card(0, A), card(1, C)], low=2, high=2))]
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertIn("needs 2-2 cards here", result["failure"]["detail"])
        self.assertEqual(session.applied, [])

    def test_a_single_card_step_never_spans_prompts(self):
        frames = [([], select("select_card", 0, [card(0, A)])),
                  ([], select("select_sum", 1, [card(0, B)], high=7))]
        result, session = self.run_transcript(frames, actions([step(A)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(result["failure"]["decision"]["kind"], "select_sum")
        self.assertEqual(session.applied, [(0, [0])])

    def test_copies_on_the_field_stay_ambiguous(self):
        # two copies of one card on the field are two different options: the step has to say which
        frames = [([], select("select_card", 0, [card(0, A, seq=0), card(1, A, seq=1)])),
                  ([], select("select_sum", 1, [card(0, B)], high=7))]
        result, session = self.run_transcript(frames, actions([step(A, B)]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_unique")
        self.assertEqual(session.applied, [])


if __name__ == "__main__":
    unittest.main()
