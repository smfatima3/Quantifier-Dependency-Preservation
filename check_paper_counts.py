"""Check the paper's counts on CPU, offline, with the Python 3.10+ standard library.

Run python -B check_paper_counts.py from a full checkout. This recomputes counts
from case-level evidence. It does not run models or recompile Lean. See the
verifier inside the validation ZIP for independent Lean proof replay.
"""
import csv
import hashlib
import io
import json
import math
import re
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from pathlib import Path
from statistics import median
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parent
RESEARCH = ROOT / "research"
BUNDLE = ROOT / "validation" / "QDP128_Results_and_Evidence.zip"
if not RESEARCH.is_dir():
    RESEARCH = ROOT.parent / "update"
if not BUNDLE.is_file():
    BUNDLE = ROOT.parent / "outputs" / BUNDLE.name
ANALYSIS = RESEARCH / "analysis/results"
SEMANTIC = RESEARCH / "semantic/results"
MODELS = ("qwen", "deepseek", "rho", "internlm")


def rows(raw):
    if isinstance(raw, Path):
        raw = raw.read_bytes()
    return list(csv.DictReader(io.StringIO(raw.decode("utf-8-sig"), newline="")))


def check(label, value, expected):
    if value != expected:
        raise ValueError(f"{label}: got {value!r}, expected {expected!r}")


def compact(s):
    return "".join(s.split())


def archived_bank():
    with ZipFile(ROOT / "analysis/data/math4-rho-corrected-2ee266b403e2.zip") as z:
        raw = z.read("assets/bank.json")
    digest = hashlib.sha256(raw).digest()
    for folder in ("analysis/data", "generation/archives"):
        for file in (ROOT / folder).glob("*.zip"):
            with ZipFile(file) as z:
                for member in z.namelist():
                    if member.split("/")[-1] == "bank.json":
                        check("prior bank " + file.name, hashlib.sha256(z.read(member)).digest(), digest)
    return json.loads(raw)


