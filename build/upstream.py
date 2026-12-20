#!/usr/bin/env python3
"""Follow MyCard upstream and carry this repository's fixes over (the daily upstream-sync workflow runs this).

  python3 build/upstream.py --work DIR [--write] [--verify] [--summary FILE]
  python3 build/upstream.py --work DIR --self-check

Pins come from build/sync.py: the core and script submodules of the MyCard client (mycard/ygopro master),
ygopro-database master, and MyCard's pre-release repository pre-release-database-cdb (master).

Profiles kept up to date:
  stable               stable base (core, scripts and zh-CN database at the pins) + the fixes
  prerelease           stable base + pre-release layer + the fixes; the deployed service runs this one
  prerelease-original  stable base + pre-release layer, without the fixes (only to compare against)
The pre-release layer holds the pre-release repository's scripts and its root .cdb and .conf files;
build/runtime.py merges the databases and string files the way MyCard's client does (build/layers.py).
MyCard's pre-release server also loads ygopro-scripts-888, its experimental branch. It is left out: it
rewrites shared procedures the fixes change (2026-12: FusionSpell, the Shaddoll fusion procedure moved out of
procedure.lua) and changes hundreds of official cards relative to the ladder. The summary flags possible
missing dependencies for review. Effect resolution is checked separately by the replay tests.

Carrying the fixes: the fixes are every file where the current stable profile differs from its base, plus the
cards.cdb cells it changes (written as db/patch.json, applied at build time). On new sources a file the
upstream left alone keeps the fixed copy; a file the upstream changed gets the fix merged into the new upstream
copy (git merge-file). If that merge conflicts the fixed copy is kept, so that upstream change is not taken;
the summary lists every such file with the issues that fixed it.

  --write       write build/vendor archives, build/profiles/{stable,prerelease,prerelease-original},
                build/profiles/base-pins.json, build/versions.json and fixed/current
  --verify      after --write: build the profiles, run tests/ and tools/verify_cases.py, add the results to
                the summary and write DIR/status.json ({"changed", "ok", "conflicts"})
  --self-check  rebuild the stable base from the current pins and compare it with the vendored one
Exit status 0 when it ran to the end (failed checks are reported in the summary and status.json), else 1.
"""
import argparse
import re
import gzip
import hashlib
import io
import json
import os
import shutil
import sqlite3
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(HERE))
import layers   # noqa: E402
import runtime  # noqa: E402
import sync     # noqa: E402

VENDOR, PROFILES = HERE / "vendor", HERE / "profiles"
STABLE_KEYS, PRE_KEYS = ("core", "scripts", "database"), ("prerelease",)
PRE_SOURCES = {
    "prerelease": {"repository": "https://code.moenext.com/mycard/pre-release-database-cdb", "branch": "master",
                   "commit": "", "date": ""},
}
DB = "db/cards.cdb"
# tables the core defines (ygopro-core scriptlib); a pre-release script may use these
KNOWN_TABLES = {"Card", "Duel", "Effect", "Group", "Debug", "Auxiliary", "math", "string", "table", "bit", "os", "io"}
LABEL = {"stable": "正式服（stable）", "prerelease": "带先行卡（prerelease，线上用）"}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_json(path):
    return json.loads(Path(path).read_text("utf-8"))


def write_json(path, obj, indent=2):
    Path(path).write_text(json.dumps(obj, ensure_ascii=False, indent=indent) + "\n", "utf-8")


# ---------------------------------------------------------------- sources

def root_files(path, keep):
    out = {}
    for p in sorted(Path(path).iterdir()):
        if p.is_file() and keep(p.name):
            out[p.name] = p.read_bytes()
    return out


