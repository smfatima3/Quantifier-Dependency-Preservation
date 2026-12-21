import Std

set_option autoImplicit false

set_option linter.unusedVariables false

def item0 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b : Bool, ∀ k : Bool, ∀ h : Bool, ∀ y : Bool, R b k h y)

def item2 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ d : Bool, ∃ z : Bool, ∀ b : Bool, (R c d b z) ∧ S z)

def item4 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ b : Bool, ∀ a : Bool, ∀ k : Bool, ∃ c : Bool, R c v b a k)

def item5 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, ∀ l : Bool, ¬ (R t z c l d))

def item6 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l) ∧ S l)

def item7 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ q : Bool, ∀ m : Bool, S p → (R q d t m p))

def item10 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, (R c k v u) ∧ S u)

def item11 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))

def item15 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y : Bool, ∀ u : Bool, ∀ q : Bool, ∀ j : Bool, ∀ x : Bool, S y → (R u q j x y))

def item35 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ e : Bool, ∀ p : Bool, ∀ d : Bool, ∀ h : Bool, ∀ b : Bool, S e → (R p d h b e))

def item43 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b : Bool) (k h y : Bool), R b k h y)

def item64 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∃ b, (∀ k, ∀ h, ∀ y, R b k h y) ∧ (∀ k₁ k₂, R b k₁ = R b k₂) ∧ (∀ h₁ h₂, R b h₁ = R b h₂) ∧ (∀ y₁ y₂, R b y₁ = R b y₂))

def item65 (R : Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Prop) (b k h y : Bool), R b k h y)

def item72 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (z : Bool → Bool → Bool → Bool), (∀ (c d b : Bool), R c d b (z c d b)) ∧ ∀ (c d b : Bool), S (z c d b))

def item73 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (z : Bool → Bool → Bool → Bool), ∀ (c d b : Bool), R c d b (z c d b) ∧ S (z c d b))

def item80 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (c v b a k : Bool), R c v b a k)

def item94 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v b a k : Bool), ∃ (c : Bool → Bool → Bool → Bool → Bool), ∀ (k : Bool), R (c v b a k) v b a k)

def item98 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ l : Bool, ∀ c : Bool, ∀ z : Bool, ∀ t : Bool, ¬ (R t z c l d))

def item106 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), R t z c l d = false)

def item121 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), ∀ (t z c l : Bool), d ∧ (¬ (R t z c l d)))

def item122 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (d : Bool), (∀ (t z c l : Bool), d = true ∧ ¬ R t z c l d))

def item156 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, (∀ b v e, R b v e u l) ∧ S l)

def item176 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (q d t m : Bool), (S q → R q d t m q))

def item235 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c v : Bool, R c k v u ∧ S u ∧ (∀ k' : Bool, R c k' v u ∧ S u))

def item260 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), S e → ∃ c, R e p j c)

def item301 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (∀ (u' : Bool), S y → R u' q j x y) ∧ (∀ (q' : Bool), S y → R u q' j x y) ∧ (∀ (j' : Bool), S y → R u q j' x y) ∧ ∀ (x' : Bool), S y → R u q j x' y)

def item302 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) (u q j x y : Bool), (S y → R u q j x y) ∧ (S y → y ≠ u) ∧ (S y → y ≠ j) ∧ (S y → y ≠ x))

def item307 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ y, ∀ u q j x, S y → R u q j x y ∧ ∀ q', R u q j x y → R u q' j x y)

def item328 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (e : Bool), (S e) → ∀ (p d h b : Bool), R p d h b e)

theorem checked43 : ¬ (item0 (fun _ _ _ _ => True) ↔ item43 (fun _ _ _ _ => True)) := by

  intro h
  have bad := (h.mp (by simp [item0,Bool.forall_bool,Bool.exists_bool])) (fun _ _ _ _ => False) false false false false
  simp at bad

theorem checked65 : ¬ (item0 (fun _ _ _ _ => True) ↔ item65 (fun _ _ _ _ => True)) := by

  intro h
  have bad := (h.mp (by simp [item0,Bool.forall_bool,Bool.exists_bool])) (fun _ _ _ _ => False) false false false false
  simp at bad

theorem checked80 : ¬ (item4 (fun _ _ _ _ _ => True) ↔ item80 (fun _ _ _ _ _ => True)) := by

  intro h
  have bad := (h.mp (by simp [item4,Bool.forall_bool,Bool.exists_bool])) (fun _ _ _ _ _ => False) false false false false false
  simp at bad

theorem checked176 : ¬ (item7 (fun _ _ _ _ _ => True) (fun _ => True) ↔ item176 (fun _ _ _ _ _ => True) (fun _ => True)) := by

  intro h
  have bad := (h.mp (by simp [item7,Bool.forall_bool,Bool.exists_bool])) (fun _ _ _ _ _ => False) (fun _ => True) false false false false
  simp at bad

