import Audit.Logic.Tableau

/-! Completitud de los tableaux en un diagrama de sucesores finitos. -/
namespace Audit.Modal

variable {L : Type}

def Complete (Γ Δ : List (Normal L)) : Prop :=
  ∀ ⦃G D⦄, Unsat G D Γ Δ → Closed G D Γ Δ

variable {Γ Δ : List (Normal L)}

theorem Complete.left (p : Normal L) (h : Complete Γ Δ) : Complete (p::Γ) Δ := by
  induction p generalizing Γ with
  | top =>
    intro G D hn
    exact .leftTop (h (fun v g d ha hb => hn v g d (all_cons.mpr ⟨trivial,ha⟩) hb))
  | bot => exact fun _ _ _ => .leftBot
  | lit =>
    intro G D hn
    apply Closed.leftLit
    apply h
    intro v hg hd ha hb
    obtain ⟨hl,hg'⟩ := all_cons.mp hg
    exact hn v hg' hd (all_cons.mpr ⟨hl,ha⟩) hb
  | both p q hp hq =>
    intro G D hn
    apply Closed.leftBoth
    apply hp (hq h)
    intro v hg hd ha hb
    obtain ⟨a,b⟩ := all_cons.mp ha
    obtain ⟨b,c⟩ := all_cons.mp b
    exact hn v hg hd (all_cons.mpr ⟨⟨a,b⟩,c⟩) hb
  | either p q hp hq =>
    intro G D hn
    apply Closed.leftEither
    · apply hp h
      intro v hg hd ha hb
      obtain ⟨a,b⟩ := all_cons.mp ha
      exact hn v hg hd (all_cons.mpr ⟨Or.inl a,b⟩) hb
    · apply hq h
      intro v hg hd ha hb
      obtain ⟨a,b⟩ := all_cons.mp ha
      exact hn v hg hd (all_cons.mpr ⟨Or.inr a,b⟩) hb

theorem Complete.right (p : Normal L) (h : Complete Γ Δ) : Complete Γ (p::Δ) := by
  induction p generalizing Δ with
  | top => exact fun _ _ _ => .rightTop
  | bot =>
    intro G D hn
    exact .rightBot (h (fun v g d ha hb => hn v g d ha (all_cons.mpr ⟨id,hb⟩)))
  | lit =>
    intro G D hn
    apply Closed.rightLit
    apply h
    intro v hg hd ha hb
    obtain ⟨hl,hd'⟩ := all_cons.mp hd
    exact hn v hg hd' ha (all_cons.mpr ⟨hl,hb⟩)
  | both p q hp hq =>
    intro G D hn
    apply Closed.rightBoth
    · apply hp h
      intro v hg hd ha hb
      obtain ⟨a,b⟩ := all_cons.mp hb
      exact hn v hg hd ha (all_cons.mpr ⟨fun y => a y.1,b⟩)
    · apply hq h
      intro v hg hd ha hb
      obtain ⟨a,b⟩ := all_cons.mp hb
      exact hn v hg hd ha (all_cons.mpr ⟨fun y => a y.2,b⟩)
  | either p q hp hq =>
    intro G D hn
    apply Closed.rightEither
    apply hp (hq h)
    intro v hg hd ha hb
    obtain ⟨a,b⟩ := all_cons.mp hb
    obtain ⟨b,c⟩ := all_cons.mp b
    exact hn v hg hd ha (all_cons.mpr ⟨fun y => y.elim a b,c⟩)

theorem tableaux_complete (Γ Δ : List (Normal L)) : Complete Γ Δ := by
  induction Γ with
  | cons p _ ih => exact ih.left p
  | nil =>
    induction Δ with
    | nil => exact fun _ _ => saturated
    | cons p _ ih => exact ih.right p

variable {α W : Type}

def ProofAt (D : Diagram W) (w : W) (prem : List (Formula α)) (p : Formula α) : Prop :=
  Closed [] [] (prem.map (fun q => normalize D q w true)) [normalize D p w true]

theorem designated_norms (D : Diagram W) (w : W) (v : Valuation W α)
    (prem : List (Formula α)) :
    All (Normal.read (readLiteral v)) (prem.map (fun q => normalize D q w true)) ↔
      Models ⟨D.frame,v⟩ w prem := by
  simp [All,Models,normalize_positive]

theorem local_adequacy (D : Diagram W) (w : W) (prem : List (Formula α)) (p : Formula α) :
    ProofAt D w prem p ↔ ∀ v : Valuation W α, Models ⟨D.frame,v⟩ w prem → Holds ⟨D.frame,v⟩ w p := by
  constructor
  · intro h v hv
    apply (normalize_positive ..).mp
    apply Classical.byContradiction
    intro hn
    exact (Closed.sound h) _ all_nil all_nil ((designated_norms ..).mpr hv)
      (all_cons.mpr ⟨hn,all_nil⟩)
  · intro h
    apply tableaux_complete
    intro r _ _ hp hn
    obtain ⟨v,rfl⟩ := read_surjective r
    exact (all_cons.mp hn).1 ((normalize_positive ..).mpr (h v ((designated_norms ..).mp hp)))

end Audit.Modal
