#!/usr/bin/env python3
"""Pin the newest MyCard sources in build/versions.json (the scheduled sync pull request runs this).

  python3 build/sync.py [--write] [--summary FILE]

Each source is taken the way MyCard itself uses it:
  core, scripts  the submodule commits of the MyCard client, mycard/ygopro master (ocgcore, script)
  scripts_888    code.moenext.com mycard/ygopro-scripts-888: no-mc, or master when the head of master
                 is newer (pre-release repo scripts/prepare-ygopro-scripts-888.sh); only when pinned
  prerelease     code.moenext.com mycard/pre-release-database-cdb master; only when pinned
  database       code.moenext.com mycard/ygopro-database master: zh-CN cards.cdb and strings.conf
Without --write it only prints the change. --summary writes the pull request description: old and new
commits, and the cards the new pre-release and database commits add or remove.
A git command that fails prints git's own message; commands that reach a remote are tried up to 3 times.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
import sqlite3
import subprocess
import sys
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import layers  # noqa: E402

VERSIONS = os.path.join(HERE, "versions.json")
CLIENT = "https://github.com/mycard/ygopro"
DB_FILES = ["locales/zh-CN/cards.cdb", "locales/zh-CN/strings.conf"]
LABEL = {"core": "核心", "scripts": "正式脚本", "scripts_888": "888 脚本", "prerelease": "超先行仓库", "database": "卡库"}


def run(*args, cwd=None):
    p = subprocess.run(list(args), cwd=cwd, capture_output=True, text=True)
    if p.returncode:
        # The exception alone keeps git's message out of the Actions log (only "exit status 128").
        sys.stderr.write(f"{' '.join(args)}: exit {p.returncode}\n{p.stderr.rstrip()}\n")
        raise subprocess.CalledProcessError(p.returncode, p.args, p.stdout, p.stderr)
    return p.stdout


def net(*args, cwd=None, pauses=(15, 30)):
    """run() for git commands that reach a remote, tried again after each pause (seconds).
    code.moenext.com sometimes fails one request: in mycard-sync run #10 (2026-11-19 UTC) the second fetch
    of a database commit exited 128 right after the first fetch of the same commit had worked."""
    for pause in pauses:
        try:
            return run(*args, cwd=cwd)
        except subprocess.CalledProcessError:
            sys.stderr.write(f"retrying in {pause}s\n")
            time.sleep(pause)
    return run(*args, cwd=cwd)


def git_url(url):
    """Use MyCard GitLab's clone endpoint directly. Keep the web URL for comparison links."""
    if url.startswith("https://code.moenext.com/"):
        url = url.rstrip("/")
        if not url.endswith(".git"):
            return url + ".git"
    return url


def ls_remote(url, ref):
    out = net("git", "ls-remote", git_url(url), ref).split()
    if not out:
        raise SystemExit(f"{url}: no {ref}")
    return out[0]


class Fetcher:
    """One scratch repository per source URL; commits are fetched without file contents."""

    def __init__(self, root):
        self.root, self.repos = root, {}

    def init(self, path, url):
        run("git", "init", "-q", path)
        # Hash and merge the same bytes on Windows as on the Linux runner.
        run("git", "-C", path, "config", "--local", "core.autocrlf", "false")
        run("git", "-C", path, "remote", "add", "origin", git_url(url))

    def repo(self, url):
        if url not in self.repos:
            path = os.path.join(self.root, f"r{len(self.repos)}")
            self.init(path, url)
            self.repos[url] = path
        return self.repos[url]

    def commit(self, url, sha):
        path = self.repo(url)
        net("git", "-C", path, "fetch", "-q", "--depth", "1", "--filter=blob:none", "origin", sha)
        return path

    def meta(self, url, sha):
        """(committer unix time, committer date YYYY-MM-DD)"""
        path = self.commit(url, sha)
        t, d = run("git", "-C", path, "log", "-1", "--format=%ct %cs", sha).split()
        return int(t), d

    def files(self, url, sha, patterns):
        """Checkout of only these paths at sha, in a fresh directory."""
        path = os.path.join(self.root, f"w{len(os.listdir(self.root))}")
        self.init(path, url)
        net("git", "-C", path, "fetch", "-q", "--depth", "1", "--filter=blob:none", "origin", sha)
        run("git", "-C", path, "sparse-checkout", "set", "--no-cone", *patterns)
        # The fetch left out file contents (blob:none): the checkout downloads them.
        net("git", "-C", path, "checkout", "-q", "--detach", "FETCH_HEAD")
        return path


