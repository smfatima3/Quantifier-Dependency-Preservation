import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h : Bool, ∀ t : Bool, ∀ p : Bool, R v h t p)
def candidate (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h t p, ∃ v, R v h t p ∧ (v ∧ h ∧ t ∧ p ∨ ¬v ∧ ¬h ∧ ¬t ∧ ¬p))
example : ¬ (gold (fun v0 v1 v2 v3 => True) ↔ candidate (fun v0 v1 v2 v3 => True)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
