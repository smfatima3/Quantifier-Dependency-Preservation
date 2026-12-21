import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l) ∧ S l)
def candidate (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool), ∃ (u : Bool), (R b v e u l ∧ S l))
example : ¬ (gold (fun v0 v1 v2 v3 v4 => v4 = false) (fun _ => True) ↔ candidate (fun v0 v1 v2 v3 v4 => v4 = false) (fun _ => True)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
