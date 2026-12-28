import MultiWitness
import ProbeBound

/-!
Optimal identification for simultaneous witnesses. The reduction to binary
words explicitly encodes the permission graph. The upper bound uses only
the allowed open-relation queries, including for degenerate dimensions.
-/

set_option autoImplicit false

namespace WitnessPermission.Multi

open PermissionQueries

variable {k m : Nat}

noncomputable def bits (D : Fin m → Prop) : Word := by
  classical
  exact (List.finRange m).map (fun j => decide (D j))

def row (m : Nat) (w : Word) : Fin m → Prop := fun j => w[j.val]? = some true

@[simp] theorem bits_length (D : Fin m → Prop) : (bits D).length = m := by
  simp [bits]

private theorem bits_row (w : Word) (le : m ≤ w.length) :
    bits (row m w) = w.take m := by
  apply List.ext_getElem
  · simp [Nat.min_eq_left le]
  · intro i hi hj
    have lt : i < m := by simpa using hi
    have hw := Nat.lt_of_lt_of_le lt le
    rw [List.getElem_take]
    classical
    simp [bits, row, List.getElem?_eq_getElem hw]

noncomputable def pack : {k : Nat} → Matrix k m → Word
  | 0, _ => []
  | _ + 1, D => bits (D 0) ++ pack (fun a => D a.succ)

def unpack (m : Nat) : (k : Nat) → Word → Matrix k m
  | 0, _ => fun a => Fin.elim0 a
  | k + 1, w => Fin.cases (row m w) (unpack m k (w.drop m))

theorem pack_unpack (w : Word) (len : w.length = k * m) :
    pack (unpack m k w) = w := by
  induction k generalizing w with
  | zero =>
    have hw : w = [] := List.length_eq_zero_iff.mp (by simpa using len)
    rw [hw]
    rfl
  | succ k ih =>
    rw [Nat.succ_mul] at len
    have le : m ≤ w.length := by omega
    have len' : (w.drop m).length = k * m := by rw [List.length_drop, len]; omega
    change bits (row m w) ++ pack (unpack m k (w.drop m)) = w
    rw [bits_row w le, ih (w.drop m) len', List.take_append_drop]

/-- A deterministic binary tree with relation queries and matrix labels. -/
inductive Identifier (k m : Nat) where
  | leaf (answer : Matrix k m)
  | ask (question : Relation k m) (no yes : Identifier k m)

noncomputable def Identifier.run : Identifier k m → Matrix k m → Matrix k m
  | .leaf D, _ => D
  | .ask p no yes, D => by
    classical
    exact if Feasible D p then yes.run D else no.run D

def Identifier.depth : Identifier k m → Nat
  | .leaf _ => 0
  | .ask _ no yes => max no.depth yes.depth + 1

def Identifies (t : Identifier k m) := ∀ D, t.run D = D

noncomputable def asWordTree : Identifier k m → PermissionQueries.Tree
  | .leaf D => .guess (pack D)
  | .ask p no yes => by
    classical
    exact .ask (fun w => decide (Feasible (unpack m k w) p))
      (asWordTree no) (asWordTree yes)

theorem asWordTree_depth (t : Identifier k m) : (asWordTree t).depth = t.depth := by
  induction t with
  | leaf => rfl
  | ask p no yes a b => simp [asWordTree, Tree.depth, Identifier.depth, a, b]

theorem asWordTree_run (t : Identifier k m) (w : Word) :
    (asWordTree t).run w = pack (t.run (unpack m k w)) := by
  induction t with
  | leaf => rfl
  | ask p no yes a b =>
    by_cases h : Feasible (unpack m k w) p <;>
      simp [asWordTree, Tree.run, Identifier.run, a, b, h]

theorem identification_lower (t : Identifier k m) (ok : Identifies t) :
    k * m ≤ t.depth := by
  rw [← asWordTree_depth]
  apply PermissionQueries.lower_bound
  intro w hw
  rw [asWordTree_run, ok _, pack_unpack w hw]

/-- Fixed query order. Accumulate exactly the edges with a yes answer. -/
def addEdge (A : Matrix k m) (a : Fin k) (i : Fin m) : Matrix k m :=
  fun b j => A b j ∨ (b = a ∧ j = i)

def scan : List (Fin k × Fin m) → Matrix k m → Identifier k m
  | [], A => .leaf A
  | (a,i) :: rest, A =>
    .ask (single a i) (scan rest A) (scan rest (addEdge A a i))

theorem scan_depth (xs : List (Fin k × Fin m)) (A : Matrix k m) :
    (scan xs A).depth = xs.length := by
  induction xs generalizing A with
  | nil => rfl
  | cons ai tail ih =>
    obtain ⟨a,i⟩ := ai
    simp [scan, Identifier.depth, ih]

theorem scan_run (xs : List (Fin k × Fin m)) (A D : Matrix k m)
    (sound : Includes D A) (remaining : ∀ a i, D a i → A a i ∨ (a,i) ∈ xs) :
    (scan xs A).run D = D := by
  induction xs generalizing A with
  | nil =>
    change A = D
    funext a i
    exact propext ⟨sound a i, fun d => by simpa using remaining a i d⟩
  | cons ai rest ih =>
    obtain ⟨a,i⟩ := ai
    simp only [scan, Identifier.run]
    split
    · rename_i hit
      have edge := (single_iff D a i).mp hit
      apply ih
      · intro b j new
        rcases new with old | ⟨rfl, rfl⟩
        · exact sound b j old
        · exact edge
      · intro b j d
        rcases remaining b j d with old | mem
        · exact Or.inl (Or.inl old)
        · rcases List.mem_cons.mp mem with eq | later
          · exact Or.inl (Or.inr (Prod.mk.inj eq))
          · exact Or.inr later
    · rename_i miss
      apply ih _ sound
      intro b j d
      rcases remaining b j d with old | mem
      · exact Or.inl old
      · rcases List.mem_cons.mp mem with eq | later
        · obtain ⟨rfl,rfl⟩ := Prod.mk.inj eq
          exact False.elim (miss ((single_iff _ _ _).mpr d))
        · exact Or.inr later

def order (k m : Nat) : List (Fin k × Fin m) :=
  (List.finRange k).flatMap (fun a => (List.finRange m).map (Prod.mk a))

theorem order_length (k m : Nat) : (order k m).length = k * m := by
  have h (xs : List (Fin k)) :
      (xs.flatMap (fun a => (List.finRange m).map (Prod.mk a))).length = xs.length * m := by
    induction xs with
    | nil => simp
    | cons a xs ih => simp [ih, Nat.succ_mul, Nat.add_comm]
  simpa [order] using h (List.finRange k)

theorem identification_upper (k m : Nat) :
    ∃ t : Identifier k m, Identifies t ∧ t.depth = k * m := by
  refine ⟨scan (order k m) (fun _ _ => False), ?_, (scan_depth _ _).trans (order_length k m)⟩
  intro D
  apply scan_run _ _ D (fun _ _ h => False.elim h)
  intro a i _
  exact Or.inr (List.mem_flatMap.mpr ⟨a, Reference.range_mem a,
    List.mem_map.mpr ⟨i, Reference.range_mem i, rfl⟩⟩)

theorem identification_optimum (k m : Nat) :
    (∃ t : Identifier k m, Identifies t ∧ t.depth = k * m) ∧
    ∀ t : Identifier k m, Identifies t → k * m ≤ t.depth :=
  ⟨identification_upper k m, identification_lower⟩

end WitnessPermission.Multi
