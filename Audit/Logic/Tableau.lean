import Audit.Logic.Normal

/-!
Tableaux bilaterales para LP. Las listas G y D almacenan los literales
procesados. Las listas Γ y Δ contienen las fórmulas pendientes, designadas
a la izquierda y no designadas a la derecha. Las reglas son sintácticas.
-/
namespace Audit.LP

variable {α : Type}

inductive Closed : List (Literal α) → List (Literal α) →
    List (Normal α) → List (Normal α) → Prop where
  | clash {G D l} (left : l ∈ G) (right : l ∈ D) : Closed G D [] []
  | gap {G D a} (pos : ⟨a,true⟩ ∈ D) (neg : ⟨a,false⟩ ∈ D) : Closed G D [] []
  | leftLit {G D Γ Δ l} : Closed (l::G) D Γ Δ → Closed G D (.lit l::Γ) Δ
  | rightLit {G D Γ Δ l} : Closed G (l::D) Γ Δ → Closed G D Γ (.lit l::Δ)
  | leftBoth {G D Γ Δ p q} : Closed G D (p::q::Γ) Δ → Closed G D (.both p q::Γ) Δ
  | rightBoth {G D Γ Δ p q} : Closed G D Γ (p::Δ) → Closed G D Γ (q::Δ) →
      Closed G D Γ (.both p q::Δ)
  | leftEither {G D Γ Δ p q} : Closed G D (p::Γ) Δ → Closed G D (q::Γ) Δ →
      Closed G D (.either p q::Γ) Δ
  | rightEither {G D Γ Δ p q} : Closed G D Γ (p::q::Δ) → Closed G D Γ (.either p q::Δ)

def All {β : Type} (read : β → Bool) (b : Bool) (xs : List β) : Prop :=
  ∀ x ∈ xs, read x = b

theorem all_cons {β : Type} {read : β → Bool} {b : Bool} {x : β} {xs : List β} :
    All read b (x :: xs) ↔ read x = b ∧ All read b xs := by
  simp [All]

theorem all_nil {β : Type} {read : β → Bool} {b : Bool} : All read b [] := by
  simp [All]

def Unsat (G D : List (Literal α)) (Γ Δ : List (Normal α)) : Prop :=
  ∀ v : Valuation α, All (Literal.read v) true G → All (Literal.read v) false D →
    All (Normal.read v) true Γ → All (Normal.read v) false Δ → False

variable {G D : List (Literal α)} {Γ Δ : List (Normal α)}

theorem Closed.sound (h : Closed G D Γ Δ) : Unsat G D Γ Δ := by
  induction h with
  | clash hl hr =>
    intro v hg hd _ _
    exact Bool.false_ne_true ((hd _ hr).symm.trans (hg _ hl))
  | @gap G D a hp hn =>
    intro v _ hd _ _
    cases Value.supports (v a) with
    | inl he => exact Bool.false_ne_true ((hd _ hp).symm.trans he)
    | inr he => exact Bool.false_ne_true ((hd _ hn).symm.trans he)
  | leftLit _ ih =>
    intro v hg hd h k
    obtain ⟨hl,h'⟩ := all_cons.mp h
    exact ih v (all_cons.mpr ⟨hl,hg⟩) hd h' k
  | rightLit _ ih =>
    intro v hg hd h k
    obtain ⟨hl,k'⟩ := all_cons.mp k
    exact ih v hg (all_cons.mpr ⟨hl,hd⟩) h k'
  | leftBoth _ ih =>
    intro v hg hd h k
    rw [all_cons,Normal.read,Bool.and_eq_true] at h
    exact ih v hg hd (all_cons.mpr ⟨h.1.1,all_cons.mpr ⟨h.1.2,h.2⟩⟩) k
  | rightBoth _ _ ih ik =>
    intro v hg hd h k
    rw [all_cons,Normal.read,Bool.and_eq_false_iff] at k
    exact k.1.elim (fun hp => ih v hg hd h (all_cons.mpr ⟨hp,k.2⟩))
      (fun hq => ik v hg hd h (all_cons.mpr ⟨hq,k.2⟩))
  | leftEither _ _ ih ik =>
    intro v hg hd h k
    rw [all_cons,Normal.read,Bool.or_eq_true] at h
    exact h.1.elim (fun hp => ih v hg hd (all_cons.mpr ⟨hp,h.2⟩) k)
      (fun hq => ik v hg hd (all_cons.mpr ⟨hq,h.2⟩) k)
  | rightEither _ ih =>
    intro v hg hd h k
    rw [all_cons,Normal.read,Bool.or_eq_false_iff] at k
    exact ih v hg hd h (all_cons.mpr ⟨k.1.1,all_cons.mpr ⟨k.1.2,k.2⟩⟩)

/-- Rama saturada. Se asigna ambos siempre que ningún soporte esté prohibido. -/
theorem saturated (h : Unsat G D [] []) : Closed G D [] [] := by
  classical
  apply Classical.byContradiction
  intro hn
  let v : Valuation α := fun a =>
    if (⟨a,true⟩ : Literal α) ∈ D then .f else if (⟨a,false⟩ : Literal α) ∈ D then .t else .both
  apply h v _ _ all_nil all_nil
  · rintro ⟨a,b⟩ hg
    have hnot : (⟨a,b⟩ : Literal α) ∉ D := fun hd => hn (.clash hg hd)
    cases b <;> by_cases ep : (⟨a,true⟩ : Literal α) ∈ D <;>
      by_cases en : (⟨a,false⟩ : Literal α) ∈ D <;>
      simp_all [Literal.read,v,support,Value.pos,Value.neg]
  · rintro ⟨a,b⟩ hd
    cases b
    · have hp : (⟨a,true⟩ : Literal α) ∉ D := fun he => hn (.gap he hd)
      simp [Literal.read,v,support,hd,hp,Value.neg]
    · simp [Literal.read,v,support,hd,Value.pos]

end Audit.LP
