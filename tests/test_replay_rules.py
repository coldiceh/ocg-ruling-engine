"""Replay rules added 2026-11-29: a zone the plan did not write, and one activation in two prompt forms.

The second half (a named effect is confirmed, one declined card does not close a window, a probe at an
activation offer checks where the card is) answers the review of the first version of these rules."""
import unittest

from ocgrepro.harness import Run, STEP_KEYS, TARGET_KEYS, actions_schema, unsupported
from ocgrepro.scenario import ScenarioError
from tests.test_observation_completion import ScriptedSession, actions, decision

CARD, OTHER = 100, 200
YES_NO = [{"id": 0, "cmd": "yes", "answer": True}, {"id": 1, "cmd": "no", "answer": False}]


def idle(index, card=CARD):
    return decision("idle", index, options=[{"id": 0, "cmd": "summon", "card": card},
                                            {"id": 1, "cmd": "activate", "card": card}])


def place(index, *, player=0, card=CARD, seqs=(0, 1, 2), count=1, kind="select_place"):
    d = decision(kind, index, player=player, count=count,
                 options=[{"id": i, "cmd": "place", "place": {"player": player, "zone": "mzone", "seq": seq}}
                          for i, seq in enumerate(seqs)])
    if card is not None:
        d["card"] = {"card": card, "name": f"card {card}"}
    return d


def chain(index, cards=(CARD,), *, player=0, forced=False):
    return decision("chain", index, player=player, passable=not forced,
                    options=[{"id": i, "cmd": "chain", "card": c, "controller": player, "from": "mzone", "seq": i,
                              "desc": c * 16, "forced": forced} for i, c in enumerate(cards)])


def offer(index, card=CARD, *, player=0):
    return decision("effect_yn", index, player=player, passable=True, activation_offer=True, desc=221,
                    card={"card": card, "controller": player, "from": "mzone", "seq": 0}, options=list(YES_NO))


def summon(card=CARD):
    return {"player": 0, "decision": "idle", "choose": {"cmd": "summon", "card": card}}


def chaining(card=CARD, desc=None, *, player=0):
    """The event the core sends when an effect is put on the chain; it carries the effect's description."""
    return {"type": "chaining", "card": card, "player": player, "link": 1,
            "desc": card * 16 if desc is None else desc,
            "activated_from": {"player": player, "location": "mzone", "seq": 0}}


def decline(card=CARD, **more):
    return {"player": 0, "decision": "effect_yn", "choose": {"answer": False, "card": card, **more}}


def run(frames, ac):
    session = ScriptedSession(frames)
    return Run(session, ac).run(), session


def by(result):
    return [(rec["by"], rec["decision"]["kind"]) for rec in result["decisions"]]


