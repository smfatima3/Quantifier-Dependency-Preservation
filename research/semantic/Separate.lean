import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxRecDepth 4000
set_option maxHeartbeats 350000
def item0 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)
def item36 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ k : Bool, ∀ h : Bool, ∃ b : Bool, R b k h y)
def item37 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∃ b : Bool, ∀ k : Bool, ∀ y : Bool, R b k h y)
def item38 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ h : Bool, ∃ b : Bool, ∀ y : Bool, R b k h y)
def item39 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ k : Bool, ∀ h : Bool, ∃ b : Bool, R b k h y ∧ (b = k ∨ b = h ∨ b = y))
def item41 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → (R b k h y → R b k h y))
def item42 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → ∀ (b' : Bool), b' ≠ k → ∀ (b'' : Bool), b'' ≠ y → R b' k h y ∧ R b k h b'')
def item43 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b : Bool) (k h y : Bool), R b k h y)
def item2 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ d : Bool, ∃ z : Bool, ∀ b : Bool, (R c d b z) ∧ S z)
def item66 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ b : Bool, ∀ d : Bool, R c d b z ∧ S z)
def item70 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c d b : Bool), ∃ (z : Bool), (R c d b z ∧ S z))
def item75 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c d b z : Bool), (R c d b z) ∧ S z → (S c ∧ S d ∧ S b ∧ S z))
def item4 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∀ k : Bool, ∃ c : Bool, R c v b a k)
def item76 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∃ c : Bool, ∀ v : Bool, ∀ a : Bool, ∀ b : Bool, R c v b a k)
def item77 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∃ c : Bool, ∀ k : Bool, R c v b a k)
def item80 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k)
def item81 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k → ∃ (c : Bool), c ∧ c ∧ c)
def item90 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∃ c : Bool, ∀ k : Bool, R v b a c k)
def item96 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool) (c : Bool), ∀ k, R c v b a k)
def item5 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ (R t z c l d))
def item99 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬ (R t z c l d))
def item100 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, R t z c l d)
def item104 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c d : Bool), ¬ (R t z c d d) ∧ ¬ (R z t c d d) ∧ ¬ (R t z c d d))
def item121 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d ∧ (¬ (R t z c l d)))
def item123 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ∀ d : Bool, ¬R t z c l d)
def item124 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (¬ ∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d)
def item128 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d = t ∧ d = z ∧ d = c ∧ d = l)
def item143 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c l d : Bool), ¬ (R t z c l d) → (R t z c l d) = False ∧ (R t z c l d) = False ∧ (R t z c l d) = False ∧ (R t z c l d) = False)
def item6 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l) ∧ S l)
def item145 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ v : Bool, ∀ b : Bool, ∃ l : Bool, ∀ u : Bool, (R b v e u l) ∧ S l)
def item146 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, (R b v e u l) ∧ S l)
def item147 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, ∃ l : Bool, (R b v e u l) ∧ S l)
def item149 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool), ∃ (u : Bool), (R b v e u l ∧ S l))
def item151 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool) (u : Bool), (R b v e u l) ∧ S l)
def item158 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l → S l))
def item162 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, ∀ b v e, R b v e u l ∧ S l ∧ (l ↔ b) ∧ (l ↔ v) ∧ (l ↔ e) ∧ (l → u))
def item7 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ q : Bool, ∀ m : Bool, S p → (R q d t m p))
def item164 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, (S p ∧ R q d t m p))
def item165 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, S p → (R q d t m p))
def item167 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ m : Bool, S p → (R q d t m p))
def item172 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∃ p : Bool, ∀ q : Bool, S p → (R q d t m p))
def item176 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (q d t m : Bool), (S q → R q d t m q))
def item8 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∃ p : Bool, ∀ j : Bool, ∀ g : Bool, R p z j g)
def item178 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ p : Bool, ∀ z : Bool, ∀ g : Bool, ∀ j : Bool, R p z j g ↔ p ∧ z ∧ ¬j ∧ ¬g)
def item179 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∀ g : Bool, ∃ p : Bool, ∀ j : Bool, R p z j g)
def item180 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ p : Bool, ∀ z : Bool, ∀ g : Bool, ∀ j : Bool, R p z j g ↔ p ∧ z ∧ g)
def item181 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ p : Bool, ∀ z : Bool, ∀ g : Bool, ∀ j : Bool, R p z j g)
def item182 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z : Bool) (g : Bool) (j : Bool), ∃ (p : Bool), R p z j g)
def item9 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ¬ (R u v m b))
def item187 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ v : Bool, ∀ u : Bool, ∃ b : Bool, ¬ (R u v m b))
def item189 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ∃ b : Bool, R u v m b)
def item191 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ v : Bool, ∀ u : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ¬ (R u v m b))
def item192 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (¬ (∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ∀ m : Bool, R u v m b))
def item194 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool) (v : Bool) (m : Bool) (b : Bool), ¬ (R u v m b))
def item198 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u v m : Bool), R u v m b → R u v m b = b)
def item204 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool), ∃ (b : Bool), ∀ (u : Bool), ∀ (v : Bool), R u v m b ∧ (∀ (u' : Bool), R u' v m b) ∧ (∀ (m' : Bool), R u v m' b))
def item208 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u v m : Bool), ¬ (R u v m b) ∧ (¬ (u → b)) ∧ (¬ (v → b)))
def item213 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u v m : Bool, ¬ R u v m (true))
def item10 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item216 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ c : Bool, ∃ u : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item217 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ c : Bool, ∀ v : Bool, ∃ u : Bool, (R c k v u) ∧ S u)
def item219 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item224 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool) (k : Bool) (v : Bool) (u : Bool), R c k v u ∧ S u)
def item236 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
def item11 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
def item251 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, S c → R e p j c)
def item253 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, S c → R e p j c)
def item259 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), S c ∧ R e p j c)
def item260 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), S e → ∃ c, R e p j c)
def item265 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∀ c : Bool, ∃ p : Bool, S c → R e p j c)
def item273 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, R e p j c → S c)
def item280 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), (S c → R e p j c) ∧ (S c → c = e ∨ c = p ∨ c = j))
def item283 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c ∧ ∀ p : Bool, R e p j c)
def item13 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ g : Bool, ∃ x : Bool, ∀ q : Bool, ∀ v : Bool, ¬ (R c q g v x))
def item284 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ q : Bool, ∃ x : Bool, ∀ c : Bool, ∀ g : Bool, ¬ (R c q g v x))
def item285 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ g : Bool, ∀ v : Bool, ∃ x : Bool, (∀ q : Bool, ¬ R c q g v x))
def item286 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∃ x : Bool, ∀ q : Bool, ∀ g : Bool, ∀ v : Bool, ¬ (R c q g v x))
def item287 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ q : Bool, ∀ v : Bool, ∃ x : Bool, (∀ g : Bool, ¬ R c q g v x))
def item288 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ q : Bool, ∃ x : Bool, ∀ g : Bool, ∀ v : Bool, ¬ (R c q g v x))
def item289 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (q : Bool) (x : Bool) (c : Bool) (g : Bool), (R c q g v x) → (R c q g v x))
def item291 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ c, ∀ q g v x, ¬ R c q g v x)
def item292 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool) (q : Bool) (g : Bool) (v : Bool) (x : Bool), ¬ (R c q g v x))
def item15 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
def item295 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, S y → R u q j x y)
def item298 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, ∃ y : Bool, (S y → (R u q j x y)))
def item300 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool), ∃ (y : Bool), S y ∧ R u q j x y)
def item301 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (∀ (u' : Bool), S y → R u' q j x y) ∧ (∀ (q' : Bool), S y → R u q' j x y) ∧ (∀ (j' : Bool), S y → R u q j' x y) ∧ ∀ (x' : Bool), S y → R u q j x' y)
def item305 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j x : Bool), S y → (R u q j x y ↔ R u false j x y))
def item308 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool) (y : Bool), S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
def item32 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h : Bool, ∀ t : Bool, ∀ p : Bool, R v h t p)
def item59 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h t p : Bool), ∃ (v : Bool), (R v h t p) ∧ (v ∧ h ∧ t ∧ p → v) ∧ (h ∧ t ∧ p → v) ∧ (t ∧ p → v) ∧ (p → v))
def item60 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h t p, ∃ v, R v h t p ∧ (v ∧ h ∧ t ∧ p ∨ ¬v ∧ ¬h ∧ ¬t ∧ ¬p))
def item33 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m : Bool, ∀ e : Bool, ∀ b : Bool, ∀ c : Bool, ∀ x : Bool, ¬ (R e b c x m))
def item135 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (¬ (R e b c x m) ∧ (m = true ∨ m = false)) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false))
def item138 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = true ∨ m = false) ∧ (m = e ∨ m ≠ e) ∧ (m = b ∨ m ≠ b) ∧ (m = c ∨ m ≠ c) ∧ (m = x ∨ m ≠ x))
def item34 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ d : Bool, ∀ h : Bool, ∀ a : Bool, ∀ z : Bool, (R h a z d) ∧ S d)
def item35 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ e : Bool, ∀ p : Bool, ∀ d : Bool, ∀ h : Bool, ∀ b : Bool, S e → (R p d h b e))
theorem q0_b_0 : ¬ item0 (fun w x0 x1 x2 => w = x0) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_36 : item36 (fun w x0 x1 x2 => w = x0) := by
  simp [item36, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_37 : ¬ item37 (fun w x0 x1 x2 => w = x0) := by
  simp [item37, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_38 : item38 (fun w x0 x1 x2 => w = x0) := by
  simp [item38, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_39 : item39 (fun w x0 x1 x2 => w = x0) := by
  simp [item39, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_41 : item41 (fun w x0 x1 x2 => w = x0) := by
  simp [item41, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_42 : ¬ item42 (fun w x0 x1 x2 => w = x0) := by
  simp [item42, Bool.forall_bool, Bool.exists_bool]
theorem q0_b_43 : ¬ item43 (fun w x0 x1 x2 => w = x0) := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem q0_b0_0 : item0 (fun x0 x1 x2 x3 => (if x0 then True else False)) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem q0_b0_37 : item37 (fun x0 x1 x2 x3 => (if x0 then True else False)) := by
  simp [item37, Bool.forall_bool, Bool.exists_bool]
theorem q0_b0_42 : ¬ item42 (fun x0 x1 x2 x3 => (if x0 then True else False)) := by
  simp [item42, Bool.forall_bool, Bool.exists_bool]
theorem q0_b0_43 : ¬ item43 (fun x0 x1 x2 x3 => (if x0 then True else False)) := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem q0_b00_42 : item42 (fun x0 x1 x2 x3 => True) := by
  simp [item42, Bool.forall_bool, Bool.exists_bool]
theorem q0_b00_43 : ¬ item43 (fun x0 x1 x2 x3 => True) := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem q0_b01_0 : ¬ item0 (fun w x0 x1 x2 => w = x1) := by
  simp [item0, Bool.forall_bool, Bool.exists_bool]
theorem q0_b01_37 : item37 (fun w x0 x1 x2 => w = x1) := by
  simp [item37, Bool.forall_bool, Bool.exists_bool]
theorem q0_b1_36 : ¬ item36 (fun x0 x1 x2 x3 => False) := by
  simp [item36, Bool.forall_bool, Bool.exists_bool]
theorem q0_b1_38 : ¬ item38 (fun x0 x1 x2 x3 => False) := by
  simp [item38, Bool.forall_bool, Bool.exists_bool]
theorem q0_b1_39 : ¬ item39 (fun x0 x1 x2 x3 => False) := by
  simp [item39, Bool.forall_bool, Bool.exists_bool]
theorem q0_b1_41 : item41 (fun x0 x1 x2 x3 => False) := by
  simp [item41, Bool.forall_bool, Bool.exists_bool]
theorem q0_b10_36 : item36 (fun w x0 x1 x2 => w = x2) := by
  simp [item36, Bool.forall_bool, Bool.exists_bool]
theorem q0_b10_38 : ¬ item38 (fun w x0 x1 x2 => w = x2) := by
  simp [item38, Bool.forall_bool, Bool.exists_bool]
theorem q0_b10_39 : item39 (fun w x0 x1 x2 => w = x2) := by
  simp [item39, Bool.forall_bool, Bool.exists_bool]
theorem q0_b101_36 : item36 (fun x0 x1 x2 x3 => (if x0 then True else False)) := by
  simp [item36, Bool.forall_bool, Bool.exists_bool]
theorem q0_b101_39 : ¬ item39 (fun x0 x1 x2 x3 => (if x0 then True else False)) := by
  simp [item39, Bool.forall_bool, Bool.exists_bool]
theorem q2_b_2 : ¬ item2 (fun x0 x1 x2 w => w = x2) (fun _ => True) := by
  simp [item2, Bool.forall_bool, Bool.exists_bool]
theorem q2_b_66 : ¬ item66 (fun x0 x1 x2 w => w = x2) (fun _ => True) := by
  simp [item66, Bool.forall_bool, Bool.exists_bool]
theorem q2_b_70 : item70 (fun x0 x1 x2 w => w = x2) (fun _ => True) := by
  simp [item70, Bool.forall_bool, Bool.exists_bool]
theorem q2_b_75 : item75 (fun x0 x1 x2 w => w = x2) (fun _ => True) := by
  simp [item75, Bool.forall_bool, Bool.exists_bool]
theorem q2_b0_2 : item2 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item2, Bool.forall_bool, Bool.exists_bool]
theorem q2_b0_66 : ¬ item66 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item66, Bool.forall_bool, Bool.exists_bool]
theorem q2_b1_70 : ¬ item70 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item70, Bool.forall_bool, Bool.exists_bool]
theorem q2_b1_75 : item75 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item75, Bool.forall_bool, Bool.exists_bool]
theorem q4_b_4 : item4 (fun w x0 x1 x2 x3 => w = x0) := by
  simp [item4, Bool.forall_bool, Bool.exists_bool]
theorem q4_b_76 : ¬ item76 (fun w x0 x1 x2 x3 => w = x0) := by
  simp [item76, Bool.forall_bool, Bool.exists_bool]
theorem q4_b_77 : item77 (fun w x0 x1 x2 x3 => w = x0) := by
  simp [item77, Bool.forall_bool, Bool.exists_bool]
theorem q4_b_80 : ¬ item80 (fun w x0 x1 x2 x3 => w = x0) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) false false false false false
  simp at bad
