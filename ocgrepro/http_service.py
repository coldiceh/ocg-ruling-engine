"""HTTP front of the engine JSON operations (ocgrepro/service.py).

    python3 -m ocgrepro serve            # listens on $PORT (default 8080)

  GET  /health                -> {"ok": true, "versions": {...}, "schemas": {...}}   (no secret needed)
  POST /v1/<op>               -> service.handle({"op": op, **body})       op: cards, names, setnames, related, reproduce
       header X-Engine-Secret: the shared secret (ENGINE_SHARED_SECRET)

Every duel runs in its own resource-limited child process (worker.py). This front adds a
shared secret, a body-size limit, a concurrency cap for duels (requests wait up to
ENGINE_QUEUE_WAIT_SECONDS, then get 429) and one JSON log line per request. It holds no
model keys and never receives question text.
"""
import hashlib
import hmac
import json
import os
import sys
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

from .core import Runtime
from .service import handle

OPS = ("cards", "names", "setnames", "related", "reproduce")
SCHEMA_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "schema")


def schema_digests():
    """First 12 hex digits of the sha256 of each request schema file this service validates against.
    Lets a caller tell which interface a deployment runs (for example, whether steps accept "at")
    without the shared secret."""
    out = {}
    for name in ("actions", "scenario"):
        with open(os.path.join(SCHEMA_DIR, f"{name}.schema.json"), "rb") as f:
            out[name] = hashlib.sha256(f.read()).hexdigest()[:12]
    return out


class Config:
    def __init__(self, env):
        self.root = env.get("OCG_REPRO_ROOT") or os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "out")
        self.secret = env.get("ENGINE_SHARED_SECRET", "")
        self.allow_no_secret = env.get("ENGINE_ALLOW_NO_SECRET") == "1"
        self.max_body = int(env.get("ENGINE_MAX_BODY_BYTES", 262144))
        self.max_concurrency = max(1, int(env.get("ENGINE_MAX_CONCURRENCY", 2)))
        self.queue_wait = float(env.get("ENGINE_QUEUE_WAIT_SECONDS", 10))
        self.port = int(env.get("PORT", 8080))
        # The repository commit the image was built from (set by the deploy workflow), so /health says
        # which version of github.com/coldiceh/ocg-ruling-engine is running.
        self.build_commit = env.get("ENGINE_BUILD_COMMIT", "").strip()


def make_handler(cfg):
    duel_slots = threading.BoundedSemaphore(cfg.max_concurrency)
    Runtime.get(cfg.root)   # load the card database once per process, before serving
    schemas = schema_digests()

    class Handler(BaseHTTPRequestHandler):
        server_version = "ocgrepro"
        sys_version = ""

        def log_message(self, fmt, *args):   # replaced by _log
            pass

        def _log(self, **fields):
            sys.stdout.write(json.dumps({"at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), **fields},
                                        ensure_ascii=False) + "\n")
            sys.stdout.flush()

        def _send(self, status, obj):
            data = json.dumps(obj, ensure_ascii=False).encode("utf-8")
            self.send_response(status)
            self.send_header("content-type", "application/json; charset=utf-8")
            self.send_header("content-length", str(len(data)))
            self.send_header("cache-control", "no-store")
            self.end_headers()
            self.wfile.write(data)

        def do_GET(self):
            if self.path == "/health":
                body = {"ok": True, "versions": Runtime.get(cfg.root).versions(),
                        "max_concurrency": cfg.max_concurrency, "schemas": schemas}
                if cfg.build_commit:
                    body["build"] = {"commit": cfg.build_commit}
                self._send(200, body)
            else:
                self._send(404, {"ok": False, "error": "not_found"})

        def do_POST(self):
            started = time.monotonic()
            op = self.path[len("/v1/"):] if self.path.startswith("/v1/") else None
            if op not in OPS:
                return self._send(404, {"ok": False, "error": "not_found"})
            if not cfg.allow_no_secret:
                given = self.headers.get("x-engine-secret", "")
                if not cfg.secret or not hmac.compare_digest(given.encode(), cfg.secret.encode()):
                    self._log(op=op, status=401)
                    return self._send(401, {"ok": False, "error": "unauthorized"})
            length = int(self.headers.get("content-length") or 0)
            if length <= 0 or length > cfg.max_body:
                return self._send(413, {"ok": False, "error": "body_size"})
            try:
                body = json.loads(self.rfile.read(length).decode("utf-8"))
                if not isinstance(body, dict):
                    raise ValueError("body must be an object")
            except ValueError as e:
                return self._send(400, {"ok": False, "error": "bad_json", "detail": str(e)[:200]})
            req = {**body, "op": op}
            waited = 0.0
            if op == "reproduce":
                t0 = time.monotonic()
                if not duel_slots.acquire(timeout=cfg.queue_wait):
                    self._log(op=op, status=429)
                    return self._send(429, {"ok": False, "error": "busy"})
                waited = time.monotonic() - t0
            try:
                out = handle(req, cfg.root)
            except Exception as e:   # the duel itself runs in a child; this is a service bug
                self._log(op=op, status=500, error=type(e).__name__)
                return self._send(500, {"ok": False, "error": "internal", "detail": type(e).__name__})
            finally:
                if op == "reproduce":
                    duel_slots.release()
            res = out.get("result") or {}
            self._log(op=op, status=200, ms=round((time.monotonic() - started) * 1000, 1),
                      queue_ms=round(waited * 1000, 1), result_status=res.get("status"),
                      reason_code=res.get("reason_code"), scenario_sha256=res.get("scenario_sha256"),
                      versions=(res.get("versions") or {}).get("core"))
            out["service"] = {"queue_ms": round(waited * 1000, 1),
                              "total_ms": round((time.monotonic() - started) * 1000, 1)}
            self._send(200 if out.get("ok") else 400, out)

    return Handler


def main(env=None):
    cfg = Config(env or os.environ)
    if not cfg.secret and not cfg.allow_no_secret:
        sys.stderr.write("ENGINE_SHARED_SECRET is required (or ENGINE_ALLOW_NO_SECRET=1 for local use)\n")
        return 2
    server = ThreadingHTTPServer(("0.0.0.0", cfg.port), make_handler(cfg))
    server.daemon_threads = True
    sys.stderr.write(f"ocgrepro serving on :{cfg.port}\n")
    server.serve_forever()
    return 0
