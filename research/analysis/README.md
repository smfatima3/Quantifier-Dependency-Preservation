# CPU follow-up to the Lean–English study

All reported results here re-use the existing runs. No models were called. All filters and the application of two constant probes to earlier errors are retrospective. The completed held-out experiment is in the repository’s validation directory.

## Reproduce

Use Python 3.11 or newer without optimization flags. Set the final argument of each command to the **analysis** directory from the original repository, which must contain its data ZIPs, SHA256SUMS, statistics and model_analysis directories. From this directory use

    python audit.py ../../analysis
    python benchmark.py ../../analysis --lean lean --rounds 3

The benchmark additionally requires Lean 4.19.0 with Std. A path to its executable works in place of "lean". Either script accepts --out DIRECTORY and defaults to results next to the script. To preserve the measured times, choose a fresh output directory when rerunning.

The three source ZIPs are verified against SHA-256 hashes in audit_common.py. The item and sensitivity tables are checked against the original study manifest. The scripts read the input archives without executing archived Python. The benchmark compiles declarations from the pinned certificate ZIP in a temporary directory.

## How many correct-start errors survive both extra probes?

Of 34 distinct inequivalent typed items from correct starts, 20 passed the full coordinate suite. The additional probes detected 12 of the 20. **Eight remain undetected**. Of 82 injected-start differences, two passed the coordinates and one still matched after the extra probes. Both analyses condition on a typed, certified difference. A match does not establish semantic fidelity outside the fixed-role family.

| Design | Correct start, missed by coordinates | Correct start, still missed | Injected start, missed by coordinates | Injected start, still missed |
|---|---:|---:|---:|---:|
| Entire translation archive | 20/34 | 8/34 | 2/82 | 1/82 |
| Matched settings, round 1 | 7/11 | 2/11 | 2/72 | 1/72 |
| Matched settings, rounds 1–2 | 15/20 | 6/20 | 2/82 | 1/82 |
| Rounds 1–2 excluding exact echoes of the inserted error | 15/20 | 6/20 | 2/75 | 1/75 |
| Rounds 1–2, D and E at 64 tokens | 6/8 | 1/8 | 0/32 | 0/32 |

The original design includes six natural rounds, two injected rounds and additional natural-start robustness variants. The aligned comparison uses identical model, source, arm, budget, base variant and round indices for each start. Across the first two rounds there are 832 scheduled positions per starting condition, including the 128 in the D/E-only row. Matching the schedule does not force the same outputs or error mix. The echo exclusion removes candidates matching the source's prescribed incorrect string after whitespace normalization, in either condition. Binder formatting variants may remain.

When each of the eight underlying sources is omitted in turn in the original design, the coordinate miss fraction ranges from 50.0 to 70.0 percent among correct-start errors and from 1.4 to 2.9 percent among injected-start errors. These ranges measure source sensitivity. The observed errors, their spellings and the repeated outputs are correlated. These data do not identify a causal effect of the starting condition.

At the checkpoint level, correct-start misses fell from 121 to 29 of 141 typed differences. Injected-start misses fell from four to two of 426. The counting unit for distinct items is the original triple of source, variant and cleaned candidate text. The separate analysis of semantic deduplication uses a different unit.

- results/probe_starts.csv summarizes each condition and both counting rules.
- results/probe_by_model_and_source.csv also breaks down the items by model and source. Cells with no typed candidates are absent. Empty rates denote no certified differences.
- results/probe_leave_one_out.csv gives source-omission results.
- results/probe_occurrences.csv links each of the 138 missed checkpoints across translation and reconstruction to its item identifier and both constant-test outcomes. It joins the original archive to the fixed proof outputs for the 32 residual items. The two added probes were applied only to coordinate matches that were already certified different.

## Transfer with literal targets removed

Both arms initially see the correct working statement. The comparison addresses extra access to that statement through the memory channel. No lexical filter can guarantee absence of all target information. We describe these subsets by what was removed.

The analysis inspects 1,872 archived memory records for 156 paired trajectories across two overlapping cohorts. It reproduces all 72 original transfer comparison rows. Each cell below gives the number of sources with six original whole-statement certificates in D / E. The literal screen rejects **both** arms whenever either initial record contains the full reference after whitespace normalization.

| Fixed record, matched archive | Sources | Qwen | DeepSeek | Rho | InternLM |
|---|---:|---:|---:|---:|---:|
| All | 12 | 7 / 2 | 8 / 3 | 5 / 3 | 2 / 1 |
| No literal target | 10 | 5 / 1 | 6 / 2 | 3 / 3 | 1 / 0 |
| No literal target and explicit existential | 5 | 1 / 0 | 2 / 1 | 3 / 1 | 1 / 0 |
| No literal target or complete body | 8 | 4 / 1 | 4 / 1 | 1 / 2 | 1 / 0 |

