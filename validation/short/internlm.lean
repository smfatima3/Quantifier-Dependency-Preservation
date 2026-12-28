import Std
set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 1500000
namespace V385
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ a : Bool, ∀ l : Bool, ∀ c : Bool, ∃ z : Bool, ∀ r : Bool, ∀ d : Bool, S z → (R r c l d a z))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ a l c, ∃ z, ∀ r d, S z → R r c l d a z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V385
namespace V386
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∃ z : Bool, ∀ d : Bool, ∀ m : Bool, ∀ p : Bool, (R m l p k d z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l k : Bool), ∃ (z : Bool), ∀ (d m p : Bool), R m l p k d z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V386
namespace V389
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ g : Bool, ∃ z : Bool, ∀ v : Bool, ∀ b : Bool, ∀ j : Bool, R z j v d g b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d g : Bool), ∃ (z : Bool), ∀ (v b j : Bool), R z j v d g b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V389
namespace V391
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ d : Bool, ∃ w : Bool, ∀ r : Bool, ∀ u : Bool, ∀ p : Bool, (R u r d p k w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k d : Bool), ∃ (w : Bool), ∀ (r u p : Bool), R u r d p k w ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V391
namespace V392
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ z : Bool, ∃ f : Bool, ∀ b : Bool, ∀ k : Bool, ∀ j : Bool, (R z t j k b f) ∧ S f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (t z : Bool), ∃ (f : Bool → Bool), ∀ (b k j : Bool), R z t j k b (f b) ∧ S (f b))
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
  exact ⟨fun b => !b, rfl, rfl, fun _ => true, rfl, rfl⟩
end V392
namespace V393
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ z : Bool, ∀ a : Bool, ∃ e : Bool, ∀ f : Bool, ∀ y : Bool, S e → (R q f a y z e))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (q z a : Bool), ∃ (e : Bool), ∀ (f y : Bool), S e → R q f a y z e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V393
namespace V394
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ c : Bool, ∀ b : Bool, ∀ r : Bool, ∀ m : Bool, ∀ h : Bool, R c b h u r m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u, ∃ c, ∀ b h r m, R c b h u r m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro h u
    obtain ⟨w, hw⟩ := h u
    exact ⟨w, fun b h r m => hw b r m h⟩
  · intro h u
    obtain ⟨w, hw⟩ := h u
    exact ⟨w, fun b r m h => hw b h r m⟩