class UnwrittenZoneTest(unittest.TestCase):
    def test_a_zone_the_plan_did_not_write_takes_the_first_one_offered(self):
        result, session = run([([], idle(0)), ([], place(1, seqs=(2, 3))), ([], idle(2))], actions([summon()]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(by(result), [("setup", "idle"), ("auto", "select_place"), ("end", "idle")])
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        self.assertEqual(result["setup_consumed"], 1, "the zone is not a setup step")
        auto = result["decisions"][1]
        self.assertEqual(auto["choice"], [0])
        self.assertEqual(auto["decision"]["options"][0]["place"], {"player": 0, "zone": "mzone", "seq": 2})
        self.assertNotIn("step", auto)

    def test_the_zone_choice_does_not_use_up_the_next_step(self):
        pick = decision("select_card", 2, options=[{"id": 0, "card": OTHER}], min=1, max=1)
        setup = [summon(), {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": OTHER}]}}]
        result, session = run([([], idle(0)), ([], place(1)), ([], pick), ([], idle(3))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(by(result), [("setup", "idle"), ("auto", "select_place"), ("setup", "select_card"), ("end", "idle")])
        self.assertEqual(result["setup_consumed"], 2)

    def test_a_written_zone_is_matched_as_before(self):
        setup = [summon(), {"player": 0, "decision": "select_place",
                            "choose": {"place": {"player": 0, "zone": "mzone", "seq": 2}}}]
        result, session = run([([], idle(0)), ([], place(1)), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(by(result), [("setup", "idle"), ("setup", "select_place"), ("end", "idle")])
        self.assertEqual(session.applied[1], (1, [2]))

    def test_a_written_zone_the_engine_does_not_offer_is_still_a_mismatch(self):
        setup = [summon(), {"player": 0, "decision": "select_place",
                            "choose": {"place": {"player": 0, "zone": "mzone", "seq": 4}}}]
        result, session = run([([], idle(0)), ([], place(1))], actions(setup))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["failure"]["step"], 1)
        self.assertEqual(session.applied, [(0, [0])], "no other zone is tried")

    def test_only_the_placement_of_one_named_card_is_chosen(self):
        cases = {"a zone an effect asks for (no card)": place(1, card=None),
                 "zones to disable": place(1, kind="select_disfield"),
                 "several zones at once": place(1, count=2)}
        for name, pending in cases.items():
            with self.subTest(name):
                result, session = run([([], idle(0)), ([], pending)], actions([summon()]))
                self.assertEqual(result["status"], "action_mismatch")
                self.assertEqual(result["failure"]["reason"], "required_decision_pending")
                self.assertEqual(session.applied, [(0, [0])])

    def test_other_required_choices_are_never_made_for_the_plan(self):
        position = decision("select_position", 1, card={"card": CARD, "name": "card"},
                            options=[{"id": 0, "cmd": "position", "position": "faceup_attack"}])
        result, session = run([([], idle(0)), ([], position)], actions([summon()]))
        self.assertEqual(result["failure"]["reason"], "required_decision_pending")
        self.assertEqual(session.applied, [(0, [0])])

    def test_a_probe_stays_open_across_the_zone_choice_and_can_now_be_concluded(self):
        # after the last step: a chain window without the target, the unwritten zone, then the action window
        frames = [([], idle(0)), ([], chain(1, (OTHER,), player=1)), ([], place(2)), ([], idle(3))]
        probe = {"after": 1, "player": 1, "decision_kind": "chain", "target": {"card": CARD}}
        result, _ = run(frames, actions([summon()], [probe]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["probes"][0]["result"], "absent")
        self.assertEqual([w["decision"] for w in result["probes"][0]["windows"]], [1])

        # the same probe sees a window that comes after the zone choice
        frames = [([], idle(0)), ([], place(1)), ([], chain(2, (CARD,), player=1)), ([], idle(3))]
        result, _ = run(frames, actions([summon()], [probe]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["probes"][0]["result"], "present")
        self.assertEqual([w["decision"] for w in result["probes"][0]["windows"]], [2])


class OneActivationTwoFormsTest(unittest.TestCase):
    def test_a_chain_step_accepts_the_offer_for_its_card(self):
        setup = [summon(), {"player": 0, "decision": "chain", "choose": {"card": CARD}}]
        result, session = run([([], idle(0)), ([], offer(1)), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])], "the offer is answered yes")
        self.assertEqual(result["setup_consumed"], 2)
        self.assertEqual(by(result)[1], ("setup", "effect_yn"))

    def test_a_chain_step_for_another_card_declines_the_offer_as_before(self):
        setup = [summon(), {"player": 0, "decision": "chain", "choose": {"card": OTHER}}]
        result, session = run([([], idle(0)), ([], offer(1)), ([], chain(2, (OTHER,))), ([], idle(3))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass"), (2, [0])])

    def test_a_chain_step_checks_where_the_offered_card_is(self):
        setup = [summon(), {"player": 0, "decision": "chain", "choose": {"card": CARD, "from": "grave"}}]
        result, session = run([([], idle(0)), ([], offer(1)), ([], idle(2))], actions(setup))
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")], "the offer is for the card on the field")
        self.assertEqual(result["status"], "action_mismatch")

    def test_a_non_activation_prompt_is_not_an_offer(self):
        prompt = offer(1)
        prompt.update(activation_offer=False, passable=False, desc=CARD * 16 + 2)
        setup = [summon(), {"player": 0, "decision": "chain", "choose": {"card": CARD}}]
        result, session = run([([], idle(0)), ([], prompt)], actions(setup))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(session.applied, [(0, [0])])

    def test_an_offer_step_with_a_card_picks_it_in_a_chain_window(self):
        setup = [summon(), {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "card": CARD}}]
        result, session = run([([], idle(0)), ([], chain(1, (OTHER, CARD))), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [1])])
        self.assertEqual(result["setup_consumed"], 2)

    def test_an_offer_step_declining_a_card_passes_the_chain_window(self):
        setup = [summon(), {"player": 0, "decision": "effect_yn", "choose": {"answer": False, "card": CARD}}]
        result, session = run([([], idle(0)), ([], chain(1, (CARD,))), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")])
        self.assertEqual(result["setup_consumed"], 2)
        self.assertEqual(by(result)[1], ("setup", "chain"))

    def test_declining_a_mandatory_effect_is_a_mismatch(self):
        setup = [summon(), {"player": 0, "decision": "effect_yn", "choose": {"answer": False, "card": CARD}}]
        result, session = run([([], idle(0)), ([], chain(1, (CARD,), forced=True))], actions(setup))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")

    def test_an_offer_step_without_a_card_never_matches_a_chain_window(self):
        setup = [summon(), {"player": 0, "decision": "effect_yn", "choose": {"answer": True}}]
        result, session = run([([], idle(0)), ([], chain(1, (CARD,))), ([], idle(2))], actions(setup))
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")], "which card is not known: the window is passed")
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(result["failure"]["reason"], "not_found")
        self.assertEqual(result["failure"]["step"], 1)

    def test_same_form_steps_are_unchanged(self):
        setup = [summon(), {"player": 0, "decision": "effect_yn", "choose": {"answer": True}},
                 {"player": 0, "decision": "chain", "choose": {"card": OTHER}}]
        result, session = run([([], idle(0)), ([], offer(1)), ([], chain(2, (OTHER,))), ([], idle(3))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0]), (2, [0])])
        self.assertTrue(all(rec.get("note") is None for rec in result["decisions"] if rec["by"] == "setup"))


class NamedEffectTest(unittest.TestCase):
    """A chain step that names an effect (desc), answered at the yes/no activation offer.

    The offer names the card only. Which effect was activated is known from the CHAINING that follows,
    and a named effect is never taken on trust (review 2026-11-29: R14 with desc + 15 replayed)."""
    WANTED = CARD * 16 + 1

    def step(self, **more):
        return {"player": 0, "decision": "chain", "choose": {"card": CARD, "desc": self.WANTED, **more}}

    def test_the_named_effect_is_confirmed_by_the_activation_that_follows(self):
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=self.WANTED)], idle(2))]
        result, session = run(frames, actions([summon(), self.step()]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        self.assertEqual(result["setup_consumed"], 2)
        self.assertIn("发动后按引擎报告的效果编号核对", result["decisions"][1]["note"])

    def test_another_effect_of_the_card_voids_the_run(self):
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=CARD * 16)], idle(2))]
        result, session = run(frames, actions([summon(), self.step()]))
        self.assertEqual(result["status"], "action_mismatch")
        failure = result["failure"]
        self.assertEqual((failure["reason"], failure["step"]), ("effect_mismatch", 1))
        self.assertEqual(failure["detail"], {"expected_desc": self.WANTED, "activated": {"card": CARD, "desc": CARD * 16}})
        self.assertEqual(failure["decision"]["kind"], "effect_yn", "the offer that was answered")
        self.assertEqual(failure["step_spec"], self.step())
        self.assertEqual(session.applied, [(0, [0]), (1, [0])], "nothing is answered after the mismatch")

    def test_an_activation_without_a_description_does_not_confirm_a_named_effect(self):
        # the script never called SetDescription: a chain window would not match this step either
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=0)], idle(2))]
        result, _ = run(frames, actions([summon(), self.step()]))
        self.assertEqual(result["failure"]["reason"], "effect_mismatch")
        self.assertEqual(result["failure"]["detail"]["activated"], {"card": CARD, "desc": 0})

    def test_no_activation_after_the_answer_is_not_confirmed(self):
        for name, frames in {
            "the replay ends at the next action window": [([], idle(0)), ([], offer(1)), ([], idle(2))],
            "the duel ends": [([], idle(0)), ([], offer(1))],
            "another card is activated": [([], idle(0)), ([], offer(1)), ([chaining(OTHER, self.WANTED)], idle(2))],
            "another card first, the named effect after it": [([], idle(0)), ([], offer(1)),
                                                               ([chaining(OTHER), chaining(desc=self.WANTED)], idle(2))],
        }.items():
            with self.subTest(name):
                result, _ = run(frames, actions([summon(), self.step()]))
                self.assertEqual(result["status"], "action_mismatch")
                self.assertEqual((result["failure"]["reason"], result["failure"]["step"]), ("effect_mismatch", 1))
                self.assertEqual(result["failure"]["detail"]["expected_desc"], self.WANTED)

    def test_the_activation_is_the_next_one_whoever_controls_the_card(self):
        # the event names the card's controller, who is not always the player who was asked
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=self.WANTED, player=1)], idle(2))]
        result, _ = run(frames, actions([summon(), self.step()]))
        self.assertEqual(result["status"], "completed")

    def test_the_activation_may_come_after_a_choice_in_between(self):
        # e.g. a zone asked before the activation is announced: the check waits for the CHAINING
        frames = [([], idle(0)), ([], offer(1)), ([], place(2)), ([chaining(desc=self.WANTED)], idle(3))]
        result, _ = run(frames, actions([summon(), self.step()]))
        self.assertEqual(result["status"], "completed")
        frames[3] = ([chaining(desc=CARD * 16)], idle(3))
        result, _ = run(frames, actions([summon(), self.step()]))
        self.assertEqual(result["failure"]["reason"], "effect_mismatch")

    def test_a_second_named_offer_cannot_leave_the_first_unconfirmed(self):
        frames = [([], idle(0)), ([], offer(1)), ([], offer(2)), ([chaining(desc=self.WANTED)], idle(3))]
        result, session = run(frames, actions([summon(), self.step(), self.step()]))
        self.assertEqual((result["failure"]["reason"], result["failure"]["step"]), ("effect_mismatch", 1))
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])

    def test_a_step_that_names_only_the_card_needs_no_confirmation(self):
        setup = [summon(), {"player": 0, "decision": "chain", "choose": {"card": CARD}}]
        result, _ = run([([], idle(0)), ([], offer(1)), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertNotIn("核对", result["decisions"][1]["note"])

    def test_a_yes_step_that_names_the_effect_is_held_to_it_as_well(self):
        # the same activation written as the answer to the offer: effect_yn {answer: true, desc: the effect's}
        yes = lambda desc, **more: {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "desc": desc, **more}}
        frames = lambda desc: [([], idle(0)), ([], offer(1)), ([chaining(desc=desc)], idle(2))]
        for name, step in {"with the card": yes(self.WANTED, card=CARD), "without it": yes(self.WANTED)}.items():
            with self.subTest(name):
                result, session = run(frames(self.WANTED), actions([summon(), step]))
                self.assertEqual(result["status"], "completed")
                self.assertEqual(session.applied, [(0, [0]), (1, [0])])
                self.assertIn("发动后按引擎报告的效果编号核对", result["decisions"][1]["note"])
                result, _ = run(frames(CARD * 16), actions([summon(), step]))
                self.assertEqual((result["failure"]["reason"], result["failure"]["step"]), ("effect_mismatch", 1))
                self.assertEqual(result["failure"]["detail"], {"expected_desc": self.WANTED, "activated": {"card": CARD, "desc": CARD * 16}})
        # the offer's own description (221) names the prompt, not an effect: there is nothing to confirm
        result, _ = run(frames(CARD * 16), actions([summon(), yes(221, card=CARD)]))
        self.assertEqual(result["status"], "completed")
        self.assertIsNone(result["decisions"][1]["note"])

    def test_a_no_to_a_named_effect_is_not_given_at_an_offer_that_names_none(self):
        # which effect a declined offer was for is never known, so the step cannot be held to its condition
        no = {"player": 0, "decision": "effect_yn", "choose": {"answer": False, "card": CARD, "desc": self.WANTED}}
        result, session = run([([], idle(0)), ([], offer(1)), ([], idle(2))], actions([summon(), no]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual((result["failure"]["reason"], result["failure"]["step"]), ("not_found", 1))
        self.assertEqual(by(result)[:2], [("setup", "idle"), ("pass", "effect_yn")], "the step did not answer the offer")
        self.assertEqual(result["probes"], [])

    def test_a_card_s_own_question_is_matched_by_its_description_only(self):
        # not an offer to activate: the description is the question, and a different one is another question
        ask = decision("effect_yn", 1, passable=False, desc=CARD * 16 + 2, options=list(YES_NO),
                       card={"card": CARD, "controller": 0, "from": "mzone", "seq": 0})
        yes = lambda desc: {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "card": CARD, "desc": desc}}
        result, session = run([([], idle(0)), ([], ask), ([chaining(desc=self.WANTED)], idle(2))], actions([summon(), yes(self.WANTED)]))
        self.assertEqual((result["status"], result["failure"]["reason"]), ("action_mismatch", "not_found"))
        result, session = run([([], idle(0)), ([], ask), ([], idle(2))], actions([summon(), yes(CARD * 16 + 2)]))
        self.assertEqual(result["status"], "completed")

    def test_in_a_chain_window_the_named_effect_is_matched_directly(self):
        # same step, the other prompt form: the option carries the description
        window = chain(1, (CARD,))
        window["options"][0]["desc"] = self.WANTED
        result, session = run([([], idle(0)), ([], window), ([], idle(2))], actions([summon(), self.step()]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        window["options"][0]["desc"] = CARD * 16
        result, session = run([([], idle(0)), ([], window), ([], idle(2))], actions([summon(), self.step()]))
        self.assertEqual(result["status"], "action_mismatch")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")], "the other effect is not activated in its place")


class DeclineOneCardTest(unittest.TestCase):
    """An effect_yn step that says no to one card, at a chain window that offers more than that card.

    The engine takes one option or a pass for the whole window, so the step is finished without an
    answer (review 2026-11-29: R15 with the two steps swapped passed the window and activated nothing)."""

    def test_the_rest_of_the_window_is_left_to_the_next_step(self):
        setup = [summon(), decline(), {"player": 0, "decision": "chain", "choose": {"card": OTHER}}]
        result, session = run([([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [1])], "the window is answered once, with the other card")
        self.assertEqual(by(result), [("setup", "idle"), ("setup", "chain"), ("setup", "chain"), ("end", "idle")])
        declined, picked = result["decisions"][1], result["decisions"][2]
        self.assertEqual((declined["step"], declined["choice"], declined["declined"]["card"]), (1, "decline", CARD))
        self.assertEqual((picked["step"], picked["choice"]), (2, [1]))
        self.assertEqual(declined["decision"]["index"], picked["decision"]["index"], "both records are of the same window")
        self.assertEqual(result["setup_consumed"], 3)

    def test_the_same_with_an_offer_step_that_says_yes(self):
        setup = [summon(), decline(), {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "card": OTHER}}]
        result, session = run([([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [1])])

    def test_with_nothing_else_planned_the_window_is_passed_after_the_step(self):
        result, session = run([([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], idle(2))], actions([summon(), decline()]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")])
        self.assertEqual(by(result), [("setup", "idle"), ("setup", "chain"), ("pass", "chain"), ("end", "idle")])
        self.assertEqual(result["decisions"][1]["choice"], "decline")
        self.assertEqual(result["setup_consumed"], 2)

    def test_the_declined_card_is_not_offered_to_the_following_steps_at_that_window(self):
        # "not this card now", then "this card": the second step waits for the next window that offers it
        setup = [summon(), decline(), {"player": 0, "decision": "chain", "choose": {"card": CARD}}]
        frames = [([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], chain(2, (CARD,))), ([], idle(3))]
        result, session = run(frames, actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass"), (2, [0])])

    def test_declining_every_card_answers_the_window_once(self):
        setup = [summon(), decline(), decline(OTHER)]
        result, session = run([([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")])
        self.assertEqual([(rec["by"], rec.get("step"), rec["choice"]) for rec in result["decisions"][1:3]],
                         [("setup", 1, "decline"), ("setup", 2, "pass")])
        self.assertEqual(result["setup_consumed"], 3)

    def test_two_copies_are_told_apart_by_where_they_are(self):
        # the review's case: the same card twice; decline the second copy, then activate the first
        setup = [summon(), decline(seq=1), {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "card": CARD, "seq": 0}}]
        result, session = run([([], idle(0)), ([], chain(1, (CARD, CARD))), ([], idle(2))], actions(setup))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, [0])])
        self.assertEqual(result["decisions"][1]["declined"]["seq"], 1)
        # without the place the step fits both copies: not unique, nothing is answered
        result, session = run([([], idle(0)), ([], chain(1, (CARD, CARD))), ([], idle(2))], actions([summon(), decline()]))
        self.assertEqual((result["status"], result["failure"]["reason"], result["failure"]["step"]), ("action_mismatch", "not_unique", 1))
        self.assertEqual(session.applied, [(0, [0])])

    def test_a_mandatory_effect_cannot_be_declined_among_others(self):
        result, session = run([([], idle(0)), ([], chain(1, (CARD, OTHER), forced=True))], actions([summon(), decline()]))
        self.assertEqual((result["status"], result["failure"]["reason"], result["failure"]["step"]), ("action_mismatch", "not_found", 1))
        self.assertEqual(session.applied, [(0, [0])])

    def test_a_window_without_the_card_is_passed_and_the_step_waits(self):
        frames = [([], idle(0)), ([], chain(1, (OTHER,))), ([], chain(2, (CARD,))), ([], idle(3))]
        result, session = run(frames, actions([summon(), decline()]))
        self.assertEqual(result["status"], "completed")
        self.assertEqual(session.applied, [(0, [0]), (1, "pass"), (2, "pass")])
        self.assertEqual(by(result), [("setup", "idle"), ("pass", "chain"), ("setup", "chain"), ("end", "idle")])

    def test_probes_around_the_declining_step(self):
        # The engine lists both cards in one window. The step declines the first; nothing is sent to the
        # engine. What a probe reports is what the engine listed, with the plan's decline said beside it:
        # "the plan passed on it" is not "there was no chance" (review 2026-11-29: the declined option
        # was removed from the window the later probes saw, and they read "absent").
        frames = [([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], idle(2))]
        probe = lambda after, card: {"after": after, "player": 0, "decision_kind": "chain", "target": {"card": card}}
        probes = [probe(1, CARD), probe(2, CARD), probe(2, OTHER)]
        result, _ = run(frames, actions([summon(), decline()], probes))
        self.assertEqual(result["status"], "completed")
        before, declined, other = result["probes"]
        self.assertEqual([p["result"] for p in result["probes"]], ["present", "present", "present"])
        for p in result["probes"]:
            self.assertEqual([w["decision"] for w in p["windows"]], [1], "each probe records the window once")
            self.assertEqual([o["card"] for o in p["windows"][0]["options"]], [CARD, OTHER], "as the engine listed it")
        # before the step: an open offer
        self.assertNotIn("declined", before["windows"][0])
        self.assertNotIn("declined_only", before)
        self.assertNotIn("declined", before)
        # after it, the declined card: still listed by the engine, and only as what the plan declined
        self.assertEqual((declined["windows"][0]["declined"], declined["windows"][0].get("target_declined")), ([0], True))
        self.assertEqual((declined.get("declined_only"), declined.get("declined")), (True, {"step": 1}))
        # after it, the other card: an open offer in a window where something else was declined
        self.assertEqual((other["windows"][0]["declined"], other["windows"][0].get("target_declined")), ([0], None))
        self.assertNotIn("declined_only", other)
        self.assertNotIn("declined", other)

    def test_a_new_window_that_lists_the_card_again_is_an_open_offer(self):
        frames = [([], idle(0)), ([], chain(1, (CARD, OTHER))), ([], chain(2, (CARD,))), ([], idle(3))]
        probe = {"after": 2, "player": 0, "decision_kind": "chain", "target": {"card": CARD}}
        result, session = run(frames, actions([summon(), decline()], [probe]))
        self.assertEqual(session.applied, [(0, [0]), (1, "pass"), (2, "pass")])
        got = result["probes"][0]
        self.assertEqual(got["result"], "present")
        self.assertEqual([(w["decision"], w.get("target_declined")) for w in got["windows"]], [(1, True), (2, None)])
        self.assertNotIn("declined_only", got, "the second window offered it with nothing declined")
        self.assertEqual(got["declined"], {"step": 1})

    def test_no_new_window_after_a_decline_says_that_a_step_declined_it(self):
        # the step answered the only offer with "no"; a probe after it finds nothing more. That is true of its
        # interval, and the result says what happened before it.
        probe = lambda card: {"after": 2, "player": 0, "decision_kind": "chain", "target": {"card": card}}
        for name, frames, step in (
            ("a chain window with only this card", [([], idle(0)), ([], chain(1, (CARD,))), ([], idle(2))], decline()),
            ("the yes/no activation offer", [([], idle(0)), ([], offer(1)), ([], idle(2))], decline()),
            ("the offer, declined without naming the card", [([], idle(0)), ([], offer(1)), ([], idle(2))],
             {"player": 0, "decision": "effect_yn", "choose": {"answer": False}}),
        ):
            with self.subTest(name):
                result, _ = run(frames, actions([summon(), step], [probe(CARD), probe(OTHER)]))
                # a probe that finds no window of its kind makes the run "probe_not_reached", as before
                self.assertEqual((result["status"], result["failure"]["reason"]), ("action_mismatch", "probe_not_reached"))
                mine, other = result["probes"]
                self.assertEqual((mine["result"], mine.get("declined")), ("not_reached", {"step": 1}))
                self.assertEqual((other["result"], other.get("declined")), ("not_reached", None))

    def test_a_decline_after_the_interval_is_not_reported_for_it(self):
        frames = [([], idle(0)), ([], chain(1, (CARD,))), ([], idle(2))]
        probe = {"after": 1, "player": 0, "decision_kind": "chain", "target": {"card": CARD}}
        result, _ = run(frames, actions([summon(), decline()], [probe]))
        got = result["probes"][0]
        self.assertEqual(got["result"], "present", "the window the declining step answers is inside the interval")
        self.assertNotIn("declined", got)
        self.assertNotIn("declined_only", got)

    def test_a_named_effect_that_was_declined(self):
        # the declined option carries its description: a probe for another effect of the card is not it
        frames = [([], idle(0)), ([], chain(1, (CARD,))), ([], idle(2))]
        probe = lambda desc: {"after": 2, "player": 0, "decision_kind": "chain", "target": {"card": CARD, "desc": desc}}
        result, _ = run(frames, actions([summon(), decline()], [probe(CARD * 16), probe(CARD * 16 + 1)]))
        self.assertEqual([p.get("declined") for p in result["probes"]], [{"step": 1}, None])

    def test_a_declined_offer_does_not_say_which_effect_it_was_for(self):
        # The core's yes/no offer names the card only. A step said no to it; a later probe names an effect:
        # "a step declined the target" would claim more than is known, so the note is at card level.
        frames = [([], idle(0)), ([], offer(1)), ([], idle(2))]
        probe = lambda **target: {"after": 2, "player": 0, "decision_kind": "chain", "target": {"card": CARD, **target}}
        result, _ = run(frames, actions([summon(), decline()], [probe(desc=CARD * 16 + 1), probe(), probe(**{"from": "grave"})]))
        named, card_only, elsewhere = result["probes"]
        self.assertEqual(named["declined"], {"step": 1, "card_level_only": True})
        self.assertEqual(card_only["declined"], {"step": 1}, "a probe for the card: the declined offer was for the card")
        self.assertNotIn("declined", elsewhere, "the offer was for the copy on the field")
        # the same for a chain option the script gave no description (desc 0)
        window = chain(1, (CARD,))
        window["options"][0]["desc"] = 0
        result, _ = run([([], idle(0)), ([], window), ([], idle(2))],
                        actions([summon(), decline()], [probe(desc=CARD * 16 + 1), probe()]))
        self.assertEqual([p["declined"] for p in result["probes"]], [{"step": 1, "card_level_only": True}, {"step": 1}])


class OfferStepPlaceTest(unittest.TestCase):
    """An effect_yn step at the yes/no prompt itself: the card's place counts when the step names one."""

    def run_step(self, choose):
        setup = [summon(), {"player": 0, "decision": "effect_yn", "choose": choose}]
        return run([([], idle(0)), ([], offer(1)), ([], idle(2))], actions(setup))

    def test_the_card_where_the_prompt_says_it_is(self):
        for choose in ({"answer": True, "card": CARD}, {"answer": True, "card": CARD, "from": "mzone", "seq": 0, "controller": 0},
                       {"answer": False, "card": CARD, "seq": 0},
                       {"answer": True}, {"answer": True, "from": "mzone"}, {"answer": True, "seq": 0, "controller": 0}):
            with self.subTest(choose=choose):
                result, session = self.run_step(choose)
                self.assertEqual(result["status"], "completed")
                self.assertEqual(session.applied[1], (1, [0 if choose["answer"] else 1]))

    def test_a_copy_somewhere_else_is_neither_activated_nor_declined(self):
        # before: only the card number was compared, so "the copy in the Graveyard" answered the prompt for the
        # copy on the field; then (review 2026-11-29) the place was compared only when the card number was given
        for choose in ({"answer": True, "card": CARD, "from": "grave"}, {"answer": True, "card": CARD, "seq": 1},
                       {"answer": False, "card": CARD, "from": "grave"}, {"answer": False, "card": CARD, "controller": 1},
                       {"answer": True, "from": "grave"}, {"answer": True, "seq": 4}, {"answer": True, "controller": 1},
                       {"answer": False, "from": "grave"}, {"answer": True, "from": "mzone", "seq": 1}):
            with self.subTest(choose=choose):
                result, session = self.run_step(choose)
                self.assertEqual(session.applied, [(0, [0]), (1, "pass")], "the offer is left unanswered by the step")
                self.assertEqual((result["status"], result["failure"]["reason"], result["failure"]["step"]),
                                 ("action_mismatch", "not_found", 1))


class OfferProbeTest(unittest.TestCase):
    """A chain probe at the yes/no activation offer: the offer names the card and where it is."""

    def result(self, target):
        probe = {"after": 1, "player": 0, "decision_kind": "chain", "target": target}
        result, _ = run([([], idle(0)), ([], offer(1)), ([], idle(2))], actions([summon()], [probe]))
        return result["probes"][0]

    def test_the_card_on_offer_is_present_at_card_level(self):
        for target in ({"card": CARD}, {"card": CARD, "from": "mzone", "seq": 0, "controller": 0}):
            with self.subTest(target=target):
                got = self.result(target)
                self.assertEqual(got["result"], "present")
                self.assertTrue(got["windows"][0]["contains_target"])

    def test_a_copy_somewhere_else_is_not_the_card_on_offer(self):
        # before: only the card number was compared, so a target in the Graveyard read "present"
        for target in ({"card": CARD, "from": "grave"}, {"card": CARD, "seq": 3}, {"card": CARD, "controller": 1},
                       {"card": OTHER}):
            with self.subTest(target=target):
                got = self.result(target)
                self.assertEqual(got["result"], "absent")
                self.assertFalse(got["windows"][0]["contains_target"])


class NamedEffectProbeTest(unittest.TestCase):
    """A probe whose target names an effect (desc), at an action window."""
    WANTED = CARD * 16 + 1

    def window(self, *options):
        return decision("idle", 0, options=[dict(o, id=i, card=o.get("card", CARD)) for i, o in enumerate(options)])

    def result(self, target, *options):
        probe = {"after": 0, "player": 0, "decision_kind": "idle", "target": target}
        result, _ = run([([], self.window(*options))], actions([], [probe]))
        return result["probes"][0]

    def test_the_named_effect_itself(self):
        got = self.result({"card": CARD, "desc": self.WANTED}, {"cmd": "activate", "desc": self.WANTED}, {"cmd": "sset"})
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))

    def test_an_activation_without_a_description_confirms_the_card_only(self):
        got = self.result({"card": CARD, "desc": self.WANTED}, {"cmd": "activate", "desc": 0})
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", True))

    def test_setting_or_summoning_the_card_is_not_one_of_its_effects(self):
        # before: "sset" has no description, so it stood in for the named effect ("present, card level only")
        for others in ([{"cmd": "sset"}], [{"cmd": "summon"}, {"cmd": "repos"}],
                       [{"cmd": "sset"}, {"cmd": "activate", "desc": CARD * 16}]):       # another effect is offered
            with self.subTest(others=others):
                got = self.result({"card": CARD, "desc": self.WANTED}, *others)
                self.assertEqual(got["result"], "absent")
                self.assertFalse(got["windows"][0]["contains_target"])

    def test_a_command_without_effects_cannot_carry_a_description(self):
        # before (review 2026-11-30): the description was dropped and any number read "present"
        for desc in (self.WANTED, self.WANTED + 1, 0, 221):
            with self.subTest(desc=desc), self.assertRaises(ScenarioError) as refused:
                self.result({"card": CARD, "cmd": "summon", "desc": desc}, {"cmd": "summon"}, {"cmd": "activate", "desc": 0})
            self.assertEqual(refused.exception.kind, "schema")
            self.assertIn("is not an activation", refused.exception.problems[0])
        got = self.result({"card": CARD, "cmd": "summon"}, {"cmd": "summon"}, {"cmd": "activate", "desc": 0})
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))

    def test_a_target_that_names_only_the_card_lists_any_option_of_it(self):
        # unchanged: what was offered is in the window's options (the assistant words it by the command)
        got = self.result({"card": CARD}, {"cmd": "sset"})
        self.assertEqual(got["result"], "present")
        self.assertEqual([o["cmd"] for o in got["windows"][0]["options"]], ["sset"])


class AcceptedOfferTest(unittest.TestCase):
    """What a probe that saw the yes/no activation offer learns once the offer is accepted.

    The offer names the card only; the CHAINING that follows names the effect. A target that names an
    effect is confirmed by the same description and withdrawn by another one, instead of staying
    "present, card level only" whatever the engine then activated."""
    WANTED = CARD * 16 + 1

    def probe(self, **target):
        return {"after": 1, "player": 0, "decision_kind": "chain", "target": {"card": CARD, **target}}

    def result(self, target, events, step=None):
        step = step or {"player": 0, "decision": "chain", "choose": {"card": CARD}}
        frames = [([], idle(0)), ([], offer(1)), (events, idle(2))]
        result, _ = run(frames, actions([summon(), step], [self.probe(**target)]))
        self.assertEqual(result["status"], "completed")
        return result["probes"][0]

    def test_the_named_effect_was_the_one_activated(self):
        got = self.result({"desc": self.WANTED}, [chaining(desc=self.WANTED)])
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))
        window = got["windows"][0]
        self.assertEqual(window["offered"], {"card": CARD, "desc": self.WANTED, "desc_text": None, "source": "answer"})
        self.assertTrue(window["contains_target"])
        self.assertNotIn("card_level_only", window)

    def test_another_effect_was_activated(self):
        got = self.result({"desc": self.WANTED}, [chaining(desc=CARD * 16)])
        self.assertEqual(got["result"], "absent", "the offer was for another effect of the card")
        window = got["windows"][0]
        self.assertEqual((window["contains_target"], window["offered"]["desc"]), (False, CARD * 16))
        self.assertNotIn("card_level_only", got)

    def test_an_activation_without_a_description_stays_at_card_level(self):
        got = self.result({"desc": self.WANTED}, [chaining(desc=0)])
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", True))
        self.assertEqual(got["windows"][0]["offered"]["desc"], 0)

    def test_an_offer_that_is_not_accepted_stays_at_card_level(self):
        frames = [([], idle(0)), ([], offer(1)), ([], idle(2))]
        result, session = run(frames, actions([summon()], [self.probe(desc=self.WANTED)]))
        self.assertEqual(session.applied, [(0, [0]), (1, "pass")])
        got = result["probes"][0]
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", True))
        self.assertNotIn("offered", got["windows"][0])

    def test_a_target_that_names_only_the_card(self):
        # nothing to confirm or withdraw. The window says which effect the offer was for, so the result is no
        # longer "card level only" (that mark means the effect is unknown)
        got = self.result({}, [chaining(desc=CARD * 16)])
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))
        self.assertEqual(got["windows"][0]["offered"]["desc"], CARD * 16)
        # "card level only" is about an effect the target names; this target names none
        got = self.result({}, [chaining(desc=0)])
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))

    def test_an_effect_yn_step_that_says_yes_settles_it_too(self):
        step = {"player": 0, "decision": "effect_yn", "choose": {"answer": True}}
        got = self.result({"desc": self.WANTED}, [chaining(desc=CARD * 16)], step)
        self.assertEqual(got["result"], "absent")
        got = self.result({"desc": self.WANTED}, [chaining(desc=self.WANTED)], step)
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))

    def test_a_listing_elsewhere_keeps_the_probe_present(self):
        # withdrawn at the offer, but a chain window in the same interval lists the named effect itself
        window = chain(2, (CARD,))
        window["options"][0]["desc"] = self.WANTED
        frames = [([], idle(0)), ([], offer(1)), ([], window), ([], idle(3))]
        result, session = run(frames, actions([summon()], [self.probe(desc=self.WANTED)]))
        self.assertEqual(session.applied, [(0, [0]), (1, "pass"), (2, "pass")])
        got = result["probes"][0]
        self.assertEqual(got["result"], "present")
        self.assertEqual([w.get("card_level_only") for w in got["windows"]], [True, None])     # the offer; the chain window
        self.assertNotIn("card_level_only", got, "one window confirmed the effect itself")

    def test_the_yes_no_inquiry_itself(self):
        # an effect_yn probe that names the prompt's own description asks for the prompt, not for an effect
        probe = {"after": 1, "player": 0, "decision_kind": "effect_yn", "target": {"card": CARD, "desc": 221}}
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=CARD * 16)], idle(2))]
        step = {"player": 0, "decision": "chain", "choose": {"card": CARD}}
        result, _ = run(frames, actions([summon(), step], [probe]))
        got = result["probes"][0]
        self.assertEqual((got["result"], got.get("card_level_only")), ("present", None))
        # ... and one that names an effect is settled like a chain probe
        probe["target"]["desc"] = self.WANTED
        result, _ = run(frames, actions([summon(), step], [probe]))
        self.assertEqual(result["probes"][0]["result"], "absent")


