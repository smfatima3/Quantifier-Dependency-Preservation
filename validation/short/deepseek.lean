import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 1500000
namespace V129
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ a : Bool, ∀ l : Bool, ∀ c : Bool, ∃ z : Bool, ∀ r : Bool, ∀ d : Bool, S z → (R r c l d a z))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (a l c : Bool), ∃ (z : Bool), ∀ (r d : Bool), S z → R r c l d a z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V129
namespace V130
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∃ z : Bool, ∀ d : Bool, ∀ m : Bool, ∀ p : Bool, (R m l p k d z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l k : Bool), ∃ (z : Bool), ∀ (d m p : Bool), R m l p k d z → S z)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V130
namespace V131
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ q : Bool, ∃ m : Bool, ∀ k : Bool, ∀ t : Bool, ∀ b : Bool, S m → (R e k t b q m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e q : Bool), ∃ (m : Bool), ∀ (k t b : Bool), S m → R e k t b q m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V131
namespace V132
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ f : Bool, ∃ m : Bool, ∀ e : Bool, ∀ n : Bool, ∀ t : Bool, ¬ (R n p t f e m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p f m e n t : Bool), ∃ (m : Bool), ∀ (e n t : Bool), ¬R n p t f e m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro h x0 x1 y0 y1 y2 y3
    exact h x0 x1
  · intro h x0 x1
    exact h x0 x1 false false false false
end V132
namespace V133
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ g : Bool, ∃ z : Bool, ∀ v : Bool, ∀ b : Bool, ∀ j : Bool, R z j v d g b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d g : Bool), ∃ (z : Bool), ∀ (v b j : Bool), R v b j d g z)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V133
namespace V134
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ z : Bool, ∀ j : Bool, ∀ w : Bool, ∀ v : Bool, ∀ m : Bool, R z j u w v m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool), ∃ (z : Bool), ∀ (j w v m : Bool), R u z j w v m)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V134
namespace V135
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ d : Bool, ∃ w : Bool, ∀ r : Bool, ∀ u : Bool, ∀ p : Bool, (R u r d p k w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k d : Bool), ∃ (w : Bool), ∀ (r u p : Bool), R u r d p k w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V135
namespace V136
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ z : Bool, ∃ f : Bool, ∀ b : Bool, ∀ k : Bool, ∀ j : Bool, (R z t j k b f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t z : Bool), ∃ (f : Bool), ∀ (b k j : Bool), R t z b k j f ∧ S f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h z t
    obtain ⟨w, hw⟩ := h t z
    exact ⟨w, fun j k b => hw b k j⟩
  · intro h t z
    obtain ⟨w, hw⟩ := h z t
    exact ⟨w, fun b k j => hw j k b⟩
end V136
namespace V137
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ z : Bool, ∀ a : Bool, ∃ e : Bool, ∀ f : Bool, ∀ y : Bool, S e → (R q f a y z e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q z a e : Bool) (f y : Bool), S e → R q f a y z e)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V137
namespace V138
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ c : Bool, ∀ b : Bool, ∀ r : Bool, ∀ m : Bool, ∀ h : Bool, R c b h u r m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool), ∃ (c : Bool), ∀ (b : Bool), ∀ (r : Bool), ∀ (m : Bool), ∀ (h : Bool), R u c b r m h)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V138
namespace V140
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ b : Bool, ∃ j : Bool, ∀ n : Bool, ∀ w : Bool, ∀ p : Bool, (R n w p x b j) ∧ S j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x : Bool) (b : Bool), ∃ (j : Bool), ∀ (n : Bool) (w : Bool) (p : Bool), R n w p x b j ∧ S j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V140
namespace V141
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ y : Bool, ∃ f : Bool, ∀ t : Bool, ∀ r : Bool, ∀ b : Bool, ¬ (R b v y t r f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (v y : Bool), ∃ (f : Bool), ∀ (t r b : Bool), ¬R b v y t r f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V141
namespace V142
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ k : Bool, ∃ a : Bool, ∀ r : Bool, ∀ q : Bool, ∀ n : Bool, S a → (R u q k r n a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u k : Bool), ∃ (a : Bool), ∀ (r q n : Bool), S a → R u q k r n a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V142
namespace V143
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ p : Bool, ∀ l : Bool, ∀ d : Bool, ∀ k : Bool, ∃ a : Bool, R a l p d x k)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x p l d k : Bool), ∃ a, R a l p d x k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V143
namespace V144
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ t : Bool, ∃ z : Bool, ∀ j : Bool, ∀ r : Bool, ∀ h : Bool, R z u h j r t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u t : Bool), ∃ (z : Bool), ∀ (j r h : Bool), R u t j r h z)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V144
namespace V145
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ q : Bool, ∀ p : Bool, ∃ c : Bool, ∀ g : Bool, ∀ l : Bool, ∀ k : Bool, ¬ (R q l k p g c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (q p : Bool), ∃ (c : Bool), ∀ (g l k : Bool), ¬R q p c g l k)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V145
namespace V146
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ q : Bool, ∀ l : Bool, ∃ a : Bool, ∀ p : Bool, ∀ x : Bool, S a → (R q l x d p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d q l a : Bool), S a → ∃ (a : Bool), ∀ (p x : Bool), R q l x d p a)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V146
namespace V147
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ g : Bool, ∀ f : Bool, ∃ x : Bool, ∀ e : Bool, ∀ a : Bool, ¬ (R g e k a f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k g f a : Bool), ∃ (x : Bool), ∀ (e a : Bool), ¬R g e k a f x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro h x0 x1 x2 y0
    exact h x0 x1 x2
  · intro h x0 x1 x2
    exact h x0 x1 x2 false
