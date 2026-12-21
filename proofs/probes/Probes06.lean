import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item144 (R : Bool → Bool → Bool → Bool → Bool → Prop) : Prop := (∃ d : Bool, ∀ t z c l : Bool, ¬ (R t z c l d))
abbrev p144c0 := item144 (fun x0 x1 x2 x3 y => y ≠ x0)
abbrev p144c1 := item144 (fun x0 x1 x2 x3 y => y ≠ x1)
abbrev p144c2 := item144 (fun x0 x1 x2 x3 y => y ≠ x2)
abbrev p144c3 := item144 (fun x0 x1 x2 x3 y => y ≠ x3)
def item145 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ e : Bool, ∀ v : Bool, ∀ b : Bool, ∃ l : Bool, ∀ u : Bool, (R b v e u l) ∧ S l)
abbrev p145c0 := item145 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p145c1 := item145 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p145c2 := item145 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p145c3 := item145 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item146 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, (R b v e u l) ∧ S l)
abbrev p146c0 := item146 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p146c1 := item146 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p146c2 := item146 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p146c3 := item146 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item147 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, ∃ l : Bool, (R b v e u l) ∧ S l)
abbrev p147c0 := item147 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p147c1 := item147 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p147c2 := item147 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p147c3 := item147 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item148 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∃ l : Bool, ∀ u : Bool, R b v e u l ∧ S l)
abbrev p148c0 := item148 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p148c1 := item148 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p148c2 := item148 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p148c3 := item148 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item149 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool), ∃ (u : Bool), (R b v e u l ∧ S l))
abbrev p149c0 := item149 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p149c1 := item149 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p149c2 := item149 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p149c3 := item149 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item150 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (b v e u : Bool), ∃ (l : Bool), (R b v e u l) ∧ S l)
abbrev p150c0 := item150 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p150c1 := item150 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p150c2 := item150 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p150c3 := item150 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item151 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (e : Bool) (v : Bool) (b : Bool) (l : Bool) (u : Bool), (R b v e u l) ∧ S l)
abbrev p151c0 := item151 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p151c1 := item151 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p151c2 := item151 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p151c3 := item151 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item152 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, ∀ u : Bool, R b v e u l ∧ S l)
abbrev p152c0 := item152 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p152c1 := item152 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p152c2 := item152 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p152c3 := item152 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item153 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (l : Bool), ∀ (b v e u : Bool), R b v e u l ∧ S l)
abbrev p153c0 := item153 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p153c1 := item153 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p153c2 := item153 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p153c3 := item153 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item154 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool), ∃ (l : Bool), ∀ (b : Bool), ∀ (v : Bool), ∀ (e : Bool), R b v e u l ∧ S l)
abbrev p154c0 := item154 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p154c1 := item154 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p154c2 := item154 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p154c3 := item154 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item155 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, R b v e u l ∧ S l)
abbrev p155c0 := item155 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p155c1 := item155 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p155c2 := item155 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p155c3 := item155 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item156 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, (∀ b v e, R b v e u l) ∧ S l)
abbrev p156c0 := item156 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p156c1 := item156 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p156c2 := item156 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p156c3 := item156 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item157 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, ∀ b v e, R b v e u l ∧ S l)
abbrev p157c0 := item157 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p157c1 := item157 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p157c2 := item157 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p157c3 := item157 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item158 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u : Bool, ∃ l : Bool, ∀ b : Bool, ∀ v : Bool, ∀ e : Bool, (R b v e u l → S l))
abbrev p158c0 := item158 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p158c1 := item158 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p158c2 := item158 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p158c3 := item158 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item159 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool), ∃ (l : Bool), ∀ (b v e : Bool), R b v e u l ∧ S l)
abbrev p159c0 := item159 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p159c1 := item159 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p159c2 := item159 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p159c3 := item159 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item160 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(l : Bool), ∀(b : Bool), ∀(v : Bool), ∀(e : Bool), ∀(u : Bool), R b v e u l ∧ S l)
abbrev p160c0 := item160 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p160c1 := item160 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p160c2 := item160 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p160c3 := item160 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item161 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (u : Bool), ∃ (l : Bool), ∀ (b : Bool) (v : Bool) (e : Bool), R b v e u l ∧ S l)
abbrev p161c0 := item161 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p161c1 := item161 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p161c2 := item161 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p161c3 := item161 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item162 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ u, ∃ l, ∀ b v e, R b v e u l ∧ S l ∧ (l ↔ b) ∧ (l ↔ v) ∧ (l ↔ e) ∧ (l → u))
abbrev p162c0 := item162 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p162c1 := item162 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p162c2 := item162 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p162c3 := item162 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item163 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (l : Bool), ∀ (b v e u : Bool), (R b v e u l) ∧ S l)
abbrev p163c0 := item163 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p163c1 := item163 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p163c2 := item163 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p163c3 := item163 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item164 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, (S p ∧ R q d t m p))
abbrev p164c0 := item164 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p164c1 := item164 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p164c2 := item164 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p164c3 := item164 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item165 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, S p → (R q d t m p))
abbrev p165c0 := item165 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p165c1 := item165 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p165c2 := item165 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p165c3 := item165 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item166 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ t : Bool, ∀ m : Bool, ∀ d : Bool, ∀ q : Bool, ∃ p : Bool, S p ∧ R q d t m p)
abbrev p166c0 := item166 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p166c1 := item166 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p166c2 := item166 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p166c3 := item166 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
def item167 (R : Bool → Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ q : Bool, ∀ d : Bool, ∀ t : Bool, ∃ p : Bool, ∀ m : Bool, S p → (R q d t m p))
abbrev p167c0 := item167 (fun x0 x1 x2 x3 y => y = x0) (fun _ => True)
abbrev p167c1 := item167 (fun x0 x1 x2 x3 y => y = x1) (fun _ => True)
abbrev p167c2 := item167 (fun x0 x1 x2 x3 y => y = x2) (fun _ => True)
abbrev p167c3 := item167 (fun x0 x1 x2 x3 y => y = x3) (fun _ => True)
theorem result_p144c0 : ¬ p144c0 := by simp [p144c0,item144,Bool.forall_bool,Bool.exists_bool]
theorem result_p144c1 : ¬ p144c1 := by simp [p144c1,item144,Bool.forall_bool,Bool.exists_bool]
theorem result_p144c2 : ¬ p144c2 := by simp [p144c2,item144,Bool.forall_bool,Bool.exists_bool]
theorem result_p144c3 : ¬ p144c3 := by simp [p144c3,item144,Bool.forall_bool,Bool.exists_bool]
theorem result_p145c0 : p145c0 := by simp [p145c0,item145,Bool.forall_bool,Bool.exists_bool]
theorem result_p145c1 : p145c1 := by simp [p145c1,item145,Bool.forall_bool,Bool.exists_bool]
theorem result_p145c2 : p145c2 := by simp [p145c2,item145,Bool.forall_bool,Bool.exists_bool]
theorem result_p145c3 : ¬ p145c3 := by simp [p145c3,item145,Bool.forall_bool,Bool.exists_bool]
theorem result_p146c0 : ¬ p146c0 := by simp [p146c0,item146,Bool.forall_bool,Bool.exists_bool]
theorem result_p146c1 : ¬ p146c1 := by simp [p146c1,item146,Bool.forall_bool,Bool.exists_bool]
theorem result_p146c2 : ¬ p146c2 := by simp [p146c2,item146,Bool.forall_bool,Bool.exists_bool]
theorem result_p146c3 : ¬ p146c3 := by simp [p146c3,item146,Bool.forall_bool,Bool.exists_bool]
theorem result_p147c0 : p147c0 := by simp [p147c0,item147,Bool.forall_bool,Bool.exists_bool]
theorem result_p147c1 : p147c1 := by simp [p147c1,item147,Bool.forall_bool,Bool.exists_bool]
theorem result_p147c2 : p147c2 := by simp [p147c2,item147,Bool.forall_bool,Bool.exists_bool]
theorem result_p147c3 : p147c3 := by simp [p147c3,item147,Bool.forall_bool,Bool.exists_bool]
theorem result_p148c0 : p148c0 := by simp [p148c0,item148,Bool.forall_bool,Bool.exists_bool]
theorem result_p148c1 : p148c1 := by simp [p148c1,item148,Bool.forall_bool,Bool.exists_bool]
theorem result_p148c2 : p148c2 := by simp [p148c2,item148,Bool.forall_bool,Bool.exists_bool]
theorem result_p148c3 : ¬ p148c3 := by simp [p148c3,item148,Bool.forall_bool,Bool.exists_bool]
theorem result_p149c0 : ¬ p149c0 := by simp [p149c0,item149,Bool.forall_bool,Bool.exists_bool]
theorem result_p149c1 : ¬ p149c1 := by simp [p149c1,item149,Bool.forall_bool,Bool.exists_bool]
theorem result_p149c2 : ¬ p149c2 := by simp [p149c2,item149,Bool.forall_bool,Bool.exists_bool]
theorem result_p149c3 : p149c3 := by simp [p149c3,item149,Bool.forall_bool,Bool.exists_bool]
theorem result_p150c0 : p150c0 := by simp [p150c0,item150,Bool.forall_bool,Bool.exists_bool]
theorem result_p150c1 : p150c1 := by simp [p150c1,item150,Bool.forall_bool,Bool.exists_bool]
theorem result_p150c2 : p150c2 := by simp [p150c2,item150,Bool.forall_bool,Bool.exists_bool]
theorem result_p150c3 : p150c3 := by simp [p150c3,item150,Bool.forall_bool,Bool.exists_bool]
theorem result_p151c0 : ¬ p151c0 := by simp [p151c0,item151,Bool.forall_bool,Bool.exists_bool]
theorem result_p151c1 : ¬ p151c1 := by simp [p151c1,item151,Bool.forall_bool,Bool.exists_bool]
theorem result_p151c2 : ¬ p151c2 := by simp [p151c2,item151,Bool.forall_bool,Bool.exists_bool]
theorem result_p151c3 : ¬ p151c3 := by simp [p151c3,item151,Bool.forall_bool,Bool.exists_bool]
theorem result_p152c0 : ¬ p152c0 := by simp [p152c0,item152,Bool.forall_bool,Bool.exists_bool]
theorem result_p152c1 : ¬ p152c1 := by simp [p152c1,item152,Bool.forall_bool,Bool.exists_bool]
theorem result_p152c2 : ¬ p152c2 := by simp [p152c2,item152,Bool.forall_bool,Bool.exists_bool]
theorem result_p152c3 : ¬ p152c3 := by simp [p152c3,item152,Bool.forall_bool,Bool.exists_bool]
theorem result_p153c0 : ¬ p153c0 := by simp [p153c0,item153,Bool.forall_bool,Bool.exists_bool]
theorem result_p153c1 : ¬ p153c1 := by simp [p153c1,item153,Bool.forall_bool,Bool.exists_bool]
theorem result_p153c2 : ¬ p153c2 := by simp [p153c2,item153,Bool.forall_bool,Bool.exists_bool]
theorem result_p153c3 : ¬ p153c3 := by simp [p153c3,item153,Bool.forall_bool,Bool.exists_bool]
theorem result_p154c0 : ¬ p154c0 := by simp [p154c0,item154,Bool.forall_bool,Bool.exists_bool]
theorem result_p154c1 : ¬ p154c1 := by simp [p154c1,item154,Bool.forall_bool,Bool.exists_bool]
theorem result_p154c2 : ¬ p154c2 := by simp [p154c2,item154,Bool.forall_bool,Bool.exists_bool]
theorem result_p154c3 : p154c3 := by simp [p154c3,item154,Bool.forall_bool,Bool.exists_bool]
theorem result_p155c0 : ¬ p155c0 := by simp [p155c0,item155,Bool.forall_bool,Bool.exists_bool]
theorem result_p155c1 : ¬ p155c1 := by simp [p155c1,item155,Bool.forall_bool,Bool.exists_bool]
theorem result_p155c2 : ¬ p155c2 := by simp [p155c2,item155,Bool.forall_bool,Bool.exists_bool]
theorem result_p155c3 : p155c3 := by simp [p155c3,item155,Bool.forall_bool,Bool.exists_bool]
theorem result_p156c0 : ¬ p156c0 := by simp [p156c0,item156,Bool.forall_bool,Bool.exists_bool]
theorem result_p156c1 : ¬ p156c1 := by simp [p156c1,item156,Bool.forall_bool,Bool.exists_bool]
theorem result_p156c2 : ¬ p156c2 := by simp [p156c2,item156,Bool.forall_bool,Bool.exists_bool]
theorem result_p156c3 : p156c3 := by simp [p156c3,item156,Bool.forall_bool,Bool.exists_bool]
theorem result_p157c0 : ¬ p157c0 := by simp [p157c0,item157,Bool.forall_bool,Bool.exists_bool]
theorem result_p157c1 : ¬ p157c1 := by simp [p157c1,item157,Bool.forall_bool,Bool.exists_bool]
theorem result_p157c2 : ¬ p157c2 := by simp [p157c2,item157,Bool.forall_bool,Bool.exists_bool]
theorem result_p157c3 : p157c3 := by simp [p157c3,item157,Bool.forall_bool,Bool.exists_bool]
theorem result_p158c0 : p158c0 := by simp [p158c0,item158,Bool.forall_bool,Bool.exists_bool]
theorem result_p158c1 : p158c1 := by simp [p158c1,item158,Bool.forall_bool,Bool.exists_bool]
theorem result_p158c2 : p158c2 := by simp [p158c2,item158,Bool.forall_bool,Bool.exists_bool]
theorem result_p158c3 : p158c3 := by simp [p158c3,item158,Bool.forall_bool,Bool.exists_bool]
theorem result_p159c0 : ¬ p159c0 := by simp [p159c0,item159,Bool.forall_bool,Bool.exists_bool]
theorem result_p159c1 : ¬ p159c1 := by simp [p159c1,item159,Bool.forall_bool,Bool.exists_bool]
theorem result_p159c2 : ¬ p159c2 := by simp [p159c2,item159,Bool.forall_bool,Bool.exists_bool]
theorem result_p159c3 : p159c3 := by simp [p159c3,item159,Bool.forall_bool,Bool.exists_bool]
theorem result_p160c0 : ¬ p160c0 := by simp [p160c0,item160,Bool.forall_bool,Bool.exists_bool]
theorem result_p160c1 : ¬ p160c1 := by simp [p160c1,item160,Bool.forall_bool,Bool.exists_bool]
theorem result_p160c2 : ¬ p160c2 := by simp [p160c2,item160,Bool.forall_bool,Bool.exists_bool]
theorem result_p160c3 : ¬ p160c3 := by simp [p160c3,item160,Bool.forall_bool,Bool.exists_bool]
theorem result_p161c0 : ¬ p161c0 := by simp [p161c0,item161,Bool.forall_bool,Bool.exists_bool]
theorem result_p161c1 : ¬ p161c1 := by simp [p161c1,item161,Bool.forall_bool,Bool.exists_bool]
theorem result_p161c2 : ¬ p161c2 := by simp [p161c2,item161,Bool.forall_bool,Bool.exists_bool]
theorem result_p161c3 : p161c3 := by simp [p161c3,item161,Bool.forall_bool,Bool.exists_bool]
theorem result_p162c0 : ¬ p162c0 := by simp [p162c0,item162,Bool.forall_bool,Bool.exists_bool]
theorem result_p162c1 : ¬ p162c1 := by simp [p162c1,item162,Bool.forall_bool,Bool.exists_bool]
theorem result_p162c2 : ¬ p162c2 := by simp [p162c2,item162,Bool.forall_bool,Bool.exists_bool]
theorem result_p162c3 : ¬ p162c3 := by simp [p162c3,item162,Bool.forall_bool,Bool.exists_bool]
theorem result_p163c0 : ¬ p163c0 := by simp [p163c0,item163,Bool.forall_bool,Bool.exists_bool]
theorem result_p163c1 : ¬ p163c1 := by simp [p163c1,item163,Bool.forall_bool,Bool.exists_bool]
theorem result_p163c2 : ¬ p163c2 := by simp [p163c2,item163,Bool.forall_bool,Bool.exists_bool]
theorem result_p163c3 : ¬ p163c3 := by simp [p163c3,item163,Bool.forall_bool,Bool.exists_bool]
theorem result_p164c0 : p164c0 := by simp [p164c0,item164,Bool.forall_bool,Bool.exists_bool]
theorem result_p164c1 : p164c1 := by simp [p164c1,item164,Bool.forall_bool,Bool.exists_bool]
theorem result_p164c2 : p164c2 := by simp [p164c2,item164,Bool.forall_bool,Bool.exists_bool]
theorem result_p164c3 : p164c3 := by simp [p164c3,item164,Bool.forall_bool,Bool.exists_bool]
theorem result_p165c0 : p165c0 := by simp [p165c0,item165,Bool.forall_bool,Bool.exists_bool]
theorem result_p165c1 : p165c1 := by simp [p165c1,item165,Bool.forall_bool,Bool.exists_bool]
theorem result_p165c2 : p165c2 := by simp [p165c2,item165,Bool.forall_bool,Bool.exists_bool]
theorem result_p165c3 : p165c3 := by simp [p165c3,item165,Bool.forall_bool,Bool.exists_bool]
theorem result_p166c0 : p166c0 := by simp [p166c0,item166,Bool.forall_bool,Bool.exists_bool]
theorem result_p166c1 : p166c1 := by simp [p166c1,item166,Bool.forall_bool,Bool.exists_bool]
theorem result_p166c2 : p166c2 := by simp [p166c2,item166,Bool.forall_bool,Bool.exists_bool]
theorem result_p166c3 : p166c3 := by simp [p166c3,item166,Bool.forall_bool,Bool.exists_bool]
theorem result_p167c0 : p167c0 := by simp [p167c0,item167,Bool.forall_bool,Bool.exists_bool]
theorem result_p167c1 : p167c1 := by simp [p167c1,item167,Bool.forall_bool,Bool.exists_bool]
theorem result_p167c2 : p167c2 := by simp [p167c2,item167,Bool.forall_bool,Bool.exists_bool]
theorem result_p167c3 : ¬ p167c3 := by simp [p167c3,item167,Bool.forall_bool,Bool.exists_bool]