The full-target exclusions remove x24 and x26 from the matched fixed set. Removing copies of the entire remaining body also excludes x10 and x14. With ten retained sources, Qwen and DeepSeek each had four D-only successes and no E-only successes, giving an unadjusted exact paired p-value of 0.125. Across those ten sources no original checkpoint received W, a proof of inequivalence, for either record in any model. Most failures were unresolved. Higher counts indicate more six-round certifications. These contrasts cannot establish a reduction in confirmed mathematical errors.

The larger fixed cohort contains the twelve matched statements. Dropping the six verbatim records leaves Qwen at 14 / 1 and InternLM at 3 / 4 out of 27. Excluding every source already in the matched fixed cohort as well leaves 17 sources with 9 / 0 and 2 / 4 respectively. The disjoint sources belong to the existing study. They are not a new prospective test. Applying the stricter body screen to the larger cohort retains 22 sources with 10 / 1 and 1 / 2.

In the matched rolling cohort, only four of 20 model–source pairs initially contain the target in memory. Twelve of 20 contain it somewhere during six rounds after whitespace normalization. Fifteen of 20 match the more permissive normalization described below. These are paired exposures, counted once per model–source pair if either record matches. Excluding later exposures conditions on outputs generated during the trajectory. The retained sets can be empty and differ by model. They are diagnostics only.

### Filter and statistic definitions

- Initial clean removes the exact whitespace-normalized target. Initial clean exists and initial clean no exists partition that subset according to the existential symbol in the target.
- Initial clean no body also removes a contiguous copy of the entire remainder after stripping all consecutive leading quantified binders. The comparison tokenizes words and punctuation, strips simple integer and natural-number type annotations, and discards grouping parentheses and commas. Nested quantifiers inside the body can remain. Initial clean no half excludes a contiguous run covering at least half the reference tokens with punctuation intact.
- All rounds clean applies the type- and grouping-insensitive normalization to the full reference over all six memory states. The corresponding exists, no body and no half rules add the indicated filter. Larger only removes sources shared with the matched archive within that condition.
- The screens use literal string and token comparisons. They do not match general paraphrases, arbitrary variable renamings or semantically equivalent rewrites. The thresholds are exploratory.
- Strict keeps the original response policy. Single block reuses the earlier retrospective one-code-block labels with later inputs frozen. Exact p-values are two-sided conditional binomial tests on the discordant sources. The new p_holm column is a descriptive adjustment across all 244 nonempty rows in this transfer-only audit, including duplicate statistics and overlapping subsets. It does not replace the original 20- or 504-row adjustments. No test is reported for an empty subset. The leave-one-out columns give the smallest and largest percentage-point gaps over deletions of a single retained source.

The raw records and screen decisions are in results/transfer_memory_rounds.csv and results/transfer_pairs.csv. Complete statistics, retained source IDs, discordances and checkpoint status counts are in results/transfer_sensitivity.csv. The original-reader, fixed-record subset is copied to results/transfer_fixed.csv. Input checks are summarized in results/transfer_checks.json.

## Verification cost

The matched benchmark uses the 214 distinct typed source–variant–candidate items in the round-trip portion, including all 98 verified equivalences and 116 verified differences. It replays existing successful Lean proofs. It does not measure locating a counterexample, failed tactics, model inference or discovering a missing manual proof. The reference signatures are already known.

Each timing starts one Lean 4.19.0 process with -j1 on one prebuilt Lean file. Files use separate namespaces for items. The full route uses the archived certificate for each original expression or the matched supplementary theorem and its definitions. The coordinate route replays proofs of all 752 candidate bits. The staged route replays coordinates in input order until the first difference, skips whole-statement checking for those 94 items and replays the whole certificate for the remaining 120. That route uses 655 individual bits. The staged files are prepared from archived outcomes before timing. They model proof replay after a decision path is known. They do not include orchestration costs or independently selecting that path.

The coordinate route alone misses 22 of 116 distinct differences and cannot certify the 98 equivalences. Only the full and staged routes support the complete verdicts for these data. Startup and Std import are included. An import-only file is measured as a reference. After one import-only warmup, the three nonempty routes rotate order across three repetitions. The host was shared with concurrent work. Wall-clock figures are descriptive and machine-specific.

The timings directory contains the item/route manifest, generated file hashes, Lean version, individual wall-clock times and the median and range. The temporary Lean inputs can be recreated with the source and make_cases functions in benchmark.py. Repeated times are expected to differ.
