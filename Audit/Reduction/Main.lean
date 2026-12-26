import Audit.Reduction.Experiment
import Audit.Reduction.Identification
import Audit.Reduction.Unknown
import Audit.Reduction.Maps
import Audit.Transfer.Criteria
import Audit.Hierarchy.Examples
import Audit.Reduction.Variant
import Audit.Verdict

/-!
Puntos de entrada para la reducción del artículo. En main_reduction,
los cuatro primeros componentes son hechos sobre máquinas. Los dos
siguientes caracterizan cada bicondicional. Los demás comparan las
lecturas de la invarianza y la interpretación computacional.
-/
namespace Audit.Reduction
open Machine QBF Separation Argument Article Results Modal

/-- El sistema de recepción sin el esquema de ausencia mantiene intactos
los valores de A y B sobre los oráculos de la construcción. -/
theorem reports_with_sources :
    System (Reports.Derives (α := Comparison)) ∧
    DistinguishesPossibility (Reports.Derives (α := Comparison)) ∧
    Reports.Derives premises goal ∧ Reports.Derives premises (separation .ordinary .np) ∧
    Reports.Derives premises Inbox.joint ∧ ¬ Reports.Derives premises (equality .B .np) ∧
    SoundIn Reports.Derives Reception.received ∧
    (∀ c, Reception.received.val A c = .yes ∧ Reception.received.val B c = .no ∧
      Reception.received.val empty c = .both) ∧
    ¬ SoundIn Reports.Derives concrete := by
  obtain ⟨hs,hp,_,_,hb,hn⟩ := Reports.syntactic_witness
  refine ⟨hs,hp,Inbox.articleTree.reports,Inbox.objectionTree.reports,Inbox.jointTree.reports,
    hb,Sources.reception_alone.1,?_,hn⟩
  intro c
  obtain ⟨_,_,h0,ha,hb,_,_⟩ := Sources.actual_reports c empty
  exact ⟨ha,hb,h0⟩

/-- La versión con modalidad genuina reúne ambas derivaciones. El
último punto separa su semántica de la lectura ordinaria de las clases. -/
theorem explicit_report :
    System Inbox.Derives ∧ DistinguishesPossibility Inbox.Derives ∧
    (∀ p : Statement, Inbox.Derives [] (Barrier.absence p)) ∧
    Inbox.Derives premises goal ∧
    Inbox.Derives premises (separation .ordinary .np) ∧
    Inbox.Derives premises Inbox.joint ∧
    ¬ Inbox.Derives premises (equality .B .np) ∧
    ¬ Inbox.Derives (Inbox.joint :: premises) (equality .B .np) ∧
    ¬ SoundIn Inbox.Derives concrete :=
  ⟨by rw [Inbox.calculus_eq]; exact Inbox.system,
   by rw [Inbox.calculus_eq]; exact Inbox.modality,
   fun p => (Inbox.adequacy ..).mpr (Inbox.without_barrier p),
   Inbox.articleTree.tableau,Inbox.objectionTree.tableau,Inbox.jointTree.tableau,
   Inbox.no_explosion_after_delivery.2.1,Inbox.no_explosion_after_delivery.1,
   by rw [Inbox.calculus_eq]; exact Inbox.audit.2.2.2.2.2.2.2.2⟩

/-- Tres lecturas de la equivalencia en el texto. La comparación
entre cálculos mantiene fijas las premisas y el lenguaje. -/
theorem equivalence_audit :
    (∀ c, Denial.Derives [] (bicond (equality .A c) (equality .ordinary c)) ∧
      ¬ Denial.Derives premises (equality .ordinary c)) ∧
    (∀ c, Equivalence.Exchange Reports.Derives premises (equality .A c) (equality .ordinary c) ∧
      ¬ Equivalence.Exchange Reports.Derives [] (equality .A c) (equality .ordinary c)) ∧
    (∀ p : Statement, Equivalence.Exchange Identification.Derives []
      (.atW .A p) (.atW .ordinary p)) ∧
    Identification.Derives premises (separation .A .np) ∧
    ¬ Identification.Derives premises (equality .B .np) ∧
    ¬ SoundIn Identification.Derives concrete :=
  ⟨fun c => ⟨(Equivalence.material_without_transfer c).1,
      (Equivalence.material_without_transfer c).2.2.1⟩,
    Equivalence.context_matters,Identification.exchange,Identification.objection_at_A,
    Identification.not_explosive.2.1,Identification.cost.2⟩

/-- El par A,B, la transferencia parcial de U B y las dos lecturas de la
invarianza. Ninguna premisa externa es parámetro de este teorema. -/
theorem main_reduction :
    PWith A = NPWith A ∧
    NPWith B (U B) ∧ ¬ PWith B (U B) ∧ ¬ P (U B) ∧
    ((P ≠ NP ↔ ∀ O, PWith O ≠ NPWith O) ↔ P = NP) ∧
    ((P = NP ↔ ∀ O, PWith O = NPWith O) ↔ P ≠ NP) ∧
    (¬ ∀ O, (PWith O = NPWith O ↔ P = NP)) ∧
    System (Global.proof (α := Comparison)) ∧
    Global.proof premises (separation .ordinary .np) ∧
    Global.proof premises goal ∧
    ¬ Global.proof premises (separation .ordinary .space) ∧
    ¬ SoundIn Global.proof concrete :=
  ⟨A_chain.1,unary_in_NP B,unary_not_in_P,unary_outside_P,np_laws.2.1,
    np_laws.1,np_laws.2.2,Global.system,Global.negative_result,Global.positive_result,
    Global.article_nontrivial,Global.not_sound_for_machines⟩

