import Audit.Transfer.Certified
import Audit.Reduction.PositiveQuery
import Audit.Exp.Hierarchy

/-!
Qué condición necesita cada clase para retirar el oráculo. Se comparan
además un oráculo PSPACE-completo y uno EXP-completo.
-/
namespace Audit.Transfer
open Machine Compiler QBF Article Results Separation Exponential

theorem time_inclusion_iff (O R : Oracle) :
    Included (PWith O) (PWith R) ↔ PWith R (language O) :=
  ⟨fun h => h (oracle_in_P O),substitute_time⟩

theorem space_inclusion_iff (O R : Oracle) :
    Included (PSPACEWith O) (PSPACEWith R) ↔ PSPACEWith R (language O) :=
  ⟨fun h => h (P_subset_PSPACE O (oracle_in_P O)),substitute_space⟩

theorem time_zero_iff (O : Oracle) : PWith O = P ↔ P (language O) :=
  ⟨fun h => h ▸ oracle_in_P O,oracle_time_eq⟩

theorem space_zero_iff (O : Oracle) : PSPACEWith O = PSPACE ↔ PSPACE (language O) :=
  ⟨fun h => h ▸ P_subset_PSPACE O (oracle_in_P O),oracle_space_eq⟩

theorem per_class (O : Oracle) :
    (PWith O = P ↔ P (language O)) ∧
    (NPWith O = NP ↔ NP (language O) ∧ NP (negative O)) ∧
    (PSPACEWith O = PSPACE ↔ PSPACE (language O)) :=
  ⟨time_zero_iff O,NP_zero_iff O,space_zero_iff O⟩

theorem transfer_from_collapse {O : Oracle} (he : PWith O = NPWith O)
    (h : P (language O)) : P = NP :=
  (oracle_time_eq h).symm.trans (he.trans (oracle_NP_eq h))

theorem transfer_from_separation {O : Oracle} (hn : PWith O ≠ NPWith O)
    (h : NP (language O) ∧ NP (negative O)) : P ≠ NP := by
  intro e
  apply hn
  refine included_antisymm (P_subset_NP O) ?_
  intro L hL
  rw [(NP_zero_iff O).mpr h,← e] at hL
  obtain ⟨M,p,_,hM⟩ := P_lift O hL
  exact ⟨M,p,hM⟩

theorem A_per_class :
    (PWith A = P ↔ P = PSPACE) ∧
    (NPWith A = NP ↔ NP = PSPACE) ∧ PSPACEWith A = PSPACE := by
  have hn := A_chain.2.1.trans A_chain.2.2
  have hp := A_chain.1.trans hn
  rw [hp,hn]
  exact ⟨eq_comm,eq_comm,A_chain.2.2⟩

theorem B_per_class :
    (PWith B = P → P ≠ NP) ∧ (NPWith B = NP → P ≠ NP) ∧
      (PSPACEWith B = PSPACE → ¬ P (Reduction.U B) ∧ PSPACE (Reduction.U B)) := by
  refine ⟨fun h => Reduction.unary_bridge_implies
    (Reduction.if_B_is_easy ((time_zero_iff B).mp h)),
    fun h => transfer_from_separation B_separates ((NP_zero_iff B).mp h),
    fun h => ⟨Reduction.unary_outside_P,?_⟩⟩
  rw [← h]
  exact NP_subset_PSPACE B (Reduction.unary_in_NP B)

/-- Una igualdad relativa demostrada, con imposibilidad demostrada
de sustituir el oráculo por un simulador ordinario polinómico. -/
theorem exp_obstruction {E : Oracle} (h : CompleteFor EXP (language E)) :
    PWith E = NPWith E ∧ PWith E = EXP ∧ PWith E ≠ P ∧ ¬ P (language E) ∧
      ¬ ∃ D q, Universal.Simulates D q empty E := by
  obtain ⟨hp,hn,hs⟩ := exp_complete_collapse h
  have he := hp.trans (hn.trans hs)
  have hx : PWith E ≠ P := fun e => (time_hierarchy empty).2 (e.symm.trans he)
  have hy : ¬ P (language E) := fun e => hx (oracle_time_eq e)
  exact ⟨hp,he,hx,hy,fun e => hy ((Universal.simulator_iff E empty).mp e)⟩

theorem collapse_without_erasure :
    ∃ O, PWith O = NPWith O ∧ PWith O = PSPACEWith O ∧ PWith O ≠ P ∧
      ¬ ∃ D q, Universal.Simulates D q empty O := by
  obtain ⟨O,h,_,hn,_⟩ := exp_complete_exists
  obtain ⟨he,_,hp,_,hs⟩ := exp_obstruction h
  exact ⟨O,he,he.trans hn,hp,hs⟩

end Audit.Transfer
