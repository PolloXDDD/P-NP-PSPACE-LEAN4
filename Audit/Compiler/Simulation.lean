import Audit.Compiler.Step
import Audit.Compiler.Realization

/-! Teoremas de sustitución de oráculos. La cota de cada consulta se
deduce de las cotas de la propia máquina que consulta. -/
namespace Audit.Compiler
open Machine

variable {r : Resource} {O R : Oracle} {M : Program} {p : Poly} {L : Language}

theorem bool_out {c : Config} (h : Halts c) : c.out.getD false = true ↔ c.out = some true := by
  obtain ⟨b, hb⟩ := h
  simp [hb]

theorem det_size (M : Program) (O : Oracle) (x : Word) (t : Nat) :
    width (det M O x t) ≤ 2 * cap M + 2 * (x.length + t) + 7 := by
  rw [width_config]
  have hp : (det M O x t).pc ≤ cap M := run_pc ..
  have hs : space (det M O x t) ≤ x.length + t := space_run ..
  omega

theorem can_det (hO : Can r R O) (M : Program) :
    Can r R (fun z : Word × Nat => det M O z.1 z.2) := by
  refine can_recurse (det M O) can_start
    (can_step hO M (can_const false) can_snd.snd) ?_ (num (2 * cap M) + 2 * arg + 7) ?_
  · intro a i
    unfold det
    rw [run_succ]
    rfl
  · exact det_size M O

theorem time_simulation (hO : Can r R O) (h : DTime O L M p) :
    ∃ f : Oracle, Can r R f ∧ ∀ x, f x = true ↔ L x := by
  refine ⟨_, ((can_det hO M).comp (can_id.pair (can_length.evalPoly p))).result, ?_⟩
  exact fun x => (bool_out (h x).1).trans (h x).2

theorem halting_trace {c : Config} {t N : Nat}
    (hh : Halts (run M O zeros c t))
    (hw : ∀ i ≤ t, width (run M O zeros c i) ≤ N) :
    ∃ j, Trace (fun z => !z.out.isSome) (step M O false) N c (run M O zeros c t) j := by
  induction t generalizing c with
  | zero =>
    obtain ⟨b, hb⟩ := hh
    exact ⟨0, Trace.done (by simp [show c.out = some b from hb]) (hw 0 (Nat.le_refl _))⟩
  | succ t ih =>
    cases he : c.out with
    | some b =>
      rw [run_stopped _ _ _ _ _ he]
      exact ⟨0, Trace.done (by simp [he]) (hw 0 (Nat.zero_le _))⟩
    | none =>
      obtain ⟨j, hj⟩ := ih (c := step M O false c) hh
        (fun i hi => hw (i+1) (Nat.succ_le_succ hi))
      exact ⟨j+1, Trace.more (by simp [he]) (hw 0 (Nat.zero_le _)) hj⟩

theorem space_simulation (hO : Can .space R O) (h : DSpace O L M p) :
    ∃ f : Oracle, Can .space R f ∧ ∀ x, f x = true ↔ L x := by
  let t := fun x => Classical.choose (h x).1
  have hh (x : Word) : Halts (det M O x (t x)) := Classical.choose_spec (h x).1
  have hs : Can .space R (fun x => det M O x (t x)) := by
    refine can_start.spaceLoop can_id.stopped.not
      (can_step hO M (can_const false) can_id) (num (2 * cap M) + 2 * ofPoly p + 7) ?_
    intro x
    apply halting_trace (hh x)
    intro i _
    rw [width_config]
    have hpc := run_pc M O x zeros i
    have hsp := (h x).2.1 i
    unfold det at hsp
    change _ ≤ 2 * cap M + 2 * p.eval x.length + 7
    omega
  refine ⟨_, hs.result, ?_⟩
  exact fun x => (bool_out (hh x)).trans ((accepts_at_halt (hh x)).symm.trans (h x).2.2)

theorem can_oracle_of_space (h : PSPACEWith R (language O)) : Can .space R O := by
  obtain ⟨M, p, hM⟩ := h
  obtain ⟨f, hf, he⟩ := space_simulation can_query hM
  exact hf.congr fun x => Bool.eq_iff_iff.mpr (he x)

theorem can_oracle_of_time (h : PWith R (language O)) : Can .time R O := by
  obtain ⟨M, p, hM⟩ := h
  obtain ⟨f, hf, he⟩ := time_simulation can_query hM
  exact hf.congr fun x => Bool.eq_iff_iff.mpr (he x)

theorem substitute_space (h : PSPACEWith R (language O)) :
    Included (PSPACEWith O) (PSPACEWith R) := by
  rintro L ⟨M, p, hM⟩
  obtain ⟨_, hf, he⟩ := space_simulation (can_oracle_of_space h) hM
  exact hf.space_decides he

theorem substitute_time (h : PWith R (language O)) : Included (PWith O) (PWith R) := by
  rintro L ⟨M, p, hM⟩
  obtain ⟨_, hf, he⟩ := time_simulation (can_oracle_of_time h) hM
  exact hf.time_decides he

theorem oracle_space_eq (h : PSPACE (language O)) : PSPACEWith O = PSPACE := by
  refine included_antisymm (substitute_space h) ?_
  intro L hL
  obtain ⟨M, p, _, hM⟩ := PSPACE_lift O hL
  exact ⟨M, p, hM⟩

theorem oracle_time_eq (h : P (language O)) : PWith O = P := by
  refine included_antisymm (substitute_time h) ?_
  intro L hL
  obtain ⟨M, p, _, hM⟩ := P_lift O hL
  exact ⟨M, p, hM⟩

theorem complete_space_collapse (h : CompleteFor PSPACE (language O)) :
    PWith O = PSPACEWith O := by
  refine included_antisymm (P_subset_PSPACE O) ?_
  rw [oracle_space_eq h.1]
  exact complete_lower h

end Audit.Compiler