def stable_base(fx, pins):
    """{path: bytes} of the stable base: src/core (LICENSE, *.h, *.cpp), script/ (every root file of the
    scripts repository but dotfiles) and db/ (zh-CN cards.cdb, strings.conf), as the vendored base holds them."""
    files = {}
    core = fx.files(pins["core"]["repository"], pins["core"]["commit"], ["/*"])
    for name, data in root_files(core, lambda n: n == "LICENSE" or n.endswith((".h", ".cpp"))).items():
        files["src/core/" + name] = data
    scripts = fx.files(pins["scripts"]["repository"], pins["scripts"]["commit"], ["/*"])
    for name, data in root_files(scripts, lambda n: not n.startswith(".")).items():
        files["script/" + name] = data
    tree = subprocess.run(["git", "-C", scripts, "rev-parse", "HEAD^{tree}"], check=True,
                          capture_output=True, text=True).stdout.strip()
    db = fx.files(pins["database"]["repository"], pins["database"]["commit"], ["/" + f for f in sync.DB_FILES])
    for rel, name in zip(sync.DB_FILES, ("cards.cdb", "strings.conf")):
        data = (Path(db) / rel).read_bytes()
        want = (pins["database"].get("sha256") or {}).get(rel)
        if want and sha(data) != want:
            raise SystemExit(f"{rel} at {pins['database']['commit']}: sha256 differs from build/versions.json")
        files["db/" + name] = data
    return files, tree, scripts


def prerelease_layer(fx, pins):
    """{path: bytes} of the pre-release layer: script/ = the pre-release repository's scripts, db/prerelease/ =
    its root .cdb and .conf files, and db/prerelease/layers.json naming the scripts (pool.json)."""
    pre = pins["prerelease"]
    dir_pre = Path(fx.files(pre["repository"], pre["commit"], ["/*.cdb", "/*.conf", "/script/"]))
    files, names = {}, []
    if (dir_pre / "script").is_dir():
        for p in sorted((dir_pre / "script").iterdir()):
            if p.is_file():
                files["script/" + p.name] = p.read_bytes()
                names.append(p.name)
    for name, data in root_files(dir_pre, lambda n: n.endswith((".cdb", ".conf"))).items():
        files[f"{runtime.PRE_DIR}/{name}"] = data
    files[f"{runtime.PRE_DIR}/layers.json"] = (json.dumps(
        {"888": [], "prerelease": names, "scripts_888_not_copied": []}, ensure_ascii=False, indent=1) + "\n").encode()
    return files


def pre_card_names(pre):
    """{code: name} from the pre-release databases of the layer."""
    out = {}
    with tempfile.TemporaryDirectory() as d:
        for path, data in sorted(pre.items()):
            if path.startswith(runtime.PRE_DIR + "/") and path.endswith(".cdb"):
                f = Path(d) / path.rsplit("/", 1)[1]
                f.write_bytes(data)
                for code, row in layers.read_rows(str(f))[1].items():
                    out.setdefault(code, row[1])
    return out


# Lua long strings and comments have matching bracket levels, e.g. [=[ ... ]=].
# Remove literals and comments before looking for block boundaries or calls.
LUA_NONCODE = re.compile(
    r"""(?:--)?\[(=*)\[.*?\]\1\]|--[^\r\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'""", re.S)


def unguarded_table_calls(text):
    """Ignore calls to T only inside the positive branch of a simple 'if T then' guard.
    Keep compound conditions as candidates. Every nested block has its own stack entry.
    """
    tokens = re.findall(r"\w+|\S", text)
    guards = []
    for i, word in enumerate(tokens):
        if word in ("end", "until", "else", "elseif") and guards:
            guards.pop()
        if word in ("if", "elseif", "else", "function", "do", "repeat"):
            guarded = word in ("if", "elseif") and i + 2 < len(tokens) and tokens[i + 2] == "then"
            guards.append(tokens[i + 1] if guarded else None)
        elif (word[0].isupper() and word not in guards and i + 3 < len(tokens)
              and tokens[i + 1] == "." and tokens[i + 2].isidentifier() and tokens[i + 3] == "("):
            yield word


