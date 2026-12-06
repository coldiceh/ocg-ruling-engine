"""A setup step and a probe that carry the same conditions get the same verdict (review 2026-11-30).

Before, steps and probes compared a plan's conditions with the engine in separate code, and the reviews
kept finding conditions one of them confirmed and the other refused: a chain probe that named 221 or 0 as
the effect read "present" where the chain step was voided (effect_mismatch); "summon" with an effect
description read "present" for any description. Testing one key at a time, with one wrong value each,
did not find those: they need a second key, or a particular wrong value.

Here every combination is run, as a step and as a probe, at every shape of decision both of them look at:
each of cmd / card / controller / from / seq absent, right or wrong, and the description absent or any of
the numbers that mean something (the effect's, another effect's, 0, 221, the prompt's own). The expected
verdict comes from a table of what each decision really shows, not from the code under test:
  refused    the request is turned down before the engine runs (the conditions cannot be held to anything)
  confirmed  the step is executed and survives the check of what it activated / the probe reports the
             target present without "card level only"
  not        everything else: the step is not executed or the run is voided; the probe reports absent,
             not reached, or present at card level only
"""
import itertools
import unittest

from ocgrepro.harness import Run, STEP_KEYS, TARGET_KEYS
from ocgrepro.scenario import ScenarioError
from tests.test_observation_completion import ScriptedSession, actions, decision

CARD, OTHER = 100, 200
EFFECT, OTHER_EFFECT, QUESTION = CARD * 16 + 1, CARD * 16 + 3, CARD * 16 + 2
PLACE = {"controller": 0, "from": "mzone", "seq": 1}
WRONG = {"card": OTHER, "controller": 1, "from": "grave", "seq": 3}
YES_NO = [{"id": 0, "cmd": "yes", "answer": True}, {"id": 1, "cmd": "no", "answer": False}]
ACTIVATION = ("activate", "chain")
# what each kind of action window can offer; "summon" and "attack" stand for the commands without an effect
OFFERED_BY = {"idle": ("summon",) + ACTIVATION, "battle": ("attack",) + ACTIVATION, "chain": ACTIVATION,
              "effect_yn": ACTIVATION}


def chaining(desc):
    return {"type": "chaining", "card": CARD, "player": 0, "link": 1, "desc": desc,
            "activated_from": {"player": 0, "location": "mzone", "seq": 1}}


def window(kind, desc):
    """An action or chain window with one activation of CARD, and one command of the same card without an effect."""
    options = [{"id": 0, "cmd": "chain" if kind == "chain" else "activate", "card": CARD, **PLACE, "desc": desc}]
    if kind != "chain":
        options.append({"id": 1, "cmd": "summon" if kind == "idle" else "attack", "card": CARD,
                        "controller": 0, "from": "hand", "seq": 0})
    return decision(kind, 0, options=options, passable=kind == "chain")


def prompt(kind, desc, offer=False):
    more = {"card": {"card": CARD, **PLACE}, "activation_offer": offer} if kind == "effect_yn" else {}
    return decision(kind, 0, options=list(YES_NO), desc=desc, passable=offer, **more)


class Shape:
    """One decision, and what it really shows."""
    def __init__(self, name, d, *, activates=None):
        self.name, self.d, self.activates = name, d, activates    # activates: the description of the CHAINING that follows

    def shows(self, kind, cond, as_step=False):
        """Whether the decision shows everything `cond` asks for, read as conditions of `kind`."""
        d = self.d
        if d["kind"] in ("idle", "battle", "chain"):
            if as_step and self.other_form(kind):
                return any(self.option_shows(o, cond) for o in d["options"])
            if kind != d["kind"]:
                return False
            return any(self.option_shows(o, cond) for o in d["options"])
        offer = bool(d.get("activation_offer"))
        # a card's yes/no question comes in either prompt form (the script picks one): a probe of either kind
        # looks at both, and a step of either kind answers both (review 2026-12-04; until then a step answered
        # only the form it named). The core's offer to activate is not such a question.
        question = kind in ("effect_yn", "yesno") and not offer
        if not (kind == d["kind"] or question or (kind == "chain" and offer)):
            return False
        card = dict(d["card"]) if d["kind"] == "effect_yn" else {"card": d["desc"] >> 4}
        if any(k in cond and card.get(k) != cond[k] for k in ("card", "controller", "from", "seq")):
            return False
        if "cmd" in cond and not offer:
            return False
        if "desc" not in cond:
            return True
        if kind in ("effect_yn", "yesno") and cond["desc"] == d["desc"]:
            return True                      # the prompt itself
        return offer and cond["desc"] == self.activates     # the effect the offer turns out to be for

    def other_form(self, kind):
        """The one place a step acts where a probe of the same kind does not look: a yes/no step that
        names a card says "activate this card", and the core may put that activation in a chain window
        (one activation, two prompt forms). A probe of kind effect_yn is about the yes/no prompt as such
        (it may be a question an effect asks while it is resolved), so a chain option is not that prompt;
        it must then show up in the probe's same_card list instead."""
        return kind == "effect_yn" and self.d["kind"] == "chain"

    @staticmethod
    def option_shows(o, cond):
        for key, want in cond.items():
            if key == "cmd" and want in ACTIVATION and o["cmd"] in ACTIVATION:
                continue
            if o.get(key) != want:           # an option without a description shows no effect at all
                return False
        return True