end V394
namespace V395
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ t : Bool, ∀ x : Bool, ∀ u : Bool, ∀ g : Bool, ∃ k : Bool, ∀ c : Bool, ¬ (R u c g x t k))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t x u g : Bool), ∃ (k : Bool), ∀ (c : Bool), ¬R u c g x t k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V395
namespace V396
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ b : Bool, ∃ j : Bool, ∀ n : Bool, ∀ w : Bool, ∀ p : Bool, (R n w p x b j) ∧ S j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x b : Bool), ∃ (j : Bool), ∀ (n w p : Bool), R n w p x b j ∧ S j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V396
namespace V398
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ k : Bool, ∃ a : Bool, ∀ r : Bool, ∀ q : Bool, ∀ n : Bool, S a → (R u q k r n a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool) (k : Bool), ∃ (a : Bool), ∀ (r : Bool) (q : Bool) (n : Bool), S a → R u q k r n a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V398
namespace V399
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ p : Bool, ∀ l : Bool, ∀ d : Bool, ∀ k : Bool, ∃ a : Bool, R a l p d x k)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x p l d k : Bool), ∃ a, R a l p d x k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V399
namespace V400
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ t : Bool, ∃ z : Bool, ∀ j : Bool, ∀ r : Bool, ∀ h : Bool, R z u h j r t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (u t : Bool), ∃ (z : Bool), ∀ (j r h : Bool), R z u h j r t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V400
namespace V402
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ q : Bool, ∀ l : Bool, ∃ a : Bool, ∀ p : Bool, ∀ x : Bool, S a → (R q l x d p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (d q l : Bool), ∃ (a : Bool), ∀ (p x : Bool), S a → R q l x d p a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V402
namespace V403
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ g : Bool, ∀ f : Bool, ∃ x : Bool, ∀ e : Bool, ∀ a : Bool, ¬ (R g e k a f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k g f : Bool), ∃ (x : Bool), ∀ (e a : Bool), ¬ R g e k a f x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V403
namespace V405
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ c : Bool, ∃ e : Bool, ∀ w : Bool, ∀ p : Bool, ∀ f : Bool, R e b f w c p)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b c : Bool), ∃ (e : Bool), ∀ (w p f : Bool), R e b f w c p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V405
namespace V407
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ h : Bool, ∀ t : Bool, ∀ j : Bool, ∃ v : Bool, ∀ e : Bool, ∀ z : Bool, S v → (R j z e h t v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (h t j : Bool), ∃ (v : Bool), ∀ (e z : Bool), S v → R j z e h t v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V407
namespace V408
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ k : Bool, ∀ h : Bool, ∃ a : Bool, ∀ j : Bool, ∀ c : Bool, ¬ (R k h j e c a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e k h : Bool), ∃ (a : Bool), ∀ (j c : Bool), ¬R k h j e c a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V408
namespace V409
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ v : Bool, ∀ n : Bool, ∃ p : Bool, ∀ k : Bool, ∀ h : Bool, ¬ (R k x n h v p))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x v n : Bool), ∃ (p : Bool), ∀ (k h : Bool), ¬R k x n h v p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V409
namespace V412
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ d : Bool, ∃ a : Bool, ∀ h : Bool, ∀ l : Bool, ∀ n : Bool, S a → (R d l n t h a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t d, ∃ a, ∀ h l n, S a → R d l n t h a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V412
namespace V416
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ a : Bool, ∀ t : Bool, ∀ c : Bool, ∃ n : Bool, ∀ m : Bool, (R c k a m t n) ∧ S n)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k a t c : Bool), ∃ (n : Bool), ∀ (m : Bool), R c k a m t n ∧ S n)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V416
namespace V417
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p : Bool, ∀ y : Bool, ∃ r : Bool, ∀ z : Bool, ∀ v : Bool, ∀ w : Bool, R r p y v w z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ p y, ∃ r, ∀ z v w, R r p y v w z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V417
namespace V420
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∃ r : Bool, ∀ m : Bool, ∀ l : Bool, ∀ g : Bool, ∀ z : Bool, ¬ (R g z x m l r))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x, ∃ r, ∀ m l g z, ¬ R g z x m l r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V420
namespace V421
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
end V421
namespace V423
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ z : Bool, ∀ q : Bool, ∃ k : Bool, ∀ t : Bool, ∀ w : Bool, (R z q y t w k) ∧ S k)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y z q : Bool), ∃ (k : Bool), ∀ (t w : Bool), R z q y t w k ∧ S k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V423
namespace V428
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ k : Bool, ∃ v : Bool, ∀ t : Bool, ∀ j : Bool, ∀ d : Bool, ¬ (R k d x t j v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x k t j d : Bool), ∃ (v : Bool), ∀ (x k t j d : Bool), ¬ R k d x t j v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else False) else False) else (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False)) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else False) else False) else (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False)) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V428
namespace V430
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ u : Bool, ∀ m : Bool, ∃ g : Bool, ∀ l : Bool, ∀ t : Bool, R g u l c m t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (c u m : Bool), ∃ (g : Bool), ∀ (l t : Bool), R g u l c m t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V430
namespace V431
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ r : Bool, ∀ p : Bool, ∀ v : Bool, ∃ t : Bool, ∀ f : Bool, ∀ q : Bool, (R v r q p f t) ∧ S t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (r p v : Bool), ∃ (t : Bool), ∀ (f q : Bool), R v r q p f t ∧ S t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V431
namespace V433
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ f : Bool, ∀ j : Bool, ∀ x : Bool, ∃ t : Bool, ∀ y : Bool, ∀ n : Bool, S t → (R n j y x f t))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (f : Bool → Bool) (j x : Bool), ∃ (t : Bool), ∀ (y n : Bool), S t → R n j y x (f t) t)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
  exact ⟨fun b => b, rfl, rfl⟩