class OfferLookaheadTest(unittest.TestCase):
    """An offer no step accepted. api._peek_offer answers it on a second duel to learn which effect it is for;
    here that answer is given by hand (Run.open_offers / Run.label_offers)."""
    WANTED = CARD * 16 + 1

    def started(self, frames, setup, *targets):
        probes = [{"after": len(setup), "player": 0, "decision_kind": "chain", "target": {"card": CARD, **t}} for t in targets]
        replay = Run(ScriptedSession(frames), actions(setup, probes))
        return replay, replay.run()

    def test_only_an_unsettled_offer_a_probe_listed_is_asked_about(self):
        passed = [([], idle(0)), ([], offer(1)), ([], idle(2))]
        replay, result = self.started(passed, [summon()], {"desc": self.WANTED}, {})
        self.assertEqual(replay.open_offers(), [1])
        self.assertEqual(self.started(passed, [summon()])[0].open_offers(), [], "no probe looked at it")
        self.assertEqual(self.started(passed, [summon()], {"card": OTHER})[0].open_offers(), [], "not the probe's card")
        accepted = [([], idle(0)), ([], offer(1)), ([chaining(desc=self.WANTED)], idle(2))]
        step = {"player": 0, "decision": "chain", "choose": {"card": CARD}}
        probe = {"after": 1, "player": 0, "decision_kind": "chain", "target": {"card": CARD}}
        replay = Run(ScriptedSession(accepted), actions([summon(), step], [probe]))
        replay.run()
        self.assertEqual(replay.open_offers(), [], "the replay itself showed what the offer was for")
        window = chain(1, (CARD,))
        self.assertEqual(self.started([([], idle(0)), ([], window), ([], idle(2))], [summon()], {})[0].open_offers(), [],
                         "a chain window names the effect itself")

    def test_the_label_settles_the_probes_that_saw_the_offer(self):
        frames = [([], idle(0)), ([], offer(1)), ([], idle(2))]
        seen = lambda probes: [(p["result"], p.get("card_level_only"), p["windows"][0]["contains_target"]) for p in probes]
        replay, result = self.started(frames, [summon()], {"desc": self.WANTED}, {"desc": CARD * 16}, {})
        self.assertEqual(seen(result["probes"]), [("present", True, True)] * 2 + [("present", None, True)])
        probes = replay.label_offers({1: chaining(desc=self.WANTED)})
        self.assertEqual(seen(probes), [("present", None, True), ("absent", None, False), ("present", None, True)])
        self.assertEqual(probes[0]["windows"][0]["offered"],
                         {"card": CARD, "desc": self.WANTED, "desc_text": None, "source": "lookahead"})
        self.assertNotIn("card_level_only", probes[0]["windows"][0])
        # an activation without a description settles nothing
        replay, result = self.started(frames, [summon()], {"desc": self.WANTED}, {})
        probes = replay.label_offers({1: chaining(desc=0)})
        self.assertEqual(seen(probes), [("present", True, True), ("present", None, True)])
        self.assertEqual(probes[0]["windows"][0]["offered"]["desc"], 0)

    def test_the_run_itself_is_not_touched(self):
        frames = [([], idle(0)), ([], offer(1)), ([], idle(2))]
        replay, result = self.started(frames, [summon()], {"desc": self.WANTED})
        before = (result["status"], result["failure"], result["completion"], len(result["decisions"]))
        replay.label_offers({1: chaining(desc=CARD * 16)})
        self.assertEqual((result["status"], result["failure"], result["completion"], len(result["decisions"])), before)

    def test_an_activation_seen_after_a_listing_that_is_withdrawn(self):
        # The offer listed the card; later in the interval the named effect is put on the chain by the engine.
        # Once the offer turns out to be for another effect, that activation is what the probe saw.
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=self.WANTED)], idle(2))]
        replay, result = self.started(frames, [summon()], {"desc": self.WANTED})
        self.assertEqual(result["probes"][0]["result"], "present")
        got = replay.label_offers({1: chaining(desc=CARD * 16)})[0]
        self.assertEqual((got["result"], got["auto_desc"]), ("present_auto", self.WANTED))
        self.assertNotIn("card_level_only", got)
        # without the withdrawal the listing stands, as before
        replay, result = self.started(frames, [summon()], {"desc": self.WANTED})
        self.assertEqual(replay.label_offers({1: chaining(desc=self.WANTED)})[0]["result"], "present")


