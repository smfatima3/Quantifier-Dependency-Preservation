import Std

/- Independent supplementary checks for three cases in the manuscript. -/
set_option autoImplicit false
namespace Examples
abbrev Rel := Bool → Bool → Bool → Bool → Prop
def target (R : Rel) : Prop := ∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y
def block (R : Rel) : Prop := ∃ b : Bool, ∀ k h y, R b k h y
def retained (R : Rel) : Prop := ∀ (h : Bool), ∃ (b : Bool), ∀ (k y : Bool), R b k h y

theorem extracted (R : Rel) : target R ↔ block R := Iff.rfl
theorem not_repaired : ¬ (target (fun b _ h _ => b = h) ↔ retained (fun b _ h _ => b = h)) := by
  simp [target,retained,Bool.forall_bool,Bool.exists_bool]

abbrev Rel4 := Bool → Bool → Bool → Bool → Bool → Prop
def negative (R : Rel4) : Prop := ∃ d : Bool, ∀ t z c l : Bool, ¬ R t z c l d
def omitted (R : Rel4) : Prop := ∃ d : Bool, ∀ t z c l : Bool, R t z c l d
def reversed (R : Rel4) : Prop := ∃ d : Bool, ∀ l c z t : Bool, ¬ R t z c l d

theorem different : ¬ (negative (fun _ _ _ _ _ => True) ↔ omitted (fun _ _ _ _ _ => True)) := by
  simp [negative,omitted,Bool.forall_bool,Bool.exists_bool]

/-- Item 98 in the deterministic probe replay. The original labels stay frozen. -/
theorem supplementary (R : Rel4) : negative R ↔ reversed R := by
  constructor
  · rintro ⟨d, h⟩
    exact ⟨d, fun l c z t => h t z c l⟩
  · rintro ⟨d, h⟩
    exact ⟨d, fun t z c l => h l c z t⟩
end Examples