end V433
namespace V434
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ h : Bool, ∀ z : Bool, ∀ k : Bool, ∃ b : Bool, ∀ p : Bool, (R p y z k h b) ∧ S b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y h : Bool) (z k : Bool), ∃ (b : Bool), ∀ (p : Bool), R p y z k h b ∧ S b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V434
namespace V435
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ r : Bool, ∀ l : Bool, ∀ f : Bool, ∀ w : Bool, ∃ x : Bool, ∀ p : Bool, ¬ (R l r p w f x))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (r l f w : Bool), ∃ (x : Bool), ∀ (p : Bool), ¬R l r p w f x)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V435
namespace V436
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ q : Bool, ∃ n : Bool, ∀ a : Bool, ∀ y : Bool, ¬ (R y q v b a n))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b v q : Bool), ∃ (n : Bool), ∀ (a y : Bool), ¬ R y q v b a n)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V436
namespace V437
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ z : Bool, ∃ c : Bool, ∀ l : Bool, ∀ p : Bool, ∀ m : Bool, S c → (R p z l g m c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool → Bool) (z : Bool), ∃ (c : Bool), ∀ (l p m : Bool), S c → R p z l (g p) m c)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x3 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x3 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
  exact ⟨fun b => !b, by simp⟩
end V437
namespace V438
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ h : Bool, ∀ a : Bool, ∃ v : Bool, ∀ e : Bool, ∀ g : Bool, ∀ q : Bool, S v → (R g h a e q v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (h a : Bool), ∃ (v : Bool), ∀ (e g q : Bool), S v → R g h a e q v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V438
namespace V439
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∃ p : Bool, ∀ r : Bool, ∀ a : Bool, ∀ c : Bool, ∀ d : Bool, ¬ (R u c d r a p))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u, ∃ p, ∀ r a c d, ¬ R u c d r a p)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V439
namespace V440
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∀ p : Bool, ∃ v : Bool, ∀ h : Bool, ∀ u : Bool, ∀ q : Bool, S v → (R p g u h q v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g p : Bool), ∃ (v : Bool), ∀ (h u : Bool) (q : Bool), S v ∧ R p g u h q v)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => False) (fun x0 => False)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V440
namespace V441
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∀ t : Bool, ∀ p : Bool, ∃ w : Bool, ∀ d : Bool, ∀ c : Bool, (R p d t c n w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (p t n : Bool) (w : Bool), ∃ (d c : Bool), R p d t c n w ∧ S w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False)) (fun x0 => (if x0 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x5 = true then True else False)) (fun x0 => (if x0 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V441
namespace V442
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ l : Bool, ∀ c : Bool, ∀ y : Bool, ∃ m : Bool, ∀ u : Bool, S m → (R c u l k y m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k l c y : Bool), ∃ m : Bool, ∀ u : Bool, S m → R c u l k y m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V442
namespace V445
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ w : Bool, ∃ g : Bool, ∀ n : Bool, ∀ k : Bool, ∀ m : Bool, ∀ c : Bool, S g → (R k n c m w g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (w : Bool), ∃ (g : Bool), ∀ (n k m c : Bool), S g → R k n c m w g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V445
namespace V446
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ j : Bool, ∀ z : Bool, ∀ g : Bool, ∀ x : Bool, ∃ e : Bool, (R j b x g z e) ∧ S e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (b j z g x : Bool), ∃ (e : Bool), R b j x g z e ∧ S e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro hyp j b z g x
    exact hyp b j z g x
  · intro hyp b j z g x
    exact hyp j b z g x
end V446
namespace V449
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ v : Bool, ∀ q : Bool, ∀ p : Bool, ∀ d : Bool, ∃ u : Bool, ∀ b : Bool, (R v p b d q u) ∧ S u)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (v q p d : Bool), ∃ (u : Bool), ∀ (b : Bool), R v p b d q u ∧ S u)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V449
namespace V452
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ m : Bool, ∀ u : Bool, ∃ j : Bool, ∀ x : Bool, ∀ h : Bool, ∀ a : Bool, (R m x u h a j) ∧ S j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ m u, ∃ j, ∀ x h a, R m x u h a j ∧ S j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V452
namespace V453
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ j : Bool, ∀ a : Bool, ∃ w : Bool, ∀ u : Bool, ∀ l : Bool, ¬ (R u l a m j w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (m j a : Bool), ∃ (w : Bool), ∀ (u l : Bool), ¬R u l a m j w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V453
namespace V454
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ e : Bool, ∀ k : Bool, ∀ c : Bool, ∀ u : Bool, ∃ m : Bool, S m → (R c e k u x m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x e k c u : Bool), ∃ m, S m → R c e k u x m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V454
namespace V455
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ b : Bool, ∀ x : Bool, ∃ r : Bool, ∀ w : Bool, ∀ k : Bool, (R k y w b x r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y b : Bool) (x : Bool), ∃ (r : Bool), ∀ (w : Bool) (k : Bool), R k y w b x r ∧ S r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V455
namespace V456
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ e : Bool, ∀ v : Bool, ∀ w : Bool, ∃ m : Bool, ∀ x : Bool, ∀ n : Bool, ¬ (R e n w v x m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (e v w : Bool), ∃ (m : Bool), ∀ (x n : Bool), ¬R e n w v x m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V456
namespace V458
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∀ p : Bool, ∀ r : Bool, ∃ v : Bool, ∀ q : Bool, ∀ t : Bool, S v → (R t q u r p v))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u p r : Bool), ∃ (v : Bool), ∀ (q t : Bool), S v → R t q u r p v)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V458
namespace V459
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ x : Bool, ∀ m : Bool, ∃ y : Bool, ∀ p : Bool, ∀ q : Bool, (R z p x m q y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z x m : Bool), ∃ (y : Bool), ∀ (p q : Bool), R z p x m q y ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V459
namespace V460
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ g : Bool, ∃ r : Bool, ∀ t : Bool, ∀ j : Bool, ∀ y : Bool, ∀ w : Bool, (R g y w j t r) ∧ S r)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (g : Bool), ∃ (r : Bool), ∀ (t j y w : Bool), R g y w j t r ∧ S r)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V460
namespace V461
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∃ d : Bool, ∀ e : Bool, ∀ w : Bool, ∀ h : Bool, ∀ y : Bool, S d → (R y t h w e d))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t, ∃ d, ∀ e w h y, S d → R y t h w e d)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V461
namespace V462
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ t : Bool, ∃ z : Bool, ∀ j : Bool, ∀ e : Bool, ∀ w : Bool, ∀ d : Bool, ¬ (R w j d e t z))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (t : Bool), ∃ (z : Bool), ∀ (j : Bool), ∀ (e : Bool), ∀ (w : Bool), ∀ (d : Bool), ¬R w j d e t z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V462
namespace V463
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ d : Bool, ∀ b : Bool, ∀ n : Bool, ∃ t : Bool, ∀ u : Bool, ∀ x : Bool, (R n b x u d t) ∧ S t)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (n b d : Bool), ∃ (t : Bool), ∀ (x u : Bool), R n b x u d t ∧ S t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h n b d
    obtain ⟨w, hw⟩ := h d b n
    exact ⟨w, fun x u => hw u x⟩
  · intro h d b n
    obtain ⟨w, hw⟩ := h n b d
    exact ⟨w, fun u x => hw x u⟩
