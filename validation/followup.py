"""Post hoc CPU analyses of the frozen five-input study. No model calls.

Python 3.11+ standard library. Run normally to verify all saved results.
Use --lean PATH_TO_LEAN to also regenerate the syntax trees with Lean 4.19.0.
Use --write only to create a new result bundle. See followup/README.md.
"""
from collections import Counter
from contextlib import contextmanager
import argparse
import csv
from fractions import Fraction
from hashlib import sha256
import io
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
OUT = HERE / "followup"
ARCHIVE = HERE / "QDP128_Results_and_Evidence.zip"
DIGEST = "7f31d0000ecbb9f5d16bf3a595022c4bcbb6fb7f27e81610c39842240de94152"
MODELS = ("qwen", "deepseek", "rho", "internlm")
FORM = {"01": "positive", "10": "negative", "00": "conjunction", "11": "implication"}


def encode(x):
    return (json.dumps(x, ensure_ascii=False, sort_keys=True, separators=(",", ":")) + "\n").encode()


def csv_bytes(rows):
    out = io.StringIO()
    writer = csv.DictWriter(out, list(rows[0]), lineterminator="\n")
    writer.writeheader()
    writer.writerows(rows)
    return out.getvalue().encode()


def save(name, b, write):
    dest = OUT / name
    if write:
        OUT.mkdir(exist_ok=True)
        dest.write_bytes(b)
    elif dest.read_bytes() != b:
        raise ValueError(f"Replay disagrees with {name}")


