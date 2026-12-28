# Where the guarantee applies and how to spend two more queries

These are **post hoc CPU analyses** of the original five-input validation. The responses, strict reader, primary labels, five coordinates and two constants are unchanged. The two comparisons were designed after the seven misses were known. They describe this finite archive. They give no independent estimate of how a newly selected pair will perform.

## Reproduce the analysis

Run from the root of the repository or extracted anonymous supplement with Python 3.11 or later. No GPU, network connection or third-party Python package is needed.

~~~sh
python -B validation/followup.py
python -B check_paper_counts.py
~~~

The first command checks the pinned evidence archive, replays the 303 certified terms from the saved syntax, recomputes both analyses and compares all tables byte for byte. The second checks the reported counts and verifies the seven separating-table counts against independent combinatorial formulas. To regenerate the syntax from the archived text, install Lean 4.19.0 and run the following.

~~~sh
python -B validation/followup.py --lean lean
~~~

This checks the syntax export before replay. To write fresh tables in a separate checkout, add `--write`. The optional Lean step elaborates the 128 sources and 303 certified returns, including their public predicate binders. The earlier proofs of each original verdict are in the unchanged evidence archive. The additional counts are exact CPU computations. We did not formalize these new counts as Lean theorems.

## 1. A structural test for the fixed-role family

The selection rule includes exactly those model–source pairs with a certified strict verdict. The other 209 attempts remain unclassified. The structural function reads the source signature, designated witness slot and candidate's Lean expression. It does not inspect the verdict, probe answers or reference dependency mask.

* After the public binders, require a prefix of five universal Boolean inputs and one existential Boolean witness in any order.
* Require one occurrence of each of the six variables in the six arguments of R. The witness must occupy the source's witness position. Universal input names are immaterial. The permission bit for an input slot records whether its variable precedes the existential.
* Accept any of the four matrices from Table 1 expressible in the public signature. When S occurs, it applies to the witness. The conjunction in the strict rule has R on the left. The implication is a Lean function binder, so its consequent uses shifted variable indices.
* Ignore grouped binders, parentheses removed by elaboration and bound-variable names. The sensitivity rule also permits reversed conjuncts. It performs no other simplification.

| Model | Inside | Changed | Missed by 5 | Missed by 7 | Outside | Changed | Missed by 5 | Missed by 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Qwen | 105 | 1 | 0 | 0 | 7 | 1 | 1 | 0 |
| DeepSeek | 52 | 3 | 0 | 0 | 63 | 49 | 4 | 2 |
| Rho | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| InternLM | 68 | 2 | 0 | 0 | 7 | 4 | 2 | 1 |
| **Total** | **225** | **6** | **0** | **0** | **78** | **55** | **7** | **3** |

The strict grammar covers 225/303 (74.3%) certified returns. All six changes inside it altered permission bits. The first failed checks for the other 78 were a different binder domain (2), an incompatible prefix (45), an unrecognized matrix (12) or a misplaced witness (19). Twenty-three of these 78 returns were equivalent. Failing the grammar alone cannot establish an error.

Allowing commuted conjunction adds InternLM v120. This changes implication to conjunction. The relaxed syntax admits 226 cases, including seven changes. The coordinates miss one and the constants recover it.

### Separate semantic check

The uniform probes use equality for every source form. The historical convention uses disequality on negative sources. All 303 words coincided under the two conventions in this archive.

For each return, Theorem 2 gives at most one possible family representative from the uniform answers. A guard-dependent form requires a declared S. The script checks a canonical representative for all 128 references. Source equivalence or recognized syntax already certifies representability for some returns. For the remaining cases it uses full Boolean decision diagrams to compare with the only possible representative. Agreement on seven bits alone never earns equivalence. Different variable orders affect only diagram size. Resource exhaustion raises an error.

In all, 253 returns have a family representative, including 28 outside the strict grammar. The latter consist of the 23 equivalent returns and five changed returns. Of the 11 changes with a representative, two passed the coordinates and none passed all seven tests. Of the other 50 changes, five passed the coordinates and three passed all seven. This secondary description uses probe answers to narrow the search. It is separate from the outcome-independent structural split.

## 2. A common budget of five coordinates plus two tests

The five coordinates detect 54 of the 61 verified changes. An additional pair can only help on the other seven. We keep the five coordinates fixed and give both sides of each comparison the same public interpretation. A mismatch on either added query counts once. The budget counts truth queries, excluding the cost of computing them.