def historical(bank):
    """Recover source-specific text and meaning classes from the checkpoint index."""
    with ZipFile(ROOT / "analysis/data/Quantifier_memory_revision.zip") as z:
        checkpoints = rows(z.read("evidence/all_checkpoints.csv"))
        probes = rows(z.read("probes/probes.csv"))
    probe = {(p["key"], p["round"]): p for p in probes}
    check("unique probe records", (len(probe), len(probes)), (5056, 5056))
    data = rows(SEMANTIC / "assignment.csv")
    item = {a["item"]: a for a in data}
    check("distinct typed texts", (len(data), len(item)), (311, 311))
    groups = defaultdict(set)
    for a in data:
        rep = item[a["representative"]]
        for key in ("gold", "source", "variant", "representative", "coordinate", "candidate_extra"):
            check(f"representative {a['item']} {key}", a[key], rep[key])
        groups[a["gold"]].add(a["representative"])
        same = a["gold"] == a["representative"]
        missed = not same and a["coordinate"] == a["target"]
        residual = missed and a["gold_extra"] == a["candidate_extra"]
        check("class labels", tuple(int(a[k]) for k in ("equivalent", "missed", "residual")),
              (int(same), int(missed), int(residual)))
    check("meaning classes", sum(map(len, groups.values())), 97)
    required = {(g, *sorted(pair)) for g, reps in groups.items() for pair in combinations(reps, 2)}
    separators = rows(SEMANTIC / "separators.csv")
    actual = {(r["gold"], *sorted((r["left"], r["right"]))) for r in separators
              if r["left_value"] != r["right_value"]}
    check("separated pairs", (len(separators), len(actual), actual == required), (308, 308, True))
    check("separation judgments", len(rows(SEMANTIC / "paths.csv")), 281)

    wrong = {s["id"]: " ".join(s["wrong"].split()) for s in bank["core"]}
    selected = defaultdict(list)
    settings = defaultdict(list)
    for r in checkpoints:
        if r["block"] == "transfer":
            continue
        p = probe[r["key"], r["round"]]
        ident = p["item"]
        if ident:
            a = item[ident]
            check("checkpoint observations", (p["observed"], p["target"], r["proofs_only"]),
                  (a["coordinate"], a["target"], "F" if a["equivalent"] == "1" else "W"))
            selected["pooled"].append(ident)
        if r["block"] not in ("budget", "robustness"):
            if ident:
                selected["reconstruction"].append(ident)
            continue
        condition = r["condition"]
        selected["roundtrip"].append(ident)
        selected[condition].append(ident)
        if r["block"] == "budget" and int(r["round"]) <= 2:
            setting = tuple(r[k] for k in ("model", "sid", "arm", "b", "variant", "round"))
            settings[setting].append(condition)
            selected["aligned_2_" + condition].append(ident)
            if ident and " ".join(item[ident]["candidate"].split()) != wrong[r["sid"]]:
                selected["aligned_2_no_echo_" + condition].append(ident)
    check("paired schedule", Counter(tuple(sorted(c)) for c in settings.values()),
          Counter({("injected", "natural"): 832}))
    check("scheduled round trips", len(selected["roundtrip"]), 4192)

    def count(ids):
        errors = [item[k] for k in ids if item[k]["equivalent"] == "0"]
        return (len(ids), len(errors), sum(int(r["missed"]) for r in errors),
                sum(int(r["residual"]) for r in errors))

    reconstruction = set(selected["reconstruction"])
    shared = set(selected["roundtrip"]) & reconstruction
    check("reconstruction texts", count(reconstruction), (122, 100, 11, 3))
    check("shared texts, changes, coordinate misses, residuals", count(shared), (25, 13, 1, 0))
    starts = {(r["task"], r["unit"]): r for r in rows(ANALYSIS / "probe_starts.csv")}
    expected = {
        "natural": ((129, 34, 20, 8), (32, 20, 10, 5)),
        "injected": ((95, 82, 2, 1), (23, 18, 2, 1)),
        "roundtrip": ((214, 116, 22, 9), (49, 37, 11, 5)),
        "pooled": ((311, 203, 32, 12), (97, 81, 17, 8)),
        "aligned_2_natural": ((86, 20, 15, 6),),
        "aligned_2_injected": ((95, 82, 2, 1),),
        "aligned_2_no_echo_natural": ((86, 20, 15, 6),),
        "aligned_2_no_echo_injected": ((88, 75, 2, 1),),
    }
    print("Archived sample             typed, changed, missed by coordinates, still missed")
    for task, targets in expected.items():
        ids = [k for k in selected[task] if k]
        distinct = set(ids)
        for unit, group in (("checkpoint", ids), ("distinct", distinct)):
            saved = starts[task, unit]
            check(task + " " + unit, count(group), tuple(int(saved[k]) for k in
                  ("typed", "different", "coordinate_miss", "remaining")))
        if task == "roundtrip":
            check("round-trip checkpoints", count(ids), (2432, 567, 125, 31))
        check(task + " texts", count(distinct), targets[0])
        if len(targets) == 2:
            check(task + " meanings", count({item[k]["representative"] for k in distinct}), targets[1])
        print(f"{task:<28} {targets[0]}", "  meanings " + str(targets[1]) if len(targets) == 2 else "")
    routes = defaultdict(list)
    for row in rows(ANALYSIS / "timings/raw.csv"):
        routes[row["route"]].append(float(row["wall_seconds"]))
    check("median proof times", [round(median(routes[k]), 2) for k in ("whole", "coordinate", "staged")],
          [42.49, 76.95, 114.38])


def transfer():
    """Use six full certified returns for each fixed-memory transfer success."""
    pairs = rows(ANALYSIS / "transfer_pairs.csv")
    check("source pairs", len(pairs), 156)
    check("memory observations", len(rows(ANALYSIS / "transfer_memory_rounds.csv")), 1872)
    tests = rows(ANALYSIS / "transfer_sensitivity.csv")
    nonempty = sorted((r for r in tests if r["p_exact"]), key=lambda r: float(r["p_exact"]))
    check("comparison counts", (len(tests), len(nonempty)), (256, 244))
    adjusted = 0
    for i, r in enumerate(nonempty):
        b, c = int(r["D_only"]), int(r["E_only"])
        p = min(1, 2 * sum(math.comb(b + c, j) for j in range(min(b, c) + 1)) / 2 ** (b + c))
        check("paired exact test", p, float(r["p_exact"]))
        adjusted = max(adjusted, min(1, (len(nonempty) - i) * p))
        check("Holm sensitivity family", adjusted, float(r["p_holm"]))
    for screen, n, expected in [
        ((), 12, [(7, 2), (8, 3), (5, 3), (2, 1)]),
        (("initial_literal",), 10, [(5, 1), (6, 2), (3, 3), (1, 0)]),
        (("initial_literal", "initial_body"), 8, [(4, 1), (4, 1), (1, 2), (1, 0)]),
    ]:
        for m, wanted in zip(MODELS, expected):
            group = [r for r in pairs if r["archive"] == "moderate" and r["model"] == m
                     and r["condition"] == "fixed" and not any(int(r[k]) for k in screen)]
            check("paired sources", (len(group), len({r["sid"] for r in group})), (n, n))
            check("D/E " + m, tuple(sum(r[a + "_whole"] == "FFFFFF" for r in group)
                                    for a in ("D", "E")), wanted)
    print("Transfer: fixed-memory screens and 244 nonempty Holm comparisons verified")


