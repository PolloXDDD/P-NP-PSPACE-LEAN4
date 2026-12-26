import Audit.Compiler.Computable
import Audit.Simulation

/-! Un fragmento correcto con 0 se compila una sola vez y sigue siendo
correcto en cualquier contexto y con cualquier oráculo de ejecución. -/
namespace Audit.Universal
open Machine Compiler

def test0 : Test → Test
  | .query => .negative
  | t => t

def pureCode : Cmd → Cmd
  | .skip => .skip
  | .push d b => .push d b
  | .seq c d => .seq (pureCode c) (pureCode d)
  | .branch t r f => .branch (test0 t) r (fun a => pureCode (f a))

theorem size_pure (c : Cmd) : (pureCode c).size = c.size := by
  induction c with
  | skip | push => rfl
  | seq c d ih ik => simp [pureCode,Cmd.size,ih,ik]
  | branch t r f ih => simp [pureCode,Cmd.size,ih]

theorem addr_pure (f : Option Bool → Cmd) (pc : Nat) :
    Cmd.addr (fun a => pureCode (f a)) pc = Cmd.addr f pc := by
  funext o
  rcases o with _|(_|_) <;> simp [Cmd.addr,size_pure]

theorem test0_instr (t : Test) (k : Option Bool → Nat) :
    (test0 t).instr k = withoutQueries (t.instr k) := by cases t <;> rfl

theorem emit_pure (c : Cmd) (pc k : Nat) :
    (pureCode c).emit pc k = (c.emit pc k).map withoutQueries := by
  induction c generalizing pc k with
  | skip => rfl
  | push d b => cases d <;> rfl
  | seq c d ih ik => simp only [pureCode,Cmd.emit,List.map_append,size_pure,ih,ik]
  | branch t r f ih =>
    simp only [pureCode,Cmd.emit,addr_pure,test0_instr,List.map_cons,List.map_append,ih]

/-- Un contexto que queda quieto en todas las direcciones externas. -/
def isolate (pc : Nat) (D : Program) : Program :=
  (List.range pc).map Instr.jump ++ D

theorem isolate_at (pc : Nat) (D : Program) : At (isolate pc D) pc D := by
  have h := (at_self (isolate pc D)).right
  simpa [isolate] using h

theorem isolate_else (pc : Nat) (D : Program) (i : Nat)
    (h : ¬ (pc ≤ i ∧ i < pc + D.length)) : fetch (isolate pc D) i = .jump i := by
  by_cases hi : i < pc
  · simp [fetch,isolate,List.getElem?_append_left (by simp [hi] :
      i < ((List.range pc).map Instr.jump).length),List.getElem?_eq_getElem
        (show i < (List.range pc).length by simpa)]
  · have he : (isolate pc D).length ≤ i := by simp [isolate]; omega
    rw [fetch,List.getElem?_eq_none he]
    rfl

theorem isolate_prefix (M D : Program) (pc : Nat) (O : Oracle)
    (h : At M pc (D.map withoutQueries)) (a : Config) (t : Nat) :
    ∃ u ≤ t, run M O zeros a u = run (isolate pc D) empty zeros a t ∧
    ∀ i ≤ u, run M O zeros a i = run (isolate pc D) empty zeros a i := by
  induction t generalizing a with
  | zero => exact ⟨0,Nat.le_refl _,rfl,fun i h => by rw [Nat.eq_zero_of_le_zero h]; rfl⟩
  | succ t ih =>
    by_cases ha : pc ≤ a.pc ∧ a.pc < pc + D.length
    · let j := a.pc - pc
      have hj : j < D.length := by unfold j; omega
      have hpc : pc + j = a.pc := Nat.add_sub_of_le ha.1
      have hi : D[j]? = some D[j] := List.getElem?_eq_getElem hj
      have he := isolate_at pc D _ _ hi
      have hg := h j (withoutQueries D[j]) (by rw [List.getElem?_map,hi]; rfl)
      rw [hpc] at he hg
      have hs : step M O false a = step (isolate pc D) empty false a := by
        unfold step
        rw [he,hg]
        cases D[j] <;> rfl
      obtain ⟨u,hu,hr,hpref⟩ := ih (step M O false a)
      refine ⟨u+1,Nat.succ_le_succ hu,?_,?_⟩
      · rw [run,run]
        change _ = run _ _ zeros (step _ _ false a) t
        rw [← hs]
        exact hr
      · rintro (_|i) hi
        · rfl
        · rw [run,run]
          change _ = run _ _ zeros (step _ _ false a) i
          rw [← hs]
          exact hpref i (Nat.le_of_succ_le_succ hi)
    · have hs : step (isolate pc D) empty false a = a := by
        unfold step
        rw [isolate_else pc D _ ha]
        cases a.out <;> rfl
      have he (n : Nat) : run (isolate pc D) empty zeros a n = a := by
        induction n with
        | zero => rfl
        | succ n hk => rw [run_succ,hk]; exact hs
      exact ⟨0,Nat.zero_le _,(he _).symm,fun i h => by rw [Nat.eq_zero_of_le_zero h]; rfl⟩

theorem isolate_run (M D : Program) (pc : Nat) (O : Oracle)
    (h : At M pc (D.map withoutQueries)) (a : Config) (t : Nat) :
    ∃ u ≤ t, run M O zeros a u = run (isolate pc D) empty zeros a t := by
  obtain ⟨u,hu,he,_⟩ := isolate_prefix M D pc O h a t
  exact ⟨u,hu,he⟩

theorem pure_exec {r : Resource} {c : Cmd} {a b : Tapes} {n : Nat}
    (h : Exec r empty c a b n) (O : Oracle) : Exec r O (pureCode c) a b n := by
  intro M pc k ha
  rw [emit_pure] at ha
  obtain ⟨t,ht,hle,hs⟩ := h (isolate_at pc (c.emit pc k))
  obtain ⟨u,hu,he,hpref⟩ := isolate_prefix M _ _ O ha (a.atPC pc) t
  refine ⟨u,he.trans ht,fun hr => Nat.le_trans hu (hle hr),fun hr i hi => ?_⟩
  rw [hpref i hi]
  exact hs hr i (Nat.le_trans hi hu)

end Audit.Universal
