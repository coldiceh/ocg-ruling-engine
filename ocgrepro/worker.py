"""Run one reproduction in a separate, resource-limited process.

    run_isolated(root, scenario, actions, cpu_seconds=10, memory_mb=1024, wall_seconds=20)

The child applies RLIMIT_CPU and RLIMIT_AS before loading the engine, reads the request as
JSON from stdin and writes the result as JSON to stdout. A Lua loop that never returns from
a single process() call is stopped by the CPU / wall limits, which a call counter cannot do.
"""
import json
import os
if os.name != "nt":
    import resource
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def _limits(cpu_seconds, memory_mb):
    def apply():
        resource.setrlimit(resource.RLIMIT_CPU, (cpu_seconds, cpu_seconds + 1))
        mem = memory_mb * 1024 * 1024
        resource.setrlimit(resource.RLIMIT_AS, (mem, mem))
        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
        os.setsid()
    return apply


def _windows_limits(cpu_seconds, memory_mb):
    """Apply native Windows per-process CPU and commit limits before loading the engine."""
    import ctypes as C
    from ctypes import wintypes as W
    class Basic(C.Structure):
        _fields_ = [("process_time", C.c_longlong), ("job_time", C.c_longlong), ("flags", W.DWORD),
                    ("min_ws", C.c_size_t), ("max_ws", C.c_size_t), ("active", W.DWORD),
                    ("affinity", C.c_size_t), ("priority", W.DWORD), ("schedule", W.DWORD)]
    class Extended(C.Structure):
        _fields_ = [("basic", Basic), ("io_counters", C.c_ulonglong * 6),
                    ("process_memory", C.c_size_t), ("job_memory", C.c_size_t),
                    ("peak_process_memory", C.c_size_t), ("peak_job_memory", C.c_size_t)]
    k = C.WinDLL("kernel32", use_last_error=True)
    k.CreateJobObjectW.argtypes = (C.c_void_p, W.LPCWSTR)
    k.CreateJobObjectW.restype = W.HANDLE
    k.SetInformationJobObject.argtypes = (W.HANDLE, C.c_int, C.c_void_p, W.DWORD)
    k.AssignProcessToJobObject.argtypes = (W.HANDLE, W.HANDLE)
    k.GetCurrentProcess.restype = W.HANDLE
    h = k.CreateJobObjectW(None, None)
    limits = Extended()
    limits.basic.flags = 0x2 | 0x100  # JOB_OBJECT_LIMIT_PROCESS_TIME | PROCESS_MEMORY
    limits.basic.process_time = cpu_seconds * 10_000_000
    limits.process_memory = memory_mb * 1024 * 1024
    if not h or not k.SetInformationJobObject(h, 9, C.byref(limits), C.sizeof(limits)) or not k.AssignProcessToJobObject(h, k.GetCurrentProcess()):
        raise C.WinError(C.get_last_error())
    return h  # kept open for the life of this short-lived worker


def run_isolated(root, scenario, actions, cpu_seconds=10, memory_mb=1024, wall_seconds=20,
                 max_decisions=400, render=True):
    req = json.dumps({"root": os.path.abspath(root), "scenario": scenario, "actions": actions,
                      "max_decisions": max_decisions, "time_limit": wall_seconds, "render": render,
                      "cpu_seconds":cpu_seconds, "memory_mb":memory_mb})
    env = {"PATH": "/usr/bin:/bin", "PYTHONPATH": os.path.dirname(HERE), "PYTHONHASHSEED": "0",
           "LANG": "C.UTF-8"}
    if os.name == "nt":
        for k in ("SystemRoot","WINDIR","TEMP","TMP"):
            if k in os.environ:
                env[k] = os.environ[k]
    try:
        proc = subprocess.run([sys.executable, "-I", os.path.join(HERE, "worker.py")], input=req.encode("utf-8"),
                              capture_output=True, timeout=wall_seconds, env=env,
                              cwd=os.path.dirname(HERE), preexec_fn=None if os.name == "nt" else _limits(cpu_seconds, memory_mb))
    except subprocess.TimeoutExpired:
        return _budget(f"wall-clock limit {wall_seconds}s")
    if proc.returncode != 0:
        if proc.returncode in (-9, -24) or proc.returncode == 152:
            return _budget(f"CPU limit {cpu_seconds}s")
        err = proc.stderr.decode("utf-8", "replace")[-2000:]
        if "MemoryError" in err or "std::bad_alloc" in err or proc.returncode == -6:
            return _budget(f"memory limit {memory_mb} MB")
        return {"status": "not_reproduced", "reason_code": "engine_error",
                "errors": [f"worker exited with code {proc.returncode}", err]}
    return json.loads(proc.stdout.decode("utf-8"))


def _budget(why):
    return {"status": "not_reproduced", "reason_code": "budget_exceeded", "errors": [why]}


def main():
    # run as a file under -I: replace the script directory on sys.path with the package parent
    sys.path[0] = os.path.dirname(HERE)
    req = json.loads(sys.stdin.buffer.read().decode("utf-8"))
    if os.name == "nt":
        _windows_limits(req["cpu_seconds"], req["memory_mb"])
    from ocgrepro.api import reproduce
    from ocgrepro.core import Runtime
    res = reproduce(req["root"], req["scenario"], req["actions"], max_decisions=req["max_decisions"],
                    time_limit=req["time_limit"])
    if req.get("render"):
        from ocgrepro.render_zh import render
        res["rendered_zh"] = render(res, Runtime.get(req["root"]).db)
    sys.stdout.buffer.write(json.dumps(res, ensure_ascii=False).encode("utf-8"))


if __name__ == "__main__":
    main()
