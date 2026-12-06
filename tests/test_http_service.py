"""The HTTP front: /health reports versions and the request schema digests without the secret."""
import hashlib
import json
import os
import threading
import unittest
import urllib.request
from http.server import ThreadingHTTPServer

from ocgrepro.http_service import Config, SCHEMA_DIR, make_handler

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(HERE, "..", "build", "out"))


class HealthTest(unittest.TestCase):
    def test_health_reports_schema_digests_without_the_secret(self):
        cfg = Config({"OCG_REPRO_ROOT": ROOT, "ENGINE_SHARED_SECRET": "test-only", "PORT": "0"})
        server = ThreadingHTTPServer(("127.0.0.1", 0), make_handler(cfg))
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            with urllib.request.urlopen(f"http://127.0.0.1:{server.server_address[1]}/health", timeout=30) as resp:
                health = json.loads(resp.read().decode("utf-8"))
        finally:
            server.shutdown()
            server.server_close()
        self.assertTrue(health["ok"])
        for name in ("actions", "scenario"):
            with open(os.path.join(SCHEMA_DIR, f"{name}.schema.json"), "rb") as f:
                self.assertEqual(health["schemas"][name], hashlib.sha256(f.read()).hexdigest()[:12])


if __name__ == "__main__":
    unittest.main()