def inputs(tmp):
    if sha256(ARCHIVE.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("The original validation archive is required")
    with ZipFile(ARCHIVE) as z:
        for fname in ("engine.py", "bdd.py", "design.py", "export.py", "Export.lean",
                      "preflight.py", "bank.json"):
            (tmp / fname).write_bytes(z.read("protocol/" + fname))
        raw = z.read("run/analysis/cases.csv").decode("utf-8-sig")
    rows = list(csv.DictReader(io.StringIO(raw)))
    assert len(rows) == len({(r["id"], r["model"]) for r in rows}) == 512
    keep = [r for r in rows if r["reader"] == "strict" and r["certificate"] == "1"
            and r["label"] in ("equivalent", "different")]
    assert len(keep) == 303
    return keep


def expressions(rows, bank, lean, write):
    import preflight
    decls = [(s, s["gold"]) for s in bank.values()]
    decls.extend((bank[r["id"]], r["candidate"]) for r in rows)
    source = {i: preflight.decl(i, s, expr) for i, (s, expr) in enumerate(decls)}
    digest = sha256(encode(source)).hexdigest()
    if lean:
        version = subprocess.check_output([lean, "--version"], encoding="utf8")
        if "version 4.19.0," not in version:
            raise ValueError("Use Lean 4.19.0 to regenerate the export")
        print(version.strip(), flush=True)
        exported = preflight.export(source, lean=lean, timeout=300)
        asts = [exported[i] for i in range(len(decls))]
        save("terms.json", encode(dict(declarations_sha256=digest, terms=asts)), write)
    else:
        cache = json.loads((OUT / "terms.json").read_bytes())
        assert digest == cache["declarations_sha256"]
        asts = cache["terms"]
    assert len(asts) == len(source) == 431
    return dict(zip(bank, asts[:128])), asts[128:]


def recognize(s, ast, commute=False):
    """Recognize literal matrices after Lean elaboration, using de Bruijn indices.

    No verdict, probe or equality check is an input. Exclusion is structural.
    Variable names and binder groups have already disappeared in elaboration.
    """
    from engine import shape
    ns = 1 + int(s["has_s"])
    for arity in ([6, 1] if s["has_s"] else [6]):
        assert ast[0] == "l" and shape(ast[1]) == (arity, "Prop")
        ast = ast[2]
    quant = []
    while isinstance(ast, list):
        if ast[:2] == ["f", "Bool"]:
            quant.append("A")
            ast = ast[2]
        elif ast[:2] == ["a", "Exists"]:
            if ast[2] != "Bool" or ast[3][:2] != ["l", "Bool"]:
                return "other_domain", "", ""
            quant.append("E")
            ast = ast[3][2]
        elif ast[0] == "f" and shape(ast[1]) is not None:
            return "other_domain", "", ""
        else:
            break
    if len(quant) != 6 or quant.count("E") != 1:
        return "prefix", "", ""
    witness = quant.index("E")

    def var(k, depth=6):
        # public predicates followed by the six quantified variables
        return ["v", depth + ns - 1 - k]

    def is_rel(e, d=6):
        return isinstance(e, list) and len(e) == 8 and e[:2] == ["a", var(0, d)]

    guard = ["a", var(1), var(ns + witness)]
    d = 6
    if is_rel(ast):
        form, rel = "positive", ast
    elif ast[:2] == ["a", "Not"] and is_rel(ast[2]):
        form, rel = "negative", ast[2]
    elif s["has_s"] and ast[:2] == ["a", "And"] and ast[3] == guard and is_rel(ast[2]):
        form, rel = "conjunction", ast[2]
    elif commute and s["has_s"] and ast[:2] == ["a", "And"] and ast[2] == guard and is_rel(ast[3]):
        form, rel = "conjunction", ast[3]
    elif s["has_s"] and ast[0] == "f" and ast[1] == guard and is_rel(ast[2], 7):
        # The implication's proof binder shifts all indices in the consequent.
        form, rel, d = "implication", ast[2], 7
    else:
        return "matrix", "", ""
    slots = rel[2:]
    variables = [var(ns + j, d) for j in range(6)]
    if any(slots.count(v) != 1 for v in variables):
        return "arguments", "", ""
    pos = 0 if s["first"] else 5
    if variables[witness] != slots[pos]:
        return "witness_slot", "", ""
    mask = "".join(str(int(variables.index(t) < witness)) for j, t in enumerate(slots) if j != pos)
    return "inside", form, mask


@contextmanager
def ordered(s, gold, candidate):
    """Same pivot order as protocol/preflight.py. Fail if every order exhausts its budget."""
    from engine import Semantics
    seen = set()
    for pivot in (None, 0, 1, 2, 3, 4):
        visible = [i for i, b in enumerate(s["bits"]) if b == "1" and i != pivot]
        hidden = [i for i, b in enumerate(s["bits"]) if b == "0" and i != pivot]
        if pivot is not None:
            if s["bits"][pivot] == "1":
                visible.append(pivot)
            else:
                hidden.insert(0, pivot)
        y = 0 if s["first"] else 5
        x = [j for j in range(6) if j != y]
        order = tuple([x[j] for j in visible] + [y] + [x[j] for j in hidden])
        if order in seen:
            continue
        seen.add(order)
        a = Semantics(5, s["first"], s["has_s"])
        try:
            a.r = [len(a.s) + int("".join(row[j] for j in order), 2)
                   for row in (format(i, "06b") for i in range(64))]
            assert sorted(a.r) == list(range(len(a.s), len(a.s) + 64))
            a.environment[0] = (6, tuple(a.bdd.var(k) for k in a.r))
            try:
                g, c = a.root(gold), a.root(candidate)
            except RuntimeError as err:
                if str(err).startswith("BDD "):
                    continue
                raise
            yield a, g, c
            return
        finally:
            a.close()
    raise RuntimeError("No BDD order completed")


def representative(s, response):
    """Only possible Table 1 representative, from the uniform seven-bit response.

    A matching word is necessary but never sufficient. The caller checks
    full equivalence. Do not use this filter for the independent syntax split.
    """
    form = FORM[response[5:]]
    if not s["has_s"] and form in ("conjunction", "implication"):
        return None
    y = 0 if s["first"] else 5
    xs = [j for j in range(6) if j != y]
    order = ([j for j, v in zip(xs, response) if v == "1"] + [y]
             + [j for j, v in zip(xs, response) if v == "0"])
    depth = int(form == "implication")
    r = ["a", ["v", 6 + int(s["has_s"]) + depth]]
    r += [["v", 5 - order.index(j) + depth] for j in range(6)]
    guard = ["a", ["v", 6], ["v", 5-order.index(y)]]
    body = {"positive": r, "negative": ["a", "Not", r],
            "conjunction": ["a", "And", r, guard],
            "implication": ["f", guard, r]}[form]
    for j in reversed(order):
        body = (["a", "Exists", "Bool", ["l", "Bool", body]]
                if j == y else ["f", "Bool", body])
    if s["has_s"]:
        body = ["l", ["f", "Bool", "Prop"], body]
    rtype = "Prop"
    for _ in range(6):
        rtype = ["f", "Bool", rtype]
    answer = ["l", rtype, body]
    assert recognize(s, answer) == ("inside", form, response[:5])
    return answer


def alternative_pairs(a, g, c):
    """All six argument projections and their complements, at each fixed unary guard."""
    for slot in range(6):
        for guard in ("00", "01", "10", "11"):
            def word(root):
                return "".join(str(a.bdd.eval(root, a.bits(lambda *row: row[slot] ^ sign,
                        lambda b: int(guard[b])))) for sign in (0, 1))
            yield slot + 1, guard, word(g), word(c)


def replay(keep, bank, golds, candidates):
    import preflight
    families, probabilities, pairs = [], [], []
    for name, s in bank.items():
        assert recognize(s, golds[name]) == ("inside", s["form"], s["bits"])
        witness = representative(s, s["bits"] + s["constants"])
        assert preflight.exact(s, golds[name], witness)["equivalent"]
    for r, ast in zip(keep, candidates):
        s = bank[r["id"]]
        assert s["gold"] == r["gold"]
        d, form, mask = recognize(s, ast)
        loose, form2, mask2 = recognize(s, ast, True)
        with ordered(s, golds[s["id"]], ast) as (a, g, c):
            def word(t, neg):
                return a.coordinate(t, negative=neg) + a.constants(t)
            neg = s["form"] == "negative"
            target = word(g, neg)
            observed = word(c, neg)
            assert word(g, False) == target == r["target"] == s["bits"] + s["constants"]
            assert word(c, False) == r["uniform_observed"] == observed == r["observed"]
            diff = g != c
            assert diff == (r["label"] == "different")
            m5 = int(diff and observed[:5] == target[:5])
            m7 = int(diff and observed == target)
            if diff:
                assert (m5, m7) == (int(r["miss5"]), int(r["miss7"]))
            if loose == "inside":
                assert mask2 == observed[:5] and FORM[observed[5:]] == form2 and not m7
            ref = representative(s, observed)
            # Compare on full semantics. Equality with the source and literal
            # family membership each already supply an explicit representative.
            representable = not diff or loose == "inside"
            if not representable and ref is not None:
                for mask_for_order in dict.fromkeys([observed[:5], s["bits"]]):
                    try:
                        representable = preflight.exact(dict(s, bits=mask_for_order), ref, ast)["equivalent"]
                        break
                    except RuntimeError as err:
                        if not str(err).startswith("BDD "):
                            raise
                else:
                    raise RuntimeError((r["model"], s["id"], r["candidate"], observed))
            assert representable or (loose != "inside" and diff)
            assert not (m7 and representable)
            base = dict(model=r["model"], id=s["id"], source_form=s["form"])
            families.append(dict(**base, structural=d, form=form, mask=mask,
                commute=loose, commute_form=form2, commute_mask=mask2, label=r["label"],
                representable=int(representable),
                target=target, observed=observed, miss5=m5, miss7=m7))
            if not m5:
                continue
            # All other changes have already been detected by the shared five tests.
            bdd = a.bdd
            xor = bdd.neg(bdd.apply("iff", g, c))
            separating = bdd.count(xor, a.n)
            total = 1 << a.n
            assert 0 < separating <= total
            p = Fraction(separating, total)
            detect = 1 - (1 - p)**2
            probabilities.append(dict(**base, constants=1-m7, table_bits=a.n,
                separating=separating, interpretations=total, single_exact=str(p),
                pair_exact=str(detect), pair_decimal=format(float(detect), ".14g")))
            for j, guard, left, right in alternative_pairs(a, g, c):
                pairs.append(dict(**base, argument=j, guard=guard, guard_declared=int(s["has_s"]),
                                  gold=left, candidate=right, detected=int(left != right)))
    return families, probabilities, pairs


def summarize(families, probes, pairs):
    groups = []
    for screen in ("structural", "commute"):
        for model in (*MODELS, "all"):
            for side in ("inside", "outside"):
                sub = [x for x in families if (model == "all" or x["model"] == model)
                       and (x[screen] == "inside") == (side == "inside")]
                groups.append(dict(screen=screen, model=model, group=side, n=len(sub),
                    equivalent=sum(x["label"] == "equivalent" for x in sub),
                    different=sum(x["label"] == "different" for x in sub),
                    missed5=sum(x["miss5"] for x in sub), missed7=sum(x["miss7"] for x in sub)))
    grid = []
    for j in range(1, 7):
        for guard in ("00", "01", "10", "11"):
            sub = [p for p in pairs if p["argument"] == j and p["guard"] == guard]
            assert len(sub) == len(probes)
            found = sorted(x["id"] for x in sub if x["detected"])
            grid.append(dict(argument=j, guard=guard, caught=len(found), cases=" ".join(found)))
    hist = Counter(p["caught"] for p in grid)
    expected = sum(Fraction(x["pair_exact"]) for x in probes)
    added = sum(x["constants"] for x in probes)
    changed = sum(x["label"] == "different" for x in families)
    first = changed - len(probes)
    stats = dict(archive_sha256=DIGEST, certified=len(families), changed=changed,
        coordinates=first, constants_added=added, total_with_constants=first+added,
        uniform_expected_extra_exact=str(expected), uniform_expected_extra=float(expected),
        uniform_total_percent=float(100*(first+expected)/changed),
        constant_minus_uniform_pp=float(100*(added-expected)/changed),
        projection_histogram=dict(sorted(hist.items())),
        projection_mean_extra=sum(g["caught"] for g in grid)/len(grid),
        screen=dict(Counter(x["structural"] for x in families)),
        commute=dict(Counter(x["commute"] for x in families)),
        representable=sum(x["representable"] for x in families))
    return groups, grid, stats


def main():
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", help="Re-elaborate with Lean 4.19.0, e.g. --lean lean")
    parser.add_argument("--write", action="store_true", help="Regenerate instead of comparing")
    args = parser.parse_args()
    with TemporaryDirectory() as td:
        tmp = Path(td)
        keep = inputs(tmp)
        sys.path.insert(0, td)
        import design
        bank = {s["id"]: s for s in design.load()}
        golds, candidates = expressions(keep, bank, args.lean, args.write)
        print("Checking all 128 sources and 303 certified returns...", flush=True)
        families, probes, pairs = replay(keep, bank, golds, candidates)
        groups, grid, stats = summarize(families, probes, pairs)
        for name, data in (("family_cases", families), ("family_counts", groups),
                           ("uniform_pairs", probes), ("literal_cases", pairs),
                           ("literal_summary", grid)):
            save(name + ".csv", csv_bytes(data), args.write)
        save("summary.json", (json.dumps(stats, sort_keys=True, indent=2) + "\n").encode(), args.write)
        print(json.dumps(stats, sort_keys=True))
        print("Regenerated follow-up tables." if args.write else "All follow-up checks passed.")


if __name__ == "__main__":
    main()
