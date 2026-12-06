#!/usr/bin/env python3
"""Assemble the engine's card pool from MyCard's stable, 888 and pre-release ("超先行") sources.

MyCard runs its pre-release cards on the stable core with ygopro-scripts-888 and the files of
mycard/pre-release-database-cdb (that repository's README, "超先行端口 888"). This reproduces how its
CI packs them (.gitlab-ci.yml at the pinned commit) and how the client loads the pack
(mycard/ygopro gframe at client commit 0d76e26):

  script/    stable mycard/ygopro-scripts
             + 888: .lua files ygopro-scripts-888 added or changed relative to stable, unless the file's
               last commit in 888 is older than in stable (CI job add_script_diff; `git diff` with its
               default rename detection, so renamed files are not copied)
             + pre-release script/* (a pre-release file wins over the 888 copy)
             The client reads card scripts from the pack before script/ (DataManager::ScriptReaderEx).
  cards.cdb  stable mycard/ygopro-database zh-CN cards.cdb
             + test-release: the root .cdb files except test-update*.cdb and script-fix*.cdb, in `ls`
               order, the first file wins (CI job merge_databases)
             + test-update: test-update.cdb, then the other test-update*.cdb in `ls` order, first wins
             A later database replaces an earlier row (DataManager::ReadDB).
  strings    stable strings.conf + the pre-release root .conf files: !system and !victory keep the first
             value, !counter and !setname take the last (DataManager::ReadStringConfLine).

The 888 and pre-release layers are optional: without --scripts-888 (and its --history, --stable-commit,
--commit-888) or --prerelease the pool is the stable one, which is what MyCard's ladder runs.

Also writes pool.json: which script files came from 888 or the pre-release repo, which card rows came
from the pre-release databases, and "twins" (an official card with no script whose card of the same
name in the pre-release databases has one, i.e. a released card MyCard has not converted yet).

  python3 build/layers.py --out OUT --stable-scripts DIR --database DIR
      [--scripts-888 DIR --history GIT_DIR --stable-commit SHA --commit-888 SHA] [--prerelease DIR]
"""
import argparse
import hashlib
import json
import os
import re
import shutil
import sqlite3
import subprocess
from concurrent.futures import ThreadPoolExecutor

PRERELEASE_MIN_CODE = 100_000_000   # generate-pre-release-code2name.ts MIN_PRE_RELEASE_CODE
CARD_ARTWORK_VERSIONS_OFFSET = 20    # ygopro-core common.h
TYPE_TOKEN = 0x4000
DATAS = ["id", "ot", "alias", "setcode", "type", "atk", "def", "level", "race", "attribute", "category"]
TEXTS = ["id", "name", "desc"] + [f"str{i}" for i in range(1, 17)]
RELEASE_EXCLUDE = (re.compile(r"test-update.*\.cdb$"), re.compile(r"script-fix.*\.cdb$"))  # sed patterns
STRING_KIND = re.compile(r"^!(system|victory|counter|setname) +(\S+)")


def git(repo, *args):
    return subprocess.run(["git", "-C", repo, *args], check=True, capture_output=True, text=True).stdout


def ls_sorted(names):
    """`ls -1` order in the CI container (byte order)."""
    return sorted(names, key=lambda s: s.encode("utf-8"))


def select_888(history, stable, commit_888):
    """add_script_diff: (copied, kept_stable) .lua paths."""
    diff = lambda flt: git(history, "diff", "--name-only", "-M", f"--diff-filter={flt}", stable, commit_888,
                           "--", "*.lua").split("\n")
    added = [p for p in diff("A") if p]
    modified = [p for p in diff("M") if p]

    def newer_or_unknown(path):
        t888 = git(history, "log", "-1", "--format=%ct", commit_888, "--", path).strip()
        tst = git(history, "log", "-1", "--format=%ct", stable, "--", path).strip()
        return not (t888 and tst and int(t888) < int(tst))

    with ThreadPoolExecutor(8) as ex:
        keep = list(ex.map(newer_or_unknown, modified))
    copied = added + [p for p, k in zip(modified, keep) if k]
    return copied, [p for p, k in zip(modified, keep) if not k]


