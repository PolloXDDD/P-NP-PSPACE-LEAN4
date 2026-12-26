import Audit.Reduction.Barrier

/-!
Sistema modal que designa «sin barrera» para CADA fórmula. Se exige
también el esquema de preservación de la designación de 0 a □.
Los contraejemplos conservan tres puntos distintos y accesibilidad total.
-/
namespace Audit.Reduction.Denial
open Modal Argument Article Machine Barrier

variable {α : Type}

def models : Family α := fun M =>
  Universal M.toFrame ∧ Pool.Distinct M.toFrame ∧ BoxSupport M ∧
    ∀ w p, Holds M w (absence p)

def consequence : Relation α := Consequence models

theorem stable : Stable (models (α := α)) := by
  intro V N h σ
  obtain ⟨hu,hd,hb,ha⟩ := h
  refine ⟨hu,hd,?_,?_⟩
  · intro p
    unfold Holds
    rw [← eval_subst,← eval_subst]
    exact hb (p.subst σ)
  · intro w p
    unfold Holds
    rw [← eval_subst]
    exact ha w (p.subst σ)

theorem example_models (b : Bool) : models (oneSided b) :=
  ⟨triangle_universal,fun _ _ h => h,oneSided_box b,
    (absence_scheme triangle_universal (oneSided_box b)).mpr
      (fun c => oneSided_total b .ordinary c)⟩

theorem without_barrier (p : Formula α) : consequence [] (absence p) :=
  fun _ h _ _ => h.2.2.2 _ p

theorem with_barrier : consequence premises (coexist (.atom Comparison.np)) :=
  fun _ h w hm => forced h.1 w hm

theorem no_B_transfer :
    ¬ consequence premises (separation .ordinary .np) :=
  fun h => h (oneSided true) (example_models true) .ordinary (oneSided_premises _ _)

theorem no_A_transfer (c : Comparison) :
    ¬ consequence premises (equality .ordinary c) :=
  fun h => h (oneSided false) (example_models false) .ordinary (oneSided_premises _ _)

theorem not_explosive : Paraconsistent (consequence (α := Comparison)) := by
  let p := coexist (.atom Comparison.np)
  refine ⟨p,equality .ordinary .np,fun h => ?_⟩
  have hp : Holds (oneSided false) .ordinary p :=
    with_barrier _ (example_models false) .ordinary (oneSided_premises _ _)
  exact h (oneSided false) (example_models false) .ordinary
    ((models_cons ..).mpr ⟨hp,(models_cons ..).mpr
      ⟨(example_models false).2.2.2 _ _,models_nil _ _⟩⟩)

theorem system : System (consequence (α := Comparison)) :=
  semantic_system stable not_explosive

theorem modality : DistinguishesPossibility (consequence (α := Comparison)) := by
  refine ⟨.atom .np,fun h => ?_⟩
  exact h (oneSided false) (example_models false) .ordinary
    ((models_cons ..).mpr ⟨⟨.A,trivial,trivial⟩,models_nil _ _⟩)

theorem not_sound : ¬ SoundIn consequence concrete :=
  fun h => (actual .np empty).2
    (h (without_barrier (.atom Comparison.np)) empty (models_nil _ _))

/-- Incluso la ausencia interna como teorema y la coexistencia de los
dos signos a la vez no bastan para realizar las transferencias. -/
theorem audit :
    System (consequence (α := Comparison)) ∧ DistinguishesPossibility (consequence (α := Comparison)) ∧
    (∀ p : Statement, consequence [] (absence p)) ∧
    consequence premises (coexist (.atom Comparison.np)) ∧
    consequence premises (absence (.atom Comparison.np)) ∧
    (¬ consequence premises (separation .ordinary .np)) ∧
    (¬ consequence premises (equality .ordinary .np)) ∧
    (¬ consequence premises goal) ∧ ¬ SoundIn consequence concrete := by
  refine ⟨system,modality,without_barrier,with_barrier,
    system.consequence.weakening (List.nil_subset _) (without_barrier _),
    no_B_transfer,no_A_transfer .np,?_,not_sound⟩
  intro h
  exact no_A_transfer .np fun M hm w hw => (holds_conj ..).mp (h M hm w hw) |>.1

end Audit.Reduction.Denial
