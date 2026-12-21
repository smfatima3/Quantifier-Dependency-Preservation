import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ (R t z c l d))
def candidate (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ∀ d : Bool, ¬R t z c l d)
example : ¬ (gold (fun v0 v1 v2 v3 v4 => v4 = false) ↔ candidate (fun v0 v1 v2 v3 v4 => v4 = false)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