def missing_globals(target, names):
    """Pre-release scripts that call a global table or aux function the composed scripts do not define
    (usually one only MyCard's 888 branch has). Lexical, for the summary only."""
    defined, tables = set(), set()
    for lib in ("utility.lua", "procedure.lua", "constant.lua"):
        text = LUA_NONCODE.sub(" ", target.get("script/" + lib, b"").decode("utf-8", "replace"))
        defined |= set(re.findall(r"function\s+(?:Auxiliary|aux)\.(\w+)", text))
        defined |= set(re.findall(r"(?:Auxiliary|aux)\.(\w+)\s*=", text))
        tables |= set(re.findall(r"^(\w+)\s*=\s*\{", text, re.M))
    out = {}
    for name in names:
        text = LUA_NONCODE.sub(" ", target.get("script/" + name, b"").decode("utf-8", "replace"))
        local = set(re.findall(r"(?:Auxiliary|aux)\.(\w+)\s*=", text)) | set(re.findall(r"function\s+(?:Auxiliary|aux)\.(\w+)", text))
        used = {m for m in re.findall(r"(?:Auxiliary|aux)\.(\w+)\s*\(", text)} - defined - local
        used |= set(unguarded_table_calls(text)) - tables - KNOWN_TABLES
        if used:
            out[name] = sorted(used)
    return out


def dependency_section(needs, names):
    if not needs:
        return []
    lines = ["", "### 待核对的先行卡脚本依赖", "",
             "静态检查在公共脚本中未找到下列定义。是否影响效果发动或结算，需用对应局面复现。"]
    for name, used in needs.items():
        code = int(name[1:-4]) if name.startswith("c") and name[1:-4].isdigit() else None
        lines.append(f"- 「{names.get(code, '?')}」（`{name}`）：{'、'.join(used)}")
    return lines


# ---------------------------------------------------------------- carrying the fixes

def cdb_cells(data):
    with tempfile.TemporaryDirectory() as d:
        p = Path(d) / "x.cdb"
        p.write_bytes(data)
        conn = sqlite3.connect(str(p))
        try:
            out = {}
            for table in ("datas", "texts"):
                cols = [r[1] for r in conn.execute(f"pragma table_info({table})")]
                out[table] = {r[0]: dict(zip(cols, r)) for r in conn.execute(f"select * from {table}")}
            return out
        finally:
            conn.close()


def cell_patch(base_db, fixed_db):
    """{table: {"<id>": {column: value}}} for the cells the fixed database changes."""
    a, b = cdb_cells(base_db), cdb_cells(fixed_db)
    patch = {}
    for table in ("datas", "texts"):
        if set(a[table]) != set(b[table]):
            raise SystemExit(f"the fixes add or remove {table} rows; only cell changes can be carried over")
        for code in sorted(a[table]):
            diff = {c: v for c, v in b[table][code].items() if a[table][code][c] != v}
            if diff:
                patch.setdefault(table, {})[str(code)] = diff
    return patch


def composed_db(files):
    """cards.cdb as build/runtime.py composes it from these files (pre-release merge, no patch)."""
    pre = {k: v for k, v in files.items() if k.startswith(runtime.PRE_DIR + "/")}
    if not pre:
        return files[DB]
    with tempfile.TemporaryDirectory() as d:
        d = Path(d)
        (d / "base.cdb").write_bytes(files[DB])
        (d / "pre").mkdir()
        for k, v in pre.items():
            (d / "pre" / k.rsplit("/", 1)[1]).write_bytes(v)
        layers.build_db(str(d / "base.cdb"), str(d / "pre"), str(d / "out.cdb"))
        return (d / "out.cdb").read_bytes()


def merge3(ours, base, theirs):
    """git merge-file: the merged bytes, or None on a conflict."""
    with tempfile.TemporaryDirectory() as d:
        for name, data in (("ours", ours), ("base", base), ("theirs", theirs)):
            (Path(d) / name).write_bytes(data)
        p = subprocess.run(["git", "merge-file", "-p", "ours", "base", "theirs"], cwd=d, capture_output=True)
        if p.returncode < 0:
            raise SystemExit(f"git merge-file failed: {p.stderr.decode(errors='replace')}")
        return p.stdout if p.returncode == 0 else None


