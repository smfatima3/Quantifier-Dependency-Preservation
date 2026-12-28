import Permission

/-!
Theorem 3. Exact reference verification in the positive one-witness family.
A question is an arbitrary open relation chosen before observing its truth bit.
The reference D is fixed, but the candidate E is accessible only by asking.
All subsets of the input coordinates are admissible as candidates.
-/

set_option autoImplicit false

namespace WitnessPermission.Reference

variable {m : Nat}

abbrev Scope (m : Nat) := Fin m → Prop
abbrev Test (m : Nat) := Input m → Bool → Prop

def zero (m : Nat) : Input m := fun _ => false
def unit (j : Fin m) : Input m := fun i => decide (i = j)

/-- A sufficient sensitivity condition on a Boolean function. -/
structure Supported (D : Scope m) (g : Input m → Bool) : Prop where
  invariant : ∀ x z, Agree D x z → g x = g z
  sensitive : ∀ j, D j → g (unit j) ≠ g (zero m)

/-- A graph question forces inclusion if each required coordinate matters. -/
theorem graph_iff (D E : Scope m) (g : Input m → Bool) (h : Supported D g) :
    Perm E (fun x y => y = g x) ↔ ∀ j, D j → E j := by
  constructor
  · rintro ⟨f, stable, valid⟩ j hj
    apply Classical.byContradiction
    intro he
    have a : Agree E (unit j) (zero m) := by
      intro i hi
      have ne : i ≠ j := fun p => he (p ▸ hi)
      simp [unit, zero, ne]
    exact h.sensitive j hj ((valid _).symm.trans ((stable _ _ a).trans (valid _)))
  · intro sub
    exact ⟨g, fun x z a => h.invariant x z (fun j d => a j (sub j d)), fun _ => rfl⟩

noncomputable def parityOn (D : Scope m) (x : Input m) : List (Fin m) → Bool
  | [] => false
  | i :: is => by
    classical
    exact (if D i then x i else false) ^^ parityOn D x is

noncomputable def parity (D : Scope m) (x : Input m) : Bool :=
  parityOn D x (List.finRange m)

private theorem parityOn_agree (D : Scope m) (x z : Input m) (h : Agree D x z)
    (is : List (Fin m)) : parityOn D x is = parityOn D z is := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    by_cases hi : D i
    · simp [parityOn, hi, h i hi, ih]
    · simp [parityOn, hi, ih]

theorem parityOn_off (D : Scope m) (x : Input m) (is : List (Fin m))
    (off : ∀ i, i ∈ is → x i = false) : parityOn D x is = false := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    have t := ih (fun j hj => off j (List.mem_cons_of_mem i hj))
    have b := off i (by simp)
    simp [parityOn, b, t]

theorem parityOn_unit (D : Scope m) (j : Fin m) (hj : D j)
    (is : List (Fin m)) (nodup : is.Nodup) (mem : j ∈ is) :
    parityOn D (unit j) is = true := by
  induction is with
  | nil => simp at mem
  | cons i is ih =>
    obtain ⟨absent, tail⟩ := List.nodup_cons.mp nodup
    by_cases eq : i = j
    · subst i
      have t := parityOn_off D (unit j) is (by
        intro k hk
        have ne : k ≠ j := fun e => absent (e ▸ hk)
        simp [unit, ne])
      have b : unit j j = true := by simp [unit]
      simp [parityOn, hj, b, t]
    · have b : unit j i = false := by simp [unit, eq]
      have t := ih tail ((List.mem_cons.mp mem).resolve_left (Ne.symm eq))
      simp [parityOn, b, t]

theorem range_nodup (n : Nat) : (List.finRange n).Nodup := by
  apply List.pairwise_iff_getElem.mpr
  intro i j hi hj lt eq
  rw [List.getElem_finRange, List.getElem_finRange] at eq
  exact (Nat.ne_of_lt lt) (congrArg Fin.val eq)

