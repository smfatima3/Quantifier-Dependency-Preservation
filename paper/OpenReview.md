# Quantifier Dependency Preservation and Semantic Equivalence in Lean–English Round-Trip Translation

## Abstract

Can a translation preserve every tested quantifier dependency and still change a theorem? For one Boolean witness with $m$ inputs and fixed argument roles, exact identification takes $m$ binary queries for a known form and $m+2$ for one of four forms. Checking a known permission set in the positive family takes at most two. For $n\ge 2$ witnesses and $n$ inputs, a joint parity query and rectangle tests can require $n+1$ queries where two unrestricted queries suffice. We give Lean 4 proofs and test single-witness probes in Lean–English round trips. In an archive, coordinates missed 11 of 37 inequivalent meanings. Two constant tests caught six. With the probes fixed, four models translated 128 new statements each. Of 512 returns, 303 received certified verdicts. Coordinates caught 54 of 61 changes. Constants caught four more, compared with 2.69 expected for two random interpretations in a post hoc analysis. Two of 24 structured alternatives caught five. All three Lean-certified counterexamples that passed the original seven probes fell outside the fixed-role family.

## Keywords

Quantifier dependencies, semantic equivalence, Lean 4, autoformalization, formal verification, query complexity, round-trip translation

## Track

Track 1 — Logic, Computability & Verification

## One-sentence summary

Two constant interpretations exposed four of seven changes that passed every coordinate test on new statements, while three Lean-certified examples show why matching every answer can still conceal a semantic error.
