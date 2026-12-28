import Verification

/-!
Theorem 4. Simultaneous Boolean Skolem functions with overlapping permissions.
A single relation may couple the outputs arbitrarily. No output is made an
input to another witness. The only observation is the truth of the entire
specification at a chosen relation.
-/

set_option autoImplicit false

namespace WitnessPermission.Multi

variable {k m : Nat}

abbrev Matrix (k m : Nat) := Fin k → Fin m → Prop
abbrev Relation (k m : Nat) := Input m → Input k → Prop

def Feasible (D : Matrix k m) (P : Relation k m) : Prop :=
  ∃ f : Input m → Input k,
    (∀ a x z, Agree (D a) x z → f x a = f z a) ∧ ∀ x, P x (f x)

def Includes (E D : Matrix k m) : Prop := ∀ a i, D a i → E a i

def single (a : Fin k) (i : Fin m) : Relation k m := fun x y => y a = x i

theorem single_iff (D : Matrix k m) (a : Fin k) (i : Fin m) :
    Feasible D (single a i) ↔ D a i := by
  constructor
  · rintro ⟨f, stable, valid⟩
    exact (projection_iff (D a) i).mp ⟨fun x => f x a, stable a, valid⟩
  · intro seen
    refine ⟨fun x b => if b = a then x i else false, ?_, ?_⟩
    · intro b x z h
      by_cases e : b = a
      · subst b
        simp [h i seen]
      · simp [e]
    · intro x
      simp [single]

theorem entails_iff (D E : Matrix k m) :
    (∀ P, Feasible D P → Feasible E P) ↔ Includes E D := by
  constructor
  · intro h a i d
    exact (single_iff E a i).mp (h _ ((single_iff D a i).mpr d))
  · rintro sub P ⟨f, stable, valid⟩
    exact ⟨f, fun a x z h => stable a x z (fun i d => h i (sub a i d)), valid⟩

theorem identify_iff (D E : Matrix k m) :
    (∀ a i, Feasible D (single a i) ↔ Feasible E (single a i)) ↔ D = E := by
  constructor
  · intro h
    funext a i
    exact propext ((single_iff D a i).symm.trans ((h a i).trans (single_iff E a i)))
  · rintro rfl _ _
    exact Iff.rfl

theorem equivalence_iff (D E : Matrix k m) :
    (∀ P, Feasible D P ↔ Feasible E P) ↔ D = E := by
  constructor
  · exact fun h => (identify_iff D E).mp (fun a i => h (single a i))
  · rintro rfl _
    exact Iff.rfl

/-- The all-rows query tests all required edges simultaneously. -/
noncomputable def required (D : Matrix k m) : Relation k m :=
  fun x y => ∀ a, y a = Reference.parity (D a) x

theorem required_iff (D E : Matrix k m) :
    Feasible E (required D) ↔ Includes E D := by
  constructor
  · rintro ⟨f, stable, valid⟩ a
    exact (Reference.required_iff (D a) (E a)).mp
      ⟨fun x => f x a, stable a, fun x => valid x a⟩
  · intro incl
    refine ⟨fun x a => Reference.parity (D a) x, ?_, fun _ _ => rfl⟩
    exact fun a x z h => (Reference.parity_supported (D a)).invariant x z
      (fun i hi => h i (incl a i hi))

/-- A queried rectangle consists of a set of rows and a set of columns. -/
structure Box (k m : Nat) where
  rows : Fin k → Prop
  cols : Fin m → Prop

def Member (r : Box k m) (a : Fin k) (i : Fin m) := r.rows a ∧ r.cols i

/-- OR the selected outputs, then ask to match some selected input. -/
def rectangle (r : Box k m) : Relation k m :=
  fun x y => ∃ j, r.cols j ∧ ((∃ a, r.rows a ∧ y a = true) ↔ x j = true)

/-- A single binary answer tests if a rectangle contains an edge. -/
theorem rectangle_iff (E : Matrix k m) (r : Box k m) :
    Feasible E (rectangle r) ↔ ∃ a i, Member r a i ∧ E a i := by
  classical
  constructor
  · rintro ⟨f, stable, valid⟩
    apply Classical.byContradiction
    intro none
    let x : Input m := fun _ => false
    let z : Input m := fun i => if r.cols i then true else false
    obtain ⟨i, _, low⟩ := valid x
    obtain ⟨j, col, high⟩ := valid z
    obtain ⟨a, row, h⟩ := high.mpr (by simp [z, col])
    have same : Agree (E a) x z := by
      intro t ht
      have off : ¬ r.cols t := fun u => none ⟨a, t, ⟨row, u⟩, ht⟩
      simp [x, z, off]
    have clash := low.mp ⟨a, row, (stable a x z same).trans h⟩
    simp [x] at clash
  · rintro ⟨a, i, ⟨row, col⟩, edge⟩
    refine ⟨fun x b => if b = a then x i else false, ?_, ?_⟩
    · intro b x z h
      by_cases e : b = a
      · subst b
        simp [h i edge]
      · simp [e]
    · intro x
      refine ⟨i, col, ?_⟩
      constructor
      · rintro ⟨b, _, h⟩
        by_cases e : b = a
        · simpa [e] using h
        · simp [e] at h
      · exact fun h => ⟨a, row, by simpa using h⟩

