import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item96 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool) (c : Bool), ∀ k, R c v b a k)
abbrev p96c0 := item96 (fun y x0 x1 x2 x3 => y = x0)
abbrev p96c1 := item96 (fun y x0 x1 x2 x3 => y = x1)
abbrev p96c2 := item96 (fun y x0 x1 x2 x3 => y = x2)
abbrev p96c3 := item96 (fun y x0 x1 x2 x3 => y = x3)
def item97 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀v b a k, ∃c, R c v b a k)
abbrev p97c0 := item97 (fun y x0 x1 x2 x3 => y = x0)
abbrev p97c1 := item97 (fun y x0 x1 x2 x3 => y = x1)
abbrev p97c2 := item97 (fun y x0 x1 x2 x3 => y = x2)
abbrev p97c3 := item97 (fun y x0 x1 x2 x3 => y = x3)
def item98 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ l : Bool, ∀ c : Bool, ∀ z : Bool, ∀ t : Bool, ¬ (R t z c l d))
abbrev p98c0 := item98 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p98c1 := item98 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p98c2 := item98 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p98c3 := item98 (fun x0 x1 x2 x3 y => y ≠ x3)
def item99 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬ (R t z c l d))
abbrev p99c0 := item99 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p99c1 := item99 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p99c2 := item99 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p99c3 := item99 (fun x0 x1 x2 x3 y => y ≠ x3)
def item100 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, R t z c l d)
abbrev p100c0 := item100 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p100c1 := item100 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p100c2 := item100 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p100c3 := item100 (fun x0 x1 x2 x3 y => y ≠ x3)
def item101 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ l : Bool, ∀ c : Bool, ∀ z : Bool, ∀ t : Bool, R t z c l d)
abbrev p101c0 := item101 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p101c1 := item101 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p101c2 := item101 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p101c3 := item101 (fun x0 x1 x2 x3 y => y ≠ x3)
def item102 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t z c : Bool), ¬ (R t z c l d))
abbrev p102c0 := item102 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p102c1 := item102 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p102c2 := item102 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p102c3 := item102 (fun x0 x1 x2 x3 y => y ≠ x3)
def item103 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t : Bool), ∀ (z : Bool), ∀ (c : Bool), ¬(R t z c l d))
abbrev p103c0 := item103 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p103c1 := item103 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p103c2 := item103 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p103c3 := item103 (fun x0 x1 x2 x3 y => y ≠ x3)
def item104 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c d : Bool), ¬ (R t z c d d) ∧ ¬ (R z t c d d) ∧ ¬ (R t z c d d))
abbrev p104c0 := item104 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p104c1 := item104 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p104c2 := item104 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p104c3 := item104 (fun x0 x1 x2 x3 y => y ≠ x3)
def item105 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), ¬ (R t z c l d))
abbrev p105c0 := item105 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p105c1 := item105 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p105c2 := item105 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p105c3 := item105 (fun x0 x1 x2 x3 y => y ≠ x3)
def item106 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d = false)
abbrev p106c0 := item106 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p106c1 := item106 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p106c2 := item106 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p106c3 := item106 (fun x0 x1 x2 x3 y => y ≠ x3)
def item107 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t : Bool), ∀ (z : Bool), ∀ (c : Bool), ¬ (R t z c l d))
abbrev p107c0 := item107 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p107c1 := item107 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p107c2 := item107 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p107c3 := item107 (fun x0 x1 x2 x3 y => y ≠ x3)
def item108 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ R t z c l d)
abbrev p108c0 := item108 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p108c1 := item108 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p108c2 := item108 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p108c3 := item108 (fun x0 x1 x2 x3 y => y ≠ x3)
def item109 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬ R t z c l d)
abbrev p109c0 := item109 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p109c1 := item109 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p109c2 := item109 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p109c3 := item109 (fun x0 x1 x2 x3 y => y ≠ x3)
def item110 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), ¬ R t z c l d)
abbrev p110c0 := item110 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p110c1 := item110 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p110c2 := item110 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p110c3 := item110 (fun x0 x1 x2 x3 y => y ≠ x3)
def item111 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l, ∃ d, ∀ t z c, ¬ R t z c l d)
abbrev p111c0 := item111 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p111c1 := item111 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p111c2 := item111 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p111c3 := item111 (fun x0 x1 x2 x3 y => y ≠ x3)
def item112 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), ¬R t z c l d)
abbrev p112c0 := item112 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p112c1 := item112 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p112c2 := item112 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p112c3 := item112 (fun x0 x1 x2 x3 y => y ≠ x3)
def item113 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t z c : Bool), ¬ R t z c l d)
abbrev p113c0 := item113 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p113c1 := item113 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p113c2 := item113 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p113c3 := item113 (fun x0 x1 x2 x3 y => y ≠ x3)
def item114 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t z c : Bool), ¬R t z c l d)
abbrev p114c0 := item114 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p114c1 := item114 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p114c2 := item114 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p114c3 := item114 (fun x0 x1 x2 x3 y => y ≠ x3)
def item115 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t z c l, ¬ R t z c l d)
abbrev p115c0 := item115 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p115c1 := item115 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p115c2 := item115 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p115c3 := item115 (fun x0 x1 x2 x3 y => y ≠ x3)
def item116 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l, ∃ d, ∀ t, ∀ z, ∀ c, ¬ (R t z c l d))
abbrev p116c0 := item116 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p116c1 := item116 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p116c2 := item116 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p116c3 := item116 (fun x0 x1 x2 x3 y => y ≠ x3)
def item117 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l, ∃ d, ∀ t, ∀ z, ∀ c, ¬ R t z c l d)
abbrev p117c0 := item117 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p117c1 := item117 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p117c2 := item117 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p117c3 := item117 (fun x0 x1 x2 x3 y => y ≠ x3)
def item118 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬R t z c l d)
abbrev p118c0 := item118 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p118c1 := item118 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p118c2 := item118 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p118c3 := item118 (fun x0 x1 x2 x3 y => y ≠ x3)
def item119 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬R t z c l d)
abbrev p119c0 := item119 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p119c1 := item119 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p119c2 := item119 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p119c3 := item119 (fun x0 x1 x2 x3 y => y ≠ x3)
theorem result_p96c0 : ¬ p96c0 := by simp [p96c0,item96,Bool.forall_bool,Bool.exists_bool]
theorem result_p96c1 : ¬ p96c1 := by simp [p96c1,item96,Bool.forall_bool,Bool.exists_bool]
theorem result_p96c2 : ¬ p96c2 := by simp [p96c2,item96,Bool.forall_bool,Bool.exists_bool]
theorem result_p96c3 : ¬ p96c3 := by simp [p96c3,item96,Bool.forall_bool,Bool.exists_bool]
theorem result_p97c0 : p97c0 := by simp [p97c0,item97,Bool.forall_bool,Bool.exists_bool]
theorem result_p97c1 : p97c1 := by simp [p97c1,item97,Bool.forall_bool,Bool.exists_bool]
theorem result_p97c2 : p97c2 := by simp [p97c2,item97,Bool.forall_bool,Bool.exists_bool]
theorem result_p97c3 : p97c3 := by simp [p97c3,item97,Bool.forall_bool,Bool.exists_bool]
theorem result_p98c0 : ¬ p98c0 := by simp [p98c0,item98,Bool.forall_bool,Bool.exists_bool]
theorem result_p98c1 : ¬ p98c1 := by simp [p98c1,item98,Bool.forall_bool,Bool.exists_bool]
theorem result_p98c2 : ¬ p98c2 := by simp [p98c2,item98,Bool.forall_bool,Bool.exists_bool]
theorem result_p98c3 : ¬ p98c3 := by simp [p98c3,item98,Bool.forall_bool,Bool.exists_bool]
theorem result_p99c0 : ¬ p99c0 := by simp [p99c0,item99,Bool.forall_bool,Bool.exists_bool]
theorem result_p99c1 : ¬ p99c1 := by simp [p99c1,item99,Bool.forall_bool,Bool.exists_bool]
theorem result_p99c2 : ¬ p99c2 := by simp [p99c2,item99,Bool.forall_bool,Bool.exists_bool]
theorem result_p99c3 : p99c3 := by simp [p99c3,item99,Bool.forall_bool,Bool.exists_bool]
theorem result_p100c0 : ¬ p100c0 := by simp [p100c0,item100,Bool.forall_bool,Bool.exists_bool]
theorem result_p100c1 : ¬ p100c1 := by simp [p100c1,item100,Bool.forall_bool,Bool.exists_bool]
theorem result_p100c2 : ¬ p100c2 := by simp [p100c2,item100,Bool.forall_bool,Bool.exists_bool]
theorem result_p100c3 : ¬ p100c3 := by simp [p100c3,item100,Bool.forall_bool,Bool.exists_bool]
theorem result_p101c0 : ¬ p101c0 := by simp [p101c0,item101,Bool.forall_bool,Bool.exists_bool]
theorem result_p101c1 : ¬ p101c1 := by simp [p101c1,item101,Bool.forall_bool,Bool.exists_bool]
theorem result_p101c2 : ¬ p101c2 := by simp [p101c2,item101,Bool.forall_bool,Bool.exists_bool]
theorem result_p101c3 : ¬ p101c3 := by simp [p101c3,item101,Bool.forall_bool,Bool.exists_bool]
theorem result_p102c0 : ¬ p102c0 := by simp [p102c0,item102,Bool.forall_bool,Bool.exists_bool]
theorem result_p102c1 : ¬ p102c1 := by simp [p102c1,item102,Bool.forall_bool,Bool.exists_bool]
theorem result_p102c2 : ¬ p102c2 := by simp [p102c2,item102,Bool.forall_bool,Bool.exists_bool]
theorem result_p102c3 : p102c3 := by simp [p102c3,item102,Bool.forall_bool,Bool.exists_bool]
theorem result_p103c0 : ¬ p103c0 := by simp [p103c0,item103,Bool.forall_bool,Bool.exists_bool]
theorem result_p103c1 : ¬ p103c1 := by simp [p103c1,item103,Bool.forall_bool,Bool.exists_bool]
theorem result_p103c2 : ¬ p103c2 := by simp [p103c2,item103,Bool.forall_bool,Bool.exists_bool]
theorem result_p103c3 : p103c3 := by simp [p103c3,item103,Bool.forall_bool,Bool.exists_bool]
theorem result_p104c0 : ¬ p104c0 := by simp [p104c0,item104,Bool.forall_bool,Bool.exists_bool]
theorem result_p104c1 : ¬ p104c1 := by simp [p104c1,item104,Bool.forall_bool,Bool.exists_bool]
theorem result_p104c2 : ¬ p104c2 := by simp [p104c2,item104,Bool.forall_bool,Bool.exists_bool]
theorem result_p104c3 : p104c3 := by simp [p104c3,item104,Bool.forall_bool,Bool.exists_bool]
theorem result_p105c0 : ¬ p105c0 := by simp [p105c0,item105,Bool.forall_bool,Bool.exists_bool]
theorem result_p105c1 : ¬ p105c1 := by simp [p105c1,item105,Bool.forall_bool,Bool.exists_bool]
theorem result_p105c2 : ¬ p105c2 := by simp [p105c2,item105,Bool.forall_bool,Bool.exists_bool]
theorem result_p105c3 : ¬ p105c3 := by simp [p105c3,item105,Bool.forall_bool,Bool.exists_bool]
theorem result_p106c0 : ¬ p106c0 := by simp [p106c0,item106,Bool.forall_bool,Bool.exists_bool]
theorem result_p106c1 : ¬ p106c1 := by simp [p106c1,item106,Bool.forall_bool,Bool.exists_bool]
theorem result_p106c2 : ¬ p106c2 := by simp [p106c2,item106,Bool.forall_bool,Bool.exists_bool]
theorem result_p106c3 : ¬ p106c3 := by simp [p106c3,item106,Bool.forall_bool,Bool.exists_bool]
theorem result_p107c0 : ¬ p107c0 := by simp [p107c0,item107,Bool.forall_bool,Bool.exists_bool]
theorem result_p107c1 : ¬ p107c1 := by simp [p107c1,item107,Bool.forall_bool,Bool.exists_bool]
theorem result_p107c2 : ¬ p107c2 := by simp [p107c2,item107,Bool.forall_bool,Bool.exists_bool]
theorem result_p107c3 : p107c3 := by simp [p107c3,item107,Bool.forall_bool,Bool.exists_bool]
theorem result_p108c0 : ¬ p108c0 := by simp [p108c0,item108,Bool.forall_bool,Bool.exists_bool]
theorem result_p108c1 : ¬ p108c1 := by simp [p108c1,item108,Bool.forall_bool,Bool.exists_bool]
theorem result_p108c2 : ¬ p108c2 := by simp [p108c2,item108,Bool.forall_bool,Bool.exists_bool]
theorem result_p108c3 : ¬ p108c3 := by simp [p108c3,item108,Bool.forall_bool,Bool.exists_bool]
theorem result_p109c0 : ¬ p109c0 := by simp [p109c0,item109,Bool.forall_bool,Bool.exists_bool]
theorem result_p109c1 : ¬ p109c1 := by simp [p109c1,item109,Bool.forall_bool,Bool.exists_bool]
theorem result_p109c2 : ¬ p109c2 := by simp [p109c2,item109,Bool.forall_bool,Bool.exists_bool]
theorem result_p109c3 : p109c3 := by simp [p109c3,item109,Bool.forall_bool,Bool.exists_bool]
theorem result_p110c0 : ¬ p110c0 := by simp [p110c0,item110,Bool.forall_bool,Bool.exists_bool]
theorem result_p110c1 : ¬ p110c1 := by simp [p110c1,item110,Bool.forall_bool,Bool.exists_bool]
theorem result_p110c2 : ¬ p110c2 := by simp [p110c2,item110,Bool.forall_bool,Bool.exists_bool]
theorem result_p110c3 : ¬ p110c3 := by simp [p110c3,item110,Bool.forall_bool,Bool.exists_bool]
theorem result_p111c0 : ¬ p111c0 := by simp [p111c0,item111,Bool.forall_bool,Bool.exists_bool]
theorem result_p111c1 : ¬ p111c1 := by simp [p111c1,item111,Bool.forall_bool,Bool.exists_bool]
theorem result_p111c2 : ¬ p111c2 := by simp [p111c2,item111,Bool.forall_bool,Bool.exists_bool]
theorem result_p111c3 : p111c3 := by simp [p111c3,item111,Bool.forall_bool,Bool.exists_bool]
theorem result_p112c0 : ¬ p112c0 := by simp [p112c0,item112,Bool.forall_bool,Bool.exists_bool]
theorem result_p112c1 : ¬ p112c1 := by simp [p112c1,item112,Bool.forall_bool,Bool.exists_bool]
theorem result_p112c2 : ¬ p112c2 := by simp [p112c2,item112,Bool.forall_bool,Bool.exists_bool]
theorem result_p112c3 : ¬ p112c3 := by simp [p112c3,item112,Bool.forall_bool,Bool.exists_bool]
theorem result_p113c0 : ¬ p113c0 := by simp [p113c0,item113,Bool.forall_bool,Bool.exists_bool]
theorem result_p113c1 : ¬ p113c1 := by simp [p113c1,item113,Bool.forall_bool,Bool.exists_bool]
theorem result_p113c2 : ¬ p113c2 := by simp [p113c2,item113,Bool.forall_bool,Bool.exists_bool]
theorem result_p113c3 : p113c3 := by simp [p113c3,item113,Bool.forall_bool,Bool.exists_bool]
theorem result_p114c0 : ¬ p114c0 := by simp [p114c0,item114,Bool.forall_bool,Bool.exists_bool]
theorem result_p114c1 : ¬ p114c1 := by simp [p114c1,item114,Bool.forall_bool,Bool.exists_bool]
theorem result_p114c2 : ¬ p114c2 := by simp [p114c2,item114,Bool.forall_bool,Bool.exists_bool]
theorem result_p114c3 : p114c3 := by simp [p114c3,item114,Bool.forall_bool,Bool.exists_bool]
theorem result_p115c0 : ¬ p115c0 := by simp [p115c0,item115,Bool.forall_bool,Bool.exists_bool]
theorem result_p115c1 : ¬ p115c1 := by simp [p115c1,item115,Bool.forall_bool,Bool.exists_bool]
theorem result_p115c2 : ¬ p115c2 := by simp [p115c2,item115,Bool.forall_bool,Bool.exists_bool]
theorem result_p115c3 : ¬ p115c3 := by simp [p115c3,item115,Bool.forall_bool,Bool.exists_bool]
theorem result_p116c0 : ¬ p116c0 := by simp [p116c0,item116,Bool.forall_bool,Bool.exists_bool]
theorem result_p116c1 : ¬ p116c1 := by simp [p116c1,item116,Bool.forall_bool,Bool.exists_bool]
theorem result_p116c2 : ¬ p116c2 := by simp [p116c2,item116,Bool.forall_bool,Bool.exists_bool]
theorem result_p116c3 : p116c3 := by simp [p116c3,item116,Bool.forall_bool,Bool.exists_bool]
theorem result_p117c0 : ¬ p117c0 := by simp [p117c0,item117,Bool.forall_bool,Bool.exists_bool]
theorem result_p117c1 : ¬ p117c1 := by simp [p117c1,item117,Bool.forall_bool,Bool.exists_bool]
theorem result_p117c2 : ¬ p117c2 := by simp [p117c2,item117,Bool.forall_bool,Bool.exists_bool]
theorem result_p117c3 : p117c3 := by simp [p117c3,item117,Bool.forall_bool,Bool.exists_bool]
theorem result_p118c0 : ¬ p118c0 := by simp [p118c0,item118,Bool.forall_bool,Bool.exists_bool]
theorem result_p118c1 : ¬ p118c1 := by simp [p118c1,item118,Bool.forall_bool,Bool.exists_bool]
theorem result_p118c2 : ¬ p118c2 := by simp [p118c2,item118,Bool.forall_bool,Bool.exists_bool]
theorem result_p118c3 : ¬ p118c3 := by simp [p118c3,item118,Bool.forall_bool,Bool.exists_bool]
theorem result_p119c0 : ¬ p119c0 := by simp [p119c0,item119,Bool.forall_bool,Bool.exists_bool]
theorem result_p119c1 : ¬ p119c1 := by simp [p119c1,item119,Bool.forall_bool,Bool.exists_bool]
theorem result_p119c2 : ¬ p119c2 := by simp [p119c2,item119,Bool.forall_bool,Bool.exists_bool]
theorem result_p119c3 : p119c3 := by simp [p119c3,item119,Bool.forall_bool,Bool.exists_bool]