theorem q4_b_81 : item81 (fun w x0 x1 x2 x3 => w = x0) := by
  intro _ _ _ _ _ _ _
  exact ⟨true, rfl, rfl, rfl⟩
theorem q4_b_90 : ¬ item90 (fun w x0 x1 x2 x3 => w = x0) := by
  simp [item90, Bool.forall_bool, Bool.exists_bool]
theorem q4_b_96 : ¬ item96 (fun w x0 x1 x2 x3 => w = x0) := by
  simp [item96, Bool.forall_bool, Bool.exists_bool]
theorem q4_b0_76 : item76 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item76, Bool.forall_bool, Bool.exists_bool]
theorem q4_b0_80 : ¬ item80 (fun x0 x1 x2 x3 x4 => True) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) false false false false false
  simp at bad
theorem q4_b0_90 : item90 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item90, Bool.forall_bool, Bool.exists_bool]
theorem q4_b0_96 : item96 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item96, Bool.forall_bool, Bool.exists_bool]
theorem q4_b01_76 : ¬ item76 (fun w x0 x1 x2 x3 => w = x2) := by
  simp [item76, Bool.forall_bool, Bool.exists_bool]
theorem q4_b01_90 : item90 (fun w x0 x1 x2 x3 => w = x2) := by
  simp [item90, Bool.forall_bool, Bool.exists_bool]
