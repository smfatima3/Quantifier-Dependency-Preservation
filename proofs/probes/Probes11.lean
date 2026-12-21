import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item264 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c → R e p j c)
abbrev p264c0 := item264 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p264c1 := item264 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p264c2 := item264 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item265 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∀ c : Bool, ∃ p : Bool, S c → R e p j c)
abbrev p265c0 := item265 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p265c1 := item265 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p265c2 := item265 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item266 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j : Bool), ∃ (c : Bool), (S c → ∀ (p : Bool), R e p j c))
abbrev p266c0 := item266 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p266c1 := item266 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p266c2 := item266 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item267 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e j, ∃ c, S c → ∀ p, R e p j c)
abbrev p267c0 := item267 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p267c1 := item267 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p267c2 := item267 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item268 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ c : Bool, S c → R e p j c)
abbrev p268c0 := item268 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p268c1 := item268 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p268c2 := item268 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item269 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool), ∀ (j : Bool), ∃ (c : Bool), ∀ (p : Bool), S c → R e p j c)
abbrev p269c0 := item269 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p269c1 := item269 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p269c2 := item269 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item270 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (p : Bool) (j : Bool), ∃ (c : Bool), (S c) → (R e p j c))
abbrev p270c0 := item270 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p270c1 := item270 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p270c2 := item270 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item271 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e p j, ∃ c, S c → R e p j c)
abbrev p271c0 := item271 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p271c1 := item271 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p271c2 := item271 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item272 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (p : Bool) (j : Bool), ∃ c : Bool, (S c) → (R e p j c))
abbrev p272c0 := item272 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p272c1 := item272 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p272c2 := item272 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item273 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, ∀ p : Bool, R e p j c → S c)
abbrev p273c0 := item273 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p273c1 := item273 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p273c2 := item273 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item274 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀e p j, ∃c, S c → R e p j c)
abbrev p274c0 := item274 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p274c1 := item274 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p274c2 := item274 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item275 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, S c ∧ R e p j c)
abbrev p275c0 := item275 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p275c1 := item275 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p275c2 := item275 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item276 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e p j, ∃ c, S c ∧ R e p j c)
abbrev p276c0 := item276 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p276c1 := item276 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p276c2 := item276 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item277 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ p : Bool, ∀ j : Bool, ∃ c : Bool, (S c ∧ R e p j c))
abbrev p277c0 := item277 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p277c1 := item277 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p277c2 := item277 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item278 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e j : Bool), ∃ (c : Bool), S c → ∀ (p : Bool), R e p j c)
abbrev p278c0 := item278 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p278c1 := item278 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p278c2 := item278 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item279 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c → ∀ p : Bool, R e p j c)
abbrev p279c0 := item279 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p279c1 := item279 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p279c2 := item279 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item280 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e p j : Bool), ∃ (c : Bool), (S c → R e p j c) ∧ (S c → c = e ∨ c = p ∨ c = j))
abbrev p280c0 := item280 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p280c1 := item280 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p280c2 := item280 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item281 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀e p j, ∃c, S c ∧ R e p j c)
abbrev p281c0 := item281 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p281c1 := item281 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p281c2 := item281 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item282 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c → (∀ p : Bool, R e p j c))
abbrev p282c0 := item282 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p282c1 := item282 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p282c2 := item282 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item283 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ j : Bool, ∃ c : Bool, S c ∧ ∀ p : Bool, R e p j c)
abbrev p283c0 := item283 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p283c1 := item283 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p283c2 := item283 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item284 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ v : Bool, ∀ q : Bool, ∃ x : Bool, ∀ c : Bool, ∀ g : Bool, ¬ (R c q g v x))
abbrev p284c0 := item284 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p284c1 := item284 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p284c2 := item284 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p284c3 := item284 (fun x0 x1 x2 x3 y => y ≠ x3)
def item285 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ g : Bool, ∀ v : Bool, ∃ x : Bool, (∀ q : Bool, ¬ R c q g v x))
abbrev p285c0 := item285 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p285c1 := item285 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p285c2 := item285 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p285c3 := item285 (fun x0 x1 x2 x3 y => y ≠ x3)
def item286 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∃ x : Bool, ∀ q : Bool, ∀ g : Bool, ∀ v : Bool, ¬ (R c q g v x))
abbrev p286c0 := item286 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p286c1 := item286 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p286c2 := item286 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p286c3 := item286 (fun x0 x1 x2 x3 y => y ≠ x3)
def item287 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∀ c : Bool, ∀ q : Bool, ∀ v : Bool, ∃ x : Bool, (∀ g : Bool, ¬ R c q g v x))
abbrev p287c0 := item287 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p287c1 := item287 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p287c2 := item287 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p287c3 := item287 (fun x0 x1 x2 x3 y => y ≠ x3)
theorem result_p264c0 : p264c0 := by simp [p264c0,item264,Bool.forall_bool,Bool.exists_bool]
theorem result_p264c1 : p264c1 := by simp [p264c1,item264,Bool.forall_bool,Bool.exists_bool]
theorem result_p264c2 : p264c2 := by simp [p264c2,item264,Bool.forall_bool,Bool.exists_bool]
theorem result_p265c0 : ¬ p265c0 := by simp [p265c0,item265,Bool.forall_bool,Bool.exists_bool]
theorem result_p265c1 : p265c1 := by simp [p265c1,item265,Bool.forall_bool,Bool.exists_bool]
theorem result_p265c2 : ¬ p265c2 := by simp [p265c2,item265,Bool.forall_bool,Bool.exists_bool]
theorem result_p266c0 : p266c0 := by simp [p266c0,item266,Bool.forall_bool,Bool.exists_bool]
theorem result_p266c1 : ¬ p266c1 := by simp [p266c1,item266,Bool.forall_bool,Bool.exists_bool]
theorem result_p266c2 : p266c2 := by simp [p266c2,item266,Bool.forall_bool,Bool.exists_bool]
theorem result_p267c0 : p267c0 := by simp [p267c0,item267,Bool.forall_bool,Bool.exists_bool]
theorem result_p267c1 : ¬ p267c1 := by simp [p267c1,item267,Bool.forall_bool,Bool.exists_bool]
theorem result_p267c2 : p267c2 := by simp [p267c2,item267,Bool.forall_bool,Bool.exists_bool]
theorem result_p268c0 : p268c0 := by simp [p268c0,item268,Bool.forall_bool,Bool.exists_bool]
theorem result_p268c1 : p268c1 := by simp [p268c1,item268,Bool.forall_bool,Bool.exists_bool]
theorem result_p268c2 : p268c2 := by simp [p268c2,item268,Bool.forall_bool,Bool.exists_bool]
theorem result_p269c0 : p269c0 := by simp [p269c0,item269,Bool.forall_bool,Bool.exists_bool]
theorem result_p269c1 : ¬ p269c1 := by simp [p269c1,item269,Bool.forall_bool,Bool.exists_bool]
theorem result_p269c2 : p269c2 := by simp [p269c2,item269,Bool.forall_bool,Bool.exists_bool]
theorem result_p270c0 : p270c0 := by simp [p270c0,item270,Bool.forall_bool,Bool.exists_bool]
theorem result_p270c1 : p270c1 := by simp [p270c1,item270,Bool.forall_bool,Bool.exists_bool]
theorem result_p270c2 : p270c2 := by simp [p270c2,item270,Bool.forall_bool,Bool.exists_bool]
theorem result_p271c0 : p271c0 := by simp [p271c0,item271,Bool.forall_bool,Bool.exists_bool]
theorem result_p271c1 : p271c1 := by simp [p271c1,item271,Bool.forall_bool,Bool.exists_bool]
theorem result_p271c2 : p271c2 := by simp [p271c2,item271,Bool.forall_bool,Bool.exists_bool]
theorem result_p272c0 : p272c0 := by simp [p272c0,item272,Bool.forall_bool,Bool.exists_bool]
theorem result_p272c1 : p272c1 := by simp [p272c1,item272,Bool.forall_bool,Bool.exists_bool]
theorem result_p272c2 : p272c2 := by simp [p272c2,item272,Bool.forall_bool,Bool.exists_bool]
theorem result_p273c0 : p273c0 := by simp [p273c0,item273,Bool.forall_bool,Bool.exists_bool]
theorem result_p273c1 : p273c1 := by simp [p273c1,item273,Bool.forall_bool,Bool.exists_bool]
theorem result_p273c2 : p273c2 := by simp [p273c2,item273,Bool.forall_bool,Bool.exists_bool]
theorem result_p274c0 : p274c0 := by simp [p274c0,item274,Bool.forall_bool,Bool.exists_bool]
theorem result_p274c1 : p274c1 := by simp [p274c1,item274,Bool.forall_bool,Bool.exists_bool]
theorem result_p274c2 : p274c2 := by simp [p274c2,item274,Bool.forall_bool,Bool.exists_bool]
theorem result_p275c0 : p275c0 := by simp [p275c0,item275,Bool.forall_bool,Bool.exists_bool]
theorem result_p275c1 : p275c1 := by simp [p275c1,item275,Bool.forall_bool,Bool.exists_bool]
theorem result_p275c2 : p275c2 := by simp [p275c2,item275,Bool.forall_bool,Bool.exists_bool]
theorem result_p276c0 : p276c0 := by simp [p276c0,item276,Bool.forall_bool,Bool.exists_bool]
theorem result_p276c1 : p276c1 := by simp [p276c1,item276,Bool.forall_bool,Bool.exists_bool]
theorem result_p276c2 : p276c2 := by simp [p276c2,item276,Bool.forall_bool,Bool.exists_bool]
theorem result_p277c0 : p277c0 := by simp [p277c0,item277,Bool.forall_bool,Bool.exists_bool]
theorem result_p277c1 : p277c1 := by simp [p277c1,item277,Bool.forall_bool,Bool.exists_bool]
theorem result_p277c2 : p277c2 := by simp [p277c2,item277,Bool.forall_bool,Bool.exists_bool]
theorem result_p278c0 : p278c0 := by simp [p278c0,item278,Bool.forall_bool,Bool.exists_bool]
theorem result_p278c1 : ¬ p278c1 := by simp [p278c1,item278,Bool.forall_bool,Bool.exists_bool]
theorem result_p278c2 : p278c2 := by simp [p278c2,item278,Bool.forall_bool,Bool.exists_bool]
theorem result_p279c0 : p279c0 := by simp [p279c0,item279,Bool.forall_bool,Bool.exists_bool]
theorem result_p279c1 : ¬ p279c1 := by simp [p279c1,item279,Bool.forall_bool,Bool.exists_bool]
theorem result_p279c2 : p279c2 := by simp [p279c2,item279,Bool.forall_bool,Bool.exists_bool]
theorem result_p280c0 : p280c0 := by simp [p280c0,item280,Bool.forall_bool,Bool.exists_bool]
theorem result_p280c1 : p280c1 := by simp [p280c1,item280,Bool.forall_bool,Bool.exists_bool]
theorem result_p280c2 : p280c2 := by simp [p280c2,item280,Bool.forall_bool,Bool.exists_bool]
theorem result_p281c0 : p281c0 := by simp [p281c0,item281,Bool.forall_bool,Bool.exists_bool]
theorem result_p281c1 : p281c1 := by simp [p281c1,item281,Bool.forall_bool,Bool.exists_bool]
theorem result_p281c2 : p281c2 := by simp [p281c2,item281,Bool.forall_bool,Bool.exists_bool]
theorem result_p282c0 : p282c0 := by simp [p282c0,item282,Bool.forall_bool,Bool.exists_bool]
theorem result_p282c1 : ¬ p282c1 := by simp [p282c1,item282,Bool.forall_bool,Bool.exists_bool]
theorem result_p282c2 : p282c2 := by simp [p282c2,item282,Bool.forall_bool,Bool.exists_bool]
theorem result_p283c0 : p283c0 := by simp [p283c0,item283,Bool.forall_bool,Bool.exists_bool]
theorem result_p283c1 : ¬ p283c1 := by simp [p283c1,item283,Bool.forall_bool,Bool.exists_bool]
theorem result_p283c2 : p283c2 := by simp [p283c2,item283,Bool.forall_bool,Bool.exists_bool]
theorem result_p284c0 : ¬ p284c0 := by simp [p284c0,item284,Bool.forall_bool,Bool.exists_bool]
theorem result_p284c1 : p284c1 := by simp [p284c1,item284,Bool.forall_bool,Bool.exists_bool]
theorem result_p284c2 : ¬ p284c2 := by simp [p284c2,item284,Bool.forall_bool,Bool.exists_bool]
theorem result_p284c3 : p284c3 := by simp [p284c3,item284,Bool.forall_bool,Bool.exists_bool]
theorem result_p285c0 : p285c0 := by simp [p285c0,item285,Bool.forall_bool,Bool.exists_bool]
theorem result_p285c1 : ¬ p285c1 := by simp [p285c1,item285,Bool.forall_bool,Bool.exists_bool]
theorem result_p285c2 : p285c2 := by simp [p285c2,item285,Bool.forall_bool,Bool.exists_bool]
theorem result_p285c3 : p285c3 := by simp [p285c3,item285,Bool.forall_bool,Bool.exists_bool]
theorem result_p286c0 : p286c0 := by simp [p286c0,item286,Bool.forall_bool,Bool.exists_bool]
theorem result_p286c1 : ¬ p286c1 := by simp [p286c1,item286,Bool.forall_bool,Bool.exists_bool]
theorem result_p286c2 : ¬ p286c2 := by simp [p286c2,item286,Bool.forall_bool,Bool.exists_bool]
theorem result_p286c3 : ¬ p286c3 := by simp [p286c3,item286,Bool.forall_bool,Bool.exists_bool]
theorem result_p287c0 : p287c0 := by simp [p287c0,item287,Bool.forall_bool,Bool.exists_bool]
theorem result_p287c1 : p287c1 := by simp [p287c1,item287,Bool.forall_bool,Bool.exists_bool]
theorem result_p287c2 : ¬ p287c2 := by simp [p287c2,item287,Bool.forall_bool,Bool.exists_bool]
theorem result_p287c3 : p287c3 := by simp [p287c3,item287,Bool.forall_bool,Bool.exists_bool]
