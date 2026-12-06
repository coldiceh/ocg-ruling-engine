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
            probes=res["probes"],
            decisions=res["decisions"],
            log=session.log(),
            log_info=session.log_info(),
            state=state,
            ended=session.ended,
            responses=session.responses(),
            lua_messages=list(rt.log_messages),
            counters={"decisions": session.decision_count, "process_calls": session.duel.process_calls},
        )
        if "snapshots" in res:
            out["snapshots"] = res["snapshots"]
    finally:
        session.close()
    out["log_sha256"] = _digest(out.get("log"))
    out["timings"] = {"setup_ms": _ms(t0, t1), "run_ms": _ms(t1), "total_ms": _ms(t0)}
    return out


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
