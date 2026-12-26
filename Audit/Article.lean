import Audit.Argument
import Audit.SAT
import Audit.Separation.Diagonal

/-!
Lectura de las proposiciones del artículo en un modelo de computación.
Se distingue la validez en todos los modelos modales de la verdad en esta
interpretación concreta, donde las igualdades son igualdades de Lean.
-/
namespace Audit.Article
open Machine Argument Modal QBF Separation

noncomputable def oracle : World → Oracle
  | .ordinary => empty
  | .A => A
  | .B => B

def comparisonAt (O : Oracle) : Comparison → Prop
  | .np => PWith O = NPWith O
  | .space => PWith O = PSPACEWith O

/-- Los puntos son todos los oráculos, incluidos los que no son computables.
Cada igualdad designada aquí exige la igualdad extensional de las clases. -/
noncomputable def concrete : Model Oracle Comparison :=
  ⟨⟨fun _ _ => True,oracle⟩,fun O c => .classical (comparisonAt O c)⟩

theorem concrete_bivalent : Bivalent concrete := fun _ _ => Iff.rfl
theorem concrete_universal : Universal concrete.toFrame := fun _ _ => trivial

variable {O : Oracle}

theorem equality_spec (w : World) (c : Comparison) :
    Holds concrete O (equality w c) ↔ comparisonAt (oracle w) c := Iff.rfl

theorem separation_spec (w : World) (c : Comparison) :
    Holds concrete O (separation w c) ↔ ¬ comparisonAt (oracle w) c := Iff.rfl

theorem possible_spec (c : Comparison) :
    Holds concrete O (possible c) ↔ ∃ U, comparisonAt U c :=
  ⟨fun ⟨U,_,h⟩ => ⟨U,h⟩,fun ⟨U,h⟩ => ⟨U,trivial,h⟩⟩

theorem possibleNeg_spec (c : Comparison) :
    Holds concrete O (possibleNeg c) ↔ ∃ U, ¬ comparisonAt U c :=
  ⟨fun ⟨U,_,h⟩ => ⟨U,h⟩,fun ⟨U,h⟩ => ⟨U,trivial,h⟩⟩

theorem necessary_spec (c : Comparison) :
    Holds concrete O (.box (.atom c)) ↔ ∀ U, comparisonAt U c :=
  ⟨fun h U => h U trivial,fun h U _ => h U⟩

theorem distinct_oracles : A ≠ B := by
  intro e
  apply nil_not_tqbf
  apply (oracle_spec _).mp
  rw [e]
  exact B_nil

theorem B_nonempty : B ≠ empty :=
  fun e => Bool.false_ne_true ((congrFun e []).symm.trans B_nil)

theorem named_distinct (i j : World) (h : oracle i = oracle j) : i = j := by
  cases i <;> cases j <;> first | rfl | exact (A_nonempty h).elim |
    exact (A_nonempty h.symm).elim | exact (B_nonempty h).elim | exact (B_nonempty h.symm).elim |
    exact (distinct_oracles h).elim | exact (distinct_oracles h.symm).elim

theorem concrete_B : Holds concrete O (separation .B .np) :=
  (separation_spec ..).mpr B_separates

theorem no_B_equality : ¬ Holds concrete O (equality .B .np) :=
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

theorem barrier_spec : Models concrete O barrier ↔ barrierClaim := by
  simp only [barrier, models_cons, models_nil, equality_spec, separation_spec, and_true]
  exact Iff.rfl

theorem premises_spec : Models concrete O premises ↔ collapseAtA := by
  rw [premises, models_cons, equality_spec, barrier_spec]
  exact ⟨fun h => ⟨h.2.1, h.1⟩, fun h => ⟨h.2, h.1, B_separates⟩⟩

theorem conclusion_spec :
    Holds concrete O (.conj (equality .ordinary .np) (equality .ordinary .space)) ↔
    ordinaryConclusion := by
  rw [holds_conj, equality_spec, equality_spec]
  exact Iff.rfl

theorem conclusion_chain : ordinaryConclusion ↔ P = NP ∧ NP = PSPACE :=
  ⟨fun h => ⟨h.1, h.1.symm.trans h.2⟩, fun h => ⟨h.1, h.1.trans h.2⟩⟩

/-- La reducción de SAT con una consulta a TQBF se comprueba
independientemente de la completitud de TQBF. -/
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