class Fixes:
    """What the current stable profile changes relative to its base."""

    def __init__(self):
        cfg, _, self.fixed = runtime.load_profile("stable")
        archives = read_json(PROFILES / "archives.json")
        spec = archives[cfg["layers"][0]]
        self.base_layer = cfg["layers"][0]
        self.base = dict(runtime.checked_tar(VENDOR / spec["file"], spec["sha256"]))
        self.patch = cell_patch(self.base[DB], self.fixed[DB])
        if runtime.DB_PATCH in self.fixed:
            for table, rows in json.loads(self.fixed[runtime.DB_PATCH]).items():
                for code, cells in rows.items():
                    self.patch.setdefault(table, {}).setdefault(code, {}).update(cells)
        self.paths = sorted(p for p, data in self.fixed.items()
                            if p not in (DB, runtime.DB_PATCH) and data != self.base.get(p))
        self.deleted = sorted(p for p in self.base if p not in self.fixed)
        if self.deleted:
            raise SystemExit(f"the stable profile removes base files {self.deleted[:5]}; carrying removals is not supported")

    def carry(self, target):
        """(fix layer files, report) for a new composition `target` ({path: bytes})."""
        out, report = {}, {"kept": [], "same": [], "merged": [], "conflict": [], "cells": [], "cell_conflicts": []}
        for p in self.paths:
            ours, base, theirs = self.fixed[p], self.base.get(p), target.get(p)
            if theirs == base:
                out[p] = ours
                report["kept"].append(p)
            elif theirs == ours:
                out[p] = ours
                report["same"].append(p)
            elif base is None or theirs is None:
                out[p] = ours
                report["conflict"].append([p, "上游删除了这个文件" if theirs is None else "上游新增了同名文件"])
            else:
                merged = merge3(ours, base, theirs)
                if merged is None:
                    out[p] = ours
                    report["conflict"].append([p, "合并冲突，保留修复版，未取上游改动"])
                else:
                    out[p] = merged
                    report["merged"].append(p)
        if self.patch:
            old, new = cdb_cells(self.base[DB]), cdb_cells(composed_db(target))
            patch = {}
            for table, rows in self.patch.items():
                for code, cells in rows.items():
                    for col, value in cells.items():
                        cell = f"{table}.{col} of {code}"
                        row = new[table].get(int(code))
                        if row is None:
                            report["cell_conflicts"].append([cell, "上游没有这一行了，补丁没打上"])
                            continue
                        if row[col] not in (old[table][int(code)][col], value):
                            report["cell_conflicts"].append([cell, "上游改了同一格，保留修复版"])
                        patch.setdefault(table, {}).setdefault(code, {})[col] = value
                        report["cells"].append(cell)
            if patch:
                out[runtime.DB_PATCH] = (json.dumps(patch, ensure_ascii=False, indent=1, sort_keys=True) + "\n").encode()
        return out, report


# ---------------------------------------------------------------- writing

def tar_bytes(files):
    buf = io.BytesIO()
    with gzip.GzipFile(filename="", mode="wb", fileobj=buf, mtime=0, compresslevel=9) as gz:
        with tarfile.open(fileobj=gz, mode="w", format=tarfile.PAX_FORMAT) as tar:
            for path in sorted(files):
                info = tarfile.TarInfo(path)
                info.size, info.mtime, info.mode = len(files[path]), 0, 0o644
                tar.addfile(info, io.BytesIO(files[path]))
    return buf.getvalue()


def add_archive(archives, prefix, files):
    data = tar_bytes(files)
    name = f"{prefix}-{sha(data)[:8]}"
    if name not in archives:
        (VENDOR / f"{name}.tar.gz").write_bytes(data)
        archives[name] = {"file": f"{name}.tar.gz", "sha256": sha(data), "files": len(files)}
    return name


def profile_json(layer_files, layer_names, **extra):
    files = {}
    for f in layer_files:
        files.update(f)
    digest, count = runtime.source_digest(files)
    return {"layers": layer_names, "remove": [], **extra, "source_digest": digest, "files": count}


