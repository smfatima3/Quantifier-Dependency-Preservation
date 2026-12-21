import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item288 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ q : Bool, ∃ x : Bool, ∀ g : Bool, ∀ v : Bool, ¬ (R c q g v x))
abbrev p288c0 := item288 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p288c1 := item288 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p288c2 := item288 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p288c3 := item288 (fun x0 x1 x2 x3 y => y ≠ x3)
def item289 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (q : Bool) (x : Bool) (c : Bool) (g : Bool), (R c q g v x) → (R c q g v x))
abbrev p289c0 := item289 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p289c1 := item289 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p289c2 := item289 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p289c3 := item289 (fun x0 x1 x2 x3 y => y ≠ x3)
def item290 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool) (g : Bool), ∃ (x : Bool), ∀ (q : Bool) (v : Bool), ¬ (R c q g v x))
abbrev p290c0 := item290 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p290c1 := item290 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p290c2 := item290 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p290c3 := item290 (fun x0 x1 x2 x3 y => y ≠ x3)
def item291 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ c, ∀ q g v x, ¬ R c q g v x)
abbrev p291c0 := item291 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p291c1 := item291 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p291c2 := item291 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p291c3 := item291 (fun x0 x1 x2 x3 y => y ≠ x3)
def item292 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool) (q : Bool) (g : Bool) (v : Bool) (x : Bool), ¬ (R c q g v x))
abbrev p292c0 := item292 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p292c1 := item292 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p292c2 := item292 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p292c3 := item292 (fun x0 x1 x2 x3 y => y ≠ x3)
def item293 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool), ∃ (x : Bool), ∀ (q : Bool), ∀ (g : Bool), ∀ (v : Bool), ¬(R c q g v x))
abbrev p293c0 := item293 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p293c1 := item293 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p293c2 := item293 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p293c3 := item293 (fun x0 x1 x2 x3 y => y ≠ x3)
def item294 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, S y → R u q j x y)
abbrev p294c0 := item294 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p294c1 := item294 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p294c2 := item294 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p294c3 := item294 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item295 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, S y → R u q j x y)
abbrev p295c0 := item295 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p295c1 := item295 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p295c2 := item295 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p295c3 := item295 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item296 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
abbrev p296c0 := item296 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p296c1 := item296 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p296c2 := item296 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p296c3 := item296 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item297 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, S y → (R u q j x y))
abbrev p297c0 := item297 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p297c1 := item297 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p297c2 := item297 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p297c3 := item297 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item298 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, ∃ y : Bool, (S y → (R u q j x y)))
abbrev p298c0 := item298 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p298c1 := item298 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p298c2 := item298 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p298c3 := item298 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item299 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → R u q j x y)
abbrev p299c0 := item299 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p299c1 := item299 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p299c2 := item299 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p299c3 := item299 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item300 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool), ∃ (y : Bool), S y ∧ R u q j x y)
abbrev p300c0 := item300 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p300c1 := item300 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p300c2 := item300 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p300c3 := item300 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item301 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (∀ (u' : Bool), S y → R u' q j x y) ∧ (∀ (q' : Bool), S y → R u q' j x y) ∧ (∀ (j' : Bool), S y → R u q j' x y) ∧ ∀ (x' : Bool), S y → R u q j x' y)
abbrev p301c0 := item301 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p301c1 := item301 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p301c2 := item301 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p301c3 := item301 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item302 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (S y → y ≠ u) ∧ (S y → y ≠ j) ∧ (S y → y ≠ x))
abbrev p302c0 := item302 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p302c1 := item302 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p302c2 := item302 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p302c3 := item302 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item303 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(y : Bool), ∀(u : Bool), ∀(q : Bool), ∀(j : Bool), ∀(x : Bool), (S y → R u q j x y))
abbrev p303c0 := item303 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p303c1 := item303 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p303c2 := item303 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p303c3 := item303 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item304 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u j x : Bool, S y → R u q j x y)
abbrev p304c0 := item304 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p304c1 := item304 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p304c2 := item304 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p304c3 := item304 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item305 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j x : Bool), S y → (R u q j x y ↔ R u false j x y))
abbrev p305c0 := item305 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p305c1 := item305 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p305c2 := item305 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p305c3 := item305 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item306 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j : Bool) (x : Bool), S y → (R u q j x y ↔ R u false j x y))
abbrev p306c0 := item306 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p306c1 := item306 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p306c2 := item306 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p306c3 := item306 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item307 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y, ∀ u q j x, S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
abbrev p307c0 := item307 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p307c1 := item307 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p307c2 := item307 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p307c3 := item307 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item308 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool) (y : Bool), S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
abbrev p308c0 := item308 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p308c1 := item308 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p308c2 := item308 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p308c3 := item308 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item309 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j x : Bool), S y → R u q j x y)
abbrev p309c0 := item309 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p309c1 := item309 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p309c2 := item309 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p309c3 := item309 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item310 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u : Bool), ∀ (j : Bool), ∀ (x : Bool), S y → R u q j x y)
abbrev p310c0 := item310 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p310c1 := item310 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p310c2 := item310 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p310c3 := item310 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item311 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃y, ∀u, ∀q, ∀j, ∀x, (S y → R u q j x y))
abbrev p311c0 := item311 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p311c1 := item311 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p311c2 := item311 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p311c3 := item311 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
theorem result_p288c0 : p288c0 := by simp [p288c0,item288,Bool.forall_bool,Bool.exists_bool]
theorem result_p288c1 : p288c1 := by simp [p288c1,item288,Bool.forall_bool,Bool.exists_bool]
theorem result_p288c2 : ¬ p288c2 := by simp [p288c2,item288,Bool.forall_bool,Bool.exists_bool]
theorem result_p288c3 : ¬ p288c3 := by simp [p288c3,item288,Bool.forall_bool,Bool.exists_bool]
theorem result_p289c0 : p289c0 := by simp [p289c0,item289,Bool.forall_bool,Bool.exists_bool]
theorem result_p289c1 : p289c1 := by simp [p289c1,item289,Bool.forall_bool,Bool.exists_bool]
theorem result_p289c2 : p289c2 := by simp [p289c2,item289,Bool.forall_bool,Bool.exists_bool]
theorem result_p289c3 : p289c3 := by simp [p289c3,item289,Bool.forall_bool,Bool.exists_bool]
theorem result_p290c0 : p290c0 := by simp [p290c0,item290,Bool.forall_bool,Bool.exists_bool]
theorem result_p290c1 : ¬ p290c1 := by simp [p290c1,item290,Bool.forall_bool,Bool.exists_bool]
theorem result_p290c2 : p290c2 := by simp [p290c2,item290,Bool.forall_bool,Bool.exists_bool]
theorem result_p290c3 : ¬ p290c3 := by simp [p290c3,item290,Bool.forall_bool,Bool.exists_bool]
theorem result_p291c0 : ¬ p291c0 := by simp [p291c0,item291,Bool.forall_bool,Bool.exists_bool]
theorem result_p291c1 : ¬ p291c1 := by simp [p291c1,item291,Bool.forall_bool,Bool.exists_bool]
theorem result_p291c2 : ¬ p291c2 := by simp [p291c2,item291,Bool.forall_bool,Bool.exists_bool]
theorem result_p291c3 : ¬ p291c3 := by simp [p291c3,item291,Bool.forall_bool,Bool.exists_bool]
theorem result_p292c0 : ¬ p292c0 := by simp [p292c0,item292,Bool.forall_bool,Bool.exists_bool]
theorem result_p292c1 : ¬ p292c1 := by simp [p292c1,item292,Bool.forall_bool,Bool.exists_bool]
theorem result_p292c2 : ¬ p292c2 := by simp [p292c2,item292,Bool.forall_bool,Bool.exists_bool]
theorem result_p292c3 : ¬ p292c3 := by simp [p292c3,item292,Bool.forall_bool,Bool.exists_bool]
theorem result_p293c0 : p293c0 := by simp [p293c0,item293,Bool.forall_bool,Bool.exists_bool]
theorem result_p293c1 : ¬ p293c1 := by simp [p293c1,item293,Bool.forall_bool,Bool.exists_bool]
theorem result_p293c2 : ¬ p293c2 := by simp [p293c2,item293,Bool.forall_bool,Bool.exists_bool]
theorem result_p293c3 : ¬ p293c3 := by simp [p293c3,item293,Bool.forall_bool,Bool.exists_bool]
theorem result_p294c0 : ¬ p294c0 := by simp [p294c0,item294,Bool.forall_bool,Bool.exists_bool]
theorem result_p294c1 : ¬ p294c1 := by simp [p294c1,item294,Bool.forall_bool,Bool.exists_bool]
theorem result_p294c2 : ¬ p294c2 := by simp [p294c2,item294,Bool.forall_bool,Bool.exists_bool]
theorem result_p294c3 : ¬ p294c3 := by simp [p294c3,item294,Bool.forall_bool,Bool.exists_bool]
theorem result_p295c0 : ¬ p295c0 := by simp [p295c0,item295,Bool.forall_bool,Bool.exists_bool]
theorem result_p295c1 : p295c1 := by simp [p295c1,item295,Bool.forall_bool,Bool.exists_bool]
theorem result_p295c2 : ¬ p295c2 := by simp [p295c2,item295,Bool.forall_bool,Bool.exists_bool]
theorem result_p295c3 : ¬ p295c3 := by simp [p295c3,item295,Bool.forall_bool,Bool.exists_bool]
theorem result_p296c0 : ¬ p296c0 := by simp [p296c0,item296,Bool.forall_bool,Bool.exists_bool]
theorem result_p296c1 : p296c1 := by simp [p296c1,item296,Bool.forall_bool,Bool.exists_bool]
theorem result_p296c2 : ¬ p296c2 := by simp [p296c2,item296,Bool.forall_bool,Bool.exists_bool]
theorem result_p296c3 : ¬ p296c3 := by simp [p296c3,item296,Bool.forall_bool,Bool.exists_bool]
theorem result_p297c0 : ¬ p297c0 := by simp [p297c0,item297,Bool.forall_bool,Bool.exists_bool]
theorem result_p297c1 : ¬ p297c1 := by simp [p297c1,item297,Bool.forall_bool,Bool.exists_bool]
theorem result_p297c2 : ¬ p297c2 := by simp [p297c2,item297,Bool.forall_bool,Bool.exists_bool]
theorem result_p297c3 : ¬ p297c3 := by simp [p297c3,item297,Bool.forall_bool,Bool.exists_bool]
theorem result_p298c0 : p298c0 := by simp [p298c0,item298,Bool.forall_bool,Bool.exists_bool]
theorem result_p298c1 : p298c1 := by simp [p298c1,item298,Bool.forall_bool,Bool.exists_bool]
theorem result_p298c2 : p298c2 := by simp [p298c2,item298,Bool.forall_bool,Bool.exists_bool]
theorem result_p298c3 : p298c3 := by simp [p298c3,item298,Bool.forall_bool,Bool.exists_bool]
theorem result_p299c0 : ¬ p299c0 := by simp [p299c0,item299,Bool.forall_bool,Bool.exists_bool]
theorem result_p299c1 : ¬ p299c1 := by simp [p299c1,item299,Bool.forall_bool,Bool.exists_bool]
theorem result_p299c2 : ¬ p299c2 := by simp [p299c2,item299,Bool.forall_bool,Bool.exists_bool]
theorem result_p299c3 : ¬ p299c3 := by simp [p299c3,item299,Bool.forall_bool,Bool.exists_bool]
theorem result_p300c0 : p300c0 := by simp [p300c0,item300,Bool.forall_bool,Bool.exists_bool]
theorem result_p300c1 : p300c1 := by simp [p300c1,item300,Bool.forall_bool,Bool.exists_bool]
theorem result_p300c2 : p300c2 := by simp [p300c2,item300,Bool.forall_bool,Bool.exists_bool]
theorem result_p300c3 : p300c3 := by simp [p300c3,item300,Bool.forall_bool,Bool.exists_bool]
theorem result_p301c0 : ¬ p301c0 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p301c1 : ¬ p301c1 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p301c2 : ¬ p301c2 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p301c3 : ¬ p301c3 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p302c0 : ¬ p302c0 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p302c1 : ¬ p302c1 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p302c2 : ¬ p302c2 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p302c3 : ¬ p302c3 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem result_p303c0 : ¬ p303c0 := by simp [p303c0,item303,Bool.forall_bool,Bool.exists_bool]
theorem result_p303c1 : ¬ p303c1 := by simp [p303c1,item303,Bool.forall_bool,Bool.exists_bool]
theorem result_p303c2 : ¬ p303c2 := by simp [p303c2,item303,Bool.forall_bool,Bool.exists_bool]
theorem result_p303c3 : ¬ p303c3 := by simp [p303c3,item303,Bool.forall_bool,Bool.exists_bool]
theorem result_p304c0 : ¬ p304c0 := by simp [p304c0,item304,Bool.forall_bool,Bool.exists_bool]
theorem result_p304c1 : p304c1 := by simp [p304c1,item304,Bool.forall_bool,Bool.exists_bool]
theorem result_p304c2 : ¬ p304c2 := by simp [p304c2,item304,Bool.forall_bool,Bool.exists_bool]
theorem result_p304c3 : ¬ p304c3 := by simp [p304c3,item304,Bool.forall_bool,Bool.exists_bool]
theorem result_p305c0 : p305c0 := by simp [p305c0,item305,Bool.forall_bool,Bool.exists_bool]
theorem result_p305c1 : ¬ p305c1 := by simp [p305c1,item305,Bool.forall_bool,Bool.exists_bool]
theorem result_p305c2 : p305c2 := by simp [p305c2,item305,Bool.forall_bool,Bool.exists_bool]
theorem result_p305c3 : p305c3 := by simp [p305c3,item305,Bool.forall_bool,Bool.exists_bool]
theorem result_p306c0 : p306c0 := by simp [p306c0,item306,Bool.forall_bool,Bool.exists_bool]
theorem result_p306c1 : ¬ p306c1 := by simp [p306c1,item306,Bool.forall_bool,Bool.exists_bool]
theorem result_p306c2 : p306c2 := by simp [p306c2,item306,Bool.forall_bool,Bool.exists_bool]
theorem result_p306c3 : p306c3 := by simp [p306c3,item306,Bool.forall_bool,Bool.exists_bool]
theorem result_p307c0 : ¬ p307c0 := by simp [p307c0,item307,Bool.forall_bool,Bool.exists_bool]
theorem result_p307c1 : ¬ p307c1 := by simp [p307c1,item307,Bool.forall_bool,Bool.exists_bool]
theorem result_p307c2 : ¬ p307c2 := by simp [p307c2,item307,Bool.forall_bool,Bool.exists_bool]
theorem result_p307c3 : ¬ p307c3 := by simp [p307c3,item307,Bool.forall_bool,Bool.exists_bool]
theorem result_p308c0 : ¬ p308c0 := by simp [p308c0,item308,Bool.forall_bool,Bool.exists_bool]
theorem result_p308c1 : ¬ p308c1 := by simp [p308c1,item308,Bool.forall_bool,Bool.exists_bool]
theorem result_p308c2 : ¬ p308c2 := by simp [p308c2,item308,Bool.forall_bool,Bool.exists_bool]
theorem result_p308c3 : ¬ p308c3 := by simp [p308c3,item308,Bool.forall_bool,Bool.exists_bool]
theorem result_p309c0 : ¬ p309c0 := by simp [p309c0,item309,Bool.forall_bool,Bool.exists_bool]
theorem result_p309c1 : p309c1 := by simp [p309c1,item309,Bool.forall_bool,Bool.exists_bool]
theorem result_p309c2 : ¬ p309c2 := by simp [p309c2,item309,Bool.forall_bool,Bool.exists_bool]
theorem result_p309c3 : ¬ p309c3 := by simp [p309c3,item309,Bool.forall_bool,Bool.exists_bool]
theorem result_p310c0 : ¬ p310c0 := by simp [p310c0,item310,Bool.forall_bool,Bool.exists_bool]
theorem result_p310c1 : p310c1 := by simp [p310c1,item310,Bool.forall_bool,Bool.exists_bool]
theorem result_p310c2 : ¬ p310c2 := by simp [p310c2,item310,Bool.forall_bool,Bool.exists_bool]
theorem result_p310c3 : ¬ p310c3 := by simp [p310c3,item310,Bool.forall_bool,Bool.exists_bool]
theorem result_p311c0 : ¬ p311c0 := by simp [p311c0,item311,Bool.forall_bool,Bool.exists_bool]
theorem result_p311c1 : ¬ p311c1 := by simp [p311c1,item311,Bool.forall_bool,Bool.exists_bool]
theorem result_p311c2 : ¬ p311c2 := by simp [p311c2,item311,Bool.forall_bool,Bool.exists_bool]
theorem result_p311c3 : ¬ p311c3 := by simp [p311c3,item311,Bool.forall_bool,Bool.exists_bool]
