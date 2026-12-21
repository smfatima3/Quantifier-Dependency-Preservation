import Std
set_option autoImplicit false
set_option linter.unusedVariables false
def item216 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ c : Bool, ∃ u : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
abbrev p216c0 := item216 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p216c1 := item216 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p216c2 := item216 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item217 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∀ c : Bool, ∀ v : Bool, ∃ u : Bool, (R c k v u) ∧ S u)
abbrev p217c0 := item217 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p217c1 := item217 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p217c2 := item217 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item218 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ k : Bool, ∃ u : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
abbrev p218c0 := item218 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p218c1 := item218 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p218c2 := item218 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item219 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, (R c k v u) ∧ S u)
abbrev p219c0 := item219 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p219c1 := item219 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p219c2 := item219 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item220 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ c : Bool, ∀ k : Bool, ∃ u : Bool, ∀ v : Bool, R c k v u ∧ S u)
abbrev p220c0 := item220 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p220c1 := item220 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p220c2 := item220 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item221 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool) (c : Bool), ∃ (u : Bool), ∀ (v : Bool), R c k v u ∧ S u)
abbrev p221c0 := item221 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p221c1 := item221 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p221c2 := item221 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item222 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c : Bool), ∀ (v : Bool), (R c k v u) ∧ S u)
abbrev p222c0 := item222 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p222c1 := item222 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p222c2 := item222 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item223 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c : Bool, ∀ v : Bool, R c k v u ∧ S u)
abbrev p223c0 := item223 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p223c1 := item223 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p223c2 := item223 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item224 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (c : Bool) (k : Bool) (v : Bool) (u : Bool), R c k v u ∧ S u)
abbrev p224c0 := item224 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p224c1 := item224 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p224c2 := item224 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item225 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), ∀ (c k v : Bool), R c k v u ∧ S u)
abbrev p225c0 := item225 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p225c1 := item225 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p225c2 := item225 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item226 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), R c k v u ∧ S u)
abbrev p226c0 := item226 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p226c1 := item226 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p226c2 := item226 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item227 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c v : Bool, R c k v u ∧ S u)
abbrev p227c0 := item227 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p227c1 := item227 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p227c2 := item227 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item228 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u, (∀ c k v, R c k v u) ∧ S u)
abbrev p228c0 := item228 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p228c1 := item228 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p228c2 := item228 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item229 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), (∀ (c k v : Bool), R c k v u) ∧ S u)
abbrev p229c0 := item229 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p229c1 := item229 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p229c2 := item229 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item230 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), (∀ (c v : Bool), R c k v u) ∧ S u)
abbrev p230c0 := item230 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p230c1 := item230 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p230c2 := item230 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item231 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀k, ∃u, ∀c, ∀v, R c k v u ∧ S u)
abbrev p231c0 := item231 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p231c1 := item231 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p231c2 := item231 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item232 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ u : Bool, ∀ c : Bool, ∀ k : Bool, ∀ v : Bool, R c k v u ∧ S u)
abbrev p232c0 := item232 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p232c1 := item232 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p232c2 := item232 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item233 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k, ∃ u, ∀ c, ∀ v, (R c k v u) ∧ S u)
abbrev p233c0 := item233 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p233c1 := item233 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p233c2 := item233 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item234 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k, ∃ u, ∀ c v, R c k v u ∧ S u)
abbrev p234c0 := item234 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p234c1 := item234 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p234c2 := item234 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item235 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ k : Bool, ∃ u : Bool, ∀ c v : Bool, R c k v u ∧ S u ∧ (∀ k' : Bool, R c k' v u ∧ S u))
abbrev p235c0 := item235 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p235c1 := item235 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p235c2 := item235 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item236 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
abbrev p236c0 := item236 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p236c1 := item236 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p236c2 := item236 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item237 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃(u : Bool), ∀(c : Bool), ∀(k : Bool), ∀(v : Bool), (R c k v u) ∧ (S u) ∧ (u ≠ c) ∧ (u ≠ k) ∧ (u ≠ v))
abbrev p237c0 := item237 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p237c1 := item237 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p237c2 := item237 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item238 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∀ (k : Bool), ∃ (u : Bool), ∀ (c : Bool), ∀ (v : Bool), R c k v u ∧ S u ∧ u ≠ c ∧ u ≠ k ∧ u ≠ v)
abbrev p238c0 := item238 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p238c1 := item238 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p238c2 := item238 (fun x0 x1 x2 y => y = x2) (fun _ => True)
def item239 (R : Bool → Bool → Bool → Bool → Prop) (S : Bool → Prop) : Prop := (∃ (u : Bool), (∀ (c : Bool), ∀ (k : Bool), ∀ (v : Bool), R c k v u) ∧ S u)
abbrev p239c0 := item239 (fun x0 x1 x2 y => y = x0) (fun _ => True)
abbrev p239c1 := item239 (fun x0 x1 x2 y => y = x1) (fun _ => True)
abbrev p239c2 := item239 (fun x0 x1 x2 y => y = x2) (fun _ => True)
theorem result_p216c0 : p216c0 := by simp [p216c0,item216,Bool.forall_bool,Bool.exists_bool]
theorem result_p216c1 : p216c1 := by simp [p216c1,item216,Bool.forall_bool,Bool.exists_bool]
theorem result_p216c2 : ¬ p216c2 := by simp [p216c2,item216,Bool.forall_bool,Bool.exists_bool]
theorem result_p217c0 : p217c0 := by simp [p217c0,item217,Bool.forall_bool,Bool.exists_bool]
theorem result_p217c1 : p217c1 := by simp [p217c1,item217,Bool.forall_bool,Bool.exists_bool]
theorem result_p217c2 : p217c2 := by simp [p217c2,item217,Bool.forall_bool,Bool.exists_bool]
theorem result_p218c0 : p218c0 := by simp [p218c0,item218,Bool.forall_bool,Bool.exists_bool]
theorem result_p218c1 : p218c1 := by simp [p218c1,item218,Bool.forall_bool,Bool.exists_bool]
theorem result_p218c2 : ¬ p218c2 := by simp [p218c2,item218,Bool.forall_bool,Bool.exists_bool]
theorem result_p219c0 : ¬ p219c0 := by simp [p219c0,item219,Bool.forall_bool,Bool.exists_bool]
theorem result_p219c1 : p219c1 := by simp [p219c1,item219,Bool.forall_bool,Bool.exists_bool]
theorem result_p219c2 : ¬ p219c2 := by simp [p219c2,item219,Bool.forall_bool,Bool.exists_bool]
theorem result_p220c0 : p220c0 := by simp [p220c0,item220,Bool.forall_bool,Bool.exists_bool]
theorem result_p220c1 : p220c1 := by simp [p220c1,item220,Bool.forall_bool,Bool.exists_bool]
theorem result_p220c2 : ¬ p220c2 := by simp [p220c2,item220,Bool.forall_bool,Bool.exists_bool]
theorem result_p221c0 : p221c0 := by simp [p221c0,item221,Bool.forall_bool,Bool.exists_bool]
theorem result_p221c1 : p221c1 := by simp [p221c1,item221,Bool.forall_bool,Bool.exists_bool]
theorem result_p221c2 : ¬ p221c2 := by simp [p221c2,item221,Bool.forall_bool,Bool.exists_bool]
theorem result_p222c0 : ¬ p222c0 := by simp [p222c0,item222,Bool.forall_bool,Bool.exists_bool]
theorem result_p222c1 : p222c1 := by simp [p222c1,item222,Bool.forall_bool,Bool.exists_bool]
theorem result_p222c2 : ¬ p222c2 := by simp [p222c2,item222,Bool.forall_bool,Bool.exists_bool]
theorem result_p223c0 : ¬ p223c0 := by simp [p223c0,item223,Bool.forall_bool,Bool.exists_bool]
theorem result_p223c1 : p223c1 := by simp [p223c1,item223,Bool.forall_bool,Bool.exists_bool]
theorem result_p223c2 : ¬ p223c2 := by simp [p223c2,item223,Bool.forall_bool,Bool.exists_bool]
theorem result_p224c0 : ¬ p224c0 := by simp [p224c0,item224,Bool.forall_bool,Bool.exists_bool]
theorem result_p224c1 : ¬ p224c1 := by simp [p224c1,item224,Bool.forall_bool,Bool.exists_bool]
theorem result_p224c2 : ¬ p224c2 := by simp [p224c2,item224,Bool.forall_bool,Bool.exists_bool]
theorem result_p225c0 : ¬ p225c0 := by simp [p225c0,item225,Bool.forall_bool,Bool.exists_bool]
theorem result_p225c1 : ¬ p225c1 := by simp [p225c1,item225,Bool.forall_bool,Bool.exists_bool]
theorem result_p225c2 : ¬ p225c2 := by simp [p225c2,item225,Bool.forall_bool,Bool.exists_bool]
theorem result_p226c0 : ¬ p226c0 := by simp [p226c0,item226,Bool.forall_bool,Bool.exists_bool]
theorem result_p226c1 : ¬ p226c1 := by simp [p226c1,item226,Bool.forall_bool,Bool.exists_bool]
theorem result_p226c2 : ¬ p226c2 := by simp [p226c2,item226,Bool.forall_bool,Bool.exists_bool]
theorem result_p227c0 : ¬ p227c0 := by simp [p227c0,item227,Bool.forall_bool,Bool.exists_bool]
theorem result_p227c1 : p227c1 := by simp [p227c1,item227,Bool.forall_bool,Bool.exists_bool]
theorem result_p227c2 : ¬ p227c2 := by simp [p227c2,item227,Bool.forall_bool,Bool.exists_bool]
theorem result_p228c0 : ¬ p228c0 := by simp [p228c0,item228,Bool.forall_bool,Bool.exists_bool]
theorem result_p228c1 : ¬ p228c1 := by simp [p228c1,item228,Bool.forall_bool,Bool.exists_bool]
theorem result_p228c2 : ¬ p228c2 := by simp [p228c2,item228,Bool.forall_bool,Bool.exists_bool]
theorem result_p229c0 : ¬ p229c0 := by simp [p229c0,item229,Bool.forall_bool,Bool.exists_bool]
theorem result_p229c1 : ¬ p229c1 := by simp [p229c1,item229,Bool.forall_bool,Bool.exists_bool]
theorem result_p229c2 : ¬ p229c2 := by simp [p229c2,item229,Bool.forall_bool,Bool.exists_bool]
theorem result_p230c0 : ¬ p230c0 := by simp [p230c0,item230,Bool.forall_bool,Bool.exists_bool]
theorem result_p230c1 : p230c1 := by simp [p230c1,item230,Bool.forall_bool,Bool.exists_bool]
theorem result_p230c2 : ¬ p230c2 := by simp [p230c2,item230,Bool.forall_bool,Bool.exists_bool]
theorem result_p231c0 : ¬ p231c0 := by simp [p231c0,item231,Bool.forall_bool,Bool.exists_bool]
theorem result_p231c1 : p231c1 := by simp [p231c1,item231,Bool.forall_bool,Bool.exists_bool]
theorem result_p231c2 : ¬ p231c2 := by simp [p231c2,item231,Bool.forall_bool,Bool.exists_bool]
theorem result_p232c0 : ¬ p232c0 := by simp [p232c0,item232,Bool.forall_bool,Bool.exists_bool]
theorem result_p232c1 : ¬ p232c1 := by simp [p232c1,item232,Bool.forall_bool,Bool.exists_bool]
theorem result_p232c2 : ¬ p232c2 := by simp [p232c2,item232,Bool.forall_bool,Bool.exists_bool]
theorem result_p233c0 : ¬ p233c0 := by simp [p233c0,item233,Bool.forall_bool,Bool.exists_bool]
theorem result_p233c1 : p233c1 := by simp [p233c1,item233,Bool.forall_bool,Bool.exists_bool]
theorem result_p233c2 : ¬ p233c2 := by simp [p233c2,item233,Bool.forall_bool,Bool.exists_bool]
theorem result_p234c0 : ¬ p234c0 := by simp [p234c0,item234,Bool.forall_bool,Bool.exists_bool]
theorem result_p234c1 : p234c1 := by simp [p234c1,item234,Bool.forall_bool,Bool.exists_bool]
theorem result_p234c2 : ¬ p234c2 := by simp [p234c2,item234,Bool.forall_bool,Bool.exists_bool]
theorem result_p235c0 : ¬ p235c0 := by simp [p235c0,item235,Bool.forall_bool,Bool.exists_bool]
theorem result_p235c1 : ¬ p235c1 := by simp [p235c1,item235,Bool.forall_bool,Bool.exists_bool]
theorem result_p235c2 : ¬ p235c2 := by simp [p235c2,item235,Bool.forall_bool,Bool.exists_bool]
theorem result_p236c0 : ¬ p236c0 := by simp [p236c0,item236,Bool.forall_bool,Bool.exists_bool]
theorem result_p236c1 : ¬ p236c1 := by simp [p236c1,item236,Bool.forall_bool,Bool.exists_bool]
theorem result_p236c2 : ¬ p236c2 := by simp [p236c2,item236,Bool.forall_bool,Bool.exists_bool]
theorem result_p237c0 : ¬ p237c0 := by simp [p237c0,item237,Bool.forall_bool,Bool.exists_bool]
theorem result_p237c1 : ¬ p237c1 := by simp [p237c1,item237,Bool.forall_bool,Bool.exists_bool]
theorem result_p237c2 : ¬ p237c2 := by simp [p237c2,item237,Bool.forall_bool,Bool.exists_bool]
theorem result_p238c0 : ¬ p238c0 := by simp [p238c0,item238,Bool.forall_bool,Bool.exists_bool]
theorem result_p238c1 : ¬ p238c1 := by simp [p238c1,item238,Bool.forall_bool,Bool.exists_bool]
theorem result_p238c2 : ¬ p238c2 := by simp [p238c2,item238,Bool.forall_bool,Bool.exists_bool]
theorem result_p239c0 : ¬ p239c0 := by simp [p239c0,item239,Bool.forall_bool,Bool.exists_bool]
theorem result_p239c1 : ¬ p239c1 := by simp [p239c1,item239,Bool.forall_bool,Bool.exists_bool]
theorem result_p239c2 : ¬ p239c2 := by simp [p239c2,item239,Bool.forall_bool,Bool.exists_bool]