def write_mirror(base, built):
    """fixed/current: the stable scripts and core files the fixes change (tools/verify_release.py)."""
    target = ROOT / "fixed" / "current"
    if target.exists():
        shutil.rmtree(target)
    for name, data in sorted(built.items()):
        if data == base.get(name):
            continue
        if name.startswith("script/") and name.endswith(".lua"):
            rel = name
        elif name.startswith("src/core/") and name.endswith((".h", ".cpp")):
            rel = name[len("src/"):]
        else:
            continue
        (target / rel).parent.mkdir(parents=True, exist_ok=True)
        (target / rel).write_bytes(data)


# ---------------------------------------------------------------- report

def sources_section(old, new, fx):
    lines = ["定时工作流 `upstream-sync`（`build/upstream.py`）发现萌卡上游有更新，按萌卡先行服的组合重新生成了源码包，"
             "并把本仓库的修复延续到新版本上。合并到 main 后自动测试、自动部署。", "",
             "| 来源 | 原版本 | 新版本 |", "|---|---|---|"]
    for key in [k for k in sync.LABEL if k in new]:
        a, b = (old.get(key) or {}).get("commit", ""), new[key]["commit"]
        if a == b:
            lines.append(f"| {sync.LABEL[key]} | `{a[:7]}` | 未变 |")
        elif not a:
            lines.append(f"| {sync.LABEL[key]} | （以前没带） | `{b[:7]}`（{new[key]['date']}） |")
        else:
            branch = f"（{new[key]['branch']}）" if key == "scripts_888" else ""
            lines.append(f"| {sync.LABEL[key]} | `{a[:7]}`（{old[key]['date']}） | [`{b[:7]}`]"
                         f"({sync.compare_link(new[key]['repository'], a, b)})（{new[key]['date']}）{branch} |")
    lines += ["", "### 卡片"]
    for key, read in (("prerelease", sync.prerelease_cards), ("database", sync.database_cards)):
        a_commit, b_commit = (old.get(key) or {}).get("commit", ""), new[key]["commit"]
        if a_commit == b_commit:
            continue
        repo = new[key]["repository"]
        b = read(fx, repo, b_commit)
        a = read(fx, repo, a_commit) if a_commit else {}
        added = {c: n for c, n in b.items() if c not in a}
        removed = {c: n for c, n in a.items() if c not in b}
        renamed = {c: f"{a[c]} → {n}" for c, n in b.items() if c in a and a[c] != n}
        what = "先行卡" if key == "prerelease" else "萌卡卡库"
        lines.append(f"- {what}：{len(a)} → {len(b)} 张")
        if added:
            lines.append(f"  - 新增：{sync.card_list(added, 40)}")
        if removed:
            lines.append(f"  - 移除：{sync.card_list(removed)}" + ("（先行卡移除多为已转正）" if key == "prerelease" else ""))
        if renamed:
            lines.append(f"  - 改名：{sync.card_list(renamed)}")
    if lines[-1] == "### 卡片":
        lines.append("- 卡片没变（只有脚本或内核更新）。")
    return lines


def issues_by_file():
    out = {}
    for diff in sorted((ROOT / "issues").glob("*/fix.diff")):
        for line in diff.read_text("utf-8", errors="replace").splitlines():
            if line.startswith("+++ "):
                name = line[4:].strip().split("\t")[0].rsplit("/", 1)[-1]
                key = ("script/" if name.endswith(".lua") else "src/core/") + name
                out.setdefault(key, set()).add(diff.parent.name)
    return {k: sorted(v, key=int) for k, v in out.items()}


def describe(path, owners):
    name = path.rsplit("/", 1)[-1]
    qs = owners.get(path, [])
    return f"`{name}`" + (f"（问答 {'、'.join(qs[:6])}{' 等' if len(qs) > 6 else ''}）" if qs else "")


