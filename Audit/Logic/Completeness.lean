import Audit.Logic.Tableau
import Audit.Argument

/-! Completitud de los tableaux para la consecuencia de LP. -/
namespace Audit.LP

variable {α : Type}

def Complete (Γ Δ : List (Normal α)) : Prop :=
  ∀ ⦃G D⦄, Unsat G D Γ Δ → Closed G D Γ Δ

variable {Γ Δ : List (Normal α)}

theorem Complete.left (p : Normal α) (h : Complete Γ Δ) : Complete (p::Γ) Δ := by
  induction p generalizing Γ with
  | lit l =>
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
    rw [all_cons,all_cons] at ha
    apply hn v hg hd _ hb
    rw [all_cons,Normal.read,Bool.and_eq_true]
    exact ⟨⟨ha.1,ha.2.1⟩,ha.2.2⟩
  | either p q hp hq =>
    intro G D hn
    apply Closed.leftEither
    · apply hp h
      intro v hg hd ha hb
      rw [all_cons] at ha
      apply hn v hg hd _ hb
      rw [all_cons,Normal.read,Bool.or_eq_true]
      exact ⟨Or.inl ha.1,ha.2⟩
    · apply hq h
      intro v hg hd ha hb
      rw [all_cons] at ha
      apply hn v hg hd _ hb
      rw [all_cons,Normal.read,Bool.or_eq_true]
      exact ⟨Or.inr ha.1,ha.2⟩

theorem Complete.right (p : Normal α) (h : Complete Γ Δ) : Complete Γ (p::Δ) := by
  induction p generalizing Δ with
  | lit l =>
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
      rw [all_cons] at hb
      apply hn v hg hd ha
      rw [all_cons,Normal.read,Bool.and_eq_false_iff]
      exact ⟨Or.inl hb.1,hb.2⟩
    · apply hq h
      intro v hg hd ha hb
      rw [all_cons] at hb
      apply hn v hg hd ha
      rw [all_cons,Normal.read,Bool.and_eq_false_iff]
      exact ⟨Or.inr hb.1,hb.2⟩
  | either p q hp hq =>
    intro G D hn
    apply Closed.rightEither
    apply hp (hq h)
    intro v hg hd ha hb
    rw [all_cons,all_cons] at hb
    apply hn v hg hd ha
    rw [all_cons,Normal.read,Bool.or_eq_false_iff]
    exact ⟨⟨hb.1,hb.2.1⟩,hb.2.2⟩

theorem tableaux_complete (Γ Δ : List (Normal α)) : Complete Γ Δ := by
  induction Γ with
  | cons p _ ih => exact ih.left p
  | nil =>
    induction Δ with
    | nil => exact fun _ _ => saturated
    | cons p _ ih => exact ih.right p

/-- Derivabilidad sintáctica: se cierra el intento de designar las
premisas y dejar la conclusión sin soporte positivo. -/
def Derives (prem : List (Formula α)) (goal : Formula α) : Prop :=
  Closed [] [] (prem.map (fun p => normalize p true)) [normalize goal true]

theorem designated_norms (v : Valuation α) (prem : List (Formula α)) :
    All (Normal.read v) true (prem.map (fun p => normalize p true)) ↔ Models v prem := by
  simp [All,Models,normalize_positive]

theorem adequacy (prem : List (Formula α)) (goal : Formula α) :
    Derives prem goal ↔ Entails prem goal := by
  constructor
  · intro h v hv
    apply (normalize_positive ..).mp
    cases he : (normalize goal true).read v with
    | true => rfl
    | false =>
      exact (Closed.sound h v all_nil all_nil ((designated_norms ..).mpr hv)
        (all_cons.mpr ⟨he,all_nil⟩)).elim
  · intro h
    apply tableaux_complete
    intro v _ _ hv hn
    have he := (normalize_positive v goal).mpr (h v ((designated_norms ..).mp hv))
    exact Bool.false_ne_true ((all_cons.mp hn).1.symm.trans he)

theorem no_derivation_of_explosion :
    ¬ Derives [.atom true,.neg (.atom true)] (.atom false) :=
  fun h => non_explosion ((adequacy ..).mp h)

open Argument

theorem selection_derivable (c : Comparison) : Derives premises (equality .A c) :=
  (adequacy ..).mpr (choose_equality c)

theorem transfer_underivable (c : Comparison) : ¬ Derives premises (equality .ordinary c) :=
  fun h => conclusion_fails c ((adequacy ..).mp h)

theorem contradiction_insufficient (c : Comparison) :
    ¬ Derives (separation .A c :: premises) (equality .ordinary c) :=
  fun h => even_with_contradiction c ((adequacy ..).mp h)

end Audit.LP