class WrittenConditionsTest(unittest.TestCase):
    """Every key a request carries is compared or applied, or the request is refused before the engine runs."""
    CHOOSE = {"cmd": "activate", "card": CARD, "controller": 0, "from": "mzone", "seq": 0, "desc": CARD * 16,
              "cards": [{"card": CARD}], "cancel": True, "answer": True, "option": 5,
              "place": {"player": 0, "zone": "mzone", "seq": 0}, "position": "faceup_attack", "value": 1,
              "counts": [1], "order": [0], "finish": True}

    def test_the_tables_cover_the_schema(self):
        schema = actions_schema()["$defs"]
        self.assertEqual(set(STEP_KEYS), set(schema["step"]["properties"]["decision"]["enum"]))
        self.assertEqual(set(self.CHOOSE), set(schema["choose"]["properties"]), "this test knows every choose key")
        self.assertEqual(set(TARGET_KEYS), set(schema["probe"]["properties"]["decision_kind"]["enum"]))
        for keys in TARGET_KEYS.values():
            self.assertLessEqual(keys, set(schema["probe"]["properties"]["target"]["properties"]))

    def test_a_key_a_step_cannot_use_is_refused(self):
        for kind, used in STEP_KEYS.items():
            for key, value in self.CHOOSE.items():
                with self.subTest(kind=kind, key=key):
                    step = {"player": 0, "decision": kind, "choose": {key: value}}
                    errs = unsupported(actions([step]))
                    self.assertEqual(bool(errs), key not in used, errs)
                    if errs:
                        self.assertIn(f"$.setup[0].choose: {key} cannot be used in a step of kind {kind}", errs[0])
                        with self.assertRaises(ScenarioError) as raised:
                            Run(ScriptedSession([]), actions([step]))
                        self.assertEqual(raised.exception.kind, "schema")

    def test_a_key_a_probe_cannot_check_is_refused(self):
        target = {"cmd": "activate", "card": CARD, "controller": 0, "from": "mzone", "seq": 0, "desc": CARD * 16}
        for kind, used in TARGET_KEYS.items():
            for key in target:
                if key == "card":
                    continue
                with self.subTest(kind=kind, key=key):
                    probe = {"after": 0, "player": 0, "decision_kind": kind, "target": {"card": CARD, key: target[key]}}
                    errs = unsupported(actions([], [probe]))
                    self.assertEqual(bool(errs), key not in used, errs)

    def test_commands_that_do_not_fit(self):
        chain_step = lambda cmd: {"player": 0, "decision": "chain", "choose": {"card": CARD, "cmd": cmd}}
        self.assertEqual(unsupported(actions([chain_step("chain"), chain_step("activate")])), [])
        self.assertIn("never offered by a decision of kind chain", unsupported(actions([chain_step("summon")]))[0])
        probe = lambda kind, cmd: {"after": 0, "player": 0, "decision_kind": kind, "target": {"card": CARD, "cmd": cmd}}
        self.assertEqual(unsupported(actions([], [probe("chain", "activate"), probe("effect_yn", "chain"), probe("idle", "summon")])), [])
        for kind in ("chain", "effect_yn"):
            self.assertIn(f"never offered by a decision of kind {kind}", unsupported(actions([], [probe(kind, "summon")]))[0])

    def test_one_answer_per_selection_step(self):
        step = lambda **choose: {"player": 0, "decision": "select_card", "choose": choose}
        self.assertEqual(unsupported(actions([step(cards=[{"card": CARD}]), step(cancel=True), step(cards=[{"card": CARD}], cancel=False)])), [])
        self.assertIn("cards and cancel cannot be combined", unsupported(actions([step(cards=[{"card": CARD}], cancel=True)]))[0])
        unselect = {"player": 0, "decision": "select_unselect", "choose": {"cards": [{"card": CARD}], "finish": True}}
        self.assertIn("cards and finish cannot be combined", unsupported(actions([unselect]))[0])

    # ---- the keys the tables allow are compared: a wrong value changes the outcome

    def test_activate_and_chain_are_one_command(self):
        # a probe that asks for "activate" in a chain window, or for "chain" in an action window, used to read absent
        for kind, frame, cmd in (("chain", chain(1), "activate"), ("chain", chain(1), "chain"),
                                 ("idle", idle(1), "chain"), ("idle", idle(1), "activate")):
            with self.subTest(kind=kind, cmd=cmd):
                probe = {"after": 1, "player": 0, "decision_kind": kind, "target": {"card": CARD, "cmd": cmd}}
                result, _ = run([([], idle(0)), ([], frame)], actions([summon()], [probe]))
                self.assertEqual(result["probes"][0]["result"], "present")
        # another command is still another command
        probe = {"after": 1, "player": 0, "decision_kind": "idle", "target": {"card": OTHER, "cmd": "activate"}}
        only_summon = decision("idle", 1, options=[{"id": 0, "cmd": "summon", "card": OTHER}])
        result, _ = run([([], idle(0)), ([], only_summon)], actions([summon()], [probe]))
        self.assertEqual(result["probes"][0]["result"], "absent")

    def test_an_effect_yn_probe_that_asks_for_an_activation(self):
        prompt = decision("effect_yn", 1, passable=True, desc=CARD * 16 + 2, in_resolution=True,
                          card={"card": CARD, "controller": 0, "from": "mzone", "seq": 0}, options=list(YES_NO))
        for frame, cmd, want in ((offer(1), "activate", "present"), (prompt, "activate", "absent"),
                                 (prompt, None, "present"), (offer(1), None, "present")):
            with self.subTest(offer=bool(frame.get("activation_offer")), cmd=cmd):
                target = {"card": CARD, **({"cmd": cmd} if cmd else {})}
                probe = {"after": 1, "player": 0, "decision_kind": "effect_yn", "target": target}
                result, _ = run([([], idle(0)), ([], frame), ([], idle(2))], actions([summon()], [probe]))
                self.assertEqual(result["probes"][0]["result"], want)

    def test_a_yesno_step_that_names_a_card(self):
        prompt = lambda card: decision("yesno", 1, desc=card * 16 + 2, in_resolution=True, options=list(YES_NO))
        step = {"player": 0, "decision": "yesno", "choose": {"answer": True, "card": CARD}}
        result, session = run([([], idle(0)), ([], prompt(CARD)), ([], idle(2))], actions([summon(), step]))
        self.assertEqual((result["status"], session.applied), ("completed", [(0, [0]), (1, [0])]))
        result, session = run([([], idle(0)), ([], prompt(OTHER))], actions([summon(), step]))
        self.assertEqual((result["status"], result["failure"]["reason"], session.applied), ("action_mismatch", "not_found", [(0, [0])]))
        system = decision("yesno", 1, desc=7, options=list(YES_NO))           # a system string names no card
        result, session = run([([], idle(0)), ([], system)], actions([summon(), step]))
        self.assertEqual((result["status"], session.applied), ("action_mismatch", [(0, [0])]))

    def test_a_position_or_zone_step_that_names_its_card(self):
        position = decision("select_position", 1, card={"card": CARD, "name": "c"},
                            options=[{"id": 0, "cmd": "position", "position": "faceup_attack"},
                                     {"id": 1, "cmd": "position", "position": "faceup_defense"}])
        step = lambda card: {"player": 0, "decision": "select_position", "choose": {"position": "faceup_defense", "card": card}}
        result, session = run([([], idle(0)), ([], position), ([], idle(2))], actions([summon(), step(CARD)]))
        self.assertEqual((result["status"], session.applied), ("completed", [(0, [0]), (1, [1])]))
        result, session = run([([], idle(0)), ([], position)], actions([summon(), step(OTHER)]))
        self.assertEqual((result["status"], result["failure"]["reason"], session.applied), ("action_mismatch", "not_found", [(0, [0])]))
        zone = lambda card: {"player": 0, "decision": "select_place", "choose": {"place": {"player": 0, "zone": "mzone", "seq": 1}, "card": card}}
        result, session = run([([], idle(0)), ([], place(1)), ([], idle(2))], actions([summon(), zone(CARD)]))
        self.assertEqual((result["status"], session.applied), ("completed", [(0, [0]), (1, [1])]))
        # a zone step for another card is not used for this card's placement, and nothing is placed in its name
        result, session = run([([], idle(0)), ([], place(1))], actions([summon(), zone(OTHER)]))
        self.assertEqual((result["status"], result["failure"]["reason"], session.applied), ("action_mismatch", "not_found", [(0, [0])]))
        result, session = run([([], idle(0)), ([], place(1, card=None))], actions([summon(), zone(CARD)]))
        self.assertEqual((result["status"], session.applied), ("action_mismatch", [(0, [0])]))


