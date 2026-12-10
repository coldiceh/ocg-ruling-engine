"""Check the complete catalog, source archives and replay pairs. --run also evaluates all fixed cases."""
import argparse, hashlib, json, os, re, sys, tarfile, zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
def j(path): return json.loads(path.read_bytes())
def digest(b): return hashlib.sha256(b).hexdigest()

def check_source_mirror(directory, base, built):
    """The downloadable sources must exactly match the changed stable scripts and core."""
    expected = {}
    for name, contents in built.items():
        if contents == base.get(name):
            continue
        if name.startswith("script/") and name.endswith(".lua"):
            expected[name] = contents
        elif name.startswith("src/core/") and name.endswith((".h", ".cpp")):
            expected[name[len("src/"):]] = contents
    actual = {p.relative_to(directory).as_posix() for p in directory.rglob("*") if p.is_file()}
    if actual != expected.keys():
        raise ValueError(f"fixed/current file list differs. Missing {sorted(expected.keys() - actual)}, extra {sorted(actual - expected.keys())}")
    for name, contents in expected.items():
        if (directory / name).read_bytes() != contents:
            raise ValueError(f"fixed/current/{name} differs from the stable build")
    return len(expected)

def check_stable_sources(archives):
    from importlib.util import module_from_spec, spec_from_file_location
    spec = spec_from_file_location("release_build_runtime", ROOT / "build" / "runtime.py")
    runtime = module_from_spec(spec)
    spec.loader.exec_module(runtime)
    cfg = j(ROOT / "build" / "profiles" / "stable" / "profile.json")
    base = None
    built = {}
    for layer in cfg["layers"]:
        arc = archives[layer]
        built.update(runtime.checked_tar(ROOT / "build" / "vendor" / arc["file"], arc["sha256"]))
        if base is None:
            if not layer.startswith("stable-base"):
                raise ValueError("Unexpected stable base layer")
            base = dict(built)
    for name in cfg["remove"]:
        built.pop(name, None)
    if base is None or runtime.source_digest(built) != (cfg["source_digest"], cfg["files"]):
        raise ValueError("Stable sources differ from the build profile")
    return check_source_mirror(ROOT / "fixed" / "current", base, built)

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--run", metavar="ENGINE", type=Path)
    args=ap.parse_args()
    entries=j(ROOT/"fixed"/"catalog.json")
    ids={e["id"] for e in entries}
    assert len(ids)==len(entries)==589
    issue_ids = {d.name for d in (ROOT/"issues").iterdir() if d.is_dir() and d.name.isdecimal()}
    indexed = re.findall(r"^\| \[(\d+)\]\(issues/\1/\)", (ROOT/"总表.md").read_text("utf-8"), re.M)
    assert len(indexed)==len(set(indexed)) and set(indexed)==issue_ids, "issue index and pages differ"
    sys.path.insert(0, str(ROOT / "tools" / "video"))
    from verify_previews import check_previews
    for q in sorted(issue_ids, key=int):
        check_previews(ROOT / "issues" / q)
    zips={tag:zipfile.ZipFile(ROOT/"downloads"/("replays-"+tag+".zip")) for tag in ("before","after")}
    count=0
    if args.run:
        sys.path.insert(0,str(ROOT/"tools"/"rulings"))
        import run_case
        engine=str(args.run.resolve())
    for e in entries:
        q=e["id"];folder=ROOT/"issues"/q
        doc=j(folder/"evidence.json");rep=j(folder/"replay.json")
        assert doc["id"]==q and len(doc["rows"])==e["acceptance_rows"]
        pair = []
        for key in ("case_before", "case_after"):
            name = rep[key]
            assert Path(name).name == name, (q, key, name)
            pair.append(j(folder/"cases"/name)["scenario"])
        assert pair[0]==pair[1], (q,"replay starting positions differ")
        assert (folder/f"qa{q}_before.lua").read_bytes()==(folder/f"qa{q}_after.lua").read_bytes(), (q,"replay setup scripts differ")
        for leaf in ("README.md","fix.diff"):
            assert (folder/leaf).stat().st_size>0, (q,leaf)
        for tag,z in zips.items():
            for ext,sub in (("lua","single"),("yrp","replay")):
                leaf="qa"+q+"_"+tag+"."+ext
                data=(folder/leaf).read_bytes()
                assert data==z.read(sub+"/"+leaf) and digest(data)==rep[tag][ext+"_sha256"],leaf
        for row in doc["rows"]:
            assert all(row[k]=="PASS" for k in ("stable","fixed","mycard_fixed")), (q,row)
            for key in ("before","after"):
                n=row[key]
                assert n==Path(n).name and (folder/"cases"/n).is_file(),(q,n)
            if args.run:
                value=run_case.evaluate(j(folder/"cases"/row["after"]),engine)["verdict"]
                assert value=="PASS",(q,row["after"],value)
            count+=1
    assert count==5235
    for z in zips.values():
        assert len(z.namelist())==1178 and z.testzip() is None
        z.close()
    archives = j(ROOT/"build"/"profiles"/"archives.json")
    for archive in archives.values():
        p=ROOT/"build"/"vendor"/archive["file"]
        assert digest(p.read_bytes())==archive["sha256"],p
    mirrored = check_stable_sources(archives)
    print(f"{len(entries)} repairs, {2*len(entries)} replays, {count} acceptance rows, {mirrored} matching source files")
if __name__=="__main__": main()