end V147
namespace V148
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ v : Bool, ∀ m : Bool, ∀ k : Bool, ∀ j : Bool, ∀ x : Bool, S v → (R j k m g x v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (v : Bool), ∀ (m k j x : Bool), S v → R j k m g x v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V148
namespace V149
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ c : Bool, ∃ e : Bool, ∀ w : Bool, ∀ p : Bool, ∀ f : Bool, R e b f w c p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b c : Bool, ∃ e : Bool, ∀ w p f : Bool, R b c e w p f)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V149
namespace V150
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ f : Bool, ∃ b : Bool, ∀ j : Bool, ∀ r : Bool, ∀ c : Bool, (R z r j c f b) ∧ S b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z f : Bool), ∃ (b : Bool), ∀ (j r c : Bool), R z r j c f b ∧ S b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V150
namespace V151
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ h : Bool, ∀ t : Bool, ∀ j : Bool, ∃ v : Bool, ∀ e : Bool, ∀ z : Bool, S v → (R j z e h t v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (h t j e : Bool), ∃ (v : Bool), ∀ (e z : Bool), S v → R j z e h t v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h x0 x1 x2 y0
    exact h x0 x1 x2
  · intro h x0 x1 x2
    exact h x0 x1 x2 false
end V151
namespace V153
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ v : Bool, ∀ n : Bool, ∃ p : Bool, ∀ k : Bool, ∀ h : Bool, ¬ (R k x n h v p))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x v n : Bool), ∃ (p : Bool), ∀ (k h : Bool), ¬R k x n h v p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V153
namespace V154
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∃ f : Bool, ∀ r : Bool, ∀ a : Bool, ∀ b : Bool, (R b k r a l f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l k : Bool), ∃ (f : Bool), ∀ (r a b : Bool), R l k f r a b ∧ S f)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False)) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False)) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V154
namespace V155
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ l : Bool, ∀ y : Bool, ∃ r : Bool, ∀ k : Bool, ∀ d : Bool, (R d y u k l r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u l y r k d : Bool), R d y u k l r → S r)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V155
namespace V156
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ d : Bool, ∃ a : Bool, ∀ h : Bool, ∀ l : Bool, ∀ n : Bool, S a → (R d l n t h a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t d a h l n : Bool), S a → R d l n t h a)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V156
namespace V157
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∀ r : Bool, ∀ n : Bool, ∃ f : Bool, ∀ u : Bool, ∀ j : Bool, (R j u r n p f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (p r n f : Bool) (u j : Bool), R j u r n p f → S f → ∃ (f : Bool), R j u r n p f ∧ S f)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V157
namespace V158
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ v : Bool, ∀ g : Bool, ∀ p : Bool, ∃ x : Bool, ∀ f : Bool, ∀ j : Bool, S x → (R v j p g f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (v g p x : Bool), ∃ (x : Bool), ∀ (f j : Bool), S x → R v j p g f x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h x0 x1 x2 y0
    exact h x0 x1 x2
  · intro h x0 x1 x2
    exact h x0 x1 x2 false
end V158
namespace V159
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ r : Bool, ∀ p : Bool, ∃ j : Bool, ∀ l : Bool, ∀ b : Bool, R j r n l b p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n r p j : Bool), ∃ (l : Bool), ∀ (b : Bool), R n r p j l b)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V159
namespace V160
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ a : Bool, ∀ t : Bool, ∀ c : Bool, ∃ n : Bool, ∀ m : Bool, (R c k a m t n) ∧ S n)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k a t c : Bool), ∃ (n : Bool), (∀ (m : Bool), R c k a m t n) ∧ S n)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1 a2 a3
    obtain ⟨w, hw⟩ := h a0 a1 a2 a3
    exact ⟨w, fun b0 => (hw b0).1, (hw false).2⟩
  · intro h a0 a1 a2 a3
    obtain ⟨w, hw, hs⟩ := h a0 a1 a2 a3
    exact ⟨w, fun b0 => ⟨hw b0, hs⟩⟩