| Extra pair | Additional detections out of seven | Total among 61 |
|---|---:|---:|
| Original constants | 4 | 58 (95.08%) |
| Independent uniform tables, exact expectation | 2.6875 | 56.6875 (92.93%) |
| Equal-weight mean of 24 projection pairs | 3.125 | 57.125 (93.65%) |
| Highest observed projection count, selected post hoc | 5 | 59 (96.72%) |

### Uniform interpretations

Draw each truth-table entry independently with probability 1/2. The public signature has 64 Boolean entries for R and, when declared, two entries for S. Each of the two interpretations is drawn independently with replacement. For each case, let p be the fraction of all assignments making the source and return differ. Count satisfying assignments of their exclusive disjunction, accounting for skipped diagram levels. The probability of detection is 1 − (1 − p)². Summing gives the expected number of additional detections. It requires no independence assumption across examples. No random seed, Monte Carlo sampling, significance test or fitted distribution is involved.

| Case | Constants catch it | Probability for two uniform probes |
|---|---|---:|
| Qwen v052 | Yes | 1.479 × 10⁻⁸ |
| DeepSeek v122 | No | 0.74999998 |
| DeepSeek v095 | Yes | 0.9999999994 |
| DeepSeek v009 | Yes | 5.804 × 10⁻¹¹ |
| DeepSeek v016 | No | 1.863 × 10⁻⁹ |
| InternLM v120 | Yes | 0.93750000 |
| InternLM v032 | No | 1.863 × 10⁻⁹ |

A uniform predicate is rarely true everywhere. The constants therefore probe some very unlikely events. Conversely, they cannot expose the asymmetric guard in v122. The difference of 2.15 percentage points compares an observed count to a distribution-specific expectation on these cases.

**Independent counting check.** Each visible assignment defines a block of hidden input assignments. If there are two possible witnesses and h hidden assignments per witness, the number of blocks with an all-one witness row is 2·2ʰ − 1. The formulas in the repository's count checker follow by considering the following cases.

* v052 compares all-one and all-zero witness rows over four blocks of eight hidden assignments. Each block has 511 possibilities for one condition, two satisfying both.
* v009 permits one extra block pattern, the all-zero block, at each of four visible assignments. This changes 511 choices to 512.
* v095's return is always true. Its source succeeds for 3³² tables when S is everywhere true and 2³² for each one-sided S.
* v120 differs for all R with S everywhere false and, for each one-sided S, all R except those satisfying the single allowed witness everywhere.
* v122 differs only under one-sided guards. For each, the return requires an all-one row in each of eight blocks of four hidden assignments, with 31 choices per block.
* v016 compares two perpendicular ways to group four blocks of sixteen cells. For disagreement, one partition requires all-one rows and the other has a row with neither block all ones. Accounting for both directions gives 4·(2¹⁶ − 1)². For v032 the all-zero requirement is on a row versus a column of the same four blocks, giving the same count.

### Simple structured alternatives

For each public R argument position j from 1 to 6, one probe sets R(z) to zⱼ and the other to its complement. The four guard columns list S(0), S(1), fixed across each pair. The guard is ignored when absent. Hence guard settings duplicate individual tests on unguarded sources. Each column and row combination is a common policy applied to all cases.

| Position | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 1 | 4 | 5 | 5 | 3 |
| 2 | 3 | 4 | 4 | 2 |
| 3 | 3 | 4 | 4 | 2 |
| 4 | 2 | 3 | 3 | 1 |
| 5 | 2 | 3 | 3 | 1 |
| 6 | 4 | 4 | 4 | 2 |

Fourteen pairs detected fewer than four changes, eight tied and two detected five. Both leading pairs found v016, v032 and v122, which the constants missed, but lost v009 and v052. These pairs are alternatives for empirical detection and do not inherit the four-form identification guarantee of the constants. The best count was selected on the same seven cases.

## Files

* [Structural classifications](family_cases.csv) and [counts by model](family_counts.csv) with a separate commuted-conjunction sensitivity check.
* [Exact probabilities](uniform_pairs.csv) with assignment counts and rational values. Import bit strings as text.
* [All 168 pair-by-case comparisons](literal_cases.csv) and [24 totals](literal_summary.csv).
* [Summary](summary.json), [Lean expression export](terms.json) and [reproduction code](../followup.py).