def sha256(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def latest(v, fx):
    """New versions.json content (only commit, date, branch and sha256 fields change)."""
    new = json.loads(json.dumps(v))
    client = ls_remote(CLIENT, "refs/heads/master")
    server = ls_remote(CLIENT, "refs/heads/server")
    pins = {}
    for ref in (client, server):
        path = fx.commit(CLIENT, ref)
        pins[ref] = {line.split()[3]: line.split()[2] for line in run("git", "-C", path, "ls-tree", ref,
                                                                     "ocgcore", "script").splitlines()}
    for key, sub in (("core", "ocgcore"), ("scripts", "script")):
        sha = pins[client][sub]
        new[key]["commit"], new[key]["date"] = sha, fx.meta(new[key]["repository"], sha)[1]

    if "scripts_888" in v:
        repo888 = v["scripts_888"]["repository"]
        heads = {b: ls_remote(repo888, f"refs/heads/{b}") for b in ("no-mc", "master")}
        times = {b: fx.meta(repo888, sha) for b, sha in heads.items()}
        branch = "master" if times["master"][0] > times["no-mc"][0] else "no-mc"
        new["scripts_888"].update(branch=branch, commit=heads[branch], date=times[branch][1])

    for key in [k for k in ("prerelease", "database") if k in v]:
        repo = v[key]["repository"]
        sha = ls_remote(repo, f"refs/heads/{v[key].get('branch', 'master')}")
        new[key]["commit"], new[key]["date"] = sha, fx.meta(repo, sha)[1]
    if new["database"]["commit"] != v["database"]["commit"]:
        path = fx.files(v["database"]["repository"], new["database"]["commit"], ["/" + f for f in DB_FILES])
        new["database"]["sha256"] = {f: sha256(os.path.join(path, f)) for f in DB_FILES}

    new["client_check"]["date"] = datetime.now(timezone.utc).date().isoformat()
    new["client_check"]["client"] = client
    new["client_check"]["server"] = server
    new["client_check"]["server_pins_match"] = pins[server] == pins[client]
    return new


def prerelease_cards(fx, url, sha):
    path = fx.files(url, sha, ["/*.cdb"])
    release, _ = layers.prerelease_groups(path)
    _, texts = layers.first_wins([os.path.join(path, f) for f in release])
    return {code: row[1] for code, row in texts.items()}


def database_cards(fx, url, sha):
    path = fx.files(url, sha, ["/" + DB_FILES[0]])
    conn = sqlite3.connect(f"file:{os.path.join(path, DB_FILES[0])}?mode=ro", uri=True)
    try:
        return dict(conn.execute("select id, name from texts"))
    finally:
        conn.close()


def compare_link(repo, old, new):
    sep = "/-/compare/" if "code.moenext.com" in repo else "/compare/"
    return f"{repo}{sep}{old}...{new}"


def card_list(cards, limit=25):
    names = [f"{name}（{code}）" for code, name in sorted(cards.items())]
    return "、".join(names[:limit]) + (f" 等 {len(names)} 张" if len(names) > limit else "")


def summary(old, new, fx):
    lines = ["MyCard 上游有更新：本 PR 由定时工作流 `mycard-sync` 生成（`build/sync.py`），只改钉死的版本。",
             "合并后由 engine-image 构建；部署仍需手动。", "",
             "| 来源 | 原版本 | 新版本 |", "|---|---|---|"]
    for key in [k for k in LABEL if k in new]:
        a, b = old[key]["commit"], new[key]["commit"]
        if a == b:
            lines.append(f"| {LABEL[key]} | `{a[:7]}` | 未变 |")
        else:
            branch = f"（{new[key]['branch']}）" if key == "scripts_888" else ""
            lines.append(f"| {LABEL[key]} | `{a[:7]}`（{old[key]['date']}） | [`{b[:7]}`]"
                         f"({compare_link(new[key]['repository'], a, b)})（{new[key]['date']}）{branch} |")
    if not new["client_check"]["server_pins_match"]:
        lines += ["", "注意：MyCard 服务器分支钉的核心 / 脚本和客户端 master 不同，本 PR 跟客户端。"]
    lines += ["", "### 卡片"]
    for key, read in (("prerelease", prerelease_cards), ("database", database_cards)):
        if key not in new or old[key]["commit"] == new[key]["commit"]:
            continue
        repo = new[key]["repository"]
        a, b = read(fx, repo, old[key]["commit"]), read(fx, repo, new[key]["commit"])
        added = {c: n for c, n in b.items() if c not in a}
        removed = {c: n for c, n in a.items() if c not in b}
        renamed = {c: f"{a[c]} → {n}" for c, n in b.items() if c in a and a[c] != n}
        what = "先行卡" if key == "prerelease" else "萌卡卡库"
        lines.append(f"- {what}：{len(a)} → {len(b)} 张")
        if added:
            lines.append(f"  - 新增：{card_list(added)}")
        if removed:
            lines.append(f"  - 移除：{card_list(removed)}" + ("（先行卡移除多为已转正）" if key == "prerelease" else ""))
        if renamed:
            lines.append(f"  - 改名：{card_list(renamed)}")
    if lines[-1] == "### 卡片":
        lines.append("- 卡库没变（只有脚本更新）。" if "prerelease" not in new else "- 先行卡和卡库都没变（只有脚本更新）。")
    return "\n".join(lines) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--write", action="store_true", help="rewrite build/versions.json")
    ap.add_argument("--summary", help="write the pull request description here")
    a = ap.parse_args()
    with open(VERSIONS, encoding="utf-8") as f:
        old = json.load(f)
    with tempfile.TemporaryDirectory() as tmp:
        fx = Fetcher(tmp)
        new = latest(old, fx)
        changed = {k: (old[k]["commit"], new[k]["commit"]) for k in LABEL if k in new and old[k]["commit"] != new[k]["commit"]}
        print(json.dumps({"changed": changed}, indent=1))
        if a.summary and changed:
            with open(a.summary, "w", encoding="utf-8") as f:
                f.write(summary(old, new, fx))
    if a.write and changed:
        with open(VERSIONS, "w", encoding="utf-8") as f:
            json.dump(new, f, indent=2, ensure_ascii=False)
            f.write("\n")


if __name__ == "__main__":
    main()
