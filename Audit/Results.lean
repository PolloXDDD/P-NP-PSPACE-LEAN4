import Audit.Article
import Audit.Hardness.BuildReach
import Audit.QBF.Space

/-!
Resultados de la auditoría para A = TQBF y para el B construido por
extensiones finitas. Las igualdades relativizadas se deducen desde las
máquinas. Ninguna se presupone como hecho externo.
-/
namespace Audit.Results
open Machine QBF Compiler Hardness Separation Article Argument Modal

theorem tqbf_hard : HardFor PSPACE TQBF := by
  rintro L ⟨M,p,h⟩
  exact (build_reduce M p).reduces (reduce_correct h)

theorem tqbf_complete : CompleteFor PSPACE TQBF := ⟨tqbf_in_PSPACE,tqbf_hard⟩

theorem A_complete : CompleteFor PSPACE (language A) := by
  rw [oracle_language]
  exact tqbf_complete

theorem hardness_direction : Included PSPACE (PWith A) :=
  complete_lower A_complete

theorem A_collapse : PWith A = NPWith A ∧ PWith A = PSPACEWith A :=
  complete_collapse A_complete

theorem A_chain : PWith A = NPWith A ∧ NPWith A = PSPACEWith A ∧ PSPACEWith A = PSPACE :=
  ⟨A_collapse.1,A_collapse.1.symm.trans A_collapse.2,space_oracle_closed⟩

theorem relativized_barrier : PWith A = NPWith A ∧ PWith B ≠ NPWith B :=
  ⟨A_collapse.1,B_separates⟩

theorem B_space_separates : PWith B ≠ PSPACEWith B := by
  intro h
  exact B_separates (included_antisymm (P_subset_NP B) (by rw [h]; exact NP_subset_PSPACE B))

theorem all_premises (O : Oracle) : Models concrete O premises := premises_spec.mpr A_collapse

theorem canonical_barrier (O : Oracle) : Models concrete O barrier := barrier_spec.mpr relativized_barrier

theorem positive_A (c : Comparison) : comparisonAt A c := by
  cases c
  · exact A_collapse.1
  · exact A_collapse.2

theorem negative_B (c : Comparison) : ¬ comparisonAt B c := by
  cases c
  · exact B_separates
  · exact B_space_separates

/-- No se conserva la respuesta al cambiar de A a B. Por ello tampoco
puede ser invariante respecto del mundo ordinario para todo oráculo. -/
theorem no_uniform_transfer (c : Comparison) : ¬ uniformTransfer c :=
  fun h => negative_B c ((h B).mpr ((h A).mp (positive_A c)))

/-- Para A fijo, probar el puente que falta ya resolvería la cuestión
ordinaria correspondiente. Esta es una equivalencia, no una separación. -/
theorem fixed_bridge_iff (c : Comparison) :
    concreteTransfer c ↔ comparisonAt empty c :=
  ⟨fun h => h.mp (positive_A c), fun h => ⟨fun _ => h,fun _ => positive_A c⟩⟩

theorem np_bridge_iff : concreteTransfer .np ↔ P = NP := fixed_bridge_iff .np

theorem space_bridge_iff : concreteTransfer .space ↔ P = PSPACE := fixed_bridge_iff .space

/-- Puede cambiar el programa y el polinomio. Se exige la misma respuesta
para todas las entradas de un lenguaje decidido en tiempo polinómico. -/
def PolynomialSimulation (O : Oracle) : Prop :=
  ∀ (M : Program) (p : Poly) (L : Language), DTime O L M p →
    ∃ N q, noOracle N ∧ DTime empty L N q

theorem simulation_iff {O : Oracle} : PolynomialSimulation O ↔ P (language O) := by
  constructor
  · intro h
    obtain ⟨M,p,hm⟩ := oracle_in_P O
    exact (ordinary_P _).mpr (h M p _ hm)
  · intro h M p L hM
    exact (ordinary_P L).mp (substitute_time h ⟨M,p,hM⟩)

theorem ordinary_iff_tqbf : ordinaryConclusion ↔ P TQBF := by
  rw [ordinaryConclusion,ordinary_iff_space]
  constructor
  · intro he
    rw [he]
    exact tqbf_in_PSPACE
  · intro ht
    have h : P (language A) := by rw [oracle_language]; exact ht
    exact (oracle_time_eq h).symm.trans (A_collapse.2.trans space_oracle_closed)

theorem simulation_A_iff : PolynomialSimulation A ↔ ordinaryConclusion := by
  rw [simulation_iff,oracle_language,ordinary_iff_tqbf]

theorem concrete_goals_iff (O : Oracle) :
    Holds concrete O (.conj (equality .ordinary .np) (equality .ordinary .space)) ↔
    P TQBF := conclusion_spec.trans ordinary_iff_tqbf

end Audit.Results