theorem q4_b01_96 : ¬ item96 (fun w x0 x1 x2 x3 => w = x2) := by
  simp [item96, Bool.forall_bool, Bool.exists_bool]
theorem q4_b010_76 : item76 (fun w x0 x1 x2 x3 => w = x3) := by
  simp [item76, Bool.forall_bool, Bool.exists_bool]
theorem q4_b010_96 : ¬ item96 (fun w x0 x1 x2 x3 => w = x3) := by
  simp [item96, Bool.forall_bool, Bool.exists_bool]
theorem q4_b1_4 : ¬ item4 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item4, Bool.forall_bool, Bool.exists_bool]
theorem q4_b1_77 : ¬ item77 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item77, Bool.forall_bool, Bool.exists_bool]
theorem q4_b1_81 : item81 (fun x0 x1 x2 x3 x4 => False) := by
  intro _ _ _ _ _ _ _
  exact ⟨true, rfl, rfl, rfl⟩
theorem q4_b10_4 : item4 (fun w x0 x1 x2 x3 => w = x3) := by
  simp [item4, Bool.forall_bool, Bool.exists_bool]
theorem q4_b10_77 : ¬ item77 (fun w x0 x1 x2 x3 => w = x3) := by
  simp [item77, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_5 : ¬ item5 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item5, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_99 : item99 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item99, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_100 : ¬ item100 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item100, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_104 : item104 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item104, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_121 : ¬ item121 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item121, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_123 : ¬ item123 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item123, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_124 : item124 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item124, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_128 : ¬ item128 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item128, Bool.forall_bool, Bool.exists_bool]
