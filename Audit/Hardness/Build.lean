import Audit.Hardness.Logic
import Audit.Compiler.Words

/-! Producción de matrices en tiempo polinómico. En particular, una cadena
de conjunciones añade una sola copia de cada término al acumulador. -/
namespace Audit.Hardness
open Machine Compiler QBF

instance : Data Matrix := ⟨fun m => write m []⟩

theorem write_append (p : Matrix) (w u : Word) : write p (w ++ u) = write p w ++ u := by
  induction p generalizing w with
  | var i =>
    have he : unary i (w++u) = unary i w ++ u := by
      induction i with
      | zero => rfl
      | succ i ih => simp only [unary,ih,List.cons_append]
    simp [write,he]
  | neg p ih => simp [write,ih]
  | conj p q hp hq | disj p q hp hq => simp [write,hq,hp]

theorem write_front (p : Matrix) (u : Word) : write p u = write p [] ++ u :=
  write_append p [] u

theorem write_var (i : Nat) : write (.var i) [] = false :: false :: List.replicate i false ++ [true] := by
  have h : unary i [] = List.replicate i false ++ [true] := by
    induction i with
    | zero => rfl
    | succ i ih => simp [unary,ih,List.replicate_succ]
  simp [write,h]

theorem conj_width (p q : Matrix) : width (p.conj q) = width p + width q + 2 := by
  change (write _ []).length = (write _ []).length + (write _ []).length + 2
  rw [write,write_front p (write q [])]
  simp

abbrev Builds {α β : Type} [Data α] [Data β] (f : α → β) : Prop := Can .time empty f

variable {α : Type} [Data α] {f g t : α → Matrix}

theorem build_var {i : α → Nat} (hi : Builds i) :
    Builds (fun a => Matrix.var (i a)) := by
  apply ((can_cons false).comp ((can_cons false).comp
    ((hi.replicate false).append (can_const [true])))).decode
  intro a
  exact (write_var _).symm

theorem build_literal {b : α → Bool} (hb : Builds b) : Builds (fun a => literal (b a)) :=
  (hb.cond (can_const (literal true)) (can_const (literal false))).congr
    (by intro a; cases b a <;> rfl)

theorem build_neg (hf : Builds f) : Builds (fun a => (f a).neg) :=
  ((can_cons false).comp ((can_cons true).comp (can_bits.comp hf))).decode (fun _ => rfl)

theorem build_conj (hf : Builds f) (hg : Builds g) :
    Builds (fun a => (f a).conj (g a)) := by
  apply ((can_cons true).comp ((can_cons false).comp
    ((can_bits.comp hf).append (can_bits.comp hg)))).decode
  intro a
  exact congrArg (List.cons true) (congrArg (List.cons false)
    (write_front (f a) (write (g a) [])).symm)

theorem build_disj (hf : Builds f) (hg : Builds g) :
    Builds (fun a => (f a).disj (g a)) := by
  apply ((can_cons true).comp ((can_cons true).comp
    ((can_bits.comp hf).append (can_bits.comp hg)))).decode
  intro a
  exact congrArg (List.cons true) (congrArg (List.cons true)
    (write_front (f a) (write (g a) [])).symm)

theorem build_equalBit (hf : Builds f) (hg : Builds g) :
    Builds (fun a => equalBit (f a) (g a)) :=
  build_disj (build_conj hf hg) (build_conj (build_neg hf) (build_neg hg))

theorem build_mux (ht : Builds t) (hf : Builds f) (hg : Builds g) :
    Builds (fun a => mux (t a) (f a) (g a)) :=
  build_disj (build_conj ht hf) (build_conj (build_neg ht) hg)

def chain (f : Nat → Matrix) (p : Matrix) : Nat → Matrix
  | 0 => p
  | i+1 => .conj (f i) (chain f p i)

theorem chain_width {f : Nat → Matrix} (p : Matrix) (n k : Nat)
    (h : ∀ i < n, width (f i) ≤ k) :
    width (chain f p n) ≤ width p + n * (k+2) := by
  induction n with
  | zero => simp [chain]
  | succ i ih =>
    rw [chain, conj_width, Nat.succ_mul]
    have hi := ih (fun j hj => h j (by omega))
    have hk := h _ (Nat.lt_succ_self i)
    omega

theorem build_chain {f : α × Nat → Matrix} {p : α → Matrix} {n : α → Nat}
    (hf : Builds f) (hp : Builds p) (hn : Builds n) :
    Builds (fun a => chain (fun i => f (a,i)) (p a) (n a)) := by
  obtain ⟨k,hk⟩ := hf.output
  obtain ⟨b,hb⟩ := hp.output
  let F := fun a j => chain (fun i => f (a,i)) (p a) j
  have hg : Builds (fun z : α × Nat × Matrix => (f (z.1,z.2.1)).conj z.2.2) :=
    build_conj (hf.comp (can_fst.pair can_snd.fst)) can_snd.snd
  have h : Builds (fun z : α × Nat => F z.1 z.2) := by
    refine can_recurse F hp hg (fun _ _ => rfl)
      (b + arg * (k.after (2 * arg + 1) + 2)) ?_
    intro a j
    let z := width a + j
    change width (chain _ _ _) ≤ b z + z * (k (2 * z + 1) + 2)
    have hl (i : Nat) (hi : i < j) : width (f (a,i)) ≤ k (2*z+1) := by
      apply Nat.le_trans (hk _) (k.mono _)
      rw [width_pair, width_nat]
      unfold z
      omega
    exact Nat.le_trans (chain_width _ j _ hl)
      (Nat.add_le_add (Nat.le_trans (hb _) (b.mono (Nat.le_add_right ..)))
        (Nat.mul_le_mul_right _ (Nat.le_add_left ..)))
  exact h.comp (can_id.pair hn)

theorem build_every {f : α × Nat → Matrix} {n : α → Nat}
    (hf : Builds f) (hn : Builds n) :
    Builds (fun a => every (fun i => f (a,i)) (n a)) := by
  apply (build_chain hf (can_const (literal true)) hn).congr
  intro a
  induction n a with
  | zero => rfl
  | succ j ih => rw [every, chain, ih]

end Audit.Hardness
