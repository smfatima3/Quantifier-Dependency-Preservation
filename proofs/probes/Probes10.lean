import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item240 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c v : Bool), R c k v u ∧ S u)
abbrev p240c0 := item240 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p240c1 := item240 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p240c2 := item240 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item241 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c k v, (R c k v u) ∧ S u)
abbrev p241c0 := item241 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p241c1 := item241 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p241c2 := item241 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item242 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, (∀ c : Bool, ∀ k : Bool, ∀ v : Bool, R c k v u) ∧ S u)
abbrev p242c0 := item242 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p242c1 := item242 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p242c2 := item242 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item243 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c k v, R c k v u ∧ S u)
abbrev p243c0 := item243 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p243c1 := item243 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p243c2 := item243 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item244 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
abbrev p244c0 := item244 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p244c1 := item244 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p244c2 := item244 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item245 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃u: Bool, ∀c: Bool, ∀k: Bool, ∀v: Bool, R c k v u ∧ S u)
abbrev p245c0 := item245 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p245c1 := item245 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p245c2 := item245 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item246 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (d : Bool), ∀ (h a z : Bool), R h a z d ∧ S d)
abbrev p246c0 := item246 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p246c1 := item246 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p246c2 := item246 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item247 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (d : Bool), (∀ (h a z : Bool), R h a z d) ∧ S d)
abbrev p247c0 := item247 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p247c1 := item247 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p247c2 := item247 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item248 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃u: Bool, ∀c: Bool, ∀k: Bool, ∀v: Bool, (R c k v u) ∧ S u)
abbrev p248c0 := item248 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p248c1 := item248 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p248c2 := item248 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item249 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ v : Bool, ∀ k : Bool, ∀ c : Bool, (R c k v u) ∧ S u)
abbrev p249c0 := item249 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p249c1 := item249 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p249c2 := item249 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item250 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u, ∀ c k v, R c k v u ∧ S u)
abbrev p250c0 := item250 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p250c1 := item250 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p250c2 := item250 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item251 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, S c → R e p j c)
abbrev p251c0 := item251 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p251c1 := item251 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p251c2 := item251 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item252 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c → (R e p j c))
abbrev p252c0 := item252 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p252c1 := item252 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p252c2 := item252 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item253 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, S c → R e p j c)
abbrev p253c0 := item253 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p253c1 := item253 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p253c2 := item253 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item254 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, (S c → R e p j c))
abbrev p254c0 := item254 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p254c1 := item254 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p254c2 := item254 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item255 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, S c → (R e p j c))
abbrev p255c0 := item255 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p255c1 := item255 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p255c2 := item255 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item256 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ p : Bool, ∃ c : Bool, ∀ e : Bool, ∀ j : Bool, S c → (R e p j c))
abbrev p256c0 := item256 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p256c1 := item256 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p256c2 := item256 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item257 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ c, S c → (R e p j c))
abbrev p257c0 := item257 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p257c1 := item257 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p257c2 := item257 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item258 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), (S c → (R e p j c)))
abbrev p258c0 := item258 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p258c1 := item258 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p258c2 := item258 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item259 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), S c ∧ R e p j c)
abbrev p259c0 := item259 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p259c1 := item259 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p259c2 := item259 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item260 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), S e → ∃ c, R e p j c)
abbrev p260c0 := item260 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p260c1 := item260 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p260c2 := item260 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item261 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), S c → R e p j c)
abbrev p261c0 := item261 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p261c1 := item261 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p261c2 := item261 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item262 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j : Bool), ∃ (c : Bool), ∀ (p : Bool), S c → R e p j c)
abbrev p262c0 := item262 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p262c1 := item262 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p262c2 := item262 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item263 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e j, ∃ c, ∀ p, S c → R e p j c)
abbrev p263c0 := item263 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p263c1 := item263 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p263c2 := item263 (fun x0 x1 x2 y => y = x2) (fun _ => True)
theorem result_p240c0 : ¬ p240c0 := by simp [p240c0,item240,Bool.forall_bool,Bool.exists_bool]
theorem result_p240c1 : p240c1 := by simp [p240c1,item240,Bool.forall_bool,Bool.exists_bool]
theorem result_p240c2 : ¬ p240c2 := by simp [p240c2,item240,Bool.forall_bool,Bool.exists_bool]
theorem result_p241c0 : ¬ p241c0 := by simp [p241c0,item241,Bool.forall_bool,Bool.exists_bool]
theorem result_p241c1 : ¬ p241c1 := by simp [p241c1,item241,Bool.forall_bool,Bool.exists_bool]
theorem result_p241c2 : ¬ p241c2 := by simp [p241c2,item241,Bool.forall_bool,Bool.exists_bool]
theorem result_p242c0 : ¬ p242c0 := by simp [p242c0,item242,Bool.forall_bool,Bool.exists_bool]
theorem result_p242c1 : ¬ p242c1 := by simp [p242c1,item242,Bool.forall_bool,Bool.exists_bool]
theorem result_p242c2 : ¬ p242c2 := by simp [p242c2,item242,Bool.forall_bool,Bool.exists_bool]
theorem result_p243c0 : ¬ p243c0 := by simp [p243c0,item243,Bool.forall_bool,Bool.exists_bool]
theorem result_p243c1 : ¬ p243c1 := by simp [p243c1,item243,Bool.forall_bool,Bool.exists_bool]
theorem result_p243c2 : ¬ p243c2 := by simp [p243c2,item243,Bool.forall_bool,Bool.exists_bool]
theorem result_p244c0 : ¬ p244c0 := by simp [p244c0,item244,Bool.forall_bool,Bool.exists_bool]
theorem result_p244c1 : p244c1 := by simp [p244c1,item244,Bool.forall_bool,Bool.exists_bool]
theorem result_p244c2 : ¬ p244c2 := by simp [p244c2,item244,Bool.forall_bool,Bool.exists_bool]
theorem result_p245c0 : ¬ p245c0 := by simp [p245c0,item245,Bool.forall_bool,Bool.exists_bool]
theorem result_p245c1 : ¬ p245c1 := by simp [p245c1,item245,Bool.forall_bool,Bool.exists_bool]
theorem result_p245c2 : ¬ p245c2 := by simp [p245c2,item245,Bool.forall_bool,Bool.exists_bool]
theorem result_p246c0 : ¬ p246c0 := by simp [p246c0,item246,Bool.forall_bool,Bool.exists_bool]
theorem result_p246c1 : ¬ p246c1 := by simp [p246c1,item246,Bool.forall_bool,Bool.exists_bool]
theorem result_p246c2 : ¬ p246c2 := by simp [p246c2,item246,Bool.forall_bool,Bool.exists_bool]
theorem result_p247c0 : ¬ p247c0 := by simp [p247c0,item247,Bool.forall_bool,Bool.exists_bool]
theorem result_p247c1 : ¬ p247c1 := by simp [p247c1,item247,Bool.forall_bool,Bool.exists_bool]
theorem result_p247c2 : ¬ p247c2 := by simp [p247c2,item247,Bool.forall_bool,Bool.exists_bool]
theorem result_p248c0 : ¬ p248c0 := by simp [p248c0,item248,Bool.forall_bool,Bool.exists_bool]
theorem result_p248c1 : ¬ p248c1 := by simp [p248c1,item248,Bool.forall_bool,Bool.exists_bool]
theorem result_p248c2 : ¬ p248c2 := by simp [p248c2,item248,Bool.forall_bool,Bool.exists_bool]
theorem result_p249c0 : ¬ p249c0 := by simp [p249c0,item249,Bool.forall_bool,Bool.exists_bool]
theorem result_p249c1 : ¬ p249c1 := by simp [p249c1,item249,Bool.forall_bool,Bool.exists_bool]
theorem result_p249c2 : ¬ p249c2 := by simp [p249c2,item249,Bool.forall_bool,Bool.exists_bool]
theorem result_p250c0 : ¬ p250c0 := by simp [p250c0,item250,Bool.forall_bool,Bool.exists_bool]
theorem result_p250c1 : ¬ p250c1 := by simp [p250c1,item250,Bool.forall_bool,Bool.exists_bool]
theorem result_p250c2 : ¬ p250c2 := by simp [p250c2,item250,Bool.forall_bool,Bool.exists_bool]
theorem result_p251c0 : ¬ p251c0 := by simp [p251c0,item251,Bool.forall_bool,Bool.exists_bool]
theorem result_p251c1 : p251c1 := by simp [p251c1,item251,Bool.forall_bool,Bool.exists_bool]
theorem result_p251c2 : ¬ p251c2 := by simp [p251c2,item251,Bool.forall_bool,Bool.exists_bool]
theorem result_p252c0 : p252c0 := by simp [p252c0,item252,Bool.forall_bool,Bool.exists_bool]
theorem result_p252c1 : p252c1 := by simp [p252c1,item252,Bool.forall_bool,Bool.exists_bool]
theorem result_p252c2 : p252c2 := by simp [p252c2,item252,Bool.forall_bool,Bool.exists_bool]
theorem result_p253c0 : p253c0 := by simp [p253c0,item253,Bool.forall_bool,Bool.exists_bool]
theorem result_p253c1 : ¬ p253c1 := by simp [p253c1,item253,Bool.forall_bool,Bool.exists_bool]
theorem result_p253c2 : p253c2 := by simp [p253c2,item253,Bool.forall_bool,Bool.exists_bool]
theorem result_p254c0 : ¬ p254c0 := by simp [p254c0,item254,Bool.forall_bool,Bool.exists_bool]
theorem result_p254c1 : p254c1 := by simp [p254c1,item254,Bool.forall_bool,Bool.exists_bool]
theorem result_p254c2 : ¬ p254c2 := by simp [p254c2,item254,Bool.forall_bool,Bool.exists_bool]
theorem result_p255c0 : p255c0 := by simp [p255c0,item255,Bool.forall_bool,Bool.exists_bool]
theorem result_p255c1 : ¬ p255c1 := by simp [p255c1,item255,Bool.forall_bool,Bool.exists_bool]
theorem result_p255c2 : p255c2 := by simp [p255c2,item255,Bool.forall_bool,Bool.exists_bool]
theorem result_p256c0 : ¬ p256c0 := by simp [p256c0,item256,Bool.forall_bool,Bool.exists_bool]
theorem result_p256c1 : p256c1 := by simp [p256c1,item256,Bool.forall_bool,Bool.exists_bool]
theorem result_p256c2 : ¬ p256c2 := by simp [p256c2,item256,Bool.forall_bool,Bool.exists_bool]
theorem result_p257c0 : p257c0 := by simp [p257c0,item257,Bool.forall_bool,Bool.exists_bool]
theorem result_p257c1 : p257c1 := by simp [p257c1,item257,Bool.forall_bool,Bool.exists_bool]
theorem result_p257c2 : p257c2 := by simp [p257c2,item257,Bool.forall_bool,Bool.exists_bool]
theorem result_p258c0 : p258c0 := by simp [p258c0,item258,Bool.forall_bool,Bool.exists_bool]
theorem result_p258c1 : p258c1 := by simp [p258c1,item258,Bool.forall_bool,Bool.exists_bool]
theorem result_p258c2 : p258c2 := by simp [p258c2,item258,Bool.forall_bool,Bool.exists_bool]
theorem result_p259c0 : p259c0 := by simp [p259c0,item259,Bool.forall_bool,Bool.exists_bool]
theorem result_p259c1 : p259c1 := by simp [p259c1,item259,Bool.forall_bool,Bool.exists_bool]
theorem result_p259c2 : p259c2 := by simp [p259c2,item259,Bool.forall_bool,Bool.exists_bool]
theorem result_p260c0 : p260c0 := by simp [p260c0,item260,Bool.forall_bool,Bool.exists_bool]
theorem result_p260c1 : p260c1 := by simp [p260c1,item260,Bool.forall_bool,Bool.exists_bool]
theorem result_p260c2 : p260c2 := by simp [p260c2,item260,Bool.forall_bool,Bool.exists_bool]
theorem result_p261c0 : p261c0 := by simp [p261c0,item261,Bool.forall_bool,Bool.exists_bool]
theorem result_p261c1 : p261c1 := by simp [p261c1,item261,Bool.forall_bool,Bool.exists_bool]
theorem result_p261c2 : p261c2 := by simp [p261c2,item261,Bool.forall_bool,Bool.exists_bool]
theorem result_p262c0 : p262c0 := by simp [p262c0,item262,Bool.forall_bool,Bool.exists_bool]
theorem result_p262c1 : ¬ p262c1 := by simp [p262c1,item262,Bool.forall_bool,Bool.exists_bool]
theorem result_p262c2 : p262c2 := by simp [p262c2,item262,Bool.forall_bool,Bool.exists_bool]
theorem result_p263c0 : p263c0 := by simp [p263c0,item263,Bool.forall_bool,Bool.exists_bool]
theorem result_p263c1 : ¬ p263c1 := by simp [p263c1,item263,Bool.forall_bool,Bool.exists_bool]
theorem result_p263c2 : p263c2 := by simp [p263c2,item263,Bool.forall_bool,Bool.exists_bool]
