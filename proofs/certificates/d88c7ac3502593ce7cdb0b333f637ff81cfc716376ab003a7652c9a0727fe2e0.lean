import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
def candidate (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, R e p j c → S c)
example : ¬ (gold (fun v0 v1 v2 v3 => True) (fun _ => False) ↔ candidate (fun v0 v1 v2 v3 => True) (fun _ => False)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
