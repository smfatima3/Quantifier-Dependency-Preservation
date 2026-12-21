import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item120 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, R t z c l d → ¬R t z c l d)
abbrev p120c0 := item120 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p120c1 := item120 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p120c2 := item120 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p120c3 := item120 (fun x0 x1 x2 x3 y => y ≠ x3)
def item121 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d ∧ (¬ (R t z c l d)))
abbrev p121c0 := item121 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p121c1 := item121 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p121c2 := item121 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p121c3 := item121 (fun x0 x1 x2 x3 y => y ≠ x3)
def item122 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), (∀ (t z c l : Bool), d = true ∧ ¬ R t z c l d))
abbrev p122c0 := item122 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p122c1 := item122 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p122c2 := item122 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p122c3 := item122 (fun x0 x1 x2 x3 y => y ≠ x3)
def item123 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ∀ d : Bool, ¬R t z c l d)
abbrev p123c0 := item123 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p123c1 := item123 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p123c2 := item123 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p123c3 := item123 (fun x0 x1 x2 x3 y => y ≠ x3)
def item124 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (¬ ∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d)
abbrev p124c0 := item124 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p124c1 := item124 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p124c2 := item124 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p124c3 := item124 (fun x0 x1 x2 x3 y => y ≠ x3)
def item125 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d, ∀ t z c l, ¬ R t z c l d)
abbrev p125c0 := item125 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p125c1 := item125 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p125c2 := item125 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p125c3 := item125 (fun x0 x1 x2 x3 y => y ≠ x3)
def item126 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀l, ∃d, ∀t, ∀z, ∀c, ¬R t z c l d)
abbrev p126c0 := item126 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p126c1 := item126 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p126c2 := item126 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p126c3 := item126 (fun x0 x1 x2 x3 y => y ≠ x3)
def item127 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀l, ∃d, ∀t, ∀z, ∀c, ¬(R t z c l d))
abbrev p127c0 := item127 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p127c1 := item127 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p127c2 := item127 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p127c3 := item127 (fun x0 x1 x2 x3 y => y ≠ x3)
def item128 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d = t ∧ d = z ∧ d = c ∧ d = l)
abbrev p128c0 := item128 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p128c1 := item128 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p128c2 := item128 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p128c3 := item128 (fun x0 x1 x2 x3 y => y ≠ x3)
def item129 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t z c l : Bool, ¬ R t z c l d)
abbrev p129c0 := item129 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p129c1 := item129 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p129c2 := item129 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p129c3 := item129 (fun x0 x1 x2 x3 y => y ≠ x3)
def item130 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d)
abbrev p130c0 := item130 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p130c1 := item130 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p130c2 := item130 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p130c3 := item130 (fun x0 x1 x2 x3 y => y ≠ x3)
def item131 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t : Bool), ∀ (z : Bool), ∀ (c : Bool), ¬ R t z c l d)
abbrev p131c0 := item131 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p131c1 := item131 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p131c2 := item131 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p131c3 := item131 (fun x0 x1 x2 x3 y => y ≠ x3)
def item132 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m : Bool, ∀ e b c x : Bool, ¬ (R e b c x m))
abbrev p132c0 := item132 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p132c1 := item132 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p132c2 := item132 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p132c3 := item132 (fun x0 x1 x2 x3 y => y ≠ x3)
def item133 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (m : Bool), ∀ (e b c x : Bool), ¬ (R e b c x m))
abbrev p133c0 := item133 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p133c1 := item133 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p133c2 := item133 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p133c3 := item133 (fun x0 x1 x2 x3 y => y ≠ x3)
def item134 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m, ∀ e b c x, ¬ R e b c x m)
abbrev p134c0 := item134 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p134c1 := item134 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p134c2 := item134 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p134c3 := item134 (fun x0 x1 x2 x3 y => y ≠ x3)
def item135 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (¬ (R e b c x m) ∧ (m = true ∨ m = false)) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false))
abbrev p135c0 := item135 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p135c1 := item135 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p135c2 := item135 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p135c3 := item135 (fun x0 x1 x2 x3 y => y ≠ x3)
def item136 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (¬ (R e b c x m) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false)))
abbrev p136c0 := item136 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p136c1 := item136 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p136c2 := item136 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p136c3 := item136 (fun x0 x1 x2 x3 y => y ≠ x3)
def item137 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (R e b c x m = false ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false)))
abbrev p137c0 := item137 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p137c1 := item137 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p137c2 := item137 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p137c3 := item137 (fun x0 x1 x2 x3 y => y ≠ x3)
def item138 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = true ∨ m = false) ∧ (m = e ∨ m ≠ e) ∧ (m = b ∨ m ≠ b) ∧ (m = c ∨ m ≠ c) ∧ (m = x ∨ m ≠ x))
abbrev p138c0 := item138 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p138c1 := item138 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p138c2 := item138 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p138c3 := item138 (fun x0 x1 x2 x3 y => y ≠ x3)
def item139 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = e ∨ m ≠ e) ∧ (m = b ∨ m ≠ b) ∧ (m = c ∨ m ≠ c) ∧ (m = x ∨ m ≠ x))
abbrev p139c0 := item139 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p139c1 := item139 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p139c2 := item139 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p139c3 := item139 (fun x0 x1 x2 x3 y => y ≠ x3)
def item140 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = e ∨ ¬ (m = e)) ∧ (m = b ∨ ¬ (m = b)) ∧ (m = c ∨ ¬ (m = c)) ∧ (m = x ∨ ¬ (m = x)))
abbrev p140c0 := item140 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p140c1 := item140 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p140c2 := item140 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p140c3 := item140 (fun x0 x1 x2 x3 y => y ≠ x3)
def item141 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃(d : Bool), ∀(t : Bool), ∀(z : Bool), ∀(c : Bool), ∀(l : Bool), ¬(R t z c l d))
abbrev p141c0 := item141 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p141c1 := item141 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p141c2 := item141 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p141c3 := item141 (fun x0 x1 x2 x3 y => y ≠ x3)
def item142 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c l : Bool) (d : Bool), ¬ (R t z c l d))
abbrev p142c0 := item142 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p142c1 := item142 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p142c2 := item142 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p142c3 := item142 (fun x0 x1 x2 x3 y => y ≠ x3)
def item143 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c l d : Bool), ¬ (R t z c l d) → (R t z c l d) = False ∧ (R t z c l d) = False ∧ (R t z c l d) = False ∧ (R t z c l d) = False)
abbrev p143c0 := item143 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p143c1 := item143 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p143c2 := item143 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p143c3 := item143 (fun x0 x1 x2 x3 y => y ≠ x3)
theorem result_p120c0 : ¬ p120c0 := by simp [p120c0,item120,Bool.forall_bool,Bool.exists_bool]
theorem result_p120c1 : ¬ p120c1 := by simp [p120c1,item120,Bool.forall_bool,Bool.exists_bool]
theorem result_p120c2 : ¬ p120c2 := by simp [p120c2,item120,Bool.forall_bool,Bool.exists_bool]
theorem result_p120c3 : p120c3 := by simp [p120c3,item120,Bool.forall_bool,Bool.exists_bool]
theorem result_p121c0 : ¬ p121c0 := by simp [p121c0,item121,Bool.forall_bool,Bool.exists_bool]
theorem result_p121c1 : ¬ p121c1 := by simp [p121c1,item121,Bool.forall_bool,Bool.exists_bool]
theorem result_p121c2 : ¬ p121c2 := by simp [p121c2,item121,Bool.forall_bool,Bool.exists_bool]
theorem result_p121c3 : ¬ p121c3 := by simp [p121c3,item121,Bool.forall_bool,Bool.exists_bool]
theorem result_p122c0 : ¬ p122c0 := by simp [p122c0,item122,Bool.forall_bool,Bool.exists_bool]
theorem result_p122c1 : ¬ p122c1 := by simp [p122c1,item122,Bool.forall_bool,Bool.exists_bool]
theorem result_p122c2 : ¬ p122c2 := by simp [p122c2,item122,Bool.forall_bool,Bool.exists_bool]
theorem result_p122c3 : ¬ p122c3 := by simp [p122c3,item122,Bool.forall_bool,Bool.exists_bool]
theorem result_p123c0 : ¬ p123c0 := by simp [p123c0,item123,Bool.forall_bool,Bool.exists_bool]
theorem result_p123c1 : ¬ p123c1 := by simp [p123c1,item123,Bool.forall_bool,Bool.exists_bool]
theorem result_p123c2 : ¬ p123c2 := by simp [p123c2,item123,Bool.forall_bool,Bool.exists_bool]
theorem result_p123c3 : ¬ p123c3 := by simp [p123c3,item123,Bool.forall_bool,Bool.exists_bool]
theorem result_p124c0 : p124c0 := by simp [p124c0,item124,Bool.forall_bool,Bool.exists_bool]
theorem result_p124c1 : p124c1 := by simp [p124c1,item124,Bool.forall_bool,Bool.exists_bool]
theorem result_p124c2 : p124c2 := by simp [p124c2,item124,Bool.forall_bool,Bool.exists_bool]
theorem result_p124c3 : p124c3 := by simp [p124c3,item124,Bool.forall_bool,Bool.exists_bool]
theorem result_p125c0 : ¬ p125c0 := by simp [p125c0,item125,Bool.forall_bool,Bool.exists_bool]
theorem result_p125c1 : ¬ p125c1 := by simp [p125c1,item125,Bool.forall_bool,Bool.exists_bool]
theorem result_p125c2 : ¬ p125c2 := by simp [p125c2,item125,Bool.forall_bool,Bool.exists_bool]
theorem result_p125c3 : ¬ p125c3 := by simp [p125c3,item125,Bool.forall_bool,Bool.exists_bool]
theorem result_p126c0 : ¬ p126c0 := by simp [p126c0,item126,Bool.forall_bool,Bool.exists_bool]
theorem result_p126c1 : ¬ p126c1 := by simp [p126c1,item126,Bool.forall_bool,Bool.exists_bool]
theorem result_p126c2 : ¬ p126c2 := by simp [p126c2,item126,Bool.forall_bool,Bool.exists_bool]
theorem result_p126c3 : p126c3 := by simp [p126c3,item126,Bool.forall_bool,Bool.exists_bool]
theorem result_p127c0 : ¬ p127c0 := by simp [p127c0,item127,Bool.forall_bool,Bool.exists_bool]
theorem result_p127c1 : ¬ p127c1 := by simp [p127c1,item127,Bool.forall_bool,Bool.exists_bool]
theorem result_p127c2 : ¬ p127c2 := by simp [p127c2,item127,Bool.forall_bool,Bool.exists_bool]
theorem result_p127c3 : p127c3 := by simp [p127c3,item127,Bool.forall_bool,Bool.exists_bool]
theorem result_p128c0 : ¬ p128c0 := by simp [p128c0,item128,Bool.forall_bool,Bool.exists_bool]
theorem result_p128c1 : ¬ p128c1 := by simp [p128c1,item128,Bool.forall_bool,Bool.exists_bool]
theorem result_p128c2 : ¬ p128c2 := by simp [p128c2,item128,Bool.forall_bool,Bool.exists_bool]
theorem result_p128c3 : ¬ p128c3 := by simp [p128c3,item128,Bool.forall_bool,Bool.exists_bool]
theorem result_p129c0 : ¬ p129c0 := by simp [p129c0,item129,Bool.forall_bool,Bool.exists_bool]
theorem result_p129c1 : ¬ p129c1 := by simp [p129c1,item129,Bool.forall_bool,Bool.exists_bool]
theorem result_p129c2 : ¬ p129c2 := by simp [p129c2,item129,Bool.forall_bool,Bool.exists_bool]
theorem result_p129c3 : ¬ p129c3 := by simp [p129c3,item129,Bool.forall_bool,Bool.exists_bool]
theorem result_p130c0 : ¬ p130c0 := by simp [p130c0,item130,Bool.forall_bool,Bool.exists_bool]
theorem result_p130c1 : ¬ p130c1 := by simp [p130c1,item130,Bool.forall_bool,Bool.exists_bool]
theorem result_p130c2 : ¬ p130c2 := by simp [p130c2,item130,Bool.forall_bool,Bool.exists_bool]
theorem result_p130c3 : ¬ p130c3 := by simp [p130c3,item130,Bool.forall_bool,Bool.exists_bool]
theorem result_p131c0 : ¬ p131c0 := by simp [p131c0,item131,Bool.forall_bool,Bool.exists_bool]
theorem result_p131c1 : ¬ p131c1 := by simp [p131c1,item131,Bool.forall_bool,Bool.exists_bool]
theorem result_p131c2 : ¬ p131c2 := by simp [p131c2,item131,Bool.forall_bool,Bool.exists_bool]
theorem result_p131c3 : p131c3 := by simp [p131c3,item131,Bool.forall_bool,Bool.exists_bool]
theorem result_p132c0 : ¬ p132c0 := by simp [p132c0,item132,Bool.forall_bool,Bool.exists_bool]
theorem result_p132c1 : ¬ p132c1 := by simp [p132c1,item132,Bool.forall_bool,Bool.exists_bool]
theorem result_p132c2 : ¬ p132c2 := by simp [p132c2,item132,Bool.forall_bool,Bool.exists_bool]
theorem result_p132c3 : ¬ p132c3 := by simp [p132c3,item132,Bool.forall_bool,Bool.exists_bool]
theorem result_p133c0 : ¬ p133c0 := by simp [p133c0,item133,Bool.forall_bool,Bool.exists_bool]
theorem result_p133c1 : ¬ p133c1 := by simp [p133c1,item133,Bool.forall_bool,Bool.exists_bool]
theorem result_p133c2 : ¬ p133c2 := by simp [p133c2,item133,Bool.forall_bool,Bool.exists_bool]
theorem result_p133c3 : ¬ p133c3 := by simp [p133c3,item133,Bool.forall_bool,Bool.exists_bool]
theorem result_p134c0 : ¬ p134c0 := by simp [p134c0,item134,Bool.forall_bool,Bool.exists_bool]
theorem result_p134c1 : ¬ p134c1 := by simp [p134c1,item134,Bool.forall_bool,Bool.exists_bool]
theorem result_p134c2 : ¬ p134c2 := by simp [p134c2,item134,Bool.forall_bool,Bool.exists_bool]
theorem result_p134c3 : ¬ p134c3 := by simp [p134c3,item134,Bool.forall_bool,Bool.exists_bool]
theorem result_p135c0 : p135c0 := by simp [p135c0,item135,Bool.forall_bool,Bool.exists_bool]
theorem result_p135c1 : p135c1 := by simp [p135c1,item135,Bool.forall_bool,Bool.exists_bool]
theorem result_p135c2 : p135c2 := by simp [p135c2,item135,Bool.forall_bool,Bool.exists_bool]
theorem result_p135c3 : p135c3 := by simp [p135c3,item135,Bool.forall_bool,Bool.exists_bool]
theorem result_p136c0 : p136c0 := by simp [p136c0,item136,Bool.forall_bool,Bool.exists_bool]
theorem result_p136c1 : p136c1 := by simp [p136c1,item136,Bool.forall_bool,Bool.exists_bool]
theorem result_p136c2 : p136c2 := by simp [p136c2,item136,Bool.forall_bool,Bool.exists_bool]
theorem result_p136c3 : p136c3 := by simp [p136c3,item136,Bool.forall_bool,Bool.exists_bool]
theorem result_p137c0 : p137c0 := by simp [p137c0,item137,Bool.forall_bool,Bool.exists_bool]
theorem result_p137c1 : p137c1 := by simp [p137c1,item137,Bool.forall_bool,Bool.exists_bool]
theorem result_p137c2 : p137c2 := by simp [p137c2,item137,Bool.forall_bool,Bool.exists_bool]
theorem result_p137c3 : p137c3 := by simp [p137c3,item137,Bool.forall_bool,Bool.exists_bool]
theorem result_p138c0 : p138c0 := by simp [p138c0,item138,Bool.forall_bool,Bool.exists_bool]
theorem result_p138c1 : p138c1 := by simp [p138c1,item138,Bool.forall_bool,Bool.exists_bool]
theorem result_p138c2 : p138c2 := by simp [p138c2,item138,Bool.forall_bool,Bool.exists_bool]
theorem result_p138c3 : p138c3 := by simp [p138c3,item138,Bool.forall_bool,Bool.exists_bool]
theorem result_p139c0 : p139c0 := by simp [p139c0,item139,Bool.forall_bool,Bool.exists_bool]
theorem result_p139c1 : p139c1 := by simp [p139c1,item139,Bool.forall_bool,Bool.exists_bool]
theorem result_p139c2 : p139c2 := by simp [p139c2,item139,Bool.forall_bool,Bool.exists_bool]
theorem result_p139c3 : p139c3 := by simp [p139c3,item139,Bool.forall_bool,Bool.exists_bool]
theorem result_p140c0 : p140c0 := by simp [p140c0,item140,Bool.forall_bool,Bool.exists_bool]
theorem result_p140c1 : p140c1 := by simp [p140c1,item140,Bool.forall_bool,Bool.exists_bool]
theorem result_p140c2 : p140c2 := by simp [p140c2,item140,Bool.forall_bool,Bool.exists_bool]
theorem result_p140c3 : p140c3 := by simp [p140c3,item140,Bool.forall_bool,Bool.exists_bool]
theorem result_p141c0 : ¬ p141c0 := by simp [p141c0,item141,Bool.forall_bool,Bool.exists_bool]
theorem result_p141c1 : ¬ p141c1 := by simp [p141c1,item141,Bool.forall_bool,Bool.exists_bool]
theorem result_p141c2 : ¬ p141c2 := by simp [p141c2,item141,Bool.forall_bool,Bool.exists_bool]
theorem result_p141c3 : ¬ p141c3 := by simp [p141c3,item141,Bool.forall_bool,Bool.exists_bool]
theorem result_p142c0 : ¬ p142c0 := by simp [p142c0,item142,Bool.forall_bool,Bool.exists_bool]
theorem result_p142c1 : ¬ p142c1 := by simp [p142c1,item142,Bool.forall_bool,Bool.exists_bool]
theorem result_p142c2 : ¬ p142c2 := by simp [p142c2,item142,Bool.forall_bool,Bool.exists_bool]
theorem result_p142c3 : ¬ p142c3 := by simp [p142c3,item142,Bool.forall_bool,Bool.exists_bool]
theorem result_p143c0 : p143c0 := by simp [p143c0,item143,Bool.forall_bool,Bool.exists_bool]
theorem result_p143c1 : p143c1 := by simp [p143c1,item143,Bool.forall_bool,Bool.exists_bool]
theorem result_p143c2 : p143c2 := by simp [p143c2,item143,Bool.forall_bool,Bool.exists_bool]
theorem result_p143c3 : p143c3 := by simp [p143c3,item143,Bool.forall_bool,Bool.exists_bool]
