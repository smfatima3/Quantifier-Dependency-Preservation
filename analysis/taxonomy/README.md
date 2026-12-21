# A taxonomy of differences missed by every coordinate probe

## Scope and method

We used the strict response grammar and supplementary whole-statement proofs. Among 5,056 Boolean checkpoints, 2,879 yielded typed expressions. The archive identifies 311 distinct combinations of source ID, source variant (original or renamed) and cleaned expression. Lean certified 203 combinations as different from the reference. In 32 of those 203 (15.8%), every coordinate test gave the same truth value as the source. These 32 combinations appeared at 138 checkpoints on seven source IDs. The transfer benchmark has no corresponding coordinate labels.

The deduplication key is textual. Expressions with different binder grouping, spacing, parentheses or type annotations may express the same proposition. Items 236 and 237, for example, differ in parenthesization. The 32 are distinct recorded combinations. They do not constitute 32 independent samples or 32 mathematically distinct types of error.

For this retrospective analysis, the source and candidate were compared side by side for each of the 32 cases. Each received the first applicable code below. The labels describe changes visible in formulas. They cannot identify a model's internal reasoning. Lean establishes the semantic difference and the coordinate truth values. Assigning the descriptive code is an interpretive step. No independent human coding or inter-rater reliability is claimed.

1. **P. Public predicate lost or rebound.** A supplied relation disappears or a local predicate binder shadows the supplied symbol. Item 128 removes R and replaces it with equalities. P takes precedence over added values. Five other expressions bind a new local R.
2. **W. Witness lost or reassigned.** The declared relation slot for the witness no longer receives an existentially bound variable. The variable is universal, is shadowed at its use, or a different argument becomes existential. Moving an intact existential across a universal alone does not qualify for W.
3. **N. Negation dropped.** The source requires the negation of R. Its occurrence becomes positive. All three such items preserve the witness slot. Reordering adjacent universal binders alone does not change meaning.
4. **C. Conditional altered.** A conditional becomes a conjunction, the implication is reversed, or its guard is applied to a different argument. Item 273 also shadows an input. Item 280 retains the entire original conditional and adds a second guard, so it enters V.
5. **V. Value constraint added.** The original relation condition remains and the candidate imposes a new restriction on Boolean values. Items 60 and 238 additionally move the witness binder. Inequality is a condition on values. Independence restricts the inputs available when choosing a witness.

## Results

The first seven numeric columns count distinct source-variant-expression combinations within their respective subsets. The last column counts all recorded occurrences, including cached outputs.

| Primary edit | Combined | Round trip | Reconstruction | Qwen | DeepSeek | Rho | InternLM | Checkpoints |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P. Public predicate lost or rebound | 6 | 2 | 4 | 0 | 2 | 0 | 4 | 15 |
| W. Witness lost or reassigned | 6 | 3 | 3 | 0 | 2 | 1 | 3 | 11 |
| N. Negation dropped | 3 | 1 | 2 | 0 | 1 | 2 | 0 | 7 |
| C. Conditional altered | 7 | 6 | 2 | 1 | 2 | 2 | 2 | 51 |
| V. Value constraint added | 10 | 10 | 0 | 6 | 2 | 0 | 2 | 54 |
| Total | 32 | 22 | 11 | 7 | 9 | 5 | 11 | 138 |

Round trips include the budget and robustness blocks. Reconstruction includes direct and scaffold tasks. Item 259 appears in both task groups. Within the selected 32 combinations, no item appears under more than one model. Across all 203 distinct differences, some appear under multiple models. Pool across the item key when aggregating. The code W in this table describes a witness edit. The separate outcome column W in the grading ledger means certified difference.

The 10 value restrictions arose in round trips, spread across four sources. Seven changes to conditionals all occurred on h11 and the three lost negations on h05. Collapsing every rendering within a source ID and primary edit gives 15 occupied source-by-code cells. This sensitivity check illustrates concentration rather than semantic equivalence within a cell.

| Source permission set | Distinct certified differences | All probes matched | Round-trip differences | Round-trip matches |
|---|---:|---:|---:|---:|
| No inputs | 90 | 22 | 69 | 15 |
| All inputs | 36 | 9 | 24 | 7 |
| Some but not all inputs | 77 | 1 | 23 | 0 |

Thirty-one of the 32 cases had a constant reference signature, either all zeros or all ones. Source identities and matrix families differ across strata. The round-trip mixed stratum contains only h06 and h09. The counts are descriptive and cannot establish that the size of a permission set causes an error.

## Examples

**Added value restriction, item 54.** The source requires one b satisfying R(b,k,h,y) for all inputs. The candidate also requires b to differ from k, h and y. The original and the candidate are false for every equality probe because a single bit cannot copy a freely varying input. With R constantly true the source is true, while the candidate fails when k equals b.

**Incorrect argument role, item 149.** In h06 the source chooses l after u and before b, v and e. The candidate instead chooses u after b, v, e and l. The four probes use S constantly true. Both formulas can realize l = u, since either variable can copy the other. Neither can realize l equal to b, v or e on every input. The two signatures therefore agree at 0001. Set R(b,v,e,u,l) to the proposition l = false and S constantly true. Choosing l = false satisfies the source. For the candidate, universal l may be true, and choosing u cannot repair it. The completeness theorem fixes the witness slot. This example changes that slot.

**Altered conditional, item 259.** The source uses S(c) → R(e,p,j,c), while the candidate uses S(c) ∧ R(e,p,j,c). All coordinate probes set S constantly true. Under that assignment the two bodies agree. With S constantly false and R constantly true, the implication is true and the conjunction is false.

## Reproduction

Use Python 3.10 or newer. Supply the original revision ZIP as an argument. The script checks the input SHA-256 and runs without a model, network, external packages or Lean installation. The certificate paths are relative to the root of the revision ZIP.

    python -B taxonomy.py Quantifier_memory_revision.zip --out results

- **taxonomy.py** contains the explicit item-level coding ledger. It checks the archive digest, joins keys and rounds, verifies exact item coverage, cross-checks formula text and coordinate declarations, and inspects the counterinterpretation in each referenced Lean file. For the original certificates it verifies hashes. It does not import or execute archive code. To recheck mathematical proofs with Lean 4.19.0, use the separate verification instructions in the original revision archive.
- **coded_cases.csv** contains all 32 formula pairs, primary edits, overlapping changes, coordinate signatures, separating arguments, and paths to the corresponding proofs. Read the signature as a string to preserve leading zeros.
- **occurrences.csv** maps all 138 checkpoints to items, models, task blocks, original and supplementary outcomes and certificates.
- **by_category.csv** gives item and checkpoint counts per task, model and primary edit. The denominators repeat within each task-model block and should not be summed across rows.
- **by_signature.csv** gives denominators and matches for each reference permission stratum.
