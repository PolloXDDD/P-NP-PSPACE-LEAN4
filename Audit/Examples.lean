import Audit.Verdict

/-! Instancias pequeñas para inspeccionar la codificación y los casos límite.
Todas se demuestran en Lean y forman parte de la compilación normal. -/
namespace Audit.Examples
open Machine QBF Modal Argument

theorem designated_contradiction :
    Models inconsistent () [.atom true,.neg (.atom true)] ∧
    ¬ Holds inconsistent () (.atom false) := inconsistency_possible

theorem absent_supports :
    ∃ M : Model Unit Bool, ¬ Holds M () (.atom true) ∧ ¬ Holds M () (.neg (.atom true)) :=
  ⟨⟨⟨fun _ _ => True,fun _ => ()⟩,fun _ _ => .neither⟩,id,id⟩

theorem possibilities_without_actuality (c : Comparison) :
    Holds classicalCounter .ordinary (.dia (.atom c)) ∧
    Holds classicalCounter .ordinary (.dia (.neg (.atom c))) ∧
    ¬ Holds classicalCounter .ordinary (.atom c) :=
  ⟨(holds_dia ..).mpr ⟨.A,trivial,trivial⟩,(holds_dia ..).mpr ⟨.B,trivial,trivial⟩,id⟩

def sample : Word := encodeSAT 1 (.var 0)

theorem sample_bits : sample = [false,true,false,false,true] ∧
    expand sample = [false,false,true,false,false,true] := ⟨rfl,rfl⟩

theorem concrete_difference :
    (det satProgram A sample 30).out = some true ∧
    (det satProgram empty sample 30).out = some false := by
  have he : budget.eval sample.length = 30 := rfl
  rw [← he,program_output,program_output]
  exact ⟨congrArg some ((oracle_spec _).mpr exists_yes),rfl⟩

theorem negative_sat : ¬ SAT (encodeSAT 1 (.conj (.var 0) (.neg (.var 0)))) := by
  intro h
  obtain ⟨v,_,he⟩ := ((sat_spec ..).mp h).2
  simp [QBF.eval] at he

theorem empty_word_rejected : ¬ SAT [] ∧ ¬ TQBF [] :=
  ⟨fun h => nil_not_tqbf ((sat_iff_tqbf []).mp h),nil_not_tqbf⟩

theorem free_variable_rejected :
    ¬ SAT (encodeSAT 0 (.var 0)) ∧ ¬ TQBF (encodeQBF [] (.var 0)) :=
  ⟨fun h => Nat.lt_irrefl 0 ((sat_spec ..).mp h).1,
    fun h => Nat.lt_irrefl 0 ((tqbf_spec ..).mp h).1⟩

def sameBit : Matrix := Hardness.equalBit (.var 0) (.var 1)

theorem quantifier_order :
    TQBF (encodeQBF [.all,.ex] sameBit) ∧
    ¬ TQBF (encodeQBF [.ex,.all] sameBit) := by
  constructor
  · apply (tqbf_spec ..).mpr
    exact ⟨Hardness.scope_equal (by simp [wellScoped]) (by simp [wellScoped]),
      fun a => ⟨a,by cases a <;> rfl⟩⟩
  · intro h
    obtain ⟨a,ha⟩ := ((tqbf_spec ..).mp h).2
    have hv := ha (!a)
    cases a <;> exact Bool.false_ne_true hv

end Audit.Examples
