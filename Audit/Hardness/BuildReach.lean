import Audit.Hardness.Reduction
import Audit.Hardness.BuildStep
import Audit.QBF.Prefix

/-! Construcción uniforme de los niveles de la reducción. Se genera la
matriz en orden inverso de profundidad, sin desplegar el árbol exponencial. -/
namespace Audit.Hardness
open Machine Compiler QBF

variable {α : Type} [Data α] {n s k : α → Nat}

theorem build_link (hn : Builds n) (hs : Builds s) :
    Builds (fun a => link (n a) (s a)) := by
  have hm := (hs.add hn).add hn
  have hf := hm.add hn
  have hd := hf.succ
  exact build_mux (build_var hf)
    (build_conj (build_copy hn hm hd) (build_copy hn (hs.add hn) (hd.add hn)))
    (build_conj (build_copy hn hs hd) (build_copy hn hm (hd.add hn)))

def stride (w : Nat) := w+w+w+1

theorem next_eq (s w : Nat) : nextPos w s = s + stride w := by
  unfold nextPos flag mid stride
  omega

def bottomUp (M : Program) (n k j : Nat) :=
  let w := blockSize M n
  let d := stride w
  chain (fun i => link w ((k - (i+1)) * d))
    (transition M n (k*d) (k*d+w)) j

theorem bottomUp_eq (M : Program) (n k j : Nat) (h : j ≤ k) :
    bottomUp M n k j = reach M n ((k-j) * stride (blockSize M n)) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    let d := stride (blockSize M n)
    have he : (k - (j+1)) * d + d = (k-j) * d := by
      rw [← Nat.succ_mul,show (k - (j+1)).succ = k-j by omega]
    rw [reach,next_eq,he,← ih (by omega)]
    rfl

theorem build_reach (M : Program) (hn : Builds n) (hk : Builds k) :
    Builds (fun a => reach M (n a) 0 (k a)) := by
  have hw := build_blockSize M hn
  have hd := ((hw.add hw).add hw).succ
  have he := hk.mul hd
  have hp := build_transition M hn he (he.add hw)
  have hf : Builds (fun z : α × Nat =>
      link (blockSize M (n z.1)) ((k z.1 - (z.2+1)) * stride (blockSize M (n z.1)))) :=
    build_link (hw.comp can_fst) (((hk.comp can_fst).sub can_snd.succ).mul (hd.comp can_fst))
  apply (build_chain hf hp hk).congr
  intro a
  change bottomUp M (n a) (k a) (k a) = _
  rw [bottomUp_eq _ _ _ _ (Nat.le_refl _),Nat.sub_self,Nat.zero_mul]

theorem build_tab {f : α × Nat → Bool} (hn : Builds n) (hf : Builds f) :
    Builds (fun a => tab (n a) (fun i => f (a,i))) := by
  let F := fun a j => tab j (fun i => f (a,i))
  have h : Builds (fun z : α × Nat => F z.1 z.2) := by
    refine can_recurse F (can_const []) (can_snd.snd.append
      ((hf.comp (can_fst.pair can_snd.fst)).cons (can_const []))) ?_ arg ?_
    · intro a i
      simp [F,tab,List.range_succ]
    · intro a i
      simp [F,arg]
  exact h.comp (can_id.pair hn)

theorem build_stack {f : α → Word} (hn : Builds n) (hf : Builds f) :
    Builds (fun a => stack (n a) (f a)) :=
  (build_tab hn (can_snd.lt (hf.length.comp can_fst))).append
    (build_tab hn ((hf.comp can_fst).atD can_snd))

theorem build_start (M : Program) {f : α → Word} (hn : Builds n) (hf : Builds f) :
    Builds (fun a => serialize M (n a) (start (f a))) :=
  (can_const (tab (headerSize M) (control 0 none))).append
    ((build_stack hn hf).append (build_stack hn (can_const [])))

theorem build_matrix (M : Program) {f : α → Word} (hn : Builds n) (hk : Builds k)
    (hf : Builds f) : Builds (fun a => matrix M (n a) (k a) (f a)) := by
  have hw := build_blockSize M hn
  have hb := build_start M hn hf
  exact build_conj
    (build_conj (build_setBits hw (can_const 0) ((hb.comp can_fst).atD can_snd))
      (build_var hw.succ))
    (build_reach M hn hk)

theorem build_rounds (hn : Builds n) (hk : Builds k) :
    Builds (fun a => (rounds (n a) (k a)).map quantBit) := by
  let F := fun w i => (rounds w i).map quantBit
  have h : Builds (fun z : Nat × Nat => F z.1 z.2) := by
    have hd : Builds (fun z : Nat × Nat × Word => z.1) := can_fst
    refine can_recurse F (can_const []) ((hd.replicate false).append
      ((can_cons true).comp (((hd.add hd).replicate false).append can_snd.snd))) ?_
      (arg * (3 * arg + 1)) ?_
    · intro w i
      simp [F,rounds,exBlock,List.map_replicate,quantBit]
    · intro w i
      rw [width_word, width_nat]
      simp only [F,List.length_map]
      have he : (rounds w i).length = i * (3*w+1) := by
        induction i with
        | zero => simp [rounds]
        | succ i ih => rw [round_length,ih,Nat.succ_mul i (3*w+1)]; omega
      rw [he]
      change _ ≤ (w+i) * (3 * (w+i) + 1)
      exact Nat.mul_le_mul (by omega) (by omega)
  exact h.comp (hn.pair hk)

theorem build_quantifiers (hn : Builds n) (hk : Builds k) :
    Builds (fun a => (quantifiers (n a) (k a)).map quantBit) := by
  apply (((hn.add hn).replicate false).append (build_rounds hn hk)).congr
  intro a
  simp [quantifiers,exBlock,List.map_replicate,quantBit]

theorem build_instance (M : Program) {f : α → Word} (hn : Builds n) (hk : Builds k)
    (hf : Builds f) : Builds (fun a => instanceWord M (n a) (k a) (f a)) := by
  have hq := build_quantifiers (build_blockSize M hn) hk
  have hm := build_matrix M hn hk hf
  apply (can_bits.comp (hq.pair hm)).congr
  intro a
  rw [instanceWord,encodeQBF,put_eq_pack]
  rfl

theorem build_reduce (M : Program) (p : Poly) : Builds (reduce M p) := by
  have hn : Builds (fun x : Word => p.eval x.length + 1) := (can_length.evalPoly p).succ
  exact build_instance M hn ((can_const (cap M+1)).add (hn.succ.add hn.succ)) can_id

end Audit.Hardness
