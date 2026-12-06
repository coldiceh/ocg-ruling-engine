"""Build a pinned YGOPro profile offline. Python 3.9+ and a C++14 compiler are required."""
import argparse
import concurrent.futures
import gzip
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import tarfile
import tempfile
import shutil

HERE = Path(__file__).resolve().parent
PROFILES = HERE / "profiles"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_json(p):
    return json.loads(p.read_text(encoding="utf-8"))


def save(p, obj):
    p.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def file_sha(p):
    return sha(p.read_bytes())


def checked_tar(path, digest):
    if file_sha(path) != digest:
        raise ValueError("Checksum mismatch: " + path.name)
    with tarfile.open(path) as tar:
        for m in tar:
            if m.isdir():
                continue
            rel = PurePosixPath(m.name)
            if not m.isfile() or rel.is_absolute() or ".." in rel.parts or "\\" in m.name or ":" in m.name:
                raise ValueError("Invalid source archive member: " + m.name)
            yield rel.as_posix(), tar.extractfile(m).read()


def source_digest(files):
    def relevant(n):
        return ((n.startswith("script/") and n.endswith(".lua")) or n.startswith("db/") or
                (n.startswith("src/core/") and n.count("/") == 2 and n.endswith((".h", ".cpp"))))
    rows = sorted(sha(b) + "  " + n for n, b in files.items() if relevant(n))
    return sha(("\n".join(rows) + "\n").encode()), len(rows)


def compile_core(out, cxx, jobs):
    win = os.name == "nt"
    lua = out / "src" / "lua-5.4.8" / "src"
    core = out / "src" / "core"
    with tempfile.TemporaryDirectory(prefix="ocg-objects-") as tmp:
        targets = []
        def unit(src, typ, extra):
            dest = Path(tmp) / (typ + "-" + src.stem + ".o")
            common = [] if win else ["-fPIC", "-DLUA_USE_LINUX"]
            cmd = [cxx, "-std=c++14", "-O2", *common, *extra, "-c", str(src), "-o", str(dest)]
            targets.append((cmd, str(dest)))
        for f in sorted(lua.glob("*.c")):
            if f.stem not in ("lua", "luac", "linit", "onelua"):
                unit(f, "lua", ["-x", "c++"])
        for f in sorted(core.glob("*.cpp")):
            unit(f, "core", ["-DOCGCORE_EXPORT_FUNCTIONS", "-I" + str(lua)])
        if not targets or not list(core.glob("*.cpp")):
            raise ValueError("Missing core or Lua sources")
        def run(job):
            subprocess.run(job[0], check=True)
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as ex:
            list(ex.map(run, targets))
        output = out / "libocgcore.so"  # the original Python API uses this name on both platforms
        subprocess.run([cxx, "-shared", *(["-static"] if win else []), "-o", str(output),
                        *[j[1] for j in targets]], check=True)
    return output


def build(out, profile, cxx, jobs):
    cfg = read_json(PROFILES / profile / "profile.json")
    indexes = read_json(PROFILES / "archives.json")
    versions = read_json(HERE / "versions.json")
    lock = read_json(PROFILES / "base-pins.json")
    actual = {k:versions[k]["commit"] for k in ("core","scripts","database")}
    actual["lua_sha256"] = versions["lua"]["sha256"]
    if actual != lock:
        raise ValueError("Version pins differ from the vendored source snapshot. Regenerate and verify the sources before upgrading.")
    files = {}
    for layer in cfg["layers"]:
        spec = indexes[layer]
        files.update(checked_tar(HERE / "vendor" / spec["file"], spec["sha256"]))
    for n in cfg["remove"]:
        files.pop(n, None)
    digest, count = source_digest(files)
    if (digest, count) != (cfg["source_digest"], cfg["files"]):
        raise ValueError("The engine source files do not match the profile")
    # Build into a new directory. A failed build cannot damage a previous runtime.
    out = out.resolve()
    out.parent.mkdir(parents=True, exist_ok=True)
    mark = ".ygopro-fix-build"
    if out.exists() and (not out.is_dir() or any(out.iterdir()) and not (out/mark).is_file()):
        raise ValueError("Please select a new output directory. Existing files have been left alone: " + str(out))
    with tempfile.TemporaryDirectory(prefix=".ygopro-fix-", dir=out.parent) as work:
        stage = Path(work) / "out"
        stage.mkdir()
        for n, data in files.items():
            path = stage / n
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_bytes(data)
        shutil.copyfile(HERE/"client"/"premake5.lua", stage/"src"/"core"/"premake5.lua")
        lua = versions["lua"]
        for n, data in checked_tar(HERE / "vendor" / "lua-5.4.8.tar.gz", lua["sha256"]):
            p = stage / "src" / n
            p.parent.mkdir(exist_ok=True, parents=True)
            p.write_bytes(data)
        pp = PROFILES / profile / "pool.json"
        pool = read_json(pp) if pp.is_file() else {
            "schema": "ocg-repro-pool/v1", "script_layers": {"888": [], "prerelease": []},
            "scripts_888_not_copied": [], "card_layers": {"prerelease": [], "prerelease_update": []},
            "prerelease_databases": [], "twins": {}, "twins_ambiguous": {}}
        h = hashlib.sha256()
        for p in sorted((stage / "script").iterdir(), key=lambda p:p.name):
            h.update(p.name.encode() + b"\0" + hashlib.sha256(p.read_bytes()).digest())
        pool["script_dir_sha256"] = h.hexdigest()
        save(stage / "pool.json", pool)
        lib = compile_core(stage, cxx, jobs)
        bm = PROFILES / profile / "baseline-manifest.json"
        manifest = read_json(bm) if bm.is_file() else {
            "schema":"ocg-repro-build/v1", **{k:versions[k]["commit"] for k in ("core","scripts","database")},
            "lua":lua["version"], "scripts_tree":cfg.get("base_scripts_tree","")}
        manifest.update({"profile":profile, "source_sha256":digest,
                         "pool":{"scripts_from_888":len(pool["script_layers"]["888"]),
                                 "scripts_from_prerelease":len(pool["script_layers"]["prerelease"]),
                                 "cards_from_prerelease":len(pool["card_layers"]["prerelease"]),
                                 "cards_updated_by_prerelease":len(pool["card_layers"]["prerelease_update"]),
                                 "twins":len(pool["twins"])},
                         "sha256":{"libocgcore.so":file_sha(lib), "cards.cdb":file_sha(stage/"db"/"cards.cdb"),
                                   "strings.conf":file_sha(stage/"db"/"strings.conf"), "pool.json":file_sha(stage/"pool.json"),
                                   "script/":pool["script_dir_sha256"]}})
        save(stage / "manifest.json", manifest)
        (stage/mark).write_text(profile+"\n",encoding="utf-8")
        previous = Path(work) / "previous"
        if out.exists():
            out.rename(previous)
        try:
            stage.rename(out)
        except BaseException:
            if previous.exists():
                previous.rename(out)
            raise
    print(profile, digest, str(out))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("out", nargs="?", type=Path, default=HERE/"out")
    parser.add_argument("--profile", choices=sorted(p.name for p in PROFILES.iterdir() if p.is_dir()),
                        default=os.environ.get("OCG_BUILD_PROFILE","stable"))
    parser.add_argument("--cxx", default=os.environ.get("CXX","g++"))
    parser.add_argument("--jobs", type=int, default=min(6, os.cpu_count() or 1))
    args = parser.parse_args()
    build(args.out,args.profile,args.cxx,args.jobs)
