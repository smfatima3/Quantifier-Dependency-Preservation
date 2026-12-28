# Additional analyses of the original archive

This report covers the retrospective study and the mathematical results. The separate [five-input validation](../validation/QDP128_Results.md) used all four models on 128 new statements. Its denominators differ from those below.

## 1. What survives semantic deduplication

A miss is a candidate certified inequivalent to the source that nevertheless matches every coordinate response. Each denominator below includes only adjudicated differences. The last two columns use different counting rules. In both columns the arrow shows the change after adding the two constant probes. These probes were chosen retrospectively.

| Archived condition | Distinct candidate texts | Distinct meanings within source and variant |
|---|---:|---:|
| Correct start | 20/34 → 8/34 | 10/20 → 5/20 |
| Injected error | 2/82 → 1/82 | 2/18 → 1/18 |
| All round trips | 22/116 → 9/116 | 11/37 → 5/37 |
| All tasks including reconstruction | 32/203 → 12/203 | 17/81 → 8/81 |

**The two constants detected 6 of the 11 missed round-trip meanings.** Five remained. The miss rate among the 37 inequivalent meanings fell from 29.7% to 13.5%, a 16.2 percentage point gain in detection. On the text-based count, the same addition caught 13 of 22 misses. The larger apparent count partly reflects repeated ways of writing the same error.

Among inequivalent meanings, coordinates missed 50.0% after a correct start and 11.1% after injection. The difference narrowed after semantic deduplication. The groups overlap, so adding their denominators or their misses would count one inequivalent class twice. The model runs also reuse sources. Do not treat these as independent samples or infer that injection causes the difference.

**Method.** Within each source and variant we compared the truth functions of elaborated expressions over every interpretation of their public Boolean predicates. Reduced ordered binary decision diagrams suggested the partition. Lean 4.19.0 separately checked all 214 equivalences to representatives and 281 judgments on distinguishing interpretations. Those judgments separate every one of the 308 within-group pairs of distinct representatives. The full set of 311 typed texts gives 97 classes. The 214 round-trip texts give 49 classes, of which 37 differ from their references. The grouping does not compare formulas from different sources. See semantic/results/assignment.csv, sensitivity.csv, paths.csv, Merges.lean and Separate.lean.

## 2. Matched starting conditions

Restrict both starts to the same model, source, record, budget, base variant and first two round indices. This gives 832 scheduled positions per condition. At the distinct-text level the coordinate tests missed 15 of 20 correct-start differences and 2 of 82 injected-start differences. After the constants, the counts were 6 and 1. Excluding exact echoes of the inserted error leaves 15/20 versus 2/75 before the constant tests. The comparison survives schedule matching and echo removal. The mix of mistakes can still differ.

Across the full original schedule, leaving out one underlying source at a time yields coordinate miss rates of 50–70% for correct starts and 1.4–2.9% for injected starts. Only eight underlying sources contribute to this check. Treat it as a sensitivity analysis. See analysis/results/probe_starts.csv and probe_leave_one_out.csv.

## 3. What the transfer results support after screening for copying

The endpoint is six whole-statement certificates on a source. D denotes the compact dependency record and E the information-matched English record. The entries are successes under D / E. The same source is removed from both arms if either record fails the stated screen.

| Fixed initial memory | Paired sources | Qwen | DeepSeek | Rho | InternLM |
|---|---:|---:|---:|---:|---:|
| Entire matched set | 12 | 7 / 2 | 8 / 3 | 5 / 3 | 2 / 1 |
| Remove exact target copies | 10 | 5 / 1 | 6 / 2 | 3 / 3 | 1 / 0 |
| Also remove full body copies | 8 | 4 / 1 | 4 / 1 | 1 / 2 | 1 / 0 |
| No exact targets, explicit existential only | 5 | 1 / 0 | 2 / 1 | 3 / 1 | 1 / 0 |

After exact target exclusion Qwen and DeepSeek each had four D-only successes and no E-only successes. The two-sided exact paired p-value is 0.125 for each before multiplicity correction. The stricter screen reverses Rho's direction. On the ten-source set there were no proved differences for either arm. Most failed certifications were unresolved. The evidence supports a descriptive comparison of certification rates. It cannot establish universal format superiority or a reduced rate of proved semantic errors. Rolling records can acquire target text later. The full audit checks 1,872 memory records, reproduces 72 previous comparison rows and reports Holm adjustment over 244 nonempty sensitivity comparisons. See analysis/README.md and analysis/results/transfer_sensitivity.csv.

## 4. How much proof replay cost

Median elapsed seconds across three runs on the same shared Windows host using single-threaded Lean 4.19.0. All routes use the same 214 distinct typed round-trip items.

| Route | Median | Range | What it resolves |
|---|---:|---:|---|
| Replay full proofs directly | 42.49 s | 41.89–50.72 | All 214 |
| Replay every coordinate | 76.95 s | 41.50–110.76 | 94 differences, 120 unresolved |
| Stop on first differing bit and replay a full proof otherwise | 114.38 s | 101.69–161.31 | All 214 |

Direct proof replay was fastest by median. Counting binary queries and timing Lean measure different costs. These timings use previously discovered proofs, prebuilt paths and a shared host. They exclude search, failed proof attempts, finding counterexamples and model inference. There is no basis here for a practical speedup claim. See analysis/results/timings.

## 5. What the theory adds

Theorem 3 distinguishes identifying an unknown permission set from verifying a specified one. On its positive one-witness family the latter needs at most two binary answers, and precisely two for a nonempty proper target. Theorem 4 treats simultaneous witnesses and establishes an exact rectangle-cover condition for a specified verifier. For the off-diagonal n-by-n example, that scheme needs n + 1 questions while the unrestricted optimum is two for n ≥ 2. Lean rebuilt all six modules in a clean directory and audited 19 conclusions. The proofs use only standard Lean axioms. See lean/checked.txt, theory.tex and NOVELTY.md.
