"""The look-up of an activation offer keeps to its time budget (review 2026-11-30).

Before, the budget was only looked at between two look-ups: with a slow second duel one look-up ran for
2.89 s against a budget of 2 s, and five reads of the next decision started after the budget was gone.
Now no read starts once the budget is used up, and the session checks it before each call into the core.
"""
import json
import os
import unittest
from unittest import mock

from ocgrepro import api
from ocgrepro.adapter import BudgetError, OcgcoreSession
from ocgrepro.core import Runtime

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))


def frozen(name):
    with open(os.path.join(HERE, "frozen", "probe", f"{name}.json"), encoding="utf-8") as f:
        return json.load(f)


class Clock:
    def __init__(self):
        self.now = 100.0

    def monotonic(self):
        return self.now


class LookaheadBudgetTest(unittest.TestCase):
    def slow_sessions(self, clock, seconds_per_read):
        """Sessions whose reads of the next decision each take `seconds_per_read` on the given clock.
        The first session of a request is the replay itself and runs at normal speed."""
        test = self
        test.sessions, test.late_reads = 0, 0

        class Slow(OcgcoreSession):
            def __init__(self, *args, **kwargs):
                test.sessions += 1
                self.secondary = test.sessions > 1
                super().__init__(*args, **kwargs)

            def legal_actions(self):
                if self.secondary:
                    if clock.now - test.opened >= api.OFFER_LOOKAHEAD_SECONDS:
                        test.late_reads += 1
                    clock.now += seconds_per_read
                return super().legal_actions()
        return Slow

    def reproduce(self, seconds_per_read):
        doc = frozen("P02d")
        clock = Clock()
        self.opened = clock.now
        with mock.patch.object(api, "time", clock), mock.patch.object(api, "OcgcoreSession", self.slow_sessions(clock, seconds_per_read)):
            # the session's own check reads the same clock
            with mock.patch("ocgrepro.adapter.time", clock):
                return api.reproduce(ROOT, doc["scenario"], doc["actions"]), clock.now - self.opened

    def test_a_fast_look_up_settles_the_offer(self):
        result, spent = self.reproduce(0.0)
        self.assertEqual(result["probes"][0]["result"], "present")
        self.assertNotIn("card_level_only", result["probes"][0])
        self.assertEqual(result["lookahead"]["offers"], result["lookahead"]["settled"])
        self.assertNotIn("stopped", result["lookahead"])
        self.assertEqual(self.late_reads, 0)

    def test_no_read_starts_after_the_budget(self):
        # the review's experiment: 160 ms per read; the offer is 17 decisions in
        result, spent = self.reproduce(0.16)
        self.assertEqual(self.late_reads, 0)
        self.assertLessEqual(spent, api.OFFER_LOOKAHEAD_SECONDS + 0.16 + 1e-9, "at most the read that was running")
        self.assertEqual(result["lookahead"]["settled"], [])
        self.assertEqual(result["lookahead"]["stopped"], "time_limit")
        # the replay itself is what it was; the probe just stays unsettled
        self.assertEqual(result["status"], "replayed")
        self.assertEqual((result["probes"][0]["result"], result["probes"][0].get("card_level_only")), ("present", True))

    def test_the_budget_is_shared_by_the_look_ups(self):
        # every peek gets the same deadline: one that used it up leaves nothing for the next
        clock = Clock()
        calls = []

        def peek(rt, scenario, responses, index, max_calls, deadline):
            calls.append((index, deadline))
            clock.now += 1.5
            return None
        run = mock.Mock()
        run.open_offers.return_value = [3, 5, 9]
        out = {"counters": {"process_calls": 10}, "responses": []}
        with mock.patch.object(api, "time", clock), mock.patch.object(api, "_peek_offer", peek):
            api._look_up_offers(None, None, run, out, 50000)
        self.assertEqual({deadline for _, deadline in calls}, {100.0 + api.OFFER_LOOKAHEAD_SECONDS})
        self.assertEqual(out["lookahead"], {"offers": [3, 5, 9], "settled": [], "stopped": "time_limit"})

    def test_a_peek_past_its_deadline_opens_no_duel(self):
        clock = Clock()
        with mock.patch.object(api, "time", clock), mock.patch.object(api, "OcgcoreSession") as session:
            self.assertIsNone(api._peek_offer(None, None, [], 1, 100, clock.now))
        session.assert_not_called()

    def test_the_session_stops_before_its_next_call_into_the_core(self):
        doc = frozen("P02d")
        session = OcgcoreSession(Runtime.get(ROOT), doc["scenario"])
        try:
            self.assertIsNotNone(session.legal_actions())      # no deadline: runs as ever
            session.pending = None
            session.deadline = 0.0                             # long past
            before = session.duel.process_calls
            with self.assertRaises(BudgetError):
                session.legal_actions()
            self.assertEqual(session.duel.process_calls, before, "the core was not advanced")
        finally:
            session.close()


if __name__ == "__main__":
    unittest.main()
