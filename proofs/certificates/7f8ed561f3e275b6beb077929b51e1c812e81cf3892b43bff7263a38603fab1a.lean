import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∀ k : Bool, ∃ c : Bool, R c v b a k)
def candidate (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k → ∃ (c : Bool), c ∧ c ∧ c)
example : ¬ (gold (fun v0 v1 v2 v3 v4 => False) ↔ candidate (fun v0 v1 v2 v3 v4 => False)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
