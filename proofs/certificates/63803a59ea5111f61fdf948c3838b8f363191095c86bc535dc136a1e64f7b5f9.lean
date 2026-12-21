import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)
def candidate (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b = k) ∧ ¬(b = h) ∧ ¬(b = y))
example : ¬ (gold (fun v0 v1 v2 v3 => True) ↔ candidate (fun v0 v1 v2 v3 => True)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
