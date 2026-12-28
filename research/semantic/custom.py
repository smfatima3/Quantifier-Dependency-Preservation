"""Direct proofs for the exceptions to definitional equality and Boolean simplification."""
def custom(a,b):
    if b=='64':
        return """  constructor
  · rintro ⟨v, h⟩
    have e : ∀ i j, R v i = R v j := by
      intro i j
      funext p q
      exact propext ⟨fun _ => h j p q, fun _ => h i p q⟩
    exact ⟨v,h,e,e,e⟩
  · rintro ⟨v,h,_⟩
    exact ⟨v,h⟩"""
    if b in ('52','53','54'):
        return """  constructor
  · intro h
    exact False.elim (h (fun _ _ _ _ => False) false false false false)
  · rintro ⟨b,h⟩
    have v := h b b b
    simp at v"""
    if b in ('72','73'):
        pos=b=='72'
        return """  classical
  constructor
  · intro h
    let f := fun c d b => Classical.choose (h c d b)
    have e : ∀ c d b, R c d b (f c d b) ∧ S (f c d b) :=
      fun c d b => Classical.choose_spec (h c d b)
"""+("""    exact ⟨f, fun c d b => (e c d b).1, fun c d b => (e c d b).2⟩
  · rintro ⟨f,h,s⟩ c d b
    exact ⟨f c d b,h c d b,s c d b⟩""" if pos else """    exact ⟨f,e⟩
  · rintro ⟨f,h⟩ c d b
    exact ⟨f c d b,h c d b⟩""")
    if b=='94':
        return """  classical
  constructor
  · intro h v b a _
    exact ⟨fun x y z k => Classical.choose (h x y z k),
      fun k => Classical.choose_spec (h v b a k)⟩
  · intro h v b a k
    obtain ⟨f,hf⟩ := h v b a k
    exact ⟨f v b a k, hf k⟩"""
    if b in ('98','101'):
        return """  constructor <;> rintro ⟨d,h⟩ <;> exact ⟨d, fun a b c e => h e c b a⟩"""
    if b=='106':
        return """  simp [item5,item106]"""
    if a=='253' and b in ('266','267','278','279','282'):
        return """  constructor
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun s p => hc p s⟩
  · intro h e j
    obtain ⟨c,hc⟩ := h e j
    exact ⟨c,fun p s => hc s p⟩"""
    if b=='307':
        return """  constructor
  · rintro ⟨y,h⟩
    exact ⟨y,fun u q j x s => ⟨h u q j x s, fun r _ => h u r j x s⟩⟩
  · rintro ⟨y,h⟩
    exact ⟨y,fun u q j x s => (h u q j x s).1⟩"""
    if b=='302':
        return """  constructor <;> intro h <;>
    exact False.elim ((h (fun _ _ _ _ _ => False) (fun _ => True)
      false false false false false).1 True.intro)"""
    if b=='328':
        return """  constructor
  · rintro ⟨e,h⟩
    exact ⟨e,fun s p d x b => h p d x b s⟩
  · rintro ⟨e,h⟩
    exact ⟨e,fun p d x b s => h s p d x b⟩"""
