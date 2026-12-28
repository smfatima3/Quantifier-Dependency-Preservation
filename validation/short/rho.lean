import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 1500000
namespace V284
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ d : Bool, ∃ a : Bool, ∀ h : Bool, ∀ l : Bool, ∀ n : Bool, S a → (R d l n t h a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀t d a h l n, S a → R d l n t h a)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V284
