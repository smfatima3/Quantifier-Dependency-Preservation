import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 1500000
namespace V2
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∃ z : Bool, ∀ d : Bool, ∀ m : Bool, ∀ p : Bool, (R m l p k d z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool) (k : Bool), ∃ (z : Bool), ∀ (d : Bool) (m : Bool) (p : Bool), R m l p k d z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V2
namespace V3
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ q : Bool, ∃ m : Bool, ∀ k : Bool, ∀ t : Bool, ∀ b : Bool, S m → (R e k t b q m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e q : Bool), ∃ (m : Bool), ∀ (k t b : Bool), S m → R e k t b q m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V3
namespace V4
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ f : Bool, ∃ m : Bool, ∀ e : Bool, ∀ n : Bool, ∀ t : Bool, ¬ (R n p t f e m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p f : Bool), ∃ (m : Bool), ∀ (e n t : Bool), ¬ R n p t f e m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V4
namespace V5
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ g : Bool, ∃ z : Bool, ∀ v : Bool, ∀ b : Bool, ∀ j : Bool, R z j v d g b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d g : Bool), ∃ (z : Bool), ∀ (v b j : Bool), R z j v d g b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V5
namespace V6
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ z : Bool, ∀ j : Bool, ∀ w : Bool, ∀ v : Bool, ∀ m : Bool, R z j u w v m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool), ∃ (z : Bool), ∀ (j : Bool), ∀ (w : Bool), ∀ (v : Bool), ∀ (m : Bool), R z j u w v m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V6
namespace V7
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ d : Bool, ∃ w : Bool, ∀ r : Bool, ∀ u : Bool, ∀ p : Bool, (R u r d p k w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool) (d : Bool), ∃ (w : Bool), ∀ (r : Bool) (u : Bool) (p : Bool), R u r d p k w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V7
namespace V8
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ z : Bool, ∃ f : Bool, ∀ b : Bool, ∀ k : Bool, ∀ j : Bool, (R z t j k b f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t z : Bool), ∃ (f : Bool), ∀ (b k j : Bool), R z t j k b f ∧ S f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V8
namespace V9
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ z : Bool, ∀ a : Bool, ∃ e : Bool, ∀ f : Bool, ∀ y : Bool, S e → (R q f a y z e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q : Bool) (z : Bool) (a : Bool), ∃ (e : Bool), ∀ (f : Bool) (y : Bool), S e → R q f a y z e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V9
namespace V10
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ c : Bool, ∀ b : Bool, ∀ r : Bool, ∀ m : Bool, ∀ h : Bool, R c b h u r m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool), ∃ (c : Bool), ∀ (b : Bool) (r : Bool) (m : Bool) (h : Bool), R c b h u r m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V10
namespace V11
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ t : Bool, ∀ x : Bool, ∀ u : Bool, ∀ g : Bool, ∃ k : Bool, ∀ c : Bool, ¬ (R u c g x t k))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t : Bool) (x : Bool) (u : Bool) (g : Bool), ∃ (k : Bool), ∀ (c : Bool), ¬ R u c g x t k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V11
namespace V12
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ b : Bool, ∃ j : Bool, ∀ n : Bool, ∀ w : Bool, ∀ p : Bool, (R n w p x b j) ∧ S j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x : Bool) (b : Bool), ∃ (j : Bool), ∀ (n : Bool) (w : Bool) (p : Bool), R n w p x b j ∧ S j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V12
namespace V14
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ k : Bool, ∃ a : Bool, ∀ r : Bool, ∀ q : Bool, ∀ n : Bool, S a → (R u q k r n a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool) (k : Bool), ∃ (a : Bool), ∀ (r : Bool) (q : Bool) (n : Bool), S a → R u q k r n a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V14
namespace V15
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ p : Bool, ∀ l : Bool, ∀ d : Bool, ∀ k : Bool, ∃ a : Bool, R a l p d x k)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x p l d k : Bool), ∃ (a : Bool), R a l p d x k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V15
namespace V16
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ t : Bool, ∃ z : Bool, ∀ j : Bool, ∀ r : Bool, ∀ h : Bool, R z u h j r t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool) (t : Bool), ∃ (z : Bool), ∀ (j : Bool) (r : Bool) (h : Bool), R z u h j r t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V16
namespace V17
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ q : Bool, ∀ p : Bool, ∃ c : Bool, ∀ g : Bool, ∀ l : Bool, ∀ k : Bool, ¬ (R q l k p g c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (q p : Bool), ∃ (c : Bool), ∀ (g l k : Bool), ¬ R q l k p g c)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V17
namespace V18
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ q : Bool, ∀ l : Bool, ∃ a : Bool, ∀ p : Bool, ∀ x : Bool, S a → (R q l x d p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d q l : Bool), ∃ (a : Bool), ∀ (p x : Bool), S a → R q l x d p a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V18
namespace V19
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ g : Bool, ∀ f : Bool, ∃ x : Bool, ∀ e : Bool, ∀ a : Bool, ¬ (R g e k a f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k g f : Bool), ∃ (x : Bool), ∀ (e a : Bool), ¬ R g e k a f x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V19
namespace V20
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ v : Bool, ∀ m : Bool, ∀ k : Bool, ∀ j : Bool, ∀ x : Bool, S v → (R j k m g x v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (v : Bool), ∀ (m : Bool), ∀ (k : Bool), ∀ (j : Bool), ∀ (x : Bool), S v → R j k m g x v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V20
namespace V21
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ c : Bool, ∃ e : Bool, ∀ w : Bool, ∀ p : Bool, ∀ f : Bool, R e b f w c p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b : Bool) (c : Bool), ∃ (e : Bool), ∀ (w : Bool) (p : Bool) (f : Bool), R e b f w c p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V21
namespace V22
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ f : Bool, ∃ b : Bool, ∀ j : Bool, ∀ r : Bool, ∀ c : Bool, (R z r j c f b) ∧ S b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z : Bool) (f : Bool), ∃ (b : Bool), ∀ (j : Bool) (r : Bool) (c : Bool), R z r j c f b ∧ S b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V22
namespace V23
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ h : Bool, ∀ t : Bool, ∀ j : Bool, ∃ v : Bool, ∀ e : Bool, ∀ z : Bool, S v → (R j z e h t v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (h t j : Bool), ∃ (v : Bool), ∀ (e z : Bool), S v → R j z e h t v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V23
namespace V24
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ k : Bool, ∀ h : Bool, ∃ a : Bool, ∀ j : Bool, ∀ c : Bool, ¬ (R k h j e c a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e k h : Bool), ∃ (a : Bool), ∀ (j c : Bool), ¬ R k h j e c a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V24
namespace V25
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ v : Bool, ∀ n : Bool, ∃ p : Bool, ∀ k : Bool, ∀ h : Bool, ¬ (R k x n h v p))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x v n : Bool), ∃ (p : Bool), ∀ (k h : Bool), R k x n h v p = false)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  simp [item0, item1]
end V25
namespace V26
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∃ f : Bool, ∀ r : Bool, ∀ a : Bool, ∀ b : Bool, (R b k r a l f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l k : Bool), ∃ (f : Bool), ∀ (r a b : Bool), R b k r a l f ∧ S f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V26
namespace V27
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ l : Bool, ∀ y : Bool, ∃ r : Bool, ∀ k : Bool, ∀ d : Bool, (R d y u k l r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u l y : Bool), ∃ (r : Bool), ∀ (k d : Bool), R d y u k l r ∧ S r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V27
namespace V29
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∀ r : Bool, ∀ n : Bool, ∃ f : Bool, ∀ u : Bool, ∀ j : Bool, (R j u r n p f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (p r n : Bool), ∃ (f : Bool), ∀ (u j : Bool), R j u r n p f ∧ S f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V29
namespace V31
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ r : Bool, ∀ p : Bool, ∃ j : Bool, ∀ l : Bool, ∀ b : Bool, R j r n l b p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n r p : Bool), ∃ (j : Bool), ∀ (l b : Bool), R j r n l b p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V31
namespace V33
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ y : Bool, ∃ r : Bool, ∀ z : Bool, ∀ v : Bool, ∀ w : Bool, R r p y v w z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p : Bool) (y : Bool), ∃ (r : Bool), ∀ (z : Bool) (v : Bool) (w : Bool), R r p y v w z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V33
namespace V34
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ p : Bool, ∃ t : Bool, ∀ m : Bool, ∀ h : Bool, ∀ e : Bool, R t e y p m h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (y p : Bool), ∃ (t : Bool), ∀ (m h e : Bool), R t e y p m h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V34
namespace V35
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ b : Bool, ∃ r : Bool, ∀ t : Bool, ∀ z : Bool, ∀ c : Bool, R r z p c b t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p b : Bool), ∃ (r : Bool), ∀ (t z c : Bool), R r z p c b t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V35
namespace V36
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∃ r : Bool, ∀ m : Bool, ∀ l : Bool, ∀ g : Bool, ∀ z : Bool, ¬ (R g z x m l r))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x : Bool), ∃ (r : Bool), ∀ (m : Bool), ∀ (l : Bool), ∀ (g : Bool), ∀ (z : Bool), ¬ (R g z x m l r))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V36
namespace V37
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ a : Bool, ∃ w : Bool, ∀ c : Bool, ∀ n : Bool, ∀ x : Bool, (R n a l c x w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool) (a : Bool), ∃ (w : Bool), ∀ (c : Bool) (n : Bool) (x : Bool), R n a l c x w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V37
namespace V38
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ y : Bool, ∀ t : Bool, ∃ j : Bool, ∀ h : Bool, ∀ c : Bool, ∀ z : Bool, ¬ (R z c t h y j))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (y t : Bool), ∃ (j : Bool), ∀ (h c z : Bool), ¬ R z c t h y j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V38
namespace V39
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ z : Bool, ∀ q : Bool, ∃ k : Bool, ∀ t : Bool, ∀ w : Bool, (R z q y t w k) ∧ S k)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y : Bool) (z : Bool) (q : Bool), ∃ (k : Bool), ∀ (t : Bool) (w : Bool), R z q y t w k ∧ S k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V39
namespace V40
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ b : Bool, ∃ m : Bool, ∀ w : Bool, ∀ p : Bool, ∀ z : Bool, R m e p b w z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e b : Bool), ∃ (m : Bool), ∀ (w p z : Bool), R m e p b w z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V40
namespace V41
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ e : Bool, ∀ l : Bool, ∀ m : Bool, ∀ a : Bool, ∀ q : Bool, S e → (R g l q m a e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (e : Bool), ∀ (l : Bool), ∀ (m : Bool), ∀ (a : Bool), ∀ (q : Bool), S e → R g l q m a e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V41
namespace V42
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ m : Bool, ∀ k : Bool, ∃ w : Bool, ∀ v : Bool, ∀ h : Bool, S w → (R v m q k h w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q m k : Bool), ∃ (w : Bool), ∀ (v h : Bool), S w → R v m q k h w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V42
namespace V43
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ c : Bool, ∀ l : Bool, ∀ f : Bool, ∃ x : Bool, ∀ g : Bool, S x → (R l c y f g x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y c l f : Bool), ∃ (x : Bool), ∀ (g : Bool), S x → R l c y f g x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V43
namespace V44
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ k : Bool, ∃ v : Bool, ∀ t : Bool, ∀ j : Bool, ∀ d : Bool, ¬ (R k d x t j v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x k v : Bool), ∃ (v' : Bool), ∀ (t j d : Bool), R k d x t j v')
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V44
namespace V45
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ r : Bool, ∀ l : Bool, ∃ e : Bool, ∀ c : Bool, ∀ a : Bool, ¬ (R a m c r l e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m r l : Bool), ∃ (e : Bool), ∀ (c a : Bool), ¬ R a m c r l e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V45
namespace V46
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ u : Bool, ∀ m : Bool, ∃ g : Bool, ∀ l : Bool, ∀ t : Bool, R g u l c m t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c u m : Bool), ∃ (g : Bool), ∀ (l t : Bool), R g u l c m t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V46
namespace V47
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ r : Bool, ∀ p : Bool, ∀ v : Bool, ∃ t : Bool, ∀ f : Bool, ∀ q : Bool, (R v r q p f t) ∧ S t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (r p v : Bool), ∃ (t : Bool), ∀ (f q : Bool), R v r q p f t ∧ S t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V47
namespace V48
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ a : Bool, ∀ f : Bool, ∀ b : Bool, ∃ l : Bool, ∀ x : Bool, R l x a b f g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g a f b : Bool), ∃ (l : Bool), ∀ (x : Bool), R l x a b f g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V48
namespace V50
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ h : Bool, ∀ z : Bool, ∀ k : Bool, ∃ b : Bool, ∀ p : Bool, (R p y z k h b) ∧ S b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y : Bool) (h : Bool) (z : Bool) (k : Bool), ∃ (b : Bool), ∀ (p : Bool), R p y z k h b ∧ S b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V50
namespace V51
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∀ l : Bool, ∀ f : Bool, ∀ w : Bool, ∃ x : Bool, ∀ p : Bool, ¬ (R l r p w f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (r l f w : Bool), ∃ (x : Bool), ∀ (p : Bool), ¬ R l r p w f x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V51
namespace V52
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ q : Bool, ∃ n : Bool, ∀ a : Bool, ∀ y : Bool, ¬ (R y q v b a n))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b v q : Bool), ∃ (n : Bool), ∀ (a y : Bool), ¬ R y q v b a n)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V52
namespace V53
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ z : Bool, ∃ c : Bool, ∀ l : Bool, ∀ p : Bool, ∀ m : Bool, S c → (R p z l g m c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool) (z : Bool), ∃ (c : Bool), ∀ (l : Bool) (p : Bool) (m : Bool), S c → R p z l g m c)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V53
namespace V54
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ h : Bool, ∀ a : Bool, ∃ v : Bool, ∀ e : Bool, ∀ g : Bool, ∀ q : Bool, S v → (R g h a e q v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (h a q : Bool), ∃ (v : Bool), ∀ (e g : Bool), S v → R g h a e q v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x2 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x2 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V54
namespace V55
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ p : Bool, ∀ r : Bool, ∀ a : Bool, ∀ c : Bool, ∀ d : Bool, ¬ (R u c d r a p))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u : Bool), ∃ (p : Bool), ∀ (r : Bool), ∀ (a : Bool), ∀ (c : Bool), ∀ (d : Bool), ¬ (R u c d r a p))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V55
namespace V56
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ p : Bool, ∃ v : Bool, ∀ h : Bool, ∀ u : Bool, ∀ q : Bool, S v → (R p g u h q v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g p : Bool), ∃ (v : Bool), ∀ (h u q : Bool), S v → R p g u h q v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V56
namespace V57
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∀ t : Bool, ∀ p : Bool, ∃ w : Bool, ∀ d : Bool, ∀ c : Bool, (R p d t c n w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n : Bool) (t : Bool) (p : Bool), ∃ (w : Bool), ∀ (d : Bool) (c : Bool), R p d t c n w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V57
namespace V59
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ w : Bool, ∀ d : Bool, ∀ m : Bool, ∃ c : Bool, ∀ l : Bool, ∀ h : Bool, ¬ (R m w d l h c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (w d m : Bool), ∃ (c : Bool), ∀ (l h : Bool), R m w d l h c = false)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  simp [item0, item1]
end V59
namespace V60
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ a : Bool, ∀ v : Bool, ∃ f : Bool, ∀ e : Bool, ∀ g : Bool, ∀ k : Bool, ¬ (R k g v a e f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (a v : Bool), ∃ (f : Bool), ∀ (e g k : Bool), R k g v a e f = false)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  simp [item0, item1]
end V60
namespace V61
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ w : Bool, ∃ g : Bool, ∀ n : Bool, ∀ k : Bool, ∀ m : Bool, ∀ c : Bool, S g → (R k n c m w g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (w : Bool), ∃ (g : Bool), ∀ (n : Bool), ∀ (k : Bool), ∀ (m : Bool), ∀ (c : Bool), S g → R k n c m w g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V61
namespace V62
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ j : Bool, ∀ z : Bool, ∀ g : Bool, ∀ x : Bool, ∃ e : Bool, (R j b x g z e) ∧ S e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (b : Bool) (j : Bool) (z : Bool) (g : Bool) (x : Bool), ∃ (e : Bool), R j b x g z e ∧ S e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V62
namespace V63
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ h : Bool, ∀ m : Bool, ∀ p : Bool, ∃ q : Bool, ∀ f : Bool, ¬ (R f p d m h q))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d h m p : Bool), ∃ (q : Bool), ∀ (f : Bool), ¬ R f p d m h q)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V63
namespace V64
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ t : Bool, ∃ f : Bool, ∀ v : Bool, ∀ y : Bool, ∀ w : Bool, ¬ (R w c v y t f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c t : Bool), ∃ (f : Bool), ∀ (v y w : Bool), ¬ R w c v y t f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V64
namespace V65
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ v : Bool, ∀ q : Bool, ∀ p : Bool, ∀ d : Bool, ∃ u : Bool, ∀ b : Bool, (R v p b d q u) ∧ S u)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (v q p d : Bool), ∃ (u : Bool), ∀ (b : Bool), R v p b d q u ∧ S u)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V65
namespace V67
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ a : Bool, ∀ y : Bool, ∀ w : Bool, ∀ j : Bool, ∃ g : Bool, ∀ b : Bool, ¬ (R j a y w b g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (a y w j : Bool), ∃ (g : Bool), ∀ (b : Bool), R j a y w b g = false)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  simp [item0, item1]
end V67
namespace V68
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ m : Bool, ∀ u : Bool, ∃ j : Bool, ∀ x : Bool, ∀ h : Bool, ∀ a : Bool, (R m x u h a j) ∧ S j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (m : Bool) (u : Bool), ∃ (j : Bool), ∀ (x : Bool) (h : Bool) (a : Bool), R m x u h a j ∧ S j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V68
namespace V69
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ j : Bool, ∀ a : Bool, ∃ w : Bool, ∀ u : Bool, ∀ l : Bool, ¬ (R u l a m j w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m j a : Bool), ∃ (w : Bool), ∀ (u l : Bool), ¬ R u l a m j w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V69
namespace V70
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ e : Bool, ∀ k : Bool, ∀ c : Bool, ∀ u : Bool, ∃ m : Bool, S m → (R c e k u x m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x e k c u : Bool), ∃ (m : Bool), S m → R c e k u x m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V70
namespace V71
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ b : Bool, ∀ x : Bool, ∃ r : Bool, ∀ w : Bool, ∀ k : Bool, (R k y w b x r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y b x : Bool), ∃ (r : Bool), ∀ (w k : Bool), R k y w b x r ∧ S r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V71
namespace V72
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ v : Bool, ∀ w : Bool, ∃ m : Bool, ∀ x : Bool, ∀ n : Bool, ¬ (R e n w v x m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e v w : Bool), ∃ (m : Bool), ∀ (x n : Bool), ¬ R e n w v x m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V72
namespace V73
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ b : Bool, ∀ m : Bool, ∀ x : Bool, ∃ n : Bool, ∀ y : Bool, R n x y m b p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (p b m x : Bool), ∃ (n : Bool), ∀ (y : Bool), R n x y m b p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V73
namespace V74
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ p : Bool, ∀ r : Bool, ∃ v : Bool, ∀ q : Bool, ∀ t : Bool, S v → (R t q u r p v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u p r : Bool), ∃ (v : Bool), ∀ (q t : Bool), S v → R t q u r p v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V74
namespace V75
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ x : Bool, ∀ m : Bool, ∃ y : Bool, ∀ p : Bool, ∀ q : Bool, (R z p x m q y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z : Bool) (x : Bool) (m : Bool), ∃ (y : Bool), ∀ (p : Bool) (q : Bool), R z p x m q y ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V75
namespace V76
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ r : Bool, ∀ t : Bool, ∀ j : Bool, ∀ y : Bool, ∀ w : Bool, (R g y w j t r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (r : Bool), ∀ (t : Bool), ∀ (j : Bool), ∀ (y : Bool), ∀ (w : Bool), R g y w j t r ∧ S r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V76
namespace V77
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∃ d : Bool, ∀ e : Bool, ∀ w : Bool, ∀ h : Bool, ∀ y : Bool, S d → (R y t h w e d))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t : Bool), ∃ (d : Bool), ∀ (e : Bool), ∀ (w : Bool), ∀ (h : Bool), ∀ (y : Bool), (S d) → (R y t h w e d))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V77
namespace V78
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ t : Bool, ∃ z : Bool, ∀ j : Bool, ∀ e : Bool, ∀ w : Bool, ∀ d : Bool, ¬ (R w j d e t z))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t : Bool), ∃ (z : Bool), ∀ (j : Bool), ∀ (e : Bool), ∀ (w : Bool), ∀ (d : Bool), ¬ (R w j d e t z))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V78
namespace V79
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ b : Bool, ∀ n : Bool, ∃ t : Bool, ∀ u : Bool, ∀ x : Bool, (R n b x u d t) ∧ S t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d b n : Bool), ∃ (t : Bool), ∀ (u x : Bool), R n b x u d t ∧ S t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V79
namespace V81
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ q : Bool, ∀ w : Bool, ∃ p : Bool, ∀ m : Bool, ∀ k : Bool, ∀ z : Bool, R p k m z q w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (q w : Bool), ∃ (p : Bool), ∀ (m k z : Bool), R p k m z q w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V81
namespace V82
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ b : Bool, ∀ n : Bool, ∀ a : Bool, ∃ g : Bool, ∀ l : Bool, (R a l n y b g) ∧ S g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y b n a : Bool), ∃ (g : Bool), ∀ (l : Bool), R a l n y b g ∧ S g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V82
namespace V83
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ k : Bool, ∃ q : Bool, ∀ p : Bool, ∀ v : Bool, ∀ f : Bool, R q f k v p b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k : Bool), ∃ (q : Bool), ∀ (p v f : Bool), R q f k v p b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V83
namespace V84
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ l : Bool, ∀ e : Bool, ∀ h : Bool, ∃ a : Bool, ∀ n : Bool, R a e l d h n)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d l e h : Bool), ∃ (a : Bool), ∀ (n : Bool), R a e l d h n)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V84
namespace V86
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∃ l : Bool, ∀ q : Bool, ∀ n : Bool, ∀ y : Bool, ∀ t : Bool, R l n t y q g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g : Bool), ∃ (l : Bool), ∀ (q : Bool), ∀ (n : Bool), ∀ (y : Bool), ∀ (t : Bool), R l n t y q g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V86
namespace V87
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ c : Bool, ∃ t : Bool, ∀ a : Bool, ∀ w : Bool, ∀ v : Bool, S t → (R a z v w c t))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z : Bool) (c : Bool), ∃ (t : Bool), ∀ (a : Bool) (w : Bool) (v : Bool), S t → R a z v w c t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V87
namespace V88
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ q : Bool, ∀ p : Bool, ∀ h : Bool, ∃ a : Bool, ∀ m : Bool, S a → (R q y h m p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y q p h : Bool), ∃ (a : Bool), ∀ (m : Bool), S a → R q y h m p a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V88
namespace V89
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∃ y : Bool, ∀ m : Bool, ∀ k : Bool, ∀ z : Bool, ∀ v : Bool, (R k v m n z y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n : Bool), ∃ (y : Bool), ∀ (m : Bool), ∀ (k : Bool), ∀ (z : Bool), ∀ (v : Bool), R k v m n z y ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V89
namespace V90
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ v : Bool, ∀ e : Bool, ∀ t : Bool, ∀ u : Bool, ∀ f : Bool, R v f u t m e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m : Bool), ∃ (v : Bool), ∀ (e : Bool), ∀ (t : Bool), ∀ (u : Bool), ∀ (f : Bool), R v f u t m e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V90
namespace V91
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∃ h : Bool, ∀ z : Bool, ∀ a : Bool, ∀ m : Bool, ∀ f : Bool, ¬ (R z m a r f h))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (r : Bool), ∃ (h : Bool), ∀ (z : Bool), ∀ (a : Bool), ∀ (m : Bool), ∀ (f : Bool), ¬ (R z m a r f h))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V91
namespace V92
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∀ w : Bool, ∀ f : Bool, ∃ q : Bool, ∀ z : Bool, ∀ u : Bool, R q f w h u z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h w f : Bool), ∃ (q : Bool), ∀ (z u : Bool), R q f w h u z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V92
namespace V93
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∃ e : Bool, ∀ y : Bool, ∀ u : Bool, ∀ d : Bool, ∀ t : Bool, (R u l t y d e) ∧ S e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool), ∃ (e : Bool), ∀ (y : Bool), ∀ (u : Bool), ∀ (d : Bool), ∀ (t : Bool), R u l t y d e ∧ S e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V93
namespace V94
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∀ l : Bool, ∀ j : Bool, ∀ e : Bool, ∃ k : Bool, ∀ f : Bool, R k j l e f z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z l j e : Bool), ∃ (k : Bool), ∀ (f : Bool), R k j l e f z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V94
namespace V95
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ j : Bool, ∀ t : Bool, ∀ k : Bool, ∃ g : Bool, ∀ c : Bool, R g k n c t j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n j t k : Bool), ∃ (g : Bool), ∀ (c : Bool), R g k n c t j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V95
namespace V96
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, ∀ h : Bool, ¬ (R k h v c g u))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g k : Bool), ∃ (u : Bool), ∀ (c v h : Bool), ¬ R k h v c g u)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V96
namespace V98
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ t : Bool, ∀ m : Bool, ∃ k : Bool, ∀ n : Bool, ∀ j : Bool, R k n m x t j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x t m : Bool), ∃ (k : Bool), ∀ (n j : Bool), R k n m x t j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V98
namespace V99
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ y : Bool, ∀ p : Bool, ∃ m : Bool, ∀ z : Bool, ∀ f : Bool, ¬ (R y z f p k m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k y p : Bool), ∃ (m : Bool), ∀ (z f : Bool), ¬ R y z f p k m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V99
namespace V100
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∃ w : Bool, ∀ h : Bool, ∀ x : Bool, ∀ n : Bool, ∀ v : Bool, ¬ (R v d n x h w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d : Bool), ∃ (w : Bool), ∀ (h : Bool), ∀ (x : Bool), ∀ (n : Bool), ∀ (v : Bool), ¬ (R v d n x h w))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V100
namespace V101
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ x : Bool, ∃ p : Bool, ∀ j : Bool, ∀ l : Bool, ∀ w : Bool, (R w j x c l p) ∧ S p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool) (x : Bool), ∃ (p : Bool), ∀ (j : Bool) (l : Bool) (w : Bool), R w j x c l p ∧ S p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V101
namespace V102
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ t : Bool, ∃ m : Bool, ∀ r : Bool, ∀ x : Bool, ∀ w : Bool, ¬ (R x w r g t m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g t : Bool), ∃ (m : Bool), ∀ (r x w : Bool), ¬ R x w r g t m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V102
namespace V103
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∀ d : Bool, ∀ m : Bool, ∃ x : Bool, ∀ v : Bool, ∀ j : Bool, R x v j m r d)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (r d m : Bool), ∃ (x : Bool), ∀ (v j : Bool), R x v j m r d)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V103
namespace V104
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ q : Bool, ∀ v : Bool, ∀ n : Bool, ∀ c : Bool, ∀ k : Bool, ∀ y : Bool, ¬ (R v c k y n q))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (q : Bool), ∀ (v n c k y : Bool), R v c k y n q = false)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  simp [item0, item1]
end V104
namespace V105
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∀ h : Bool, ∀ r : Bool, ∀ n : Bool, ∃ g : Bool, ¬ (R n l k h r g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l k h r n : Bool), ∃ (g : Bool), ¬ (R n l k h r g))
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V105
namespace V106
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ k : Bool, ∀ a : Bool, ∀ d : Bool, ∃ y : Bool, ∀ u : Bool, (R a k x d u y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x : Bool) (k : Bool) (a : Bool) (d : Bool), ∃ (y : Bool), ∀ (u : Bool), R a k x d u y ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V106
namespace V107
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ y : Bool, ∀ q : Bool, ∃ g : Bool, ∀ h : Bool, ∀ d : Bool, R g l y d q h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l y q : Bool), ∃ (g : Bool), ∀ (h d : Bool), R g l y d q h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V107
namespace V108
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ e : Bool, ∀ a : Bool, ∃ z : Bool, ∀ b : Bool, ∀ q : Bool, ¬ (R u a q b e z))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u e a : Bool), ∃ (z : Bool), ∀ (b q : Bool), ¬ R u a q b e z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V108
namespace V110
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ z : Bool, ∀ d : Bool, ∀ u : Bool, ∀ a : Bool, ∀ t : Bool, (R t d a u p z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (p : Bool), ∃ (z : Bool), ∀ (d : Bool), ∀ (u : Bool), ∀ (a : Bool), ∀ (t : Bool), R t d a u p z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V110
namespace V111
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ h : Bool, ∀ z : Bool, ∀ u : Bool, ∀ e : Bool, ∀ m : Bool, ∀ f : Bool, (R e m z u f h) ∧ S h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (h : Bool), ∀ (z u e m f : Bool), R e m z u f h ∧ S h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V111
namespace V112
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∀ g : Bool, ∃ x : Bool, ∀ m : Bool, ∀ r : Bool, ∀ j : Bool, ¬ (R h g r m j x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h : Bool) (g : Bool), ∃ (x : Bool), ∀ (m : Bool) (r : Bool) (j : Bool), ¬ R h g r m j x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V112
namespace V113
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ h : Bool, ∀ l : Bool, ∀ v : Bool, ∃ m : Bool, ∀ r : Bool, ¬ (R h v l r n m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n h l v : Bool), ∃ (m : Bool), ∀ (r : Bool), R h v l r n m = false)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  simp [item0, item1]
end V113
namespace V114
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∃ z : Bool, ∀ t : Bool, ∀ m : Bool, ∀ q : Bool, ∀ p : Bool, (R t q l m p z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool), ∃ (z : Bool), ∀ (t : Bool), ∀ (m : Bool), ∀ (q : Bool), ∀ (p : Bool), R t q l m p z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V114
namespace V115
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∀ g : Bool, ∃ m : Bool, ∀ b : Bool, ∀ k : Bool, (R b e j g k m) ∧ S m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j g : Bool), ∃ (m : Bool), ∀ (b k : Bool), R b e j g k m ∧ S m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V115
namespace V116
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ h : Bool, ∀ l : Bool, ∃ y : Bool, ∀ x : Bool, ∀ w : Bool, R y h x w m l)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m h l : Bool), ∃ (y : Bool), ∀ (x w : Bool), R y h x w m l)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V116
namespace V117
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ r : Bool, ∃ w : Bool, ∀ h : Bool, ∀ l : Bool, ∀ z : Bool, (R r l h x z w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x r : Bool), ∃ (w : Bool), ∀ (h l z : Bool), R r l h x z w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V117
namespace V118
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ g : Bool, ∀ p : Bool, ∃ w : Bool, ∀ a : Bool, ∀ b : Bool, (R p a b l g w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l g p : Bool), ∃ (w : Bool), ∀ (a b : Bool), R p a b l g w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V118
namespace V120
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ h : Bool, ∀ n : Bool, ∀ r : Bool, ∃ f : Bool, ∀ u : Bool, S f → (R n r u t h f))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t h n r : Bool), ∃ (f : Bool), ∀ (u : Bool), S f → R n r u t h f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V120
namespace V123
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ w : Bool, ∀ x : Bool, ∀ a : Bool, ∀ h : Bool, ∀ f : Bool, S w → (R x h g f a w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (w : Bool), ∀ (x : Bool), ∀ (a : Bool), ∀ (h : Bool), ∀ (f : Bool), S w → R x h g f a w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V123
namespace V124
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ a : Bool, ∀ f : Bool, ∃ u : Bool, ∀ j : Bool, ∀ y : Bool, R u a j k y f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k a f : Bool), ∃ (u : Bool), ∀ (j y : Bool), R u a j k y f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V124
namespace V125
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∃ e : Bool, ∀ k : Bool, ∀ p : Bool, ∀ a : Bool, ∀ v : Bool, R e g k a p v)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g : Bool), ∃ (e : Bool), ∀ (k : Bool), ∀ (p : Bool), ∀ (a : Bool), ∀ (v : Bool), R e g k a p v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V125
namespace V126
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ y : Bool, ∀ k : Bool, ∃ h : Bool, ∀ g : Bool, ∀ m : Bool, S h → (R k y m g x h))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x y k : Bool), ∃ (h : Bool), ∀ (g m : Bool), S h → R k y m g x h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V126
namespace V127
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∀ z : Bool, ∃ c : Bool, ∀ k : Bool, ∀ l : Bool, ∀ b : Bool, S c → (R k l b n z c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n z : Bool), ∃ (c : Bool), ∀ (k l b : Bool), S c → R k l b n z c)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V127
