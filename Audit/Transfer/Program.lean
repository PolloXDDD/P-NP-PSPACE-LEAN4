import Audit.Transfer.Reports
import Audit.Executable
import Audit.Examples

/-!
Prueba directa para el programa de SAT y el oráculo A. El umbral seis
depende de la codificación del repositorio y de que el corte sea estricto.
-/
namespace Audit.Transfer
open Machine QBF Executable Article Argument Results Separation Compiler

theorem lower_expand (w : Word) : w.length ≤ (expand w).length := by
  induction w with
  | nil => exact Nat.le_refl _
  | cons b w ih => cases b <;> simp [expand] <;> omega

theorem scope_positive {n : Nat} {p : Matrix} (h : wellScoped n p) : 0 < n := by
  induction p with
  | var i => exact Nat.lt_of_le_of_lt (Nat.zero_le i) h
  | neg p ih => exact ih h
  | conj p q ih _ | disj p q ih _ => exact ih h.1

theorem write_min (p : Matrix) (w : Word) : 3 ≤ (write p w).length := by
  induction p generalizing w with
  | var i => rw [write,List.length_cons,List.length_cons,Cook.unary_length]; omega
  | neg p ih => simp only [write,List.length_cons]; have := ih w; omega
  | conj p q ih _ | disj p q ih _ =>
    simp only [write,List.length_cons]; have := ih (write q w); omega

theorem sat_query_min {x : Word} (h : SAT x) : 6 ≤ (expand x).length := by
  obtain ⟨n,p,rfl,hp,_⟩ := h
  rw [encodeSAT,expand_unary,put_eq_pack,pack_length,List.length_map,List.length_replicate]
  have := scope_positive hp
  have := write_min p []
  omega

theorem sat_tail_answer (k : Nat) (x : Word) :
    (det satProgram (tail A k) x (budget.eval x.length)).out = some true ↔
    k ≤ (expand x).length ∧ SAT x := by
  rw [program_output,Option.some.injEq,sat_iff_tqbf,← oracle_spec]
  unfold tail splice
  split
  · simp [empty]; omega
  · simp [Nat.le_of_not_lt (by assumption : ¬ (expand x).length < k)]

theorem sat_cut_answer (k : Nat) (x : Word) :
    (det satProgram (cut A k) x (budget.eval x.length)).out = some true ↔
    (expand x).length < k ∧ SAT x := by
  rw [program_output,Option.some.injEq,sat_iff_tqbf,← oracle_spec]
  unfold cut splice
  by_cases hx : (expand x).length < k <;> simp [empty,hx]

theorem sat_tail_large (k : Nat) (x : Word) (hx : k ≤ x.length) :
    (det satProgram (tail A k) x (budget.eval x.length)).out = some true ↔ SAT x :=
  (sat_tail_answer ..).trans (and_iff_right (Nat.le_trans hx (lower_expand x)))

theorem fails_after_six {k : Nat} (hk : 6 < k) :
    ¬ ∃ p, DTime (tail A k) SAT satProgram p := by
  rintro ⟨p,hp⟩
  let s := Examples.sample
  have h1 := (hp s).2.mpr yes_instance
  have h2 : (det satProgram (tail A k) s (budget.eval s.length)).out = some false := by
    rw [program_output]
    exact congrArg some (ite_eq_left (show (expand s).length < k from hk))
  exact Bool.false_ne_true (out_unique _ _ _ _ _ _ h2 h1)

theorem tail_threshold (k : Nat) :
    (∃ p, DTime (tail A k) SAT satProgram p) ↔ k ≤ 6 := by
  constructor
  · exact fun h => Nat.le_of_not_lt fun hl => fails_after_six hl h
  · intro hk
    refine ⟨budget,fun x => ⟨⟨_,program_output ..⟩,?_⟩⟩
    rw [sat_tail_answer]
    exact ⟨And.right,fun h => ⟨Nat.le_trans hk (sat_query_min h),h⟩⟩