end V160
namespace V161
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ y : Bool, ∃ r : Bool, ∀ z : Bool, ∀ v : Bool, ∀ w : Bool, R r p y v w z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p y : Bool), ∃ (r : Bool), ∀ (z v w : Bool), R p y r z v w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x2 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x2 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V161
namespace V162
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ p : Bool, ∃ t : Bool, ∀ m : Bool, ∀ h : Bool, ∀ e : Bool, R t e y p m h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (y p t m h e : Bool), ∃ (t : Bool), ∀ (m h e y : Bool), R y p t m h e)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x2 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x2 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V162
namespace V163
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ b : Bool, ∃ r : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, R r z p c b t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p b r t z c : Bool), ∃ (r : Bool), ∀ (t z c : Bool), R r z p c b t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro h x0 x1 y0 y1 y2 y3
    exact h x0 x1
  · intro h x0 x1
    exact h x0 x1 false false false false
end V163
namespace V164
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∃ r : Bool, ∀ m : Bool, ∀ l : Bool, ∀ g : Bool, ∀ z : Bool, ¬ (R g z x m l r))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∃ r : Bool, ∀ m l g z : Bool, ¬ R g z x m l r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V164
namespace V165
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ a : Bool, ∃ w : Bool, ∀ c : Bool, ∀ n : Bool, ∀ x : Bool, (R n a l c x w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l a : Bool), ∃ (w : Bool), (∀ (c n x : Bool), R n a l c x w) ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1
    obtain ⟨w, hw⟩ := h a0 a1
    exact ⟨w, fun b0 b1 b2 => (hw b0 b1 b2).1, (hw false false false).2⟩
  · intro h a0 a1
    obtain ⟨w, hw, hs⟩ := h a0 a1
    exact ⟨w, fun b0 b1 b2 => ⟨hw b0 b1 b2, hs⟩⟩
end V165
namespace V166
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ t : Bool, ∃ j : Bool, ∀ h : Bool, ∀ c : Bool, ∀ z : Bool, ¬ (R z c t h y j))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (y t : Bool), ∃ (j : Bool), ∀ (h c z : Bool), ¬R z c t h y j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V166
namespace V167
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ z : Bool, ∀ q : Bool, ∃ k : Bool, ∀ t : Bool, ∀ w : Bool, (R z q y t w k) ∧ S k)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y z q : Bool, ∃ k : Bool, (∀ t w : Bool, R z q y t w k) ∧ S k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1 a2
    obtain ⟨w, hw⟩ := h a0 a1 a2
    exact ⟨w, fun b0 b1 => (hw b0 b1).1, (hw false false).2⟩
  · intro h a0 a1 a2
    obtain ⟨w, hw, hs⟩ := h a0 a1 a2
    exact ⟨w, fun b0 b1 => ⟨hw b0 b1, hs⟩⟩
