import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 3000000
namespace deepseek_v122
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ q : Bool, ∀ l : Bool, ∃ a : Bool, ∀ p : Bool, ∀ x : Bool, S a → (R q l x d p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d q l a : Bool), S a → ∃ (a : Bool), ∀ (p x : Bool), R q l x d p a)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
theorem historical_item0_0 : item0 (fun a b c d e f => f = a) (fun _ => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_0 : item1 (fun a b c d e f => f = a) (fun _ => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_1 : item0 (fun a b c d e f => f = b) (fun _ => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_1 : item1 (fun a b c d e f => f = b) (fun _ => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_2 : ¬ item0 (fun a b c d e f => f = c) (fun _ => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_2 : ¬ item1 (fun a b c d e f => f = c) (fun _ => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_3 : item0 (fun a b c d e f => f = d) (fun _ => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_3 : item1 (fun a b c d e f => f = d) (fun _ => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_4 : ¬ item0 (fun a b c d e f => f = e) (fun _ => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_4 : ¬ item1 (fun a b c d e f => f = e) (fun _ => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_5 : item0 (fun a b c d e f => False) (fun _ => False) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_5 : item1 (fun a b c d e f => False) (fun _ => False) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_6 : item0 (fun a b c d e f => True) (fun _ => False) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_6 : item1 (fun a b c d e f => True) (fun _ => False) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
end deepseek_v122
