# Four matrix forms on one signature

Lean 4.19.0 and Std suffice. Keep Permission.lean and Matrix.lean together and compile from this directory. Permission.lean is the unchanged definition file from the original proof package.

On Linux or macOS, run

    export LEAN_PATH=.
    lean -o Permission.olean Permission.lean
    lean Matrix.lean

On Windows PowerShell, run

    $env:LEAN_PATH = "."
    lean -o Permission.olean Permission.lean
    lean Matrix.lean

## Statement

The public parameters are R(x,y) and S(y). The output position y and the ordered input positions in x are fixed across all four forms. The first two forms ignore S. Each unknown consists of a matrix form and a set D of visible input coordinates. Every observation is the truth value of the entire quantified assertion for a particular interpretation.

C₀ and C₁ set S constantly false and set R constantly false or true, respectively. Test Qⱼ sets S constantly true and R(x,y) to y = xⱼ.

| Matrix | C₀ | C₁ | Qⱼ |
|---|---:|---:|---|
| R | 0 | 1 | j ∈ D |
| ¬R | 1 | 0 | j ∈ D |
| R ∧ S | 0 | 0 | j ∈ D |
| S → R | 1 | 1 | j ∈ D |

The negative form requires y to be the Boolean complement of xⱼ. Complementing a witness exchanges the equality and disequality tests while preserving which inputs the witness may use.

Under namespace MatrixIdentification, constant_bits and shape_iff formalize the two-bit prefix, complement_iff and coordinate_iff the common coordinate tests, identify_iff the joint recovery result and complete_iff the equivalence to agreement for every R and S. Both final results use only Lean's standard axioms propext, Classical.choice and Quot.sound.

This construction is a separate theoretical result. The archived probes used the source family, including disequality for the negated form. The new common tests make no assertion about formulas outside these four forms or translations that change argument roles. The decision-tree counting argument for the lower bound is in the paper.