theorem A_infinite : ¬ FiniteOracle A := by
  rintro ⟨k,hk⟩
  have hs : A (expand (family k)) = true :=
    (oracle_spec _).mpr ((sat_iff_tqbf _).mp (family_yes k))
  rw [hk _ (Nat.le_trans (by rw [family_size]; omega) (lower_expand _))] at hs
  contradiction

theorem no_finite_oracle_for_program {O : Oracle} (hO : FiniteOracle O) :
    ¬ ∃ p, DTime O SAT satProgram p := by
  obtain ⟨k,hk⟩ := hO
  rintro ⟨p,hp⟩
  let x := family k
  have hy := (hp x).2.mpr (family_yes k)
  have hlen := Nat.le_trans (show k ≤ x.length by unfold x; rw [family_size]; omega)
    (lower_expand x)
  have hn : (det satProgram O x (budget.eval x.length)).out = some false :=
    (program_output O x).trans (congrArg some (hk _ hlen))
  exact Bool.false_ne_true (out_unique _ _ _ _ _ _ hn hy)

theorem cut_local_correct (n : Nat) (x : Word) (hx : x.length ≤ n) :
    (det satProgram (cut A (2*n+1)) x (budget.eval x.length)).out = some true ↔ SAT x :=
  (sat_cut_answer ..).trans (and_iff_right (by have := expand_length x; omega))

theorem cut_never_global (k : Nat) : ¬ ∃ p, DTime (cut A k) SAT satProgram p :=
  no_finite_oracle_for_program (cut_finite ..)

theorem tail_solutions (k : Nat) :
    PWith (tail A k) SAT ∧ PWith (tail A k) TQBF := by
  rw [(tail_classes A k).1]
  exact ⟨sat_in_P_A,tqbf_in_P_A⟩

/-- El corte 7 borra la respuesta necesaria para la instancia 01001.
La pertenencia de SAT a P relativa persiste por cambio de programa. -/
theorem first_failure :
    DTime (tail A 6) SAT satProgram budget ∧
    (¬ ∃ p, DTime (tail A 7) SAT satProgram p) ∧ PWith (tail A 7) SAT := by
  refine ⟨fun x => ⟨⟨_,program_output ..⟩,?_⟩,fails_after_six (by decide),(tail_solutions _).1⟩
  rw [sat_tail_answer]
  exact ⟨And.right,fun h => ⟨sat_query_min h,h⟩⟩

theorem SAT_uniform :
    (∃ a, Often fun k => Solves .p (tail A k) SAT a) ↔ P = NP :=
  (uniform_iff (tail_approaches A)).trans Cook.ordinary_iff_sat.symm

theorem TQBF_uniform :
    (∃ a, Often fun k => Solves .p (tail A k) TQBF a) ↔ ordinaryConclusion :=
  (uniform_iff (tail_approaches A)).trans ordinary_iff_tqbf.symm

theorem finite_A_criteria :
    (FiniteCandidates .p (tail A) SAT ↔ P = NP) ∧
    (FiniteCandidates .p (tail A) TQBF ↔ ordinaryConclusion) :=
  ⟨(finite_candidates_iff (tail_approaches A)).trans Cook.ordinary_iff_sat.symm,
    (finite_candidates_iff (tail_approaches A)).trans ordinary_iff_tqbf.symm⟩

theorem modal_A_criteria :
    ((∃ a, Modal.Holds nearby A (robust .p SAT a)) ↔ P = NP) ∧
    ((∃ a, Modal.Holds nearby A (robust .p TQBF a)) ↔ ordinaryConclusion) :=
  ⟨(modal_erasure_iff A .p SAT).trans Cook.ordinary_iff_sat.symm,
    (modal_erasure_iff A .p TQBF).trans ordinary_iff_tqbf.symm⟩

end Audit.Transfer
