import Audit.Logic.Normal

/-!
Tableaux bilaterales. Las listas G y D contienen los literales procesados.
Las listas Γ y Δ registran lo que se exige y lo que se prohíbe. Una rama
admite simultáneamente los dos soportes de un átomo o la ausencia de ambos.
-/
namespace Audit.Modal

variable {L : Type}

inductive Closed : List L → List L → List (Normal L) → List (Normal L) → Prop where
  | clash {G D l} (left : l ∈ G) (right : l ∈ D) : Closed G D [] []
  | leftBot {G D Γ Δ} : Closed G D (.bot :: Γ) Δ
  | rightTop {G D Γ Δ} : Closed G D Γ (.top :: Δ)
  | leftTop {G D Γ Δ} : Closed G D Γ Δ → Closed G D (.top :: Γ) Δ
  | rightBot {G D Γ Δ} : Closed G D Γ Δ → Closed G D Γ (.bot :: Δ)
  | leftLit {G D Γ Δ l} : Closed (l::G) D Γ Δ → Closed G D (.lit l :: Γ) Δ
  | rightLit {G D Γ Δ l} : Closed G (l::D) Γ Δ → Closed G D Γ (.lit l :: Δ)
  | leftBoth {G D Γ Δ p q} : Closed G D (p::q::Γ) Δ → Closed G D (.both p q :: Γ) Δ
  | rightBoth {G D Γ Δ p q} : Closed G D Γ (p::Δ) → Closed G D Γ (q::Δ) →
      Closed G D Γ (.both p q :: Δ)
  | leftEither {G D Γ Δ p q} : Closed G D (p::Γ) Δ → Closed G D (q::Γ) Δ →
      Closed G D (.either p q :: Γ) Δ
  | rightEither {G D Γ Δ p q} : Closed G D Γ (p::q::Δ) → Closed G D Γ (.either p q :: Δ)

def All {β : Type} (f : β → Prop) (xs : List β) : Prop := ∀ x ∈ xs, f x

theorem all_cons {β : Type} {f : β → Prop} {x : β} {xs : List β} :
    All f (x::xs) ↔ f x ∧ All f xs := by simp [All]

theorem all_nil {β : Type} {f : β → Prop} : All f [] := by simp [All]

def Unsat (G D : List L) (Γ Δ : List (Normal L)) : Prop :=
  ∀ v : L → Prop, All v G → All (fun l => ¬ v l) D →
    All (Normal.read v) Γ → All (fun r => ¬ r.read v) Δ → False

variable {G D : List L} {Γ Δ : List (Normal L)}

theorem Closed.sound (h : Closed G D Γ Δ) : Unsat G D Γ Δ := by
  induction h with
  | clash hl hr => exact fun _ hg hd _ _ => hd _ hr (hg _ hl)
  | leftBot => exact fun _ _ _ h _ => (all_cons.mp h).1
  | rightTop => exact fun _ _ _ _ h => (all_cons.mp h).1 trivial
  | leftTop _ ih => exact fun v g d h k => ih v g d (all_cons.mp h).2 k
  | rightBot _ ih => exact fun v g d h k => ih v g d h (all_cons.mp k).2
  | leftLit _ ih =>
    intro v g d h k
    obtain ⟨hl,h'⟩ := all_cons.mp h
    exact ih v (all_cons.mpr ⟨hl,g⟩) d h' k
  | rightLit _ ih =>
    intro v g d h k
    obtain ⟨hl,k'⟩ := all_cons.mp k
    exact ih v g (all_cons.mpr ⟨hl,d⟩) h k'
  | leftBoth _ ih =>
    intro v g d h k
    obtain ⟨⟨hp,hq⟩,h'⟩ := all_cons.mp h
    exact ih v g d (all_cons.mpr ⟨hp,all_cons.mpr ⟨hq,h'⟩⟩) k
  | rightBoth _ _ ih ik =>
    intro v g d h k
    obtain ⟨hn,k'⟩ := all_cons.mp k
    apply hn
    exact ⟨Classical.byContradiction (fun hp => ih v g d h (all_cons.mpr ⟨hp,k'⟩)),
      Classical.byContradiction (fun hq => ik v g d h (all_cons.mpr ⟨hq,k'⟩))⟩
  | leftEither _ _ ih ik =>
    intro v g d h k
    obtain ⟨hp | hq,h'⟩ := all_cons.mp h
    · exact ih v g d (all_cons.mpr ⟨hp,h'⟩) k
    · exact ik v g d (all_cons.mpr ⟨hq,h'⟩) k
  | rightEither _ ih =>
    intro v g d h k
    obtain ⟨hn,k'⟩ := all_cons.mp k
    exact ih v g d h (all_cons.mpr ⟨fun hp => hn (Or.inl hp),
      all_cons.mpr ⟨fun hq => hn (Or.inr hq),k'⟩⟩)

/-- Si no hay choque, la asignación que exige exactamente G abre la rama. -/
theorem saturated (h : Unsat G D [] []) : Closed G D [] [] := by
  apply Classical.byContradiction
  intro hn
  exact h (fun l => l ∈ G) (fun _ hg => hg)
    (fun _ hd hg => hn (.clash hg hd)) all_nil all_nil

end Audit.Modal
