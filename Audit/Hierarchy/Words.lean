import Audit.Hierarchy.Loop
import Audit.Compiler.Words

/-! Contadores unarios y comparación exacta de dos palabras. -/
namespace Audit.Hierarchy
open Machine Compiler

variable {α β : Type} [Data α] [Data β] {O : Oracle}

theorem grow_trace {test : α → Bool} {step : α → α} {N M n : Nat} {a b : α}
    (t : Trace test step N a b n) (h : N ≤ M) : Trace test step M a b n := by
  induction t with
  | done ht hs => exact .done ht (Nat.le_trans hs h)
  | more ht hs _ ih => exact .more ht (Nat.le_trans hs h) ih

/-- Recursión con un acumulador cuyo tamaño no supera el tamaño de
la entrada más el número de pasos ya realizados. -/
theorem lin_recurse (f : α → Nat → β) {g : α × Nat × β → β}
    (hz : Linear O (fun a => f a 0)) (hg : Linear O g)
    (eqn : ∀ a i, f a (i+1) = g (a,i,f a i))
    (hw : ∀ a i, width (f a i) ≤ width a + i) :
    Linear O (fun a : α × Nat => f a.1 a.2) := by
  let init := fun a : α × Nat => (a.1,a.2,0,f a.1 0)
  let finish := fun a : α × Nat => (a.1,0,a.2,f a.1 a.2)
  have hi : Linear O init :=
    lin_fst.pair (lin_snd.pair ((lin_const 0).pair (hz.comp lin_fst)))
  have ht : Linear O (keepGoing (α := α) (β := β)) := lin_snd.fst.isZero.not
  have hs : Linear O (advance g) := lin_fst.pair
    (lin_snd.fst.pred.pair (lin_snd.snd.fst.succ.pair (hg.comp (lin_fst.pair lin_snd.snd))))
  have h : Linear O finish := by
    refine hi.loop ht hs 3 ?_
    rintro ⟨a,n⟩
    have htr := recursion_trace f g eqn a 0 n (width a + n)
      (fun j hj => Nat.le_trans (hw a j) (by omega))
    rw [Nat.zero_add] at htr
    exact ⟨n,grow_trace htr (by simp; omega)⟩
  exact h.snd.snd.snd

theorem Linear.add {f g : α → Nat} (hf : Linear O f) (hg : Linear O g) :
    Linear O (fun a => f a + g a) :=
  (lin_recurse Nat.add lin_id (g := fun a => a.2.2 + 1) lin_snd.snd.succ
    (fun _ _ => rfl) (by simp)).comp (hf.pair hg)

theorem Linear.sub {f g : α → Nat} (hf : Linear O f) (hg : Linear O g) :
    Linear O (fun a => f a - g a) :=
  (lin_recurse (fun a i : Nat => a - i) lin_id (g := fun a => a.2.2 - 1) lin_snd.snd.pred
    (by intro a i; simp only; omega) (by intro a i; simp; omega)).comp (hf.pair hg)

theorem Linear.eqNat {f g : α → Nat} (hf : Linear O f) (hg : Linear O g) :
    Linear O (fun a => f a == g a) := by
  apply ((hf.sub hg).isZero.and (hg.sub hf).isZero).congr
  intro a
  apply Bool.eq_iff_iff.mpr
  simp
  omega

theorem Linear.le {f g : α → Nat} (hf : Linear O f) (hg : Linear O g) :
    Linear O (fun a => decide (f a ≤ g a)) := by
  apply (hf.sub hg).isZero.congr
  intro a
  apply Bool.eq_iff_iff.mpr
  simp
  omega

