"""Who put an activation on the chain, and where else a probe's card showed up (review 2026-11-30).

A chain probe used to report "present_auto" for any CHAINING of its target that no decision in its
interval had listed. When the interval opened right after a setup step had accepted the core's offer for
that card, the activation was the step's own choice, and the result read "activated automatically" for an
optional trigger. The replay now knows which answered decision chose which activation.

same_card: a result other than "present" is about the target exactly as written. What else the engine
showed of the same card in the interval is listed with it, so that "not this one" never reads as
"nothing about this card".
"""
import unittest

from ocgrepro.harness import Run, SAME_CARD_MAX
from tests.test_observation_completion import ScriptedSession, actions, decision

CARD, OTHER = 100, 200
EFFECT, OTHER_EFFECT = CARD * 16 + 1, CARD * 16 + 2
YES_NO = [{"id": 0, "cmd": "yes", "answer": True}, {"id": 1, "cmd": "no", "answer": False}]


def chaining(card=CARD, desc=EFFECT, *, player=0, location="mzone", seq=0):
    return {"type": "chaining", "card": card, "player": player, "link": 1, "desc": desc, "desc_text": f"text {desc}",
            "activated_from": {"player": player, "location": location, "seq": seq}}


def offer(index, card=CARD, *, player=0, desc=221):
    return decision("effect_yn", index, player=player, passable=True, activation_offer=True, desc=desc,
                    card={"card": card, "controller": player, "from": "mzone", "seq": 0}, options=list(YES_NO))


def idle(index, *options, player=0):
    options = options or ({"cmd": "summon", "card": CARD, "controller": 0, "from": "hand", "seq": 0},)
    return decision("idle", index, player=player, options=[dict(o, id=i) for i, o in enumerate(options)])


def end(index):
    """An action window that shows no card: the replay stops here."""
    return decision("idle", index, options=[{"id": 0, "cmd": "to_ep"}])


def chain(index, *options, player=0, forced=False):
    return decision("chain", index, player=player, passable=not forced,
                    options=[dict({"cmd": "chain", "controller": player, "from": "mzone", "seq": 0, "forced": forced}, **o, id=i)
                             for i, o in enumerate(options)])


def run(frames, setup, *probes):
    result = Run(ScriptedSession(frames), actions(setup, list(probes))).run()
    return result


def chain_probe(after, **target):
    return {"after": after, "player": 0, "decision_kind": "chain", "target": {"card": CARD, **target}}


SUMMON = {"player": 0, "decision": "idle", "choose": {"cmd": "summon", "card": CARD}}
ACCEPT = {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "card": CARD}}
PICK = {"player": 0, "decision": "select_card", "choose": {"cards": [{"card": OTHER}]}}
SELECT = lambda index: decision("select_card", index, options=[{"id": 0, "card": OTHER}], min=1, max=1)


