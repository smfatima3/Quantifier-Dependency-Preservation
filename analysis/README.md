# Quantifier Dependency Preservation and Semantic Equivalence in Lean–English Round-Trip Translation

CPU analysis supplement for the anonymous MathAI 2027 manuscript. The final manuscript and editable conference project are distributed separately. The analyses reuse saved responses, with no new GPU generation or model download.

## Reproduce the reported analyses

Extract this ZIP to a local directory with a short path. Use Python 3.11 or newer with assertions enabled. For the full check, put Lean 4.19.0 on the executable search path. Only Lean's standard library is used. Run from the top level.

    python reproduce.py

The driver checks file digests, regenerates the paired statistics, taxonomy, model breakdown, control overlaps and two constant tests in a temporary directory, and compares the results with the included files. It checks the matrix extension, then runs the original Lean verifier on the frozen evidence. This includes the 357 original files, four extra paired-analysis certificates, the probe tests, theory and supplemental proofs. The verification checks archived proofs and results. It does not retrain a model, re-decode outputs or perform independent human annotation.

For a standard-library check without Lean, run the following. It skips the two extra constant tests and the Lean replays.

    python reproduce.py --tables-only

The optional figure generator was tested with ReportLab 5.0.0. It reads the included CSVs and writes two vector PDFs to a new paper directory. Copy them into the LaTeX project to update the figures.

    python figures.py

## Where each result comes from

- **Theorems and Table 1**. The extension directory contains Permission.lean and Matrix.lean. The evidence archive also contains ProbeBound.lean, Examples.lean and the original permission proof. The general identification and equivalence results are formalized. The paper gives the additional counting step for the four-matrix lower bound.
- **Design and Table 2**. See the corrected four-model archive under run/plan.json, run/design.json, assets/bank.json and run/analysis. The 494 trajectories per model give 1,468 scheduled checkpoints each. These include 1,048 translation, 216 reconstruction and 204 transfer checkpoints.
- **Table 3 and Figure 1**. The model_analysis/results directory contains counts by model and task, individual paired expressions, source breakdowns and the leave-one-source-out calculation. Rows called natural include the correct-start robustness variants. A pooled row deduplicates across all included models. Counts need not add across overlapping rows.
- **Table 4**. The taxonomy directory contains the 32 decisions, 138 occurrences, a single primary edit for each item, coding priorities, flagged secondary edits and proof locations. These are retrospective annotations. The category assignment is descriptive. Its reproducibility check validates the mapping and counts, without independently judging the labels.
- **Two constant tests**. The 80 Lean judgments for 32 missed candidates and eight references appear in model_analysis/results/ConstantChecks.lean. Match the item column in constant_tests.csv with coded_cases.csv. The separated flag is one for 20 pooled items and 13 of the 22 round-trip items. This analysis was designed after seeing the errors. Only the fixed-role four-matrix family has a completeness guarantee.
- **Figure 2 and the paired estimates**. The statistics directory contains 20 central tests, all 504 comparison rows, paired round sequences, exact tests, Holm adjustments and pointwise intervals. The README describes the estimand and sampling assumptions. Eight matched Boolean translation sources are the unit for the main comparisons. Checkpoints and overlapping archives are not independent replications.
- **Table 5 and the controls**. The original condition outcomes are in evidence/all_conditions.csv inside the evidence archive. The lit directory documents the four adaptations and gives per-source overlap and token totals. These controls represent specific encoders. The study does not reproduce the original papers' training setups or end-to-end benchmarks.
- **Table 6**. Filter evidence/all_conditions.csv to block scaffold and use the whole column. Compare each memory or conflict entry with the matching minus_edge condition. The copy control has the full source.
- **Table 7**. The evidence archive contains evidence/all_checkpoints.csv, the InternLM audit, and tokenizer replay outputs. The whole, proofs_only, extraction_only and both columns give the four policies. The tokenizer directory gives separate instructions for optional full tokenizer replay. That older audit additionally requires pinned tokenizer assets and Python dependencies, which are outside the standard CPU recheck.
- **Transfer**. See statistics/results/paired.csv and the original paired/tables/by_source.csv in the evidence archive for the literal-target indicator and retained source IDs. The larger evaluation reuses matched sources. Results with and without verbatim records must be interpreted separately.

## Frozen data and model interfaces

The data directory retains the three original ZIPs with their exact byte digests for traceability.

1. Quantifier_memory_revision.zip is the evidence snapshot used by the CPU scripts. It includes the historical internal manuscript and its source because those files belong to the hashed snapshot. That earlier draft is superseded by the separately delivered MathAI 2027 manuscript. Use the evidence, probes, paired, certificates and tokenizer directories for verification.
2. math4-rho-corrected-2ee266b403e2.zip contains the matched four-model data, corrected Rho output, original comparison for provenance, grader code, prompts and call databases. Use the corrected run directory for the paper. The original directory preserves the earlier Rho run with the stopping problem.
3. quantifier-L4-0ea8b6a3e798-complete.zip contains the larger Qwen and InternLM data, including the overlapping 33-statement fixed-transfer evaluation. Qwen was reused from an earlier run as documented by that archive. The paired subdirectory of the evidence snapshot documents optional reconstruction of the earlier paired tables from these two model archives.

| Model | Revision | Prompt interface |
|---|---|---|
| Qwen/Qwen2.5-Coder-7B-Instruct | c03e6d358207e414f1eca0bb1891e29f1db0e242 | System and user messages with chat delimiters |
| deepseek-ai/deepseek-math-7b-instruct | 0a5828f800a36df0fd7f0ed581b983246c0677ff | Single user message including the instruction |
| microsoft/rho-math-7b-v0.1 | 2a5cde912e9d19b54399a86e5e788a7c13531299 | Plain question completion with repeated-header stopping, line_header_v1 |
| internlm/internlm2-math-plus-7b | 2565e424cc6f83358e7a5aa19b639205fcdd173d | System and user messages from the pinned chat template |

All models used greedy generation. The main English and Lean generation limits were 112 and 160 new tokens. Full prompts and decoded outputs are in the calls tables of the run SQLite databases. Request reuse is recorded in links. The model archives contain the original environment records. Treat generated text as data. Only the reviewed Lean certificates and fixed probe definitions are used by the replay.

## Reading the results

For the Boolean round trips, Lean verified 116 distinct differences among 214 typed items. The coordinate checks missed 22. The two constants caught 13 of those, leaving nine. Including single-step reconstruction changes the denominator to 203 distinct differences among 311 typed items. The coordinate tests missed 32, the constants detected 20 more and 12 remained. One missed item occurs in both tasks.

The original memory comparisons keep all scheduled sources. Diagnostic proof additions and the one-block reading rule are retrospective. They leave later prompts fixed. Neither a small paired difference nor a large adjusted p-value establishes practical equivalence.
