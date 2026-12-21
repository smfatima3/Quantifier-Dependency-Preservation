import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item48 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀h : Bool, ∃b : Bool, ∀k : Bool, ∀y : Bool, R b k h y)
abbrev p48c0 := item48 (fun y x0 x1 x2 => y = x0)
abbrev p48c1 := item48 (fun y x0 x1 x2 => y = x1)
abbrev p48c2 := item48 (fun y x0 x1 x2 => y = x2)
def item49 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀h, ∃b, ∀k, ∀y, R b k h y)
abbrev p49c0 := item49 (fun y x0 x1 x2 => y = x0)
abbrev p49c1 := item49 (fun y x0 x1 x2 => y = x1)
abbrev p49c2 := item49 (fun y x0 x1 x2 => y = x2)
def item50 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y)
abbrev p50c0 := item50 (fun y x0 x1 x2 => y = x0)
abbrev p50c1 := item50 (fun y x0 x1 x2 => y = x1)
abbrev p50c2 := item50 (fun y x0 x1 x2 => y = x2)
def item51 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h : Bool), ∃ (b : Bool), ∀ (k : Bool), ∀ (y : Bool), R b k h y)
abbrev p51c0 := item51 (fun y x0 x1 x2 => y = x0)
abbrev p51c1 := item51 (fun y x0 x1 x2 => y = x1)
abbrev p51c2 := item51 (fun y x0 x1 x2 => y = x2)
def item52 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b ↔ k) ∧ ¬(b ↔ h) ∧ ¬(b ↔ y))
abbrev p52c0 := item52 (fun y x0 x1 x2 => y = x0)
abbrev p52c1 := item52 (fun y x0 x1 x2 => y = x1)
abbrev p52c2 := item52 (fun y x0 x1 x2 => y = x2)
def item53 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b = k) ∧ ¬(b = h) ∧ ¬(b = y))
abbrev p53c0 := item53 (fun y x0 x1 x2 => y = x0)
abbrev p53c1 := item53 (fun y x0 x1 x2 => y = x1)
abbrev p53c2 := item53 (fun y x0 x1 x2 => y = x2)
def item54 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ b ≠ k ∧ b ≠ h ∧ b ≠ y)
abbrev p54c0 := item54 (fun y x0 x1 x2 => y = x0)
abbrev p54c1 := item54 (fun y x0 x1 x2 => y = x1)
abbrev p54c2 := item54 (fun y x0 x1 x2 => y = x2)
def item55 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h, ∃ b, ∀ k y, R b k h y)
abbrev p55c0 := item55 (fun y x0 x1 x2 => y = x0)
abbrev p55c1 := item55 (fun y x0 x1 x2 => y = x1)
abbrev p55c2 := item55 (fun y x0 x1 x2 => y = x2)
def item56 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k h y, R b k h y)
abbrev p56c0 := item56 (fun y x0 x1 x2 => y = x0)
abbrev p56c1 := item56 (fun y x0 x1 x2 => y = x1)
abbrev p56c2 := item56 (fun y x0 x1 x2 => y = x2)
def item57 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∃ b : Bool, ∀ k y, R b k h y)
abbrev p57c0 := item57 (fun y x0 x1 x2 => y = x0)
abbrev p57c1 := item57 (fun y x0 x1 x2 => y = x1)
abbrev p57c2 := item57 (fun y x0 x1 x2 => y = x2)
def item58 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h t p : Bool, R v h t p ∧ v = v ∧ v = v ∧ v = v)
abbrev p58c0 := item58 (fun y x0 x1 x2 => y = x0)
abbrev p58c1 := item58 (fun y x0 x1 x2 => y = x1)
abbrev p58c2 := item58 (fun y x0 x1 x2 => y = x2)
def item59 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h t p : Bool), ∃ (v : Bool), (R v h t p) ∧ (v ∧ h ∧ t ∧ p → v) ∧ (h ∧ t ∧ p → v) ∧ (t ∧ p → v) ∧ (p → v))
abbrev p59c0 := item59 (fun y x0 x1 x2 => y = x0)
abbrev p59c1 := item59 (fun y x0 x1 x2 => y = x1)
abbrev p59c2 := item59 (fun y x0 x1 x2 => y = x2)
def item60 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h t p, ∃ v, R v h t p ∧ (v ∧ h ∧ t ∧ p ∨ ¬v ∧ ¬h ∧ ¬t ∧ ¬p))
abbrev p60c0 := item60 (fun y x0 x1 x2 => y = x0)
abbrev p60c1 := item60 (fun y x0 x1 x2 => y = x1)
abbrev p60c2 := item60 (fun y x0 x1 x2 => y = x2)
def item61 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (v : Bool), ∀ (h t p : Bool), R v h t p)
abbrev p61c0 := item61 (fun y x0 x1 x2 => y = x0)
abbrev p61c1 := item61 (fun y x0 x1 x2 => y = x1)
abbrev p61c2 := item61 (fun y x0 x1 x2 => y = x2)
def item62 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ y : Bool, ∀ h : Bool, ∀ k : Bool, R b k h y)
abbrev p62c0 := item62 (fun y x0 x1 x2 => y = x0)
abbrev p62c1 := item62 (fun y x0 x1 x2 => y = x1)
abbrev p62c2 := item62 (fun y x0 x1 x2 => y = x2)
def item63 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k : Bool) (h : Bool) (y : Bool), ∃ (b : Bool), R b k h y)
abbrev p63c0 := item63 (fun y x0 x1 x2 => y = x0)
abbrev p63c1 := item63 (fun y x0 x1 x2 => y = x1)
abbrev p63c2 := item63 (fun y x0 x1 x2 => y = x2)
def item64 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b, (∀ k, ∀ h, ∀ y, R b k h y) ∧ (∀ k₁ k₂, R b k₁ = R b k₂) ∧ (∀ h₁ h₂, R b h₁ = R b h₂) ∧ (∀ y₁ y₂, R b y₁ = R b y₂))
abbrev p64c0 := item64 (fun y x0 x1 x2 => y = x0)
abbrev p64c1 := item64 (fun y x0 x1 x2 => y = x1)
abbrev p64c2 := item64 (fun y x0 x1 x2 => y = x2)
def item65 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b k h y : Bool), R b k h y)
abbrev p65c0 := item65 (fun y x0 x1 x2 => y = x0)
abbrev p65c1 := item65 (fun y x0 x1 x2 => y = x1)
abbrev p65c2 := item65 (fun y x0 x1 x2 => y = x2)
def item66 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ b : Bool, ∀ d : Bool, R c d b z ∧ S z)
abbrev p66c0 := item66 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p66c1 := item66 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p66c2 := item66 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item67 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ d : Bool, ∀ b : Bool, (R c d b z) ∧ S z)
abbrev p67c0 := item67 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p67c1 := item67 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p67c2 := item67 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item68 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ b : Bool, ∀ d : Bool, (R c d b z) ∧ S z)
abbrev p68c0 := item68 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p68c1 := item68 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p68c2 := item68 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item69 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool), ∃ (z : Bool), ∀ (d : Bool), ∀ (b : Bool), (R c d b z) ∧ S z)
abbrev p69c0 := item69 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p69c1 := item69 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p69c2 := item69 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item70 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c d b : Bool), ∃ (z : Bool), (R c d b z ∧ S z))
abbrev p70c0 := item70 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p70c1 := item70 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p70c2 := item70 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item71 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ d : Bool, ∀ b : Bool, R c d b z ∧ S z)
abbrev p71c0 := item71 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p71c1 := item71 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p71c2 := item71 (fun x0 x1 x2 y => y = x2) (fun _ => True)
theorem result_p48c0 : ¬ p48c0 := by simp [p48c0,item48,Bool.forall_bool,Bool.exists_bool]
theorem result_p48c1 : p48c1 := by simp [p48c1,item48,Bool.forall_bool,Bool.exists_bool]
theorem result_p48c2 : ¬ p48c2 := by simp [p48c2,item48,Bool.forall_bool,Bool.exists_bool]
theorem result_p49c0 : ¬ p49c0 := by simp [p49c0,item49,Bool.forall_bool,Bool.exists_bool]
theorem result_p49c1 : p49c1 := by simp [p49c1,item49,Bool.forall_bool,Bool.exists_bool]
theorem result_p49c2 : ¬ p49c2 := by simp [p49c2,item49,Bool.forall_bool,Bool.exists_bool]
theorem result_p50c0 : ¬ p50c0 := by simp [p50c0,item50,Bool.forall_bool,Bool.exists_bool]
theorem result_p50c1 : ¬ p50c1 := by simp [p50c1,item50,Bool.forall_bool,Bool.exists_bool]
theorem result_p50c2 : ¬ p50c2 := by simp [p50c2,item50,Bool.forall_bool,Bool.exists_bool]
theorem result_p51c0 : ¬ p51c0 := by simp [p51c0,item51,Bool.forall_bool,Bool.exists_bool]
theorem result_p51c1 : p51c1 := by simp [p51c1,item51,Bool.forall_bool,Bool.exists_bool]
theorem result_p51c2 : ¬ p51c2 := by simp [p51c2,item51,Bool.forall_bool,Bool.exists_bool]
theorem result_p52c0 : ¬ p52c0 := by simp [p52c0,item52,Bool.forall_bool,Bool.exists_bool]
theorem result_p52c1 : ¬ p52c1 := by simp [p52c1,item52,Bool.forall_bool,Bool.exists_bool]
theorem result_p52c2 : ¬ p52c2 := by simp [p52c2,item52,Bool.forall_bool,Bool.exists_bool]
theorem result_p53c0 : ¬ p53c0 := by simp [p53c0,item53,Bool.forall_bool,Bool.exists_bool]
theorem result_p53c1 : ¬ p53c1 := by simp [p53c1,item53,Bool.forall_bool,Bool.exists_bool]
theorem result_p53c2 : ¬ p53c2 := by simp [p53c2,item53,Bool.forall_bool,Bool.exists_bool]
theorem result_p54c0 : ¬ p54c0 := by simp [p54c0,item54,Bool.forall_bool,Bool.exists_bool]
theorem result_p54c1 : ¬ p54c1 := by simp [p54c1,item54,Bool.forall_bool,Bool.exists_bool]
theorem result_p54c2 : ¬ p54c2 := by simp [p54c2,item54,Bool.forall_bool,Bool.exists_bool]
theorem result_p55c0 : ¬ p55c0 := by simp [p55c0,item55,Bool.forall_bool,Bool.exists_bool]
theorem result_p55c1 : p55c1 := by simp [p55c1,item55,Bool.forall_bool,Bool.exists_bool]
theorem result_p55c2 : ¬ p55c2 := by simp [p55c2,item55,Bool.forall_bool,Bool.exists_bool]
theorem result_p56c0 : ¬ p56c0 := by simp [p56c0,item56,Bool.forall_bool,Bool.exists_bool]
theorem result_p56c1 : ¬ p56c1 := by simp [p56c1,item56,Bool.forall_bool,Bool.exists_bool]
theorem result_p56c2 : ¬ p56c2 := by simp [p56c2,item56,Bool.forall_bool,Bool.exists_bool]
theorem result_p57c0 : ¬ p57c0 := by simp [p57c0,item57,Bool.forall_bool,Bool.exists_bool]
theorem result_p57c1 : p57c1 := by simp [p57c1,item57,Bool.forall_bool,Bool.exists_bool]
theorem result_p57c2 : ¬ p57c2 := by simp [p57c2,item57,Bool.forall_bool,Bool.exists_bool]
theorem result_p58c0 : ¬ p58c0 := by simp [p58c0,item58,Bool.forall_bool,Bool.exists_bool]
theorem result_p58c1 : ¬ p58c1 := by simp [p58c1,item58,Bool.forall_bool,Bool.exists_bool]
theorem result_p58c2 : ¬ p58c2 := by simp [p58c2,item58,Bool.forall_bool,Bool.exists_bool]
theorem result_p59c0 : ¬ p59c0 := by simp [p59c0,item59,Bool.forall_bool,Bool.exists_bool]
theorem result_p59c1 : ¬ p59c1 := by simp [p59c1,item59,Bool.forall_bool,Bool.exists_bool]
theorem result_p59c2 : p59c2 := by simp [p59c2,item59,Bool.forall_bool,Bool.exists_bool]
theorem result_p60c0 : ¬ p60c0 := by simp [p60c0,item60,Bool.forall_bool,Bool.exists_bool]
theorem result_p60c1 : ¬ p60c1 := by simp [p60c1,item60,Bool.forall_bool,Bool.exists_bool]
theorem result_p60c2 : ¬ p60c2 := by simp [p60c2,item60,Bool.forall_bool,Bool.exists_bool]
theorem result_p61c0 : ¬ p61c0 := by simp [p61c0,item61,Bool.forall_bool,Bool.exists_bool]
theorem result_p61c1 : ¬ p61c1 := by simp [p61c1,item61,Bool.forall_bool,Bool.exists_bool]
theorem result_p61c2 : ¬ p61c2 := by simp [p61c2,item61,Bool.forall_bool,Bool.exists_bool]
theorem result_p62c0 : ¬ p62c0 := by simp [p62c0,item62,Bool.forall_bool,Bool.exists_bool]
theorem result_p62c1 : ¬ p62c1 := by simp [p62c1,item62,Bool.forall_bool,Bool.exists_bool]
theorem result_p62c2 : ¬ p62c2 := by simp [p62c2,item62,Bool.forall_bool,Bool.exists_bool]
theorem result_p63c0 : p63c0 := by simp [p63c0,item63,Bool.forall_bool,Bool.exists_bool]
theorem result_p63c1 : p63c1 := by simp [p63c1,item63,Bool.forall_bool,Bool.exists_bool]
theorem result_p63c2 : p63c2 := by simp [p63c2,item63,Bool.forall_bool,Bool.exists_bool]
theorem result_p64c0 : ¬ p64c0 := by simp [p64c0,item64,Bool.forall_bool,Bool.exists_bool]
theorem result_p64c1 : ¬ p64c1 := by simp [p64c1,item64,Bool.forall_bool,Bool.exists_bool]
theorem result_p64c2 : ¬ p64c2 := by simp [p64c2,item64,Bool.forall_bool,Bool.exists_bool]
theorem result_p65c0 : ¬ p65c0 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem result_p65c1 : ¬ p65c1 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem result_p65c2 : ¬ p65c2 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem result_p66c0 : p66c0 := by simp [p66c0,item66,Bool.forall_bool,Bool.exists_bool]
theorem result_p66c1 : ¬ p66c1 := by simp [p66c1,item66,Bool.forall_bool,Bool.exists_bool]
theorem result_p66c2 : ¬ p66c2 := by simp [p66c2,item66,Bool.forall_bool,Bool.exists_bool]
theorem result_p67c0 : p67c0 := by simp [p67c0,item67,Bool.forall_bool,Bool.exists_bool]
theorem result_p67c1 : ¬ p67c1 := by simp [p67c1,item67,Bool.forall_bool,Bool.exists_bool]
theorem result_p67c2 : ¬ p67c2 := by simp [p67c2,item67,Bool.forall_bool,Bool.exists_bool]
theorem result_p68c0 : p68c0 := by simp [p68c0,item68,Bool.forall_bool,Bool.exists_bool]
theorem result_p68c1 : ¬ p68c1 := by simp [p68c1,item68,Bool.forall_bool,Bool.exists_bool]
theorem result_p68c2 : ¬ p68c2 := by simp [p68c2,item68,Bool.forall_bool,Bool.exists_bool]
theorem result_p69c0 : p69c0 := by simp [p69c0,item69,Bool.forall_bool,Bool.exists_bool]
theorem result_p69c1 : ¬ p69c1 := by simp [p69c1,item69,Bool.forall_bool,Bool.exists_bool]
theorem result_p69c2 : ¬ p69c2 := by simp [p69c2,item69,Bool.forall_bool,Bool.exists_bool]
theorem result_p70c0 : p70c0 := by simp [p70c0,item70,Bool.forall_bool,Bool.exists_bool]
theorem result_p70c1 : p70c1 := by simp [p70c1,item70,Bool.forall_bool,Bool.exists_bool]
theorem result_p70c2 : p70c2 := by simp [p70c2,item70,Bool.forall_bool,Bool.exists_bool]
theorem result_p71c0 : p71c0 := by simp [p71c0,item71,Bool.forall_bool,Bool.exists_bool]
theorem result_p71c1 : ¬ p71c1 := by simp [p71c1,item71,Bool.forall_bool,Bool.exists_bool]
theorem result_p71c2 : ¬ p71c2 := by simp [p71c2,item71,Bool.forall_bool,Bool.exists_bool]