def carry_section(reports, owners):
    lines = ["", "### 修复的延续", "",
             "| 配置 | 上游没动，照用修复版 | 上游已有相同改动 | 修复合进上游新版 | 冲突（保留修复版，没取上游改动） |",
             "|---|---|---|---|---|"]
    for prof, r in reports.items():
        lines.append(f"| {LABEL[prof]} | {len(r['kept'])} | {len(r['same'])} | {len(r['merged'])} | {len(r['conflict'])} |")
    for prof, r in reports.items():
        if r["merged"]:
            lines.append(f"- {LABEL[prof]}合进上游新版（要靠验收局面确认）：" + "、".join(describe(p, owners) for p in r["merged"][:40]))
        if r["conflict"]:
            lines.append(f"- **{LABEL[prof]}冲突**：" + "；".join(f"{describe(p, owners)} {why}" for p, why in r["conflict"]))
        if r["cell_conflicts"]:
            lines.append(f"- **{LABEL[prof]}卡库补丁**：" + "；".join(f"{c} {why}" for c, why in r["cell_conflicts"]))
    return lines


# ---------------------------------------------------------------- verification

def run_quiet(cmd, env=None):
    p = subprocess.run(cmd, cwd=ROOT, env={**os.environ, **(env or {})}, capture_output=True, text=True)
    return p.returncode, (p.stdout + p.stderr)


def verify(work, profiles):
    results, ok = [], True
    builds = {}
    for prof in profiles:
        out = work / "build" / prof
        if out.exists():
            shutil.rmtree(out)
        code, log = run_quiet([sys.executable, str(HERE / "runtime.py"), str(out), "--profile", prof])
        if code:
            results.append(f"- **{prof} 构建失败**：`{log.strip().splitlines()[-1] if log.strip() else code}`")
            ok = False
            continue
        builds[prof] = out
    if "prerelease" in builds:
        code, log = run_quiet([sys.executable, "-m", "unittest", "discover", "-s", "tests", "-t", "."],
                              {"OCG_REPRO_ROOT": str(builds["prerelease"])})
        tail = [l for l in log.splitlines() if l.startswith(("Ran ", "OK", "FAILED"))]
        results.append(f"- 测试（带先行卡构建）：{' '.join(tail[-2:]) if tail else code}" + ("" if code == 0 else " **未通过**"))
        if code:
            ok = False
            results += ["  ```", *[f"  {l}" for l in log.strip().splitlines()[-25:]], "  ```"]
    for prof in ("prerelease", "stable"):
        if prof not in builds:
            continue
        cmd = [sys.executable, "tools/verify_cases.py", str(builds[prof]), "--json", str(work / f"cases-{prof}.json")]
        if prof == "prerelease" and "prerelease-original" in builds:
            cmd += ["--compare", str(builds["prerelease-original"])]
        code, log = run_quiet(cmd)
        report = read_json(work / f"cases-{prof}.json") if (work / f"cases-{prof}.json").exists() else {}
        failed = report.get("failed", [])
        results.append(f"- 修复验收局面（{LABEL[prof]}）：{report.get('rows', 0) - len(failed)}/{report.get('rows', 0)} 条和官方答案一致"
                       + ("" if not failed and not code else " **有不一致**"))
        if failed or code:
            ok = False
            results += [f"  - 问答 {q} `{name}`：{verdict}" for q, name, verdict in failed[:30]]
        compare = report.get("compare") or {}
        carried, dropped = compare.get("fix_still_carried"), compare.get("fix_not_carried")
        if carried is not None:
            results.append(f"- 本仓库还带着改动、但不带修复的新版本上也已经和官方一致的题（上游可能自己修了，可以考虑撤掉修复）：{len(carried)} 道"
                           + (f"：{'、'.join(carried[:40])}" if carried else ""))
        if dropped:
            results.append(f"- 上游已经带了同样的改动、本仓库不再带修复的题（没有可撤的，验收局面照常跑）：{len(dropped)} 道"
                           + f"：{'、'.join(dropped[:40])}")
    return ok, results