theorem range_mem (j : Fin m) : j ∈ List.finRange m := by
  apply List.mem_iff_getElem.mpr
  refine ⟨j.val, by simp, ?_⟩
  rw [List.getElem_finRange]
  rfl

theorem parity_supported (D : Scope m) : Supported D (parity D) := by
  refine ⟨fun x z h => parityOn_agree D x z h _, ?_⟩
  intro j hj
  unfold parity
  rw [parityOn_unit D j hj _ (range_nodup _) (range_mem j),
      parityOn_off D (zero m) _ (by intros; rfl)]
  decide

noncomputable def required (D : Scope m) : Test m := fun x y => y = parity D x
def outside (D : Scope m) : Test m := fun x y => ∃ j, ¬ D j ∧ y = x j

theorem required_iff (D E : Scope m) :
    Perm E (required D) ↔ ∀ j, D j → E j :=
  graph_iff D E (parity D) (parity_supported D)

/-- A candidate can always match some forbidden input exactly when at least
    one such input is visible. The matched index need not be fixed in advance. -/
theorem outside_iff (D E : Scope m) :
    Perm E (outside D) ↔ ∃ j, ¬ D j ∧ E j := by
  classical
  constructor
  · rintro ⟨f, stable, valid⟩
    apply Classical.byContradiction
    intro none
    let z : Input m := fun i => if D i then false else true
    have a : Agree E (zero m) z := by
      intro i hi
      have di : D i := Classical.byContradiction (fun h => none ⟨i, h, hi⟩)
      simp [zero, z, di]
    obtain ⟨i, _, hi⟩ := valid (zero m)
    obtain ⟨j, hj, hz⟩ := valid z
    have clash := hi.symm.trans ((stable _ _ a).trans hz)
    simp [zero, z, hj] at clash
  · rintro ⟨j, hj, ej⟩
    exact ⟨fun x => x j, fun _ _ a => a j ej, fun _ => ⟨j, hj, rfl⟩⟩

theorem verify_iff (D E : Scope m) :
    Perm E (required D) ∧ ¬ Perm E (outside D) ↔ E = D := by
  rw [required_iff, outside_iff]
  constructor
  · rintro ⟨sub, no⟩
    funext j
    exact propext ⟨fun e => Classical.byContradiction (fun h => no ⟨j, h, e⟩), sub j⟩
  · rintro rfl
    exact ⟨fun _ h => h, fun ⟨_, no, yes⟩ => no yes⟩

theorem verify_equivalence (D E : Scope m) :
    Perm E (required D) ∧ ¬ Perm E (outside D) ↔
    ∀ P, Perm D P ↔ Perm E P := by
  rw [verify_iff]
  constructor
  · rintro rfl P
    exact Iff.rfl
  · intro eqv
    funext j
    exact propext ((projection_iff E j).symm.trans
      ((eqv (Probe j)).symm.trans (projection_iff D j)))

/-- A full binary decision procedure. A leaf has a fixed yes/no label. -/
inductive Verifier (m : Nat) where
  | leaf (label : Bool)
  | ask (question : Test m) (no yes : Verifier m)

def Verifier.accepts : Verifier m → Scope m → Prop
  | .leaf b, _ => b = true
  | .ask p no yes, E =>
    (Perm E p ∧ yes.accepts E) ∨ (¬ Perm E p ∧ no.accepts E)

def Verifier.depth : Verifier m → Nat
  | .leaf _ => 0
  | .ask _ no yes => max no.depth yes.depth + 1

def Exact (D : Scope m) (v : Verifier m) : Prop :=
  ∀ E, v.accepts E ↔ E = D

def Optimum (D : Scope m) (n : Nat) : Prop :=
  (∃ v, Exact D v ∧ v.depth = n) ∧ ∀ v, Exact D v → n ≤ v.depth

def empty (m : Nat) : Scope m := fun _ => False
def full (m : Nat) : Scope m := fun _ => True

noncomputable def both (D : Scope m) : Verifier m :=
  .ask (required D) (.leaf false) (.ask (outside D) (.leaf true) (.leaf false))

