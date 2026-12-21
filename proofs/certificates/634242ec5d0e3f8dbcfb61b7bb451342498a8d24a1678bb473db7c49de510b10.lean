import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 125000
def gold (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def candidate (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool) (k : Bool) (v : Bool) (u : Bool), R c k v u ∧ S u)
example : ¬ (gold (fun v0 v1 v2 v3 => v3 = false) (fun _ => True) ↔ candidate (fun v0 v1 v2 v3 => v3 = false) (fun _ => True)) := by
  simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]
