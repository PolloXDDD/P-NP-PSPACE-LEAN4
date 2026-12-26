import Audit.Argument
import Audit.SAT
import Audit.Separation.Diagonal

/-!
Lectura de las proposiciones del artículo en un modelo de computación.
Se distingue la validez en todas las valuaciones LP de la verdad en esta
interpretación concreta, donde las igualdades son igualdades de Lean.
-/
namespace Audit.Article
open Machine Argument LP QBF Separation

noncomputable def oracle : World → Oracle
  | .ordinary => empty
  | .A => A
  | .B => B

def comparisonAt (O : Oracle) : Comparison → Prop
  | .np => PWith O = NPWith O
  | .space => PWith O = PSPACEWith O

def meaning (a : Claim) : Prop := comparisonAt (oracle a.world) a.comparison

/-- La interpretación canónica conserva la igualdad extensional de clases.
Esta asignación no decide computacionalmente los problemas abiertos. -/
noncomputable def concrete : Valuation Claim := by
  classical
  exact fun a => classicalValue (decide (meaning a))

theorem equality_spec (w : World) (c : Comparison) :
    Holds concrete (equality w c) ↔ comparisonAt (oracle w) c := by
  classical
  change (classicalValue (decide (comparisonAt (oracle w) c))).pos = true ↔ _
  by_cases h : comparisonAt (oracle w) c <;> simp [h, classicalValue, Value.pos]

theorem separation_spec (w : World) (c : Comparison) :
    Holds concrete (separation w c) ↔ ¬ comparisonAt (oracle w) c := by
  classical
  change (classicalValue (decide (comparisonAt (oracle w) c))).flip.pos = true ↔ _
  by_cases h : comparisonAt (oracle w) c <;> simp [h, classicalValue, Value.flip, Value.pos]

theorem distinct_oracles : A ≠ B := by
  intro e
  apply nil_not_tqbf
  apply (oracle_spec _).mp
  rw [e]
  exact B_nil

theorem concrete_B : Holds concrete (separation .B .np) :=
  (separation_spec ..).mpr B_separates

theorem no_B_equality : ¬ Holds concrete (equality .B .np) :=
  fun h => B_separates ((equality_spec ..).mp h)

/-- Ninguna igualdad se introduce como hipótesis global ni como campo de un modelo. -/
def barrierClaim : Prop := PWith A = NPWith A ∧ PWith B ≠ NPWith B
def spaceClaim : Prop := PWith A = PSPACEWith A
def collapseAtA : Prop := PWith A = NPWith A ∧ PWith A = PSPACEWith A
def ordinaryConclusion : Prop := P = NP ∧ P = PSPACE
def tqbfComplete : Prop := CompleteFor PSPACE TQBF

/-- Las equivalencias concretas afirmadas por el artículo son proposiciones,
distintas de la regla lógica de transporte estudiada en Audit.Argument. -/
def concreteTransfer (c : Comparison) : Prop :=
  comparisonAt A c ↔ comparisonAt empty c

def uniformTransfer (c : Comparison) : Prop :=
  ∀ O, comparisonAt O c ↔ comparisonAt empty c

theorem barrier_spec : Models concrete barrier ↔ barrierClaim := by
  simp only [barrier, models_cons, models_nil, equality_spec, separation_spec, and_true]
  exact Iff.rfl

theorem premises_spec : Models concrete premises ↔ collapseAtA := by
  rw [premises, models_cons, equality_spec, barrier_spec]
  exact ⟨fun h => ⟨h.2.1, h.1⟩, fun h => ⟨h.2, h.1, B_separates⟩⟩

theorem conclusion_spec :
    Holds concrete (.conj (equality .ordinary .np) (equality .ordinary .space)) ↔
    ordinaryConclusion := by
  rw [holds_conj, equality_spec, equality_spec]
  exact Iff.rfl

theorem conclusion_chain : ordinaryConclusion ↔ P = NP ∧ NP = PSPACE :=
  ⟨fun h => ⟨h.1, h.1.symm.trans h.2⟩, fun h => ⟨h.1, h.1.trans h.2⟩⟩

/-- La existencia de una consulta a SAT y el acceso a TQBF se comprueban
por separado de la hipótesis de completitud usual. -/
theorem independent_results :
    PWith A SAT ∧ PWith A TQBF ∧ PWith B ≠ NPWith B ∧ A ≠ B ∧
    ¬ SameAcceptance A ∧ ¬ SameBehavior A :=
  ⟨sat_in_P_A, tqbf_in_P_A, B_separates, distinct_oracles, acceptance_changes, behavior_changes⟩

theorem hardness_direction (h : tqbfComplete) : Included PSPACE (PWith A) :=
  complete_lower (O := A) (by rw [oracle_language]; exact h)

/-- Para el índice B el transporte de la igualdad equivaldría a separar las
clases ordinarias. Esta equivalencia lógica no demuestra la separación. -/
theorem B_transfer_price :
    (comparisonAt B .np ↔ comparisonAt empty .np) ↔ P ≠ NP := by
  exact ⟨fun e h => B_separates (e.mpr h),
    fun h => ⟨fun hB => (B_separates hB).elim, fun hP => (h hP).elim⟩⟩

/-- Si un oráculo se pudiera simular uniformemente en P, su lenguaje estaría
en P. La propia instrucción de consulta prueba la necesidad de este requisito. -/
theorem simulation_needs_decider {O : Oracle} (h : Included (PWith O) P) :
    P (language O) := h (oracle_in_P O)

/-- Un oráculo arbitrario puede incluso contestar un lenguaje que no decide
ningún programa ordinario. Es una diagonal distinta de la del oráculo B. -/
noncomputable def diagonal : Oracle := by
  classical
  exact fun x => decide (¬ Accepts (enumerate x.length).program empty x)

def DecidableByProgram (L : Language) : Prop :=
  ∃ M, ∀ x, (∃ t, Halts (det M empty x t)) ∧ (Accepts M empty x ↔ L x)

theorem diagonal_not_decidable : ¬ DecidableByProgram (language diagonal) := by
  classical
  rintro ⟨M, h⟩
  let n := index ⟨M, 0, 0⟩
  let x : Word := List.replicate n false
  have he : (enumerate x.length).program = M := by
    rw [show x.length = n from List.length_replicate]
    exact congrArg Plan.program (enumerate_index ⟨M, 0, 0⟩)
  have hh := (h x).2
  simp only [language, diagonal, decide_eq_true_eq, he] at hh
  exact (fun hn => hn (hh.mpr hn)) (fun ha => hh.mp ha ha)

theorem no_uniform_removal :
    ¬ ∀ O, Included (PWith O) PSPACE := by
  intro h
  obtain ⟨M, _, hm⟩ := h diagonal (oracle_in_P diagonal)
  exact diagonal_not_decidable ⟨M, fun x => ⟨(hm x).1, (hm x).2.2⟩⟩

end Audit.Article
