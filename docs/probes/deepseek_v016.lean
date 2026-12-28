import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 3000000
namespace deepseek_v016
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∃ e : Bool, ∀ k : Bool, ∀ p : Bool, ∀ a : Bool, ∀ v : Bool, R e g k a p v)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g : Bool), ∃ (e : Bool), ∀ (k p a v : Bool), R g e k p a v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
theorem historical_item0_0 : item0 (fun a b c d e f => a = b) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_0 : item1 (fun a b c d e f => a = b) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_1 : ¬ item0 (fun a b c d e f => a = c) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_1 : ¬ item1 (fun a b c d e f => a = c) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_2 : ¬ item0 (fun a b c d e f => a = d) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_2 : ¬ item1 (fun a b c d e f => a = d) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_3 : ¬ item0 (fun a b c d e f => a = e) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_3 : ¬ item1 (fun a b c d e f => a = e) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_4 : ¬ item0 (fun a b c d e f => a = f) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_4 : ¬ item1 (fun a b c d e f => a = f) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_5 : ¬ item0 (fun a b c d e f => False) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_5 : ¬ item1 (fun a b c d e f => False) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_6 : item0 (fun a b c d e f => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_6 : item1 (fun a b c d e f => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
end deepseek_v016