SHAPES = [
    Shape("idle window, the effect has a description", window("idle", EFFECT), activates=EFFECT),
    Shape("idle window, the effect has none", window("idle", 0), activates=0),
    Shape("battle window", window("battle", EFFECT), activates=EFFECT),
    Shape("chain window, the effect has a description", window("chain", EFFECT), activates=EFFECT),
    Shape("chain window, the effect has none", window("chain", 0), activates=0),
    Shape("offer 221", prompt("effect_yn", 221, offer=True), activates=EFFECT),
    Shape("offer 0 (phase trigger)", prompt("effect_yn", 0, offer=True), activates=EFFECT),
    Shape("offer 221, the effect has no description", prompt("effect_yn", 221, offer=True), activates=0),
    Shape("a card's own yes/no question", prompt("effect_yn", QUESTION)),
    Shape("yesno", prompt("yesno", QUESTION)),
]
KINDS = ("idle", "battle", "chain", "effect_yn", "yesno")


def conditions(kind):
    """Every combination of the keys a plan can write for this kind (card is always given)."""
    cmds = [None, "activate", "chain", "summon", "attack"]
    descs = [None, EFFECT, OTHER_EFFECT, 0, 221, QUESTION]
    for cmd, card, controller, zone, seq, desc in itertools.product(
            cmds, (CARD, OTHER), (None, 0, 1), (None, "mzone", "hand", "grave"), (None, 1, 0, 3), descs):
        cond = {"cmd": cmd, "card": card, "controller": controller, "from": zone, "seq": seq, "desc": desc}
        yield {k: v for k, v in cond.items() if v is not None}


def refusal_expected(kind, cond, allowed):
    """The requests that cannot be held to anything: a key the kind has no use for, a command the kind of
    decision never offers, or an effect description on a command that is not an activation."""
    if set(cond) - allowed:
        return True
    cmd = cond.get("cmd")
    if cmd is None:
        return False
    return cmd not in OFFERED_BY[kind] or (cmd not in ACTIVATION and "desc" in cond)


def run(frames, ac):
    session = ScriptedSession(frames)
    replay = Run(session, ac)
    return replay, replay.run(), session


END = decision("idle", 1)


def step_verdict(shape, kind, cond):
    choose = dict(cond, answer=True) if kind in ("effect_yn", "yesno") else dict(cond)
    step = {"player": 0, "decision": kind, "choose": choose}
    after = [chaining(shape.activates)] if shape.activates is not None else []
    try:
        _, result, session = run([([], shape.d), (after, END)], actions([step]))
    except ScenarioError:
        return "refused"
    executed = [r for r in result["decisions"] if r.get("by") == "setup"]
    if result["status"] != "completed" or not executed:
        return "not"
    picked = session.applied[0][1]
    if shape.d["kind"] in ("effect_yn", "yesno"):
        return "confirmed" if picked == [0] else "wrong answer"          # yes
    took = next(o for o in shape.d["options"] if [o["id"]] == picked)
    return "confirmed" if Shape.option_shows(took, cond) else "wrong option"


def probe_verdicts(shape, kind, cond):
    """The probe's verdict for each way it can learn what an offer was for (one entry when there is no offer)."""
    probe = {"after": 0, "player": 0, "decision_kind": kind, "target": cond}
    d = shape.d
    read = lambda p: "confirmed" if p["result"] == "present" and not p.get("card_level_only") else "not"
    answers = d["kind"] in ("effect_yn", "yesno") and not d.get("activation_offer")
    # a question that must be answered gets its answer from a step that names nothing, so that the run goes on
    setup = [{"player": 0, "decision": d["kind"], "choose": {"answer": True}}] if answers else []
    try:
        replay, result, _ = run([([], d), ([], END)], actions(setup, [probe]))
    except ScenarioError:
        return ["refused"]
    if not d.get("activation_offer"):
        return [read(result["probes"][0])]
    # the offer was passed: a second duel answers it (api._peek_offer), here by hand
    looked_up = read(replay.label_offers({0: chaining(shape.activates)})[0])
    # or a step that names nothing accepted it in this replay
    accept = {"player": 0, "decision": "effect_yn", "choose": {"answer": True}}
    _, result, _ = run([([], d), ([chaining(shape.activates)], END)], actions([accept], [probe]))
    return [looked_up, read(result["probes"][0])]


def sightings(shape, kind, cond):
    """(decision kind, command) of what the probe's same_card list says the card was shown as."""
    probe = {"after": 0, "player": 0, "decision_kind": kind, "target": cond}
    _, result, _ = run([([], shape.d), ([], END)], actions([], [probe]))
    return [(x.get("kind"), o["cmd"]) for x in result["probes"][0].get("same_card", []) for o in x.get("options", [])]


