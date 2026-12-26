import Audit.Query
import Audit.Executable
import Audit.Results
import Audit.Cook.Complete
import Audit.Logic.Adequacy
import Audit.Modal.Frames
import Audit.Logic.Evaluate
import Audit.Operational
import Audit.Arbitrary
import Audit.Logic.ReportAdequacy

/-!
Puntos de entrada de la auditoría. Tienen tipos cerrados y se pueden
consultar con #check y #print axioms desde un archivo que importe Audit.
-/
namespace Audit.Verdict

open Machine QBF Argument Article Modal Results Separation Existence

/-- Dictamen para la lectura modal y el cuantificador existencial. El
sistema de recepción tiene una derivación formal de la conjunción. Su
corrección en la interpretación ordinaria falla. Para lenguajes arbitrarios
se distingue la existencia desnuda de la existencia con lectura fiel. -/
theorem modal_audit :
    (¬ Derives premises goal) ∧
    Reports.Derives premises goal ∧
    Reports.Derives premises (separation .ordinary .np) ∧
    (¬ Reports.Derives premises (equality .B .np)) ∧
    Paraconsistent (Reports.Derives (α := Comparison)) ∧
    (¬ Faithful Reports.Derives) ∧
    Arbitrary.ExistsBare.{0} ∧
    (Arbitrary.ExistsFaithful.{0} ↔ P = NP ∧ P = PSPACE) := by
  obtain ⟨hs,_,hd,hn,hb,hf⟩ := Reports.syntactic_witness
  exact ⟨fun h => joint_conclusion_fails ((adequacy ..).mp h),hd,hn,hb,hs.nonexplosive,
    hf,Arbitrary.unknown_exists,Arbitrary.unknown_iff⟩

/-- Las premisas se cumplen en el modelo de todos los oráculos. Para cada
comparación hay dos posibilidades opuestas y ninguna contradicción local. -/
theorem consistent_premises :
    (∀ O, Models concrete O premises) ∧
    (∀ O (p : Statement), ¬ (Holds concrete O p ∧ Holds concrete O (.neg p))) ∧
    (∀ O c, Holds concrete O (.dia (.atom c)) ∧ Holds concrete O (.dia (.neg (.atom c)))) :=
  ⟨all_premises,OracleWorlds.consistent_premises.2,fun O c => OracleWorlds.two_possibilities c O⟩

/-- La lectura existencial permite testigos positivos y negativos.
La corrección de las afirmaciones designadas caracteriza la meta abierta,
incluso si la interpretación admite contradicciones. -/
theorem existential_audit :
    SomeSystem ∧
    (∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ Faithful R ∧ ¬ DerivesArticle R) ∧
    (SomeFaithfulSystem ↔ ordinaryConclusion) ∧
    (Positive.GlutWitness ↔ ordinaryConclusion) ∧
    (Positive.PositiveWitness ↔ P TQBF) :=
  ⟨some_system,negative_witness,faithful_existence_iff,Positive.glut_iff,
    Positive.positive_iff.trans ordinary_iff_tqbf⟩

/-- Se puede reunir evidencia positiva y negativa aun cuando la máquina
exigida por el significado ordinario no exista en el mundo B. -/
theorem designation_is_not_a_decider :
    (∀ O, Models OracleWorlds.combined O premises ∧
      Holds OracleWorlds.combined O (equality .B .np) ∧
      Holds OracleWorlds.combined O (separation .B .np)) ∧
    NPWith B (ExistsLength B) ∧ ¬ PWith B (ExistsLength B) :=
  OracleWorlds.designation_is_not_a_decider

/-- Parte lógica del dictamen, en cada una de las dos comparaciones. -/
theorem inference (c : Comparison) :
    Derives premises (equality .A c) ∧
    ¬ Derives premises (equality .ordinary c) ∧
    ¬ Entails premises (equality .ordinary c) ∧
    ¬ transfer .A c ∧ ¬ uniformTransfer c :=
  ⟨selection_derivable c,transfer_underivable c,conclusion_fails c,
    equivalence_fails c,no_uniform_transfer c⟩

/-- Toda consecuencia que respete los modelos bivalentes de accesibilidad
universal con nombres distintos debe respetar el contraejemplo del artículo. -/
def RespectsClassical (R : Logic) : Prop :=
  ∀ ⦃Γ p⦄, R Γ p → ∀ {W : Type} (M : Model W Comparison),
    Bivalent M → Universal M.toFrame → Pool.Distinct M.toFrame → ValidIn M Γ p

theorem modal_respects_classical : RespectsClassical Entails :=
  fun _ _ h _ M _ _ _ => h M

theorem bivalent_obstruction {R : Logic} (h : RespectsClassical R) (c : Comparison) :
    ¬ R premises (equality .ordinary c) :=
  fun hr => h hr classicalCounter counter_bivalent triangle_universal
    (fun _ _ e => e) .ordinary (coexistence.1 _)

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
