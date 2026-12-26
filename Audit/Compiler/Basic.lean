import Audit.Compiler.Computable

/-! Combinadores de lectura y elección. -/
namespace Audit.Compiler
open Machine

variable {α β γ δ : Type} [Data α] [Data β] [Data γ] [Data δ] {r : Resource} {O : Oracle}

theorem Can.recode {f : α → β} (h : Can r O f) {i : γ → α} {g : γ → δ}
    (hi : ∀ x, bits (i x) = bits x) (ho : ∀ x, bits (f (i x)) = bits (g x)) :
    Can r O g := by
  obtain ⟨c, p, hp⟩ := h
  refine ⟨c, p, fun x y => ?_⟩
  have hx := hp (i x) y
  unfold width at hx
  rw [hi, ho] at hx
  exact hx

theorem can_bits : Can r O (fun x : α => bits x) :=
  (can_id (α := α)).recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem Can.decode {f : α → Word} {g : α → β} (h : Can r O f)
    (he : ∀ a, f a = bits (g a)) : Can r O g :=
  h.recode (i := id) (fun _ => rfl) he

def popX (f : Option Bool → Cmd) : Cmd := .branch .x never f

theorem popX_exec {s : Tapes} {x y : Word} {b : Bool} {f : Option Bool → Cmd} {n : Nat}
    (h : Exec r O (f (some b)) ⟨x, y⟩ s n) :
    Exec r O (popX f) ⟨b :: x, y⟩ s (r.join (r.cost (x.length + 1 + y.length) 1) n) :=
  exit_exec (f := f) (again := never) (read_cons O .x b x y) rfl h

theorem popX_nil {s : Tapes} {y : Word} {f : Option Bool → Cmd} {n : Nat}
    (h : Exec r O (f none) ⟨[], y⟩ s n) :
    Exec r O (popX f) ⟨[], y⟩ s (r.join (r.cost (0 + y.length) 1) n) :=
  exit_exec (f := f) (again := never) (read_nil O .x y) rfl h

def selectCmd (c d : Cmd) : Cmd :=
  popX (fun _ => popX (fun b => popX (fun _ => if b.getD false then c else d)))

theorem select_exec {x y : Word} {b : Bool} {c d : Cmd} {s : Tapes} {n : Nat}
    (h : Exec r O (if b then c else d) ⟨x, y⟩ s (r.cost y.length n)) :
    Exec r O (selectCmd c d) ⟨pack [b] x, y⟩ s (r.cost y.length (x.length + n + 4)) := by
  unfold selectCmd
  apply Exec.weaken
  · apply popX_exec
    apply popX_exec
    apply popX_exec
    exact h
  · cases r <;> simp only [Resource.cost, Resource.join, pack, List.length_cons] <;> omega

theorem can_select {g h : α → β} (hg : Can r O g) (hh : Can r O h) :
    Can r O (fun z : Bool × α => if z.1 then g z.2 else h z.2) := by
  obtain ⟨c, p, hp⟩ := hg
  obtain ⟨d, q, hq⟩ := hh
  refine ⟨selectCmd c d, arg + (p + q) + 4, ?_⟩
  rintro ⟨b, a⟩ y
  have hl : width a ≤ width (b, a) := by simp
  have h : Exec r O (if b then c else d) ⟨bits a, y⟩ ⟨bits (if b then g a else h a), y⟩
      (r.cost y.length ((p + q).val (width (b, a)))) := by
    cases b
    · exact ((hq a).weaken (Nat.le_trans (q.mono hl) (Nat.le_add_left _ (p (width (false, a)))))) y
    · exact ((hp a).weaken (Nat.le_trans (p.mono hl) (Nat.le_add_right _ (q (width (true, a)))))) y
  apply (select_exec h).weaken
  change r.cost _ (width a + _ + _) ≤ r.cost _ (width (b, a) + _ + 4)
  cases r <;> simp only [Resource.cost] <;> omega

theorem Can.cond {f : γ → Bool} {g h : γ → β} (hf : Can r O f) (hg : Can r O g)
    (hh : Can r O h) : Can r O (fun x => if f x then g x else h x) :=
  (can_select hg hh).comp (hf.pair can_id)