theorem both_exact (D : Scope m) : Exact D (both D) := by
  intro E
  simpa [both, Verifier.accepts] using verify_iff D E

private theorem positive_depth (hm : 0 < m) (D : Scope m)
    (v : Verifier m) (ok : Exact D v) : 1 ≤ v.depth := by
  cases v with
  | ask => simp [Verifier.depth]
  | leaf b =>
    let E : Scope m := fun j => ¬ D j
    have eq : E = D := (ok E).mp ((ok D).mpr rfl)
    have clash : (¬ D ⟨0, hm⟩) = D ⟨0, hm⟩ := congrFun eq ⟨0, hm⟩
    have n : ¬ D ⟨0, hm⟩ := fun h => (Eq.mpr clash h) h
    exact False.elim (n (Eq.mp clash n))

private theorem shallow_constant (v : Verifier m) (h : v.depth = 0)
    (D E : Scope m) : v.accepts D ↔ v.accepts E := by
  cases v with
  | leaf => exact Iff.rfl
  | ask => simp [Verifier.depth] at h

/-- Any single question either accepts the reference and the full set,
    or rejects the reference and the empty set. Adaptive trees included. -/
theorem interior_lower (D : Scope m) (lo : D ≠ empty m) (hi : D ≠ full m)
    (v : Verifier m) (ok : Exact D v) : 2 ≤ v.depth := by
  have self := (ok D).mpr rfl
  cases v with
  | leaf b => exact False.elim (lo ((ok (empty m)).mp self).symm)
  | ask p no yes =>
    apply Classical.byContradiction
    intro h
    simp only [Verifier.depth] at h
    have z₁ : no.depth = 0 := by omega
    have z₂ : yes.depth = 0 := by omega
    rcases self with ⟨hit, accept⟩ | ⟨miss, accept⟩
    · have upper : Perm (full m) p :=
        (entails_iff D (full m)).mpr (fun _ _ => True.intro) p hit
      exact hi ((ok (full m)).mp (Or.inl
        ⟨upper, (shallow_constant yes z₂ _ _).mp accept⟩)).symm
    · have lower : ¬ Perm (empty m) p := fun a =>
        miss ((entails_iff (empty m) D).mpr (fun _ bad => False.elim bad) p a)
      exact lo ((ok (empty m)).mp (Or.inr
        ⟨lower, (shallow_constant no z₁ _ _).mp accept⟩)).symm

theorem interior_optimum (D : Scope m) (lo : D ≠ empty m) (hi : D ≠ full m) :
    Optimum D 2 :=
  ⟨⟨both D, both_exact D, rfl⟩, interior_lower D lo hi⟩

theorem empty_optimum (hm : 0 < m) : Optimum (empty m) 1 := by
  refine ⟨⟨.ask (outside (empty m)) (.leaf true) (.leaf false), ?_, rfl⟩,
    positive_depth hm _⟩
  intro E
  have h : Perm E (required (empty m)) :=
    (required_iff _ _).mpr (fun _ a => False.elim a)
  simpa [Verifier.accepts, h] using verify_iff (empty m) E

theorem full_optimum (hm : 0 < m) : Optimum (full m) 1 := by
  refine ⟨⟨.ask (required (full m)) (.leaf false) (.leaf true), ?_, rfl⟩,
    positive_depth hm _⟩
  intro E
  have h : ¬ Perm E (outside (full m)) := fun a => by
    obtain ⟨_, bad, _⟩ := (outside_iff _ _).mp a
    exact bad True.intro
  simpa [Verifier.accepts, h] using verify_iff (full m) E

theorem zero_input_optimum (D : Scope 0) : Optimum D 0 := by
  refine ⟨⟨.leaf true, ?_, rfl⟩, fun _ _ => Nat.zero_le _⟩
  intro E
  exact ⟨fun _ => funext (fun j => Fin.elim0 j), fun _ => rfl⟩

end WitnessPermission.Reference
