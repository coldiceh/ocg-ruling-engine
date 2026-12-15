#!/usr/bin/env python3
"""Run every fixed ruling's acceptance cases against one engine build.

  python3 tools/verify_cases.py ENGINE [--jobs N] [--compare OTHER] [--json OUT]

ENGINE is a runtime directory made by build/runtime.py. Each acceptance row of fixed/catalog.json
(issues/<id>/evidence.json) names an "after" case that encodes the official answer; every one of them
must PASS on ENGINE, otherwise the exit status is 1 and the failing rows are listed.

--compare OTHER evaluates the same cases on a second build, usually the same upstream sources without
this repository's fixes. Issues whose every row PASSes there too are listed in two groups, as information
for a person, never a failure:
  still carried  ENGINE differs from OTHER in a file the issue's fix changes (issues/<id>/evidence.json
                 "files"): the upstream may have fixed that ruling itself, so the fix may be withdrawn
  not carried    every such file is the same in both builds: the upstream already has the change, this
                 repository carries nothing for the issue any more and there is nothing to withdraw

Needs no media files (GIF/MP4), so it runs on a checkout without them.
"""
import argparse
import json
import os
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def load_rows():
    rows = []
    for entry in json.loads((ROOT / "fixed" / "catalog.json").read_text("utf-8")):
        q = entry["id"]
        doc = json.loads((ROOT / "issues" / q / "evidence.json").read_text("utf-8"))
        if len(doc["rows"]) != entry["acceptance_rows"]:
            raise SystemExit(f"issues/{q}/evidence.json has {len(doc['rows'])} rows, catalog says {entry['acceptance_rows']}")
        for row in doc["rows"]:
            rows.append((q, row["after"]))
    return rows


_engine = None


def _init(engine):
    global _engine, _run_case
    _engine = engine
    sys.path.insert(0, str(ROOT / "tools" / "rulings"))
    import run_case
    _run_case = run_case


def _evaluate(item):
    q, name = item
    case = json.loads((ROOT / "issues" / q / "cases" / name).read_text("utf-8"))
    try:
        return q, name, _run_case.evaluate(case, _engine)["verdict"]
    except Exception as exc:  # a crash is a failure of that row, not of the whole run
        return q, name, f"ERROR {type(exc).__name__}: {exc}"


def evaluate_all(engine, rows, jobs):
    with ProcessPoolExecutor(max_workers=jobs, initializer=_init, initargs=(str(engine),)) as pool:
        return list(pool.map(_evaluate, rows, chunksize=32))


def fix_paths(q):
    """Where the files issue q's fix changes sit in a runtime directory (evidence.json "files")."""
    doc = json.loads((ROOT / "issues" / q / "evidence.json").read_text("utf-8"))
    return [("script/" if name.endswith(".lua") else "src/core/") + name for name in doc.get("files", [])]


def still_carried(paths, engine, other):
    """True when ENGINE differs from OTHER in one of these files, or that cannot be told (no file named,
    or a file missing from a build). Only then is there a fix of this repository left to withdraw."""
    if not paths:
        return True
    for rel in paths:
        a, b = Path(engine) / rel, Path(other) / rel
        if not (a.is_file() and b.is_file()) or a.read_bytes() != b.read_bytes():
            return True
    return False


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("engine", type=Path)
    ap.add_argument("--compare", type=Path, help="a second build, e.g. the upstream sources without the fixes")
    ap.add_argument("--jobs", type=int, default=min(4, os.cpu_count() or 1))
    ap.add_argument("--json", type=Path, help="write every verdict here")
    args = ap.parse_args()

    rows = load_rows()
    results = evaluate_all(args.engine.resolve(), rows, args.jobs)
    failed = [r for r in results if r[2] != "PASS"]
    report = {"engine": str(args.engine), "rows": len(results), "failed": [list(r) for r in failed]}
    print(f"{len(results) - len(failed)}/{len(results)} acceptance rows PASS on {args.engine}")
    for q, name, verdict in failed[:50]:
        print(f"  FAIL issues/{q}/cases/{name}: {verdict}")
    if len(failed) > 50:
        print(f"  ... and {len(failed) - 50} more")

    if args.compare:
        other = evaluate_all(args.compare.resolve(), rows, args.jobs)
        also = sorted({q for (q, _, v) in other if v == "PASS"}
                      - {q for (q, _, v) in other if v != "PASS"}, key=int)
        carried = [q for q in also if still_carried(fix_paths(q), args.engine.resolve(), args.compare.resolve())]
        dropped = [q for q in also if q not in carried]
        report["compare"] = {"engine": str(args.compare), "issues_passing_without_fixes": also,
                             "fix_still_carried": carried, "fix_not_carried": dropped}
        print(f"{len(also)} fixed issues also pass on {args.compare} (every row):")
        for title, group in ((f"still carry a change in {args.engine} (the fix may be withdrawn)", carried),
                             ("carry none any more (same files in both builds, nothing to withdraw)", dropped)):
            print(f"  {len(group)} {title}:")
            for q in group[:50]:
                print(f"    issues/{q}")

    if args.json:
        args.json.write_text(json.dumps(report, ensure_ascii=False, indent=1) + "\n", "utf-8")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
