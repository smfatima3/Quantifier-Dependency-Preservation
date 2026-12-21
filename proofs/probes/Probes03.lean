import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item72 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (z : Bool → Bool → Bool → Bool), (∀ (c d b : Bool), R c d b (z c d b)) ∧ ∀ (c d b : Bool), S (z c d b))
abbrev p72c0 := item72 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p72c1 := item72 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p72c2 := item72 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item73 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (z : Bool → Bool → Bool → Bool), ∀ (c d b : Bool), R c d b (z c d b) ∧ S (z c d b))
abbrev p73c0 := item73 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p73c1 := item73 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p73c2 := item73 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item74 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool), ∃ (z : Bool), ∀ (d : Bool), ∀ (b : Bool), R c d b z ∧ S z)
abbrev p74c0 := item74 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p74c1 := item74 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p74c2 := item74 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item75 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c d b z : Bool), (R c d b z) ∧ S z → (S c ∧ S d ∧ S b ∧ S z))
abbrev p75c0 := item75 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p75c1 := item75 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p75c2 := item75 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item76 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∃ c : Bool, ∀ v : Bool, ∀ a : Bool, ∀ b : Bool, R c v b a k)
abbrev p76c0 := item76 (fun y x0 x1 x2 x3 => y = x0)
abbrev p76c1 := item76 (fun y x0 x1 x2 x3 => y = x1)
abbrev p76c2 := item76 (fun y x0 x1 x2 x3 => y = x2)
abbrev p76c3 := item76 (fun y x0 x1 x2 x3 => y = x3)
def item77 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∃ c : Bool, ∀ k : Bool, R c v b a k)
abbrev p77c0 := item77 (fun y x0 x1 x2 x3 => y = x0)
abbrev p77c1 := item77 (fun y x0 x1 x2 x3 => y = x1)
abbrev p77c2 := item77 (fun y x0 x1 x2 x3 => y = x2)
abbrev p77c3 := item77 (fun y x0 x1 x2 x3 => y = x3)
def item78 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k : Bool), ∃ (c : Bool), ∀ (v : Bool), ∀ (a : Bool), ∀ (b : Bool), R c v b a k)
abbrev p78c0 := item78 (fun y x0 x1 x2 x3 => y = x0)
abbrev p78c1 := item78 (fun y x0 x1 x2 x3 => y = x1)
abbrev p78c2 := item78 (fun y x0 x1 x2 x3 => y = x2)
abbrev p78c3 := item78 (fun y x0 x1 x2 x3 => y = x3)
def item79 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (b : Bool) (a : Bool) (k : Bool), ∃ (c : Bool), R c v b a k)
abbrev p79c0 := item79 (fun y x0 x1 x2 x3 => y = x0)
abbrev p79c1 := item79 (fun y x0 x1 x2 x3 => y = x1)
abbrev p79c2 := item79 (fun y x0 x1 x2 x3 => y = x2)
abbrev p79c3 := item79 (fun y x0 x1 x2 x3 => y = x3)
def item80 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k)
abbrev p80c0 := item80 (fun y x0 x1 x2 x3 => y = x0)
abbrev p80c1 := item80 (fun y x0 x1 x2 x3 => y = x1)
abbrev p80c2 := item80 (fun y x0 x1 x2 x3 => y = x2)
abbrev p80c3 := item80 (fun y x0 x1 x2 x3 => y = x3)
def item81 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k → ∃ (c : Bool), c ∧ c ∧ c)
abbrev p81c0 := item81 (fun y x0 x1 x2 x3 => y = x0)
abbrev p81c1 := item81 (fun y x0 x1 x2 x3 => y = x1)
abbrev p81c2 := item81 (fun y x0 x1 x2 x3 => y = x2)
abbrev p81c3 := item81 (fun y x0 x1 x2 x3 => y = x3)
def item82 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (b : Bool) (a : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
abbrev p82c0 := item82 (fun y x0 x1 x2 x3 => y = x0)
abbrev p82c1 := item82 (fun y x0 x1 x2 x3 => y = x1)
abbrev p82c2 := item82 (fun y x0 x1 x2 x3 => y = x2)
abbrev p82c3 := item82 (fun y x0 x1 x2 x3 => y = x3)
def item83 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (b : Bool) (a : Bool), ∃ c : Bool, ∀ (k : Bool), R c v b a k)
abbrev p83c0 := item83 (fun y x0 x1 x2 x3 => y = x0)
abbrev p83c1 := item83 (fun y x0 x1 x2 x3 => y = x1)
abbrev p83c2 := item83 (fun y x0 x1 x2 x3 => y = x2)
abbrev p83c3 := item83 (fun y x0 x1 x2 x3 => y = x3)
def item84 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool), ∀ (b : Bool), ∀ (a : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
abbrev p84c0 := item84 (fun y x0 x1 x2 x3 => y = x0)
abbrev p84c1 := item84 (fun y x0 x1 x2 x3 => y = x1)
abbrev p84c2 := item84 (fun y x0 x1 x2 x3 => y = x2)
abbrev p84c3 := item84 (fun y x0 x1 x2 x3 => y = x3)
def item85 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool), R c v b a k)
abbrev p85c0 := item85 (fun y x0 x1 x2 x3 => y = x0)
abbrev p85c1 := item85 (fun y x0 x1 x2 x3 => y = x1)
abbrev p85c2 := item85 (fun y x0 x1 x2 x3 => y = x2)
abbrev p85c3 := item85 (fun y x0 x1 x2 x3 => y = x3)
def item86 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
abbrev p86c0 := item86 (fun y x0 x1 x2 x3 => y = x0)
abbrev p86c1 := item86 (fun y x0 x1 x2 x3 => y = x1)
abbrev p86c2 := item86 (fun y x0 x1 x2 x3 => y = x2)
abbrev p86c3 := item86 (fun y x0 x1 x2 x3 => y = x3)
def item87 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀(v : Bool) (b : Bool) (a : Bool) (k : Bool), ∃(c : Bool), R c v b a k)
abbrev p87c0 := item87 (fun y x0 x1 x2 x3 => y = x0)
abbrev p87c1 := item87 (fun y x0 x1 x2 x3 => y = x1)
abbrev p87c2 := item87 (fun y x0 x1 x2 x3 => y = x2)
abbrev p87c3 := item87 (fun y x0 x1 x2 x3 => y = x3)
def item88 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀v b a, ∃c, ∀k, R c v b a k)
abbrev p88c0 := item88 (fun y x0 x1 x2 x3 => y = x0)
abbrev p88c1 := item88 (fun y x0 x1 x2 x3 => y = x1)
abbrev p88c2 := item88 (fun y x0 x1 x2 x3 => y = x2)
abbrev p88c3 := item88 (fun y x0 x1 x2 x3 => y = x3)
def item89 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v b a k, ∃ c, R c v b a k)
abbrev p89c0 := item89 (fun y x0 x1 x2 x3 => y = x0)
abbrev p89c1 := item89 (fun y x0 x1 x2 x3 => y = x1)
abbrev p89c2 := item89 (fun y x0 x1 x2 x3 => y = x2)
abbrev p89c3 := item89 (fun y x0 x1 x2 x3 => y = x3)
def item90 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∃ c : Bool, ∀ k : Bool, R v b a c k)
abbrev p90c0 := item90 (fun y x0 x1 x2 x3 => y = x0)
abbrev p90c1 := item90 (fun y x0 x1 x2 x3 => y = x1)
abbrev p90c2 := item90 (fun y x0 x1 x2 x3 => y = x2)
abbrev p90c3 := item90 (fun y x0 x1 x2 x3 => y = x3)
def item91 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ c : Bool, R c v b a k)
abbrev p91c0 := item91 (fun y x0 x1 x2 x3 => y = x0)
abbrev p91c1 := item91 (fun y x0 x1 x2 x3 => y = x1)
abbrev p91c2 := item91 (fun y x0 x1 x2 x3 => y = x2)
abbrev p91c3 := item91 (fun y x0 x1 x2 x3 => y = x3)
def item92 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool) (k : Bool), ∃ (c : Bool), R c v b a k)
abbrev p92c0 := item92 (fun y x0 x1 x2 x3 => y = x0)
abbrev p92c1 := item92 (fun y x0 x1 x2 x3 => y = x1)
abbrev p92c2 := item92 (fun y x0 x1 x2 x3 => y = x2)
abbrev p92c3 := item92 (fun y x0 x1 x2 x3 => y = x3)
def item93 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
abbrev p93c0 := item93 (fun y x0 x1 x2 x3 => y = x0)
abbrev p93c1 := item93 (fun y x0 x1 x2 x3 => y = x1)
abbrev p93c2 := item93 (fun y x0 x1 x2 x3 => y = x2)
abbrev p93c3 := item93 (fun y x0 x1 x2 x3 => y = x3)
def item94 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool → Bool → Bool → Bool → Bool), ∀ (k : Bool), R (c v b a k) v b a k)
abbrev p94c0 := item94 (fun y x0 x1 x2 x3 => y = x0)
abbrev p94c1 := item94 (fun y x0 x1 x2 x3 => y = x1)
abbrev p94c2 := item94 (fun y x0 x1 x2 x3 => y = x2)
abbrev p94c3 := item94 (fun y x0 x1 x2 x3 => y = x3)
def item95 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ c, R c v b a k)
abbrev p95c0 := item95 (fun y x0 x1 x2 x3 => y = x0)
abbrev p95c1 := item95 (fun y x0 x1 x2 x3 => y = x1)
abbrev p95c2 := item95 (fun y x0 x1 x2 x3 => y = x2)
abbrev p95c3 := item95 (fun y x0 x1 x2 x3 => y = x3)
theorem result_p72c0 : p72c0 := by
  refine ⟨fun a0 a1 a2 => a0, ?_⟩
  simp