theorem checked301 : ¬ (item15 (fun _ _ _ _ _ => True) (fun _ => True) ↔ item301 (fun _ _ _ _ _ => True) (fun _ => True)) := by

  intro h
  have bad := (h.mp (by simp [item15,Bool.forall_bool,Bool.exists_bool])) (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad

theorem checked302 : ¬ (item15 (fun _ _ _ _ _ => True) (fun _ => True) ↔ item302 (fun _ _ _ _ _ => True) (fun _ => True)) := by

  intro h
  have bad := (h.mp (by simp [item15,Bool.forall_bool,Bool.exists_bool])) (fun _ _ _ _ _ => False) (fun _ => True) false false false false false
  simp at bad

theorem checked64 (R : Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item64 R := by
  constructor
  · rintro ⟨b, h⟩
    have he : ∀ k₁ k₂, R b k₁ = R b k₂ := by
      intro a c
      funext i j
      exact propext ⟨fun _ => h c i j, fun _ => h a i j⟩
    exact ⟨b, h, he, he, he⟩
  · rintro ⟨b, h, _⟩
    exact ⟨b,h⟩

theorem checked72 : ¬ (item2 (fun _ _ b z => z = b) (fun _ => True) ↔ item72 (fun _ _ b z => z = b) (fun _ => True)) := by

  intro h
  have bad := h.mpr (by
    refine ⟨fun _ _ b => b, ?_⟩
    simp)
  simp [item2,Bool.exists_bool,Bool.forall_bool] at bad

theorem checked73 : ¬ (item2 (fun _ _ b z => z = b) (fun _ => True) ↔ item73 (fun _ _ b z => z = b) (fun _ => True)) := by

  intro h
  have bad := h.mpr (by
    refine ⟨fun _ _ b => b, ?_⟩
    simp)
  simp [item2,Bool.exists_bool,Bool.forall_bool] at bad

theorem checked94 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item4 R ↔ item94 R := by
  constructor
  · intro h v b a _
    let pick := fun k => Classical.choose (h v b a k)
    exact ⟨fun _ _ _ k => pick k, fun k => Classical.choose_spec (h v b a k)⟩
  · intro h v b a k
    obtain ⟨c, hc⟩ := h v b a k
    exact ⟨c v b a k, hc k⟩

theorem checked98 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item98 R := by
  constructor
  · rintro ⟨d,h⟩
    exact ⟨d, fun l c z t => h t z c l⟩
  · rintro ⟨d,h⟩
    exact ⟨d, fun t z c l => h l c z t⟩

theorem checked106 (R : Bool → Bool → Bool → Bool → Bool → Prop) : item5 R ↔ item106 R := by
  simp [item5,item106]

theorem checked121 : ¬ (item5 (fun _ _ _ _ d => d = true) ↔ item121 (fun _ _ _ _ d => d = true)) := by

  simp [item5,item121,Bool.forall_bool,Bool.exists_bool]

theorem checked122 : ¬ (item5 (fun _ _ _ _ d => d = true) ↔ item122 (fun _ _ _ _ d => d = true)) := by

  simp [item5,item122,Bool.forall_bool,Bool.exists_bool]

theorem checked156 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item6 R S ↔ item156 R S := by
  constructor
  · intro h u
    obtain ⟨l,hl⟩ := h u
    exact ⟨l,fun b v e => (hl b v e).1,(hl false false false).2⟩
  · intro h u
    obtain ⟨l,hl,sl⟩ := h u
    exact ⟨l,fun b v e => ⟨hl b v e,sl⟩⟩

theorem checked235 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item10 R S ↔ item235 R S := by
  constructor
  · rintro ⟨u,h⟩ k
    exact ⟨u, fun c v => ⟨(h c k v).1, (h c k v).2, fun k' => h c k' v⟩⟩
  · intro h
    obtain ⟨u,hu⟩ := h false
    exact ⟨u, fun c k v => (hu c v).2.2 k⟩

theorem checked260 : ¬ (item11 (fun _ _ _ _ => False) (fun b => b = true) ↔ item260 (fun _ _ _ _ => False) (fun b => b = true)) := by

  simp [item11,item260,Bool.forall_bool,Bool.exists_bool]

theorem checked307 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item15 R S ↔ item307 R S := by
  constructor
  · rintro ⟨y,h⟩
    exact ⟨y,fun u q j x hy => ⟨h u q j x hy,fun q' _ => h u q' j x hy⟩⟩
  · rintro ⟨y,h⟩
    exact ⟨y,fun u q j x hy => (h u q j x hy).1⟩

theorem checked328 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item35 R S ↔ item328 R S := by
  constructor
  · rintro ⟨e,h⟩
    exact ⟨e,fun he p d x b => h p d x b he⟩
  · rintro ⟨e,h⟩
    exact ⟨e,fun p d x b he => h he p d x b⟩
