"""Offline grading of the RhoMath rerun against three immutable model ledgers."""
import argparse
import hashlib
import json
import os
import re
import sqlite3
import subprocess
import sys
import tempfile
from collections import Counter
from contextlib import closing
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

if not __debug__:
    raise RuntimeError("Remove -O and PYTHONOPTIMIZE. Integrity checks require assertions.")
sys.dont_write_bytecode = True
import checks, judge, report, sensitivity, study

ORIGINAL = "2a4d9a840353b61291605a6b9aa4330659e9d39b1ab9b3f23720300d7e287a3f"
FROZEN = ("qwen", "internlm", "deepseek")
KIT = Path(__file__).resolve().parent
RUN = Path("run")
ANALYSIS = RUN / "analysis"
ARCHIVE = Path("original")
MODELS = tuple(study.MODELS)


def file_hash(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(2**20), b""):
            h.update(block)
    return h.hexdigest()


def put(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)


def confirm_rerun(original, new):
    if original.read("run/rho.sqlite") == new.read("run/rho.sqlite"):
        raise ValueError("Rho ledger is unchanged. A separately generated rerun is required.")
    runtime = json.loads(new.read("run/rho-runtime.json"))
    assert runtime.get("stop_policy") == "line_header_v1", "Wrong RhoMath stop policy"
    assert re.fullmatch("[0-9a-f]{64}", runtime["kit_sha256"]), "Missing inference kit hash"
    assert runtime["decoding"] == "greedy"
    env = json.loads(new.read("run/rho-environment.json"))
    assert env
    for item in env if isinstance(env, list) else [env]:
        assert [item["model"], item["revision"]] == study.MODELS["rho"]


def check_stops():
    uri = (RUN / "rho.sqlite").resolve().as_uri() + "?mode=ro&immutable=1"
    totals = Counter()
    allowed = {"eos", "limit", "header/Question", "header/Answer", "header/Memory",
               "header/Public Lean parameters", "header/Current input"}
    with closing(sqlite3.connect(uri, uri=True)) as db:
        db.execute("PRAGMA trusted_schema=OFF")
        stops = dict(db.execute("select hash,reason from stops"))
        assert len(stops) == db.execute("select count(*) from stops").fetchone()[0]
        for h, phase, n, cap, truncated in db.execute(
                "select hash,phase,output_tokens,limit_tokens,truncated from calls"):
            reason = stops.pop(h)
            assert reason in allowed and 0 < n <= cap, (h, reason, n)
            assert truncated == int(reason == "limit"), h
            if reason == "limit":
                assert n == cap
            totals[phase, reason] += 1
        assert not stops
    report.write_table(RUN / "diagnostics/rho_stops.csv",
                       [dict(phase=p, reason=r, unique_calls=n) for (p, r), n in sorted(totals.items())])


def stage(original, new):
    # Only literal files and paths derived from the pinned design may be read.
    # Neither ZIP contributes executable code or Lean programs.
    for z in (original, new):
        assert len(z.namelist()) == len(set(z.namelist())), "Duplicate ZIP members"
    confirm_rerun(original, new)
    for name in ("assets/bank.json", "assets/frozen_rankings.json", "assets/selector_provenance.json",
                 "reference/primary.csv", "reference/fence_check.csv", "run/plan.json"):
        put(Path(name), original.read(name))
    for name in ("comparison.csv", "checkpoints.csv", "format_sensitivity.csv", "trajectories.csv",
                 "group_summary.csv", "paired.csv", "source_agreement.csv", "directions.csv",
                 "replication.csv", "complete.json"):
        put(ARCHIVE / name, original.read("run/analysis/" + name))
    for name in ("rho-runtime.json", "rho-environment.json", "rho-done.json", "design.json"):
        put(ARCHIVE / name, original.read("run/" + name))
    plan = checks.design()
    for m in MODELS:
        z = new if m == "rho" else original
        for suffix in (".sqlite", "-done.json", "-environment.json", "-runtime.json"):
            name = "run/" + m + suffix
            if name not in z.namelist() and suffix == "-runtime.json" and m in study.FROZEN:
                continue
            put(Path(name), z.read(name))
        records = {"run/" + m + "-records/" + t["key"].replace("/", "_") + ".json"
                   for t in plan["tasks"] if t["model"] == m}
        actual = {n for n in z.namelist() if n.startswith("run/" + m + "-records/") and n.endswith(".json")}
        assert records == actual, f"{m} has missing or extra records"
        for name in records:
            put(Path(name), z.read(name))
    checks.diagnostics()
    check_stops()
    return plan


def grade_cases(plan, old_cache):
    bank = checks.load(Path("assets/bank.json"))
    base = {s["id"]: s for s in bank["core"] + bank["external"]}
    alt = {s["id"]: s for s in bank["renamed"]}
    cases, typed = {}, {}
    for t in plan["tasks"]:
        s = (alt if t["variant"] == "names" else base)[t["sid"]]
        for row in checks.record(t)["trace"]:
            assert row["validity"] in ("typed", "I", "U")
            if row["validity"] == "typed":
                x = judge.clean(row["lean"])
                assert judge.admitted(x, s), t["key"]
                program = judge.defs(s, x)
                h = study.digest(program.encode())
                cases[h] = (s, x)
                if t["model"] == "rho":
                    typed[h] = program
    programs = list(typed.values())
    for pos in range(0, len(programs), 24):
        assert all(v == "ok" for v in judge.batch(programs[pos:pos+24])), "Rho type check failed"
    folder = ANALYSIS / "proofs"
    folder.mkdir(parents=True, exist_ok=True)
    wrappers = sensitivity.extract(plan, base, alt, cases)
    # Reconstruct every retained Lean certificate from trusted templates and data.
    # An archived proof is never directly executed.
    cache = {}
    for h, (label, cert) in old_cache.items():
        if h not in cases:
            continue
        if label == "U":
            assert not cert
            cache[h] = [label, cert]
            continue
        s, x = cases[h]
        assert label in ("F", "W")
        instances = judge.trials(s) if "m" in s else judge.fixture(s)
        choices = [judge.equality(s)] if label == "F" else (judge.witness(s, i) for i in instances)
        for proof in choices:
            program = (judge.PRE + judge.combine(s, x, proof)).encode()
            if study.digest(program) == cert:
                put(folder / (cert + ".lean"), program)
                cache[h] = [label, cert]
                break
        else:
            raise ValueError("Certificate did not match the archived template " + cert)
    study.save(ANALYSIS / "semantic-cache.json", cache)
    print(f"Checking {len(cases)-len(cache)} new semantic cases and replaying all certificates.", flush=True)
    report.main(RUN, Path("assets"), cases)
    sensitivity.finish(wrappers, plan, ANALYSIS)
    checks.finish()