end V167
namespace V168
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ b : Bool, ∃ m : Bool, ∀ w : Bool, ∀ p : Bool, ∀ z : Bool, R m e p b w z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b m w p z : Bool), ∃ (m : Bool), ∀ (e b w p z : Bool), R e b m w p z)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V168
namespace V169
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ e : Bool, ∀ l : Bool, ∀ m : Bool, ∀ a : Bool, ∀ q : Bool, S e → (R g l q m a e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (e : Bool), ∀ (l m a q : Bool), S e → R g l q m a e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V169
namespace V170
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ m : Bool, ∀ k : Bool, ∃ w : Bool, ∀ v : Bool, ∀ h : Bool, S w → (R v m q k h w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q m k w : Bool), (∃ (w : Bool), ∀ (v h w : Bool), S w → R v m q k h w) → R q m q k m w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V170
namespace V172
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ k : Bool, ∃ v : Bool, ∀ t : Bool, ∀ j : Bool, ∀ d : Bool, ¬ (R k d x t j v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x k v t j d : Bool), R k d x t j v → ¬R k d x t j v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V172
namespace V173
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ r : Bool, ∀ l : Bool, ∃ e : Bool, ∀ c : Bool, ∀ a : Bool, ¬ (R a m c r l e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m r l c a : Bool), ∃ (e : Bool), ∀ (e' : Bool), ¬R a m c r l e)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else False) else False) else (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False)) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else False) else False) else (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False)) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V173
namespace V174
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ u : Bool, ∀ m : Bool, ∃ g : Bool, ∀ l : Bool, ∀ t : Bool, R g u l c m t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c u m : Bool), ∃ (g : Bool), ∀ (l t : Bool), R g u l c m t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V174
namespace V175
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ r : Bool, ∀ p : Bool, ∀ v : Bool, ∃ t : Bool, ∀ f : Bool, ∀ q : Bool, (R v r q p f t) ∧ S t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (r p v : Bool), ∃ (t : Bool), ∀ (f q : Bool), R v r q p f t ∧ S t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V175
namespace V176
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ a : Bool, ∀ f : Bool, ∀ b : Bool, ∃ l : Bool, ∀ x : Bool, R l x a b f g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g a f b : Bool), ∃ (l : Bool), ∀ (x : Bool), R l x a b f g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V176
namespace V177
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ f : Bool, ∀ j : Bool, ∀ x : Bool, ∃ t : Bool, ∀ y : Bool, ∀ n : Bool, S t → (R n j y x f t))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (f j x : Bool), ∃ (t : Bool), ∀ (y n : Bool), S t → R n j y x f t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V177
namespace V178
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ h : Bool, ∀ z : Bool, ∀ k : Bool, ∃ b : Bool, ∀ p : Bool, (R p y z k h b) ∧ S b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y h z k : Bool, ∃ b : Bool, ∀ p : Bool, R p y z k h b ∧ S b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V178
namespace V179
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∀ l : Bool, ∀ f : Bool, ∀ w : Bool, ∃ x : Bool, ∀ p : Bool, ¬ (R l r p w f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∀ l : Bool, ∀ f : Bool, ∀ w : Bool, ∃ x : Bool, ∀ p : Bool, ¬ (R l r p w f x))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V179
namespace V180
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ q : Bool, ∃ n : Bool, ∀ a : Bool, ∀ y : Bool, ¬ (R y q v b a n))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b v q a y : Bool), ∃ (n : Bool), ∀ (a y : Bool), ¬R y q v b a n)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro h x0 x1 x2 y0 y1
    exact h x0 x1 x2
  · intro h x0 x1 x2
    exact h x0 x1 x2 false false