variable {q : Nat}

/-- The union of the boxes is exactly the missing edges in D.
    Overlaps are allowed and each box is a complete bipartite subgraph. -/
def Covers (D : Matrix k m) (rs : Fin q → Box k m) : Prop :=
  ∀ a i, (∃ t, Member (rs t) a i) ↔ ¬ D a i

def Passes (D : Matrix k m) (rs : Fin q → Box k m) (E : Matrix k m) : Prop :=
  Feasible E (required D) ∧ ∀ t, ¬ Feasible E (rectangle (rs t))

theorem cover_verifies (D : Matrix k m) (rs : Fin q → Box k m) (cover : Covers D rs)
    (E : Matrix k m) : Passes D rs E ↔ E = D := by
  constructor
  · rintro ⟨yes, no⟩
    have incl := (required_iff D E).mp yes
    funext a i
    apply propext
    refine ⟨?_, incl a i⟩
    intro e
    apply Classical.byContradiction
    intro d
    obtain ⟨t, hit⟩ := (cover a i).mpr d
    exact no t ((rectangle_iff E _).mpr ⟨a, i, hit, e⟩)
  · rintro rfl
    refine ⟨(required_iff _ _).mpr (fun _ _ h => h), ?_⟩
    intro t yes
    obtain ⟨a, i, hit, e⟩ := (rectangle_iff _ _).mp yes
    exact (cover a i).mp ⟨t, hit⟩ e

/-- Necessity is restricted to the stated test format. Any missing edge
    outside all rectangles could be added without changing the verdict. -/
theorem cover_necessary (D : Matrix k m) (rs : Fin q → Box k m)
    (ok : ∀ E, Passes D rs E ↔ E = D) : Covers D rs := by
  intro a i
  have self := (ok D).mpr rfl
  constructor
  · rintro ⟨t, hit⟩ d
    exact self.2 t ((rectangle_iff D _).mpr ⟨a, i, hit, d⟩)
  · intro missing
    apply Classical.byContradiction
    intro missed
    let E : Matrix k m := fun b j => D b j ∨ (b = a ∧ j = i)
    have passes : Passes D rs E := by
      refine ⟨(required_iff _ _).mpr (fun _ _ d => Or.inl d), ?_⟩
      intro t yes
      obtain ⟨b, j, hit, actual⟩ := (rectangle_iff _ _).mp yes
      rcases actual with old | ⟨rfl, rfl⟩
      · exact self.2 t ((rectangle_iff D _).mpr ⟨b, j, hit, old⟩)
      · exact missed ⟨t, hit⟩
    have edge : E a i := Or.inr ⟨rfl, rfl⟩
    rw [(ok E).mp passes] at edge
    exact missing edge

theorem characterization (D : Matrix k m) (rs : Fin q → Box k m) :
    (∀ E, Passes D rs E ↔ E = D) ↔ Covers D rs :=
  ⟨cover_necessary D rs, cover_verifies D rs⟩

theorem row_cover (D : Matrix k m) :
    Covers D (fun a => ⟨fun b => b = a, fun i => ¬ D a i⟩ : Fin k → Box k m) := by
  intro a i
  simp [Member]

theorem column_cover (D : Matrix k m) :
    Covers D (fun i => ⟨fun a => ¬ D a i, fun j => j = i⟩ : Fin m → Box k m) := by
  intro a i
  simp [Member]

/-- One required query plus at most min(k,m) rectangle queries. -/
theorem reference_upper (D : Matrix k m) :
    ∃ rs : Fin (min k m) → Box k m, ∀ E, Passes D rs E ↔ E = D := by
  by_cases h : k ≤ m
  · rw [Nat.min_eq_left h]
    exact ⟨_, cover_verifies D _ (row_cover D)⟩
  · rw [Nat.min_eq_right (by omega)]
    exact ⟨_, cover_verifies D _ (column_cover D)⟩

end WitnessPermission.Multi