class ChosenActivationTest(unittest.TestCase):
    def test_an_offer_a_step_accepted_is_not_the_engine_acting_by_itself(self):
        # the review's case: summon, accept the offer, then a probe that opens after the accepting step
        frames = [([], idle(0)), ([], offer(1)), ([chaining()], SELECT(2)), ([], idle(3))]
        result = run(frames, [SUMMON, ACCEPT, PICK], chain_probe(2, desc=EFFECT))
        self.assertEqual(result["status"], "completed")
        got = result["probes"][0]
        self.assertEqual(got["result"], "present_chosen")
        self.assertEqual(got["chosen"], {"step": 1, "decision": 1, "kind": "effect_yn"})
        self.assertEqual(got["auto_desc"], EFFECT)
        self.assertNotIn("automatic", got)
        self.assertNotIn("card_level_only", got)

    def test_nobody_chose_it(self):
        # a mandatory trigger that is the only candidate: the core announces it without a question
        frames = [([], idle(0)), ([chaining()], SELECT(1)), ([], idle(2))]
        result = run(frames, [SUMMON, PICK], chain_probe(1))
        got = result["probes"][0]
        self.assertEqual((got["result"], got.get("automatic")), ("present_auto", True))
        self.assertNotIn("chosen", got)
        self.assertNotIn("during_resolution", got)

    def test_activated_by_another_effect_while_it_is_resolved(self):
        events = [{"type": "chain_solving", "link": 1}, chaining(), {"type": "chain_solved", "link": 1}]
        result = run([([], idle(0)), (events, SELECT(1)), ([], idle(2))], [SUMMON, PICK], chain_probe(1))
        got = result["probes"][0]
        self.assertEqual((got["result"], got.get("automatic"), got.get("during_resolution")), ("present_auto", True, True))
        # after that effect has been resolved it is again the engine alone
        events = [{"type": "chain_solving", "link": 1}, {"type": "chain_solved", "link": 1}, chaining()]
        got = run([([], idle(0)), (events, SELECT(1)), ([], idle(2))], [SUMMON, PICK], chain_probe(1))["probes"][0]
        self.assertEqual((got["result"], got.get("automatic")), ("present_auto", True))
        self.assertNotIn("during_resolution", got)

    def test_an_activation_picked_from_an_action_window(self):
        menu = idle(0, {"cmd": "activate", "card": CARD, "controller": 0, "from": "hand", "seq": 2, "desc": EFFECT})
        step = {"player": 0, "decision": "idle", "choose": {"cmd": "activate", "card": CARD}}
        # a Spell Card from the hand: the core asks for its zone first and announces it at that zone
        zone = decision("select_place", 1, count=1, card={"card": CARD},
                        options=[{"id": 0, "cmd": "place", "place": {"player": 0, "zone": "szone", "seq": 0}}])
        frames = [([], menu), ([], zone), ([chaining(location="szone", seq=0)], SELECT(2)), ([], idle(3))]
        got = run(frames, [step, PICK], chain_probe(1))["probes"][0]
        self.assertEqual(got["result"], "present_chosen")
        self.assertEqual(got["chosen"], {"step": 0, "decision": 0, "kind": "idle"})

    def test_a_mandatory_effect_a_step_put_in_order(self):
        window = chain(1, {"card": CARD, "desc": EFFECT}, {"card": OTHER, "desc": OTHER * 16}, forced=True)
        step = {"player": 0, "decision": "chain", "choose": {"card": CARD}}
        frames = [([], idle(0)), ([], window), ([chaining()], SELECT(2)), ([], idle(3))]
        got = run(frames, [SUMMON, step, PICK], chain_probe(2))["probes"][0]
        self.assertEqual(got["result"], "present_chosen")
        self.assertEqual(got["chosen"], {"step": 1, "decision": 1, "kind": "chain", "forced": True})

    def test_inside_the_interval_the_listing_is_the_result(self):
        # the probe saw the offer itself: that is "present", whatever the step then did with it
        frames = [([], idle(0)), ([], offer(1)), ([chaining()], SELECT(2)), ([], idle(3))]
        got = run(frames, [SUMMON, ACCEPT, PICK], chain_probe(1, desc=EFFECT))["probes"][0]
        self.assertEqual(got["result"], "present")
        self.assertNotIn("chosen", got)

    def test_the_engine_acting_by_itself_outranks_the_step_s_own_choice(self):
        # the step accepted one effect of the card; then the engine put the card on the chain again, unasked
        after = [chaining(), {"type": "chained", "link": 1}, chaining(desc=EFFECT)]
        frames = [([], idle(0)), ([], offer(1)), (after, SELECT(2)), ([], idle(3))]
        got = run(frames, [SUMMON, ACCEPT, PICK], chain_probe(2))["probes"][0]
        self.assertEqual((got["result"], got.get("automatic")), ("present_auto", True))
        self.assertNotIn("chosen", got)

    def test_an_activation_that_is_not_the_one_the_step_chose_is_not_attributed(self):
        # the step accepted the offer for OTHER; before that activation is announced, CARD's shows up.
        # The core does not do this; the replay then says neither "chosen" nor "automatic".
        accept_other = {"player": 0, "decision": "effect_yn", "choose": {"answer": True, "card": OTHER}}
        frames = [([], idle(0)), ([], offer(1, OTHER)), ([chaining()], SELECT(2)), ([], idle(3))]
        got = run(frames, [SUMMON, accept_other, PICK], chain_probe(2))["probes"][0]
        self.assertEqual(got["result"], "present_auto")
        self.assertNotIn("automatic", got)
        self.assertNotIn("chosen", got)

    def test_a_choice_that_was_never_announced_does_not_claim_a_later_activation(self):
        # a step picked a chain option, no CHAINING came (the core applied it without a chain); the next
        # action window closes that choice, and a later unasked activation is the engine's own
        window = chain(1, {"card": CARD, "desc": EFFECT})
        step = {"player": 0, "decision": "chain", "choose": {"card": CARD}}
        menu = idle(2, {"cmd": "summon", "card": OTHER, "controller": 0, "from": "hand", "seq": 0})
        again = {"player": 0, "decision": "idle", "choose": {"cmd": "summon", "card": OTHER}}
        frames = [([], idle(0)), ([], window), ([], menu), ([chaining()], SELECT(3)), ([], idle(4))]
        got = run(frames, [SUMMON, step, again, PICK], chain_probe(3))["probes"][0]
        self.assertEqual((got["result"], got.get("automatic")), ("present_auto", True))

    def test_what_was_chosen_is_compared_with_what_is_announced(self):
        # same card, another effect than the option the step picked: not that choice
        window = chain(1, {"card": CARD, "desc": EFFECT})
        step = {"player": 0, "decision": "chain", "choose": {"card": CARD}}
        frames = [([], idle(0)), ([], window), ([chaining(desc=OTHER_EFFECT)], SELECT(2)), ([], idle(3))]
        got = run(frames, [SUMMON, step, PICK], chain_probe(2))["probes"][0]
        self.assertEqual(got["result"], "present_auto")
        self.assertNotIn("automatic", got)
        # the other player's copy of the card is not it either
        frames = [([], idle(0)), ([], offer(1)), ([chaining(player=1)], SELECT(2)), ([], idle(3))]
        probe = dict(chain_probe(2), player=1)
        got = run(frames, [SUMMON, ACCEPT, PICK], probe)["probes"][0]
        self.assertEqual(got["result"], "present_auto")
        self.assertNotIn("automatic", got)


