import MultiWitness

/-!
A separation for reference verification. For n rows, each prohibited from
seeing only its own coordinate, the required-plus-rectangles scheme needs
n rectangles. An unrestricted second relation suffices instead.
-/

set_option autoImplicit false

namespace WitnessPermission.Multi

variable {n q : Nat}

/-- Exactly the off-diagonal edges are permitted. -/
def offDiag (n : Nat) : Matrix n n := fun a i => a ≠ i

private theorem inj_le (f : Fin n → Fin q) (inj : ∀ i j, f i = f j → i = j) :
    n ≤ q := by
  have aux (xs : List (Fin n)) (ys : List (Fin q))
      (nd : xs.Nodup) (sub : ∀ i, i ∈ xs → f i ∈ ys) : xs.length ≤ ys.length := by
    induction xs generalizing ys with
    | nil => simp
    | cons a xs ih =>
      have mem := sub a (by simp)
      have old := List.nodup_cons.mp nd
      have small : xs.length ≤ (ys.erase (f a)).length := by
        apply ih _ old.2
        intro i hi
        have ne : f i ≠ f a := fun h => old.1 (inj i a h ▸ hi)
        exact (List.mem_erase_of_ne ne).mpr (sub i (by simp [hi]))
      rw [List.length_erase_of_mem mem] at small
      have pos := List.length_pos_of_mem mem
      simp only [List.length_cons]
      omega
  simpa using aux _ (List.finRange q) (Reference.range_nodup n)
    (fun i _ => Reference.range_mem (f i))

/-- Every box covering two diagonal cells would also cover an allowed edge. -/
theorem diagonal_cover_lower (rs : Fin q → Box n n) (h : Covers (offDiag n) rs) :
    n ≤ q := by
  have each (i : Fin n) : ∃ t, Member (rs t) i i :=
    (h i i).mpr (fun ne => ne rfl)
  let f := fun i => Classical.choose (each i)
  have hit (i : Fin n) : Member (rs (f i)) i i := Classical.choose_spec (each i)
  apply inj_le f
  intro i j eq
  have row := (hit i).1
  rw [eq] at row
  exact Classical.byContradiction ((h i j).mp ⟨f j, row, (hit j).2⟩)

theorem diagonal_rectangle_lower (rs : Fin q → Box n n)
    (ok : ∀ E, Passes (offDiag n) rs E ↔ E = offDiag n) : n ≤ q :=
  diagonal_cover_lower rs (cover_necessary _ _ ok)

/-- XOR over all assignments to n bits, defined by splitting the leading bit. -/
def cube : {n : Nat} → (Input n → Bool) → Bool
  | 0, f => f (Reference.zero 0)
  | _ + 1, f => cube (fun x => f (Fin.cases false x)) ^^
                  cube (fun x => f (Fin.cases true x))

/-- Boolean conjunction of all input bits. -/
def allOn : {n : Nat} → Input n → Bool
  | 0, _ => true
  | _ + 1, x => x 0 && allOn (fun i => x i.succ)

private theorem cube_false (n : Nat) : cube (fun _ : Input n => false) = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube, ih]

private theorem interchange (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

private theorem cube_xor (f g : Input n → Bool) :
    cube (fun x => f x ^^ g x) = (cube f ^^ cube g) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [cube]
    rw [ih (fun x => f (Fin.cases false x)) (fun x => g (Fin.cases false x)),
        ih (fun x => f (Fin.cases true x)) (fun x => g (Fin.cases true x))]
    exact interchange _ _ _ _

private theorem cube_unseen (j : Fin n) (f : Input n → Bool)
    (locality : ∀ x z, Agree (offDiag n j) x z → f x = f z) : cube f = false := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ ?_ j locality
    · intro same
      have eq : (fun x : Input n => f (Fin.cases false x)) =
                (fun x : Input n => f (Fin.cases true x)) := by
        funext x
        apply same
        intro i
        refine Fin.cases ?_ ?_ i
        · intro bad
          exact False.elim (bad rfl)
        · intro b _
          rfl
      rw [cube, eq]
      simp
    · intro a same
      have sub (b : Bool) : cube (fun x : Input n => f (Fin.cases b x)) = false := by
        apply ih a
        intro x z agree
        apply same
        intro i
        refine Fin.cases ?_ ?_ i
        · intro _
          rfl
        · intro t ne
          exact agree t (fun e => ne (congrArg Fin.succ e))
      rw [cube, sub false, sub true]
      rfl

private theorem cube_all (n : Nat) : cube (@allOn n) = true := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube, allOn, cube_false, ih]

/-- The output parity must equal the conjunction of the inputs. -/
noncomputable def joint (n : Nat) : Relation n n :=
  fun x y => Reference.parity (Reference.full n) y = allOn x

