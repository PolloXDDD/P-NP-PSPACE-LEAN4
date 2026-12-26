import Audit.Compiler.Recursion

/-! Operaciones sobre palabras, realizadas con las recursiones acotadas. -/
namespace Audit.Compiler
open Machine

variable {α : Type} [Data α] {r : Resource} {O : Oracle}

theorem Can.length {f : α → Word} (h : Can r O f) :
    Can r O (fun a => (f a).length) := can_length.comp h

theorem Can.replicate {f : α → Nat} (h : Can r O f) (b : Bool) :
    Can r O (fun a => List.replicate (f a) b) := by
  let g := fun _ : Nat => fun i => List.replicate i b
  have hf := can_recurse (r := r) (O := O) g (can_const [])
    ((can_cons b).comp can_snd.snd) (fun _ _ => List.replicate_succ ..) arg
    (by intro a i; simp [arg, g])
  exact hf.comp ((can_const (0 : Nat)).pair h)

theorem Can.drop {f : α → Word} {g : α → Nat} (h : Can r O f) (k : Can r O g) :
    Can r O (fun a => (f a).drop (g a)) := by
  let F := fun x : Word => fun i => x.drop i
  have hf := can_recurse (r := r) (O := O) F can_id can_snd.snd.tail
    (by intro a i; simp [F, List.tail_drop]) arg (by intro a i; simp [arg, F]; omega)
  exact hf.comp (h.pair k)

theorem Can.atD {f : α → Word} {g : α → Nat} (h : Can r O f) (k : Can r O g) :
    Can r O (fun a => (f a)[g a]?.getD false) := by
  apply (h.drop k).head.congr
  intro a
  simp [List.headD_eq_head?_getD]

def revTest (z : Word × Word) : Bool := !z.1.isEmpty

def revNext (z : Word × Word) : Word × Word := (z.1.tail, z.1.headD false :: z.2)

theorem reverse_trace (x y : Word) (N : Nat) (h : 2 * x.length + 1 + y.length ≤ N) :
    Trace revTest revNext N (x,y) ([], x.reverse ++ y) x.length := by
  induction x generalizing y with
  | nil => exact Trace.done rfl (by simpa using h)
  | cons b x ih =>
    rw [List.length_cons] at h
    rw [List.reverse_cons, List.append_assoc, List.length_cons]
    exact Trace.more rfl (by simpa using h) (ih (b :: y) (by rw [List.length_cons]; omega))

theorem can_reverse_append : Can r O (fun z : Word × Word => z.1.reverse ++ z.2) := by
  have h : Can r O (fun z : Word × Word => (([] : Word), z.1.reverse ++ z.2)) := by
    refine can_id.loop (test := revTest) (step := revNext) can_fst.isEmpty.not
      (can_fst.tail.pair (can_fst.head.cons can_snd)) arg arg ?_
    rintro ⟨x, y⟩
    exact ⟨x.length, (by intro _; change _ ≤ width (x,y); simp; omega),
      reverse_trace _ _ _ (by change _ ≤ width (x,y); simp)⟩
  exact h.snd

theorem Can.reverse {f : α → Word} (h : Can r O f) :
    Can r O (fun a => (f a).reverse) :=
  (can_reverse_append.comp (h.pair (can_const []))).congr (by simp)

theorem Can.append {f g : α → Word} (h : Can r O f) (k : Can r O g) :
    Can r O (fun a => f a ++ g a) :=
  (can_reverse_append.comp (h.reverse.pair k)).congr (by simp)

theorem Can.eqBool {f g : α → Bool} (h : Can r O f) (k : Can r O g) :
    Can r O (fun a => f a == g a) :=
  (h.cond k k.not).congr (by intro a; cases f a <;> cases g a <;> rfl)

theorem Can.take {f : α → Word} {g : α → Nat} (h : Can r O f) (k : Can r O g) :
    Can r O (fun a => (f a).take (g a)) := by
  apply (h.reverse.drop (h.length.sub k)).reverse.congr
  intro a
  simp [List.drop_reverse]
  omega

end Audit.Compiler
