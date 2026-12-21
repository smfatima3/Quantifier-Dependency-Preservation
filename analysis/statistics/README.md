# Source-paired comparisons

## Reproduction

From this directory run the command below in Python 3.10 or newer. The script uses the standard library and neither executes archived code nor calls a model. It takes a study ZIP, an unpacked study directory, or one folder with copies of the four input CSVs listed in results/checks.json. SHA-256 checks fix the exact input versions.

    python -B paired_stats.py path/to/Quantifier_memory_revision.zip --out results

- results/main20.csv contains the 20 central comparisons.
- results/paired.csv contains the entire 504-row set, including these 20, and discordant source IDs.
- results/source_sequences.csv contains paired label strings ordered by round before applying the transfer subsets.
- results/checks.json records the input digests, family sizes and diagnostics.

The script verifies source counts and paired trajectories, the overlap of the larger and four-model sets at 64 tokens, all 120 prior paired count tables and their exact conditional tests, and all available D/E marginal success totals in the matched archive. It also checks interval symmetry, boundary cases and selected known test values.

## Endpoints

Each row compares compact (D) and explicit English (E) records on exactly the same sources, within a single model, condition, budget, reporting rule and endpoint. A source counts once per row. A natural, fixed or rolling trajectory succeeds when all six checkpoints receive F. Injected repair requires F at least once over two rounds. Direct and scaffold reconstruction have one checkpoint. Unsupported, unresolved, invalid and missing answers receive no success credit. A zero can thus mean the absence of a certificate.

Whole refers to the proposition, dependency to the original restricted scope classifier, and coordinate to direct agreement on the Boolean probes. Coordinate agreement alone is insufficient to certify a changed matrix. Strict uses the archived labels. Proofs_only extends whole-statement certification for originally typed candidates. Single_block inspects one admissible fenced expression from eligible unsupported responses. Both combines the last two changes. Direct_probes applies to the original typed candidates. Later model requests remain frozen in every analysis.

The moderate set is the matched four-model evaluation. Larger contains Qwen and InternLM, including the matched observations. No_literal removes a pair if either initial transfer record contains the full source expression. Has_exists retains sources containing an existential symbol. These are separate retrospective subsets. Dependence across rows is expected.

## Statistical specification

Let b and c count D-only and E-only successes among n source pairs. The paired risk difference in percentage points is 100(b−c)/n. Given m=b+c discordances, the two-sided exact McNemar p-value is twice the lower Binomial(m, 1/2) tail through min(b,c), capped at one. It is one with no discordances. This calculation uses the null of equally likely discordant directions under a model of independent, identically distributed source pairs.

The columns ci95_low_pp and ci95_high_pp report a pointwise conservative 95% interval for the paired risk difference. Let d denote the probability of a discordance and q the probability of a D-only win conditional on discordance. Then the effect in percentage points is 100d(2q−1). Compute a two-sided 97.5% Clopper–Pearson interval for d from m of n and a second for q from b of m, conditionally on m. Use [0,1] for q if m is zero. Each interval misses its target with probability at most .025, the second conditionally and hence also marginally. A union bound gives at least 95% simultaneous coverage of d and q within this comparison. The extreme values of the bilinear effect over the four corners of the resulting rectangle are the reported limits. The code inverts binomial tails by bisection. With zero discordances among eight pairs, the 95% interval is about [−42.18, 42.18] percentage points.

Holm step-down adjustment is shown for two retrospective families. The p_holm20 column covers the four models across five 64-token, all-source, strict comparisons each. These are dependency and whole-statement preservation, dependency and whole-statement injected repair, and fixed transfer of the whole statement. A blank entry falls outside this family. As a conservative sensitivity check, p_holm_full treats all 504 emitted comparison rows as one family. This includes 416 matched Boolean rows, 48 matched transfer rows and 40 larger-set rows. Repeated analyses of the same data remain distinct rows. The confidence intervals are pointwise and are not inverted from either family-adjusted test.

## Interpretation

The curated tasks supply no random sample of mathematical statements. Related templates and shared calls can weaken exchangeability across sources. These intervals and tests are exploratory reference calculations under the stated sampling model. They do not support population guarantees, independent replication across overlapping cohorts, equivalence from a tie or a causal effect of model architecture.

The smallest raw p-value in the central family is .0625 and all 20 Holm-adjusted p-values equal 1. The larger Qwen fixed comparison is 20/33 versus 3/33. With six literal targets excluded it becomes 14/27 versus 1/27, with 13 discordances favoring D and none favoring E. The latter estimate is +48.15 percentage points with pointwise 95% bounds [11.29, 70.43]. Its unadjusted p-value is .000244 and its 504-row Holm value is .123. Only the full 33-source Qwen comparison falls below .05 in this wider adjustment, appearing twice with identical results for the two output readers.