end V463
namespace V464
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ j : Bool, ∀ a : Bool, ∃ f : Bool, ∀ e : Bool, ∀ k : Bool, ∀ z : Bool, R f k z a e j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (j : Bool) (a : Bool), ∃ (f : Bool), ∀ (e : Bool) (k : Bool) (z : Bool), R f k z a e j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V464
namespace V466
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ b : Bool, ∀ n : Bool, ∀ a : Bool, ∃ g : Bool, ∀ l : Bool, (R a l n y b g) ∧ S g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y b n a : Bool), ∃ (g : Bool), (∀ (l : Bool), R a l n y b g) ∧ S g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1 a2 a3
    obtain ⟨w, hw⟩ := h a0 a1 a2 a3
    exact ⟨w, fun b0 => (hw b0).1, (hw false).2⟩
  · intro h a0 a1 a2 a3
    obtain ⟨w, hw, hs⟩ := h a0 a1 a2 a3
    exact ⟨w, fun b0 => ⟨hw b0, hs⟩⟩
end V466
namespace V467
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ b : Bool, ∀ k : Bool, ∃ q : Bool, ∀ p : Bool, ∀ v : Bool, ∀ f : Bool, R q f k v p b)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (b k : Bool), ∃ (q : Bool), ∀ (p v f : Bool), R q f k v p b)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V467
namespace V469
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ n : Bool, ∀ v : Bool, ∀ q : Bool, ∀ x : Bool, ∀ e : Bool, ∀ c : Bool, R n c e v x q)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ n, ∀ (v q x e c : Bool), R n c e v x q)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V469
namespace V470
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∃ l : Bool, ∀ q : Bool, ∀ n : Bool, ∀ y : Bool, ∀ t : Bool, R l n t y q g)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g : Bool), ∃ (l : Bool), ∀ (q n y t : Bool), R l n t y q g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V470
namespace V471
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ z : Bool, ∀ c : Bool, ∃ t : Bool, ∀ a : Bool, ∀ w : Bool, ∀ v : Bool, S t → (R a z v w c t))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (z c : Bool), ∃ (t : Bool), ∀ (a w v : Bool), S t → R a z v w c t)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V471
namespace V472
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ y : Bool, ∀ q : Bool, ∀ p : Bool, ∀ h : Bool, ∃ a : Bool, ∀ m : Bool, S a → (R q y h m p a))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (y q p h : Bool), ∃ a : Bool, ∀ (m : Bool), S a → R q y h m p a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V472
namespace V473
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∃ y : Bool, ∀ m : Bool, ∀ k : Bool, ∀ z : Bool, ∀ v : Bool, (R k v m n z y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n, ∃ y, ∀ m k z v, R k v m n z y ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V473
namespace V474
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∃ v : Bool, ∀ e : Bool, ∀ t : Bool, ∀ u : Bool, ∀ f : Bool, R v f u t m e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m, ∃ v, ∀ e t u f, R v f u t m e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V474
namespace V476
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ h : Bool, ∀ w : Bool, ∀ f : Bool, ∃ q : Bool, ∀ z : Bool, ∀ u : Bool, R q f w h u z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (h w f : Bool), ∃ (q : Bool), ∀ (z u : Bool), R q f w h u z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V476
namespace V477
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∃ e : Bool, ∀ y : Bool, ∀ u : Bool, ∀ d : Bool, ∀ t : Bool, (R u l t y d e) ∧ S e)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool), ∃ (e : Bool), ∀ (y u d t : Bool), R u l t y d e ∧ S e)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V477
namespace V478
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ z : Bool, ∀ l : Bool, ∀ j : Bool, ∀ e : Bool, ∃ k : Bool, ∀ f : Bool, R k j l e f z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (z l j e f : Bool), ∃ (k : Bool), R z k j l e f)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then True else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then True else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V478
namespace V479
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ j : Bool, ∀ t : Bool, ∀ k : Bool, ∃ g : Bool, ∀ c : Bool, R g k n c t j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n j t k : Bool), ∃ (g : Bool), ∀ (c : Bool), R g k n c t j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V479
namespace V481
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ g : Bool, ∀ a : Bool, ∃ k : Bool, ∀ r : Bool, ∀ c : Bool, S k → (R g a x r c k))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x g a : Bool), ∃ (k : Bool), ∀ (r c : Bool), S k → R g a x r c k)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V481
namespace V482
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ x : Bool, ∀ t : Bool, ∀ m : Bool, ∃ k : Bool, ∀ n : Bool, ∀ j : Bool, R k n m x t j)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (x t m : Bool), ∃ (k : Bool), ∀ (n j : Bool), R k n m x t j)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V482
namespace V483
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ y : Bool, ∀ p : Bool, ∃ m : Bool, ∀ z : Bool, ∀ f : Bool, ¬ (R y z f p k m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k y p : Bool), ∃ m : Bool, ∀ (z f : Bool), ¬R y z f p k m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V483
namespace V484
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∃ w : Bool, ∀ h : Bool, ∀ x : Bool, ∀ n : Bool, ∀ v : Bool, ¬ (R v d n x h w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (d : Bool), ∃ (w : Bool), ∀ (h : Bool) (x : Bool) (n : Bool) (v : Bool), ¬R v d n x h w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V484
namespace V486
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ g : Bool, ∀ t : Bool, ∃ m : Bool, ∀ r : Bool, ∀ x : Bool, ∀ w : Bool, ¬ (R x w r g t m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (g t : Bool), ∃ (m : Bool), ∀ (r x w : Bool), ¬R x w r g t m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V486
namespace V488
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ q : Bool, ∀ v : Bool, ∀ n : Bool, ∀ c : Bool, ∀ k : Bool, ∀ y : Bool, ¬ (R v c k y n q))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ (q : Bool), ∀ (v n c k y : Bool), ¬R q v n c k y)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False)) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then True else False) else False) else False) else False) else False))) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V488
namespace V489
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ k : Bool, ∀ h : Bool, ∀ r : Bool, ∀ n : Bool, ∃ g : Bool, ¬ (R n l k h r g))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (n l k h r : Bool), ∃ (g : Bool), ¬R n l k h r g)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  constructor
  · intro hyp n l k h r
    exact hyp l k h r n
  · intro hyp l k h r n
    exact hyp n l k h r
