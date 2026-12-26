import Audit.Reduction.Reception
import Audit.Reduction.Maps
import Audit.Reduction.PositiveQuery
import Audit.Transfer.Certified
import Audit.Hierarchy.Examples
import Audit.Reduction.Variant
import Audit.Exp.Hierarchy
import Audit.Verdict

/-!
Resultado principal. Las cuatro primeras componentes son hechos sobre
máquinas. Las dos siguientes determinan exactamente qué costaría probar
cada bicondicional. Las últimas distinguen derivabilidad en el sistema
hipotético de validez en la interpretación computacional.
-/
namespace Audit.Reduction
open Machine QBF Separation Argument Article Results Modal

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

end Audit.Reduction
