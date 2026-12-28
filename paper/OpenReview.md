# Quantifier Dependency Preservation and Semantic Equivalence in Lean–English Round-Trip Translation

## Abstract

Can a translation preserve every tested quantifier dependency and still change a theorem? For one Boolean witness with $m$ inputs and fixed argument roles, we prove that $m$ binary queries identify its permitted inputs and $m+2$ identify both the inputs and one of four logical forms. In the positive family, verifying a known permission set takes at most two queries. For $n$ simultaneous witnesses, restricting the verifier to a parity test and rectangle tests can raise the optimum from two to $n+1$. We give Lean 4 proofs and study the limits of the single-witness tests in Lean–English round trips. In an initial archive, coordinate tests missed 11 of 37 distinct inequivalent meanings. Two constant tests detected six of those misses. We then fixed the tests and evaluated four models on 128 new five-input statements. Of 512 returns, 303 received a certified verdict. Coordinates missed seven of 61 verified changes. The constants caught four, leaving three Lean-certified counterexamples to the sufficiency of these tests for unrestricted outputs.

## Keywords

Quantifier dependencies, semantic equivalence, Lean 4, autoformalization, formal verification, query complexity, round-trip translation

## Track

Track 1 — Logic, Computability & Verification

## One-sentence summary

Two constant interpretations exposed four of seven changes that passed every coordinate test on new statements, while three Lean-certified examples show why matching every answer can still conceal a semantic error.