end V489
namespace V490
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ k : Bool, ∀ a : Bool, ∀ d : Bool, ∃ y : Bool, ∀ u : Bool, (R a k x d u y) ∧ S y)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x k : Bool) (a d : Bool), ∃ (y : Bool), ∀ (u : Bool), R a k x d u y ∧ S y)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V490
namespace V491
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ l : Bool, ∀ y : Bool, ∀ q : Bool, ∃ g : Bool, ∀ h : Bool, ∀ d : Bool, R g l y d q h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (l y q : Bool), ∃ (g : Bool), ∀ (h d : Bool), R g l y d q h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V491
namespace V492
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u : Bool, ∀ e : Bool, ∀ a : Bool, ∃ z : Bool, ∀ b : Bool, ∀ q : Bool, ¬ (R u a q b e z))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ u e a, ∃ z, ∀ b q, ¬ R u a q b e z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V492
namespace V493
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ t : Bool, ∀ q : Bool, ∀ v : Bool, ∀ n : Bool, ∀ y : Bool, S u → (R n q t y v u))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), ∀ (t : Bool) (q : Bool) (v : Bool) (n : Bool) (y : Bool), S u → R n q t y v u)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V493
namespace V494
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ z : Bool, ∀ d : Bool, ∀ u : Bool, ∀ a : Bool, ∀ t : Bool, (R t d a u p z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p, ∃ z, ∀ d u a t, R t d a u p z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V494
namespace V495
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ h : Bool, ∀ z : Bool, ∀ u : Bool, ∀ e : Bool, ∀ m : Bool, ∀ f : Bool, (R e m z u f h) ∧ S h)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (h : Bool), (∀ (z u e m f : Bool), R e m z u f h) ∧ S h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h 
    obtain ⟨w, hw⟩ := h 
    exact ⟨w, fun b0 b1 b2 b3 b4 => (hw b0 b1 b2 b3 b4).1, (hw false false false false false).2⟩
  · intro h 
    obtain ⟨w, hw, hs⟩ := h 
    exact ⟨w, fun b0 b1 b2 b3 b4 => ⟨hw b0 b1 b2 b3 b4, hs⟩⟩
