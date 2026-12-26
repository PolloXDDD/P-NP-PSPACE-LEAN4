import Audit.Logic.ReportNormal
import Audit.Logic.ReportFrames
import Audit.Reception

/-!
Caracterización por tableaux del sistema de recepción. El predicado
Derives se define sobre signos y listas, sin suponer ningún hecho de
complejidad. El mismo argumento es derivable en este cálculo y no en el
cálculo modal base.
-/
namespace Audit.Modal.Reports
open Filtration

variable {α : Type}

def Derives : Relation α := fun Γ p =>
  ∀ w, ProofAt (diagram (basis Γ p).length) w Γ p

theorem adequacy (Γ : List (Formula α)) (p : Formula α) :
    Derives Γ p ↔ consequence Γ p := by
  constructor
  · intro h W M hM w hm
    let Φ := basis Γ p
    have hs : Models (small M Φ) (.inl (project M Φ w)) Γ := by
      intro q hq
      exact (holds_small M Φ hM.1 q (basis_contains (.tail p hq)) w).mpr (hm q hq)
    apply (holds_small M Φ hM.1 p (basis_contains (.head Γ)) w).mp
    exact (local_adequacy _ (universal _) (distinct _) _ Γ p).mp (h _)
      (small M Φ).val (small_generated M Φ hM) hs
  · intro h w
    apply (local_adequacy _ (universal _) (distinct _) ..).mpr
    exact fun v hv => h ⟨_,v⟩ hv w

theorem calculus_eq : Derives = consequence (α := α) :=
  funext fun Γ => funext fun p => propext (adequacy Γ p)

open Argument Existence

theorem syntactic_witness :
    System (Derives (α := Comparison)) ∧ DistinguishesPossibility (Derives (α := Comparison)) ∧
    Derives premises goal ∧ Derives premises (separation .ordinary .np) ∧
    ¬ Derives premises (equality .B .np) ∧ ¬ Faithful Derives := by
  rw [calculus_eq]
  refine ⟨is_system .np,genuinely_modal .np,Reception.article_received,
    Reception.objection_received,?_,Reception.no_faithfulness⟩
  exact fun h => (Reception.sources .np).2.2.1
    (h Reception.received Reception.generated Machine.empty (Reception.premises_received _))

end Audit.Modal.Reports
