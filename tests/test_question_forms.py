"""A yes/no step answers the question in either prompt form (review 2026-12-04).

A card's question (是否改变效果？, the optional part of an effect) or one of the engine's own (战斗回卷，是否继续
攻击？) reaches the player as SELECT_EFFECTYN (effect_yn) or SELECT_YESNO (yesno), whichever function the
card's script calls; in the pinned script library 1409 scripts call Duel.SelectYesNo and 273 call
Duel.SelectEffectYesNo. A plan cannot tell which. Probes have looked at both forms since 2026-12-02; a step
answered only the form it named, and the other form was a mismatch. The core's offer to activate
(effect_yn, description 0 / 221) is not such a question: a yesno step never answers it.
tests/frozen/regression/R27.json and R28.json are the same rule on the real engine.
"""
import unittest

from ocgrepro.harness import Run
from tests.test_observation_completion import ScriptedSession, actions, decision, idle

CARD, OTHER = 100, 200
QUESTION = CARD * 16 + 2
YES_NO = [{"id": 0, "cmd": "yes", "answer": True}, {"id": 1, "cmd": "no", "answer": False}]
PLACE = {"controller": 0, "from": "mzone", "seq": 1}


def yesno(index, desc=QUESTION):
    return decision("yesno", index, desc=desc, options=list(YES_NO), in_resolution=True)


def effect_yn(index, desc=QUESTION, card=CARD, offer=False):
    return decision("effect_yn", index, desc=desc, options=list(YES_NO), passable=offer, in_resolution=not offer,
                    card={"card": card, **PLACE}, activation_offer=offer)


def step(kind, answer=True, **cond):
    return {"player": 0, "decision": kind, "choose": {"answer": answer, **cond}}


class EitherPromptForm(unittest.TestCase):
    def run_transcript(self, frames, ac):
        session = ScriptedSession(frames)
        return Run(session, ac).run(), session

    def test_an_effect_yn_step_answers_a_select_yesno_question(self):
        for answer, sent in ((True, [0]), (False, [1])):
            with self.subTest(answer=answer):
                result, session = self.run_transcript([([], yesno(0)), ([], idle(1))], actions([step("effect_yn", answer)]))
                self.assertEqual(result["status"], "completed")
                self.assertEqual(session.applied, [(0, sent)])

    def test_a_yesno_step_answers_a_select_effectyn_question(self):
        for answer, sent in ((True, [0]), (False, [1])):
            with self.subTest(answer=answer):
                result, session = self.run_transcript([([], effect_yn(0)), ([], idle(1))], actions([step("yesno", answer)]))
                self.assertEqual(result["status"], "completed")
                self.assertEqual(session.applied, [(0, sent)])

    def test_the_card_and_the_question_number_are_compared_in_the_other_form_too(self):
        cases = [("effect_yn", yesno(0), {"card": CARD}, True),
                 ("effect_yn", yesno(0), {"card": OTHER}, False),
                 ("effect_yn", yesno(0), {"desc": QUESTION}, True),
                 ("effect_yn", yesno(0), {"desc": QUESTION + 1}, False),
                 ("yesno", effect_yn(0), {"card": CARD}, True),
                 ("yesno", effect_yn(0), {"card": OTHER}, False),
                 ("yesno", effect_yn(0), {"desc": QUESTION}, True),
                 ("yesno", effect_yn(0), {"desc": QUESTION + 1}, False),
                 # the engine's own question (战斗回卷，是否继续攻击？) names no card
                 ("effect_yn", yesno(0, desc=30), {}, True),
                 ("effect_yn", yesno(0, desc=30), {"card": CARD}, False)]
        for kind, d, cond, answered in cases:
            with self.subTest(kind=kind, asked=d["kind"], cond=cond):
                result, session = self.run_transcript([([], d), ([], idle(1))], actions([step(kind, **cond)]))
                self.assertEqual(result["status"], "completed" if answered else "action_mismatch")
                self.assertEqual(session.applied, [(0, [0])] if answered else [])
                if not answered:
                    self.assertEqual(result["failure"]["reason"], "not_found")

    def test_a_place_cannot_be_held_to_a_select_yesno_question(self):
        # SELECT_YESNO names no controller or place: a step that wrote one is not executed on it
        for cond in ({"controller": 0}, {"from": "mzone"}, {"seq": 1}):
            with self.subTest(cond=cond):
                result, session = self.run_transcript([([], yesno(0)), ([], idle(1))], actions([step("effect_yn", **cond)]))
                self.assertEqual(result["status"], "action_mismatch")
                self.assertEqual(session.applied, [])

    def test_a_yesno_step_never_answers_the_offer_to_activate(self):
        # the offer is passed as before; the step stays for the question it was written for
        frames = [([], effect_yn(0, desc=221, offer=True)), ([], yesno(1, desc=30)), ([], idle(2))]
        result, session = self.run_transcript(frames, actions([step("yesno", False)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, "pass"), (1, [1])])
        self.assertEqual([r["by"] for r in result["decisions"]], ["pass", "setup", "end"])

    def test_an_effect_yn_step_still_answers_the_offer_first(self):
        # an effect_yn step is the answer to an offer to activate as well: it takes the first prompt it fits
        frames = [([], effect_yn(0, desc=221, offer=True)), ([], idle(1))]
        result, session = self.run_transcript(frames, actions([step("effect_yn", False)]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [1])])


if __name__ == "__main__":
    unittest.main()