end V495
namespace V497
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ h : Bool, ∀ l : Bool, ∀ v : Bool, ∃ m : Bool, ∀ r : Bool, ¬ (R h v l r n m))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ n : Bool, ∀ h : Bool, ∀ l : Bool, ∀ v : Bool, ∃ m : Bool, ∀ r : Bool, ¬ R h v l r n m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V497
namespace V498
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∃ z : Bool, ∀ t : Bool, ∀ m : Bool, ∀ q : Bool, ∀ p : Bool, (R t q l m p z) ∧ S z)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l : Bool), ∃ (z : Bool), ∀ (t m q p : Bool), R t q l m p z ∧ S z)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V498
namespace V499
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∀ g : Bool, ∃ m : Bool, ∀ b : Bool, ∀ k : Bool, (R b e j g k m) ∧ S m)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j g : Bool), ∃ (m : Bool), ∀ (b k : Bool), R b e j g k m ∧ S m)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V499
namespace V500
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m : Bool, ∀ h : Bool, ∀ l : Bool, ∃ y : Bool, ∀ x : Bool, ∀ w : Bool, R y h x w m l)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ m h l, ∃ y, ∀ x w, R y h x w m l)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V500
namespace V501
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ r : Bool, ∃ w : Bool, ∀ h : Bool, ∀ l : Bool, ∀ z : Bool, (R r l h x z w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (r l : Bool), ∃ (w : Bool), ∀ (h x z : Bool), R r l h x z w ∧ S w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x3 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x3 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V501
namespace V502
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ l : Bool, ∀ g : Bool, ∀ p : Bool, ∃ w : Bool, ∀ a : Bool, ∀ b : Bool, (R p a b l g w) ∧ S w)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (l g p : Bool), ∃ (w : Bool), (∀ (a b : Bool), R p a b l g w) ∧ S w)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  constructor
  · intro h a0 a1 a2
    obtain ⟨w, hw⟩ := h a0 a1 a2
    exact ⟨w, fun b0 b1 => (hw b0 b1).1, (hw false false).2⟩
  · intro h a0 a1 a2
    obtain ⟨w, hw, hs⟩ := h a0 a1 a2
    exact ⟨w, fun b0 b1 => ⟨hw b0 b1, hs⟩⟩
