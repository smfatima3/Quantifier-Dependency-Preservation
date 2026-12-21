import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
def candidate (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool) (y : Bool), S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
example : ¬ (gold (fun v0 v1 v2 v3 v4 => v4 = false) (fun _ => True) ↔ candidate (fun v0 v1 v2 v3 v4 => v4 = false) (fun _ => True)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
