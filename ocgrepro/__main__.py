"""Command line:

  python3 -m ocgrepro run FILE.json            run a test/request file ({scenario, actions}) and print the Chinese rendering
  python3 -m ocgrepro run FILE.json --json     print the full result JSON instead
  python3 -m ocgrepro lua FILE.json            print the compiled puzzle Lua
  python3 -m ocgrepro versions                 print the pinned versions of the built runtime
  python3 -m ocgrepro api < REQUEST.json        engine JSON operations (see ocgrepro/service.py)
  python3 -m ocgrepro serve                    HTTP service (see ocgrepro/http_service.py)

Set OCG_REPRO_ROOT to the build output (default: build/out).
"""
import json
import os
import sys

from .api import reproduce
from .core import Runtime
from .render_zh import render
from . import scenario as S

ROOT = os.environ.get("OCG_REPRO_ROOT", os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "build", "out"))


def main(argv):
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0
    if argv[0] == "serve":
        from .http_service import main as serve_main
        return serve_main()
    if argv[0] == "api":
        from .service import main as service_main
        return service_main(ROOT)
    rt = Runtime.get(ROOT)
    if argv[0] == "versions":
        print(json.dumps(rt.versions(), indent=2))
        return 0
    with open(argv[1], encoding="utf-8") as f:
        doc = json.load(f)
    if argv[0] == "lua":
        S.validate(doc["scenario"], rt.db)
        print(S.compile_lua(doc["scenario"], rt.db, rt.versions()), end="")
        return 0
    if argv[0] == "run":
        r = reproduce(ROOT, doc["scenario"], doc["actions"])
        if "--json" in argv:
            print(json.dumps(r, ensure_ascii=False, indent=1))
        else:
            print(render(r, rt.db))
        return 0 if r["status"] == "replayed" else 1
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