def assemble_scripts(out, stable_dir, dir_888, copied_888, pre_dir):
    if os.path.exists(out):
        shutil.rmtree(out)
    shutil.copytree(stable_dir, out, ignore=shutil.ignore_patterns(".git"))
    pre_script = os.path.join(pre_dir, "script") if pre_dir else ""
    pre_files = ls_sorted(f for f in (os.listdir(pre_script) if os.path.isdir(pre_script) else [])
                          if os.path.isfile(os.path.join(pre_script, f)))
    layer = {}
    for path in copied_888:
        if pre_script and os.path.isfile(os.path.join(pre_script, path)):   # copy_out: the pre-release file exists
            continue
        name = os.path.basename(path)                         # cp "$1" ../script/
        shutil.copyfile(os.path.join(dir_888, path), os.path.join(out, name))
        layer[name] = "888"
    for name in pre_files:
        shutil.copyfile(os.path.join(pre_script, name), os.path.join(out, name))
        layer[name] = "prerelease"
    return layer


def read_rows(path):
    conn = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    try:
        cols = {t: [r[1] for r in conn.execute(f"pragma table_info({t})")] for t in ("datas", "texts")}
        if cols["datas"] != DATAS or cols["texts"] != TEXTS:
            raise SystemExit(f"{path}: unexpected columns {cols}")
        datas = {r[0]: r for r in conn.execute(f"select {','.join(DATAS)} from datas")}
        texts = {r[0]: r for r in conn.execute(f"select {','.join(TEXTS)} from texts")}
    finally:
        conn.close()
    return datas, texts


def first_wins(paths):
    datas, texts = {}, {}
    for p in paths:
        d, t = read_rows(p)
        for k, v in d.items():
            datas.setdefault(k, v)
        for k, v in t.items():
            texts.setdefault(k, v)
    return datas, texts


def prerelease_groups(pre_dir):
    if not pre_dir:
        return [], []
    cdbs = ls_sorted(f for f in os.listdir(pre_dir) if f.endswith(".cdb") and os.path.isfile(os.path.join(pre_dir, f)))
    release = [f for f in cdbs if not any(rx.search(f) for rx in RELEASE_EXCLUDE)]
    update = [f for f in cdbs if f.startswith("test-update")]
    if "test-update.cdb" in update:   # merged into test-update.cdb itself: its own rows stay
        update = ["test-update.cdb"] + [f for f in update if f != "test-update.cdb"]
    return release, update


def build_db(base, pre_dir, out):
    release, update = prerelease_groups(pre_dir)
    layers = [("prerelease", first_wins([os.path.join(pre_dir, f) for f in release])),
              ("prerelease_update", first_wins([os.path.join(pre_dir, f) for f in update]))]
    os.makedirs(os.path.dirname(out), exist_ok=True)
    shutil.copyfile(base, out)
    origin = {}
    conn = sqlite3.connect(out)
    try:
        for name, (datas, texts) in layers:
            conn.executemany(f"insert or replace into datas ({','.join(DATAS)}) values ({','.join('?' * len(DATAS))})",
                             datas.values())
            conn.executemany(f"insert or replace into texts ({','.join(TEXTS)}) values ({','.join('?' * len(TEXTS))})",
                             texts.values())
            for code in datas:
                origin[code] = name
        conn.commit()
        conn.execute("vacuum")
    finally:
        conn.close()
    return origin, {"release": release, "update": update}


def string_key(line):
    """(kind, value) as the client parses it: !system %u, the other kinds %x."""
    m = STRING_KIND.match(line)
    if not m:
        return None
    try:
        return m.group(1), int(m.group(2), 10 if m.group(1) == "system" else 16)
    except ValueError:
        return None


def merge_strings(base, overlays, out):
    with open(base, encoding="utf-8-sig") as f:
        text = f.read()
    first = {k for k in map(string_key, text.splitlines()) if k and k[0] in ("system", "victory")}
    lines = [text.rstrip("\n")]
    for path in overlays:
        with open(path, encoding="utf-8-sig") as f:
            for line in f.read().splitlines():
                key = string_key(line)
                if key is None:
                    continue
                if key[0] in ("system", "victory"):
                    if key in first:   # emplace: the first value stays
                        continue
                    first.add(key)
                lines.append(line)
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")


def script_code(code, alias, ctype):
    """The script the core loads for this row: data.get_original_code() after the client's alias rule."""
    alternative = alias and alias < code + CARD_ARTWORK_VERSIONS_OFFSET and code < alias + CARD_ARTWORK_VERSIONS_OFFSET
    if code != 5405695 and alias and ((ctype & TYPE_TOKEN) or alternative):
        return alias
    return code


