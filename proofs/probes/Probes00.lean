import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item0 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)
abbrev p0c0 := item0 (fun y x0 x1 x2 => y = x0)
abbrev p0c1 := item0 (fun y x0 x1 x2 => y = x1)
abbrev p0c2 := item0 (fun y x0 x1 x2 => y = x2)
def item1 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ d : Bool, ∀ y : Bool, ∃ p : Bool, ¬ (R u d y p))
abbrev p1c0 := item1 (fun x0 x1 x2 y => y ≠ x0)
abbrev p1c1 := item1 (fun x0 x1 x2 y => y ≠ x1)
abbrev p1c2 := item1 (fun x0 x1 x2 y => y ≠ x2)
def item2 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ d : Bool, ∃ z : Bool, ∀ b : Bool, (R c d b z) ∧ S z)
abbrev p2c0 := item2 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p2c1 := item2 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p2c2 := item2 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item3 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∃ y : Bool, ∀ h : Bool, ∀ g : Bool, S y → (R h g d y))
abbrev p3c0 := item3 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p3c1 := item3 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p3c2 := item3 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item4 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∀ k : Bool, ∃ c : Bool, R c v b a k)
abbrev p4c0 := item4 (fun y x0 x1 x2 x3 => y = x0)
abbrev p4c1 := item4 (fun y x0 x1 x2 x3 => y = x1)
abbrev p4c2 := item4 (fun y x0 x1 x2 x3 => y = x2)
abbrev p4c3 := item4 (fun y x0 x1 x2 x3 => y = x3)
def item5 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ (R t z c l d))
abbrev p5c0 := item5 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p5c1 := item5 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p5c2 := item5 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p5c3 := item5 (fun x0 x1 x2 x3 y => y ≠ x3)
def item6 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l) ∧ S l)
abbrev p6c0 := item6 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p6c1 := item6 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p6c2 := item6 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p6c3 := item6 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item7 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ q : Bool, ∀ m : Bool, S p → (R q d t m p))
abbrev p7c0 := item7 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p7c1 := item7 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p7c2 := item7 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p7c3 := item7 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item8 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∃ p : Bool, ∀ j : Bool, ∀ g : Bool, R p z j g)
abbrev p8c0 := item8 (fun y x0 x1 x2 => y = x0)
abbrev p8c1 := item8 (fun y x0 x1 x2 => y = x1)
abbrev p8c2 := item8 (fun y x0 x1 x2 => y = x2)
def item9 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ¬ (R u v m b))
abbrev p9c0 := item9 (fun x0 x1 x2 y => y ≠ x0)
abbrev p9c1 := item9 (fun x0 x1 x2 y => y ≠ x1)
abbrev p9c2 := item9 (fun x0 x1 x2 y => y ≠ x2)
def item10 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
abbrev p10c0 := item10 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p10c1 := item10 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p10c2 := item10 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item11 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
abbrev p11c0 := item11 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p11c1 := item11 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p11c2 := item11 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item12 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ x : Bool, ∃ e : Bool, ∀ t : Bool, ∀ b : Bool, R e t l b x)
abbrev p12c0 := item12 (fun y x0 x1 x2 x3 => y = x0)
abbrev p12c1 := item12 (fun y x0 x1 x2 x3 => y = x1)
abbrev p12c2 := item12 (fun y x0 x1 x2 x3 => y = x2)
abbrev p12c3 := item12 (fun y x0 x1 x2 x3 => y = x3)
def item13 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ g : Bool, ∃ x : Bool, ∀ q : Bool, ∀ v : Bool, ¬ (R c q g v x))
abbrev p13c0 := item13 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p13c1 := item13 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p13c2 := item13 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p13c3 := item13 (fun x0 x1 x2 x3 y => y ≠ x3)
def item14 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ g : Bool, ∀ y : Bool, ∀ j : Bool, ∃ q : Bool, (R z g y j q) ∧ S q)
abbrev p14c0 := item14 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p14c1 := item14 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p14c2 := item14 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p14c3 := item14 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item15 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
abbrev p15c0 := item15 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p15c1 := item15 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p15c2 := item15 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p15c3 := item15 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item16 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ j : Bool, ∀ h : Bool, ∃ k : Bool, ∀ m : Bool, R k j h m)
abbrev p16c0 := item16 (fun y x0 x1 x2 => y = x0)
abbrev p16c1 := item16 (fun y x0 x1 x2 => y = x1)
abbrev p16c2 := item16 (fun y x0 x1 x2 => y = x2)
def item17 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∃ z : Bool, ∀ a : Bool, ∀ d : Bool, ¬ (R a v d z))
abbrev p17c0 := item17 (fun x0 x1 x2 y => y ≠ x0)
abbrev p17c1 := item17 (fun x0 x1 x2 y => y ≠ x1)
abbrev p17c2 := item17 (fun x0 x1 x2 y => y ≠ x2)
def item18 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ j : Bool, ∀ v : Bool, ∃ k : Bool, ∀ a : Bool, (R a j v k) ∧ S k)
abbrev p18c0 := item18 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p18c1 := item18 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p18c2 := item18 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item19 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ a : Bool, ∃ u : Bool, ∀ d : Bool, ∀ g : Bool, S u → (R a d g u))
abbrev p19c0 := item19 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p19c1 := item19 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p19c2 := item19 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item20 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ y : Bool, ∃ z : Bool, ∀ l : Bool, ∀ c : Bool, R z l c b y)
abbrev p20c0 := item20 (fun y x0 x1 x2 x3 => y = x0)
abbrev p20c1 := item20 (fun y x0 x1 x2 x3 => y = x1)
abbrev p20c2 := item20 (fun y x0 x1 x2 x3 => y = x2)
abbrev p20c3 := item20 (fun y x0 x1 x2 x3 => y = x3)
def item21 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ q : Bool, ∀ u : Bool, ∀ j : Bool, ∃ b : Bool, ∀ e : Bool, ¬ (R e q u j b))
abbrev p21c0 := item21 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p21c1 := item21 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p21c2 := item21 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p21c3 := item21 (fun x0 x1 x2 x3 y => y ≠ x3)
def item22 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∃ y : Bool, ∀ l : Bool, ∀ e : Bool, ∀ a : Bool, (R b l e a y) ∧ S y)
abbrev p22c0 := item22 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p22c1 := item22 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p22c2 := item22 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p22c3 := item22 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item23 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ x : Bool, ∀ v : Bool, ∃ k : Bool, ∀ a : Bool, S k → (R t a x v k))
abbrev p23c0 := item23 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p23c1 := item23 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p23c2 := item23 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p23c3 := item23 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
theorem result_p0c0 : ¬ p0c0 := by simp [p0c0,item0,Bool.forall_bool,Bool.exists_bool]
theorem result_p0c1 : ¬ p0c1 := by simp [p0c1,item0,Bool.forall_bool,Bool.exists_bool]
theorem result_p0c2 : ¬ p0c2 := by simp [p0c2,item0,Bool.forall_bool,Bool.exists_bool]
theorem result_p1c0 : p1c0 := by simp [p1c0,item1,Bool.forall_bool,Bool.exists_bool]
theorem result_p1c1 : p1c1 := by simp [p1c1,item1,Bool.forall_bool,Bool.exists_bool]
theorem result_p1c2 : p1c2 := by simp [p1c2,item1,Bool.forall_bool,Bool.exists_bool]
theorem result_p2c0 : p2c0 := by simp [p2c0,item2,Bool.forall_bool,Bool.exists_bool]
theorem result_p2c1 : p2c1 := by simp [p2c1,item2,Bool.forall_bool,Bool.exists_bool]
theorem result_p2c2 : ¬ p2c2 := by simp [p2c2,item2,Bool.forall_bool,Bool.exists_bool]
theorem result_p3c0 : ¬ p3c0 := by simp [p3c0,item3,Bool.forall_bool,Bool.exists_bool]
theorem result_p3c1 : ¬ p3c1 := by simp [p3c1,item3,Bool.forall_bool,Bool.exists_bool]
theorem result_p3c2 : p3c2 := by simp [p3c2,item3,Bool.forall_bool,Bool.exists_bool]
theorem result_p4c0 : p4c0 := by simp [p4c0,item4,Bool.forall_bool,Bool.exists_bool]
theorem result_p4c1 : p4c1 := by simp [p4c1,item4,Bool.forall_bool,Bool.exists_bool]
theorem result_p4c2 : p4c2 := by simp [p4c2,item4,Bool.forall_bool,Bool.exists_bool]
theorem result_p4c3 : p4c3 := by simp [p4c3,item4,Bool.forall_bool,Bool.exists_bool]
theorem result_p5c0 : ¬ p5c0 := by simp [p5c0,item5,Bool.forall_bool,Bool.exists_bool]
theorem result_p5c1 : ¬ p5c1 := by simp [p5c1,item5,Bool.forall_bool,Bool.exists_bool]
theorem result_p5c2 : ¬ p5c2 := by simp [p5c2,item5,Bool.forall_bool,Bool.exists_bool]
theorem result_p5c3 : ¬ p5c3 := by simp [p5c3,item5,Bool.forall_bool,Bool.exists_bool]
theorem result_p6c0 : ¬ p6c0 := by simp [p6c0,item6,Bool.forall_bool,Bool.exists_bool]
theorem result_p6c1 : ¬ p6c1 := by simp [p6c1,item6,Bool.forall_bool,Bool.exists_bool]
theorem result_p6c2 : ¬ p6c2 := by simp [p6c2,item6,Bool.forall_bool,Bool.exists_bool]
theorem result_p6c3 : p6c3 := by simp [p6c3,item6,Bool.forall_bool,Bool.exists_bool]
theorem result_p7c0 : ¬ p7c0 := by simp [p7c0,item7,Bool.forall_bool,Bool.exists_bool]
theorem result_p7c1 : p7c1 := by simp [p7c1,item7,Bool.forall_bool,Bool.exists_bool]
theorem result_p7c2 : p7c2 := by simp [p7c2,item7,Bool.forall_bool,Bool.exists_bool]
theorem result_p7c3 : ¬ p7c3 := by simp [p7c3,item7,Bool.forall_bool,Bool.exists_bool]
theorem result_p8c0 : p8c0 := by simp [p8c0,item8,Bool.forall_bool,Bool.exists_bool]
theorem result_p8c1 : ¬ p8c1 := by simp [p8c1,item8,Bool.forall_bool,Bool.exists_bool]
theorem result_p8c2 : ¬ p8c2 := by simp [p8c2,item8,Bool.forall_bool,Bool.exists_bool]
theorem result_p9c0 : ¬ p9c0 := by simp [p9c0,item9,Bool.forall_bool,Bool.exists_bool]
theorem result_p9c1 : ¬ p9c1 := by simp [p9c1,item9,Bool.forall_bool,Bool.exists_bool]
theorem result_p9c2 : p9c2 := by simp [p9c2,item9,Bool.forall_bool,Bool.exists_bool]
theorem result_p10c0 : ¬ p10c0 := by simp [p10c0,item10,Bool.forall_bool,Bool.exists_bool]
theorem result_p10c1 : ¬ p10c1 := by simp [p10c1,item10,Bool.forall_bool,Bool.exists_bool]
theorem result_p10c2 : ¬ p10c2 := by simp [p10c2,item10,Bool.forall_bool,Bool.exists_bool]
theorem result_p11c0 : p11c0 := by simp [p11c0,item11,Bool.forall_bool,Bool.exists_bool]
theorem result_p11c1 : p11c1 := by simp [p11c1,item11,Bool.forall_bool,Bool.exists_bool]
theorem result_p11c2 : p11c2 := by simp [p11c2,item11,Bool.forall_bool,Bool.exists_bool]
theorem result_p12c0 : ¬ p12c0 := by simp [p12c0,item12,Bool.forall_bool,Bool.exists_bool]
theorem result_p12c1 : p12c1 := by simp [p12c1,item12,Bool.forall_bool,Bool.exists_bool]
theorem result_p12c2 : ¬ p12c2 := by simp [p12c2,item12,Bool.forall_bool,Bool.exists_bool]
theorem result_p12c3 : p12c3 := by simp [p12c3,item12,Bool.forall_bool,Bool.exists_bool]
theorem result_p13c0 : p13c0 := by simp [p13c0,item13,Bool.forall_bool,Bool.exists_bool]
theorem result_p13c1 : ¬ p13c1 := by simp [p13c1,item13,Bool.forall_bool,Bool.exists_bool]
theorem result_p13c2 : p13c2 := by simp [p13c2,item13,Bool.forall_bool,Bool.exists_bool]
theorem result_p13c3 : ¬ p13c3 := by simp [p13c3,item13,Bool.forall_bool,Bool.exists_bool]
theorem result_p14c0 : p14c0 := by simp [p14c0,item14,Bool.forall_bool,Bool.exists_bool]
theorem result_p14c1 : p14c1 := by simp [p14c1,item14,Bool.forall_bool,Bool.exists_bool]
theorem result_p14c2 : p14c2 := by simp [p14c2,item14,Bool.forall_bool,Bool.exists_bool]
theorem result_p14c3 : p14c3 := by simp [p14c3,item14,Bool.forall_bool,Bool.exists_bool]
theorem result_p15c0 : ¬ p15c0 := by simp [p15c0,item15,Bool.forall_bool,Bool.exists_bool]
theorem result_p15c1 : ¬ p15c1 := by simp [p15c1,item15,Bool.forall_bool,Bool.exists_bool]
theorem result_p15c2 : ¬ p15c2 := by simp [p15c2,item15,Bool.forall_bool,Bool.exists_bool]
theorem result_p15c3 : ¬ p15c3 := by simp [p15c3,item15,Bool.forall_bool,Bool.exists_bool]
theorem result_p16c0 : p16c0 := by simp [p16c0,item16,Bool.forall_bool,Bool.exists_bool]
theorem result_p16c1 : p16c1 := by simp [p16c1,item16,Bool.forall_bool,Bool.exists_bool]
theorem result_p16c2 : ¬ p16c2 := by simp [p16c2,item16,Bool.forall_bool,Bool.exists_bool]
theorem result_p17c0 : ¬ p17c0 := by simp [p17c0,item17,Bool.forall_bool,Bool.exists_bool]
theorem result_p17c1 : p17c1 := by simp [p17c1,item17,Bool.forall_bool,Bool.exists_bool]
theorem result_p17c2 : ¬ p17c2 := by simp [p17c2,item17,Bool.forall_bool,Bool.exists_bool]
theorem result_p18c0 : ¬ p18c0 := by simp [p18c0,item18,Bool.forall_bool,Bool.exists_bool]
theorem result_p18c1 : p18c1 := by simp [p18c1,item18,Bool.forall_bool,Bool.exists_bool]
theorem result_p18c2 : p18c2 := by simp [p18c2,item18,Bool.forall_bool,Bool.exists_bool]
theorem result_p19c0 : p19c0 := by simp [p19c0,item19,Bool.forall_bool,Bool.exists_bool]
theorem result_p19c1 : ¬ p19c1 := by simp [p19c1,item19,Bool.forall_bool,Bool.exists_bool]
theorem result_p19c2 : ¬ p19c2 := by simp [p19c2,item19,Bool.forall_bool,Bool.exists_bool]
theorem result_p20c0 : ¬ p20c0 := by simp [p20c0,item20,Bool.forall_bool,Bool.exists_bool]
theorem result_p20c1 : ¬ p20c1 := by simp [p20c1,item20,Bool.forall_bool,Bool.exists_bool]
theorem result_p20c2 : p20c2 := by simp [p20c2,item20,Bool.forall_bool,Bool.exists_bool]
theorem result_p20c3 : p20c3 := by simp [p20c3,item20,Bool.forall_bool,Bool.exists_bool]
theorem result_p21c0 : ¬ p21c0 := by simp [p21c0,item21,Bool.forall_bool,Bool.exists_bool]
theorem result_p21c1 : p21c1 := by simp [p21c1,item21,Bool.forall_bool,Bool.exists_bool]
theorem result_p21c2 : p21c2 := by simp [p21c2,item21,Bool.forall_bool,Bool.exists_bool]
theorem result_p21c3 : p21c3 := by simp [p21c3,item21,Bool.forall_bool,Bool.exists_bool]
theorem result_p22c0 : p22c0 := by simp [p22c0,item22,Bool.forall_bool,Bool.exists_bool]
theorem result_p22c1 : ¬ p22c1 := by simp [p22c1,item22,Bool.forall_bool,Bool.exists_bool]
theorem result_p22c2 : ¬ p22c2 := by simp [p22c2,item22,Bool.forall_bool,Bool.exists_bool]
theorem result_p22c3 : ¬ p22c3 := by simp [p22c3,item22,Bool.forall_bool,Bool.exists_bool]
theorem result_p23c0 : p23c0 := by simp [p23c0,item23,Bool.forall_bool,Bool.exists_bool]
theorem result_p23c1 : ¬ p23c1 := by simp [p23c1,item23,Bool.forall_bool,Bool.exists_bool]
theorem result_p23c2 : p23c2 := by simp [p23c2,item23,Bool.forall_bool,Bool.exists_bool]
theorem result_p23c3 : p23c3 := by simp [p23c3,item23,Bool.forall_bool,Bool.exists_bool]
