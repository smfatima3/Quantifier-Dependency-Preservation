import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxRecDepth 4000
set_option maxHeartbeats 4000000
def item0 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)
def item2 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ d : Bool, ∃ z : Bool, ∀ b : Bool, (R c d b z) ∧ S z)
def item4 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∀ k : Bool, ∃ c : Bool, R c v b a k)
def item5 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ (R t z c l d))
def item6 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l) ∧ S l)
def item7 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ q : Bool, ∀ m : Bool, S p → (R q d t m p))
def item8 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∃ p : Bool, ∀ j : Bool, ∀ g : Bool, R p z j g)
def item9 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ¬ (R u v m b))
def item10 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item11 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
def item13 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ g : Bool, ∃ x : Bool, ∀ q : Bool, ∀ v : Bool, ¬ (R c q g v x))
def item15 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
def item32 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h : Bool, ∀ t : Bool, ∀ p : Bool, R v h t p)
def item33 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m : Bool, ∀ e : Bool, ∀ b : Bool, ∀ c : Bool, ∀ x : Bool, ¬ (R e b c x m))
def item34 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ d : Bool, ∀ h : Bool, ∀ a : Bool, ∀ z : Bool, (R h a z d) ∧ S d)
def item35 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ e : Bool, ∀ p : Bool, ∀ d : Bool, ∀ h : Bool, ∀ b : Bool, S e → (R p d h b e))
def item36 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ k : Bool, ∀ h : Bool, ∃ b : Bool, R b k h y)
def item37 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∃ b : Bool, ∀ k : Bool, ∀ y : Bool, R b k h y)
def item38 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ h : Bool, ∃ b : Bool, ∀ y : Bool, R b k h y)
def item39 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ k : Bool, ∀ h : Bool, ∃ b : Bool, R b k h y ∧ (b = k ∨ b = h ∨ b = y))
def item40 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ y : Bool, ∀ k : Bool, ∀ h : Bool, R b k h y)
def item41 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → (R b k h y → R b k h y))
def item42 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k h y : Bool), R b k h y → ∀ (b' : Bool), b' ≠ k → ∀ (b'' : Bool), b'' ≠ y → R b' k h y ∧ R b k h b'')
def item43 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b : Bool) (k h y : Bool), R b k h y)
def item44 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k h y : Bool, R b k h y)
def item45 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h : Bool), ∃ (b : Bool), ∀ (k y : Bool), R b k h y)
def item46 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b, ∀ k h y, R b k h y)
def item47 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃b: Bool, ∀k: Bool, ∀h: Bool, ∀y: Bool, R b k h y)
def item48 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀h : Bool, ∃b : Bool, ∀k : Bool, ∀y : Bool, R b k h y)
def item49 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀h, ∃b, ∀k, ∀y, R b k h y)
def item50 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y)
def item51 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h : Bool), ∃ (b : Bool), ∀ (k : Bool), ∀ (y : Bool), R b k h y)
def item52 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b ↔ k) ∧ ¬(b ↔ h) ∧ ¬(b ↔ y))
def item53 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ ¬(b = k) ∧ ¬(b = h) ∧ ¬(b = y))
def item54 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (k h y : Bool), R b k h y ∧ b ≠ k ∧ b ≠ h ∧ b ≠ y)
def item55 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h, ∃ b, ∀ k y, R b k h y)
def item56 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k h y, R b k h y)
def item57 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∃ b : Bool, ∀ k y, R b k h y)
def item58 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ v : Bool, ∀ h t p : Bool, R v h t p ∧ v = v ∧ v = v ∧ v = v)
def item59 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h t p : Bool), ∃ (v : Bool), (R v h t p) ∧ (v ∧ h ∧ t ∧ p → v) ∧ (h ∧ t ∧ p → v) ∧ (t ∧ p → v) ∧ (p → v))
def item60 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h t p, ∃ v, R v h t p ∧ (v ∧ h ∧ t ∧ p ∨ ¬v ∧ ¬h ∧ ¬t ∧ ¬p))
def item61 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (v : Bool), ∀ (h t p : Bool), R v h t p)
def item62 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ y : Bool, ∀ h : Bool, ∀ k : Bool, R b k h y)
def item63 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k : Bool) (h : Bool) (y : Bool), ∃ (b : Bool), R b k h y)
def item64 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b, (∀ k, ∀ h, ∀ y, R b k h y) ∧ (∀ k₁ k₂, R b k₁ = R b k₂) ∧ (∀ h₁ h₂, R b h₁ = R b h₂) ∧ (∀ y₁ y₂, R b y₁ = R b y₂))
def item65 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b k h y : Bool), R b k h y)
def item66 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ b : Bool, ∀ d : Bool, R c d b z ∧ S z)
def item67 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ d : Bool, ∀ b : Bool, (R c d b z) ∧ S z)
def item68 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ b : Bool, ∀ d : Bool, (R c d b z) ∧ S z)
def item69 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool), ∃ (z : Bool), ∀ (d : Bool), ∀ (b : Bool), (R c d b z) ∧ S z)
def item70 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c d b : Bool), ∃ (z : Bool), (R c d b z ∧ S z))
def item71 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∃ z : Bool, ∀ d : Bool, ∀ b : Bool, R c d b z ∧ S z)
def item72 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (z : Bool → Bool → Bool → Bool), (∀ (c d b : Bool), R c d b (z c d b)) ∧ ∀ (c d b : Bool), S (z c d b))
def item73 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (z : Bool → Bool → Bool → Bool), ∀ (c d b : Bool), R c d b (z c d b) ∧ S (z c d b))
def item74 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool), ∃ (z : Bool), ∀ (d : Bool), ∀ (b : Bool), R c d b z ∧ S z)
def item75 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c d b z : Bool), (R c d b z) ∧ S z → (S c ∧ S d ∧ S b ∧ S z))
def item76 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∃ c : Bool, ∀ v : Bool, ∀ a : Bool, ∀ b : Bool, R c v b a k)
def item77 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∃ c : Bool, ∀ k : Bool, R c v b a k)
def item78 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k : Bool), ∃ (c : Bool), ∀ (v : Bool), ∀ (a : Bool), ∀ (b : Bool), R c v b a k)
def item79 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (b : Bool) (a : Bool) (k : Bool), ∃ (c : Bool), R c v b a k)
def item80 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k)
def item81 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k → ∃ (c : Bool), c ∧ c ∧ c)
def item82 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (b : Bool) (a : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
def item83 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (b : Bool) (a : Bool), ∃ c : Bool, ∀ (k : Bool), R c v b a k)
def item84 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool), ∀ (b : Bool), ∀ (a : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
def item85 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool), R c v b a k)
def item86 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
def item87 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀(v : Bool) (b : Bool) (a : Bool) (k : Bool), ∃(c : Bool), R c v b a k)
def item88 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀v b a, ∃c, ∀k, R c v b a k)
def item89 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v b a k, ∃ c, R c v b a k)
def item90 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∃ c : Bool, ∀ k : Bool, R v b a c k)
def item91 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ c : Bool, R c v b a k)
def item92 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool) (k : Bool), ∃ (c : Bool), R c v b a k)
def item93 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool), ∀ (k : Bool), R c v b a k)
def item94 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool → Bool → Bool → Bool → Bool), ∀ (k : Bool), R (c v b a k) v b a k)
def item95 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ c, R c v b a k)
def item96 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a : Bool) (c : Bool), ∀ k, R c v b a k)
def item97 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀v b a k, ∃c, R c v b a k)
def item98 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ l : Bool, ∀ c : Bool, ∀ z : Bool, ∀ t : Bool, ¬ (R t z c l d))
def item99 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬ (R t z c l d))
def item100 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, R t z c l d)
def item101 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ l : Bool, ∀ c : Bool, ∀ z : Bool, ∀ t : Bool, R t z c l d)
def item102 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t z c : Bool), ¬ (R t z c l d))
def item103 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t : Bool), ∀ (z : Bool), ∀ (c : Bool), ¬(R t z c l d))
def item104 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c d : Bool), ¬ (R t z c d d) ∧ ¬ (R z t c d d) ∧ ¬ (R t z c d d))
def item105 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), ¬ (R t z c l d))
def item106 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d = false)
def item107 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t : Bool), ∀ (z : Bool), ∀ (c : Bool), ¬ (R t z c l d))
def item108 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ R t z c l d)
def item109 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬ R t z c l d)
def item110 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), ¬ R t z c l d)
def item111 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l, ∃ d, ∀ t z c, ¬ R t z c l d)
def item112 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), ¬R t z c l d)
def item113 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t z c : Bool), ¬ R t z c l d)
def item114 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t z c : Bool), ¬R t z c l d)
def item115 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t z c l, ¬ R t z c l d)
def item116 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l, ∃ d, ∀ t, ∀ z, ∀ c, ¬ (R t z c l d))
def item117 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l, ∃ d, ∀ t, ∀ z, ∀ c, ¬ R t z c l d)
def item118 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬R t z c l d)
def item119 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ¬R t z c l d)
def item120 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, R t z c l d → ¬R t z c l d)
def item121 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d ∧ (¬ (R t z c l d)))
def item122 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), (∀ (t z c l : Bool), d = true ∧ ¬ R t z c l d))
def item123 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ∀ d : Bool, ¬R t z c l d)
def item124 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (¬ ∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d)
def item125 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d, ∀ t z c l, ¬ R t z c l d)
def item126 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀l, ∃d, ∀t, ∀z, ∀c, ¬R t z c l d)
def item127 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀l, ∃d, ∀t, ∀z, ∀c, ¬(R t z c l d))
def item128 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d = t ∧ d = z ∧ d = c ∧ d = l)
def item129 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t z c l : Bool, ¬ R t z c l d)
def item130 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d)
def item131 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l : Bool), ∃ (d : Bool), ∀ (t : Bool), ∀ (z : Bool), ∀ (c : Bool), ¬ R t z c l d)
def item132 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m : Bool, ∀ e b c x : Bool, ¬ (R e b c x m))
def item133 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (m : Bool), ∀ (e b c x : Bool), ¬ (R e b c x m))
def item134 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ m, ∀ e b c x, ¬ R e b c x m)
def item135 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (¬ (R e b c x m) ∧ (m = true ∨ m = false)) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false))
def item136 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (¬ (R e b c x m) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false)))
def item137 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), (R e b c x m = false ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false) ∧ (m = true ∨ m = false)))
def item138 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = true ∨ m = false) ∧ (m = e ∨ m ≠ e) ∧ (m = b ∨ m ≠ b) ∧ (m = c ∨ m ≠ c) ∧ (m = x ∨ m ≠ x))
def item139 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = e ∨ m ≠ e) ∧ (m = b ∨ m ≠ b) ∧ (m = c ∨ m ≠ c) ∧ (m = x ∨ m ≠ x))
def item140 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b c x : Bool), ∃ (m : Bool), R e b c x m ∧ (m = e ∨ ¬ (m = e)) ∧ (m = b ∨ ¬ (m = b)) ∧ (m = c ∨ ¬ (m = c)) ∧ (m = x ∨ ¬ (m = x)))
def item141 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃(d : Bool), ∀(t : Bool), ∀(z : Bool), ∀(c : Bool), ∀(l : Bool), ¬(R t z c l d))
def item142 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c l : Bool) (d : Bool), ¬ (R t z c l d))
def item143 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t z c l d : Bool), ¬ (R t z c l d) → (R t z c l d) = False ∧ (R t z c l d) = False ∧ (R t z c l d) = False ∧ (R t z c l d) = False)
def item144 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t z c l : Bool, ¬ (R t z c l d))
def item145 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ v : Bool, ∀ b : Bool, ∃ l : Bool, ∀ u : Bool, (R b v e u l) ∧ S l)
def item146 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, (R b v e u l) ∧ S l)
def item147 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, ∃ l : Bool, (R b v e u l) ∧ S l)
def item148 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∃ l : Bool, ∀ u : Bool, R b v e u l ∧ S l)
def item149 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool), ∃ (u : Bool), (R b v e u l ∧ S l))
def item150 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (b v e u : Bool), ∃ (l : Bool), (R b v e u l) ∧ S l)
def item151 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool) (u : Bool), (R b v e u l) ∧ S l)
def item152 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, R b v e u l ∧ S l)
def item153 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (l : Bool), ∀ (b v e u : Bool), R b v e u l ∧ S l)
def item154 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool), ∃ (l : Bool), ∀ (b : Bool), ∀ (v : Bool), ∀ (e : Bool), R b v e u l ∧ S l)
def item155 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, R b v e u l ∧ S l)
def item156 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, (∀ b v e, R b v e u l) ∧ S l)
def item157 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, ∀ b v e, R b v e u l ∧ S l)
def item158 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l → S l))
def item159 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool), ∃ (l : Bool), ∀ (b v e : Bool), R b v e u l ∧ S l)
def item160 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(l : Bool), ∀(b : Bool), ∀(v : Bool), ∀(e : Bool), ∀(u : Bool), R b v e u l ∧ S l)
def item161 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool), ∃ (l : Bool), ∀ (b : Bool) (v : Bool) (e : Bool), R b v e u l ∧ S l)
def item162 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, ∀ b v e, R b v e u l ∧ S l ∧ (l ↔ b) ∧ (l ↔ v) ∧ (l ↔ e) ∧ (l → u))
def item163 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (l : Bool), ∀ (b v e u : Bool), (R b v e u l) ∧ S l)
def item164 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, (S p ∧ R q d t m p))
def item165 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, S p → (R q d t m p))
def item166 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, S p ∧ R q d t m p)
def item167 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ m : Bool, S p → (R q d t m p))
def item168 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t m d q : Bool), ∃ (p : Bool), S p ∧ R q d t m p)
def item169 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t m d q : Bool), ∃ p, S p → R q d t m p)
def item170 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t m d q : Bool), ∃ p : Bool, S p → R q d t m p)
def item171 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d : Bool) (t : Bool), ∃ (p : Bool), ∀ (q : Bool) (m : Bool), S p → R q d t m p)
def item172 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∃ p : Bool, ∀ q : Bool, S p → (R q d t m p))
def item173 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ m : Bool, S p → R q d t m p)
def item174 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q d t m : Bool), ∃ (p : Bool), S p ∧ R q d t m p)
def item175 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q d t m, ∃ p : Bool, S p ∧ R q d t m p)
def item176 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (q d t m : Bool), (S q → R q d t m q))
def item177 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool) (d : Bool) (t : Bool), ∃ (p : Bool), ∀ (m : Bool), S p → R q d t m p)
def item178 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ p : Bool, ∀ z : Bool, ∀ g : Bool, ∀ j : Bool, R p z j g ↔ p ∧ z ∧ ¬j ∧ ¬g)
def item179 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∀ g : Bool, ∃ p : Bool, ∀ j : Bool, R p z j g)
def item180 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ p : Bool, ∀ z : Bool, ∀ g : Bool, ∀ j : Bool, R p z j g ↔ p ∧ z ∧ g)
def item181 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ p : Bool, ∀ z : Bool, ∀ g : Bool, ∀ j : Bool, R p z j g)
def item182 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z : Bool) (g : Bool) (j : Bool), ∃ (p : Bool), R p z j g)
def item183 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z : Bool) (g : Bool), ∃ (p : Bool), ∀ (j : Bool), R p z j g)
def item184 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∀ g : Bool, ∀ j : Bool, ∃ p : Bool, R p z j g)
def item185 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z g : Bool), ∃ (p : Bool), ∀ (j : Bool), R p z j g)
def item186 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z : Bool), ∀ (g : Bool), ∃ (p : Bool), ∀ (j : Bool), R p z j g)
def item187 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ v : Bool, ∀ u : Bool, ∃ b : Bool, ¬ (R u v m b))
def item188 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ∃ b : Bool, ¬ (R u v m b))
def item189 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ∃ b : Bool, R u v m b)
def item190 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool) (v : Bool) (u : Bool), ∃ (b : Bool), ¬ (R u v m b))
def item191 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ v : Bool, ∀ u : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ¬ (R u v m b))
def item192 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (¬ (∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ∀ m : Bool, R u v m b))
def item193 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ¬ (R u v m b))
def item194 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool) (v : Bool) (m : Bool) (b : Bool), ¬ (R u v m b))
def item195 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool), ∃ (b : Bool), ∀ (u : Bool), ∀ (v : Bool), ¬ (R u v m b))
def item196 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u v m : Bool), R u v m b = false)
def item197 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m, ∃ b, ∀ u v, ¬ R u v m b)
def item198 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u v m : Bool), R u v m b → R u v m b = b)
def item199 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool) (u : Bool) (v : Bool), ∃ (b : Bool), ¬R m u v b)
def item200 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ¬R u v m b)
def item201 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ u v m : Bool, ¬ R u v m b)
def item202 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m, ∃ b, ∀ u v, ¬ (R u v m b))
def item203 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ∀ m : Bool, ¬R u v m b)
def item204 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool), ∃ (b : Bool), ∀ (u : Bool), ∀ (v : Bool), R u v m b ∧ (∀ (u' : Bool), R u' v m b) ∧ (∀ (m' : Bool), R u v m' b))
def item205 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ u v m, ¬ (R u v m b))
def item206 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u : Bool) (v : Bool) (m : Bool), ¬ (R u v m b))
def item207 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u : Bool), ∀ (v : Bool), ∀ (m : Bool), ¬ (R u v m b))
def item208 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u v m : Bool), ¬ (R u v m b) ∧ (¬ (u → b)) ∧ (¬ (v → b)))
def item209 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ u v m : Bool, ¬ R u v m b ∧ ¬ (u → b) ∧ ¬ (v → b))
def item210 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b, ∀ u v m, ¬ R u v m b)
def item211 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (b : Bool), ∀ (u v m : Bool), ¬R u v m b)
def item212 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ b : Bool, ∀ u : Bool, ∀ v : Bool, ¬ R u v m b)
def item213 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u v m : Bool, ¬ R u v m (true))
def item214 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool), ∃ (b : Bool), ∀ (u : Bool), ∀ (v : Bool), ¬ R u v m b)
def item215 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ u v m : Bool, ¬ (R u v m b))
def item216 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ c : Bool, ∃ u : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item217 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ c : Bool, ∀ v : Bool, ∃ u : Bool, (R c k v u) ∧ S u)
def item218 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ k : Bool, ∃ u : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item219 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item220 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ k : Bool, ∃ u : Bool, ∀ v : Bool, R c k v u ∧ S u)
def item221 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool) (c : Bool), ∃ (u : Bool), ∀ (v : Bool), R c k v u ∧ S u)
def item222 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c : Bool), ∀ (v : Bool), (R c k v u) ∧ S u)
def item223 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, R c k v u ∧ S u)
def item224 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool) (k : Bool) (v : Bool) (u : Bool), R c k v u ∧ S u)
def item225 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), ∀ (c k v : Bool), R c k v u ∧ S u)
def item226 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), R c k v u ∧ S u)
def item227 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c v : Bool, R c k v u ∧ S u)
def item228 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u, (∀ c k v, R c k v u) ∧ S u)
def item229 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), (∀ (c k v : Bool), R c k v u) ∧ S u)
def item230 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), (∀ (c v : Bool), R c k v u) ∧ S u)
def item231 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀k, ∃u, ∀c, ∀v, R c k v u ∧ S u)
def item232 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, R c k v u ∧ S u)
def item233 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k, ∃ u, ∀ c, ∀ v, (R c k v u) ∧ S u)
def item234 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k, ∃ u, ∀ c v, R c k v u ∧ S u)
def item235 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c v : Bool, R c k v u ∧ S u ∧ (∀ k' : Bool, R c k' v u ∧ S u))
def item236 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
def item237 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), (R c k v u) ∧ (S u) ∧ (u ≠ c) ∧ (u ≠ k) ∧ (u ≠ v))
def item238 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c : Bool), ∀ (v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
def item239 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), (∀ (c : Bool), ∀ (k : Bool), ∀ (v : Bool), R c k v u) ∧ S u)
def item240 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c v : Bool), R c k v u ∧ S u)
def item241 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c k v, (R c k v u) ∧ S u)
def item242 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, (∀ c : Bool, ∀ k : Bool, ∀ v : Bool, R c k v u) ∧ S u)
def item243 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c k v, R c k v u ∧ S u)
def item244 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
def item245 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃u: Bool, ∀c: Bool, ∀k: Bool, ∀v: Bool, R c k v u ∧ S u)
def item246 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (d : Bool), ∀ (h a z : Bool), R h a z d ∧ S d)
def item247 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (d : Bool), (∀ (h a z : Bool), R h a z d) ∧ S d)
def item248 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃u: Bool, ∀c: Bool, ∀k: Bool, ∀v: Bool, (R c k v u) ∧ S u)
def item249 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ v : Bool, ∀ k : Bool, ∀ c : Bool, (R c k v u) ∧ S u)
def item250 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u, ∀ c k v, R c k v u ∧ S u)
def item251 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, S c → R e p j c)
def item252 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
def item253 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, S c → R e p j c)
def item254 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, (S c → R e p j c))
def item255 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, S c → (R e p j c))
def item256 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, S c → (R e p j c))
def item257 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ c, S c → (R e p j c))
def item258 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), (S c → (R e p j c)))
def item259 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), S c ∧ R e p j c)
def item260 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), S e → ∃ c, R e p j c)
def item261 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), S c → R e p j c)
def item262 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j : Bool), ∃ (c : Bool), ∀ (p : Bool), S c → R e p j c)
def item263 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e j, ∃ c, ∀ p, S c → R e p j c)
def item264 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → R e p j c)
def item265 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∀ c : Bool, ∃ p : Bool, S c → R e p j c)
def item266 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j : Bool), ∃ (c : Bool), (S c → ∀ (p : Bool), R e p j c))
def item267 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e j, ∃ c, S c → ∀ p, R e p j c)
def item268 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ c : Bool, S c → R e p j c)
def item269 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool), ∀ (j : Bool), ∃ (c : Bool), ∀ (p : Bool), S c → R e p j c)
def item270 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (p : Bool) (j : Bool), ∃ (c : Bool), (S c) → (R e p j c))
def item271 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e p j, ∃ c, S c → R e p j c)
def item272 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (p : Bool) (j : Bool), ∃ c : Bool, (S c) → (R e p j c))
def item273 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, R e p j c → S c)
def item274 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀e p j, ∃c, S c → R e p j c)
def item275 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c ∧ R e p j c)
def item276 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e p j, ∃ c, S c ∧ R e p j c)
def item277 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, (S c ∧ R e p j c))
def item278 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j : Bool), ∃ (c : Bool), S c → ∀ (p : Bool), R e p j c)
def item279 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c → ∀ p : Bool, R e p j c)
def item280 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), (S c → R e p j c) ∧ (S c → c = e ∨ c = p ∨ c = j))
def item281 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀e p j, ∃c, S c ∧ R e p j c)
def item282 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c → (∀ p : Bool, R e p j c))
def item283 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c ∧ ∀ p : Bool, R e p j c)
def item284 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ q : Bool, ∃ x : Bool, ∀ c : Bool, ∀ g : Bool, ¬ (R c q g v x))
def item285 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ g : Bool, ∀ v : Bool, ∃ x : Bool, (∀ q : Bool, ¬ R c q g v x))
def item286 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∃ x : Bool, ∀ q : Bool, ∀ g : Bool, ∀ v : Bool, ¬ (R c q g v x))
def item287 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ q : Bool, ∀ v : Bool, ∃ x : Bool, (∀ g : Bool, ¬ R c q g v x))
def item288 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ q : Bool, ∃ x : Bool, ∀ g : Bool, ∀ v : Bool, ¬ (R c q g v x))
def item289 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v : Bool) (q : Bool) (x : Bool) (c : Bool) (g : Bool), (R c q g v x) → (R c q g v x))
def item290 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool) (g : Bool), ∃ (x : Bool), ∀ (q : Bool) (v : Bool), ¬ (R c q g v x))
def item291 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ c, ∀ q g v x, ¬ R c q g v x)
def item292 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool) (q : Bool) (g : Bool) (v : Bool) (x : Bool), ¬ (R c q g v x))
def item293 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c : Bool), ∃ (x : Bool), ∀ (q : Bool), ∀ (g : Bool), ∀ (v : Bool), ¬(R c q g v x))
def item294 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, S y → R u q j x y)
def item295 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, S y → R u q j x y)
def item296 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))
def item297 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, S y → (R u q j x y))
def item298 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ j : Bool, ∀ q : Bool, ∀ u : Bool, ∃ y : Bool, (S y → (R u q j x y)))
def item299 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → R u q j x y)
def item300 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool), ∃ (y : Bool), S y ∧ R u q j x y)
def item301 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (∀ (u' : Bool), S y → R u' q j x y) ∧ (∀ (q' : Bool), S y → R u q' j x y) ∧ (∀ (j' : Bool), S y → R u q j' x y) ∧ ∀ (x' : Bool), S y → R u q j x' y)
def item302 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (S y → y ≠ u) ∧ (S y → y ≠ j) ∧ (S y → y ≠ x))
def item303 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(y : Bool), ∀(u : Bool), ∀(q : Bool), ∀(j : Bool), ∀(x : Bool), (S y → R u q j x y))
def item304 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u j x : Bool, S y → R u q j x y)
def item305 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j x : Bool), S y → (R u q j x y ↔ R u false j x y))
def item306 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j : Bool) (x : Bool), S y → (R u q j x y ↔ R u false j x y))
def item307 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y, ∀ u q j x, S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
def item308 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u q j x : Bool) (y : Bool), S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)
def item309 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u j x : Bool), S y → R u q j x y)
def item310 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool), ∃ (y : Bool), ∀ (u : Bool), ∀ (j : Bool), ∀ (x : Bool), S y → R u q j x y)
def item311 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃y, ∀u, ∀q, ∀j, ∀x, (S y → R u q j x y))
def item312 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q, ∃ y, ∀ u, ∀ j, ∀ x, S y → R u q j x y)
def item313 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u q j x, S y → R u q j x y)
def item314 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, (S y → R u q j x y))
def item315 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀q : Bool, ∃y : Bool, ∀u : Bool, ∀j : Bool, ∀x : Bool, S y → R u q j x y)
def item316 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀(q : Bool), ∃(y : Bool), ∀(u : Bool), ∀(j : Bool), ∀(x : Bool), (S y → R u q j x y))
def item317 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u q j x : Bool, S y → R u q j x y)
def item318 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y, (∀ u, ∀ q, ∀ j, ∀ x, S y → R u q j x y) ∧ (∀ u, ∀ q, ∀ j, ∀ x, S y → R u q j x y) ∧ (∀ u, ∀ q, ∀ j, ∀ x, S y → R u q j x y) ∧ (∀ u, ∀ q, ∀ j, ∀ x, S y → R u q j x y))
def item319 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y, ∀ u q j x, S y → R u q j x y)
def item320 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q, ∃ y, ∀ u j x, S y → R u q j x y)
def item321 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (y : Bool), (∀ (u q j x : Bool), S y → R u q j x y) ∧ (S y → S y) ∧ (S y → S y) ∧ (S y → S y) ∧ (S y → S y))
def item322 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀q, ∃y, ∀u, ∀j, ∀x, (S y → R u q j x y))
def item323 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q, ∃ y : Bool, ∀ u : Bool, ∀ j : Bool, ∀ x : Bool, S y → R u q j x y)
def item324 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃y : Bool, ∀u : Bool, ∀q : Bool, ∀j : Bool, ∀x : Bool, S y → R u q j x y)
def item325 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ e : Bool, ∀ p d h b : Bool, S e → R p d h b e)
def item326 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(e : Bool), ∀(p : Bool), ∀(d : Bool), ∀(h : Bool), ∀(b : Bool), (S e → R p d h b e))
def item327 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ e : Bool, ∀ p : Bool, ∀ d : Bool, ∀ h : Bool, ∀ b : Bool, S e → R p d h b e)
def item328 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (e : Bool), (S e) → ∀ (p d h b : Bool), R p d h b e)
def item329 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (y : Bool), ∀ (u : Bool) (q : Bool) (j : Bool) (x : Bool), S y → R u q j x y)
def item330 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃y: Bool, ∀u: Bool, ∀q: Bool, ∀j: Bool, ∀x: Bool, (S y → R u q j x y))
theorem merge40 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item40 R := by
  first
  | rfl
  | (simp [item0, item40, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge44 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item44 R := by
  first
  | rfl
  | (simp [item0, item44, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge46 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item46 R := by
  first
  | rfl
  | (simp [item0, item46, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge47 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item47 R := by
  first
  | rfl
  | (simp [item0, item47, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge50 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item50 R := by
  first
  | rfl
  | (simp [item0, item50, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge56 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item56 R := by
  first
  | rfl
  | (simp [item0, item56, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge62 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item62 R := by
  first
  | rfl
  | (simp [item0, item62, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge64 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item64 R := by
  constructor
  · rintro ⟨v, h⟩
    have e : ∀ i j, R v i = R v j := by
      intro i j
      funext p q
      exact propext ⟨fun _ => h j p q, fun _ => h i p q⟩
    exact ⟨v,h,e,e,e⟩
  · rintro ⟨v,h,_⟩
    exact ⟨v,h⟩
theorem merge63 (R : Bool → Bool → Bool → Bool → Prop) : item36 R ↔ item63 R := by
  first
  | rfl
  | (simp [item36, item63, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge45 (R : Bool → Bool → Bool → Bool → Prop) : item37 R ↔ item45 R := by
  first
  | rfl
  | (simp [item37, item45, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge48 (R : Bool → Bool → Bool → Bool → Prop) : item37 R ↔ item48 R := by
  first
  | rfl
  | (simp [item37, item48, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge49 (R : Bool → Bool → Bool → Bool → Prop) : item37 R ↔ item49 R := by
  first
  | rfl
  | (simp [item37, item49, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge51 (R : Bool → Bool → Bool → Bool → Prop) : item37 R ↔ item51 R := by
  first
  | rfl
  | (simp [item37, item51, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge55 (R : Bool → Bool → Bool → Bool → Prop) : item37 R ↔ item55 R := by
  first
  | rfl
  | (simp [item37, item55, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge57 (R : Bool → Bool → Bool → Bool → Prop) : item37 R ↔ item57 R := by
  first
  | rfl
  | (simp [item37, item57, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge52 (R : Bool → Bool → Bool → Bool → Prop) : item43 R ↔ item52 R := by
  constructor
  · intro h
    exact False.elim (h (fun _ _ _ _ => False) false false false false)
  · rintro ⟨b,h⟩
    have v := h b b b
    simp at v
theorem merge53 (R : Bool → Bool → Bool → Bool → Prop) : item43 R ↔ item53 R := by
  constructor
  · intro h
    exact False.elim (h (fun _ _ _ _ => False) false false false false)
  · rintro ⟨b,h⟩
    have v := h b b b
    simp at v
theorem merge54 (R : Bool → Bool → Bool → Bool → Prop) : item43 R ↔ item54 R := by
  constructor
  · intro h
    exact False.elim (h (fun _ _ _ _ => False) false false false false)
  · rintro ⟨b,h⟩
    have v := h b b b
    simp at v
theorem merge65 (R : Bool → Bool → Bool → Bool → Prop) : item43 R ↔ item65 R := by
  first
  | rfl
  | (simp [item43, item65, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge67 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item66 R S ↔ item67 R S := by
  first
  | rfl
  | (simp [item66, item67, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge68 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item66 R S ↔ item68 R S := by
  first
  | rfl
  | (simp [item66, item68, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge69 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item66 R S ↔ item69 R S := by
  first
  | rfl
  | (simp [item66, item69, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge71 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item66 R S ↔ item71 R S := by
  first
  | rfl
  | (simp [item66, item71, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge74 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item66 R S ↔ item74 R S := by
  first
  | rfl
  | (simp [item66, item74, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge72 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item70 R S ↔ item72 R S := by
  classical
  constructor
  · intro h
    let f := fun c d b => Classical.choose (h c d b)
    have e : ∀ c d b, R c d b (f c d b) ∧ S (f c d b) :=
      fun c d b => Classical.choose_spec (h c d b)
    exact ⟨f, fun c d b => (e c d b).1, fun c d b => (e c d b).2⟩
  · rintro ⟨f,h,s⟩ c d b
    exact ⟨f c d b,h c d b,s c d b⟩
theorem merge73 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item70 R S ↔ item73 R S := by
  classical
  constructor
  · intro h
    let f := fun c d b => Classical.choose (h c d b)
    have e : ∀ c d b, R c d b (f c d b) ∧ S (f c d b) :=
      fun c d b => Classical.choose_spec (h c d b)
    exact ⟨f,e⟩
  · rintro ⟨f,h⟩ c d b
    exact ⟨f c d b,h c d b⟩
theorem merge79 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item79 R := by
  first
  | rfl
  | (simp [item4, item79, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge85 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item85 R := by
  first
  | rfl
  | (simp [item4, item85, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge87 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item87 R := by
  first
  | rfl
  | (simp [item4, item87, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge89 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item89 R := by
  first
  | rfl
  | (simp [item4, item89, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge91 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item91 R := by
  first
  | rfl
  | (simp [item4, item91, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge92 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item92 R := by
  first
  | rfl
  | (simp [item4, item92, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge94 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item94 R := by
  classical
  constructor
  · intro h v b a _
    exact ⟨fun x y z k => Classical.choose (h x y z k),
      fun k => Classical.choose_spec (h v b a k)⟩
  · intro h v b a k
    obtain ⟨f,hf⟩ := h v b a k
    exact ⟨f v b a k, hf k⟩
theorem merge95 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item95 R := by
  first
  | rfl
  | (simp [item4, item95, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge97 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item97 R := by
  first
  | rfl
  | (simp [item4, item97, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge78 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item76 R ↔ item78 R := by
  first
  | rfl
  | (simp [item76, item78, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge82 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item77 R ↔ item82 R := by
  first
  | rfl
  | (simp [item77, item82, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge83 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item77 R ↔ item83 R := by
  first
  | rfl
  | (simp [item77, item83, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge84 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item77 R ↔ item84 R := by
  first
  | rfl
  | (simp [item77, item84, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge86 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item77 R ↔ item86 R := by
  first
  | rfl
  | (simp [item77, item86, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge88 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item77 R ↔ item88 R := by
  first
  | rfl
  | (simp [item77, item88, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge93 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item77 R ↔ item93 R := by
  first
  | rfl
  | (simp [item77, item93, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge98 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item98 R := by
  constructor <;> rintro ⟨d,h⟩ <;> exact ⟨d, fun a b c e => h e c b a⟩
theorem merge105 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item105 R := by
  first
  | rfl
  | (simp [item5, item105, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge106 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item106 R := by
  simp [item5,item106]
theorem merge108 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item108 R := by
  first
  | rfl
  | (simp [item5, item108, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge110 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item110 R := by
  first
  | rfl
  | (simp [item5, item110, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge112 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item112 R := by
  first
  | rfl
  | (simp [item5, item112, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge115 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item115 R := by
  first
  | rfl
  | (simp [item5, item115, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge118 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item118 R := by
  first
  | rfl
  | (simp [item5, item118, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge125 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item125 R := by
  first
  | rfl
  | (simp [item5, item125, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge129 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item129 R := by
  first
  | rfl
  | (simp [item5, item129, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge141 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item141 R := by
  first
  | rfl
  | (simp [item5, item141, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge144 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item144 R := by
  first
  | rfl
  | (simp [item5, item144, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge102 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item102 R := by
  first
  | rfl
  | (simp [item99, item102, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge103 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item103 R := by
  first
  | rfl
  | (simp [item99, item103, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge107 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item107 R := by
  first
  | rfl
  | (simp [item99, item107, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge109 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item109 R := by
  first
  | rfl
  | (simp [item99, item109, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge111 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item111 R := by
  first
  | rfl
  | (simp [item99, item111, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge113 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item113 R := by
  first
  | rfl
  | (simp [item99, item113, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge114 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item114 R := by
  first
  | rfl
  | (simp [item99, item114, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge116 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item116 R := by
  first
  | rfl
  | (simp [item99, item116, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge117 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item117 R := by
  first
  | rfl
  | (simp [item99, item117, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge119 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item119 R := by
  first
  | rfl
  | (simp [item99, item119, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge120 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item120 R := by
  first
  | rfl
  | (simp [item99, item120, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge126 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item126 R := by
  first
  | rfl
  | (simp [item99, item126, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge127 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item127 R := by
  first
  | rfl
  | (simp [item99, item127, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge131 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item99 R ↔ item131 R := by
  first
  | rfl
  | (simp [item99, item131, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge101 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item100 R ↔ item101 R := by
  constructor <;> rintro ⟨d,h⟩ <;> exact ⟨d, fun a b c e => h e c b a⟩
theorem merge130 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item100 R ↔ item130 R := by
  first
  | rfl
  | (simp [item100, item130, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge122 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item121 R ↔ item122 R := by
  first
  | rfl
  | (simp [item121, item122, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge142 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item123 R ↔ item142 R := by
  first
  | rfl
  | (simp [item123, item142, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge154 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item154 R S := by
  first
  | rfl
  | (simp [item6, item154, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge155 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item155 R S := by
  first
  | rfl
  | (simp [item6, item155, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge156 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item156 R S := by
  first
  | rfl
  | (simp [item6, item156, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge157 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item157 R S := by
  first
  | rfl
  | (simp [item6, item157, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge159 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item159 R S := by
  first
  | rfl
  | (simp [item6, item159, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge161 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item161 R S := by
  first
  | rfl
  | (simp [item6, item161, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge148 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item145 R S ↔ item148 R S := by
  first
  | rfl
  | (simp [item145, item148, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge152 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item146 R S ↔ item152 R S := by
  first
  | rfl
  | (simp [item146, item152, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge153 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item146 R S ↔ item153 R S := by
  first
  | rfl
  | (simp [item146, item153, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge160 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item146 R S ↔ item160 R S := by
  first
  | rfl
  | (simp [item146, item160, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge163 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item146 R S ↔ item163 R S := by
  first
  | rfl
  | (simp [item146, item163, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge150 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item147 R S ↔ item150 R S := by
  first
  | rfl
  | (simp [item147, item150, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge171 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item7 R S ↔ item171 R S := by
  first
  | rfl
  | (simp [item7, item171, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge166 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item164 R S ↔ item166 R S := by
  first
  | rfl
  | (simp [item164, item166, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge168 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item164 R S ↔ item168 R S := by
  first
  | rfl
  | (simp [item164, item168, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge174 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item164 R S ↔ item174 R S := by
  first
  | rfl
  | (simp [item164, item174, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge175 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item164 R S ↔ item175 R S := by
  first
  | rfl
  | (simp [item164, item175, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge169 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item165 R S ↔ item169 R S := by
  first
  | rfl
  | (simp [item165, item169, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge170 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item165 R S ↔ item170 R S := by
  first
  | rfl
  | (simp [item165, item170, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge173 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item167 R S ↔ item173 R S := by
  first
  | rfl
  | (simp [item167, item173, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge177 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item167 R S ↔ item177 R S := by
  first
  | rfl
  | (simp [item167, item177, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge183 (R : Bool → Bool → Bool → Bool → Prop) : item179 R ↔ item183 R := by
  first
  | rfl
  | (simp [item179, item183, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge185 (R : Bool → Bool → Bool → Bool → Prop) : item179 R ↔ item185 R := by
  first
  | rfl
  | (simp [item179, item185, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge186 (R : Bool → Bool → Bool → Bool → Prop) : item179 R ↔ item186 R := by
  first
  | rfl
  | (simp [item179, item186, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge184 (R : Bool → Bool → Bool → Bool → Prop) : item182 R ↔ item184 R := by
  first
  | rfl
  | (simp [item182, item184, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge195 (R : Bool → Bool → Bool → Bool → Prop) : item9 R ↔ item195 R := by
  first
  | rfl
  | (simp [item9, item195, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge197 (R : Bool → Bool → Bool → Bool → Prop) : item9 R ↔ item197 R := by
  first
  | rfl
  | (simp [item9, item197, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge200 (R : Bool → Bool → Bool → Bool → Prop) : item9 R ↔ item200 R := by
  first
  | rfl
  | (simp [item9, item200, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge202 (R : Bool → Bool → Bool → Bool → Prop) : item9 R ↔ item202 R := by
  first
  | rfl
  | (simp [item9, item202, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge212 (R : Bool → Bool → Bool → Bool → Prop) : item9 R ↔ item212 R := by
  first
  | rfl
  | (simp [item9, item212, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge214 (R : Bool → Bool → Bool → Bool → Prop) : item9 R ↔ item214 R := by
  first
  | rfl
  | (simp [item9, item214, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge188 (R : Bool → Bool → Bool → Bool → Prop) : item187 R ↔ item188 R := by
  first
  | rfl
  | (simp [item187, item188, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge190 (R : Bool → Bool → Bool → Bool → Prop) : item187 R ↔ item190 R := by
  first
  | rfl
  | (simp [item187, item190, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge199 (R : Bool → Bool → Bool → Bool → Prop) : item187 R ↔ item199 R := by
  first
  | rfl
  | (simp [item187, item199, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge193 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item193 R := by
  first
  | rfl
  | (simp [item191, item193, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge196 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item196 R := by
  first
  | rfl
  | (simp [item191, item196, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge201 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item201 R := by
  first
  | rfl
  | (simp [item191, item201, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge203 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item203 R := by
  first
  | rfl
  | (simp [item191, item203, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge205 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item205 R := by
  first
  | rfl
  | (simp [item191, item205, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge206 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item206 R := by
  first
  | rfl
  | (simp [item191, item206, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge207 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item207 R := by
  first
  | rfl
  | (simp [item191, item207, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge210 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item210 R := by
  first
  | rfl
  | (simp [item191, item210, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge211 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item211 R := by
  first
  | rfl
  | (simp [item191, item211, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge215 (R : Bool → Bool → Bool → Bool → Prop) : item191 R ↔ item215 R := by
  first
  | rfl
  | (simp [item191, item215, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge209 (R : Bool → Bool → Bool → Bool → Prop) : item208 R ↔ item209 R := by
  first
  | rfl
  | (simp [item208, item209, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge225 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item225 R S := by
  first
  | rfl
  | (simp [item10, item225, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge226 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item226 R S := by
  first
  | rfl
  | (simp [item10, item226, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge228 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item228 R S := by
  first
  | rfl
  | (simp [item10, item228, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge229 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item229 R S := by
  first
  | rfl
  | (simp [item10, item229, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge232 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item232 R S := by
  first
  | rfl
  | (simp [item10, item232, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge235 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item235 R S := by
  first
  | rfl
  | (simp [item10, item235, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge239 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item239 R S := by
  first
  | rfl
  | (simp [item10, item239, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge241 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item241 R S := by
  first
  | rfl
  | (simp [item10, item241, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge242 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item242 R S := by
  first
  | rfl
  | (simp [item10, item242, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge243 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item243 R S := by
  first
  | rfl
  | (simp [item10, item243, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge245 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item245 R S := by
  first
  | rfl
  | (simp [item10, item245, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge248 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item248 R S := by
  first
  | rfl
  | (simp [item10, item248, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge249 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item249 R S := by
  first
  | rfl
  | (simp [item10, item249, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge250 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item250 R S := by
  first
  | rfl
  | (simp [item10, item250, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge218 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item216 R S ↔ item218 R S := by
  first
  | rfl
  | (simp [item216, item218, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge220 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item216 R S ↔ item220 R S := by
  first
  | rfl
  | (simp [item216, item220, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge221 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item216 R S ↔ item221 R S := by
  first
  | rfl
  | (simp [item216, item221, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge222 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item222 R S := by
  first
  | rfl
  | (simp [item219, item222, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge223 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item223 R S := by
  first
  | rfl
  | (simp [item219, item223, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge227 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item227 R S := by
  first
  | rfl
  | (simp [item219, item227, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge230 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item230 R S := by
  first
  | rfl
  | (simp [item219, item230, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge231 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item231 R S := by
  first
  | rfl
  | (simp [item219, item231, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge233 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item233 R S := by
  first
  | rfl
  | (simp [item219, item233, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge234 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item234 R S := by
  first
  | rfl
  | (simp [item219, item234, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge240 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item240 R S := by
  first
  | rfl
  | (simp [item219, item240, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge244 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item219 R S ↔ item244 R S := by
  first
  | rfl
  | (simp [item219, item244, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge237 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item236 R S ↔ item237 R S := by
  first
  | rfl
  | (simp [item236, item237, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge238 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item236 R S ↔ item238 R S := by
  first
  | rfl
  | (simp [item236, item238, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge252 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item252 R S := by
  first
  | rfl
  | (simp [item11, item252, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge257 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item257 R S := by
  first
  | rfl
  | (simp [item11, item257, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge258 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item258 R S := by
  first
  | rfl
  | (simp [item11, item258, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge261 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item261 R S := by
  first
  | rfl
  | (simp [item11, item261, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge264 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item264 R S := by
  first
  | rfl
  | (simp [item11, item264, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge268 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item268 R S := by
  first
  | rfl
  | (simp [item11, item268, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge270 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item270 R S := by
  first
  | rfl
  | (simp [item11, item270, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge271 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item271 R S := by
  first
  | rfl
  | (simp [item11, item271, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge272 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item272 R S := by
  first
  | rfl
  | (simp [item11, item272, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge274 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item11 R S ↔ item274 R S := by
  first
  | rfl
  | (simp [item11, item274, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge254 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item251 R S ↔ item254 R S := by
  first
  | rfl
  | (simp [item251, item254, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge256 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item251 R S ↔ item256 R S := by
  first
  | rfl
  | (simp [item251, item256, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge255 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item255 R S := by
  first
  | rfl
  | (simp [item253, item255, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge262 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item262 R S := by
  first
  | rfl
  | (simp [item253, item262, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge263 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item263 R S := by
  first
  | rfl
  | (simp [item253, item263, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge266 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item266 R S := by
  constructor
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun s p => hc p s⟩
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun p s => hc s p⟩
theorem merge267 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item267 R S := by
  constructor
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun s p => hc p s⟩
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun p s => hc s p⟩
theorem merge269 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item269 R S := by
  first
  | rfl
  | (simp [item253, item269, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge278 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item278 R S := by
  constructor
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun s p => hc p s⟩
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun p s => hc s p⟩
theorem merge279 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item279 R S := by
  constructor
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun s p => hc p s⟩
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun p s => hc s p⟩
theorem merge282 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item253 R S ↔ item282 R S := by
  constructor
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun s p => hc p s⟩
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun p s => hc s p⟩
theorem merge275 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item259 R S ↔ item275 R S := by
  first
  | rfl
  | (simp [item259, item275, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge276 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item259 R S ↔ item276 R S := by
  first
  | rfl
  | (simp [item259, item276, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge277 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item259 R S ↔ item277 R S := by
  first
  | rfl
  | (simp [item259, item277, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge281 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item259 R S ↔ item281 R S := by
  first
  | rfl
  | (simp [item259, item281, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge290 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item13 R ↔ item290 R := by
  first
  | rfl
  | (simp [item13, item290, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge293 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item286 R ↔ item293 R := by
  first
  | rfl
  | (simp [item286, item293, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge294 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item294 R S := by
  first
  | rfl
  | (simp [item15, item294, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge297 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item297 R S := by
  first
  | rfl
  | (simp [item15, item297, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge299 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item299 R S := by
  first
  | rfl
  | (simp [item15, item299, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge303 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item303 R S := by
  first
  | rfl
  | (simp [item15, item303, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge307 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item307 R S := by
  constructor
  · rintro ⟨y,h⟩
    exact ⟨y,fun u q j x s => ⟨h u q j x s, fun r _ => h u r j x s⟩⟩
  · rintro ⟨y,h⟩
    exact ⟨y,fun u q j x s => (h u q j x s).1⟩
theorem merge311 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item311 R S := by
  first
  | rfl
  | (simp [item15, item311, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge313 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item313 R S := by
  first
  | rfl
  | (simp [item15, item313, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge317 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item317 R S := by
  first
  | rfl
  | (simp [item15, item317, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge318 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item318 R S := by
  first
  | rfl
  | (simp [item15, item318, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge319 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item319 R S := by
  first
  | rfl
  | (simp [item15, item319, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge321 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item321 R S := by
  first
  | rfl
  | (simp [item15, item321, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge324 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item324 R S := by
  first
  | rfl
  | (simp [item15, item324, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge329 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item329 R S := by
  first
  | rfl
  | (simp [item15, item329, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge330 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item330 R S := by
  first
  | rfl
  | (simp [item15, item330, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge296 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item296 R S := by
  first
  | rfl
  | (simp [item295, item296, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge304 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item304 R S := by
  first
  | rfl
  | (simp [item295, item304, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge309 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item309 R S := by
  first
  | rfl
  | (simp [item295, item309, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge310 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item310 R S := by
  first
  | rfl
  | (simp [item295, item310, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge312 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item312 R S := by
  first
  | rfl
  | (simp [item295, item312, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge314 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item314 R S := by
  first
  | rfl
  | (simp [item295, item314, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge315 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item315 R S := by
  first
  | rfl
  | (simp [item295, item315, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge316 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item316 R S := by
  first
  | rfl
  | (simp [item295, item316, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge320 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item320 R S := by
  first
  | rfl
  | (simp [item295, item320, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge322 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item322 R S := by
  first
  | rfl
  | (simp [item295, item322, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge323 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item295 R S ↔ item323 R S := by
  first
  | rfl
  | (simp [item295, item323, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge302 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item301 R S ↔ item302 R S := by
  constructor <;> intro h <;>
    exact False.elim ((h (fun _ _ _ _ _ => False) (fun _ => True)
      false false false false false).1 True.intro)
theorem merge306 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item305 R S ↔ item306 R S := by
  first
  | rfl
  | (simp [item305, item306, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge58 (R : Bool → Bool → Bool → Bool → Prop) : item32 R ↔ item58 R := by
  first
  | rfl
  | (simp [item32, item58, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge61 (R : Bool → Bool → Bool → Bool → Prop) : item32 R ↔ item61 R := by
  first
  | rfl
  | (simp [item32, item61, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge132 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item33 R ↔ item132 R := by
  first
  | rfl
  | (simp [item33, item132, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge133 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item33 R ↔ item133 R := by
  first
  | rfl
  | (simp [item33, item133, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge134 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item33 R ↔ item134 R := by
  first
  | rfl
  | (simp [item33, item134, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge136 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item135 R ↔ item136 R := by
  first
  | rfl
  | (simp [item135, item136, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge137 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item135 R ↔ item137 R := by
  first
  | rfl
  | (simp [item135, item137, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge139 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item138 R ↔ item139 R := by
  first
  | rfl
  | (simp [item138, item139, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge140 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item138 R ↔ item140 R := by
  first
  | rfl
  | (simp [item138, item140, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge246 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item34 R S ↔ item246 R S := by
  first
  | rfl
  | (simp [item34, item246, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge247 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item34 R S ↔ item247 R S := by
  first
  | rfl
  | (simp [item34, item247, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge325 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item35 R S ↔ item325 R S := by
  first
  | rfl
  | (simp [item35, item325, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge326 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item35 R S ↔ item326 R S := by
  first
  | rfl
  | (simp [item35, item326, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge327 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item35 R S ↔ item327 R S := by
  first
  | rfl
  | (simp [item35, item327, Bool.forall_bool, Bool.exists_bool, and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)
theorem merge328 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item35 R S ↔ item328 R S := by
  constructor
  · rintro ⟨e,h⟩
    exact ⟨e,fun s p d x b => h p d x b s⟩
  · rintro ⟨e,h⟩
    exact ⟨e,fun p d x b s => h s p d x b⟩