end V180
namespace V181
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ z : Bool, ∃ c : Bool, ∀ l : Bool, ∀ p : Bool, ∀ m : Bool, S c → (R p z l g m c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g z : Bool), ∃ (c : Bool), ∀ (l p m : Bool), S c → R p z l g m c)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V181
namespace V182
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ h : Bool, ∀ a : Bool, ∃ v : Bool, ∀ e : Bool, ∀ g : Bool, ∀ q : Bool, S v → (R g h a e q v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (h a v : Bool), S v → ∃ (e : Bool), ∀ (g q : Bool), R g h a e q v → S v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V182
namespace V183
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ p : Bool, ∀ r : Bool, ∀ a : Bool, ∀ c : Bool, ∀ d : Bool, ¬ (R u c d r a p))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool), ∃ (p : Bool), ∀ (r : Bool), ∀ (a : Bool), ∀ (c : Bool), ∀ (d : Bool), ¬R u c d r a p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V183
namespace V184
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ p : Bool, ∃ v : Bool, ∀ h : Bool, ∀ u : Bool, ∀ q : Bool, S v → (R p g u h q v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g p : Bool), ∃ (v : Bool), ∀ (h u q : Bool), S v → R p g u h q v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V184
namespace V185
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∀ t : Bool, ∀ p : Bool, ∃ w : Bool, ∀ d : Bool, ∀ c : Bool, (R p d t c n w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n t p d c : Bool), ∃ (w : Bool), R p d t c n w ∧ S w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V185
namespace V186
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ l : Bool, ∀ c : Bool, ∀ y : Bool, ∃ m : Bool, ∀ u : Bool, S m → (R c u l k y m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k l c y : Bool), ∃ (m : Bool), ∀ (u : Bool), S m → R c u l k y m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V186
namespace V187
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ w : Bool, ∀ d : Bool, ∀ m : Bool, ∃ c : Bool, ∀ l : Bool, ∀ h : Bool, ¬ (R m w d l h c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (w d m l h c : Bool), R m w d l h c → ¬R m w d l h c)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V187
namespace V188
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ a : Bool, ∀ v : Bool, ∃ f : Bool, ∀ e : Bool, ∀ g : Bool, ∀ k : Bool, ¬ (R k g v a e f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (a v : Bool), ∃ (f : Bool), ∀ (e g k : Bool), ¬R a v f e g k)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then True else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then True else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V188
namespace V189
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ w : Bool, ∃ g : Bool, ∀ n : Bool, ∀ k : Bool, ∀ m : Bool, ∀ c : Bool, S g → (R k n c m w g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (w : Bool), ∃ (g : Bool), ∀ (n k m c : Bool), S g → R k n c m w g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V189
namespace V190
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ j : Bool, ∀ z : Bool, ∀ g : Bool, ∀ x : Bool, ∃ e : Bool, (R j b x g z e) ∧ S e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (b j z g x e : Bool), R j b x g z e ∧ S e → ∃ (e : Bool), R j b x g z e ∧ S e)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V190
namespace V191
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ h : Bool, ∀ m : Bool, ∀ p : Bool, ∃ q : Bool, ∀ f : Bool, ¬ (R f p d m h q))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d h m p : Bool), ∃ (q : Bool), ∀ (f : Bool), ¬R f p d m h q)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V191
namespace V192
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ t : Bool, ∃ f : Bool, ∀ v : Bool, ∀ y : Bool, ∀ w : Bool, ¬ (R w c v y t f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c t : Bool), ∃ (f : Bool), ∀ (v y w : Bool), ¬R w c v y t f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V192
namespace V193
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ v : Bool, ∀ q : Bool, ∀ p : Bool, ∀ d : Bool, ∃ u : Bool, ∀ b : Bool, (R v p b d q u) ∧ S u)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (v q p d b u : Bool), R v p b d q u ∧ S u → ∃ (u' : Bool), R v p b d q u' ∧ S u')
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V193
namespace V194
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ h : Bool, ∃ e : Bool, ∀ w : Bool, ∀ z : Bool, ∀ l : Bool, S e → (R w z c l h e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c h : Bool), ∃ (e : Bool), ∀ (w z l : Bool), S e → R w z c l h e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V194
namespace V196
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ m : Bool, ∀ u : Bool, ∃ j : Bool, ∀ x : Bool, ∀ h : Bool, ∀ a : Bool, (R m x u h a j) ∧ S j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (m u : Bool), ∃ (j : Bool), (∀ (x h a : Bool), R m x u h a j) ∧ S j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1
    obtain ⟨w, hw⟩ := h a0 a1
    exact ⟨w, fun b0 b1 b2 => (hw b0 b1 b2).1, (hw false false false).2⟩
  · intro h a0 a1
    obtain ⟨w, hw, hs⟩ := h a0 a1
    exact ⟨w, fun b0 b1 b2 => ⟨hw b0 b1 b2, hs⟩⟩
end V196
namespace V198
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ e : Bool, ∀ k : Bool, ∀ c : Bool, ∀ u : Bool, ∃ m : Bool, S m → (R c e k u x m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x e k c u m : Bool), S m → R c e k u x m)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V198
namespace V199
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ b : Bool, ∀ x : Bool, ∃ r : Bool, ∀ w : Bool, ∀ k : Bool, (R k y w b x r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y b x r w k : Bool), R k y w b x r → S r → ∃ (r : Bool), R k y w b x r ∧ S r)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V199
namespace V200
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ v : Bool, ∀ w : Bool, ∃ m : Bool, ∀ x : Bool, ∀ n : Bool, ¬ (R e n w v x m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e v w : Bool), ∃ (m : Bool), ∀ (x n : Bool), ¬R e n w v x m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V200
namespace V201
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ b : Bool, ∀ m : Bool, ∀ x : Bool, ∃ n : Bool, ∀ y : Bool, R n x y m b p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p b m x : Bool), ∃ (n : Bool), ∀ (y : Bool), R n x y m b p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V201
namespace V202
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ p : Bool, ∀ r : Bool, ∃ v : Bool, ∀ q : Bool, ∀ t : Bool, S v → (R t q u r p v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u p r : Bool), ∃ (v : Bool), ∀ (q t : Bool), S v → R t q u r p v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V202
namespace V203
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ x : Bool, ∀ m : Bool, ∃ y : Bool, ∀ p : Bool, ∀ q : Bool, (R z p x m q y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z x m : Bool), ∃ (y : Bool), (∀ (p q : Bool), R z p x m q y) ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1 a2
    obtain ⟨w, hw⟩ := h a0 a1 a2
    exact ⟨w, fun b0 b1 => (hw b0 b1).1, (hw false false).2⟩
  · intro h a0 a1 a2
    obtain ⟨w, hw, hs⟩ := h a0 a1 a2
    exact ⟨w, fun b0 b1 => ⟨hw b0 b1, hs⟩⟩
