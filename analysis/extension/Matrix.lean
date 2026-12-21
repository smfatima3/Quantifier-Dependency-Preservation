import Permission

/-!
Identification with a shared relation signature.

The relation argument positions are known, including the output slot.
All four shapes take both R and S as public parameters. Some ignore S.
The observations use a *single*, nonadaptive set of interpretations,
independent of both the unknown shape and the unknown permission set.
-/

set_option autoImplicit false

namespace MatrixIdentification

open WitnessPermission

inductive Shape where
  | positive
  | negative
  | conjoined
  | conditional
  deriving DecidableEq

def matrix (t : Shape) (r s : Prop) : Prop :=
  match t with
  | .positive => r
  | .negative => ¬ r
  | .conjoined => r ∧ s
  | .conditional => s → r

variable {m : Nat}

def Holds (t : Shape) (D : Fin m → Prop)
    (R : Input m → Bool → Prop) (S : Bool → Prop) : Prop :=
  Perm D (fun x y => matrix t (R x y) (S y))

/-- The constant tests use R = false or R = true, always with S = false. -/
def C₀ (t : Shape) (D : Fin m → Prop) : Prop :=
  Holds t D (fun _ _ => False) (fun _ => False)

def C₁ (t : Shape) (D : Fin m → Prop) : Prop :=
  Holds t D (fun _ _ => True) (fun _ => False)

/-- These two bits are ordered C₀, C₁. -/
def code : Shape → Bool × Bool
  | .positive => (false, true)
  | .negative => (true, false)
  | .conjoined => (false, false)
  | .conditional => (true, true)

/-- The coordinate test is identical for all four shapes. -/
def Q (t : Shape) (D : Fin m → Prop) (j : Fin m) : Prop :=
  Holds t D (Probe j) (fun _ => True)

variable (t u : Shape) (D E : Fin m → Prop)

theorem constant_iff (p : Prop) : Perm D (fun _ _ => p) ↔ p := by
  constructor
  · rintro ⟨_, _, h⟩
    exact h (fun _ => false)
  · intro h
    exact ⟨fun _ => false, fun _ _ _ => rfl, fun _ => h⟩

theorem constant_bits :
    (C₀ t D ↔ (code t).1 = true) ∧ (C₁ t D ↔ (code t).2 = true) := by
  unfold C₀ C₁ Holds
  rw [constant_iff, constant_iff]
  cases t <;> simp [matrix, code]

/-- Two independently unknown permission sets do not affect identification of shape. -/
theorem shape_iff :
    ((C₀ t D ↔ C₀ u E) ∧ (C₁ t D ↔ C₁ u E)) ↔ t = u := by
  rw [(constant_bits t D).1, (constant_bits u E).1,
      (constant_bits t D).2, (constant_bits u E).2]
  cases t <;> cases u <;> simp [code]

private theorem flip_iff (a b : Bool) : (!a) = b ↔ a ≠ b := by
  cases a <;> cases b <;> decide

/-- In the negative shape the witness must return the complement of the tested bit. -/
theorem complement_iff (j : Fin m) :
    Perm D (fun x y => ¬ Probe j x y) ↔ D j := by
  constructor
  · rintro ⟨f, stable, valid⟩
    apply (projection_iff D j).mp
    exact ⟨fun x => !(f x),
      fun x z h => congrArg Bool.not (stable x z h),
      fun x => (flip_iff (f x) (x j)).mpr (valid x)⟩
  · intro hj
    refine ⟨fun x => !(x j), fun _ _ h => congrArg Bool.not (h j hj), ?_⟩
    intro x
    change (!(x j)) ≠ x j
    cases x j <;> decide

theorem coordinate_iff (j : Fin m) : Q t D j ↔ D j := by
  cases t with
  | positive => exact projection_iff D j
  | negative => exact complement_iff D j
  | conjoined => exact conjoined_probe D j
  | conditional => exact conditional_probe D j

/-- The m + 2 observations, using a single fixed query list. -/
def SameAnswers : Prop :=
  (C₀ t D ↔ C₀ u E) ∧ (C₁ t D ↔ C₁ u E) ∧ (∀ j, Q t D j ↔ Q u E j)

/-- The full list uniquely identifies both the shape and the permission set. -/
theorem identify_iff : SameAnswers t u D E ↔ t = u ∧ D = E := by
  constructor
  · rintro ⟨z, o, qs⟩
    refine ⟨(shape_iff t u D E).mp ⟨z, o⟩, ?_⟩
    funext j
    exact propext ((coordinate_iff t D j).symm.trans ((qs j).trans (coordinate_iff u E j)))
  · rintro ⟨rfl, rfl⟩
    exact ⟨Iff.rfl, Iff.rfl, fun _ => Iff.rfl⟩

/-- On this shared signature the observations characterize equivalence for all R and S. -/
theorem complete_iff :
    SameAnswers t u D E ↔ ∀ R S, Holds t D R S ↔ Holds u E R S := by
  constructor
  · intro h
    obtain ⟨rfl, rfl⟩ := (identify_iff t u D E).mp h
    exact fun _ _ => Iff.rfl
  · intro h
    exact ⟨h _ _, h _ _, fun _ => h _ _⟩

end MatrixIdentification
