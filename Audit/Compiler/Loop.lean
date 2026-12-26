import Audit.Compiler.Basic

/-!
Bucles con un invariante sobre el tamaño de cada estado intermedio.
Para tiempo se acota también el número de iteraciones. Para espacio,
la prueba de terminación puede dar un número arbitrario de iteraciones.
-/
namespace Audit.Compiler
open Machine

variable {α β γ : Type} [Data α] [Data β] [Data γ] {r : Resource} {O : Oracle}

inductive Trace (test : α → Bool) (step : α → α) (N : Nat) : α → α → Nat → Prop where
  | done {a} (closed : test a = false) (size : width a ≤ N) : Trace test step N a a 0
  | more {a b n} (open' : test a = true) (size : width a ≤ N)
      (rest : Trace test step N (step a) b n) : Trace test step N a b (n + 1)

theorem Trace.initial {test : α → Bool} {step : α → α} {N n : Nat} {a b : α}
    (h : Trace test step N a b n) : width a ≤ N := by cases h <;> assumption

def loopBody (test : α → Bool) (step : α → α) (a : α) : Word :=
  if test a then true :: bits (step a) else false :: bits a

def flag (o : Option Bool) : Bool := o.getD false

def loop (c : Cmd) : Cmd := .branch .x flag (fun o => if flag o then c else .skip)

def loopCost : Resource → Nat → Nat → Nat → Nat
  | .time, _, K, n => (K + 1) * (n + 1) + 2
  | .space, N, K, _ => N + K + 3

theorem loop_exec {test : α → Bool} {step : α → α} {N n : Nat} {a b : α} {c : Cmd}
    {p : Bound} (h : ∀ u, Works r O c u (loopBody test step u) (p (width u)))
    (tr : Trace test step N a b n) (y : Word) :
    Exec r O (loop c) ⟨true :: bits a, y⟩ ⟨bits b, y⟩
      (r.cost y.length (loopCost r N (p N) n)) := by
  induction tr with
  | @done a ht hs =>
    have hb := ((h a).weaken (p.mono hs)) y
    simp only [loopBody, ht, Bool.false_eq_true, ite_false, bits_word] at hb
    have he : Exec r O (loop c) ⟨false :: bits a, y⟩ ⟨bits a, y⟩
        (r.join (r.cost (Tapes.size ⟨false :: bits a, y⟩) 1)
          (r.cost (Tapes.size ⟨bits a, y⟩) 1)) :=
      exit_exec (f := fun o => if flag o then c else .skip) (again := flag)
        (read_cons O .x false (bits a) y) rfl ((skip_exec ..).from_time r)
    apply (repeat_exec (f := fun o => if flag o then c else .skip) (again := flag)
      (read_cons O .x true (bits a) y) rfl hb he).weaken
    unfold width at hs
    cases r <;> simp only [Resource.cost, Resource.join, Side.tapes, Tapes.size,
      List.length_cons, loopCost, Nat.zero_add, Nat.mul_one] <;> omega
  | @more a b n ht hs rest ih =>
    have hb := ((h a).weaken (p.mono hs)) y
    simp only [loopBody, ht, ite_true, bits_word] at hb
    apply (repeat_exec (f := fun o => if flag o then c else .skip) (again := flag)
      (read_cons O .x true (bits a) y) rfl hb ih).weaken
    unfold width at hs
    cases r <;> simp only [Resource.cost, Resource.join, Side.tapes, Tapes.size,
      List.length_cons, loopCost]
    · rw [Nat.mul_succ _ (n + 1)]
      omega
    · omega

theorem Can.loop {init finish : α → β} {test : β → Bool} {step : β → β}
    (hi : Can r O init) (ht : Can r O test) (hs : Can r O step)
    (size time : Bound)
    (proof : ∀ a, ∃ n, (r = .time → n ≤ time (width a)) ∧
      Trace test step (size (width a)) (init a) (finish a) n) :
    Can r O finish := by
  have hb : Can r O (loopBody test step) :=
    ht.cond ((can_cons true).comp (can_bits.comp hs)) ((can_cons false).comp can_bits)
  obtain ⟨c, p, hp⟩ := hb
  obtain ⟨d, q, hq⟩ := hi
  let budget := q + size + p.after size + (p.after size + 1) * (time + 1) + 4
  refine ⟨.seq d (.seq (.push .x true) (Compiler.loop c)), budget, ?_⟩
  intro a y
  obtain ⟨n, hn, tr⟩ := proof a
  have he := loop_exec hp tr y
  have hh := (push_exec O ⟨bits (init a), y⟩ .x true).from_time r
  apply ((hq a y).seq (hh.seq he)).weaken
  have hsize : (bits (init a)).length ≤ size (width a) := tr.initial
  let i := width a
  change _ ≤ r.cost y.length
    (q i + size i + p (size i) + (p (size i) + 1) * (time i + 1) + 4)
  cases r <;> simp only [Resource.join, Resource.cost, Tapes.size, loopCost]
  · have hmul := Nat.mul_le_mul_left (p (size i) + 1) (Nat.add_le_add_right (hn rfl) 1)
    unfold i at *
    omega
  · unfold i at *
    omega

/-- Versión especialmente útil para una simulación sin reloj de tiempo. -/
theorem Can.spaceLoop {init finish : α → β} {test : β → Bool} {step : β → β}
    (hi : Can .space O init) (ht : Can .space O test) (hs : Can .space O step)
    (size : Bound) (proof : ∀ a, ∃ n, Trace test step (size (width a)) (init a) (finish a) n) :
    Can .space O finish := by
  apply hi.loop ht hs size 0
  intro a
  obtain ⟨n, hn⟩ := proof a
  exact ⟨n, (fun h => nomatch h), hn⟩

end Audit.Compiler
