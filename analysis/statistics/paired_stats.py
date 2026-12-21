"""Rebuild all paired estimates. Python >=3.10, standard library only.

python -B paired_stats.py path/to/Quantifier_memory_revision.zip --out results
Accepts either the ZIP, an unpacked root, or a folder with the four input CSVs.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import io
import json
import math
import zipfile
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run Python without -O to enable consistency checks.")

INPUTS = {
    "evidence/all_checkpoints.csv": "e748321c1ab65cc63407b8a6111a3691c80d094a76dc83d6ffd849afe60334ff",
    "evidence/all_conditions.csv": "e0831c9f065801609b799e2bccd1774acd3ef942328615954891cae539201005",
    "paired/tables/by_source.csv": "54003f646cabc5637019ca0f5fe6500ec573f597ff62fddc3ec31e27ec7a72a6",
    "paired/tables/paired.csv": "3bdccc0b44bf6b80b31d51862949408515a5d880b5220eaf24ebf91ad339b810",
}


def load(source):
    tables = {}
    for name, expected in INPUTS.items():
        if source.is_file():
            with zipfile.ZipFile(source) as zp:
                data = zp.read(name)
        else:
            src = source / name
            if not src.is_file():
                src = source / Path(name).name
            data = src.read_bytes()
        if hashlib.sha256(data).hexdigest() != expected:
            raise ValueError("Different data for " + name)
        tables[Path(name).stem] = list(csv.DictReader(io.StringIO(data.decode("utf-8-sig"))))
    return tables


def save(path, rows):
    with path.open("w", encoding="utf-8", newline="") as fh:
        w = csv.DictWriter(fh, rows[0].keys(), lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def two_sided(b, c):
    """Exact conditional McNemar. Homogeneous null on discordant directions."""
    k = b + c
    if k == 0:
        return 1.0
    return min(1.0, 2 * sum(math.comb(k, i) for i in range(min(b, c) + 1)) / 2**k)


def cp_lower(n, k, alpha):
    """Invert Pr[Binomial(n,p) >= k] = alpha/2, rounding lower endpoint down."""
    assert 0 <= k <= n
    if k == 0:
        return 0.0
    lo, hi = 0.0, 1.0
    for _ in range(70):
        p = (lo + hi) / 2
        upper_tail = math.fsum(math.comb(n, i) * p**i * (1 - p)**(n - i)
                               for i in range(k, n + 1))
        if upper_tail <= alpha / 2:
            lo = p
        else:
            hi = p
    return max(0., lo - 1e-13)


@lru_cache(maxsize=None)
def cp(n, k, alpha):
    """Two-sided Clopper-Pearson. For zero trials, the bounds are [0,1]."""
    return cp_lower(n, k, alpha), 1 - cp_lower(n, n - k, alpha)


def paired_interval(n, b, c, alpha=.05):
    """Bonferroni projection on discordance x conditional direction, D minus E."""
    m = b + c
    assert 0 <= m <= n and n and min(b, c) >= 0
    d = cp(n, m, alpha / 2)
    q = cp(m, b, alpha / 2)
    corners = [discord * (2 * direction - 1) for discord in d for direction in q]
    return min(corners), max(corners)


def holm(rows, key):
    """Standard step-down adjusted p-values, retaining all ties."""
    ordered = sorted(rows, key=lambda r: r["p_exact"])
    v = 0.0
    for j, row in enumerate(ordered):
        v = max(v, (len(rows) - j) * row["p_exact"])
        row[key] = min(1., v)


def checks():
    assert two_sided(0, 0) == 1
    assert two_sided(0, 5) == two_sided(5, 0) == .0625
    assert two_sided(4, 2) == .6875
    assert two_sided(0, 13) == .000244140625
    assert cp(0, 0, .025) == (0., 1.)
    assert abs(paired_interval(8, 0, 0)[1] - (1 - .0125**(1 / 8))) < 1e-11
    for n in range(1, 34):
        for m in range(n + 1):
            for b in range(m + 1):
                c = m - b
                lo, hi = paired_interval(n, b, c)
                assert -1 <= lo <= (b - c) / n <= hi <= 1
                assert abs(lo + paired_interval(n, c, b)[1]) < 1e-11
    v = [dict(p_exact=p) for p in [.002, .20, .02, .002]]
    holm(v, "h")
    assert [x["h"] for x in v] == [.008, .20, .04, .008]


def aggregate(pairs, condition):
    """Every matched source contributes exactly one paired outcome per contrast."""
    score = any if condition == "injected" else all
    wins = Counter()
    ids = defaultdict(list)
    for sid, (seq_d, seq_e) in sorted(pairs.items()):
        assert len(seq_d) == len(seq_e) > 0 and set(seq_d + seq_e) <= set("FWUI")
        yes_d, yes_e = [score(ch == "F" for ch in seq) for seq in (seq_d, seq_e)]
        hit = ("both" if yes_e else "D_only") if yes_d else ("E_only" if yes_e else "neither")
        wins[hit] += 1
        ids[hit].append(sid)
    n, b, c = len(pairs), wins["D_only"], wins["E_only"]
    assert n == sum(wins.values()) > 0
    lo, hi = paired_interval(n, b, c)
    d, e = b + wins["both"], c + wins["both"]
    return dict(n=n, D=d, E=e, D_only=b, E_only=c, both=wins["both"], neither=wins["neither"],
                delta_pp=round(100 * (d - e) / n, 8),
                ci95_low_pp=math.floor(1e10 * lo) / 1e8,
                ci95_high_pp=math.ceil(1e10 * hi) / 1e8, p_exact=two_sided(b, c),
                p_holm20="", p_holm_full="", D_only_ids=" ".join(ids["D_only"]),
                E_only_ids=" ".join(ids["E_only"]), source_ids=" ".join(sorted(pairs)))


def main(source, out):
    checks()
    tables = load(source)
    cps, refs = tables["all_checkpoints"], tables["all_conditions"]
    assert len(cps) == 5872 and len(refs) == 228
    assert len({(r["key"], r["round"]) for r in cps}) == len(cps)
    labels = defaultdict(dict)
    literals = set()
    existentials = set()
    observed = defaultdict(dict)
    details = []
    # Keys share the ordered dimensions archive, model, block, budget, variant, condition.
    def add(group, axis, rule, sid, d, e):
        archive, model, block, budget, variant, condition = group
        rounds = 2 if condition == "injected" else 1 if block in ("scaffold", "direct") else 6
        assert len(d) == len(e) == rounds
        key = group + (axis, rule)
        assert sid not in labels[key]
        labels[key][sid] = d, e
        details.append(dict(archive=archive, model=model, block=block, budget=budget, variant=variant,
                            condition=condition, axis=axis, rule=rule, source=sid, D_sequence=d, E_sequence=e))

    # Use strict and single-block outcomes in both cohorts, including the old scope diagnostic.
    mapping = [("whole", "strict", "whole"), ("whole", "single_block", "wrapper"),
               ("dependency", "strict", "dep"), ("dependency", "single_block", "wrapper_dep")]
    for r in tables["by_source"]:
        g = (r["archive"], r["model"], r["block"], 64, "base", r["condition"])
        s = r["sid"]
        if r["block"] == "transfer":
            for arm in ("D", "E"):
                literal = r["gold"] in r[arm + "_memory"]
                assert literal == bool(int(r[arm + "_literal"]))
                if literal:
                    literals.add((g, s))
            assert ("∃" in r["gold"]) == bool(int(r["exists_symbol"]))
            if "∃" in r["gold"]:
                existentials.add((g, s))
        for axis, rule, suffix in mapping:
            if axis == "dependency" and r["block"] == "transfer":
                continue
            add(g, axis, rule, s, r["D_" + suffix], r["E_" + suffix])
    for key, pairs in labels.items():
        if key[0] == "moderate" and key[1] in ("qwen", "internlm"):
            superset = labels[("larger",) + key[1:]]
            assert all(superset[sid] == values for sid, values in pairs.items())

    # Build all strict and supplementary matched-set comparisons directly from the checkpoint ledger.
    for r in cps:
        if r["arm"] not in ("D", "E"):
            continue
        group = ("moderate", r["model"], r["block"], int(r["b"]), r["variant"], r["condition"])
        k = group, r["sid"]
        slot = (r["arm"], int(r["round"]))
        assert slot not in observed[k]
        observed[k][slot] = r
    fields = [("whole", "strict", "whole"), ("whole", "proofs_only", "proofs_only"),
              ("whole", "single_block", "extraction_only"), ("whole", "both", "both"),
              ("dependency", "strict", "dependency"), ("coordinate", "direct_probes", "coordinate")]
    for (g, s), entries in observed.items():
        nrounds = int(entries["D", 1]["rounds"])
        assert len(entries) == 2 * nrounds
        for axis, rule, field in fields:
            if g[2] == "transfer" and (axis != "whole" or rule in ("proofs_only", "both")):
                continue
            d, e = ["".join(entries[arm, t][field] for t in range(1, nrounds + 1)) for arm in ("D", "E")]
            if g[2] in ("budget", "transfer") and g[3] == 64 and rule in ("strict", "single_block"):
                assert labels[g + (axis, rule)][s] == (d, e)
            else:
                add(g, axis, rule, s, d, e)

    rows, main_rows = [], []
    lookup = {}
    for key, pairs in sorted(labels.items()):
        g = key[:6]
        archive, model, block, budget, variant, condition, axis, rule = key
        expected = ({"budget": 16, "fixed": 33, "rolling": 11} if archive == "larger" else
                    {"budget": 8, "fixed": 12, "rolling": 5, "robustness": 4, "direct": 12, "scaffold": 12})
        assert len(pairs) == expected[condition if block == "transfer" else block]
        groups = {"all": pairs}
        if block == "transfer":
            groups["no_literal"] = {s: vals for s, vals in pairs.items() if (g, s) not in literals}
            groups["has_exists"] = {s: vals for s, vals in pairs.items() if (g, s) in existentials}
        for subset, selected in groups.items():
            if not selected:
                continue
            row = dict(archive=archive, model=model, block=block, budget=budget, variant=variant,
                       condition=condition, axis=axis, rule=rule, subset=subset, **aggregate(selected, condition))
            lookup[key + (subset,)] = row
            rows.append(row)
            if (archive == "moderate" and budget == 64 and variant == "base" and rule == "strict"
                and subset == "all" and (block == "budget" or condition == "fixed")):
                main_rows.append(row)

    # Verify archived marginal and discordant counts for all 120 published sensitivity contrasts.
    prior = tables["paired"]
    assert len(prior) == 120
    for r in prior:
        k = (r["archive"], r["model"], r["block"], 64, "base", r["condition"], r["axis"], r["rule"], r["subset"])
        row = lookup[k]
        assert sorted(r["sources"].split()) == row["source_ids"].split()
        for name in ("n", "D", "E", "D_only", "E_only", "both", "neither"):
            assert row[name] == int(r[name]), (k, name)
        assert abs(float(r["p_exact"]) - row["p_exact"]) < 1e-12
    for r in refs:
        if r["arm"] not in ("D", "E"):
            continue
        g = ("moderate", r["model"], r["block"], int(r["b"]), r["variant"], r["condition"])
        for axis, rule, field in fields:
            if g[2] == "transfer" and (axis != "whole" or rule in ("proofs_only", "both")):
                continue
            row = lookup[g + (axis, rule, "all")]
            assert row[r["arm"]] == int(r[field]) and row["n"] == int(r["n"]), (g, rule)

    assert len(main_rows) == 20
    holm(main_rows, "p_holm20")
    holm(rows, "p_holm_full")
    out.mkdir(parents=True, exist_ok=True)
    save(out / "paired.csv", rows)
    save(out / "main20.csv", main_rows)
    save(out / "source_sequences.csv", sorted(details, key=lambda r: tuple(r.values())))
    summary = dict(inputs=INPUTS, archived_comparisons_reproduced=len(prior),
                   main_holm_family=len(main_rows), all_holm_family=len(rows),
                   minimum_main_exact_p=min(r["p_exact"] for r in main_rows),
                   minimum_main_holm_p=min(r["p_holm20"] for r in main_rows),
                   full_family_rejections_005=sum(r["p_holm_full"] <= .05 for r in rows))
    (out / "checks.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("source", type=Path)
    p.add_argument("--out", type=Path, default=Path(__file__).resolve().parent / "results")
    args = p.parse_args()
    main(args.source, args.out)