class StepsAndProbesAgreeTest(unittest.TestCase):
    def test_every_combination_at_every_shape(self):
        checked = 0
        for shape in SHAPES:
            for kind in KINDS:
                for cond in conditions(kind):
                    step_refused = refusal_expected(kind, cond, STEP_KEYS[kind])
                    probe_refused = refusal_expected(kind, cond, TARGET_KEYS[kind])
                    shown = shape.shows(kind, cond)
                    # an idle or battle step has to say which command it takes; a probe may leave it open
                    needs_cmd = kind in ("idle", "battle") and "cmd" not in cond
                    acts = shape.shows(kind, cond, as_step=True) and not needs_cmd
                    want_step = "refused" if step_refused else "confirmed" if acts else "not"
                    want_probe = "refused" if probe_refused else "confirmed" if shown else "not"
                    got_step = step_verdict(shape, kind, cond)
                    got_probe = probe_verdicts(shape, kind, cond)
                    self.assertEqual(got_step, want_step, f"step: {shape.name} / {kind} / {cond}")
                    self.assertEqual(set(got_probe), {want_probe}, f"probe: {shape.name} / {kind} / {cond} / {got_probe}")
                    if want_step == "confirmed" and want_probe == "not" and not needs_cmd:
                        self.assertTrue(shape.other_form(kind), f"a step acts, the probe is silent: {shape.name} / {kind} / {cond}")
                        self.assertEqual(sightings(shape, kind, cond), [("chain", "chain")],
                                         f"the probe must say where the card was offered: {shape.name} / {cond}")
                    checked += 1
        self.assertGreater(checked, 80000)

    def test_the_cases_of_the_review(self):
        offer = next(s for s in SHAPES if s.name == "offer 221")
        for desc, want in ((EFFECT, "confirmed"), (221, "not"), (0, "not"), (OTHER_EFFECT, "not")):
            cond = {"card": CARD, "desc": desc}
            with self.subTest(kind="chain", desc=desc):
                self.assertEqual(step_verdict(offer, "chain", cond), want)
                self.assertEqual(set(probe_verdicts(offer, "chain", cond)), {want})
        # asked for as a yes/no prompt, 221 is the prompt itself
        self.assertEqual(step_verdict(offer, "effect_yn", {"card": CARD, "desc": 221}), "confirmed")
        self.assertEqual(set(probe_verdicts(offer, "effect_yn", {"card": CARD, "desc": 221})), {"confirmed"})
        idle = SHAPES[0]
        for desc in (EFFECT, OTHER_EFFECT):
            cond = {"card": CARD, "cmd": "summon", "desc": desc}
            self.assertEqual(step_verdict(idle, "idle", cond), "refused")
            self.assertEqual(probe_verdicts(idle, "idle", cond), ["refused"])

    def test_the_table_of_expectations_is_not_empty_handed(self):
        # each shape is confirmed by something and denied by something, for the kinds that look at it
        for shape in SHAPES:
            verdicts = {shape.shows(kind, cond) for kind in KINDS for cond in conditions(kind)}
            self.assertEqual(verdicts, {True, False}, shape.name)


class RefusedBeforeTheEngineRunsTest(unittest.TestCase):
    """The same refusals through the entry point the service uses, on the real engine."""

    def test_the_reviewer_s_request(self):
        import json
        import os
        from ocgrepro.api import reproduce
        here = os.path.dirname(os.path.abspath(__file__))
        root = os.environ.get("OCG_REPRO_ROOT", os.path.join(here, "..", "build", "out"))
        with open(os.path.join(here, "frozen", "probe", "P17.json"), encoding="utf-8") as f:
            doc = json.load(f)
        mermaid = doc["actions"]["probes"][0]["target"]["card"]
        ask = lambda target: reproduce(root, doc["scenario"], {"schema": "ocg-repro-actions/v1", "setup": [], "probes": [
            {"after": 0, "player": 0, "decision_kind": "idle", "target": target}]})
        for desc in (mermaid * 16, mermaid * 16 + 1):
            got = ask({"card": mermaid, "cmd": "summon", "desc": desc})
            self.assertEqual((got["status"], got["reason_code"]), ("invalid_input", "invalid_input"))
            self.assertIn("$.probes[0].target: desc names an effect", got["errors"][0])
            self.assertNotIn("probes", got, "the engine did not run")
        got = ask({"card": mermaid, "cmd": "summon"})
        self.assertEqual((got["status"], got["probes"][0]["result"]), ("replayed", "present"))
        step = {"player": 0, "decision": "idle", "choose": {"card": mermaid, "cmd": "summon", "desc": mermaid * 16}}
        got = reproduce(root, doc["scenario"], {"schema": "ocg-repro-actions/v1", "setup": [step], "probes": []})
        self.assertEqual(got["status"], "invalid_input")
        self.assertIn("$.setup[0].choose: desc names an effect", got["errors"][0])


if __name__ == "__main__":
    unittest.main()
