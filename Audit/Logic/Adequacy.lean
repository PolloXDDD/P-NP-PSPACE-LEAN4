import Audit.Logic.Filtration
import Audit.Argument

/-!
Un certificado sintáctico es una familia finita de tableaux cerrados, uno
por tabla y punto del tamaño determinado por la sintaxis. La definición no
contiene valuaciones ni presupone la corrección de ninguna inferencia.
-/
namespace Audit.Modal
open Filtration

variable {α : Type}

def Derives : Relation α := fun Γ p =>
  ∀ (T : Table (basis Γ p).length) w, ProofAt T.diagram w Γ p

theorem adequacy (Γ : List (Formula α)) (p : Formula α) :
    Derives Γ p ↔ Entails Γ p := by
  constructor
  · intro h W M w hm
    let Φ := basis Γ p
    apply (goal_preserved M Γ p w).mp
    exact (local_adequacy ..).mp (h (finiteTable M Φ) (project M Φ w))
      (filtered M Φ).val (premises_preserved M Γ p w hm)
  · intro h T w
    apply (local_adequacy ..).mpr
    exact fun v => h ⟨T.diagram.frame,v⟩ w

theorem finite_countermodel {Γ : List (Formula α)} {p : Formula α}
    (h : ¬ Entails Γ p) :
    ∃ T : Table (basis Γ p).length, ∃ (w : Key (basis Γ p).length) (v : Valuation (Key (basis Γ p).length) α), Models ⟨T.diagram.frame,v⟩ w Γ ∧
      ¬ Holds ⟨T.diagram.frame,v⟩ w p := by
  apply Classical.byContradiction
  intro hn
  apply h
  apply (adequacy Γ p).mp
  intro T w
  apply (local_adequacy ..).mpr
  exact fun v hm => Classical.byContradiction fun hp => hn ⟨T,w,v,hm,hp⟩

theorem no_derivation_of_explosion :
    ¬ Derives [.atom true,.neg (.atom true)] (.atom false) :=
  fun h => non_explosion ((adequacy ..).mp h)

theorem no_derivation_modal_explosion :
    ¬ Derives [.box (.atom true),.box (.neg (.atom true))] (.dia (.atom false)) :=
  fun h => modal_non_explosion ((adequacy ..).mp h)

open Argument

theorem selection_derivable (c : Comparison) : Derives premises (equality .A c) :=
  (adequacy ..).mpr (choose_equality c)

theorem transfer_underivable (c : Comparison) : ¬ Derives premises (equality .ordinary c) :=
  fun h => conclusion_fails c ((adequacy ..).mp h)

theorem contradiction_insufficient (c : Comparison) :
    ¬ Derives (separation .A c :: premises) (equality .ordinary c) :=
  fun h => even_with_contradiction c ((adequacy ..).mp h)

theorem strengthened_underivable (c : Comparison) :
    ¬ Derives (strengthened c) (equality .ordinary c) :=
  fun h => strong_failure c ((adequacy ..).mp h)

end Audit.Modal
