import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 3000000
namespace internlm_v032
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ q : Bool, ∀ v : Bool, ∀ n : Bool, ∀ c : Bool, ∀ k : Bool, ∀ y : Bool, ¬ (R v c k y n q))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (q : Bool), ∀ (v n c k y : Bool), ¬R q v n c k y)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
theorem historical_item0_0 : ¬ item0 (fun a b c d e f => f ≠ a) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_0 : ¬ item1 (fun a b c d e f => f ≠ a) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_1 : ¬ item0 (fun a b c d e f => f ≠ b) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_1 : ¬ item1 (fun a b c d e f => f ≠ b) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_2 : ¬ item0 (fun a b c d e f => f ≠ c) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_2 : ¬ item1 (fun a b c d e f => f ≠ c) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_3 : ¬ item0 (fun a b c d e f => f ≠ d) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_3 : ¬ item1 (fun a b c d e f => f ≠ d) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_4 : ¬ item0 (fun a b c d e f => f ≠ e) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_4 : ¬ item1 (fun a b c d e f => f ≠ e) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_5 : item0 (fun a b c d e f => False) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_5 : item1 (fun a b c d e f => False) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem historical_item0_6 : ¬ item0 (fun a b c d e f => True) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem historical_item1_6 : ¬ item1 (fun a b c d e f => True) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item0_0 : ¬ item0 (fun a b c d e f => f = a) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item1_0 : ¬ item1 (fun a b c d e f => f = a) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item0_1 : ¬ item0 (fun a b c d e f => f = b) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item1_1 : ¬ item1 (fun a b c d e f => f = b) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item0_2 : ¬ item0 (fun a b c d e f => f = c) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item1_2 : ¬ item1 (fun a b c d e f => f = c) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item0_3 : ¬ item0 (fun a b c d e f => f = d) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item1_3 : ¬ item1 (fun a b c d e f => f = d) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item0_4 : ¬ item0 (fun a b c d e f => f = e) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem uniform_item1_4 : ¬ item1 (fun a b c d e f => f = e) := by
  simp [item1, Bool.forall_bool, Bool.exists_bool]
end internlm_v032