theorem q5_b_143 : item143 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item143, Bool.forall_bool, Bool.exists_bool]
theorem q5_b0_5 : item5 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item5, Bool.forall_bool, Bool.exists_bool]
theorem q5_b0_100 : ¬ item100 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item100, Bool.forall_bool, Bool.exists_bool]
theorem q5_b0_121 : item121 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item121, Bool.forall_bool, Bool.exists_bool]
theorem q5_b0_123 : item123 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item123, Bool.forall_bool, Bool.exists_bool]
theorem q5_b0_128 : ¬ item128 (fun x0 x1 x2 x3 x4 => False) := by
  simp [item128, Bool.forall_bool, Bool.exists_bool]
theorem q5_b00_100 : item100 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item100, Bool.forall_bool, Bool.exists_bool]
theorem q5_b00_128 : ¬ item128 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item128, Bool.forall_bool, Bool.exists_bool]
theorem q5_b01_5 : item5 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) := by
  simp [item5, Bool.forall_bool, Bool.exists_bool]
theorem q5_b01_121 : ¬ item121 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) := by
  simp [item121, Bool.forall_bool, Bool.exists_bool]
theorem q5_b01_123 : ¬ item123 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) := by
  simp [item123, Bool.forall_bool, Bool.exists_bool]
theorem q5_b010_121 : item121 (fun x0 x1 x2 x3 x4 => (if x0 then (if x1 then (if x2 then (if x3 then (if x4 then False else True) else False) else False) else False) else False)) := by
  simp [item121, Bool.forall_bool, Bool.exists_bool]
theorem q5_b010_123 : ¬ item123 (fun x0 x1 x2 x3 x4 => (if x0 then (if x1 then (if x2 then (if x3 then (if x4 then False else True) else False) else False) else False) else False)) := by
  simp [item123, Bool.forall_bool, Bool.exists_bool]
theorem q5_b1_99 : ¬ item99 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item99, Bool.forall_bool, Bool.exists_bool]
theorem q5_b1_104 : ¬ item104 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item104, Bool.forall_bool, Bool.exists_bool]
theorem q5_b1_124 : item124 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item124, Bool.forall_bool, Bool.exists_bool]
theorem q5_b1_143 : item143 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item143, Bool.forall_bool, Bool.exists_bool]
theorem q5_b10_99 : item99 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) := by
  simp [item99, Bool.forall_bool, Bool.exists_bool]
theorem q5_b10_104 : ¬ item104 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) := by
  simp [item104, Bool.forall_bool, Bool.exists_bool]
theorem q5_b11_124 : ¬ item124 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item124, Bool.forall_bool, Bool.exists_bool]
theorem q5_b11_143 : item143 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item143, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_6 : item6 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item6, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_145 : ¬ item145 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item145, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_146 : ¬ item146 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item146, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_147 : item147 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item147, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_149 : item149 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item149, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_151 : ¬ item151 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item151, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_158 : item158 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item158, Bool.forall_bool, Bool.exists_bool]
theorem q6_b_162 : ¬ item162 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item162, Bool.forall_bool, Bool.exists_bool]
theorem q6_b0_145 : item145 (fun x0 x1 x2 x3 x4 => True) (fun x0 => True) := by
  simp [item145, Bool.forall_bool, Bool.exists_bool]
theorem q6_b0_146 : item146 (fun x0 x1 x2 x3 x4 => True) (fun x0 => True) := by
  simp [item146, Bool.forall_bool, Bool.exists_bool]
theorem q6_b0_151 : item151 (fun x0 x1 x2 x3 x4 => True) (fun x0 => True) := by
  simp [item151, Bool.forall_bool, Bool.exists_bool]
theorem q6_b0_162 : ¬ item162 (fun x0 x1 x2 x3 x4 => True) (fun x0 => True) := by
  simp [item162, Bool.forall_bool, Bool.exists_bool]
theorem q6_b01_145 : item145 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item145, Bool.forall_bool, Bool.exists_bool]
theorem q6_b01_146 : ¬ item146 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item146, Bool.forall_bool, Bool.exists_bool]
theorem q6_b01_151 : ¬ item151 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item151, Bool.forall_bool, Bool.exists_bool]
theorem q6_b010_146 : item146 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) (fun x0 => (if x0 then True else False)) := by
  simp [item146, Bool.forall_bool, Bool.exists_bool]
theorem q6_b010_151 : ¬ item151 (fun x0 x1 x2 x3 x4 => (if x4 then True else False)) (fun x0 => (if x0 then True else False)) := by
  simp [item151, Bool.forall_bool, Bool.exists_bool]
theorem q6_b1_6 : ¬ item6 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item6, Bool.forall_bool, Bool.exists_bool]
theorem q6_b1_147 : item147 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item147, Bool.forall_bool, Bool.exists_bool]
theorem q6_b1_149 : ¬ item149 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item149, Bool.forall_bool, Bool.exists_bool]
theorem q6_b1_158 : item158 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item158, Bool.forall_bool, Bool.exists_bool]
theorem q6_b10_6 : ¬ item6 (fun x0 x1 x2 x3 x4 => (if x3 then True else False)) (fun x0 => True) := by
  simp [item6, Bool.forall_bool, Bool.exists_bool]