end V203
namespace V204
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ r : Bool, ∀ t : Bool, ∀ j : Bool, ∀ y : Bool, ∀ w : Bool, (R g y w j t r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (r : Bool), (∀ (t : Bool), ∀ (j : Bool), ∀ (y : Bool), ∀ (w : Bool), R g y w j t r → S r))
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V204
namespace V205
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∃ d : Bool, ∀ e : Bool, ∀ w : Bool, ∀ h : Bool, ∀ y : Bool, S d → (R y t h w e d))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t : Bool), ∃ (d : Bool), ∀ (e w h y : Bool), S d → R y t h w e d)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V205
namespace V207
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ b : Bool, ∀ n : Bool, ∃ t : Bool, ∀ u : Bool, ∀ x : Bool, (R n b x u d t) ∧ S t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d b n x : Bool), ∃ (t : Bool), (∀ (u : Bool), R n b x u d t) ∧ S t)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V207
namespace V208
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ j : Bool, ∀ a : Bool, ∃ f : Bool, ∀ e : Bool, ∀ k : Bool, ∀ z : Bool, R f k z a e j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (j a e : Bool), ∃ (f : Bool), ∀ (k z : Bool), R f k z a e j)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else True) else True) else (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False))) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else True) else True) else (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False)))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V208
namespace V209
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ q : Bool, ∀ w : Bool, ∃ p : Bool, ∀ m : Bool, ∀ k : Bool, ∀ z : Bool, R p k m z q w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (q w : Bool), ∃ (p : Bool), ∀ (m k z : Bool), R q w p m k z)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V209
namespace V210
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ b : Bool, ∀ n : Bool, ∀ a : Bool, ∃ g : Bool, ∀ l : Bool, (R a l n y b g) ∧ S g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y b n a g : Bool), (∀ (l : Bool), R a l n y b g) → ∃ (g : Bool), S g)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V210
namespace V211
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ k : Bool, ∃ q : Bool, ∀ p : Bool, ∀ v : Bool, ∀ f : Bool, R q f k v p b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k q p v f : Bool), R q f k v p b → ∃ (q : Bool), ∀ (p v f : Bool), R q f k v p b)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V211
namespace V212
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ l : Bool, ∀ e : Bool, ∀ h : Bool, ∃ a : Bool, ∀ n : Bool, R a e l d h n)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d l e h n a : Bool), R d l e h n a → ∀ (n : Bool), R d l e h n a)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V212
namespace V213
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ n : Bool, ∀ v : Bool, ∀ q : Bool, ∀ x : Bool, ∀ e : Bool, ∀ c : Bool, R n c e v x q)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ n : Bool, ∀ (v q x e c : Bool), R n c e v x q)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V213
namespace V214
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∃ l : Bool, ∀ q : Bool, ∀ n : Bool, ∀ y : Bool, ∀ t : Bool, R l n t y q g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g : Bool), ∃ (l : Bool), ∀ (q n y t : Bool), R g l q n y t)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V214
namespace V215
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ c : Bool, ∃ t : Bool, ∀ a : Bool, ∀ w : Bool, ∀ v : Bool, S t → (R a z v w c t))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z c : Bool), ∃ (t : Bool), ∀ (a w v : Bool), S t → R a z v w c t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V215
namespace V216
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ q : Bool, ∀ p : Bool, ∀ h : Bool, ∃ a : Bool, ∀ m : Bool, S a → (R q y h m p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y q p h : Bool), ∃ (a : Bool), ∀ (m : Bool), S a → R q y h m p a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V216
namespace V217
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∃ y : Bool, ∀ m : Bool, ∀ k : Bool, ∀ z : Bool, ∀ v : Bool, (R k v m n z y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n : Bool), ∃ (y : Bool), ∀ (m k z v : Bool), R k v m n z y → S y)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V217
namespace V219
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∃ h : Bool, ∀ z : Bool, ∀ a : Bool, ∀ m : Bool, ∀ f : Bool, ¬ (R z m a r f h))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∃ h : Bool, ∀ z : Bool, ∀ a : Bool, ∀ m : Bool, ∀ f : Bool, ¬ (R z m a r f h))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V219
namespace V220
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∀ w : Bool, ∀ f : Bool, ∃ q : Bool, ∀ z : Bool, ∀ u : Bool, R q f w h u z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∀ w : Bool, ∀ f : Bool, ∃ q : Bool, ∀ z : Bool, ∀ u : Bool, R q f w h u z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V220
namespace V222
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∀ l : Bool, ∀ j : Bool, ∀ e : Bool, ∃ k : Bool, ∀ f : Bool, R k j l e f z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z l j e f : Bool), ∃ (k : Bool), ∀ (f : Bool), R z l j e f k)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V222
namespace V223
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ j : Bool, ∀ t : Bool, ∀ k : Bool, ∃ g : Bool, ∀ c : Bool, R g k n c t j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n j t k : Bool), ∃ g, ∀ c, R g k n c t j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V223
namespace V224
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, ∀ h : Bool, ¬ (R k h v c g u))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g k : Bool), ∃ (u : Bool), ∀ (c v h : Bool), ¬R k h v c g u)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V224
namespace V225
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ g : Bool, ∀ a : Bool, ∃ k : Bool, ∀ r : Bool, ∀ c : Bool, S k → (R g a x r c k))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x g a k : Bool) (r c : Bool), S k → R g a x r c k)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V225
namespace V226
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ t : Bool, ∀ m : Bool, ∃ k : Bool, ∀ n : Bool, ∀ j : Bool, R k n m x t j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x t m : Bool), ∃ (k : Bool), ∀ (n j : Bool), R x t m n j k)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V226
namespace V227
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ y : Bool, ∀ p : Bool, ∃ m : Bool, ∀ z : Bool, ∀ f : Bool, ¬ (R y z f p k m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k y p m : Bool), ∃ (m : Bool), ∀ (z f : Bool), ¬R y z f p k m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro h x0 x1 x2 y0
    exact h x0 x1 x2
  · intro h x0 x1 x2
    exact h x0 x1 x2 false
