import Audit.QBF
import Audit.Reduction

/-! Programa de reducción de SAT a TQBF, con cuenta de pasos en ambas pilas. -/
namespace Audit.QBF
open Machine

/-- Por cada cero inicial se guarda una marca en y. Tras el delimitador,
se devuelven dos ceros a x por cada marca. El sufijo queda intacto. -/
def transducer : Program :=
  [ .popX 3 1 2,        -- 0
    .pushY false 0,     -- 1
    .pushX true 3,      -- 2
    .popY 6 4 4,        -- 3
    .pushX false 5,     -- 4
    .pushX false 3,     -- 5
    .halt false ]       -- 6

def pairs : Word → Word → Word
  | [], u => u
  | _ :: y, u => pairs y (false :: false :: u)

theorem drain (y u : Word) :
    run transducer empty zeros ⟨3, u, y, none⟩ (3 * y.length + 2) =
      ⟨6, pairs y u, [], some false⟩ := by
  induction y generalizing u with
  | nil => rfl
  | cons b y ih =>
    rw [List.length_cons, Nat.mul_succ]
    cases b <;> exact ih (false :: false :: u)

theorem scan (w y : Word) :
    ∃ t ≤ 5 * w.length + 3 * y.length + 3,
      run transducer empty zeros ⟨0, w, y, none⟩ t =
        ⟨6, pairs y (expand w), [], some false⟩ := by
  induction w generalizing y with
  | nil => exact ⟨3 * y.length + 3, by simp, drain y []⟩
  | cons b w ih =>
    cases b with
    | true => exact ⟨3 * y.length + 4, by rw [List.length_cons]; omega, drain y (true :: w)⟩
    | false =>
      obtain ⟨t, ht, he⟩ := ih (false :: y)
      rw [List.length_cons] at ht
      exact ⟨t + 2, by rw [List.length_cons]; omega, he⟩

def budget : Poly := ⟨5, 1⟩

theorem transducer_run (w : Word) :
    det transducer empty w (budget.eval w.length) = ⟨6, expand w, [], some false⟩ := by
  obtain ⟨t, ht, he⟩ := scan w []
  have hh : (run transducer empty zeros (start w) t).out = some false :=
    congrArg Config.out he
  have hle : t ≤ budget.eval w.length := by
    simp only [budget, Poly.eval, Nat.pow_one, List.length_nil] at *
    omega
  exact (run_stable _ _ _ _ _ _ hh hle).trans he

theorem transducer_correct : Transduces transducer budget expand := by
  intro x
  rw [transducer_run]
  exact ⟨⟨false, rfl⟩, rfl⟩

theorem transducer_pure : noOracle transducer := by
  intro i h
  simp [transducer] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

theorem sat_reduces_tqbf : Reduces SAT TQBF :=
  ⟨transducer, budget, expand, transducer_pure, transducer_correct, sat_iff_tqbf⟩

def satProgram : Program := transducer.map endQuery

theorem program_output (O : Oracle) (w : Word) :
    (det satProgram O w (budget.eval w.length)).out = some (O (expand w)) :=
  transducer_query transducer_correct O w

theorem sat_with_tqbf : DTime A SAT satProgram budget := by
  intro x
  refine ⟨⟨_, program_output A x⟩, ?_⟩
  rw [program_output, Option.some.injEq, oracle_spec, sat_iff_tqbf]

theorem sat_in_P_A : PWith A SAT := ⟨satProgram, budget, sat_with_tqbf⟩

theorem tqbf_in_P_A : PWith A TQBF := by
  rw [← oracle_language]
  exact oracle_in_P A

/-- El mismo átomo ligado por ∃ o por ∀ distingue los dos cuantificadores. -/
theorem exists_yes : TQBF (encodeQBF [.ex] (.var 0)) :=
  (tqbf_spec ..).mpr ⟨Nat.zero_lt_succ _, ⟨true, rfl⟩⟩

theorem forall_no : ¬ TQBF (encodeQBF [.all] (.var 0)) := by
  intro h
  have he := ((tqbf_spec ..).mp h).2
  exact Bool.false_ne_true (he false)

theorem A_nonempty : A ≠ empty := by
  intro h
  have ha := (oracle_spec _).mpr exists_yes
  rw [h] at ha
  exact Bool.false_ne_true ha

theorem behavior_changes : ¬ SameBehavior A :=
  fun h => A_nonempty ((sameBehavior_iff A).mp h)

theorem acceptance_changes : ¬ SameAcceptance A :=
  fun h => A_nonempty ((sameAcceptance_iff A).mp h)

theorem yes_instance : SAT (encodeSAT 1 (.var 0)) :=
  (sat_spec ..).mpr ⟨Nat.zero_lt_succ _, ⟨[true], rfl, rfl⟩⟩

/-- No existe reloj que haga correcto *este mismo* programa con el oráculo
vacío. El enunciado no cuantifica sobre programas ordinarios alternativos. -/
theorem same_program_fails : ¬ ∃ p, DTime empty SAT satProgram p := by
  rintro ⟨p, h⟩
  let x := encodeSAT 1 (.var 0)
  have hy := (h x).2.mpr yes_instance
  have hn : (det satProgram empty x (budget.eval x.length)).out = some false :=
    program_output empty x
  exact Bool.false_ne_true (out_unique satProgram empty zeros (start x) _ _ hn hy)

end Audit.QBF
