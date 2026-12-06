"""Answering one decision at a time (2026-12-04).

A plan written in one go has to predict every question the engine will ask. The other way round is
simpler: show the caller the decision the replay stopped at, and take the answer back.

  - actions.answers: an answer is bound to one decision by its index and says the engine's own choice
    (option ids, "pass", or a declaration). Nothing is matched: an id that is not offered is a bad_answer.
  - actions.ask_optional: once the setup steps are used up, a window nobody has to answer that offers its
    player an activation ends the replay there instead of being passed.
  - result.pending: the decision the replay stopped at without an answer, and whether it has to be answered.

tests/test_answers_replay.py holds the same rules on the real engine.
"""
import unittest

from ocgrepro.harness import Run
from ocgrepro.scenario import ScenarioError
from tests.test_observation_completion import ScriptedSession, actions, chaining, decision, idle, prompt

CARD, OTHER = 100, 200
YES_NO = [{"id": 0, "cmd": "yes", "answer": True}, {"id": 1, "cmd": "no", "answer": False}]


def offer(index, card=CARD, player=0):
    """The core's offer to activate one effect: nobody has to answer it."""
    return decision("effect_yn", index, player=player, desc=0, options=list(YES_NO), passable=True,
                    card={"card": card, "controller": player, "from": "mzone", "seq": 0}, activation_offer=True)


def chain_window(index, cards=(CARD,), player=0):
    return decision("chain", index, player=player, passable=True,
                    options=[{"id": i, "cmd": "chain", "card": c, "controller": player, "from": "szone", "seq": i}
                             for i, c in enumerate(cards)])


def pick_cards(index, n=3, lo=1, hi=1):
    return decision("select_card", index, min=lo, max=hi,
                    options=[{"id": i, "cmd": "card", "card": CARD + i, "from": "mzone", "seq": i} for i in range(n)])


def stepwise(answers=(), setup=None, probes=None, **more):
    return dict(actions(setup, probes), answers=[{"decision": i, "choice": c} for i, c in answers], **more)


