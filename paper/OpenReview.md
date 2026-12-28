# Quantifier Dependency Preservation and Semantic Equivalence in Lean–English Round-Trip Translation

## Abstract

Can a translation preserve every tested quantifier dependency and still change a theorem? For a Boolean witness with $m$ inputs and fixed argument roles, identifying its permitted inputs takes exactly $m$ binary queries in the worst case when the logical form is known. Identifying both the permissions and one of four forms takes $m+2$. In the positive family, verifying a known permission set takes at most two queries. For $n\ge 2$ witnesses and $n$ inputs, a scheme restricted to one joint parity query and rectangle tests can require $n+1$ queries where two unrestricted queries suffice. We give Lean 4 proofs and test single-witness probes in Lean–English round trips. In an initial archive, coordinate tests missed 11 of 37 distinct inequivalent meanings. Two constant tests detected six of those misses. We then fixed the tests and evaluated four models on 128 new five-input statements. Of 512 returns, 303 received a certified verdict. Coordinates missed seven of 61 verified changes. The constants caught four. Three Lean-certified counterexamples show that all seven answers can agree despite a change in meaning.

## Keywords

Quantifier dependencies, semantic equivalence, Lean 4, autoformalization, formal verification, query complexity, round-trip translation

## Track

Track 1 — Logic, Computability & Verification

## One-sentence summary

Two constant interpretations exposed four of seven changes that passed every coordinate test on new statements, while three Lean-certified examples show why matching every answer can still conceal a semantic error.