theorem result_p72c1 : p72c1 := by
  refine ⟨fun a0 a1 a2 => a1, ?_⟩
  simp
theorem result_p72c2 : p72c2 := by
  refine ⟨fun a0 a1 a2 => a2, ?_⟩
  simp
theorem result_p73c0 : p73c0 := by
  refine ⟨fun a0 a1 a2 => a0, ?_⟩
  simp
theorem result_p73c1 : p73c1 := by
  refine ⟨fun a0 a1 a2 => a1, ?_⟩
  simp
theorem result_p73c2 : p73c2 := by
  refine ⟨fun a0 a1 a2 => a2, ?_⟩
  simp
theorem result_p74c0 : p74c0 := by simp [p74c0,item74,Bool.forall_bool,Bool.exists_bool]
theorem result_p74c1 : ¬ p74c1 := by simp [p74c1,item74,Bool.forall_bool,Bool.exists_bool]
theorem result_p74c2 : ¬ p74c2 := by simp [p74c2,item74,Bool.forall_bool,Bool.exists_bool]
theorem result_p75c0 : p75c0 := by simp [p75c0,item75,Bool.forall_bool,Bool.exists_bool]
theorem result_p75c1 : p75c1 := by simp [p75c1,item75,Bool.forall_bool,Bool.exists_bool]
theorem result_p75c2 : p75c2 := by simp [p75c2,item75,Bool.forall_bool,Bool.exists_bool]
theorem result_p76c0 : ¬ p76c0 := by simp [p76c0,item76,Bool.forall_bool,Bool.exists_bool]
theorem result_p76c1 : ¬ p76c1 := by simp [p76c1,item76,Bool.forall_bool,Bool.exists_bool]
theorem result_p76c2 : ¬ p76c2 := by simp [p76c2,item76,Bool.forall_bool,Bool.exists_bool]
theorem result_p76c3 : p76c3 := by simp [p76c3,item76,Bool.forall_bool,Bool.exists_bool]
theorem result_p77c0 : p77c0 := by simp [p77c0,item77,Bool.forall_bool,Bool.exists_bool]
theorem result_p77c1 : p77c1 := by simp [p77c1,item77,Bool.forall_bool,Bool.exists_bool]
theorem result_p77c2 : p77c2 := by simp [p77c2,item77,Bool.forall_bool,Bool.exists_bool]
theorem result_p77c3 : ¬ p77c3 := by simp [p77c3,item77,Bool.forall_bool,Bool.exists_bool]
theorem result_p78c0 : ¬ p78c0 := by simp [p78c0,item78,Bool.forall_bool,Bool.exists_bool]
theorem result_p78c1 : ¬ p78c1 := by simp [p78c1,item78,Bool.forall_bool,Bool.exists_bool]
theorem result_p78c2 : ¬ p78c2 := by simp [p78c2,item78,Bool.forall_bool,Bool.exists_bool]
theorem result_p78c3 : p78c3 := by simp [p78c3,item78,Bool.forall_bool,Bool.exists_bool]
theorem result_p79c0 : p79c0 := by simp [p79c0,item79,Bool.forall_bool,Bool.exists_bool]
theorem result_p79c1 : p79c1 := by simp [p79c1,item79,Bool.forall_bool,Bool.exists_bool]
theorem result_p79c2 : p79c2 := by simp [p79c2,item79,Bool.forall_bool,Bool.exists_bool]
theorem result_p79c3 : p79c3 := by simp [p79c3,item79,Bool.forall_bool,Bool.exists_bool]
theorem result_p80c0 : ¬ p80c0 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) false false false false false
  simp at bad
