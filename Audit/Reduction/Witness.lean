import Audit.Transfer.Program

/-!
Transferencia que sí se obtiene para el testigo unario. Se mantiene fijo
el lenguaje U B a ambos lados. El cambio de oráculo en quien decide un
lenguaje y el cambio en la definición del propio lenguaje son distintos.
-/
namespace Audit.Reduction
open Machine Separation Transfer Modal

theorem negative_down {m : Mode} {O : Oracle} {L : Language}
    (h : ¬ classes m O L) : ¬ classes m empty L := by
  intro h0
  obtain ⟨a,_,ha⟩ := pure_witness h0
  exact h ((membership ..).mpr ⟨a,ha O⟩)

theorem unary_outside_P : ¬ P (U B) :=
  negative_down (m := .p) (O := B) unary_not_in_P

theorem unary_bridge_iff : UnaryBridge ↔ NP (U B) :=
  ⟨And.left,fun h => ⟨h,unary_outside_P⟩⟩

theorem unary_remaining : NP (U B) → P ≠ NP :=
  fun h => unary_bridge_implies (unary_bridge_iff.mpr h)

/-- Cada etapa conserva el lenguaje original como testigo, aunque
puede cambiar el programa para la pertenencia no determinista. -/
theorem unary_fixed_language (k : Nat) :
    NPWith (tail B k) (U B) ∧ ¬ PWith (tail B k) (U B) := by
  rw [(tail_classes B k).1,(tail_classes B k).2.1]
  exact ⟨unary_in_NP _,unary_not_in_P⟩

theorem unary_uniform_iff :
    (∃ a, Often fun k => Solves .np (tail B k) (U B) a) ↔ NP (U B) :=
  uniform_iff (tail_approaches B)

theorem unary_finite_iff : FiniteCandidates .np (tail B) (U B) ↔ NP (U B) :=
  finite_candidates_iff (tail_approaches B)

theorem unary_modal_iff :
    (∃ a, Holds nearby B (robust .np (U B) a)) ↔ NP (U B) :=
  modal_erasure_iff ..

theorem unary_modal_reduction {a : Plan} (ha : Holds nearby B (robust .np (U B) a)) :
    noOracle (erase a).program ∧ NTime empty (U B) (erase a).program (erase a).clock ∧
    P ≠ NP := by
  have he := modal_erasure .np (U B) a B ((models_cons ..).mpr ⟨ha,models_nil _ _⟩)
  have hs := (plan_support empty .np (U B) (erase a)).mp he
  exact ⟨erase_pure a,hs,unary_remaining ((membership ..).mpr ⟨_,hs⟩)⟩

theorem original_not_robust (p : Poly) :
    ¬ Holds nearby B (robust .np (U B) ⟨unaryProgram,p⟩) :=
  fun h => unary_same_program_fails.2.2 ⟨p,(robust_spec ..).mp h empty⟩

/-- Intercambiar el lenguaje por U 0 destruye la separación. -/
theorem fixed_vs_replaced :
    NPWith B (U B) ∧ ¬ PWith B (U B) ∧ ¬ P (U B) ∧
    (UnaryBridge ↔ NP (U B)) ∧ P (U empty) ∧ U empty ≠ U B :=
  ⟨unary_in_NP B,unary_not_in_P,unary_outside_P,unary_bridge_iff,
    unary_zero_in_P,unary_change.1⟩

end Audit.Reduction