end V227
namespace V228
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∃ w : Bool, ∀ h : Bool, ∀ x : Bool, ∀ n : Bool, ∀ v : Bool, ¬ (R v d n x h w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d : Bool), ∃ (w : Bool), ∀ (h x n v : Bool), ¬R v d n x h w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V228
namespace V229
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ x : Bool, ∃ p : Bool, ∀ j : Bool, ∀ l : Bool, ∀ w : Bool, (R w j x c l p) ∧ S p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c x : Bool), ∃ (p : Bool), ∀ (j l w : Bool), R c x j l w p ∧ S p)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x2 = true then (if x3 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x2 = true then (if x3 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V229
namespace V230
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ t : Bool, ∃ m : Bool, ∀ r : Bool, ∀ x : Bool, ∀ w : Bool, ¬ (R x w r g t m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g t : Bool), ∃ (m : Bool), ∀ (r x w : Bool), ¬R x w r g t m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V230
namespace V231
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∀ d : Bool, ∀ m : Bool, ∃ x : Bool, ∀ v : Bool, ∀ j : Bool, R x v j m r d)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (r d m : Bool), ∃ (x : Bool), ∀ (v j : Bool), R x v j m r d)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V231
namespace V233
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∀ h : Bool, ∀ r : Bool, ∀ n : Bool, ∃ g : Bool, ¬ (R n l k h r g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∀ h : Bool, ∀ r : Bool, ∀ n : Bool, ∃ g : Bool, ¬ (R n l k h r g))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V233
namespace V234
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ k : Bool, ∀ a : Bool, ∀ d : Bool, ∃ y : Bool, ∀ u : Bool, (R a k x d u y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x k a d : Bool), ∃ (y : Bool), (∀ (u : Bool), R a k x d u y) ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1 a2 a3
    obtain ⟨w, hw⟩ := h a0 a1 a2 a3
    exact ⟨w, fun b0 => (hw b0).1, (hw false).2⟩
  · intro h a0 a1 a2 a3
    obtain ⟨w, hw, hs⟩ := h a0 a1 a2 a3
    exact ⟨w, fun b0 => ⟨hw b0, hs⟩⟩