theorem result_p80c1 : ¬ p80c1 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) false false false false false
  simp at bad
theorem result_p80c2 : ¬ p80c2 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) false false false false false
  simp at bad
theorem result_p80c3 : ¬ p80c3 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) false false false false false
  simp at bad
theorem result_p81c0 : p81c0 := by simp [p81c0,item81,Bool.forall_bool,Bool.exists_bool]
theorem result_p81c1 : p81c1 := by simp [p81c1,item81,Bool.forall_bool,Bool.exists_bool]
theorem result_p81c2 : p81c2 := by simp [p81c2,item81,Bool.forall_bool,Bool.exists_bool]
theorem result_p81c3 : p81c3 := by simp [p81c3,item81,Bool.forall_bool,Bool.exists_bool]
theorem result_p82c0 : p82c0 := by simp [p82c0,item82,Bool.forall_bool,Bool.exists_bool]
theorem result_p82c1 : p82c1 := by simp [p82c1,item82,Bool.forall_bool,Bool.exists_bool]
theorem result_p82c2 : p82c2 := by simp [p82c2,item82,Bool.forall_bool,Bool.exists_bool]
theorem result_p82c3 : ¬ p82c3 := by simp [p82c3,item82,Bool.forall_bool,Bool.exists_bool]
theorem result_p83c0 : p83c0 := by simp [p83c0,item83,Bool.forall_bool,Bool.exists_bool]
theorem result_p83c1 : p83c1 := by simp [p83c1,item83,Bool.forall_bool,Bool.exists_bool]
theorem result_p83c2 : p83c2 := by simp [p83c2,item83,Bool.forall_bool,Bool.exists_bool]
theorem result_p83c3 : ¬ p83c3 := by simp [p83c3,item83,Bool.forall_bool,Bool.exists_bool]
theorem result_p84c0 : p84c0 := by simp [p84c0,item84,Bool.forall_bool,Bool.exists_bool]
theorem result_p84c1 : p84c1 := by simp [p84c1,item84,Bool.forall_bool,Bool.exists_bool]
theorem result_p84c2 : p84c2 := by simp [p84c2,item84,Bool.forall_bool,Bool.exists_bool]
theorem result_p84c3 : ¬ p84c3 := by simp [p84c3,item84,Bool.forall_bool,Bool.exists_bool]
theorem result_p85c0 : p85c0 := by simp [p85c0,item85,Bool.forall_bool,Bool.exists_bool]
theorem result_p85c1 : p85c1 := by simp [p85c1,item85,Bool.forall_bool,Bool.exists_bool]
theorem result_p85c2 : p85c2 := by simp [p85c2,item85,Bool.forall_bool,Bool.exists_bool]
theorem result_p85c3 : p85c3 := by simp [p85c3,item85,Bool.forall_bool,Bool.exists_bool]
theorem result_p86c0 : p86c0 := by simp [p86c0,item86,Bool.forall_bool,Bool.exists_bool]
theorem result_p86c1 : p86c1 := by simp [p86c1,item86,Bool.forall_bool,Bool.exists_bool]
theorem result_p86c2 : p86c2 := by simp [p86c2,item86,Bool.forall_bool,Bool.exists_bool]
theorem result_p86c3 : ¬ p86c3 := by simp [p86c3,item86,Bool.forall_bool,Bool.exists_bool]
theorem result_p87c0 : p87c0 := by simp [p87c0,item87,Bool.forall_bool,Bool.exists_bool]
theorem result_p87c1 : p87c1 := by simp [p87c1,item87,Bool.forall_bool,Bool.exists_bool]
theorem result_p87c2 : p87c2 := by simp [p87c2,item87,Bool.forall_bool,Bool.exists_bool]
theorem result_p87c3 : p87c3 := by simp [p87c3,item87,Bool.forall_bool,Bool.exists_bool]
theorem result_p88c0 : p88c0 := by simp [p88c0,item88,Bool.forall_bool,Bool.exists_bool]
theorem result_p88c1 : p88c1 := by simp [p88c1,item88,Bool.forall_bool,Bool.exists_bool]
theorem result_p88c2 : p88c2 := by simp [p88c2,item88,Bool.forall_bool,Bool.exists_bool]
theorem result_p88c3 : ¬ p88c3 := by simp [p88c3,item88,Bool.forall_bool,Bool.exists_bool]
theorem result_p89c0 : p89c0 := by simp [p89c0,item89,Bool.forall_bool,Bool.exists_bool]
theorem result_p89c1 : p89c1 := by simp [p89c1,item89,Bool.forall_bool,Bool.exists_bool]
theorem result_p89c2 : p89c2 := by simp [p89c2,item89,Bool.forall_bool,Bool.exists_bool]
theorem result_p89c3 : p89c3 := by simp [p89c3,item89,Bool.forall_bool,Bool.exists_bool]
theorem result_p90c0 : ¬ p90c0 := by simp [p90c0,item90,Bool.forall_bool,Bool.exists_bool]
theorem result_p90c1 : ¬ p90c1 := by simp [p90c1,item90,Bool.forall_bool,Bool.exists_bool]
theorem result_p90c2 : p90c2 := by simp [p90c2,item90,Bool.forall_bool,Bool.exists_bool]
theorem result_p90c3 : ¬ p90c3 := by simp [p90c3,item90,Bool.forall_bool,Bool.exists_bool]
theorem result_p91c0 : p91c0 := by simp [p91c0,item91,Bool.forall_bool,Bool.exists_bool]
theorem result_p91c1 : p91c1 := by simp [p91c1,item91,Bool.forall_bool,Bool.exists_bool]
theorem result_p91c2 : p91c2 := by simp [p91c2,item91,Bool.forall_bool,Bool.exists_bool]
theorem result_p91c3 : p91c3 := by simp [p91c3,item91,Bool.forall_bool,Bool.exists_bool]
theorem result_p92c0 : p92c0 := by simp [p92c0,item92,Bool.forall_bool,Bool.exists_bool]
theorem result_p92c1 : p92c1 := by simp [p92c1,item92,Bool.forall_bool,Bool.exists_bool]
theorem result_p92c2 : p92c2 := by simp [p92c2,item92,Bool.forall_bool,Bool.exists_bool]
theorem result_p92c3 : p92c3 := by simp [p92c3,item92,Bool.forall_bool,Bool.exists_bool]
theorem result_p93c0 : p93c0 := by simp [p93c0,item93,Bool.forall_bool,Bool.exists_bool]
theorem result_p93c1 : p93c1 := by simp [p93c1,item93,Bool.forall_bool,Bool.exists_bool]
theorem result_p93c2 : p93c2 := by simp [p93c2,item93,Bool.forall_bool,Bool.exists_bool]
theorem result_p93c3 : ¬ p93c3 := by simp [p93c3,item93,Bool.forall_bool,Bool.exists_bool]
theorem result_p94c0 : p94c0 := by
  intro v b a k
  refine ⟨fun a0 a1 a2 a3 => a0, ?_⟩
  simp
theorem result_p94c1 : p94c1 := by
  intro v b a k
  refine ⟨fun a0 a1 a2 a3 => a1, ?_⟩
  simp
theorem result_p94c2 : p94c2 := by
  intro v b a k
  refine ⟨fun a0 a1 a2 a3 => a2, ?_⟩
  simp
theorem result_p94c3 : p94c3 := by
  intro v b a k
  refine ⟨fun a0 a1 a2 a3 => a3, ?_⟩
  simp
theorem result_p95c0 : p95c0 := by simp [p95c0,item95,Bool.forall_bool,Bool.exists_bool]
theorem result_p95c1 : p95c1 := by simp [p95c1,item95,Bool.forall_bool,Bool.exists_bool]
theorem result_p95c2 : p95c2 := by simp [p95c2,item95,Bool.forall_bool,Bool.exists_bool]
theorem result_p95c3 : p95c3 := by simp [p95c3,item95,Bool.forall_bool,Bool.exists_bool]