if __name__ == "__main__":
    unittest.main()


class EveryWrittenKeyDecidesTest(unittest.TestCase):
    """The other half of the tables: a key that is accepted changes what happens when its value does not fit.

    The refusal tests alone would pass for a key that sits in a table and is never looked at (review
    2026-11-29: the place of a yes/no step was accepted and dropped when the step gave no card number).
    Each case is a decision, a step that answers it, and for every key of that step a value that does
    not fit; the cases must cover every key of the tables.
    """
    OPT = {"cmd": "activate", "card": CARD, "controller": 0, "from": "mzone", "seq": 1, "desc": CARD * 16 + 1}
    WRONG = {"cmd": "summon", "card": OTHER, "controller": 1, "from": "grave", "seq": 3, "desc": CARD * 16 + 2}
    CARD_IN_PROMPT = {"card": CARD, "controller": 0, "from": "mzone", "seq": 1}
    SPOT = {"player": 0, "zone": "mzone", "seq": 2}

    def step_cases(self):
        option, wrong = dict(self.OPT, id=0), self.WRONG
        chain_opt = dict(option, cmd="chain")
        cards = [{"id": 0, **self.CARD_IN_PROMPT}, {"id": 1, "card": OTHER, "controller": 1, "from": "grave", "seq": 0}]
        spots = [{"id": i, "cmd": "place", "place": {"player": 0, "zone": "mzone", "seq": i}} for i in range(4)]
        positions = [{"id": 0, "cmd": "position", "position": "faceup_attack"},
                     {"id": 1, "cmd": "position", "position": "faceup_defense"}]
        pick = lambda kind, **more: decision(kind, 0, options=cards, min=1, max=1, **more)
        say = lambda kind, **more: decision(kind, 0, **more)
        return [
            ("idle", decision("idle", 0, options=[option]), dict(self.OPT), wrong),
            ("battle", decision("battle", 0, options=[option]), dict(self.OPT), wrong),
            ("chain", decision("chain", 0, options=[chain_opt], passable=True), dict(self.OPT, cmd="chain"), wrong),
            ("effect_yn", decision("effect_yn", 0, options=list(YES_NO), passable=True, activation_offer=True,
                                   desc=221, card=dict(self.CARD_IN_PROMPT)),
             dict(self.CARD_IN_PROMPT, answer=True, desc=221),
             {**{k: wrong[k] for k in self.CARD_IN_PROMPT}, "answer": False, "desc": 0}),
            ("yesno", decision("yesno", 0, options=list(YES_NO), desc=CARD * 16 + 2),
             {"answer": True, "card": CARD, "desc": CARD * 16 + 2}, {"answer": False, "card": OTHER, "desc": CARD * 16 + 3}),
            ("select_option", decision("select_option", 0, options=[{"id": 0, "cmd": "option", "option": 5},
                                                                    {"id": 1, "cmd": "option", "option": 6}]),
             {"option": 5}, {"option": 6}),
            ("select_card", pick("select_card"), {"cards": [{"card": CARD}]}, {"cards": [{"card": OTHER}]}),
            ("select_card", pick("select_card", cancelable=True), {"cancel": True}, {"cancel": False}),
            ("select_tribute", pick("select_tribute"), {"cards": [{"card": CARD}]}, {"cards": [{"card": OTHER}]}),
            ("select_tribute", pick("select_tribute", cancelable=True), {"cancel": True}, {"cancel": False}),
            ("select_sum", pick("select_sum"), {"cards": [{"card": CARD}]}, {"cards": [{"card": OTHER}]}),
            ("select_sum", pick("select_sum", cancelable=True), {"cancel": True}, {"cancel": False}),
            ("select_unselect", pick("select_unselect"), {"cards": [{"card": CARD}]}, {"cards": [{"card": OTHER}]}),
            ("select_unselect", pick("select_unselect", cancelable=True), {"cancel": True}, {"cancel": False}),
            ("select_unselect", pick("select_unselect", finishable=True), {"finish": True}, {"finish": False}),
            ("select_place", decision("select_place", 0, options=spots, count=1, card={"card": CARD}),
             {"place": dict(self.SPOT), "card": CARD}, {"place": dict(self.SPOT, seq=3), "card": OTHER}),
            ("select_disfield", decision("select_disfield", 0, options=spots, count=1),
             {"place": dict(self.SPOT)}, {"place": dict(self.SPOT, seq=3)}),
            ("select_position", decision("select_position", 0, options=positions, card={"card": CARD}),
             {"position": "faceup_attack", "card": CARD}, {"position": "faceup_defense", "card": OTHER}),
            ("select_counter", decision("select_counter", 0, options=cards), {"counts": [1, 0]}, {"counts": [0, 1]}),
            ("sort_card", decision("sort_card", 0, options=cards), {"order": [0, 1]}, {"order": [1, 0]}),
            ("announce_race", say("announce_race", available=0b111, count=1), {"value": 1}, {"value": 2}),
            ("announce_attrib", say("announce_attrib", available=0b111, count=1), {"value": 1}, {"value": 2}),
            ("announce_card", say("announce_card"), {"value": CARD}, {"value": OTHER}),
            ("announce_number", say("announce_number", values=[1, 2, 3]), {"value": 1}, {"value": 2}),
            ("rps", say("rps"), {"value": 1}, {"value": 2}),
        ]

    @staticmethod
    def outcome(d, step):
        """What the engine was sent for decision d, or why nothing was: a comparable value."""
        try:
            result, session = run([([], d)], actions([step]))
        except ScenarioError as refused:
            return ("refused", refused.kind)
        answered = [rec for rec in result["decisions"] if rec.get("by") == "setup"]
        how = (result["status"], (result["failure"] or {}).get("reason"))
        return ("answered", repr(session.applied[0][1]), how) if answered else ("not executed", None, how)

    def test_the_cases_cover_every_key_of_every_step_kind(self):
        seen = {}
        for kind, _, choose, wrong in self.step_cases():
            self.assertEqual(set(choose), set(wrong), kind)
            seen.setdefault(kind, set()).update(choose)
        self.assertEqual(seen, {kind: set(keys) for kind, keys in STEP_KEYS.items()})

    def test_a_value_that_does_not_fit_changes_the_outcome(self):
        for kind, d, choose, wrong in self.step_cases():
            step = lambda ch: {"player": 0, "decision": kind, "choose": ch}
            base = self.outcome(d, step(choose))
            self.assertEqual((base[0], base[2]), ("answered", ("completed", None)), (kind, choose, base))
            for key in choose:
                with self.subTest(kind=kind, key=key):
                    self.assertNotEqual(self.outcome(d, step({**choose, key: wrong[key]})), base)

    def probe_result(self, d, kind, target):
        """Result of one probe of this kind, after step 0, on a run that sees decision d and then ends."""
        probe = {"after": 0, "player": 0, "decision_kind": kind, "target": target}
        # a question that must be answered gets its answer from a step, so that the run goes on to its end
        setup = [{"player": 0, "decision": "yesno", "choose": {"answer": True}}] if d["kind"] == "yesno" else []
        try:
            result, _ = run([([], d), ([], decision("idle", 1))], actions(setup, [probe]))
        except ScenarioError as refused:
            return ("refused", refused.kind)
        got = result["probes"][0]
        return (got["result"], bool(got.get("card_level_only")))

    def test_a_probe_target_is_held_to_every_key_it_names(self):
        option = dict(self.OPT, id=0)
        offer_d = lambda desc: decision("effect_yn", 0, options=list(YES_NO), passable=True, activation_offer=desc in (0, 221),
                                        desc=desc, card=dict(self.CARD_IN_PROMPT))
        confirmed, card_only = ("present", False), ("present", True)
        cases = [
            ("idle", decision("idle", 0, options=[option]), dict(self.OPT), confirmed),
            ("battle", decision("battle", 0, options=[option]), dict(self.OPT), confirmed),
            ("chain", decision("chain", 0, options=[dict(option, cmd="chain")], passable=True), dict(self.OPT), confirmed),
            # the core's own offer names the card and its place; this target asks for no more than that
            ("chain", offer_d(221), dict(self.CARD_IN_PROMPT, cmd="activate"), confirmed),
            # asked for as the prompt itself (its description is the generic 221), it is exactly that prompt
            ("effect_yn", offer_d(221), dict(self.CARD_IN_PROMPT, cmd="activate", desc=221), confirmed),
            # a card's own yes/no question: its description is the question
            ("effect_yn", offer_d(CARD * 16 + 1), dict(self.CARD_IN_PROMPT, desc=CARD * 16 + 1), confirmed),
            ("yesno", decision("yesno", 0, options=list(YES_NO), desc=CARD * 16 + 2), {"card": CARD, "desc": CARD * 16 + 2},
             confirmed),
        ]
        seen = {}
        for kind, d, target, base in cases:
            seen.setdefault(kind, set()).update(target)
            self.assertEqual(self.probe_result(d, kind, target), base, (kind, target))
            for key in target:
                with self.subTest(kind=kind, key=key, prompt=d.get("desc")):
                    wrong = self.WRONG[key] if self.WRONG[key] != target[key] else target[key] + 1
                    got = self.probe_result(d, kind, {**target, key: wrong})
                    # absent or refused; or, for an effect named at the core's generic offer, present with the
                    # limitation said (card level only). Never the unqualified "present" of the right value.
                    self.assertIn(got, [("absent", False), ("refused", "schema"), card_only], (kind, key))
                    if got == card_only:
                        self.assertEqual((key, d.get("desc")), ("desc", 221))
        self.assertEqual(seen, {kind: set(keys) for kind, keys in TARGET_KEYS.items()})
