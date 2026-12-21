import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item24 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ c : Bool, ∃ y : Bool, ∀ v : Bool, R y g v c)
abbrev p24c0 := item24 (fun y x0 x1 x2 => y = x0)
abbrev p24c1 := item24 (fun y x0 x1 x2 => y = x1)
abbrev p24c2 := item24 (fun y x0 x1 x2 => y = x2)
def item25 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ x : Bool, ∃ d : Bool, ∀ k : Bool, ¬ (R k g x d))
abbrev p25c0 := item25 (fun x0 x1 x2 y => y ≠ x0)
abbrev p25c1 := item25 (fun x0 x1 x2 y => y ≠ x1)
abbrev p25c2 := item25 (fun x0 x1 x2 y => y ≠ x2)
def item26 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∃ h : Bool, ∀ q : Bool, ∀ b : Bool, (R q y b h) ∧ S h)
abbrev p26c0 := item26 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p26c1 := item26 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p26c2 := item26 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item27 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ l : Bool, ∃ t : Bool, ∀ z : Bool, S t → (R g z l t))
abbrev p27c0 := item27 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p27c1 := item27 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p27c2 := item27 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item28 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ t : Bool, ∃ u : Bool, ∀ b : Bool, ∀ c : Bool, ∀ d : Bool, R u b c d t)
abbrev p28c0 := item28 (fun y x0 x1 x2 x3 => y = x0)
abbrev p28c1 := item28 (fun y x0 x1 x2 x3 => y = x1)
abbrev p28c2 := item28 (fun y x0 x1 x2 x3 => y = x2)
abbrev p28c3 := item28 (fun y x0 x1 x2 x3 => y = x3)
def item29 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ x : Bool, ∃ l : Bool, ∀ g : Bool, ∀ d : Bool, ¬ (R k x g d l))
abbrev p29c0 := item29 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p29c1 := item29 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p29c2 := item29 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p29c3 := item29 (fun x0 x1 x2 x3 y => y ≠ x3)
def item30 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ v : Bool, ∀ m : Bool, ∃ q : Bool, ∀ z : Bool, (R c v z m q) ∧ S q)
abbrev p30c0 := item30 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p30c1 := item30 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p30c2 := item30 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p30c3 := item30 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item31 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ u : Bool, ∃ k : Bool, ∀ z : Bool, ∀ v : Bool, S k → (R x z v u k))
abbrev p31c0 := item31 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p31c1 := item31 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p31c2 := item31 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p31c3 := item31 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item32 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h : Bool, ∀ t : Bool, ∀ p : Bool, R v h t p)
abbrev p32c0 := item32 (fun y x0 x1 x2 => y = x0)
abbrev p32c1 := item32 (fun y x0 x1 x2 => y = x1)
abbrev p32c2 := item32 (fun y x0 x1 x2 => y = x2)
def item33 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m : Bool, ∀ e : Bool, ∀ b : Bool, ∀ c : Bool, ∀ x : Bool, ¬ (R e b c x m))
abbrev p33c0 := item33 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p33c1 := item33 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p33c2 := item33 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p33c3 := item33 (fun x0 x1 x2 x3 y => y ≠ x3)
def item34 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ d : Bool, ∀ h : Bool, ∀ a : Bool, ∀ z : Bool, (R h a z d) ∧ S d)
abbrev p34c0 := item34 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p34c1 := item34 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p34c2 := item34 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item35 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ e : Bool, ∀ p : Bool, ∀ d : Bool, ∀ h : Bool, ∀ b : Bool, S e → (R p d h b e))
abbrev p35c0 := item35 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p35c1 := item35 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p35c2 := item35 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p35c3 := item35 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item36 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ k : Bool, ∀ h : Bool, ∃ b : Bool, R b k h y)
abbrev p36c0 := item36 (fun y x0 x1 x2 => y = x0)
abbrev p36c1 := item36 (fun y x0 x1 x2 => y = x1)
abbrev p36c2 := item36 (fun y x0 x1 x2 => y = x2)
def item37 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∃ b : Bool, ∀ k : Bool, ∀ y : Bool, R b k h y)
abbrev p37c0 := item37 (fun y x0 x1 x2 => y = x0)
abbrev p37c1 := item37 (fun y x0 x1 x2 => y = x1)
abbrev p37c2 := item37 (fun y x0 x1 x2 => y = x2)
def item38 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ h : Bool, ∃ b : Bool, ∀ y : Bool, R b k h y)
abbrev p38c0 := item38 (fun y x0 x1 x2 => y = x0)
abbrev p38c1 := item38 (fun y x0 x1 x2 => y = x1)
abbrev p38c2 := item38 (fun y x0 x1 x2 => y = x2)
def item39 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ k : Bool, ∀ h : Bool, ∃ b : Bool, R b k h y ∧ (b = k ∨ b = h ∨ b = y))
abbrev p39c0 := item39 (fun y x0 x1 x2 => y = x0)
abbrev p39c1 := item39 (fun y x0 x1 x2 => y = x1)
abbrev p39c2 := item39 (fun y x0 x1 x2 => y = x2)
def item40 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ y : Bool, ∀ k : Bool, ∀ h : Bool, R b k h y)
abbrev p40c0 := item40 (fun y x0 x1 x2 => y = x0)
abbrev p40c1 := item40 (fun y x0 x1 x2 => y = x1)
abbrev p40c2 := item40 (fun y x0 x1 x2 => y = x2)
def item41 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → (R b k h y → R b k h y))
abbrev p41c0 := item41 (fun y x0 x1 x2 => y = x0)
abbrev p41c1 := item41 (fun y x0 x1 x2 => y = x1)
abbrev p41c2 := item41 (fun y x0 x1 x2 => y = x2)
def item42 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → ∀ (b' : Bool), b' ≠ k → ∀ (b'' : Bool), b'' ≠ y → R b' k h y ∧ R b k h b'')
abbrev p42c0 := item42 (fun y x0 x1 x2 => y = x0)
abbrev p42c1 := item42 (fun y x0 x1 x2 => y = x1)
abbrev p42c2 := item42 (fun y x0 x1 x2 => y = x2)
def item43 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b : Bool) (k h y : Bool), R b k h y)
abbrev p43c0 := item43 (fun y x0 x1 x2 => y = x0)
abbrev p43c1 := item43 (fun y x0 x1 x2 => y = x1)
abbrev p43c2 := item43 (fun y x0 x1 x2 => y = x2)
def item44 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k h y : Bool, R b k h y)
abbrev p44c0 := item44 (fun y x0 x1 x2 => y = x0)
abbrev p44c1 := item44 (fun y x0 x1 x2 => y = x1)
abbrev p44c2 := item44 (fun y x0 x1 x2 => y = x2)
def item45 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h : Bool), ∃ (b : Bool), ∀ (k y : Bool), R b k h y)
abbrev p45c0 := item45 (fun y x0 x1 x2 => y = x0)
abbrev p45c1 := item45 (fun y x0 x1 x2 => y = x1)
abbrev p45c2 := item45 (fun y x0 x1 x2 => y = x2)
def item46 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b, ∀ k h y, R b k h y)
abbrev p46c0 := item46 (fun y x0 x1 x2 => y = x0)
abbrev p46c1 := item46 (fun y x0 x1 x2 => y = x1)
abbrev p46c2 := item46 (fun y x0 x1 x2 => y = x2)
def item47 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃b: Bool, ∀k: Bool, ∀h: Bool, ∀y: Bool, R b k h y)
abbrev p47c0 := item47 (fun y x0 x1 x2 => y = x0)
abbrev p47c1 := item47 (fun y x0 x1 x2 => y = x1)
abbrev p47c2 := item47 (fun y x0 x1 x2 => y = x2)
theorem result_p24c0 : p24c0 := by simp [p24c0,item24,Bool.forall_bool,Bool.exists_bool]
theorem result_p24c1 : ¬ p24c1 := by simp [p24c1,item24,Bool.forall_bool,Bool.exists_bool]
theorem result_p24c2 : p24c2 := by simp [p24c2,item24,Bool.forall_bool,Bool.exists_bool]
theorem result_p25c0 : ¬ p25c0 := by simp [p25c0,item25,Bool.forall_bool,Bool.exists_bool]
theorem result_p25c1 : p25c1 := by simp [p25c1,item25,Bool.forall_bool,Bool.exists_bool]
theorem result_p25c2 : p25c2 := by simp [p25c2,item25,Bool.forall_bool,Bool.exists_bool]
theorem result_p26c0 : ¬ p26c0 := by simp [p26c0,item26,Bool.forall_bool,Bool.exists_bool]
theorem result_p26c1 : p26c1 := by simp [p26c1,item26,Bool.forall_bool,Bool.exists_bool]
theorem result_p26c2 : ¬ p26c2 := by simp [p26c2,item26,Bool.forall_bool,Bool.exists_bool]
theorem result_p27c0 : p27c0 := by simp [p27c0,item27,Bool.forall_bool,Bool.exists_bool]
theorem result_p27c1 : ¬ p27c1 := by simp [p27c1,item27,Bool.forall_bool,Bool.exists_bool]
theorem result_p27c2 : p27c2 := by simp [p27c2,item27,Bool.forall_bool,Bool.exists_bool]
theorem result_p28c0 : ¬ p28c0 := by simp [p28c0,item28,Bool.forall_bool,Bool.exists_bool]
theorem result_p28c1 : ¬ p28c1 := by simp [p28c1,item28,Bool.forall_bool,Bool.exists_bool]
theorem result_p28c2 : ¬ p28c2 := by simp [p28c2,item28,Bool.forall_bool,Bool.exists_bool]
theorem result_p28c3 : p28c3 := by simp [p28c3,item28,Bool.forall_bool,Bool.exists_bool]
theorem result_p29c0 : p29c0 := by simp [p29c0,item29,Bool.forall_bool,Bool.exists_bool]
theorem result_p29c1 : p29c1 := by simp [p29c1,item29,Bool.forall_bool,Bool.exists_bool]
theorem result_p29c2 : ¬ p29c2 := by simp [p29c2,item29,Bool.forall_bool,Bool.exists_bool]
theorem result_p29c3 : ¬ p29c3 := by simp [p29c3,item29,Bool.forall_bool,Bool.exists_bool]
theorem result_p30c0 : p30c0 := by simp [p30c0,item30,Bool.forall_bool,Bool.exists_bool]
theorem result_p30c1 : p30c1 := by simp [p30c1,item30,Bool.forall_bool,Bool.exists_bool]
theorem result_p30c2 : ¬ p30c2 := by simp [p30c2,item30,Bool.forall_bool,Bool.exists_bool]
theorem result_p30c3 : p30c3 := by simp [p30c3,item30,Bool.forall_bool,Bool.exists_bool]
theorem result_p31c0 : p31c0 := by simp [p31c0,item31,Bool.forall_bool,Bool.exists_bool]
theorem result_p31c1 : ¬ p31c1 := by simp [p31c1,item31,Bool.forall_bool,Bool.exists_bool]
theorem result_p31c2 : ¬ p31c2 := by simp [p31c2,item31,Bool.forall_bool,Bool.exists_bool]
theorem result_p31c3 : p31c3 := by simp [p31c3,item31,Bool.forall_bool,Bool.exists_bool]
theorem result_p32c0 : ¬ p32c0 := by simp [p32c0,item32,Bool.forall_bool,Bool.exists_bool]
theorem result_p32c1 : ¬ p32c1 := by simp [p32c1,item32,Bool.forall_bool,Bool.exists_bool]
theorem result_p32c2 : ¬ p32c2 := by simp [p32c2,item32,Bool.forall_bool,Bool.exists_bool]
theorem result_p33c0 : ¬ p33c0 := by simp [p33c0,item33,Bool.forall_bool,Bool.exists_bool]
theorem result_p33c1 : ¬ p33c1 := by simp [p33c1,item33,Bool.forall_bool,Bool.exists_bool]
theorem result_p33c2 : ¬ p33c2 := by simp [p33c2,item33,Bool.forall_bool,Bool.exists_bool]
theorem result_p33c3 : ¬ p33c3 := by simp [p33c3,item33,Bool.forall_bool,Bool.exists_bool]
theorem result_p34c0 : ¬ p34c0 := by simp [p34c0,item34,Bool.forall_bool,Bool.exists_bool]
theorem result_p34c1 : ¬ p34c1 := by simp [p34c1,item34,Bool.forall_bool,Bool.exists_bool]
theorem result_p34c2 : ¬ p34c2 := by simp [p34c2,item34,Bool.forall_bool,Bool.exists_bool]
theorem result_p35c0 : ¬ p35c0 := by simp [p35c0,item35,Bool.forall_bool,Bool.exists_bool]
theorem result_p35c1 : ¬ p35c1 := by simp [p35c1,item35,Bool.forall_bool,Bool.exists_bool]
theorem result_p35c2 : ¬ p35c2 := by simp [p35c2,item35,Bool.forall_bool,Bool.exists_bool]
theorem result_p35c3 : ¬ p35c3 := by simp [p35c3,item35,Bool.forall_bool,Bool.exists_bool]
theorem result_p36c0 : p36c0 := by simp [p36c0,item36,Bool.forall_bool,Bool.exists_bool]
theorem result_p36c1 : p36c1 := by simp [p36c1,item36,Bool.forall_bool,Bool.exists_bool]
theorem result_p36c2 : p36c2 := by simp [p36c2,item36,Bool.forall_bool,Bool.exists_bool]
theorem result_p37c0 : ¬ p37c0 := by simp [p37c0,item37,Bool.forall_bool,Bool.exists_bool]
theorem result_p37c1 : p37c1 := by simp [p37c1,item37,Bool.forall_bool,Bool.exists_bool]
theorem result_p37c2 : ¬ p37c2 := by simp [p37c2,item37,Bool.forall_bool,Bool.exists_bool]
theorem result_p38c0 : p38c0 := by simp [p38c0,item38,Bool.forall_bool,Bool.exists_bool]
theorem result_p38c1 : p38c1 := by simp [p38c1,item38,Bool.forall_bool,Bool.exists_bool]
theorem result_p38c2 : ¬ p38c2 := by simp [p38c2,item38,Bool.forall_bool,Bool.exists_bool]
theorem result_p39c0 : p39c0 := by simp [p39c0,item39,Bool.forall_bool,Bool.exists_bool]
theorem result_p39c1 : p39c1 := by simp [p39c1,item39,Bool.forall_bool,Bool.exists_bool]
theorem result_p39c2 : p39c2 := by simp [p39c2,item39,Bool.forall_bool,Bool.exists_bool]
theorem result_p40c0 : ¬ p40c0 := by simp [p40c0,item40,Bool.forall_bool,Bool.exists_bool]
theorem result_p40c1 : ¬ p40c1 := by simp [p40c1,item40,Bool.forall_bool,Bool.exists_bool]
theorem result_p40c2 : ¬ p40c2 := by simp [p40c2,item40,Bool.forall_bool,Bool.exists_bool]
theorem result_p41c0 : p41c0 := by simp [p41c0,item41,Bool.forall_bool,Bool.exists_bool]
theorem result_p41c1 : p41c1 := by simp [p41c1,item41,Bool.forall_bool,Bool.exists_bool]
theorem result_p41c2 : p41c2 := by simp [p41c2,item41,Bool.forall_bool,Bool.exists_bool]
theorem result_p42c0 : ¬ p42c0 := by simp [p42c0,item42,Bool.forall_bool,Bool.exists_bool]
theorem result_p42c1 : ¬ p42c1 := by simp [p42c1,item42,Bool.forall_bool,Bool.exists_bool]
theorem result_p42c2 : ¬ p42c2 := by simp [p42c2,item42,Bool.forall_bool,Bool.exists_bool]
theorem result_p43c0 : ¬ p43c0 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem result_p43c1 : ¬ p43c1 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem result_p43c2 : ¬ p43c2 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem result_p44c0 : ¬ p44c0 := by simp [p44c0,item44,Bool.forall_bool,Bool.exists_bool]
theorem result_p44c1 : ¬ p44c1 := by simp [p44c1,item44,Bool.forall_bool,Bool.exists_bool]
theorem result_p44c2 : ¬ p44c2 := by simp [p44c2,item44,Bool.forall_bool,Bool.exists_bool]
theorem result_p45c0 : ¬ p45c0 := by simp [p45c0,item45,Bool.forall_bool,Bool.exists_bool]
theorem result_p45c1 : p45c1 := by simp [p45c1,item45,Bool.forall_bool,Bool.exists_bool]
theorem result_p45c2 : ¬ p45c2 := by simp [p45c2,item45,Bool.forall_bool,Bool.exists_bool]
theorem result_p46c0 : ¬ p46c0 := by simp [p46c0,item46,Bool.forall_bool,Bool.exists_bool]
theorem result_p46c1 : ¬ p46c1 := by simp [p46c1,item46,Bool.forall_bool,Bool.exists_bool]
theorem result_p46c2 : ¬ p46c2 := by simp [p46c2,item46,Bool.forall_bool,Bool.exists_bool]
theorem result_p47c0 : ¬ p47c0 := by simp [p47c0,item47,Bool.forall_bool,Bool.exists_bool]
theorem result_p47c1 : ¬ p47c1 := by simp [p47c1,item47,Bool.forall_bool,Bool.exists_bool]
theorem result_p47c2 : ¬ p47c2 := by simp [p47c2,item47,Bool.forall_bool,Bool.exists_bool]