theorem q6_b10_149 : item149 (fun x0 x1 x2 x3 x4 => (if x3 then True else False)) (fun x0 => True) := by
  simp [item149, Bool.forall_bool, Bool.exists_bool]
theorem q6_b11_147 : ¬ item147 (fun x0 x1 x2 x3 x4 => False) (fun x0 => False) := by
  simp [item147, Bool.forall_bool, Bool.exists_bool]
theorem q6_b11_158 : item158 (fun x0 x1 x2 x3 x4 => False) (fun x0 => False) := by
  simp [item158, Bool.forall_bool, Bool.exists_bool]
theorem q7_b_7 : ¬ item7 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item7, Bool.forall_bool, Bool.exists_bool]
theorem q7_b_164 : item164 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item164, Bool.forall_bool, Bool.exists_bool]
theorem q7_b_165 : item165 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item165, Bool.forall_bool, Bool.exists_bool]
theorem q7_b_167 : item167 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item167, Bool.forall_bool, Bool.exists_bool]
theorem q7_b_172 : ¬ item172 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item172, Bool.forall_bool, Bool.exists_bool]
theorem q7_b_176 : ¬ item176 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false
  simp at bad
theorem q7_b0_7 : item7 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item7, Bool.forall_bool, Bool.exists_bool]
theorem q7_b0_172 : item172 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item172, Bool.forall_bool, Bool.exists_bool]
theorem q7_b0_176 : ¬ item176 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false
  simp at bad
theorem q7_b01_7 : ¬ item7 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item7, Bool.forall_bool, Bool.exists_bool]
theorem q7_b01_172 : item172 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item172, Bool.forall_bool, Bool.exists_bool]
theorem q7_b1_164 : item164 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item164, Bool.forall_bool, Bool.exists_bool]
theorem q7_b1_165 : item165 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item165, Bool.forall_bool, Bool.exists_bool]
theorem q7_b1_167 : ¬ item167 (fun x0 x1 x2 x3 w => w = x3) (fun _ => True) := by
  simp [item167, Bool.forall_bool, Bool.exists_bool]
theorem q7_b11_164 : ¬ item164 (fun x0 x1 x2 x3 x4 => True) (fun x0 => False) := by
  simp [item164, Bool.forall_bool, Bool.exists_bool]
theorem q7_b11_165 : item165 (fun x0 x1 x2 x3 x4 => True) (fun x0 => False) := by
  simp [item165, Bool.forall_bool, Bool.exists_bool]
theorem q8_b_8 : item8 (fun w x0 x1 x2 => w = x0) := by
  simp [item8, Bool.forall_bool, Bool.exists_bool]
theorem q8_b_178 : ¬ item178 (fun w x0 x1 x2 => w = x0) := by
  simp [item178, Bool.forall_bool, Bool.exists_bool]
theorem q8_b_179 : item179 (fun w x0 x1 x2 => w = x0) := by
  simp [item179, Bool.forall_bool, Bool.exists_bool]
theorem q8_b_180 : ¬ item180 (fun w x0 x1 x2 => w = x0) := by
  simp [item180, Bool.forall_bool, Bool.exists_bool]
theorem q8_b_181 : ¬ item181 (fun w x0 x1 x2 => w = x0) := by
  simp [item181, Bool.forall_bool, Bool.exists_bool]
theorem q8_b_182 : item182 (fun w x0 x1 x2 => w = x0) := by
  simp [item182, Bool.forall_bool, Bool.exists_bool]
theorem q8_b0_178 : ¬ item178 (fun x0 x1 x2 x3 => True) := by
  simp [item178, Bool.forall_bool, Bool.exists_bool]
theorem q8_b0_180 : ¬ item180 (fun x0 x1 x2 x3 => True) := by
  simp [item180, Bool.forall_bool, Bool.exists_bool]
theorem q8_b0_181 : item181 (fun x0 x1 x2 x3 => True) := by
  simp [item181, Bool.forall_bool, Bool.exists_bool]
theorem q8_b00_178 : ¬ item178 (fun x0 x1 x2 x3 => (if x0 then (if x1 then (if x3 then True else False) else False) else (if x1 then (if x2 then (if x3 then True else False) else False) else False))) := by
  simp [item178, Bool.forall_bool, Bool.exists_bool]
theorem q8_b00_180 : item180 (fun x0 x1 x2 x3 => (if x0 then (if x1 then (if x3 then True else False) else False) else (if x1 then (if x2 then (if x3 then True else False) else False) else False))) := by
  simp [item180, Bool.forall_bool, Bool.exists_bool]
theorem q8_b1_8 : ¬ item8 (fun w x0 x1 x2 => w = x1) := by
  simp [item8, Bool.forall_bool, Bool.exists_bool]
theorem q8_b1_179 : ¬ item179 (fun w x0 x1 x2 => w = x1) := by
  simp [item179, Bool.forall_bool, Bool.exists_bool]
theorem q8_b1_182 : item182 (fun w x0 x1 x2 => w = x1) := by
  simp [item182, Bool.forall_bool, Bool.exists_bool]
theorem q8_b10_8 : ¬ item8 (fun w x0 x1 x2 => w = x2) := by
  simp [item8, Bool.forall_bool, Bool.exists_bool]
theorem q8_b10_179 : item179 (fun w x0 x1 x2 => w = x2) := by
  simp [item179, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_9 : item9 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item9, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_187 : item187 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item187, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_189 : item189 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item189, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_191 : ¬ item191 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item191, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_192 : item192 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item192, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_194 : ¬ item194 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item194, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_198 : item198 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item198, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_204 : ¬ item204 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item204, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_208 : ¬ item208 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item208, Bool.forall_bool, Bool.exists_bool]
