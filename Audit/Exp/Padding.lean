import Audit.Exp.Bounds
import Audit.Universal.Uniform

/-!
Una cantidad 2^p(n) en unario se construye mediante duplicación. Un
cómputo polinómico en la pareja rellena cuesta tiempo exponencial en
la palabra original. Se conserva la uniformidad respecto del oráculo.
-/
namespace Audit.Exponential
open Machine Compiler Universal

abbrev Padding := Word × Nat × Nat

def more (s : Padding) := !(s.2.1 == 0)
def double (s : Padding) : Padding := (s.1,s.2.1-1,s.2.2*2)

def beginPad (p : Poly) (x : Word) : Padding := (x,p.eval x.length,1)
def endPad (p : Poly) (x : Word) : Padding := (x,0,2 ^ p.eval x.length)

def storage (p : Poly) (n : Nat) :=
  2*n + 2*p.eval n + 2 + 2 ^ p.eval n

theorem double_trace (x : Word) (i j : Nat) :
    Trace more double (2*x.length + 2*(i+j) + 2 + 2^(i+j))
      (x,j,2^i) (x,0,2^(i+j)) j := by
  have hi : 2^i ≤ 2^(i+j) := Nat.pow_le_pow_right (by decide) (Nat.le_add_right ..)
  induction j generalizing i with
  | zero =>
    exact Trace.done rfl (by simp; omega)
  | succ j ih =>
    have he : i+(j+1) = (i+1)+j := by omega
    apply Trace.more rfl (by simp; omega)
    rw [he]
    have ht := ih (i+1) (Nat.pow_le_pow_right (by decide) (Nat.le_add_right ..))
    change Trace _ _ _ (x,j,2^i*2) _ _
    rw [← Nat.pow_succ]
    exact ht

theorem padding_trace (p : Poly) (x : Word) :
    Trace more double (storage p x.length) (beginPad p x) (endPad p x) (p.eval x.length) := by
  have h := double_trace x 0 (p.eval x.length)
  rw [Nat.zero_add,Nat.pow_zero] at h
  exact h

theorem storage_exp (p : Poly) : SingleExp (storage p) :=
  (SingleExp.polynomial (2 * arg + 2 * ofPoly p + 2)).add (SingleExp.power (ofPoly p))

theorem padding_machine (p : Poly) :
    ∃ c : Cmd, ∃ cost : Nat → Nat, SingleExp cost ∧
      ∀ O x, Works .time O c x (endPad p x) (cost x.length) := by
  have hi : Can .time empty (beginPad p) :=
    can_id.pair ((can_length.evalPoly p).pair (can_const 1))
  have ht : Can .time empty more := can_snd.fst.isZero.not
  have hs : Can .time empty double :=
    can_fst.pair (can_snd.fst.pred.pair (can_snd.snd.mul (can_const 2)))
  have hb : Can .time empty (loopBody more double) :=
    ht.cond ((can_cons true).comp (can_bits.comp hs)) ((can_cons false).comp can_bits)
  obtain ⟨c,b,hc⟩ := lift hi
  obtain ⟨d,q,hd⟩ := lift hb
  let cost := fun n => b n + (1 + ((q (storage p n) + 1) * (p.eval n + 1) + 2))
  refine ⟨.seq c (.seq (.push .x true) (Compiler.loop d)),cost,?_,?_⟩
  · have h := ((storage_exp p).after q).add (SingleExp.polynomial 1)
    have hg := (h.mul (SingleExp.polynomial (ofPoly p+1))).add (SingleExp.polynomial 2)
    exact (SingleExp.polynomial b).add ((SingleExp.polynomial 1).add hg)
  · intro O x y
    have he := loop_exec (hd O) (padding_trace p x) y
    exact (hc O x y).seq ((push_exec O ⟨bits (beginPad p x),y⟩ .x true).seq he)

def padded (p : Poly) (f : Word × Nat → Bool) : Language :=
  fun x => f (x,2 ^ p.eval x.length) = true

theorem uniform_padding (p : Poly) {f : Oracle → Word × Nat → Bool} (hf : Uniform f) :
    ∃ M q, ∀ O, ETime O (padded p (f O)) M q := by
  have ha := hf.pre (show Can .time empty (fun s : Padding => (s.1,s.2.2)) from
    can_fst.pair can_snd.snd)
  obtain ⟨d,b,hd⟩ := ha
  obtain ⟨c,cost,hcost,hc⟩ := padding_machine p
  have h := (hcost.add ((storage_exp p).after b)).add (SingleExp.polynomial 3)
  obtain ⟨q,hq⟩ := h.clock
  refine ⟨decision (.seq c d),q,fun O x => ?_⟩
  have hw : width (endPad p x) ≤ storage p x.length := by
    simp [endPad,storage]
    omega
  have hm := (hc O x).seq ((hd O (endPad p x)).weaken (b.mono hw))
  obtain ⟨t,ht,hle,_⟩ := decision_moves hm
  have hh := congrArg Config.out ht
  have htime : t ≤ 2^q.eval x.length := Nat.le_trans (hle rfl) (hq _)
  unfold det
  rw [run_stable _ _ _ _ _ _ hh htime,ht]
  exact ⟨⟨_,rfl⟩,by rw [answer,Option.some.injEq]; rfl⟩

theorem padding_exp (p : Poly) {f : Word × Nat → Bool} (hf : Can .time empty f) :
    EXP (padded p f) := by
  obtain ⟨M,q,h⟩ := uniform_padding p (lift hf)
  exact ⟨M,q,h empty⟩

theorem padding_iff (L : Language) :
    EXP L ↔ ∃ (p : Poly) (f : Word × Nat → Bool), Can .time empty f ∧ L = padded p f := by
  constructor
  · rintro ⟨M,p,h⟩
    refine ⟨p,_,(can_det can_query M).result,?_⟩
    funext x
    apply propext
    exact ((bool_out (h x).1).trans (h x).2).symm
  · rintro ⟨p,f,hf,rfl⟩
    exact padding_exp p hf

end Audit.Exponential