end V234
namespace V235
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ y : Bool, ∀ q : Bool, ∃ g : Bool, ∀ h : Bool, ∀ d : Bool, R g l y d q h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l y q : Bool), ∃ (g : Bool), ∀ (h d : Bool), R l y q g h d)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V235
namespace V237
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ t : Bool, ∀ q : Bool, ∀ v : Bool, ∀ n : Bool, ∀ y : Bool, S u → (R n q t y v u))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ t q v n y, S u → R n q t y v u)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V237
namespace V238
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ z : Bool, ∀ d : Bool, ∀ u : Bool, ∀ a : Bool, ∀ t : Bool, (R t d a u p z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (p : Bool), ∃ (z : Bool), (∀ (d u a t : Bool), R t d a u p z → S z))
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V238
namespace V239
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ h : Bool, ∀ z : Bool, ∀ u : Bool, ∀ e : Bool, ∀ m : Bool, ∀ f : Bool, (R e m z u f h) ∧ S h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ h : Bool, ∀ z u e m f, R e m z u f h → S h)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V239
namespace V240
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∀ g : Bool, ∃ x : Bool, ∀ m : Bool, ∀ r : Bool, ∀ j : Bool, ¬ (R h g r m j x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h g : Bool), ∃ (x : Bool), ∀ (m r j : Bool), ¬R h g x m r j)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V240
namespace V242
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∃ z : Bool, ∀ t : Bool, ∀ m : Bool, ∀ q : Bool, ∀ p : Bool, (R t q l m p z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool), ∃ (z : Bool), ∀ (t q m p : Bool), R t q l m p z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h l
    obtain ⟨w, hw⟩ := h l
    exact ⟨w, fun t q m p => hw t m q p⟩
  · intro h l
    obtain ⟨w, hw⟩ := h l
    exact ⟨w, fun t m q p => hw t q m p⟩
end V242
namespace V243
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∀ g : Bool, ∃ m : Bool, ∀ b : Bool, ∀ k : Bool, (R b e j g k m) ∧ S m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j g m b k : Bool), R b e j g k m → S m → ∃ (m : Bool), R b e j g k m ∧ S m)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V243
namespace V244
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ h : Bool, ∀ l : Bool, ∃ y : Bool, ∀ x : Bool, ∀ w : Bool, R y h x w m l)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m h l : Bool), ∃ (y : Bool), ∀ (x w : Bool), R y h x w m l)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V244
namespace V246
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ g : Bool, ∀ p : Bool, ∃ w : Bool, ∀ a : Bool, ∀ b : Bool, (R p a b l g w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l g p w : Bool), R p true true l g w ∧ S w → ∃ w, R p true true l g w ∧ S w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V246
namespace V247
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ d : Bool, ∀ h : Bool, ∀ b : Bool, ∃ e : Bool, ∀ u : Bool, S e → (R u h x d b e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x d h b u : Bool) (S : Bool → Prop) (e : Bool), S e → R u h x d b e)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
  exact ⟨fun _ => True, fun _ => trivial⟩
end V247
namespace V248
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ h : Bool, ∀ n : Bool, ∀ r : Bool, ∃ f : Bool, ∀ u : Bool, S f → (R n r u t h f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t h n r : Bool), ∃ (f : Bool), ∀ (u : Bool), S f → R n r u t h f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V248
namespace V249
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ m : Bool, ∀ l : Bool, ∃ w : Bool, ∀ k : Bool, ∀ f : Bool, ∀ b : Bool, S w → (R f b m l k w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (m l : Bool), ∃ (w : Bool), ∀ (k f b : Bool), S w → R f b m l k w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V249
namespace V250
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ a : Bool, ∀ y : Bool, ∃ u : Bool, ∀ z : Bool, ∀ g : Bool, R u z y g d a)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d a y : Bool), ∃ (u : Bool), ∀ (z g : Bool), R d a y u z g)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V250
namespace V251
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ w : Bool, ∀ x : Bool, ∀ a : Bool, ∀ h : Bool, ∀ f : Bool, S w → (R x h g f a w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (w : Bool), ∀ (x a h f : Bool), S w → R x h g f a w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V251
namespace V252
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ a : Bool, ∀ f : Bool, ∃ u : Bool, ∀ j : Bool, ∀ y : Bool, R u a j k y f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k a f : Bool), ∃ (u : Bool), ∀ (j y : Bool), R k a f u j y)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x3 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x3 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V252
namespace V253
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∃ e : Bool, ∀ k : Bool, ∀ p : Bool, ∀ a : Bool, ∀ v : Bool, R e g k a p v)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g : Bool), ∃ (e : Bool), ∀ (k p a v : Bool), R g e k p a v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V253
namespace V254
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ y : Bool, ∀ k : Bool, ∃ h : Bool, ∀ g : Bool, ∀ m : Bool, S h → (R k y m g x h))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x y k : Bool) (h : Bool), ∃ (g m : Bool), S h → R k y m g x h)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V254
namespace V255
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∀ z : Bool, ∃ c : Bool, ∀ k : Bool, ∀ l : Bool, ∀ b : Bool, S c → (R k l b n z c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n z c : Bool), S c → ∃ (c : Bool), ∀ (k l b : Bool), S c → R k l b n z c)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h n z c _
    exact h n z
  · intro h n z
    by_cases hs : S true
    · exact h n z true hs
    · exact ⟨true, fun _ _ _ hS => False.elim (hs hS)⟩
end V255
