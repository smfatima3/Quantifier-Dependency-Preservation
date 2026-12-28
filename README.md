# Quantifier Dependency Preservation and Semantic Equivalence in Lean–English Round-Trip Translation

[Read the paper](paper/paper.pdf) · [Explore the counterexamples](https://smfatima3.github.io/Quantifier-Dependency-Preservation/) · [Check the proofs](research/lean/) · [Download the data](validation/) · [Edit the LaTeX](paper/main.tex)

Can a translation preserve which inputs a witness may use and still change the statement? This repository contains the Lean proofs, four-model experiment, archived responses and CPU analyses used to answer that question.

## What the tests can guarantee

For a known positive-form reference, deciding whether one witness has exactly the specified permissions takes at most two binary queries. With multiple witnesses the allowed tests matter. For an off-diagonal permission matrix on *n* witnesses and *n* inputs, the specified parity-and-rectangle scheme needs *n* + 1 queries while two unrestricted queries suffice. See the [Lean proofs](research/lean/) and [CPU analyses](research/CPU_REPORT.md).

## Validation on 128 new statements

Four models each translated the same 128 five-input statements from Lean to English and back once. **Of 61 certified changes, five coordinate tests missed seven. Two additional constant tests caught four of those seven.** The [interactive cases](https://smfatima3.github.io/Quantifier-Dependency-Preservation/#example) show all seven answers and their Lean counterexamples.

| Model | Equivalent | Changed | No verdict | Missed by five | Missed by seven |
|---|---:|---:|---:|---:|---:|
| Qwen | 110 | 2 | 16 | 1 | 0 |
| DeepSeek | 63 | 52 | 13 | 4 | 2 |
| Rho | 0 | 1 | 127 | 0 | 0 |
| InternLM | 69 | 6 | 53 | 2 | 1 |
| **Total** | **242** | **61** | **209** | **7** | **3** |

The strict reader reached a verdict on 303 of 512 returns. Only one Rho response received a strict verdict. The gain of 6.56 percentage points describes the observed changes. It cannot establish a model ranking.

### Two follow-up analyses on the same returns

The strict fixed-role grammar of Theorem 2 covered **225 of 303** certified returns. Coordinates caught all six changes in that group. Among the other 78 returns, 55 changed meaning. Seven passed the five coordinates, and three also passed the constants. The 209 unresolved attempts remain unclassified.

For the same two extra queries, the constants caught **4 of 7** misses. Two uniform random truth tables would catch **2.69 in expectation**. Across 24 pairs that test one argument and its complement, the mean was 3.125, with two pairs catching five. Those two pairs found all three misses left by the constants but lost two other cases. Both analyses are retrospective. [Read the methods and inspect the cases](validation/followup/README.md).

[Read the new analysis](validation/QDP128_Results.md) · [Results CSV](validation/QDP128_Primary.csv) · [Download all validation records and proofs](validation/QDP128_Results_and_Evidence.zip) · [LaTeX package](paper/MathAI_2027_Anonymous_LaTeX.zip) · [Anonymous supplement](paper/MathAI_2027_Supplement.zip)

To check the published numbers across both studies, run the following in a full checkout with Python 3.11 or newer. See the [CPU guide](research/) and [validation guide](validation/) to replay the Lean proofs.

~~~sh
python -B check_paper_counts.py
python -B validation/followup.py
python -B research/lean/check.py
~~~

## A small example

Compare these two Boolean statements.

~~~lean
∃ b : Bool, ∀ h : Bool, R b h
∀ h : Bool, ∃ b : Bool, R b h
~~~

Set the relation to equality. The first statement asks for one bit equal to every possible input. The second lets the witness copy the input. A coordinate test exposes the difference.

Now keep the first prefix and change the body to its negation. Under the equality test, both statements are false. Setting the relation to constant true separates them. [Explore a real omitted negation](proofs/certificates/1e89e2dffb234158498b4afe2091d65a49b1abe13c12c0460118a11639116d41.lean).

For one Boolean witness and *m* inputs, *m* binary queries identify any permitted input set when the matrix is fixed. With fixed argument roles and four possible matrix forms, *m* + 2 queries suffice and are optimal in the worst case. The [matrix proof](analysis/extension/Matrix.lean) formalizes the identification and equivalence results. The paper gives the counting argument.

## Original archive of repeated translations

We used Qwen2.5-Coder-7B-Instruct, DeepSeek-Math-7B-Instruct, Rho-Math-7B-v0.1 and InternLM2-Math-Plus-7B. The Boolean round trips used eight matched source statements. Single-step reconstruction used twelve. The full matched study also includes transfer, giving 5,872 scheduled checkpoints across the four models.

| Boolean evaluation | Scheduled | Well-typed | Distinct verified differences | Missed by coordinates | Missed after two extra tests |
| --- | ---: | ---: | ---: | ---: | ---: |
| Round trips | 4,192 | 2,432 | 116 | 22 | 9 |
| Reconstruction | 864 | 447 | 100 | 11 | 3 |
| Pooled | 5,056 | 2,879 | 203 | 32 | 12 |

Each distinct item is a source, variant and cleaned candidate. Overlap across tasks and models is removed when pooling. The extra tests were applied retrospectively. They have a completeness guarantee only within the fixed-role family in the paper.

Grouping equivalent rewrites within each source and variant leaves 37 inequivalent round-trip meanings. Coordinates missed 11 and the constants caught six. These are retrospective results on repeated outputs.

The coordinate tests missed 20 of 34 distinct differences after correct starts and 2 of 82 after injected errors. Compact dependency records showed no consistent advantage over information-matched English. The [20 main paired comparisons](analysis/statistics/results/main20.csv) all have Holm-adjusted p-values above 0.05. The small samples leave wide intervals.

## Reproduce the original archive

Run from the repository root with **Python 3.11 or newer**. The first command uses only the standard library.

~~~sh
python analysis/reproduce.py --tables-only
~~~

For the full check, put **Lean 4.19.0** on your path. This verifies the archived certificates and new proofs, regenerates the statistics, taxonomy, model breakdown and constant tests, and compares the outputs with the distributed files.

~~~sh
lean --version
python analysis/reproduce.py
~~~

The replay uses temporary files and needs no GPU, model weights, accounts or network calls. Preserve the byte contents of the three input ZIPs. For a fresh generation run, see the [model sources and original environments](generation/README.md). The archived inference notebooks are historical. The matched results use the corrected Rho stopping rule.

## Find the evidence

| Question | Files |
| --- | --- |
| What is the paper's exact claim? | [PDF](paper/paper.pdf) and [editable source](paper/) |
| What do the theorems cover? | [Permission sets](proofs/Permission.lean), [binary query bound](proofs/ProbeBound.lean), [four matrices](analysis/extension/) |
| What did each model return? | [Run archives](analysis/data/), [checkpoint labels](results/all_checkpoints.csv), [condition totals](results/all_conditions.csv) |
| How often did each check succeed? | [By model and task](analysis/model_analysis/results/model_by_task.csv), [per-source results](analysis/model_analysis/results/source_by_task.csv) |
| Which changes escaped detection? | [All 32 cases](analysis/taxonomy/coded_cases.csv), [individual proof files](proofs/), [constant tests](analysis/model_analysis/results/constant_tests.csv) |
| How were the memory arms and controls compared? | [Paired statistical methods](analysis/statistics/README.md), [all 504 contrasts](analysis/statistics/results/paired.csv), [control overlap](analysis/lit/README.md) |
| Where are prompts, generation code and assets? | [Generation guide](generation/README.md) and [reproduction guide](analysis/README.md) |

The evidence archive contains a superseded draft kept for checksum reproducibility. The current paper is in [paper/](paper/). The taxonomy is retrospective and has no independent human validation. The single-block reading analysis keeps later inputs fixed. The results do not identify a causal effect of model architecture.

## Project page and figures

Open [docs/index.html](docs/index.html) locally in a browser or visit the [interactive project page](https://smfatima3.github.io/Quantifier-Dependency-Preservation/). The page runs entirely in the browser. Run the following to refresh the case explorer, browsable proof copies and checkpoint tables from the archived data.

~~~sh
python build_site.py
~~~

The current figure is generated by the first command with ReportLab. The second command regenerates the two historical vector figures in analysis/paper.

~~~sh
python -B validation/draw_probes.py
python -B analysis/figures.py
~~~

## License

See the repository's [Apache 2.0 license](LICENSE). Bundled third-party files, conference styles, datasets and upstream model materials retain their original notices and terms. The model weights are distributed separately by their respective providers.
