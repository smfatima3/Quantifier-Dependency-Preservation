# What the dependency probes missed

**The two constant tests caught four of seven changes that all five dependency tests missed.** The three remaining changes passed all seven tests. These are concrete failures of semantic verification even when the dependency answers agree. All seven cases have Lean proofs of the changed meaning and of the probe answers.

## Five-input validation on 128 new Boolean statements

We asked four models to translate each Lean proposition into English and then reconstruct it from that English and its public signature. Each model saw the same 128 statements once. The two added tests were chosen in the earlier study and fixed before these generations. The bank covers all 32 possible sets of inputs visible to a single witness, once in each of four related forms. Earlier experiments used three or four inputs. This tests generalization to five inputs within those forms.

## Results under the strict reader

| Model | Verdicts | Equivalent | Changed (W) | No verdict | Missed by 5 (A/W) | Missed by 7 (B/W) | Gain in detection |
|---|---:|---:|---:|---:|---:|---:|---:|
| Qwen2.5-Coder-7B-Instruct | 112 | 110 | 2 | 16 | 1/2 | 0/2 | 50.00 pp |
| DeepSeek-Math-7B-Instruct | 115 | 63 | 52 | 13 | 4/52 | 2/52 | 3.85 pp |
| Rho-Math-7B-v0.1 | 1 | 0 | 1 | 127 | 0/1 | 0/1 | 0.00 pp |
| InternLM2-Math-Plus-7B | 75 | 69 | 6 | 53 | 2/6 | 1/6 | 16.67 pp |
| **Pooled (512 attempts)** | **303** | **242** | **61** | **209** | **7/61** | **3/61** | **6.56 pp** |

The strict reader gave a verdict on **59.2%** of scheduled outputs. It established a change in 61/512 attempts, including changes on 57 distinct sources. Among those 61 changes, the five coordinates detected 54 (88.5%) and the full suite detected 58 (95.1%). The four added detections span three models and four different matrix forms. The seven misses belong to seven distinct statements.

**Interpretation for the paper.** The earlier retrospective finding recurs on a new five-input bank with the probe suite fixed in advance. The added tests separate some semantically different statements that agree on every coordinate. Argument order and guard scope can still defeat the extended suite. The observations support using the probes to flag errors, with an independent semantic check when equivalence matters.

Confidence in a model ranking is limited. DeepSeek contributed 52 of 61 observed changes. Rho produced one strict verdict. No source received a strict verdict from all four models. This is a designed census of four related templates on shared sources, with one deterministic return per model and source. The pooled percentage is descriptive. Training-set overlap is unknown, and the design partly confounds matrix form with witness position. This exercise does not compare memory methods or measure recovery after an injected mistake.

## How the tests work

The five coordinate tests ask whether the witness can track each input in turn. We aligned the witness with its designated argument position and set the unary predicate to true where present. The negative form uses disequality in the original convention. The two additional tests set the relation first to always false and then to always true, with the unary predicate false. The seven answers uniquely label the designed sources after role alignment. A generated expression can leave this family.

The primary reader accepts one bare expression or a single complete fenced Lean expression with no surrounding prose. After a conservative syntax check, Lean 4.19.0 elaborates the term under the public parameters. A separate decision diagram compares truth across all interpretations of the public Boolean predicates. Each difference has a separating interpretation. A missing verdict covers responses for which this pipeline could not establish either outcome. We count such cases separately.

The results table uses **W** for outputs that changed meaning, **A** for those changes that matched all five coordinates and **B** for those that matched all seven. The incremental detection rate is **(A − B) / W**. The seven tests include the five, so any gain measures how many more observed differences the constants detect.

### Why a match can be misleading

- **Qwen v052.** The candidate drops a negation and introduces an unused universal binder. The five answers agree. With the relation always false, the negated source is true and the candidate is false. Their seven-bit answers are `1010010` and `1010001`.
- **DeepSeek v016.** The source places the existential witness in the first argument of the relation. The return puts a universally quantified input there. Both produce `1000001`. Let the relation hold exactly when its first argument is true. The witness can always be chosen true, but the universal input can be false.
- **DeepSeek v122.** The source tests a guard on the chosen witness. The return universally quantifies the guarded variable and binds a different witness inside the implication. Both produce `1101011`. Set the relation always false and let the guard hold just on true. In the source the witness can make the guard false. The return must also handle a true guard and fails.