def find_twins(db_path, origin, script_dir):
    conn = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
    rows = conn.execute("select d.id, d.alias, d.type, t.name from datas d join texts t on t.id = d.id").fetchall()
    conn.close()
    has = lambda code, alias, ctype: os.path.isfile(os.path.join(script_dir, f"c{script_code(code, alias, ctype)}.lua"))
    pre_by_name = {}
    for code, alias, ctype, name in rows:
        if origin.get(code) == "prerelease" and code >= PRERELEASE_MIN_CODE and not alias \
                and not (ctype & TYPE_TOKEN) and has(code, alias, ctype):
            pre_by_name.setdefault(name, []).append(code)
    twins, ambiguous = {}, {}
    for code, alias, ctype, name in rows:
        if code >= PRERELEASE_MIN_CODE or origin.get(code) == "prerelease" or (ctype & TYPE_TOKEN) \
                or has(code, alias, ctype):
            continue
        cands = pre_by_name.get(name, [])
        if len(cands) == 1:
            twins[code] = cands[0]
        elif cands:
            ambiguous[code] = cands
    return twins, ambiguous


def dir_digest(path):
    h = hashlib.sha256()
    for name in sorted(os.listdir(path)):
        p = os.path.join(path, name)
        if os.path.isfile(p):
            with open(p, "rb") as f:
                h.update(name.encode() + b"\0" + hashlib.sha256(f.read()).digest())
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    for name in ("out", "stable-scripts", "database"):
        ap.add_argument("--" + name, required=True)
    for name in ("scripts-888", "history", "stable-commit", "commit-888", "prerelease"):
        ap.add_argument("--" + name)
    a = ap.parse_args()
    layer_888 = [a.scripts_888, a.history, a.stable_commit, a.commit_888]
    if any(layer_888) and not all(layer_888):
        ap.error("the 888 layer needs --scripts-888, --history, --stable-commit and --commit-888")
    copied, kept = select_888(a.history, a.stable_commit, a.commit_888) if all(layer_888) else ([], [])
    script_dir = os.path.join(a.out, "script")
    script_layer = assemble_scripts(script_dir, a.stable_scripts, a.scripts_888, copied, a.prerelease)
    zh = os.path.join(a.database, "locales", "zh-CN")
    db_out = os.path.join(a.out, "db", "cards.cdb")
    origin, groups = build_db(os.path.join(zh, "cards.cdb"), a.prerelease, db_out)
    overlays = [os.path.join(a.prerelease, f) for f in ls_sorted(os.listdir(a.prerelease))
                if f.endswith(".conf") and os.path.isfile(os.path.join(a.prerelease, f))] if a.prerelease else []
    merge_strings(os.path.join(zh, "strings.conf"), overlays, os.path.join(a.out, "db", "strings.conf"))
    twins, ambiguous = find_twins(db_out, origin, script_dir)
    by_layer = lambda d, v: sorted(k for k, x in d.items() if x == v)
    pool = {
        "schema": "ocg-repro-pool/v1",
        "script_layers": {"888": by_layer(script_layer, "888"), "prerelease": by_layer(script_layer, "prerelease")},
        "scripts_888_not_copied": sorted(kept),   # changed in 888 but older there than in stable
        "card_layers": {"prerelease": by_layer(origin, "prerelease"),
                        "prerelease_update": by_layer(origin, "prerelease_update")},
        "prerelease_databases": groups,
        "twins": {str(k): v for k, v in sorted(twins.items())},
        "twins_ambiguous": {str(k): v for k, v in sorted(ambiguous.items())},
        "script_dir_sha256": dir_digest(script_dir),
    }
    with open(os.path.join(a.out, "pool.json"), "w", encoding="utf-8") as f:
        json.dump(pool, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(json.dumps({"scripts_from_888": len(pool["script_layers"]["888"]),
                      "scripts_from_prerelease": len(pool["script_layers"]["prerelease"]),
                      "scripts_888_not_copied": len(kept),
                      "cards_from_prerelease": len(pool["card_layers"]["prerelease"]),
                      "cards_updated_by_prerelease": len(pool["card_layers"]["prerelease_update"]),
                      "twins": len(twins), "twins_ambiguous": len(ambiguous)}))


if __name__ == "__main__":
    main()