theorem q9_b_213 : ¬ item213 (fun x0 x1 x2 w => w ≠ x2) := by
  simp [item213, Bool.forall_bool, Bool.exists_bool]
theorem q9_b0_191 : item191 (fun x0 x1 x2 x3 => False) := by
  simp [item191, Bool.forall_bool, Bool.exists_bool]
theorem q9_b0_194 : item194 (fun x0 x1 x2 x3 => False) := by
  simp [item194, Bool.forall_bool, Bool.exists_bool]
theorem q9_b0_204 : ¬ item204 (fun x0 x1 x2 x3 => False) := by
  simp [item204, Bool.forall_bool, Bool.exists_bool]
theorem q9_b0_208 : ¬ item208 (fun x0 x1 x2 x3 => False) := by
  simp [item208, Bool.forall_bool, Bool.exists_bool]
theorem q9_b0_213 : item213 (fun x0 x1 x2 x3 => False) := by
  simp [item213, Bool.forall_bool, Bool.exists_bool]
theorem q9_b00_204 : item204 (fun x0 x1 x2 x3 => True) := by
  simp [item204, Bool.forall_bool, Bool.exists_bool]
theorem q9_b00_208 : ¬ item208 (fun x0 x1 x2 x3 => True) := by
  simp [item208, Bool.forall_bool, Bool.exists_bool]
theorem q9_b01_191 : item191 (fun x0 x1 x2 x3 => (if x3 then True else False)) := by
  simp [item191, Bool.forall_bool, Bool.exists_bool]
theorem q9_b01_194 : ¬ item194 (fun x0 x1 x2 x3 => (if x3 then True else False)) := by
  simp [item194, Bool.forall_bool, Bool.exists_bool]
theorem q9_b01_213 : ¬ item213 (fun x0 x1 x2 x3 => (if x3 then True else False)) := by
  simp [item213, Bool.forall_bool, Bool.exists_bool]
theorem q9_b010_194 : ¬ item194 (fun x0 x1 x2 x3 => (if x0 then (if x1 then (if x2 then (if x3 then False else True) else False) else False) else False)) := by
  simp [item194, Bool.forall_bool, Bool.exists_bool]
theorem q9_b010_213 : item213 (fun x0 x1 x2 x3 => (if x0 then (if x1 then (if x2 then (if x3 then False else True) else False) else False) else False)) := by
  simp [item213, Bool.forall_bool, Bool.exists_bool]
theorem q9_b1_9 : ¬ item9 (fun x0 x1 x2 x3 => True) := by
  simp [item9, Bool.forall_bool, Bool.exists_bool]
theorem q9_b1_187 : ¬ item187 (fun x0 x1 x2 x3 => True) := by
  simp [item187, Bool.forall_bool, Bool.exists_bool]
theorem q9_b1_189 : item189 (fun x0 x1 x2 x3 => True) := by
  simp [item189, Bool.forall_bool, Bool.exists_bool]
theorem q9_b1_192 : ¬ item192 (fun x0 x1 x2 x3 => True) := by
  simp [item192, Bool.forall_bool, Bool.exists_bool]
theorem q9_b1_198 : item198 (fun x0 x1 x2 x3 => True) := by
  simp [item198, Bool.forall_bool, Bool.exists_bool]
theorem q9_b10_9 : ¬ item9 (fun x0 x1 x2 w => w ≠ x0) := by
  simp [item9, Bool.forall_bool, Bool.exists_bool]
theorem q9_b10_187 : item187 (fun x0 x1 x2 w => w ≠ x0) := by
  simp [item187, Bool.forall_bool, Bool.exists_bool]
theorem q9_b10_192 : item192 (fun x0 x1 x2 w => w ≠ x0) := by
  simp [item192, Bool.forall_bool, Bool.exists_bool]
theorem q9_b101_187 : item187 (fun x0 x1 x2 x3 => (if x3 then True else False)) := by
  simp [item187, Bool.forall_bool, Bool.exists_bool]
theorem q9_b101_192 : ¬ item192 (fun x0 x1 x2 x3 => (if x3 then True else False)) := by
  simp [item192, Bool.forall_bool, Bool.exists_bool]
theorem q9_b11_189 : ¬ item189 (fun x0 x1 x2 x3 => False) := by
  simp [item189, Bool.forall_bool, Bool.exists_bool]
theorem q9_b11_198 : item198 (fun x0 x1 x2 x3 => False) := by
  simp [item198, Bool.forall_bool, Bool.exists_bool]
theorem q10_b_10 : ¬ item10 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item10, Bool.forall_bool, Bool.exists_bool]
theorem q10_b_216 : item216 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item216, Bool.forall_bool, Bool.exists_bool]
theorem q10_b_217 : item217 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item217, Bool.forall_bool, Bool.exists_bool]
theorem q10_b_219 : item219 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item219, Bool.forall_bool, Bool.exists_bool]
theorem q10_b_224 : ¬ item224 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item224, Bool.forall_bool, Bool.exists_bool]
theorem q10_b_236 : ¬ item236 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item236, Bool.forall_bool, Bool.exists_bool]
theorem q10_b0_10 : item10 (fun x0 x1 x2 x3 => True) (fun x0 => True) := by
  simp [item10, Bool.forall_bool, Bool.exists_bool]
theorem q10_b0_224 : item224 (fun x0 x1 x2 x3 => True) (fun x0 => True) := by
  simp [item224, Bool.forall_bool, Bool.exists_bool]
theorem q10_b0_236 : ¬ item236 (fun x0 x1 x2 x3 => True) (fun x0 => True) := by
  simp [item236, Bool.forall_bool, Bool.exists_bool]