The file **zero/WorkedExamples.lean** proves these separations and probe answers. **zero/probes/** gives a direct Lean check for every strict coordinate miss, including the ones the constants catch.

## Coverage and sensitivity

All 1,024 requests produced nonempty answers. Each model returned 128 English responses and 128 Lean responses. A response at the token limit can be incomplete. Reaching the cap does not by itself establish an error.

| Model | English at 160 tokens | Lean at 256 tokens | Unsupported by strict grammar¹ | Rejected by Lean¹ | Outside strict reader | Exact source in English |
|---|---:|---:|---:|---:|---:|---:|
| Qwen | 0 | 0 | 10 | 6 | 0 | 0 |
| DeepSeek | 0 | 0 | 1 | 12 | 0 | 6 |
| Rho | 107 | 67 | 124 | 3 | 0 | 0 |
| InternLM | 2 | 3 | 17 | 19 | 17 | 0 |

¹ Among responses passed to the strict reader. The three mutually exclusive missing-verdict columns sum to 209. Token limits and exact copies can overlap these columns.

- **Literal copying.** All six exact whitespace-normalized source echoes came from DeepSeek. Five were equivalent and one had no verdict. Removing them leaves 237 equivalent, 61 different and 208 without a verdict from 506 attempts. Both miss counts are unchanged. The echo test cannot exclude paraphrased or reformatted copies.
- **Prespecified reader sensitivity.** Allowing outside prose around a single fenced Lean block gave 13 additional verdicts, all for InternLM. Nine were equivalent and four changed meaning. The resulting pooled miss counts are 7/65 and 3/65. Coverage rises to 316/512.
- **Probe convention.** Using equality in the negative form as well leaves the strict counts unchanged. Every strict difference received a Lean proof. Restricting to certified verdicts therefore preserves the primary results.
- **Exploratory Rho check.** After inspection, we tried reading only the first paragraph before a blank line on ungraded outputs, separately from the fenced-block check. This produced 30 additional Rho verdicts, comprising 26 equivalent and four changed. Each of the 30 had an appended note. All 30 prefixes have separate Lean certificates. Rho then has 31/128 verdicts, with five changes. One passes the coordinates and the constants catch it. The other models gain no verdicts under this rule. The check certifies the parsed prefix only. It does not repair or validate the entire answer.
- **InternLM.** The pinned model and tokenizer used Transformers 4.48.3 and the model’s end-of-turn token. That token ended 251 of 256 requests. The other five reached the cap. A total of 53 Lean responses have no strict verdict. For example, v008 contains a type placeholder, and v013 gives a function where the relation requires a Boolean. The study does not identify an architectural cause.

## Follow-up analyses on the frozen returns

We classified Lean syntax after collecting the results. The strict fixed-role grammar admitted 225 of 303 certified returns. Coordinates caught all six changes in that group. Of the other 78 returns, 23 were equivalent and 55 changed meaning. The five coordinates missed seven of these changes, and three also passed the two constants. The 209 returns without a verdict are outside this analysis.

We then kept the five coordinates and compared ways to spend two additional queries on the seven misses. The constants caught four. Two independent uniform truth tables would catch 2.69 in expectation. Among 24 pairs testing an argument and its complement under a fixed guard, 14 caught fewer than four, eight caught four and two caught five. Both leading pairs found v016, v032 and v122 but missed v009 and v052. Selecting a pair on these seven cases would give an optimistic estimate of its performance on new cases.

See the [post hoc analysis and reproducible tables](followup/README.md). Neither comparison changes the original protocol or verdicts.

## Verification and reproducibility

Hugging Face ZeroGPU reported an NVIDIA RTX PRO 6000 Blackwell Server Edition, MIG 2g.48gb, for every saved request. We used greedy BF16 inference in batches of four. We verified the model and protocol identifiers, checkpoint hashes, fixed prompt checks, archive checksums, and the link from each return to its English parent. All 128 sources elaborated in Lean 4.19.0. Both probe conventions reproduced every one of the 896 expected source answers.

The original automatic proof tactic exceeded its time budget on a batch of equivalences. We used shorter proofs for CPU certification and checked that each declaration and theorem statement matched the locked grader before compilation. The primary verdicts come from the original exact comparison. The shorter proofs are a post hoc implementation choice. They establish all 303 strict verdicts and the 13 additional single-block verdicts. This count says nothing about the success rate of the original tactic. The complete archive includes a replay script and the unmodified protocol.

The fixed protocol digest is `603773e7c236155a52a9ed479b944acd71e0ce2af981aa8ffb22e9af7e5d6853`. It gives an integrity check. There was no independent public timestamp for this design.