def validation(bank):
    with ZipFile(BUNDLE) as z:
        check("archive member uniqueness", len(z.namelist()), len(set(z.namelist())))
        verified = set()
        for line in z.read("SHA256SUMS").decode().splitlines():
            digest, name = line.split("  ", 1)
            check(name, hashlib.sha256(z.read(name)).hexdigest(), digest)
            verified.add(name)
        check("archive manifest", verified, set(z.namelist()) - {"SHA256SUMS"})
        sources = json.loads(z.read("protocol/bank.json"))
        design = {(s["form"], s["bits"]) for s in sources if s["m"] == 5}
        check("complete design", design, {(kind, f"{mask:05b}") for mask in range(32)
              for kind in ("positive", "negative", "conjunction", "implication")})
        historical_forms = {compact(s[k]) for s in bank["core"] + bank["renamed"] + bank["external"]
                            for k in ("gold", "wrong") if s.get(k)}
        new = {compact(s["gold"]) for s in sources}
        check("bank and textual overlap", (len(sources), len(new), len(new & historical_forms)), (128, 128, 0))
        ref = {s["id"]: s for s in sources}
        cases = rows(z.read("run/analysis/cases.csv"))
        check("model by source crossing", Counter((r["model"], r["id"]) for r in cases),
              Counter((m, k) for m in MODELS for k in ref))
        check("unique sources", len(ref), 128)
        calls = {n for n in z.namelist() if n.startswith("run/calls/")}
        check("record count", len(calls), 1024)
        cap = Counter()
        for i, r in enumerate(cases):
            m, key = r["model"], r["id"]
            check("case ordering", int(r["index"]), i)
            s = ref[key]
            check("source", r["gold"], s["gold"])
            parent = None
            body = s["gold"]
            for phase in ("english", "lean"):
                name = f"run/calls/{m}/{key}-{phase}.json"
                calls.remove(name)
                record = json.loads(z.read(name))
                row = record["data"]
                data = json.dumps(row, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode()
                check("record checksum", record["sha256"], hashlib.sha256(data).hexdigest())
                request = row["request"]
                check("phase linkage", tuple(request[k] for k in ("model", "sid", "phase", "parent")),
                      (m, key, phase, parent))
                check("request content", request["body"].endswith("Current input:\n" + body), True)
                parent, body = record["sha256"], row["answer"]
                check("nonempty generated answer", bool(row["answer"]), True)
                if phase == "english":
                    echo = compact(r["gold"]) in compact(row["answer"])
                    check("literal source echo", int(r["source_echo"]), int(echo))
                cap[m, phase] += row["reason"] == "limit"
            judged = r["label"] in ("equivalent", "different")
            check("certificate flag", int(r["certificate"]), int(judged))
            if judged:
                check("target signature", r["target"], s["bits"] + s["constants"])
                for n in (5, 7):
                    check(f"{n}-probe agreement", int(r[f"miss{n}"]),
                          int(r["target"][:n] == r["observed"][:n]))
        check("caps by phase", [(cap[m, "english"], cap[m, "lean"]) for m in MODELS],
              [(0, 0), (0, 0), (107, 67), (2, 3)])
        print("Validation                   equivalent, changed, no verdict, missed by 5, missed by 7")

        def tally(group, strict=True):
            used = [r for r in group if not strict or r["reader"] == "strict"]
            eq = sum(r["label"] == "equivalent" for r in used)
            diff = [r for r in used if r["label"] == "different"]
            return eq, len(diff), len(group) - eq - len(diff), *(
                sum(int(r[f"miss{n}"]) for r in diff) for n in (5, 7))

        expected = [(110, 2, 16, 1, 0), (63, 52, 13, 4, 2), (0, 1, 127, 0, 0),
                    (69, 6, 53, 2, 1), (242, 61, 209, 7, 3)]
        primary = {r["model"]: r for r in rows(z.read("zero/followup/primary.csv"))}
        for m, target in zip((*MODELS, "micro"), expected):
            counts = tally([r for r in cases if m == "micro" or m == r["model"]])
            check(m, counts, target)
            check("reported " + m, counts, tuple(int(primary[m][k]) for k in
                  ("equivalent", "different", "no_verdict", "miss5", "miss7")))
            print(f"{m:<28} {counts}")
        check("without exact echoes", tally([r for r in cases if r["source_echo"] == "0"]), (237, 61, 208, 7, 3))
        check("single block", tally(cases, False), (251, 65, 196, 7, 3))
        shared = Counter(r["id"] for r in cases if r["reader"] == "strict" and r["typed"] == "1")
        check("strict coverage by source", Counter(shared.get(k, 0) for k in ref),
              Counter({0: 1, 1: 9, 2: 60, 3: 58}))
        changed = [r for r in cases if r["reader"] == "strict" and r["label"] == "different"]
        check("distinct sources", [len({r["id"] for r in changed if r[k] == "1"})
              for k in ("certificate", "miss5", "miss7")], [57, 7, 3])
        check("uniform convention", [sum(int(r["uniform_match" + k]) for r in changed) for k in "57"], [7, 3])
        rho = rows(z.read("zero/paragraph/rho.csv"))
        check("post hoc Rho", tally(rho, False), (26, 5, 97, 1, 0))
        check("Rho extra certified prefixes", sum(int(r["certificate_new"]) for r in rho), 30)


def followup():
    """Check the published splits and count separating tables without BDDs."""
    base = ROOT / "validation" / "followup"
    data = rows(base / "family_cases.csv")
    summary = json.loads((base / "summary.json").read_bytes())
    with ZipFile(BUNDLE) as z:
        certified = {(x["model"], x["id"]): x for x in rows(z.read("run/analysis/cases.csv"))
                     if x["reader"] == "strict" and x["label"] in ("equivalent", "different")}
    check("certified cases", (len(data), len(certified)), (303, 303))
    check("case keys", {(x["model"], x["id"]) for x in data}, set(certified))
    for x in data:
        original = certified[x["model"], x["id"]]
        for field in ("label", "target", "observed"):
            check(x["id"] + " " + field, x[field], original[field])
        # The archive stores agreement even on equivalents. Only a change can be missed.
        for field in ("miss5", "miss7"):
            check(x["id"] + " " + field, x[field], original[field] if x["label"] == "different" else "0")
    def totals(group):
        return (len(group), sum(x["label"] == "different" for x in group),
                sum(int(x["miss5"]) for x in group), sum(int(x["miss7"]) for x in group))
    for key, value, expected in [
        ("structural", "inside", (225, 6, 0, 0)), ("commute", "inside", (226, 7, 1, 0)),
        ("representable", "1", (253, 11, 2, 0)), ("representable", "0", (50, 50, 5, 3))]:
        check(key + " " + value, totals([x for x in data if x[key] == value]), expected)
    check("outside", totals([x for x in data if x["structural"] != "inside"]), (78, 55, 7, 3))
    # Direct combinatorial derivations for these seven formulas are in validation/followup.
    counts = {"v052": 2*(511**4-2**4), "v122": 2*(2**64-31**8),
              "v095": 2**66-2*2**32-3**32, "v009": 512**4-511**4,
              "v016": 4*65535**2, "v032": 4*65535**2, "v120": 3*2**64-2*2**32}
    random_rows = rows(base / "uniform_pairs.csv")
    check("seven misses", sorted(x["id"] for x in data if x["miss5"] == "1"), sorted(counts))
    check("random rows", sorted(x["id"] for x in random_rows), sorted(counts))
    check("constant detections", {x["id"] for x in random_rows if x["constants"] == "1"},
          {"v052", "v009", "v095", "v120"})
    expected = Fraction()
    for x in random_rows:
        key = x["id"]
        n = 2**(66 if key in ("v122", "v095", "v120") else 64)
        check(key + " counts", (int(x["separating"]), int(x["interpretations"])), (counts[key], n))
        p = Fraction(counts[key], n)
        check(key + " probabilities", (Fraction(x["single_exact"]), Fraction(x["pair_exact"])),
              (p, 1-(1-p)**2))
        expected += 1-(1-p)**2
    check("uniform expectation", expected, Fraction(summary["uniform_expected_extra_exact"]))
    detail = rows(base / "literal_cases.csv")
    grid = {(str(j), s) for j in range(1, 7) for s in ("00", "01", "10", "11")}
    check("grid", sorted((x["argument"], x["guard"], x["id"]) for x in detail),
          sorted((j, s, k) for j, s in grid for k in counts))
    hits = {pair: set() for pair in grid}
    for x in detail:
        check("projection bit", int(x["detected"]), int(x["gold"] != x["candidate"]))
        if x["detected"] == "1":
            hits[x["argument"], x["guard"]].add(x["id"])
    check("projection histogram", Counter(map(len, hits.values())), {1: 2, 2: 5, 3: 7, 4: 8, 5: 2})
    check("leading pairs", {k: v for k, v in hits.items() if len(v) == 5},
          {("1", s): {"v016", "v032", "v095", "v120", "v122"} for s in ("01", "10")})
    print(f"Fixed roles 225/303. Additional changes: constants 4, uniform {float(expected):.6f}, "
          f"projections {sum(map(len, hits.values()))/len(grid):.3f}.")


if __name__ == "__main__":
    old = archived_bank()
    historical(old)
    transfer()
    validation(old)
    followup()
    print("All count checks passed.")
