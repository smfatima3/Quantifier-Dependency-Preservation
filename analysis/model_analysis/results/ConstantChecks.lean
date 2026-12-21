import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item0 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)
def item4 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∀ k : Bool, ∃ c : Bool, R c v b a k)
def item5 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ (R t z c l d))
def item6 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l) ∧ S l)
def item10 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item11 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
def item15 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
def item32 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h : Bool, ∀ t : Bool, ∀ p : Bool, R v h t p)
def item42 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → ∀ (b' : Bool), b' ≠ k → ∀ (b'' : Bool), b'' ≠ y → R b' k h y ∧ R b k h b'')
def item43 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b : Bool) (k h y : Bool), R b k h y)
def item52 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b ↔ k) ∧ ¬(b ↔ h) ∧ ¬(b ↔ y))
def item53 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b = k) ∧ ¬(b = h) ∧ ¬(b = y))
def item54 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ b ≠ k ∧ b ≠ h ∧ b ≠ y)
def item60 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h t p, ∃ v, R v h t p ∧ (v ∧ h ∧ t ∧ p ∨ ¬v ∧ ¬h ∧ ¬t ∧ ¬p))
def item65 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b k h y : Bool), R b k h y)
def item81 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k → ∃ (c : Bool), c ∧ c ∧ c)
def item100 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, R t z c l d)
def item101 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ l : Bool, ∀ c : Bool, ∀ z : Bool, ∀ t : Bool, R t z c l d)
def item121 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d ∧ (¬ (R t z c l d)))
def item122 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), (∀ (t z c l : Bool), d = true ∧ ¬ R t z c l d))
def item123 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ∀ d : Bool, ¬R t z c l d)
def item128 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d = t ∧ d = z ∧ d = c ∧ d = l)
def item130 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d)
def item142 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c l : Bool) (d : Bool), ¬ (R t z c l d))
def item149 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool), ∃ (u : Bool), (R b v e u l ∧ S l))
def item224 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool) (k : Bool) (v : Bool) (u : Bool), R c k v u ∧ S u)
def item236 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
def item237 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), (R c k v u) ∧ (S u) ∧ (u ≠ c) ∧ (u ≠ k) ∧ (u ≠ v))
def item238 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c : Bool), ∀ (v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
def item259 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), S c ∧ R e p j c)
def item260 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), S e → ∃ c, R e p j c)
def item273 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, R e p j c → S c)
def item275 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c ∧ R e p j c)
def item276 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e p j, ∃ c, S c ∧ R e p j c)
def item277 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, (S c ∧ R e p j c))
def item280 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), (S c → R e p j c) ∧ (S c → c = e ∨ c = p ∨ c = j))
def item281 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀e p j, ∃c, S c ∧ R e p j c)
def item301 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (∀ (u' : Bool), S y → R u' q j x y) ∧ (∀ (q' : Bool), S y → R u q' j x y) ∧ (∀ (j' : Bool), S y → R u q j' x y) ∧ ∀ (x' : Bool), S y → R u q j x' y)
def item302 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (S y → y ≠ u) ∧ (S y → y ≠ j) ∧ (S y → y ≠ x))
def item308 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool) (y : Bool), S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
abbrev s0b0 := item0 (fun _ _ _ _ => False)
abbrev s0b1 := item0 (fun _ _ _ _ => True)
abbrev s4b0 := item4 (fun _ _ _ _ _ => False)
abbrev s4b1 := item4 (fun _ _ _ _ _ => True)
abbrev s5b0 := item5 (fun _ _ _ _ _ => False)
abbrev s5b1 := item5 (fun _ _ _ _ _ => True)
abbrev s6b0 := item6 (fun _ _ _ _ _ => False) (fun _ => False)
abbrev s6b1 := item6 (fun _ _ _ _ _ => True) (fun _ => False)
abbrev s10b0 := item10 (fun _ _ _ _ => False) (fun _ => False)
abbrev s10b1 := item10 (fun _ _ _ _ => True) (fun _ => False)
abbrev s11b0 := item11 (fun _ _ _ _ => False) (fun _ => False)
abbrev s11b1 := item11 (fun _ _ _ _ => True) (fun _ => False)
abbrev s15b0 := item15 (fun _ _ _ _ _ => False) (fun _ => False)
abbrev s15b1 := item15 (fun _ _ _ _ _ => True) (fun _ => False)
abbrev s32b0 := item32 (fun _ _ _ _ => False)
abbrev s32b1 := item32 (fun _ _ _ _ => True)
abbrev s42b0 := item42 (fun _ _ _ _ => False)
abbrev s42b1 := item42 (fun _ _ _ _ => True)
abbrev s43b0 := item43 (fun _ _ _ _ => False)
abbrev s43b1 := item43 (fun _ _ _ _ => True)
abbrev s52b0 := item52 (fun _ _ _ _ => False)
abbrev s52b1 := item52 (fun _ _ _ _ => True)
abbrev s53b0 := item53 (fun _ _ _ _ => False)
abbrev s53b1 := item53 (fun _ _ _ _ => True)
abbrev s54b0 := item54 (fun _ _ _ _ => False)
abbrev s54b1 := item54 (fun _ _ _ _ => True)
abbrev s60b0 := item60 (fun _ _ _ _ => False)
abbrev s60b1 := item60 (fun _ _ _ _ => True)
abbrev s65b0 := item65 (fun _ _ _ _ => False)
abbrev s65b1 := item65 (fun _ _ _ _ => True)
abbrev s81b0 := item81 (fun _ _ _ _ _ => False)
abbrev s81b1 := item81 (fun _ _ _ _ _ => True)
abbrev s100b0 := item100 (fun _ _ _ _ _ => False)
abbrev s100b1 := item100 (fun _ _ _ _ _ => True)
abbrev s101b0 := item101 (fun _ _ _ _ _ => False)
abbrev s101b1 := item101 (fun _ _ _ _ _ => True)
abbrev s121b0 := item121 (fun _ _ _ _ _ => False)
abbrev s121b1 := item121 (fun _ _ _ _ _ => True)
abbrev s122b0 := item122 (fun _ _ _ _ _ => False)
abbrev s122b1 := item122 (fun _ _ _ _ _ => True)
abbrev s123b0 := item123 (fun _ _ _ _ _ => False)
abbrev s123b1 := item123 (fun _ _ _ _ _ => True)
abbrev s128b0 := item128 (fun _ _ _ _ _ => False)
abbrev s128b1 := item128 (fun _ _ _ _ _ => True)
abbrev s130b0 := item130 (fun _ _ _ _ _ => False)
abbrev s130b1 := item130 (fun _ _ _ _ _ => True)
abbrev s142b0 := item142 (fun _ _ _ _ _ => False)
abbrev s142b1 := item142 (fun _ _ _ _ _ => True)
abbrev s149b0 := item149 (fun _ _ _ _ _ => False) (fun _ => False)
abbrev s149b1 := item149 (fun _ _ _ _ _ => True) (fun _ => False)
abbrev s224b0 := item224 (fun _ _ _ _ => False) (fun _ => False)
abbrev s224b1 := item224 (fun _ _ _ _ => True) (fun _ => False)
abbrev s236b0 := item236 (fun _ _ _ _ => False) (fun _ => False)
abbrev s236b1 := item236 (fun _ _ _ _ => True) (fun _ => False)
abbrev s237b0 := item237 (fun _ _ _ _ => False) (fun _ => False)
abbrev s237b1 := item237 (fun _ _ _ _ => True) (fun _ => False)
abbrev s238b0 := item238 (fun _ _ _ _ => False) (fun _ => False)
abbrev s238b1 := item238 (fun _ _ _ _ => True) (fun _ => False)
abbrev s259b0 := item259 (fun _ _ _ _ => False) (fun _ => False)
abbrev s259b1 := item259 (fun _ _ _ _ => True) (fun _ => False)
abbrev s260b0 := item260 (fun _ _ _ _ => False) (fun _ => False)
abbrev s260b1 := item260 (fun _ _ _ _ => True) (fun _ => False)
abbrev s273b0 := item273 (fun _ _ _ _ => False) (fun _ => False)
abbrev s273b1 := item273 (fun _ _ _ _ => True) (fun _ => False)
abbrev s275b0 := item275 (fun _ _ _ _ => False) (fun _ => False)
abbrev s275b1 := item275 (fun _ _ _ _ => True) (fun _ => False)
abbrev s276b0 := item276 (fun _ _ _ _ => False) (fun _ => False)
abbrev s276b1 := item276 (fun _ _ _ _ => True) (fun _ => False)
abbrev s277b0 := item277 (fun _ _ _ _ => False) (fun _ => False)
abbrev s277b1 := item277 (fun _ _ _ _ => True) (fun _ => False)
abbrev s280b0 := item280 (fun _ _ _ _ => False) (fun _ => False)
abbrev s280b1 := item280 (fun _ _ _ _ => True) (fun _ => False)
abbrev s281b0 := item281 (fun _ _ _ _ => False) (fun _ => False)
abbrev s281b1 := item281 (fun _ _ _ _ => True) (fun _ => False)
abbrev s301b0 := item301 (fun _ _ _ _ _ => False) (fun _ => False)
abbrev s301b1 := item301 (fun _ _ _ _ _ => True) (fun _ => False)
abbrev s302b0 := item302 (fun _ _ _ _ _ => False) (fun _ => False)
abbrev s302b1 := item302 (fun _ _ _ _ _ => True) (fun _ => False)
abbrev s308b0 := item308 (fun _ _ _ _ _ => False) (fun _ => False)
abbrev s308b1 := item308 (fun _ _ _ _ _ => True) (fun _ => False)
theorem ts0b0 : ¬ s0b0 := by simp [s0b0, item0, Bool.forall_bool, Bool.exists_bool]
theorem ts0b1 : s0b1 := by simp [s0b1, item0, Bool.forall_bool, Bool.exists_bool]
theorem ts4b0 : ¬ s4b0 := by simp [s4b0, item4, Bool.forall_bool, Bool.exists_bool]
theorem ts4b1 : s4b1 := by simp [s4b1, item4, Bool.forall_bool, Bool.exists_bool]
theorem ts5b0 : s5b0 := by simp [s5b0, item5, Bool.forall_bool, Bool.exists_bool]
theorem ts5b1 : ¬ s5b1 := by simp [s5b1, item5, Bool.forall_bool, Bool.exists_bool]
theorem ts6b0 : ¬ s6b0 := by simp [s6b0, item6, Bool.forall_bool, Bool.exists_bool]
theorem ts6b1 : ¬ s6b1 := by simp [s6b1, item6, Bool.forall_bool, Bool.exists_bool]
theorem ts10b0 : ¬ s10b0 := by simp [s10b0, item10, Bool.forall_bool, Bool.exists_bool]
theorem ts10b1 : ¬ s10b1 := by simp [s10b1, item10, Bool.forall_bool, Bool.exists_bool]
theorem ts11b0 : s11b0 := by simp [s11b0, item11, Bool.forall_bool, Bool.exists_bool]
theorem ts11b1 : s11b1 := by simp [s11b1, item11, Bool.forall_bool, Bool.exists_bool]
theorem ts15b0 : s15b0 := by simp [s15b0, item15, Bool.forall_bool, Bool.exists_bool]
theorem ts15b1 : s15b1 := by simp [s15b1, item15, Bool.forall_bool, Bool.exists_bool]
theorem ts32b0 : ¬ s32b0 := by simp [s32b0, item32, Bool.forall_bool, Bool.exists_bool]
theorem ts32b1 : s32b1 := by simp [s32b1, item32, Bool.forall_bool, Bool.exists_bool]
theorem ts42b0 : s42b0 := by simp [s42b0, item42, Bool.forall_bool, Bool.exists_bool]
theorem ts42b1 : s42b1 := by simp [s42b1, item42, Bool.forall_bool, Bool.exists_bool]
theorem ts43b0 : ¬ s43b0 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem ts43b1 : ¬ s43b1 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem ts52b0 : ¬ s52b0 := by simp [s52b0, item52, Bool.forall_bool, Bool.exists_bool]
theorem ts52b1 : ¬ s52b1 := by simp [s52b1, item52, Bool.forall_bool, Bool.exists_bool]
theorem ts53b0 : ¬ s53b0 := by simp [s53b0, item53, Bool.forall_bool, Bool.exists_bool]
theorem ts53b1 : ¬ s53b1 := by simp [s53b1, item53, Bool.forall_bool, Bool.exists_bool]
theorem ts54b0 : ¬ s54b0 := by simp [s54b0, item54, Bool.forall_bool, Bool.exists_bool]
theorem ts54b1 : ¬ s54b1 := by simp [s54b1, item54, Bool.forall_bool, Bool.exists_bool]
theorem ts60b0 : ¬ s60b0 := by simp [s60b0, item60, Bool.forall_bool, Bool.exists_bool]
theorem ts60b1 : ¬ s60b1 := by simp [s60b1, item60, Bool.forall_bool, Bool.exists_bool]
theorem ts65b0 : ¬ s65b0 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem ts65b1 : ¬ s65b1 := by
  intro h
  have bad := h (fun _ _ _ _ => False) false false false false
  simp at bad
theorem ts81b0 : s81b0 := by simp [s81b0, item81, Bool.forall_bool, Bool.exists_bool]
theorem ts81b1 : s81b1 := by simp [s81b1, item81, Bool.forall_bool, Bool.exists_bool]
theorem ts100b0 : ¬ s100b0 := by simp [s100b0, item100, Bool.forall_bool, Bool.exists_bool]
theorem ts100b1 : s100b1 := by simp [s100b1, item100, Bool.forall_bool, Bool.exists_bool]
theorem ts101b0 : ¬ s101b0 := by simp [s101b0, item101, Bool.forall_bool, Bool.exists_bool]
theorem ts101b1 : s101b1 := by simp [s101b1, item101, Bool.forall_bool, Bool.exists_bool]
theorem ts121b0 : s121b0 := by simp [s121b0, item121, Bool.forall_bool, Bool.exists_bool]
theorem ts121b1 : ¬ s121b1 := by simp [s121b1, item121, Bool.forall_bool, Bool.exists_bool]
theorem ts122b0 : s122b0 := by simp [s122b0, item122, Bool.forall_bool, Bool.exists_bool]
theorem ts122b1 : ¬ s122b1 := by simp [s122b1, item122, Bool.forall_bool, Bool.exists_bool]
theorem ts123b0 : s123b0 := by simp [s123b0, item123, Bool.forall_bool, Bool.exists_bool]
theorem ts123b1 : ¬ s123b1 := by simp [s123b1, item123, Bool.forall_bool, Bool.exists_bool]
theorem ts128b0 : ¬ s128b0 := by simp [s128b0, item128, Bool.forall_bool, Bool.exists_bool]
theorem ts128b1 : ¬ s128b1 := by simp [s128b1, item128, Bool.forall_bool, Bool.exists_bool]
theorem ts130b0 : ¬ s130b0 := by simp [s130b0, item130, Bool.forall_bool, Bool.exists_bool]
theorem ts130b1 : s130b1 := by simp [s130b1, item130, Bool.forall_bool, Bool.exists_bool]
theorem ts142b0 : s142b0 := by simp [s142b0, item142, Bool.forall_bool, Bool.exists_bool]
theorem ts142b1 : ¬ s142b1 := by simp [s142b1, item142, Bool.forall_bool, Bool.exists_bool]
theorem ts149b0 : ¬ s149b0 := by simp [s149b0, item149, Bool.forall_bool, Bool.exists_bool]
theorem ts149b1 : ¬ s149b1 := by simp [s149b1, item149, Bool.forall_bool, Bool.exists_bool]
theorem ts224b0 : ¬ s224b0 := by simp [s224b0, item224, Bool.forall_bool, Bool.exists_bool]
theorem ts224b1 : ¬ s224b1 := by simp [s224b1, item224, Bool.forall_bool, Bool.exists_bool]
theorem ts236b0 : ¬ s236b0 := by simp [s236b0, item236, Bool.forall_bool, Bool.exists_bool]
theorem ts236b1 : ¬ s236b1 := by simp [s236b1, item236, Bool.forall_bool, Bool.exists_bool]
theorem ts237b0 : ¬ s237b0 := by simp [s237b0, item237, Bool.forall_bool, Bool.exists_bool]
theorem ts237b1 : ¬ s237b1 := by simp [s237b1, item237, Bool.forall_bool, Bool.exists_bool]
theorem ts238b0 : ¬ s238b0 := by simp [s238b0, item238, Bool.forall_bool, Bool.exists_bool]
theorem ts238b1 : ¬ s238b1 := by simp [s238b1, item238, Bool.forall_bool, Bool.exists_bool]
theorem ts259b0 : ¬ s259b0 := by simp [s259b0, item259, Bool.forall_bool, Bool.exists_bool]
theorem ts259b1 : ¬ s259b1 := by simp [s259b1, item259, Bool.forall_bool, Bool.exists_bool]
theorem ts260b0 : s260b0 := by simp [s260b0, item260, Bool.forall_bool, Bool.exists_bool]
theorem ts260b1 : s260b1 := by simp [s260b1, item260, Bool.forall_bool, Bool.exists_bool]
theorem ts273b0 : s273b0 := by simp [s273b0, item273, Bool.forall_bool, Bool.exists_bool]
theorem ts273b1 : ¬ s273b1 := by simp [s273b1, item273, Bool.forall_bool, Bool.exists_bool]
theorem ts275b0 : ¬ s275b0 := by simp [s275b0, item275, Bool.forall_bool, Bool.exists_bool]
theorem ts275b1 : ¬ s275b1 := by simp [s275b1, item275, Bool.forall_bool, Bool.exists_bool]
theorem ts276b0 : ¬ s276b0 := by simp [s276b0, item276, Bool.forall_bool, Bool.exists_bool]
theorem ts276b1 : ¬ s276b1 := by simp [s276b1, item276, Bool.forall_bool, Bool.exists_bool]
theorem ts277b0 : ¬ s277b0 := by simp [s277b0, item277, Bool.forall_bool, Bool.exists_bool]
theorem ts277b1 : ¬ s277b1 := by simp [s277b1, item277, Bool.forall_bool, Bool.exists_bool]
theorem ts280b0 : s280b0 := by simp [s280b0, item280, Bool.forall_bool, Bool.exists_bool]
theorem ts280b1 : s280b1 := by simp [s280b1, item280, Bool.forall_bool, Bool.exists_bool]
theorem ts281b0 : ¬ s281b0 := by simp [s281b0, item281, Bool.forall_bool, Bool.exists_bool]
theorem ts281b1 : ¬ s281b1 := by simp [s281b1, item281, Bool.forall_bool, Bool.exists_bool]
theorem ts301b0 : ¬ s301b0 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem ts301b1 : ¬ s301b1 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem ts302b0 : ¬ s302b0 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem ts302b1 : ¬ s302b1 := by
  intro h
  have bad := h (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad
theorem ts308b0 : s308b0 := by simp [s308b0, item308, Bool.forall_bool, Bool.exists_bool]
theorem ts308b1 : s308b1 := by simp [s308b1, item308, Bool.forall_bool, Bool.exists_bool]
