import Audit.Query
import Audit.Results
import Audit.Cook.Complete
import Audit.Logic.Completeness

/-!
Puntos de entrada de la auditoría. Tienen tipos cerrados y se pueden
consultar con #check y #print axioms desde un archivo que importe Audit.
-/
namespace Audit.Verdict

open Machine QBF Argument Article LP Results Separation

/-- Las premisas se cumplen en la interpretación matemática canónica.
Ninguna fórmula aparece ahí a la vez con su negación. -/
theorem consistent_premises :
    Models concrete premises ∧
    ∀ p : Statement, ¬ (Holds concrete p ∧ Holds concrete (.neg p)) := by
  refine ⟨all_premises, ?_⟩
  classical
  intro p hp
  let w := fun a : Claim => decide (meaning a)
  have he : concrete = classicalValue ∘ w := rfl
  rw [holds_both, he, classical_embedding] at hp
  generalize classicalEval _ p = b at hp
  cases b <;> simp [classicalValue] at hp

/-- Se puede designar también la igualdad sobre B en una valuación LP.
Eso no construye un decisor para el lenguaje que separa las clases. -/
theorem designation_is_not_a_decider :
    (∃ v, Models v premises ∧ Holds v (equality .B .np) ∧ Holds v (separation .B .np)) ∧
    NPWith B (ExistsLength B) ∧ ¬ PWith B (ExistsLength B) := by
  refine ⟨⟨fun _ => Value.both,?_,rfl,rfl⟩,witness_in_NP _,witness_not_in_P⟩
  simp only [premises,barrier,models_cons,models_nil]
  exact ⟨rfl,rfl,rfl,trivial⟩

/-- Parte lógica del dictamen, en cada una de las dos comparaciones. -/
theorem inference (c : Comparison) :
    Derives premises (equality .A c) ∧
    ¬ Derives premises (equality .ordinary c) ∧
    ¬ Entails premises (equality .ordinary c) ∧
    ¬ transfer .A c ∧ ¬ uniformTransfer c :=
  ⟨selection_derivable c,transfer_underivable c,conclusion_fails c,
    equivalence_fails c,no_uniform_transfer c⟩

/-- La invalidez subsiste para cualquier relación de consecuencia que
respete todos los contraejemplos bivalentes en este lenguaje proposicional. -/
def RespectsClassical (R : List Statement → Statement → Prop) : Prop :=
  ∀ Γ p, R Γ p → ∀ w : Claim → Bool,
    (∀ q ∈ Γ, classicalEval w q = true) → classicalEval w p = true

theorem lp_respects_classical : RespectsClassical Entails :=
  fun _ _ h => entails_classically h

theorem bivalent_obstruction {R : List Statement → Statement → Prop} (h : RespectsClassical R)
    (c : Comparison) : ¬ R premises (equality .ordinary c) := by
  intro hr
  let w := fun a : Claim => decide (a.world = .A)
  have hp : ∀ q ∈ premises, classicalEval w q = true := by
    intro q hq
    simp [premises,barrier] at hq
    rcases hq with rfl | rfl | rfl <;> rfl
  exact Bool.false_ne_true (h _ _ hr w hp)

/-- Reproducir todas las respuestas del programa de SAT con *algún*
programa ordinario y algún reloj polinómico. -/
def OrdinarySATImplementation : Prop :=
  ∃ (N : Program) (q : Poly), noOracle N ∧ ∀ x : Word,
    (det N empty x (q.eval x.length)).out = (det satProgram A x (budget.eval x.length)).out

theorem implementation_iff_sat : OrdinarySATImplementation ↔ P SAT := by
  rw [ordinary_P]
  constructor
  · rintro ⟨N,q,hN,he⟩
    refine ⟨N,q,hN,fun x => ?_⟩
    unfold Halts
    rw [he]
    exact sat_with_tqbf x
  · rintro ⟨N,q,hN,h⟩
    refine ⟨N,q,hN,fun x => ?_⟩
    obtain ⟨⟨a,ha⟩,he⟩ := h x
    obtain ⟨⟨b,hb⟩,hf⟩ := sat_with_tqbf x
    rw [ha,Option.some.injEq] at he
    rw [hb,Option.some.injEq] at hf
    rw [ha,hb,Bool.eq_iff_iff.mpr (he.trans hf.symm)]

theorem implementation_iff_np : OrdinarySATImplementation ↔ P = NP :=
  implementation_iff_sat.trans Cook.ordinary_iff_sat.symm

/-- La interpretación literal de la invariancia de las máquinas se refuta
en el modelo concreto. La sustitución por otro programa es una meta distinta. -/
theorem oracle_algorithm :
    DTime A SAT satProgram budget ∧
    (¬ ∃ p, DTime empty SAT satProgram p) ∧
    ¬ SameBehavior A ∧ ¬ SameAcceptance A ∧
    (OrdinarySATImplementation ↔ P = NP) :=
  ⟨sat_with_tqbf,same_program_fails,behavior_changes,acceptance_changes,implementation_iff_np⟩

theorem class_invariance_iff :
    (PWith A = P ∧ NPWith A = NP ∧ PSPACEWith A = PSPACE) ↔ ordinaryConclusion := by
  constructor
  · rintro ⟨hp,hn,hs⟩
    exact ⟨hp.symm.trans (A_collapse.1.trans hn),hp.symm.trans (A_collapse.2.trans hs)⟩
  · intro h
    have hp := (A_collapse.2.trans space_oracle_closed).trans h.2.symm
    exact ⟨hp,A_collapse.1.symm.trans (hp.trans h.1),space_oracle_closed⟩

/-- El coste lógico exacto de los dos pasos sin justificar en el artículo.
Los bicondicionales no afirman ninguno de sus lados por separado. -/
theorem open_obligations :
    (concreteTransfer .np ↔ P = NP) ∧
    (concreteTransfer .space ↔ P = PSPACE) ∧
    (P = NP ↔ P SAT) ∧
    (ordinaryConclusion ↔ P TQBF) ∧
    (PolynomialSimulation A ↔ ordinaryConclusion) :=
  ⟨np_bridge_iff,space_bridge_iff,Cook.ordinary_iff_sat,ordinary_iff_tqbf,simulation_A_iff⟩

/-- Resultados principales de complejidad. Todos los predicados se refieren
al modelo de máquinas de control finito de Audit.Machine. -/
theorem relativized_results :
    CompleteFor NP SAT ∧ CompleteFor PSPACE TQBF ∧
    PWith A = NPWith A ∧ NPWith A = PSPACEWith A ∧ PSPACEWith A = PSPACE ∧
    PWith B ≠ NPWith B ∧ PWith B ≠ PSPACEWith B ∧ A ≠ B :=
  ⟨Cook.sat_complete,tqbf_complete,A_chain.1,A_chain.2.1,A_chain.2.2,
    B_separates,B_space_separates,distinct_oracles⟩

end Audit.Verdict