/-- Se intenta retirar el oráculo a ambos testigos conservando los
lenguajes. Las tres metas requieren programas de coste controlado. -/
theorem erasure_tasks :
    (∀ k, NPWith (Transfer.tail B k) (U B) ∧ ¬ PWith (Transfer.tail B k) (U B)) ∧
    (∀ k, PWith (Transfer.tail A k) SAT ∧ PWith (Transfer.tail A k) TQBF) ∧
    ((∃ a, Holds Transfer.nearby B (Transfer.robust .np (U B) a)) ↔ NP (U B)) ∧
    (NP (U B) → P ≠ NP) ∧
    ((∃ a, Holds Transfer.nearby A (Transfer.robust .p SAT a)) ↔ P = NP) ∧
    ((∃ a, Holds Transfer.nearby A (Transfer.robust .p TQBF a)) ↔ P = NP ∧ P = PSPACE) :=
  ⟨unary_fixed_language,Transfer.tail_solutions,unary_modal_iff,unary_remaining,
    Transfer.modal_A_criteria⟩

/-- Coinciden las condiciones para quitar A de una simulación universal
y para justificar la meta positiva. Las propiedades comunes sí se
verifican aun en los mundos con resultados opuestos. -/
theorem simulation_audit :
    (∃ D q, (∀ O, CommonFacts D q O) ∧ ∀ c,
      (¬ ConsequenceOf (CommonFacts D q) (EqualAt c)) ∧
      (¬ ConsequenceOf (CommonFacts D q) (fun O => ¬ EqualAt c O))) ∧
    ((∃ D p, noOracle D ∧ Audit.Universal.Simulates D p empty A) ↔ ordinaryConclusion) ∧
    ((∃ D p, noOracle D ∧ Audit.Universal.Simulates D p empty B) → P ≠ NP) :=
  ⟨common_facts_insufficient,Audit.Universal.simulator_A_iff,
    fun h => unary_bridge_implies (if_B_is_easy ((Audit.Universal.query_free_iff B).mp h))⟩

/-- Dos cálculos modales distintos verifican el mismo esquema interno
«sin barrera». Se comparan también con el cálculo homogéneo y con
el modelo en el cual los átomos son igualdades matemáticas. -/
theorem absence_audit :
    System Denial.Derives ∧ DistinguishesPossibility Denial.Derives ∧
    System Inbox.Derives ∧ DistinguishesPossibility Inbox.Derives ∧
    (∀ p : Statement, Denial.Derives [] (Barrier.absence p) ∧
      Inbox.Derives [] (Barrier.absence p)) ∧
    Denial.Derives premises (Barrier.coexist (.atom .np)) ∧
    Inbox.Derives premises (Barrier.coexist (.atom .np)) ∧
    ¬ Denial.Derives premises (separation .ordinary .np) ∧
    ¬ Denial.Derives premises goal ∧
    Inbox.Derives premises (separation .ordinary .np) ∧ Inbox.Derives premises goal ∧
    ¬ Inbox.Derives premises (equality .B .np) ∧
    (¬ SoundIn Denial.Derives concrete) ∧ (¬ SoundIn Inbox.Derives concrete) ∧
    (¬ BoxValue concrete) := by
  rw [Denial.calculus_eq,Inbox.calculus_eq]
  obtain ⟨hd,md,ad,cd,_,nd,_,gd,sd⟩ := Denial.audit
  obtain ⟨hi,mi,ai,ci,gi,ni,bi,_,si⟩ := Inbox.audit
  exact ⟨hd,md,hi,mi,fun p => ⟨ad p,ai p⟩,cd,ci,nd,gd,ni,gi,bi,sd,si,no_concrete_box_value⟩

/-- Ejemplos de especialización a cero de demostraciones universales. -/
theorem positive_controls :
    (∀ O, PWith O ≠ Exponential.EXPWith O) ∧ P ≠ Exponential.EXP ∧
    (∀ O, Hierarchy.Separate (fun n => n) Hierarchy.square O) ∧
    Hierarchy.Separate (fun n => n) Hierarchy.square empty ∧
    (∀ O, Included (PWith O) (NPWith O) ∧ Included (NPWith O) (PSPACEWith O)) := by
  have ht (O) := (Exponential.time_hierarchy O).2
  have hs := Hierarchy.relativizes Hierarchy.linear_little_square Hierarchy.square_constructible
  exact ⟨ht,specialize_zero empty ht,hs.1,hs.2.1,uniform_inclusions⟩

end Audit.Reduction