theorem q10_b01_10 : item10 (fun x0 x1 x2 x3 => (if x3 then True else False)) (fun x0 => (if x0 then True else False)) := by
  simp [item10, Bool.forall_bool, Bool.exists_bool]
theorem q10_b01_224 : ¬ item224 (fun x0 x1 x2 x3 => (if x3 then True else False)) (fun x0 => (if x0 then True else False)) := by
  simp [item224, Bool.forall_bool, Bool.exists_bool]
theorem q10_b1_216 : item216 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item216, Bool.forall_bool, Bool.exists_bool]
theorem q10_b1_217 : item217 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item217, Bool.forall_bool, Bool.exists_bool]
theorem q10_b1_219 : ¬ item219 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item219, Bool.forall_bool, Bool.exists_bool]
theorem q10_b11_216 : ¬ item216 (fun x0 x1 x2 w => w = x2) (fun _ => True) := by
  simp [item216, Bool.forall_bool, Bool.exists_bool]
theorem q10_b11_217 : item217 (fun x0 x1 x2 w => w = x2) (fun _ => True) := by
  simp [item217, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_11 : item11 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item11, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_251 : item251 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item251, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_253 : item253 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item253, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_259 : ¬ item259 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item259, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_260 : ¬ item260 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item260, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_265 : ¬ item265 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item265, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_273 : item273 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item273, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_280 : item280 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item280, Bool.forall_bool, Bool.exists_bool]
theorem q11_b_283 : ¬ item283 (fun x0 x1 x2 x3 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item283, Bool.forall_bool, Bool.exists_bool]
theorem q11_b0_259 : ¬ item259 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item259, Bool.forall_bool, Bool.exists_bool]
theorem q11_b0_260 : item260 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item260, Bool.forall_bool, Bool.exists_bool]
theorem q11_b0_265 : item265 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item265, Bool.forall_bool, Bool.exists_bool]
theorem q11_b0_283 : ¬ item283 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item283, Bool.forall_bool, Bool.exists_bool]
theorem q11_b00_259 : item259 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item259, Bool.forall_bool, Bool.exists_bool]
theorem q11_b00_283 : ¬ item283 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item283, Bool.forall_bool, Bool.exists_bool]
theorem q11_b01_260 : item260 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item260, Bool.forall_bool, Bool.exists_bool]
theorem q11_b01_265 : ¬ item265 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item265, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1_11 : item11 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item11, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1_251 : ¬ item251 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item251, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1_253 : item253 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item253, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1_273 : item273 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item273, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1_280 : item280 (fun x0 x1 x2 w => w = x0) (fun _ => True) := by
  simp [item280, Bool.forall_bool, Bool.exists_bool]
theorem q11_b11_11 : item11 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item11, Bool.forall_bool, Bool.exists_bool]
theorem q11_b11_253 : ¬ item253 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item253, Bool.forall_bool, Bool.exists_bool]
theorem q11_b11_273 : item273 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item273, Bool.forall_bool, Bool.exists_bool]
theorem q11_b11_280 : item280 (fun x0 x1 x2 w => w = x1) (fun _ => True) := by
  simp [item280, Bool.forall_bool, Bool.exists_bool]
theorem q11_b111_11 : item11 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item11, Bool.forall_bool, Bool.exists_bool]
theorem q11_b111_273 : ¬ item273 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item273, Bool.forall_bool, Bool.exists_bool]
theorem q11_b111_280 : item280 (fun x0 x1 x2 x3 => True) (fun x0 => False) := by
  simp [item280, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1111_11 : item11 (fun x0 x1 x2 x3 => (if x3 then True else False)) (fun x0 => True) := by
  simp [item11, Bool.forall_bool, Bool.exists_bool]
theorem q11_b1111_280 : ¬ item280 (fun x0 x1 x2 x3 => (if x3 then True else False)) (fun x0 => True) := by
  simp [item280, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_13 : ¬ item13 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item13, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_284 : item284 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item284, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_285 : ¬ item285 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item285, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_286 : ¬ item286 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item286, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_287 : item287 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item287, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_288 : item288 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item288, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_289 : item289 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item289, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_291 : ¬ item291 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item291, Bool.forall_bool, Bool.exists_bool]
theorem q13_b_292 : ¬ item292 (fun x0 x1 x2 x3 w => w ≠ x1) := by
  simp [item292, Bool.forall_bool, Bool.exists_bool]
theorem q13_b0_13 : item13 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item13, Bool.forall_bool, Bool.exists_bool]
theorem q13_b0_285 : item285 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item285, Bool.forall_bool, Bool.exists_bool]
theorem q13_b0_286 : item286 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item286, Bool.forall_bool, Bool.exists_bool]
theorem q13_b0_291 : ¬ item291 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item291, Bool.forall_bool, Bool.exists_bool]
theorem q13_b0_292 : ¬ item292 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item292, Bool.forall_bool, Bool.exists_bool]
theorem q13_b00_291 : item291 (fun x0 x1 x2 x3 x4 => (if x0 then (if x1 then (if x2 then (if x3 then True else False) else False) else False) else False)) := by
  simp [item291, Bool.forall_bool, Bool.exists_bool]
theorem q13_b00_292 : ¬ item292 (fun x0 x1 x2 x3 x4 => (if x0 then (if x1 then (if x2 then (if x3 then True else False) else False) else False) else False)) := by
  simp [item292, Bool.forall_bool, Bool.exists_bool]
theorem q13_b01_13 : item13 (fun x0 x1 x2 x3 w => w ≠ x2) := by
  simp [item13, Bool.forall_bool, Bool.exists_bool]
theorem q13_b01_285 : item285 (fun x0 x1 x2 x3 w => w ≠ x2) := by
  simp [item285, Bool.forall_bool, Bool.exists_bool]