theorem diagonal_fails_joint (n : Nat) : ¬ Feasible (offDiag n) (joint n) := by
  rintro ⟨f, stable, valid⟩
  have cancel (is : List (Fin n)) :
      cube (fun x => Reference.parityOn (Reference.full n) (f x) is) = false := by
    induction is with
    | nil => exact cube_false n
    | cons i is ih =>
      have h := cube_unseen i (fun x => f x i) (fun x z => stable i x z)
      simp only [Reference.parityOn, Reference.full, if_true]
      rw [cube_xor (fun x => f x i)
        (fun x => Reference.parityOn (Reference.full n) (f x) is), h, ih]
      rfl
  have equal : (fun x => Reference.parityOn (Reference.full n) (f x) (List.finRange n)) =
               @allOn n := funext valid
  have clash := cancel (List.finRange n)
  rw [equal, cube_all] at clash
  contradiction

theorem full_row_joint (E : Matrix n n) (a : Fin n) (full : ∀ i, E a i) :
    Feasible E (joint n) := by
  let f : Input n → Input n := fun x i => if i = a then allOn x else false
  refine ⟨f, ?_, ?_⟩
  · intro b x z agree
    by_cases eq : b = a
    · subst b
      have same : x = z := funext (fun i => agree i (full i))
      rw [same]
    · simp [f, eq]
  · intro x
    unfold joint Reference.parity
    cases h : allOn x with
    | false =>
      apply Reference.parityOn_off
      intro i _
      simp [f, h]
    | true =>
      have eq : f x = Reference.unit a := by
        funext i
        by_cases e : i = a <;> simp [f, h, Reference.unit, e]
      rw [eq]
      exact Reference.parityOn_unit _ a True.intro _ (Reference.range_nodup _)
        (Reference.range_mem a)

/-- Two fixed questions verify each off-diagonal reference. -/
theorem diagonal_two_queries (E : Matrix n n) :
    Feasible E (required (offDiag n)) ∧ ¬ Feasible E (joint n) ↔ E = offDiag n := by
  rw [required_iff]
  constructor
  · rintro ⟨incl, no⟩
    funext a i
    apply propext
    refine ⟨?_, incl a i⟩
    intro seen eq
    subst i
    apply no
    apply full_row_joint E a
    intro j
    by_cases h : a = j
    · exact h ▸ seen
    · exact incl a j h
  · rintro rfl
    exact ⟨fun _ _ h => h, diagonal_fails_joint n⟩

namespace Square
variable {m : Nat}

inductive Verifier (m : Nat) where
  | leaf (label : Bool)
  | ask (question : Relation m m) (no yes : Verifier m)

def Verifier.accepts : Verifier m → Matrix m m → Prop
  | .leaf b, _ => b = true
  | .ask p no yes, E =>
    (Feasible E p ∧ yes.accepts E) ∨ (¬ Feasible E p ∧ no.accepts E)

def Verifier.depth : Verifier m → Nat
  | .leaf _ => 0
  | .ask _ no yes => max no.depth yes.depth + 1

def Exact (D : Matrix m m) (v : Verifier m) : Prop :=
  ∀ E, v.accepts E ↔ E = D

def Optimum (D : Matrix m m) (n : Nat) : Prop :=
  (∃ v, Exact D v ∧ v.depth = n) ∧ ∀ v, Exact D v → n ≤ v.depth

def empty (m : Nat) : Matrix m m := fun _ _ => False
def full (m : Nat) : Matrix m m := fun _ _ => True

private theorem shallow_constant (v : Verifier m) (h : v.depth = 0)
    (D E : Matrix m m) : v.accepts D ↔ v.accepts E := by
  cases v with
  | leaf => exact Iff.rfl
  | ask => simp [Verifier.depth] at h

/-- Any single question either accepts the reference and the full set,
    or rejects the reference and the empty set. Adaptive trees included. -/
theorem interior_lower (D : Matrix m m) (lo : D ≠ empty m) (hi : D ≠ full m)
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
    · have upper : Feasible (full m) p :=
        (entails_iff D (full m)).mpr (fun _ _ _ => True.intro) p hit
      exact hi ((ok (full m)).mp (Or.inl
        ⟨upper, (shallow_constant yes z₂ _ _).mp accept⟩)).symm
    · have lower : ¬ Feasible (empty m) p := fun a =>
        miss ((entails_iff (empty m) D).mpr (fun _ _ bad => False.elim bad) p a)
      exact lo ((ok (empty m)).mp (Or.inr
        ⟨lower, (shallow_constant no z₁ _ _).mp accept⟩)).symm


/-- The unrestricted optimum for the off-diagonal target. -/
theorem diagonal_optimum (hn : 2 ≤ n) : Optimum (offDiag n) 2 := by
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  have ne : a ≠ b := by intro h; have := congrArg Fin.val h; simp [a,b] at this
  have lo : offDiag n ≠ empty n := by
    intro eq
    have edge : offDiag n a b := ne
    rw [eq] at edge
    exact edge
  have hi : offDiag n ≠ full n := by
    intro eq
    have edge : offDiag n a a := by rw [eq]; exact True.intro
    exact edge rfl
  refine ⟨⟨.ask (required (offDiag n)) (.leaf false)
    (.ask (joint n) (.leaf true) (.leaf false)), ?_, rfl⟩, interior_lower _ lo hi⟩
  intro E
  simpa [Verifier.accepts] using diagonal_two_queries E

end Square
end WitnessPermission.Multi
