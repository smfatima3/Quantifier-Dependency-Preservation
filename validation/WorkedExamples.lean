import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 1500000

namespace qwen_v052
-- Dropping the negation.
-- Five coordinates and two constants, in order.
-- Reference 1010010   Candidate 1010001
def source (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := ∀ x : Bool, ∀ k : Bool, ∃ v : Bool, ∀ t : Bool, ∀ j : Bool, ∀ d : Bool, ¬ (R k d x t j v)
def candidate (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := ∀ (x k v : Bool), ∃ (v' : Bool), ∀ (t j d : Bool), R k d x t j v'
def exampleR (u v w x y z : Bool) : Prop := False
theorem separates : ¬ (source exampleR ↔ candidate exampleR) := by
  simp [source, candidate, exampleR, Bool.forall_bool, Bool.exists_bool]
end qwen_v052

namespace deepseek_v016
-- The reference puts its witness first. The candidate puts the first universal there.
-- Five coordinates and two constants, in order.
-- Reference 1000001   Candidate 1000001
def source (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := ∀ g : Bool, ∃ e : Bool, ∀ k : Bool, ∀ p : Bool, ∀ a : Bool, ∀ v : Bool, R e g k a p v
def candidate (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := ∀ (g : Bool), ∃ (e : Bool), ∀ (k p a v : Bool), R g e k p a v
def exampleR (u v w x y z : Bool) : Prop := u = true
theorem separates : ¬ (source exampleR ↔ candidate exampleR) := by
  simp [source, candidate, exampleR, Bool.forall_bool, Bool.exists_bool]
end deepseek_v016

namespace deepseek_v122
-- The candidate separates the guard from the existential witness.
-- Five coordinates and two constants, in order.
-- Reference 1101011   Candidate 1101011
def source (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := ∀ d : Bool, ∀ q : Bool, ∀ l : Bool, ∃ a : Bool, ∀ p : Bool, ∀ x : Bool, S a → (R q l x d p a)
def candidate (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := ∀ (d q l a : Bool), S a → ∃ (a : Bool), ∀ (p x : Bool), R q l x d p a
def exampleR (u v w x y z : Bool) : Prop := False
def exampleS : Bool → Prop := fun x => x = true
theorem separates : ¬ (source exampleR exampleS ↔ candidate exampleR exampleS) := by
  simp [source, candidate, exampleR, exampleS, Bool.forall_bool, Bool.exists_bool]
end deepseek_v122


namespace qwen_v052
theorem historical_source_0 : source (fun u v w x y z => z ≠ u) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_0 : candidate (fun u v w x y z => z ≠ u) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_1 : ¬ source (fun u v w x y z => z ≠ v) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_1 : ¬ candidate (fun u v w x y z => z ≠ v) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_2 : source (fun u v w x y z => z ≠ w) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_2 : candidate (fun u v w x y z => z ≠ w) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_3 : ¬ source (fun u v w x y z => z ≠ x) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_3 : ¬ candidate (fun u v w x y z => z ≠ x) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_4 : ¬ source (fun u v w x y z => z ≠ y) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_4 : ¬ candidate (fun u v w x y z => z ≠ y) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_5 : source (fun u v w x y z => False) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_5 : ¬ candidate (fun u v w x y z => False) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_6 : ¬ source (fun u v w x y z => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_6 : candidate (fun u v w x y z => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem uniform_source_0 : source (fun u v w x y z => z = u) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem uniform_candidate_0 : candidate (fun u v w x y z => z = u) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem uniform_source_1 : ¬ source (fun u v w x y z => z = v) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem uniform_candidate_1 : ¬ candidate (fun u v w x y z => z = v) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem uniform_source_2 : source (fun u v w x y z => z = w) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem uniform_candidate_2 : candidate (fun u v w x y z => z = w) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem uniform_source_3 : ¬ source (fun u v w x y z => z = x) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem uniform_candidate_3 : ¬ candidate (fun u v w x y z => z = x) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem uniform_source_4 : ¬ source (fun u v w x y z => z = y) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem uniform_candidate_4 : ¬ candidate (fun u v w x y z => z = y) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
end qwen_v052
namespace deepseek_v016
theorem historical_source_0 : source (fun u v w x y z => u = v) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_0 : candidate (fun u v w x y z => u = v) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_1 : ¬ source (fun u v w x y z => u = w) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_1 : ¬ candidate (fun u v w x y z => u = w) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_2 : ¬ source (fun u v w x y z => u = x) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_2 : ¬ candidate (fun u v w x y z => u = x) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_3 : ¬ source (fun u v w x y z => u = y) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_3 : ¬ candidate (fun u v w x y z => u = y) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_4 : ¬ source (fun u v w x y z => u = z) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_4 : ¬ candidate (fun u v w x y z => u = z) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_5 : ¬ source (fun u v w x y z => False) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_5 : ¬ candidate (fun u v w x y z => False) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_6 : source (fun u v w x y z => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_6 : candidate (fun u v w x y z => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
end deepseek_v016
namespace deepseek_v122
theorem historical_source_0 : source (fun u v w x y z => z = u) (fun _ => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_0 : candidate (fun u v w x y z => z = u) (fun _ => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_1 : source (fun u v w x y z => z = v) (fun _ => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_1 : candidate (fun u v w x y z => z = v) (fun _ => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_2 : ¬ source (fun u v w x y z => z = w) (fun _ => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_2 : ¬ candidate (fun u v w x y z => z = w) (fun _ => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_3 : source (fun u v w x y z => z = x) (fun _ => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_3 : candidate (fun u v w x y z => z = x) (fun _ => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_4 : ¬ source (fun u v w x y z => z = y) (fun _ => True) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_4 : ¬ candidate (fun u v w x y z => z = y) (fun _ => True) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_5 : source (fun u v w x y z => False) (fun _ => False) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_5 : candidate (fun u v w x y z => False) (fun _ => False) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
theorem historical_source_6 : source (fun u v w x y z => True) (fun _ => False) := by
  simp [source, Bool.forall_bool, Bool.exists_bool]
theorem historical_candidate_6 : candidate (fun u v w x y z => True) (fun _ => False) := by
  simp [candidate, Bool.forall_bool, Bool.exists_bool]
end deepseek_v122