def compare(models=FROZEN):
    matches = {}
    for name in ("checkpoints", "format_sensitivity", "trajectories", "comparison", "group_summary", "paired", "source_agreement"):
        def select(directory):
            rows = checks.rows(directory / (name + ".csv"))
            if name == "paired":
                return [r for r in rows if any(r["first"].startswith("('" + m + "',") for m in models)]
            return [r for r in rows if r["model"] in models]
        a, b = select(ARCHIVE), select(ANALYSIS)
        assert a and a == b, f"Archived results changed in {name}"
        matches[name] = len(a)
    for name in ("replication", "directions"):
        def select_wide(directory):
            return [{k: v for k, v in r.items() if "rho" in models or "rho_" not in k}
                    for r in checks.rows(directory / (name + ".csv"))]
        assert select_wide(ARCHIVE) == select_wide(ANALYSIS), name
    assert matches["checkpoints"] == 1468 * len(models)
    return matches


def comparison_table():
    keys = ("block", "b", "variant", "condition", "arm", "metric", "sources")
    def by_group(folder):
        return {tuple(r[k] for k in keys): r for r in checks.rows(folder / "comparison.csv") if r["model"] == "rho"}
    a, b = by_group(ARCHIVE), by_group(ANALYSIS)
    assert len(a) == 57 and a.keys() == b.keys()
    rows = []
    for key in a:
        row = dict(zip(keys, key))
        for label, values in (("original", a[key]), ("rerun", b[key])):
            for col in ("verified_primary", "single_block", "primary_percent", "all_compiled", "F", "W", "U", "I"):
                row[label + "_" + col] = values[col]
        rows.append(row)
    report.write_table(ANALYSIS / "rho_before_after.csv", rows)


def package(out, rerun_sha, lean, matches):
    for name in ("grade_corrected.py", "judge.py", "report.py", "checks.py", "study.py", "sensitivity.py", "README.md"):
        put(Path("grader") / name, (KIT / name).read_bytes())
    info = dict(scope="moderate", phase="CPU grading after separate RhoMath inference",
                original_sha256=ORIGINAL, inference_zip_sha256=rerun_sha, lean=lean,
                original_rho_runtime=checks.load(ARCHIVE / "rho-runtime.json"),
                rerun_rho_runtime=checks.load(RUN / "rho-runtime.json"),
                intervention="Changed RhoMath stopping rule. Report as a separate rerun.",
                frozen_models=FROZEN, matched_rows=matches,
                certificates_replayed=len(list((ANALYSIS / "proofs").glob("*.lean"))))
    study.save(Path("export.json"), info)
    paths = sorted(p for p in Path(".").rglob("*") if p.is_file())
    manifest = {p.as_posix(): file_hash(p) for p in paths}
    study.save(Path("files.sha256.json"), manifest)
    temp = Path("results.tmp")
    with ZipFile(temp, "w", compression=ZIP_DEFLATED) as z:
        for p in [*paths, Path("files.sha256.json")]:
            z.write(p, p.as_posix())
    with ZipFile(temp) as z:
        assert json.loads(z.read("files.sha256.json")) == manifest
        assert all(study.digest(z.read(name)) == sha for name, sha in manifest.items())
    destination = out / ("math4-rho-corrected-" + rerun_sha[:12] + ".zip")
    temp.replace(destination)
    print("Verified export", destination.name, file_hash(destination), flush=True)


def grade(original, new, out):
    original, new, out = original.resolve(), new.resolve(), out.resolve()
    if file_hash(original) != ORIGINAL:
        raise ValueError("Use the original, unmodified math4-L4-0cae14527c78-complete.zip.")
    rerun_sha = file_hash(new)
    lean = subprocess.check_output(["lean", "--version"], text=True).strip()
    if "version 4.19.0," not in lean:
        raise RuntimeError("Lean 4.19.0 required. Found " + lean)
    print(lean, flush=True)
    home = Path.cwd()
    out.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(dir=out) as d:
        try:
            os.chdir(d)
            checks.ID = study.digest((ORIGINAL + rerun_sha).encode())
            with ZipFile(original) as z, ZipFile(new) as rerun:
                plan = stage(z, rerun)
                cache = json.loads(z.read("run/analysis/semantic-cache.json"))
            grade_cases(plan, cache)
            matches = compare()
            print("Matched archived Qwen, InternLM and DeepSeek rows", matches, flush=True)
            comparison_table()
            package(out, rerun_sha, lean, matches)
        finally:
            os.chdir(home)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for arg in ("original_math4_complete_zip", "fixed_generation_zip", "out_folder"):
        parser.add_argument(arg, type=Path)
    args = parser.parse_args()
    grade(args.original_math4_complete_zip, args.fixed_generation_zip, args.out_folder)
