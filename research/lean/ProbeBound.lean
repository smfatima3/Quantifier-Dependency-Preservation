import Std

/-!
Query complexity of identifying a permission vector.

A vector is its membership word, with one bit per input coordinate. Each internal
node may ask any yes/no question. Different subtrees allow adaptive questions.
The leaf label is the algorithm's final guess. There is no extra input channel.
-/

set_option autoImplicit false

namespace PermissionQueries

abbrev Word := List Bool

inductive Tree where
  | guess (answer : Word)
  | ask (question : Word → Bool) (no yes : Tree)

def Tree.run : Tree → Word → Word
  | .guess answer, _ => answer
  | .ask question no yes, w =>
    if question w then yes.run w else no.run w

def Tree.depth : Tree → Nat
  | .guess _ => 0
  | .ask _ no yes => (max no.depth yes.depth) + 1

def Exact (m : Nat) (t : Tree) : Prop :=
  ∀ w : Word, w.length = m → t.run w = w

private def guesses : Tree → List Word
  | .guess answer => [answer]
  | .ask _ no yes => guesses no ++ guesses yes

private theorem run_mem (t : Tree) (w : Word) : t.run w ∈ guesses t := by
  induction t with
  | guess answer => simp [Tree.run, guesses]
  | ask q left right ihL ihR =>
    simp only [Tree.run, guesses]
    split
    · exact List.mem_append_right _ ihR
    · exact List.mem_append_left _ ihL

private theorem leaf_bound (t : Tree) : (guesses t).length ≤ 2 ^ t.depth := by
  induction t with
  | guess answer => simp [guesses, Tree.depth]
  | ask q left right ihL ihR =>
    simp only [guesses, List.length_append, Tree.depth, Nat.pow_succ]
    have l := Nat.pow_le_pow_right (n := 2) (by decide) (Nat.le_max_left left.depth right.depth)
    have r := Nat.pow_le_pow_right (n := 2) (by decide) (Nat.le_max_right left.depth right.depth)
    omega

private def suffixes (b : Bool) (ws : List Word) : List Word :=
  (ws.filter (fun w => w.headD false == b)).map List.tail

private theorem partition (ws : List Word) :
    (suffixes false ws).length + (suffixes true ws).length = ws.length := by
  induction ws with
  | nil => rfl
  | cons a rest ih =>
    cases h : a.headD false <;>
      simp only [suffixes, List.filter_cons, h] at ih ⊢ <;>
      simp at ih ⊢ <;> omega

/-- Repeated guesses are allowed. A list covering every m-bit word needs at
    least 2^m entries. -/
private theorem cover_bound (m : Nat) (ws : List Word)
    (covers : ∀ w : Word, w.length = m → w ∈ ws) : 2 ^ m ≤ ws.length := by
  induction m generalizing ws with
  | zero => simpa using List.length_pos_of_mem (covers [] rfl)
  | succ n ih =>
    have both (b : Bool) : 2 ^ n ≤ (suffixes b ws).length := by
      apply ih
      intro w hw
      apply List.mem_map.mpr
      refine ⟨b :: w, List.mem_filter.mpr ⟨covers _ ?_, ?_⟩, rfl⟩
      · simp [hw]
      · simp [List.headD]
    have h := Nat.add_le_add (both false) (both true)
    rw [partition] at h
    rw [Nat.pow_succ]
    omega

/-- A deterministic, exact procedure needs m binary answers in the worst case. -/
theorem lower_bound (m : Nat) (t : Tree) (h : Exact m t) : m ≤ t.depth := by
  have covers : ∀ w : Word, w.length = m → w ∈ guesses t := by
    intro w hw
    have this := run_mem t w
    rw [h w hw] at this
    exact this
  have le := Nat.le_trans (cover_bound m _ covers) (leaf_bound t)
  apply Classical.byContradiction
  intro not_le
  have step := Nat.pow_le_pow_right (n := 2) (by decide)
    (show t.depth + 1 ≤ m by omega)
  have pos := Nat.pow_le_pow_right (n := 2) (by decide) (Nat.zero_le t.depth)
  rw [Nat.pow_succ] at step
  simp only [Nat.pow_zero] at pos
  omega

/- The view drops already queried positions. The constructor puts the known
   bits back into the final guess. No choice of question depends on the answer. -/
private def scan : Nat → (Word → Word) → (Word → Word) → Tree
  | 0, _, emit => .guess (emit [])
  | n + 1, view, emit =>
    .ask (fun w => (view w).headD false)
      (scan n (fun w => (view w).tail) (fun t => emit (false :: t)))
      (scan n (fun w => (view w).tail) (fun t => emit (true :: t)))

private theorem scan_depth (n : Nat) (view emit : Word → Word) :
    (scan n view emit).depth = n := by
  induction n generalizing view emit with
  | zero => rfl
  | succ n ih => simp [scan, Tree.depth, ih]

private theorem scan_run (n : Nat) (view emit : Word → Word) (w : Word)
    (len : (view w).length = n) : (scan n view emit).run w = emit (view w) := by
  induction n generalizing view emit with
  | zero => rw [List.length_eq_zero_iff.mp len]; rfl
  | succ n ih =>
    cases h : view w with
    | nil => simp [h] at len
    | cons b tail =>
      have next : ((fun v => (view v).tail) w).length = n := by
        simp [h] at len ⊢
        exact len
      have step := ih (fun v => (view v).tail) (fun t => emit (b :: t)) next
      cases b <;> simpa [scan, Tree.run, h, List.headD] using step

/-- Nonadaptive coordinate questions attain the lower bound. -/
theorem attainable (m : Nat) : ∃ t : Tree, Exact m t ∧ t.depth = m :=
  ⟨scan m id id, fun w h => scan_run m id id w h, scan_depth m id id⟩

end PermissionQueries