theorem Can.not {f : α → Bool} (h : Can r O f) : Can r O (fun x => !(f x)) :=
  (h.cond (can_const false) (can_const true)).congr (by intro x; cases f x <;> rfl)

theorem Can.and {f g : α → Bool} (h : Can r O f) (k : Can r O g) :
    Can r O (fun x => f x && g x) :=
  (h.cond k (can_const false)).congr (by intro x; cases f x <;> rfl)

theorem Can.or {f g : α → Bool} (h : Can r O f) (k : Can r O g) :
    Can r O (fun x => f x || g x) :=
  (h.cond (can_const true) k).congr (by intro x; cases f x <;> rfl)

theorem can_cons (b : Bool) : Can r O (fun w : Word => b :: w) := by
  apply Can.of_time
  exact ⟨.push .x b, 1, fun w y => push_exec O ⟨w, y⟩ .x b⟩

theorem Can.cons {f : α → Bool} {g : α → Word} (h : Can r O f) (k : Can r O g) :
    Can r O (fun x => f x :: g x) :=
  (h.cond ((can_cons true).comp k) ((can_cons false).comp k)).congr
    (by intro x; cases f x <;> rfl)

theorem can_tail : Can r O (fun w : Word => w.tail) := by
  apply Can.of_time
  refine ⟨popX (fun _ => .skip), 2, ?_⟩
  rintro (_ | ⟨b, w⟩) y
  · exact popX_nil (f := fun _ => .skip) (skip_exec ..)
  · exact popX_exec (f := fun _ => .skip) (skip_exec ..)

theorem can_head (f : Option Bool → Bool) :
    Can r O (fun w : Word => f w.head?) := by
  apply Can.of_time
  let k := fun o => Cmd.seq (clear .x) (.push .x (f o))
  refine ⟨popX k, 2 * arg + 4, ?_⟩
  rintro (_ | ⟨b, w⟩) y
  · exact popX_nil (f := k) ((clear_exec O .x [] y).seq (push_exec O _ .x (f none)))
  · have h := popX_exec (b := b) (f := k)
      ((clear_exec O .x w y).seq (push_exec O _ .x (f (some b))))
    exact h.weaken (by change 1 + (2 * w.length + 2 + 1) ≤ 2 * (b :: w).length + 4
                       rw [List.length_cons]; omega)

theorem Can.tail {f : α → Word} (h : Can r O f) : Can r O (fun x => (f x).tail) :=
  can_tail.comp h

theorem Can.head {f : α → Word} (h : Can r O f) :
    Can r O (fun x => (f x).headD false) :=
  ((can_head (fun o => o.getD false)).comp h).congr (by intro x; cases f x <;> rfl)

theorem Can.isEmpty {f : α → Word} (h : Can r O f) : Can r O (fun x => (f x).isEmpty) :=
  ((can_head Option.isNone).comp h).congr (by intro x; cases f x <;> rfl)

theorem can_query : Can r O O := by
  apply Can.of_time
  let k := fun (o : Option Bool) => Cmd.seq (clear .x) (.push .x (o.getD false))
  refine ⟨.branch .query never k, 2 * arg + 4, fun w y => ?_⟩
  have he : Test.read O .query ⟨w, y⟩ = (some (O w), ⟨w, y⟩) := rfl
  exact exit_exec (again := never) (f := k) he rfl
    ((clear_exec O .x w y).seq (push_exec O _ .x (O w))) |>.weaken
      (by change 1 + (2 * w.length + 2 + 1) ≤ 2 * w.length + 4; omega)

theorem Can.succ {f : α → Nat} (h : Can r O f) : Can r O (fun x => f x + 1) :=
  ((can_cons false).comp (can_bits.comp h)).decode (fun _ => (List.replicate_succ ..).symm)

theorem Can.pred {f : α → Nat} (h : Can r O f) : Can r O (fun x => f x - 1) :=
  (can_bits.comp h).tail.decode (by
    intro x
    change (List.replicate (f x) false).tail = List.replicate (f x - 1) false
    cases f x <;> simp [List.replicate_succ])

theorem Can.isZero {f : α → Nat} (h : Can r O f) : Can r O (fun x => f x == 0) :=
  (can_bits.comp h).isEmpty.congr (by
    intro x
    change (List.replicate (f x) false).isEmpty = _
    cases f x <;> simp [List.replicate_succ])

end Audit.Compiler
