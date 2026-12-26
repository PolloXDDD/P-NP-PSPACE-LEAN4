import Audit.Results
import Audit.Modal.Witness

/-!
En el modelo matemático la accesibilidad es universal sobre los oráculos.
Conocer dos testigos opuestos distingue una posibilidad de una necesidad.
Ninguna de estas dos posibilidades determina el resultado del mundo vacío.
-/
namespace Audit.OracleWorlds
open Machine QBF Argument Modal Article Results Separation

theorem distinct : Pool.Distinct concrete.toFrame := named_distinct

theorem consistent_premises :
    (∀ O, Models concrete O premises) ∧
    ∀ O (p : Statement), ¬ (Holds concrete O p ∧ Holds concrete O (.neg p)) :=
  ⟨all_premises,no_glut concrete_bivalent⟩

theorem two_possibilities (c : Comparison) (O : Oracle) :
    Holds concrete O (.dia (.atom c)) ∧ Holds concrete O (.dia (.neg (.atom c))) :=
  ⟨(holds_dia ..).mpr ⟨A,trivial,positive_A c⟩,(holds_dia ..).mpr ⟨B,trivial,negative_B c⟩⟩

theorem neither_necessary (c : Comparison) (O : Oracle) :
    ¬ Holds concrete O (.box (.atom c)) ∧ ¬ Holds concrete O (.box (.neg (.atom c))) :=
  ⟨fun h => negative_B c (h B trivial),fun h => h A trivial (positive_A c)⟩

theorem not_a_possible_contradiction (p : Statement) (O : Oracle) :
    ¬ Holds concrete O (.dia (.conj p (.neg p))) := by
  intro h
  obtain ⟨w,_,hw⟩ := (holds_dia ..).mp h
  exact no_glut concrete_bivalent w p ((holds_conj ..).mp hw)

/-- Incluso al conocer necesariamente las dos posibilidades siguen sin ser
un caso de contradicción local. -/
theorem modal_profile (c : Comparison) (O : Oracle) :
    Holds concrete O (.box (.dia (.atom c))) ∧
    Holds concrete O (.box (.dia (.neg (.atom c)))) ∧
    ¬ Holds concrete O (.dia (.conj (.atom c) (.neg (.atom c)))) ∧
    ¬ Holds concrete O (.box (.atom c)) ∧ ¬ Holds concrete O (.box (.neg (.atom c))) :=
  ⟨(holds_box ..).mpr (fun w _ => (two_possibilities c w).1),
    (holds_box ..).mpr (fun w _ => (two_possibilities c w).2),
    not_a_possible_contradiction _ _,neither_necessary ..⟩

theorem no_oracle_invariance (c : Comparison) (O : Oracle) :
    ¬ (∀ U, Holds concrete O (.atom c) ↔ Holds concrete U (.atom c)) :=
  fun h => negative_B c ((h B).mp ((h A).mpr (positive_A c)))

theorem modal_step_iff (c : Comparison) :
    (Holds concrete empty (.dia (.atom c)) → Holds concrete empty (.atom c)) ↔
    comparisonAt empty c :=
  ⟨fun h => h (two_possibilities c empty).1,fun h _ => h⟩

/-- Combinar los informes de las tres fuentes convierte cada comparación
en simultáneamente apoyada y objetada, aun en el punto llamado ordinario. -/
noncomputable def combined : Model Oracle Comparison :=
  ⟨concrete.toFrame,Pool.collect concrete.toFrame Pool.all concrete.val⟩

theorem combined_generated : Pool.generated Pool.all combined :=
  ⟨concrete_universal,distinct,concrete.val,rfl⟩

theorem combined_both (i : World) (c : Comparison) :
    eval combined (oracle i) (.atom c) = .both := by
  apply (Value.both_iff _).mpr
  exact ⟨⟨A,Or.inr ⟨i,.A,rfl,rfl,rfl⟩,positive_A c⟩,
    ⟨B,Or.inr ⟨i,.B,rfl,rfl,rfl⟩,negative_B c⟩⟩

theorem designation_is_not_a_decider :
    (∀ O, Models combined O premises ∧ Holds combined O (equality .B .np) ∧
      Holds combined O (separation .B .np)) ∧
    NPWith B (ExistsLength B) ∧ ¬ PWith B (ExistsLength B) := by
  refine ⟨fun O => ?_,witness_in_NP _,witness_not_in_P⟩
  have h (i : World) (c : Comparison) :
      Holds combined O (equality i c) ∧ Holds combined O (separation i c) :=
    (holds_both ..).mpr (combined_both i c)
  exact ⟨(models_cons ..).mpr ⟨(h .A .space).1,(models_cons ..).mpr
    ⟨(h .A .np).1,(models_cons ..).mpr ⟨(h .B .np).2,models_nil _ _⟩⟩⟩,h .B .np⟩

end Audit.OracleWorlds
