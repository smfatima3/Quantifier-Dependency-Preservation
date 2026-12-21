import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)
def candidate (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → ∀ (b' : Bool), b' ≠ k → ∀ (b'' : Bool), b'' ≠ y → R b' k h y ∧ R b k h b'')
example : ¬ (gold (fun v0 v1 v2 v3 => False) ↔ candidate (fun v0 v1 v2 v3 => False)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
