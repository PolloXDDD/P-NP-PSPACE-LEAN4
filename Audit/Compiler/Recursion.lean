import Audit.Compiler.Loop

/-! Recursión con cotas demostradas para los acumuladores. -/
namespace Audit.Compiler
open Machine

variable {α β γ : Type} [Data α] [Data β] [Data γ] {r : Resource} {O : Oracle}

abbrev Counter (α β : Type) := α × Nat × Nat × β

def keepGoing (s : Counter α β) : Bool := !(s.2.1 == 0)

def advance (g : α × Nat × β → β) (s : Counter α β) : Counter α β :=
  (s.1, s.2.1 - 1, s.2.2.1 + 1, g (s.1, s.2.2))

theorem recursion_trace (f : α → Nat → β) (g : α × Nat × β → β)
    (eqn : ∀ a i, f a (i+1) = g (a, i, f a i))
    (a : α) (i n K : Nat) (hw : ∀ j ≤ i + n, width (f a j) ≤ K) :
    Trace keepGoing (advance g) (2 * width a + 2 * (i+n) + 3 + K)
      (a, n, i, f a i) (a, 0, i+n, f a (i+n)) n := by
  induction n generalizing i with
  | zero =>
    apply Trace.done rfl
    have h := hw i (Nat.le_refl i)
    simp only [width_pair, width_nat]
    omega
  | succ n ih =>
    apply Trace.more rfl
    · have h := hw i (Nat.le_add_right ..)
      simp only [width_pair, width_nat]
      omega
    · have he : i + (n + 1) = i + 1 + n := by omega
      rw [he] at hw ⊢
      simpa only [advance, Nat.add_sub_cancel, eqn a i] using ih (i+1) hw

theorem can_recurse (f : α → Nat → β) {g : α × Nat × β → β}
    (hz : Can r O (fun a => f a 0)) (hg : Can r O g)
    (eqn : ∀ a i, f a (i+1) = g (a, i, f a i))
    (p : Bound) (hw : ∀ a i, width (f a i) ≤ p (width a + i)) :
    Can r O (fun a : α × Nat => f a.1 a.2) := by
  let init := fun a : α × Nat => (a.1, a.2, 0, f a.1 0)
  let finish := fun a : α × Nat => (a.1, 0, a.2, f a.1 a.2)
  have hi : Can r O init :=
    can_fst.pair (can_snd.pair ((can_const 0).pair (hz.comp can_fst)))
  have ht : Can r O (keepGoing (α := α) (β := β)) := can_snd.fst.isZero.not
  have hs : Can r O (advance g) := can_fst.pair
    (can_snd.fst.pred.pair (can_snd.snd.fst.succ.pair (hg.comp (can_fst.pair can_snd.snd))))
  have h : Can r O finish := by
    refine hi.loop ht hs (2 * arg + 3 + p) arg ?_
    rintro ⟨a, n⟩
    let K := p (width (a,n)) + 2 * (width (a,n) - (width a + n))
    have hl : width a + n ≤ width (a, n) := by simp; omega
    have hb : ∀ j ≤ 0 + n, width (f a j) ≤ K := by
      intro j hj
      exact Nat.le_trans (hw a j)
        (Nat.le_trans (p.mono (show width a + j ≤ width (a,n) by omega)) (Nat.le_add_right ..))
    have htr := recursion_trace f g eqn a 0 n K hb
    have he : 2 * width a + 2 * (0+n) + 3 + K = 2 * width (a,n) + 3 + p (width (a,n)) := by
      unfold K
      omega
    rw [he, Nat.zero_add] at htr
    exact ⟨n, fun _ => show n ≤ width (a, n) by omega, htr⟩
  exact h.snd.snd.snd

theorem Can.add {f g : α → Nat} (hf : Can r O f) (hg : Can r O g) :
    Can r O (fun a => f a + g a) := by
  have h := can_recurse (r := r) (O := O) Nat.add
    (by exact can_id) (g := fun a => a.2.2 + 1) can_snd.snd.succ
    (fun _ _ => rfl) arg (by intro a i; simp [arg])
  exact h.comp (hf.pair hg)

theorem Can.sub {f g : α → Nat} (hf : Can r O f) (hg : Can r O g) :
    Can r O (fun a => f a - g a) := by
  have h := can_recurse (r := r) (O := O) (fun a i : Nat => a - i)
    (by exact can_id) (g := fun a => a.2.2 - 1) can_snd.snd.pred
    (by intro a i; simp only; omega) arg (by intro a i; simp [arg]; omega)
  exact h.comp (hf.pair hg)

theorem Can.mul {f g : α → Nat} (hf : Can r O f) (hg : Can r O g) :
    Can r O (fun a => f a * g a) := by
  have h := can_recurse (r := r) (O := O) Nat.mul
    (by exact can_const 0) (g := fun a => a.2.2 + a.1) (can_snd.snd.add can_fst)
    (fun _ _ => rfl) (arg * arg) (by
      intro a i
      rw [width_nat, width_nat]
      exact Nat.mul_le_mul (Nat.le_add_right a i) (Nat.le_add_left i a))
  exact h.comp (hf.pair hg)

theorem Can.pow {f : α → Nat} (hf : Can r O f) (n : Nat) :
    Can r O (fun a => f a ^ n) := by
  induction n with
  | zero => exact can_const 1
  | succ n ih => exact ih.mul hf

theorem Can.evalPoly {f : α → Nat} (hf : Can r O f) (p : Poly) :
    Can r O (fun a => p.eval (f a)) := (can_const p.coeff).mul (hf.succ.pow p.degree)

theorem Can.eqNat {f g : α → Nat} (hf : Can r O f) (hg : Can r O g) :
    Can r O (fun a => f a == g a) := by
  apply ((hf.sub hg).isZero.and (hg.sub hf).isZero).congr
  intro a
  apply Bool.eq_iff_iff.mpr
  simp
  omega

theorem Can.lt {f g : α → Nat} (hf : Can r O f) (hg : Can r O g) :
    Can r O (fun a => decide (f a < g a)) := by
  apply (hg.sub hf).isZero.not.congr
  intro a
  apply Bool.eq_iff_iff.mpr
  simp
  omega

theorem can_length : Can r O (fun x : Word => x.length) := by
  let test := fun z : Word × Nat => !z.1.isEmpty
  let next := fun z : Word × Nat => (z.1.tail, z.2 + 1)
  have tr (x : Word) (i N : Nat) (hN : 2 * x.length + 1 + i ≤ N) :
      Trace test next N (x, i) ([], i + x.length) x.length := by
    induction x generalizing i with
    | nil => exact Trace.done rfl (by simpa using hN)
    | cons b x ih =>
      rw [List.length_cons] at hN ⊢
      apply Trace.more rfl (by simpa using hN)
      rw [show i + (x.length + 1) = (i + 1) + x.length by omega]
      exact ih (i+1) (by omega)
  have hh : Can r O (fun x : Word => (([] : Word), x.length)) := by
    refine (can_id.pair (can_const 0)).loop (test := test) (step := next)
      can_fst.isEmpty.not (can_fst.tail.pair can_snd.succ) (2 * arg + 1) arg ?_
    intro x
    exact ⟨x.length, (fun _ => Nat.le_refl _), by
      have ht := tr x 0 (2*x.length+1) (Nat.le_refl _)
      rw [Nat.zero_add] at ht
      exact ht⟩
  exact hh.snd

end Audit.Compiler