class SameCardTest(unittest.TestCase):
    def sightings(self, frames, setup, probe):
        result = run(frames, setup, probe)
        return result["probes"][0], result["probes"][0].get("same_card", [])

    def test_another_command_of_the_card_in_the_same_window(self):
        menu = idle(0, {"cmd": "summon", "card": CARD, "controller": 0, "from": "hand", "seq": 0},
                    {"cmd": "activate", "card": CARD, "controller": 0, "from": "hand", "seq": 0, "desc": OTHER_EFFECT,
                     "desc_text": "another"},
                    {"cmd": "summon", "card": OTHER, "controller": 0, "from": "hand", "seq": 1})
        probe = {"after": 0, "player": 0, "decision_kind": "idle", "target": {"card": CARD, "cmd": "activate", "desc": EFFECT}}
        got, seen = self.sightings([([], menu)], [], probe)
        self.assertEqual(got["result"], "absent")
        self.assertEqual(seen, [{"decision": 0, "kind": "idle", "player": 0, "options": [
            {"cmd": "summon", "controller": 0, "from": "hand", "seq": 0},
            {"cmd": "activate", "controller": 0, "from": "hand", "seq": 0, "desc": OTHER_EFFECT, "desc_text": "another"}]}])

    def test_the_target_itself_is_not_a_sighting(self):
        menu = idle(0, {"cmd": "activate", "card": CARD, "controller": 0, "from": "hand", "seq": 0, "desc": EFFECT},
                    {"cmd": "summon", "card": CARD, "controller": 0, "from": "hand", "seq": 0})
        probe = {"after": 0, "player": 0, "decision_kind": "idle", "target": {"card": CARD, "cmd": "activate"}}
        got, seen = self.sightings([([], menu)], [], probe)
        self.assertEqual(got["result"], "present")
        self.assertEqual([o["cmd"] for o in seen[0]["options"]], ["summon"])

    def test_a_decision_of_another_kind(self):
        # asked for as a chain option; the card's activation is in the action window
        menu = idle(1, {"cmd": "activate", "card": CARD, "controller": 0, "from": "mzone", "seq": 0, "desc": EFFECT})
        window = chain(0, {"card": OTHER, "desc": OTHER * 16})
        got, seen = self.sightings([([], window), ([], menu)], [], chain_probe(0))
        self.assertEqual(got["result"], "absent")
        self.assertEqual([(x["kind"], x["options"][0]["cmd"]) for x in seen], [("idle", "activate")])

    def test_the_other_player_and_another_timing(self):
        theirs = chain(0, {"card": CARD, "desc": EFFECT}, player=1)
        mine = chain(1, {"card": CARD, "desc": EFFECT})
        mine["timing"] = {"at": "damage_calc"}
        probe = dict(chain_probe(0), at="attack_declaration")
        got, seen = self.sightings([([], theirs), ([], mine), ([], end(2))], [], probe)
        self.assertEqual(got["result"], "not_reached")
        self.assertEqual([(x["player"], x.get("at")) for x in seen], [(1, None), (0, "damage_calc")])

    def test_a_yes_no_about_the_card(self):
        # the probe asks for one yes/no question of the card; the engine asks another one
        asked = decision("effect_yn", 0, options=list(YES_NO), desc=OTHER_EFFECT, desc_text="another question",
                         card={"card": CARD, "controller": 0, "from": "mzone", "seq": 0})
        step = {"player": 0, "decision": "effect_yn", "choose": {"answer": True}}
        probe = {"after": 0, "player": 0, "decision_kind": "effect_yn", "target": {"card": CARD, "desc": EFFECT}}
        got, seen = self.sightings([([], asked), ([], idle(1))], [step], probe)
        self.assertEqual(got["result"], "absent")
        self.assertEqual(seen, [{"decision": 0, "kind": "effect_yn", "player": 0, "desc": OTHER_EFFECT,
                                 "desc_text": "another question", "card": {"controller": 0, "from": "mzone", "seq": 0}}])

    def test_an_offer_that_turns_out_to_be_for_another_effect(self):
        # the review's case: the card was asked about, for another of its effects
        frames = [([], idle(0)), ([], offer(1)), ([], end(2))]
        probe = {"after": 1, "player": 0, "decision_kind": "effect_yn", "target": {"card": CARD, "desc": EFFECT}}
        replay = Run(ScriptedSession(frames), actions([SUMMON], [probe]))
        result = replay.run()
        self.assertEqual(result["probes"][0]["result"], "present", "until the offer is looked up: card level only")
        self.assertNotIn("same_card", result["probes"][0])
        got = replay.label_offers({1: chaining(desc=OTHER_EFFECT)})[0]
        self.assertEqual(got["result"], "absent")
        self.assertEqual(len(got["same_card"]), 1)
        seen = got["same_card"][0]
        self.assertEqual((seen["kind"], seen["activation_offer"], seen["desc"]), ("effect_yn", True, 221))
        self.assertEqual(seen["offered"], {"card": CARD, "desc": OTHER_EFFECT, "desc_text": f"text {OTHER_EFFECT}",
                                           "source": "lookahead"})
        # accepted in the replay itself: the same entry, from the answer
        frames = [([], idle(0)), ([], offer(1)), ([chaining(desc=OTHER_EFFECT)], end(2))]
        got = run(frames, [SUMMON, ACCEPT], probe)["probes"][0]
        self.assertEqual(got["result"], "absent")
        self.assertEqual(got["same_card"][0]["offered"]["source"], "answer")

    def test_an_activation_of_the_card_that_is_not_the_target(self):
        frames = [([], idle(0)), ([chaining(desc=OTHER_EFFECT)], chain(1, {"card": OTHER, "desc": OTHER * 16})), ([], end(2))]
        got, seen = self.sightings(frames, [SUMMON], chain_probe(1, desc=EFFECT))
        self.assertEqual(got["result"], "absent")
        self.assertEqual(seen, [{"event": "chaining", "player": 0, "desc": OTHER_EFFECT, "desc_text": f"text {OTHER_EFFECT}",
                                 "from": "mzone", "seq": 0, "origin": "automatic"}])
        # a probe that is not about the chain sees every activation of its card this way
        probe = {"after": 1, "player": 0, "decision_kind": "idle", "target": {"card": CARD, "cmd": "activate"}}
        got, seen = self.sightings([([], idle(0)), ([chaining()], end(1))], [SUMMON], probe)
        self.assertEqual((got["result"], [x.get("event") for x in seen]), ("absent", ["chaining"]))

    def test_one_entry_per_distinct_sighting_and_a_cap(self):
        same = [([], chain(i, {"card": CARD, "desc": OTHER_EFFECT})) for i in range(3)]
        got, seen = self.sightings(same + [([], end(3))], [], chain_probe(0, desc=EFFECT))
        self.assertEqual([x["decision"] for x in seen], [0], "the first decision that showed it")
        many = [([], chain(i, {"card": CARD, "desc": CARD * 16 + 5 + i})) for i in range(SAME_CARD_MAX + 3)]
        got, seen = self.sightings(many + [([], end(len(many)))], [], chain_probe(0, desc=EFFECT))
        self.assertEqual((len(seen), got["same_card_more"]), (SAME_CARD_MAX, 3))

    def test_another_card_is_never_listed(self):
        got, seen = self.sightings([([], chain(0, {"card": OTHER, "desc": OTHER * 16})), ([], idle(1, {"cmd": "summon", "card": OTHER}))],
                                   [], chain_probe(0))
        self.assertEqual(seen, [])
        self.assertNotIn("same_card", got)


if __name__ == "__main__":
    unittest.main()