theorem q13_b01_286 : ¬ item286 (fun x0 x1 x2 x3 w => w ≠ x2) := by
  simp [item286, Bool.forall_bool, Bool.exists_bool]
theorem q13_b011_13 : ¬ item13 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item13, Bool.forall_bool, Bool.exists_bool]
theorem q13_b011_285 : item285 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item285, Bool.forall_bool, Bool.exists_bool]
theorem q13_b1_284 : ¬ item284 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item284, Bool.forall_bool, Bool.exists_bool]
theorem q13_b1_287 : ¬ item287 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item287, Bool.forall_bool, Bool.exists_bool]
theorem q13_b1_288 : ¬ item288 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item288, Bool.forall_bool, Bool.exists_bool]
theorem q13_b1_289 : item289 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item289, Bool.forall_bool, Bool.exists_bool]
theorem q13_b10_284 : ¬ item284 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item284, Bool.forall_bool, Bool.exists_bool]
theorem q13_b10_287 : item287 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item287, Bool.forall_bool, Bool.exists_bool]
theorem q13_b10_288 : item288 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item288, Bool.forall_bool, Bool.exists_bool]
theorem q13_b101_287 : item287 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item287, Bool.forall_bool, Bool.exists_bool]
theorem q13_b101_288 : ¬ item288 (fun x0 x1 x2 x3 w => w ≠ x3) := by
  simp [item288, Bool.forall_bool, Bool.exists_bool]
theorem q15_b_15 : ¬ item15 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item15, Bool.forall_bool, Bool.exists_bool]
theorem q15_b_295 : ¬ item295 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item295, Bool.forall_bool, Bool.exists_bool]
theorem q15_b_298 : item298 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item298, Bool.forall_bool, Bool.exists_bool]
theorem q15_b_300 : item300 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item300, Bool.forall_bool, Bool.exists_bool]
theorem q15_b_301 : ¬ item301 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false
  simp at bad
theorem q15_b_305 : item305 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item305, Bool.forall_bool, Bool.exists_bool]
theorem q15_b_308 : ¬ item308 (fun x0 x1 x2 x3 w => w = x0) (fun _ => True) := by
  simp [item308, Bool.forall_bool, Bool.exists_bool]
theorem q15_b0_15 : item15 (fun x0 x1 x2 x3 x4 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item15, Bool.forall_bool, Bool.exists_bool]
theorem q15_b0_295 : item295 (fun x0 x1 x2 x3 x4 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item295, Bool.forall_bool, Bool.exists_bool]
theorem q15_b0_301 : ¬ item301 (fun x0 x1 x2 x3 x4 => False) (fun x0 => (if x0 then True else False)) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false
  simp at bad
theorem q15_b0_308 : ¬ item308 (fun x0 x1 x2 x3 x4 => False) (fun x0 => (if x0 then True else False)) := by
  simp [item308, Bool.forall_bool, Bool.exists_bool]
theorem q15_b00_301 : ¬ item301 (fun x0 x1 x2 x3 x4 => True) (fun x0 => False) := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false
  simp at bad
theorem q15_b00_308 : item308 (fun x0 x1 x2 x3 x4 => True) (fun x0 => False) := by
  simp [item308, Bool.forall_bool, Bool.exists_bool]
theorem q15_b01_15 : ¬ item15 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item15, Bool.forall_bool, Bool.exists_bool]
theorem q15_b01_295 : item295 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item295, Bool.forall_bool, Bool.exists_bool]
theorem q15_b1_298 : item298 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item298, Bool.forall_bool, Bool.exists_bool]
theorem q15_b1_300 : item300 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item300, Bool.forall_bool, Bool.exists_bool]
theorem q15_b1_305 : ¬ item305 (fun x0 x1 x2 x3 w => w = x1) (fun _ => True) := by
  simp [item305, Bool.forall_bool, Bool.exists_bool]
theorem q15_b11_298 : item298 (fun x0 x1 x2 x3 x4 => True) (fun x0 => False) := by
  simp [item298, Bool.forall_bool, Bool.exists_bool]
theorem q15_b11_300 : ¬ item300 (fun x0 x1 x2 x3 x4 => True) (fun x0 => False) := by
  simp [item300, Bool.forall_bool, Bool.exists_bool]
theorem q32_b_32 : item32 (fun x0 x1 x2 x3 => True) := by
  simp [item32, Bool.forall_bool, Bool.exists_bool]
theorem q32_b_59 : item59 (fun x0 x1 x2 x3 => True) := by
  simp [item59, Bool.forall_bool, Bool.exists_bool]
theorem q32_b_60 : ¬ item60 (fun x0 x1 x2 x3 => True) := by
  simp [item60, Bool.forall_bool, Bool.exists_bool]
theorem q32_b1_32 : ¬ item32 (fun w x0 x1 x2 => w = x2) := by
  simp [item32, Bool.forall_bool, Bool.exists_bool]
theorem q32_b1_59 : item59 (fun w x0 x1 x2 => w = x2) := by
  simp [item59, Bool.forall_bool, Bool.exists_bool]
theorem q33_b_33 : ¬ item33 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item33, Bool.forall_bool, Bool.exists_bool]
theorem q33_b_135 : ¬ item135 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item135, Bool.forall_bool, Bool.exists_bool]
theorem q33_b_138 : item138 (fun x0 x1 x2 x3 x4 => True) := by
  simp [item138, Bool.forall_bool, Bool.exists_bool]
theorem q33_b0_33 : ¬ item33 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item33, Bool.forall_bool, Bool.exists_bool]
theorem q33_b0_135 : item135 (fun x0 x1 x2 x3 w => w ≠ x0) := by
  simp [item135, Bool.forall_bool, Bool.exists_bool]
