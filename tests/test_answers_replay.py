"""Answers on the real engine (2026-12-04).

A replay is deterministic, so a duel is fully described by its scenario and the list of choices made
in it. For every frozen case the choices of its replay (steps, passes and automatic placements alike)
are sent back as actions.answers with no setup steps and no probes: the engine must receive exactly the
same responses and write exactly the same log. This holds the answer path to the matched path on
everything the frozen cases cover (card lists over several prompts, declined offers, chain windows,
declarations). Two cases (R18, R21) are replays a step voided because it named another effect than the
one the engine activated; there the answers are only held to the responses up to that point.

Run:  OCG_REPRO_ROOT=build/out python3 -m unittest -v tests.test_answers_replay
"""
import glob
import json
import os
import unittest

from ocgrepro.api import reproduce

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))
FILES = sorted(glob.glob(os.path.join(HERE, "frozen", "**", "*.json"), recursive=True))


def answers_of(result):
    """The engine-level choices of a replay, one per answered decision."""
    return [{"decision": r["decision"]["index"], "choice": r["choice"]}
            for r in result.get("decisions") or []
            if r["by"] != "end" and r["choice"] != "decline"]


class AnswersReplay(unittest.TestCase):
    pass


def _make(path):
    def test(self):
        with open(path, encoding="utf-8") as f:
            t = json.load(f)
        first = reproduce(ROOT, t["scenario"], t["actions"])
        if "decisions" not in first:
            self.skipTest("the scenario itself is refused: there is no duel to replay")
        answers = answers_of(first)
        # where the caller asked to be asked (ask_optional) is part of how far the replay goes
        asked = {k: t["actions"][k] for k in ("ask_optional", "ask_optional_from") if k in t["actions"]}
        again = reproduce(ROOT, t["scenario"], {"schema": "ocg-repro-actions/v1", "setup": [], "probes": [],
                                                "answers": answers, **asked})
        if (first.get("failure") or {}).get("reason") == "effect_mismatch":
            # A step that named an effect voided the replay when the engine activated another one. That is
            # a check on the step; answers name no effect, so the same choices simply go on from there.
            self.assertEqual(again["responses"][:len(first["responses"])], first["responses"],
                             f"{t['id']}: the engine got other responses")
        else:
            self.assertEqual(again["responses"], first["responses"], f"{t['id']}: the engine got other responses")
            self.assertEqual(again["log_sha256"], first["log_sha256"], f"{t['id']}: the log differs")
        self.assertEqual([r["by"] for r in again["decisions"]][:len(answers)], ["answer"] * len(answers))
        self.assertNotEqual((again.get("failure") or {}).get("reason"), "bad_answer")
    return test


for _p in FILES:
    _name = "test_" + os.path.relpath(_p, os.path.join(HERE, "frozen")).replace(os.sep, "_").replace(".json", "")
    setattr(AnswersReplay, _name, _make(_p))


if __name__ == "__main__":
    unittest.main()