# ---------------------------------------------------------------- main

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--work", type=Path, required=True)
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--verify", action="store_true")
    ap.add_argument("--summary", type=Path)
    ap.add_argument("--self-check", action="store_true")
    a = ap.parse_args()
    work = a.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    (work / "fetch").mkdir(exist_ok=True)
    fx = sync.Fetcher(str(work / "fetch"))

    versions = read_json(HERE / "versions.json")
    fixes = Fixes()
    if a.self_check:
        files, _, _ = stable_base(fx, versions)
        diff = sorted(set(files) ^ set(fixes.base) | {p for p in files if p in fixes.base and files[p] != fixes.base[p]})
        print(json.dumps({"files": len(files), "vendored": len(fixes.base), "differ": diff[:20], "n_differ": len(diff)}))
        return 0 if not diff else 1

    current = json.loads(json.dumps(versions))
    for key, spec in PRE_SOURCES.items():
        current.setdefault(key, dict(spec))
    new = sync.latest(current, fx)
    changed = [k for k in STABLE_KEYS + PRE_KEYS if new[k]["commit"] != current[k]["commit"]]
    has_pre = (PROFILES / "prerelease" / "profile.json").is_file()
    status = {"changed": changed, "ok": True, "conflicts": 0}
    if not changed and has_pre:
        print("up to date")
        write_json(work / "status.json", status)
        return 0
    print("changed:", ", ".join(changed) or "(first pre-release profile)")

    stable_changed = any(k in changed for k in STABLE_KEYS)
    archives = read_json(PROFILES / "archives.json")
    if stable_changed:
        base, tree, _ = stable_base(fx, new)
    else:
        base, tree = fixes.base, read_json(PROFILES / "stable" / "profile.json").get("base_scripts_tree", "")
    pre = prerelease_layer(fx, new)
    pre_target = {**base, **pre}

    reports = {}
    if stable_changed:
        stable_fix, reports["stable"] = fixes.carry(base)
    pre_fix, reports["prerelease"] = fixes.carry(pre_target)
    pre_names = json.loads(pre[f"{runtime.PRE_DIR}/layers.json"])["prerelease"]
    needs = missing_globals({**pre_target, **pre_fix}, pre_names)
    status["conflicts"] = sum(len(r["conflict"]) + len(r["cell_conflicts"]) for r in reports.values())

    owners = issues_by_file()
    lines = sources_section(current, new, fx)
    lines += carry_section(reports, owners)
    if needs:
        lines += dependency_section(needs, pre_card_names(pre))

    if a.write:
        base_name = fixes.base_layer
        if stable_changed:
            base_name = add_archive(archives, f"stable-base-{new['core']['commit'][:7]}-{new['scripts']['commit'][:7]}-{new['database']['commit'][:7]}", base)
            fix_name = add_archive(archives, "fixes-stable", stable_fix)
            stable_cfg = profile_json([base, stable_fix], [base_name, fix_name], base_scripts_tree=tree)
            write_json(PROFILES / "stable" / "profile.json", stable_cfg)
            built = {**base, **stable_fix}
            built.pop(runtime.DB_PATCH, None)
            write_mirror(base, built)
            write_json(PROFILES / "base-pins.json", {**{k: new[k]["commit"] for k in STABLE_KEYS}, "lua_sha256": new["lua"]["sha256"]})
        pre_name = add_archive(archives, f"prerelease-{new['prerelease']['commit'][:7]}", pre)
        pre_fix_name = add_archive(archives, "fixes-prerelease", pre_fix)
        pins = {k: new[k]["commit"] for k in PRE_KEYS}
        for prof, parts, names in (("prerelease", [base, pre, pre_fix], [base_name, pre_name, pre_fix_name]),
                                   ("prerelease-original", [base, pre], [base_name, pre_name])):
            (PROFILES / prof).mkdir(exist_ok=True)
            write_json(PROFILES / prof / "profile.json", profile_json(parts, names, pins=pins))
        write_json(PROFILES / "archives.json", archives)
        write_json(HERE / "versions.json", new)
        print("written:", base_name, pre_name, pre_fix_name)

    if a.verify:
        if not a.write:
            raise SystemExit("--verify needs --write")
        ok, results = verify(work, ["prerelease", "prerelease-original"] + (["stable"] if stable_changed else []))
        status["ok"] = ok
        lines += ["", "### 验收", ""] + results
    write_json(work / "status.json", status)
    if a.summary:
        a.summary.write_text("\n".join(lines) + "\n", "utf-8")
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    sys.exit(main())
