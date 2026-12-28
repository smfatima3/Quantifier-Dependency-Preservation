import Std

/-!
Witness permissions for one Boolean witness.

The relation is an open parameter. A permission names an input coordinate,
regardless of where its binder or the witness appears in the printed formula.
We use Lean's zero-based indices. The paper's coordinate 1 is index 0 here.
-/

set_option autoImplicit false

namespace WitnessPermission

abbrev Input (m : Nat) := Fin m → Bool

variable {m : Nat}

def Agree (D : Fin m → Prop) (x z : Input m) : Prop :=
  ∀ i, D i → x i = z i

def Perm (D : Fin m → Prop) (P : Input m → Bool → Prop) : Prop :=
  ∃ f : Input m → Bool,
    (∀ x z, Agree D x z → f x = f z) ∧ ∀ x, P x (f x)

def Probe (j : Fin m) (x : Input m) (y : Bool) : Prop :=
  y = x j

variable (D E : Fin m → Prop)

/-- The probe at j asks whether the witness may copy coordinate j. -/
theorem projection_iff (j : Fin m) : Perm D (Probe j) ↔ D j := by
  constructor
  · rintro ⟨f, invariant, valid⟩
    apply Classical.byContradiction
    intro absent
    let x : Input m := fun _ => false
    let z : Input m := fun i => if i = j then true else false
    have same : Agree D x z := by
      intro i hi
      have h : i ≠ j := fun eq => absent (eq ▸ hi)
      simp [x, z, h]
    have clash : x j = z j :=
      (valid x).symm.trans ((invariant x z same).trans (valid z))
    simp [x, z] at clash
  · intro visible
    exact ⟨fun x => x j, fun _ _ h => h j visible, fun _ => rfl⟩

/-- Giving the witness more inputs weakens the requirement on the relation. -/
theorem entails_iff :
    (∀ P : Input m → Bool → Prop, Perm D P → Perm E P) ↔
      (∀ i, D i → E i) := by
  constructor
  · intro implication j hj
    exact (projection_iff E j).mp
      (implication (Probe j) ((projection_iff D j).mpr hj))
  · rintro subset P ⟨f, invariant, valid⟩
    refine ⟨f, ?_, valid⟩
    exact fun x z h => invariant x z (fun i hi => h i (subset i hi))

/-- Agreement on the probes implies agreement on every open relation. -/
theorem probes_complete :
    (∀ j, Perm D (Probe j) ↔ Perm E (Probe j)) ↔
      (∀ P : Input m → Bool → Prop, Perm D P ↔ Perm E P) := by
  constructor
  · intro h
    have same : ∀ j, D j ↔ E j := fun j =>
      (projection_iff D j).symm.trans ((h j).trans (projection_iff E j))
    exact fun P => ⟨(entails_iff D E).mpr (fun i => (same i).mp) P,
                    (entails_iff E D).mpr (fun i => (same i).mpr) P⟩
  · exact fun h j => h (Probe j)

def restrictTo (x : Input m) : Subtype D → Bool :=
  fun i => x i.val

/-- Each assignment on D has a full extension, even when D is empty. -/
theorem extend_visible (v : Subtype D → Bool) :
    ∃ x : Input m, restrictTo D x = v := by
  classical
  refine ⟨fun i => if hi : D i then v ⟨i, hi⟩ else false, ?_⟩
  funext i
  simp [restrictTo, i.property]

theorem agree_iff (x z : Input m) :
    Agree D x z ↔ restrictTo D x = restrictTo D z := by
  constructor
  · exact fun h => funext (fun i => h i.val i.property)
  · exact fun h i hi => congrFun h ⟨i, hi⟩

/-- This is the restricted function form of the permission property. -/
theorem restricted_iff (P : Input m → Bool → Prop) :
    Perm D P ↔ ∃ g : (Subtype D → Bool) → Bool, ∀ x, P x (g (restrictTo D x)) := by
  constructor
  · rintro ⟨f, invariant, valid⟩
    let ext := fun v => Classical.choose (extend_visible D v)
    refine ⟨fun v => f (ext v), ?_⟩
    intro x
    have same : Agree D (ext (restrictTo D x)) x :=
      (agree_iff D _ _).mpr (Classical.choose_spec (extend_visible D _))
    change P x (f (ext (restrictTo D x)))
    rw [invariant _ _ same]
    exact valid x
  · rintro ⟨g, valid⟩
    exact ⟨fun x => g (restrictTo D x),
      fun _ _ h => congrArg g ((agree_iff D _ _).mp h), valid⟩

/-- Each visible assignment must admit a single witness for all its extensions. -/
theorem prefix_iff (P : Input m → Bool → Prop) :
    Perm D P ↔ ∀ v : Subtype D → Bool, ∃ y, ∀ x, restrictTo D x = v → P x y := by
  rw [restricted_iff]
  constructor
  · rintro ⟨g, valid⟩ v
    exact ⟨g v, fun x h => h ▸ valid x⟩
  · intro h
    exact ⟨fun v => Classical.choose (h v),
      fun x => Classical.choose_spec (h (restrictTo D x)) x rfl⟩

/-- For each class of inputs that agree on D, the admissible outputs intersect. -/
theorem fibers_iff (P : Input m → Bool → Prop) :
    Perm D P ↔ ∀ x, ∃ y, ∀ z, Agree D x z → P z y := by
  rw [prefix_iff]
  constructor
  · intro h x
    obtain ⟨y, valid⟩ := h (restrictTo D x)
    exact ⟨y, fun z hz => valid z ((agree_iff D x z).mp hz).symm⟩
  · intro h v
    obtain ⟨x, hx⟩ := extend_visible D v
    obtain ⟨y, valid⟩ := h x
    exact ⟨y, fun z hz => valid z ((agree_iff D x z).mpr (hx.trans hz.symm))⟩

/- Concrete interpretations realizing the probe in the four core matrices.
   The last two predicates set S to the constant true predicate. -/

theorem first_argument_probe (j : Fin m) :
    let R : Bool → Input m → Prop := fun y x => y = x j
    Perm D (fun x y => R y x) ↔ D j :=
  projection_iff D j

theorem negative_probe (j : Fin m) :
    let R : Input m → Bool → Prop := fun x y => y ≠ x j
    Perm D (fun x y => ¬ R x y) ↔ D j := by
  simpa [Probe] using projection_iff D j

theorem conjoined_probe (j : Fin m) :
    let R : Input m → Bool → Prop := fun x y => y = x j
    let S : Bool → Prop := fun _ => True
    Perm D (fun x y => R x y ∧ S y) ↔ D j := by
  simpa [Probe] using projection_iff D j

theorem conditional_probe (j : Fin m) :
    let R : Input m → Bool → Prop := fun x y => y = x j
    let S : Bool → Prop := fun _ => True
    Perm D (fun x y => S y → R x y) ↔ D j := by
  simpa [Probe] using projection_iff D j

end WitnessPermission
