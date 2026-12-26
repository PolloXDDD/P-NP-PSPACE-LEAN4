import Audit.Cook.Tableau
import Audit.Hardness.BuildReach

/-! La reducción del historial no determinista a SAT es uniforme. -/
namespace Audit.Cook
open Machine Compiler QBF Hardness

variable {α : Type} [Data α] {n t : α → Nat} {x : α → Word}

theorem build_row (M : Program) (hn : Builds n) (ht : Builds t) :
    Builds (fun a => row M (n a) (t a)) := ht.mul (build_blockSize M hn)

theorem build_eitherStep (M : Program) (hn : Builds n) (ht : Builds t) :
    Builds (fun a => eitherStep M (n a) (row M (n a) (t a)) (row M (n a) (t a+1))) := by
  have h := build_row M hn ht
  have h' := build_row M hn ht.succ
  exact build_disj (build_transition M hn h h') (build_transition (alternate M) hn h h')

theorem build_tableau (M : Program) (hn : Builds n) (ht : Builds t) (hx : Builds x) :
    Builds (fun a => tableau M (n a) (x a) (t a)) := by
  have h0 : Builds (fun a => firstRow M (n a) (x a)) :=
    build_setBits (build_blockSize M hn) (can_const 0)
      (((build_start M hn hx).comp can_fst).atD can_snd)
  apply (build_chain (build_eitherStep M (hn.comp can_fst) can_snd) h0 ht).congr
  intro a
  induction t a with
  | zero => rfl
  | succ j ih => rw [tableau,chain,ih]

theorem build_formula (M : Program) (hn : Builds n) (ht : Builds t) (hx : Builds x) :
    Builds (fun a => formula M (n a) (t a) (x a)) :=
  build_conj (build_tableau M hn ht hx) (build_var (build_row M hn ht).succ)

theorem build_sat {m : α → Matrix} (hn : Builds n) (hm : Builds m) :
    Builds (fun a => encodeSAT (n a) (m a)) := by
  apply ((hn.replicate false).append ((can_cons true).comp (can_bits.comp hm))).congr
  intro a
  unfold encodeSAT
  change List.replicate (n a) false ++ true :: write (m a) [] = _
  induction n a with
  | zero => rfl
  | succ i ih => simp only [List.replicate_succ,List.cons_append,unary,ih]

theorem build_reduction (M : Program) (p : Poly) : Builds (Cook.reduce M p) := by
  have ht : Builds (fun x : Word => p.eval x.length) := can_length.evalPoly p
  have hn := (can_length.add ht).succ
  exact build_sat (build_row M hn ht.succ) (build_formula M hn ht can_id)

theorem sat_hard : HardFor NP SAT := by
  rintro L ⟨M,p,h⟩
  exact (build_reduction M p).reduces (Cook.reduce_correct h)

end Audit.Cook