theorem lin_length : Linear O (fun x : Word => x.length) := by
  let test := fun z : Word × Nat => !z.1.isEmpty
  let next := fun z : Word × Nat => (z.1.tail,z.2+1)
  have tr (x : Word) (i N : Nat) (hN : 2*x.length + 1 + i ≤ N) :
      Trace test next N (x,i) ([],i+x.length) x.length := by
    induction x generalizing i with
    | nil => exact Trace.done rfl (by simpa using hN)
    | cons b x ih =>
      rw [List.length_cons] at hN ⊢
      apply Trace.more rfl (by simpa using hN)
      rw [show i + (x.length + 1) = (i + 1) + x.length by omega]
      exact ih (i+1) (by omega)
  have hh : Linear O (fun x : Word => (([] : Word),x.length)) := by
    refine (lin_id.pair (lin_const 0)).loop (test := test) (step := next)
      lin_fst.isEmpty.not (lin_fst.tail.pair lin_snd.succ) 2 ?_
    intro x
    have ht := tr x 0 (2*(width x+1)) (by simp; omega)
    rw [Nat.zero_add] at ht
    exact ⟨x.length,ht⟩
  exact hh.snd

theorem Linear.length {f : α → Word} (h : Linear O f) : Linear O (fun a => (f a).length) :=
  lin_length.comp h

theorem Linear.reverse {f : α → Word} (h : Linear O f) : Linear O (fun a => (f a).reverse) := by
  have hr : Linear O (fun w : Word => (([] : Word),w.reverse)) := by
    refine (lin_id.pair (lin_const [])).loop (test := revTest) (step := revNext)
      lin_fst.isEmpty.not (lin_fst.tail.pair (lin_fst.head.cons lin_snd)) 2 ?_
    intro w
    have tr := reverse_trace w [] (2*(width w+1)) (by simp; omega)
    rw [List.append_nil] at tr
    exact ⟨_,tr⟩
  exact hr.snd.comp h

theorem Linear.eqBool {f g : α → Bool} (h : Linear O f) (k : Linear O g) :
    Linear O (fun a => f a == g a) :=
  (h.cond k k.not).congr (by intro a; cases f a <;> cases g a <;> rfl)

/-- Se retira un bit de cada palabra mientras coincidan sus cabezas. -/
def matching (z : Word × Word) :=
  !z.1.isEmpty && !z.2.isEmpty && (z.1.headD false == z.2.headD false)

def trim (z : Word × Word) := (z.1.tail,z.2.tail)

theorem trim_trace (x y : Word) (N : Nat) (h : width (x,y) ≤ N) :
    ∃ z n, Trace matching trim N (x,y) z n ∧ (z.1 = [] ∧ z.2 = [] ↔ x = y) := by
  induction x generalizing y with
  | nil => exact ⟨_,_,.done rfl h,by simp [eq_comm]⟩
  | cons b x ih =>
    cases y with
    | nil => exact ⟨_,_,.done rfl h,by simp⟩
    | cons d y =>
      by_cases e : b = d
      · subst d
        obtain ⟨z,n,ht,he⟩ := ih y (by simp at h ⊢; omega)
        exact ⟨z,n+1,.more (by simp [matching]) h ht,by simpa using he⟩
      · exact ⟨_,_,.done (by simp [matching,e]) h,by simp [e]⟩

theorem lin_eq : Linear O (fun z : Word × Word => z.1 == z.2) := by
  have ht : Linear O matching := (lin_fst.isEmpty.not.and lin_snd.isEmpty.not).and
    (lin_fst.head.eqBool lin_snd.head)
  have hs : Linear O trim := lin_fst.tail.pair lin_snd.tail
  have tr (z : Word × Word) := trim_trace z.1 z.2 (1*(width z+1)) (by rw [Nat.one_mul]; exact Nat.le_succ _)
  let last := fun z => Classical.choose (tr z)
  have spec (z) : ∃ n, Trace matching trim (1*(width z+1)) z (last z) n ∧
      ((last z).1 = [] ∧ (last z).2 = [] ↔ z.1 = z.2) := Classical.choose_spec (tr z)
  have h : Linear O last := lin_id.loop ht hs 1 fun z =>
    let ⟨n,t,_⟩ := spec z
    ⟨n,t⟩
  apply (h.fst.isEmpty.and h.snd.isEmpty).congr
  intro z
  obtain ⟨_,_,he⟩ := spec z
  exact Bool.eq_iff_iff.mpr (by simpa using he)

end Audit.Hierarchy