end V502
namespace V505
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ m : Bool, ∀ l : Bool, ∃ w : Bool, ∀ k : Bool, ∀ f : Bool, ∀ b : Bool, S w → (R f b m l k w))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (m l : Bool) (k f b : Bool), ∃ (w : Bool), S w → R f b m l k w)
example : ¬ (item0 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True) ↔ item1 (fun x0 x1 x2 x3 x4 x5 => (if x0 = true then (if x1 = true then (if x2 = true then (if x3 = true then (if x4 = true then (if x5 = true then False else True) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False)) else (if x5 = true then True else False))) (fun x0 => True)) := by
  simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]
end V505
namespace V506
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d : Bool, ∀ a : Bool, ∀ y : Bool, ∃ u : Bool, ∀ z : Bool, ∀ g : Bool, R u z y g d a)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ d a y, ∃ u, ∀ z g, R u z y g d a)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V506
namespace V508
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ k : Bool, ∀ a : Bool, ∀ f : Bool, ∃ u : Bool, ∀ j : Bool, ∀ y : Bool, R u a j k y f)
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ (k : Bool), ∀ (a : Bool), ∀ (f : Bool), ∃ (u : Bool), ∀ (j : Bool), ∀ (y : Bool), R u a j k y f)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) : item0 R ↔ item1 R := by
  rfl
end V508
namespace V510
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ x : Bool, ∀ y : Bool, ∀ k : Bool, ∃ h : Bool, ∀ g : Bool, ∀ m : Bool, S h → (R k y m g x h))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (x y k : Bool), ∃ (h : Bool), ∀ (g m : Bool), S h → R k y m g x h)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V510
namespace V511
def item0 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n : Bool, ∀ z : Bool, ∃ c : Bool, ∀ k : Bool, ∀ l : Bool, ∀ b : Bool, S c → (R k l b n z c))
def item1 (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ n z, ∃ c, ∀ k l b, S c → R k l b n z c)
example (R : Bool → Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : item0 R S ↔ item1 R S := by
  rfl
end V511