class Answers(unittest.TestCase):
    def play(self, frames, ac):
        session = ScriptedSession(frames)
        return Run(session, ac).run(), session

    def test_an_answer_is_sent_to_the_decision_it_names(self):
        result, session = self.play([([], prompt(0)), ([], pick_cards(1)), ([], idle(2))],
                                    stepwise([(0, [1]), (1, [2])]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [1]), (1, [2])])
        self.assertEqual([r["by"] for r in result["decisions"]], ["answer", "answer", "end"])
        self.assertEqual(result["setup_consumed"], 0)

    def test_setup_steps_and_answers_work_side_by_side(self):
        step = {"player": 0, "decision": "yesno", "choose": {"answer": True}}
        result, session = self.play([([], prompt(0)), ([], pick_cards(1)), ([], idle(2))],
                                    stepwise([(1, [0])], setup=[step]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        self.assertEqual([r["by"] for r in result["decisions"]], ["setup", "answer", "end"])

    def test_an_answered_decision_is_not_offered_to_the_setup_steps(self):
        # the step would say yes; the answer bound to the decision says no, and the step is left over
        step = {"player": 0, "decision": "yesno", "choose": {"answer": True}}
        result, session = self.play([([], prompt(0)), ([], idle(1))], stepwise([(0, [1])], setup=[step]))
        self.assertEqual(session.applied, [(0, [1])])
        self.assertEqual(result["failure"]["reason"], "not_found")

    def test_an_option_that_is_not_offered_is_a_bad_answer(self):
        for choice in ([2], [0, 1], [], [True], ["0"], "skip", 0):
            with self.subTest(choice=choice):
                ac = stepwise()
                ac["answers"] = [{"decision": 0, "choice": choice}]
                try:
                    result, session = self.play([([], prompt(0)), ([], idle(1))], ac)
                except ScenarioError:
                    continue                     # the schema already refuses this form
                self.assertEqual(result["status"], "action_mismatch")
                self.assertEqual(result["failure"]["reason"], "bad_answer")
                self.assertEqual(session.applied, [], "nothing is sent for a bad answer")
                self.assertEqual(result["pending"]["decision"]["index"], 0)
                self.assertTrue(result["pending"]["required"])

    def test_the_number_of_cards_is_held_to_the_limits_of_the_selection(self):
        frames = lambda: [([], pick_cards(0, n=3, lo=2, hi=2)), ([], idle(1))]
        result, session = self.play(frames(), stepwise([(0, [0])]))
        self.assertEqual(result["failure"]["reason"], "bad_answer")
        self.assertEqual(session.applied, [])
        result, session = self.play(frames(), stepwise([(0, [0, 2])]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0, 2])])

    def test_pass_answers_a_window_nobody_has_to_answer_and_nothing_else(self):
        result, session = self.play([([], chain_window(0)), ([], idle(1))], stepwise([(0, "pass")]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, "pass")])
        result, session = self.play([([], prompt(0)), ([], idle(1))], stepwise([(0, "pass")]))
        self.assertEqual(result["failure"]["reason"], "bad_answer")
        self.assertEqual(session.applied, [])

    def test_the_other_answer_forms_are_checked_like_the_steps_that_write_them(self):
        finish = decision("select_unselect", 0, finishable=True, cancelable=False,
                          options=[{"id": 0, "cmd": "card", "card": CARD, "from": "mzone", "seq": 0}])
        number = decision("announce_number", 0, values=[1, 2, 3])
        cases = [(finish, {"finish": True}, True), (finish, {"cancel": True}, False),
                 (number, {"value": 2}, True), (number, {"value": 7}, False), (number, {"finish": True}, False),
                 (prompt(0), {"value": 1}, False)]
        for d, choice, accepted in cases:
            with self.subTest(kind=d["kind"], choice=choice):
                result, session = self.play([([], d), ([], idle(1))], stepwise([(0, choice)]))
                if accepted:
                    self.assertEqual(result["status"], "completed")
                    self.assertEqual(session.applied, [(0, choice)])
                else:
                    self.assertEqual(result["failure"]["reason"], "bad_answer")
                    self.assertEqual(session.applied, [])

    def test_an_answer_takes_over_a_selection_whose_step_listed_too_few_cards(self):
        # one card per prompt (select_unselect): the step lists one card, the engine asks for another
        unselect = lambda index, cards: decision("select_unselect", index, finishable=False, cancelable=False,
                                                 options=[{"id": i, "cmd": "card", "card": c, "from": "mzone", "seq": i}
                                                          for i, c in enumerate(cards)])
        step = {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": CARD}]}}
        frames = lambda: [([], unselect(0, [CARD, OTHER])), ([], unselect(1, [OTHER])), ([], idle(2))]
        result, session = self.play(frames(), actions([step]))
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["pending"]["decision"]["index"], 1)
        self.assertEqual(session.applied, [(0, [0])])
        result, session = self.play(frames(), stepwise([(1, [0])], setup=[step]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        self.assertEqual(result["setup_consumed"], 1)
        # while the step still has a card to give, an answer inside its list is refused
        two = {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": CARD}, {"card": OTHER}]}}
        result, session = self.play(frames(), stepwise([(1, [0])], setup=[two]))
        self.assertEqual(result["failure"]["reason"], "bad_answer")

    def test_an_answer_for_a_decision_that_never_comes_is_reported(self):
        result, session = self.play([([], prompt(0)), ([], idle(1))], stepwise([(0, [0]), (5, [0])]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "answer_not_reached")
        self.assertEqual(result["failure"]["answers"], [5])

    def test_one_decision_cannot_be_answered_twice(self):
        with self.assertRaises(ScenarioError):
            Run(ScriptedSession([([], idle(0))]), stepwise([(0, [0]), (0, [1])]))

    def test_the_choices_of_a_replay_sent_back_as_answers_give_the_same_replay(self):
        step = {"player": 0, "decision": "yesno", "choose": {"answer": False}}
        frames = lambda: [([], chain_window(0, cards=())), ([], prompt(1)), ([], chain_window(2)), ([], idle(3))]
        first, session = self.play(frames(), actions([step]))
        self.assertEqual(session.applied, [(0, "pass"), (1, [1]), (2, "pass")])
        again, session2 = self.play(frames(), stepwise([(r["decision"]["index"], r["choice"])
                                                      for r in first["decisions"] if r["by"] != "end"]))
        self.assertEqual(session2.applied, session.applied)
        self.assertEqual(again["status"], "completed")


class AskBeforePassing(unittest.TestCase):
    def play(self, frames, ac):
        session = ScriptedSession(frames)
        return Run(session, ac).run(), session

    def test_without_the_flag_a_window_that_offers_something_is_passed(self):
        result, session = self.play([([], offer(0)), ([], idle(1))], actions())
        self.assertEqual(session.applied, [(0, "pass")])
        self.assertEqual(result["completion"]["kind"], "action_window")

    def test_with_the_flag_the_replay_stops_at_an_offer_to_activate(self):
        result, session = self.play([([], offer(0)), ([], idle(1))], stepwise(ask_optional=True))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["completion"], {"kind": "choice_window", "decision_index": 0})
        self.assertEqual(session.applied, [])
        self.assertEqual(result["pending"]["decision"]["kind"], "effect_yn")
        self.assertFalse(result["pending"]["required"])
        self.assertEqual(result["decisions"][-1]["by"], "end")

    def test_with_the_flag_the_replay_stops_at_a_chain_window_that_lists_an_activation(self):
        result, session = self.play([([], chain_window(0, cards=(CARD, OTHER))), ([], idle(1))],
                                    stepwise(ask_optional=True))
        self.assertEqual(result["completion"], {"kind": "choice_window", "decision_index": 0})
        self.assertEqual([o["card"] for o in result["pending"]["decision"]["options"]], [CARD, OTHER])

    def test_the_replay_text_names_each_offered_activation_once(self):
        from ocgrepro.render_zh import _decision_line
        window = chain_window(3, cards=(CARD,))
        window["options"][0].update(name="测试卡", desc_text="效果变更")
        line = _decision_line({"decision": window, "by": "end", "choice": None})
        self.assertIn("P0 可以发动测试卡（效果变更），也可以都不发动", line)
        passed = _decision_line({"decision": window, "by": "answer", "choice": "pass"})
        self.assertIn("P0 可以发动测试卡（效果变更），选择不发动", passed)

    def test_a_window_with_nothing_to_activate_is_passed_even_with_the_flag(self):
        result, session = self.play([([], chain_window(0, cards=())), ([], idle(1))], stepwise(ask_optional=True))
        self.assertEqual(session.applied, [(0, "pass")])
        self.assertEqual(result["completion"]["kind"], "action_window")

    def test_the_answer_to_the_window_lets_the_replay_go_on_to_the_next_one(self):
        frames = lambda: [([], offer(0)), ([chaining()], chain_window(1, cards=(OTHER,), player=1)), ([], idle(2))]
        result, session = self.play(frames(), stepwise([(0, [0])], ask_optional=True))
        self.assertEqual(session.applied, [(0, [0])])
        self.assertEqual(result["completion"], {"kind": "choice_window", "decision_index": 1})
        self.assertEqual(result["pending"]["decision"]["player"], 1)
        result, session = self.play(frames(), stepwise([(0, [0]), (1, "pass")], ask_optional=True))
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")])
        self.assertEqual(result["completion"]["kind"], "action_window")

    def test_windows_before_the_given_decision_are_passed_as_usual(self):
        frames = [([], offer(0)), ([], offer(1, card=OTHER)), ([], idle(2))]
        result, session = self.play(frames, stepwise(ask_optional=True, ask_optional_from=1))
        self.assertEqual(session.applied, [(0, "pass")])
        self.assertEqual(result["completion"], {"kind": "choice_window", "decision_index": 1})

    def test_while_setup_steps_are_left_a_window_they_do_not_answer_is_passed(self):
        step = {"player": 0, "decision": "yesno", "choose": {"answer": True}}
        result, session = self.play([([], offer(0)), ([], prompt(1)), ([], offer(2)), ([], idle(3))],
                                    stepwise(setup=[step], ask_optional=True))
        self.assertEqual(session.applied, [(0, "pass"), (1, [0])])
        self.assertEqual(result["completion"], {"kind": "choice_window", "decision_index": 2})


class Pending(unittest.TestCase):
    def play(self, frames, ac):
        session = ScriptedSession(frames)
        return Run(session, ac).run(), session

    def test_a_question_that_has_to_be_answered(self):
        result, _ = self.play([([], prompt(0))], actions())
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(result["pending"], {"required": True, "decision": result["failure"]["decision"]})
        self.assertEqual([o["cmd"] for o in result["pending"]["decision"]["options"]], ["yes", "no"])

    def test_the_window_in_which_the_next_action_is_chosen(self):
        result, _ = self.play([([], idle(0))], actions())
        self.assertEqual(result["completion"]["kind"], "action_window")
        self.assertEqual(result["pending"]["decision"]["kind"], "idle")
        self.assertTrue(result["pending"]["required"])

    def test_a_step_that_does_not_fit_leaves_its_decision_pending(self):
        step = {"player": 0, "decision": "yesno", "choose": {"answer": True, "card": OTHER}}
        result, _ = self.play([([], prompt(0)), ([], idle(1))], actions([step]))
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["pending"]["decision"]["index"], 0)

    def test_nothing_is_pending_when_the_duel_is_over(self):
        result, _ = self.play([([], prompt(0))], stepwise([(0, [0])]))
        self.assertEqual(result["completion"], {"kind": "duel_end"})
        self.assertIsNone(result["pending"])


if __name__ == "__main__":
    unittest.main()
