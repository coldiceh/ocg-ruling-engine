"""Entry points: reproduce(scenario, actions) and replay_responses(scenario, responses)."""
import hashlib
import json
import time

from . import scenario as S
from .adapter import BudgetError, OcgcoreSession, RetryError
from .core import EngineError, Runtime
from .harness import Run, public_decision

REASON_OF_STATUS = {"action_mismatch": "action_mismatch", "engine_error": "engine_error",
                    "budget_exceeded": "budget_exceeded"}
# Offers looked up per request. Each is one more duel replayed up to the offer; it may not cost more than
# the replay itself did (process calls). The look-ups share one time budget: once it is used up no
# engine read is started any more, and one that is running stops before its next call into the core
# (review 2026-11-30: the budget was only looked at between two look-ups, and one look-up overran it).
OFFER_LOOKAHEAD_MAX = 3
OFFER_LOOKAHEAD_EXTRA_CALLS = 2000
OFFER_LOOKAHEAD_SECONDS = 2.0


def _digest(obj):
    return hashlib.sha256(json.dumps(obj, ensure_ascii=False, sort_keys=True,
                                     separators=(",", ":")).encode("utf-8")).hexdigest()


def reproduce(root, scenario, actions, max_decisions=400, time_limit=None, max_process_calls=50000):
    """Run one reproduction. Never raises for scenario/engine problems; returns a result dict."""
    t0 = time.monotonic()
    rt = Runtime.get(root)
    out = {"schema": "ocg-repro-result/v1", "versions": rt.versions(), "scenario": scenario, "actions": actions}
    try:
        session = OcgcoreSession(rt, scenario, max_process_calls=max_process_calls)
    except S.ScenarioError as e:
        reason = {"schema": "invalid_input", "identity": "identity", "unrepresentable": "unrepresentable"}[e.kind]
        out.update(status="not_reproduced" if reason != "invalid_input" else "invalid_input",
                   reason_code=reason, errors=e.problems, timings={"total_ms": _ms(t0)})
        return out
    except EngineError as e:
        out.update(status="not_reproduced", reason_code="engine_error", errors=[str(e)],
                   timings={"total_ms": _ms(t0)})
        return out
    out["scenario_sha256"] = S.scenario_sha256(scenario)
    out["puzzle_lua"] = session.puzzle_lua
    t1 = time.monotonic()
    try:
        try:
            run = Run(session, actions, max_decisions=max_decisions, time_limit=time_limit)
        except S.ScenarioError as e:
            out.update(status="invalid_input", reason_code="invalid_input", errors=e.problems,
                       timings={"total_ms": _ms(t0)})
            return out
        res = run.run()
        try:
            state = session.state()
        except EngineError as e:
            state = None
            if res["status"] == "completed":
                res["status"] = "engine_error"
                res["failure"] = {"reason": str(e)}
        out.update(
            status="replayed" if res["status"] == "completed" else "not_reproduced",
            reason_code=REASON_OF_STATUS.get(res["status"]),
            failure=res["failure"],
            setup_consumed=res["setup_consumed"],
            completion=res["completion"],
            pending=res["pending"],
            probes=res["probes"],
            decisions=res["decisions"],
            log=session.log(),
            state=state,
            ended=session.ended,
            responses=session.responses(),
            lua_messages=list(rt.log_messages),
            counters={"decisions": session.decision_count, "process_calls": session.duel.process_calls},
        )
    finally:
        session.close()
    out["log_sha256"] = _digest(out.get("log"))
    t2 = time.monotonic()
    _look_up_offers(rt, scenario, run, out, max_process_calls)
    out["timings"] = {"setup_ms": _ms(t0, t1), "run_ms": _ms(t1, t2), "lookahead_ms": _ms(t2), "total_ms": _ms(t0)}
    return out


def _look_up_offers(rt, scenario, run, out, max_process_calls):
    """Which effect each yes/no activation offer was for, where a probe listed the card and no step accepted.

    The core's offer names the card and its place, never the effect, so such a probe only knows "an
    activation of this card was offered". The replay is not changed: a second duel is run from the same
    scenario with the recorded responses up to the offer, the offer is answered yes, and the activation
    the core then announces is the effect the offer was for. The result (log, state, responses, status)
    stays that of the first duel; only the probes learn the effect (harness.Run.label_offers).
    """
    if out.get("reason_code") in ("engine_error", "budget_exceeded"):
        return                                   # the replay itself broke off: nothing more is run
    wanted = run.open_offers()
    if not wanted:
        return
    calls = min(max_process_calls, out["counters"]["process_calls"] + OFFER_LOOKAHEAD_EXTRA_CALLS)
    deadline, labels = time.monotonic() + OFFER_LOOKAHEAD_SECONDS, {}
    for index in wanted[:OFFER_LOOKAHEAD_MAX]:
        event = _peek_offer(rt, scenario, out["responses"], index, calls, deadline)
        if event is not None:
            labels[index] = event
    out["lookahead"] = {"offers": wanted, "settled": sorted(labels)}
    if time.monotonic() >= deadline and len(labels) < len(wanted[:OFFER_LOOKAHEAD_MAX]):
        out["lookahead"]["stopped"] = "time_limit"      # an offer not in `settled` may just not have been reached
    if labels:
        out["probes"] = run.label_offers(labels)


def _peek_offer(rt, scenario, responses, index, max_process_calls, deadline):
    """The activation the core announces when the offer at decision `index` is accepted, or None.

    After a "yes" the core puts the offered effect on the chain at once (see harness.Run._settle_offer),
    so the first CHAINING after the answer is that effect. Anything unexpected gives None: the offer
    then stays unsettled. So does running out of time: `deadline` is checked before the duel is opened
    and before every read of the next decision, and the session checks it again before each call into
    the core, so nothing is started once it has passed.
    """
    late = lambda: time.monotonic() >= deadline
    if late():
        return None
    try:
        session = OcgcoreSession(rt, scenario, max_process_calls=max_process_calls)
    except (S.ScenarioError, EngineError):
        return None
    session.deadline = deadline
    try:
        for kind, value in responses[:index - 1]:
            if late() or session.legal_actions() is None:
                return None
            session.pending = None
            if kind == "i":
                session.duel.respond_int(value)
            else:
                session.duel.respond_bytes(bytes.fromhex(value))
        d = None if late() else session.legal_actions()
        if d is None or d["index"] != index or d["kind"] != "effect_yn" or not d.get("activation_offer"):
            return None
        start = len(session.log())
        session.apply(d, [0])
        if late():
            return None
        session.legal_actions()
        return next((e for e in session.log()[start:] if e["type"] == "chaining"), None)
    except (RetryError, BudgetError, EngineError):
        return None
    finally:
        session.close()


def replay_responses(root, scenario, responses, max_process_calls=50000):
    """Deterministic replay from the recorded response sequence alone (no matching)."""
    rt = Runtime.get(root)
    session = OcgcoreSession(rt, scenario, max_process_calls=max_process_calls)
    try:
        for kind, value in responses:
            d = session.legal_actions()
            if d is None:
                raise EngineError("duel ended before all responses were used")
            session.pending = None
            if kind == "i":
                session.duel.respond_int(value)
            else:
                session.duel.respond_bytes(bytes.fromhex(value))
        try:
            session.legal_actions()
        except (RetryError, BudgetError, EngineError):
            raise
        return {"log": session.log(), "log_sha256": _digest(session.log()), "state": session.state()}
    finally:
        session.close()


def _ms(a, b=None):
    return round(((b if b is not None else time.monotonic()) - a) * 1000, 1)
