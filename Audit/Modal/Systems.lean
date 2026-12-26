import Audit.Modal.Laws

/-!
Se cuantifica sobre relaciones de consecuencia del lenguaje objeto. Ninguna
definición de sistema lógico menciona una clase de complejidad. Las condiciones
de estructura se declaran por separado de la corrección en un modelo.
-/
namespace Audit.Modal

variable {α W : Type}

def Paraconsistent (R : Relation α) : Prop :=
  ∃ p q, ¬ R [p,.neg p] q

def SoundIn (R : Relation α) (M : Model W α) : Prop :=
  ∀ ⦃Γ p⦄, R Γ p → ValidIn M Γ p

def Substitution (R : Relation α) : Prop :=
  ∀ (σ : α → Formula α) ⦃Γ p⦄, R Γ p → R (Γ.map (Formula.subst σ)) (p.subst σ)

structure Tarski (R : Relation α) : Prop where
  assumption : ∀ ⦃Γ p⦄, p ∈ Γ → R Γ p
  weakening : ∀ ⦃Γ Δ p⦄, Γ ⊆ Δ → R Γ p → R Δ p
  cut : ∀ ⦃Γ Δ p⦄, (∀ q ∈ Δ, R Γ q) → R Δ p → R Γ p

/-- Una clase de sistemas más exigente que la mera no explosión. -/
structure System (R : Relation α) : Prop where
  consequence : Tarski R
  substitution : Substitution R
  extension : ∀ ⦃Γ p⦄, Entails Γ p → R Γ p
  nonexplosive : Paraconsistent R

/-- La modalidad puede distinguir posibilidad de actualidad. -/
def DistinguishesPossibility (R : Relation α) : Prop :=
  ∃ p, ¬ R [.dia p] p

/-- Un conjunto de modelos determina una consecuencia estructural si admite
todas las revaluaciones inducidas por sustituciones uniformes. -/
abbrev Family (α : Type) := ∀ {U : Type}, Model U α → Prop

def Consequence (C : Family α) : Relation α :=
  fun Γ p => ∀ {U : Type} (M : Model U α), C M → ValidIn M Γ p

def Stable (C : Family α) : Prop :=
  ∀ {U : Type} (M : Model U α), C M → ∀ σ : α → Formula α, C (revalue M σ)

theorem semantic_tarski (C : Family α) : Tarski (Consequence C) where
  assumption := fun _ _ h _ _ _ _ hm => hm _ h
  weakening := fun _ _ _ h k _ M hM w hm => k M hM w fun q hq => hm q (h hq)
  cut := fun _ _ _ h k _ M hM w hm => k M hM w fun q hq => h q hq M hM w hm

theorem semantic_subst {C : Family α} (h : Stable C) : Substitution (Consequence C) := by
  intro σ Γ p hp U M hM w hΓ
  unfold Holds
  rw [eval_subst]
  exact hp (revalue M σ) (h M hM σ) w ((models_subst ..).mp hΓ)

theorem semantic_system {C : Family α} (hs : Stable C) (hn : Paraconsistent (Consequence C)) :
    System (Consequence C) :=
  ⟨semantic_tarski _,semantic_subst hs,fun _ _ h _ M _ => h M,hn⟩

theorem system_paraconsistent {R : Relation α} (h : System R) : Paraconsistent R :=
  h.nonexplosive

theorem entailment_system (a b : α) (hne : a ≠ b) : System (Entails (α := α)) := by
  classical
  let C : Family α := fun _ => True
  have he : Consequence C = Entails := by
    funext Γ p
    exact propext ⟨fun h _ M => h M trivial,fun h _ M _ => h M⟩
  have hn : Paraconsistent (Entails (α := α)) := by
    let M : Model Unit α := ⟨⟨fun _ _ => True,fun _ => ()⟩,fun _ x => if a = x then .both else .no⟩
    refine ⟨.atom a,.atom b,fun h => ?_⟩
    have m : Models M () [.atom a,.neg (.atom a)] := by
      simp [Holds,eval,M,Value.both,Value.flip]
    have k := h M () m
    simp [Holds,eval,M,hne,Value.no] at k
  rw [← he] at hn ⊢
  exact semantic_system (fun _ _ _ => trivial) hn

end Audit.Modal
