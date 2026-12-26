import Audit.QBF.Reader

/-! Representación binaria de los estados del lector y realización de su paso. -/
namespace Audit.QBF.Reader
open Machine Compiler

def stackBits : List Frame → Word
  | [] => []
  | .neg :: s => false :: false :: false :: stackBits s
  | .left d :: s => false :: true :: d :: stackBits s
  | .right d a :: s => true :: d :: a :: stackBits s

instance : Data (List Frame) := ⟨stackBits⟩

theorem stack_width (s : List Frame) : width s = 3 * s.length := by
  induction s with
  | nil => rfl
  | cons f s ih =>
    unfold width at *
    change (stackBits _).length = 3 * (f :: s).length
    change (stackBits s).length = _ at ih
    cases f <;> simp only [stackBits, List.length_cons, ih] <;> omega

abbrev Parts := Nat × Word × List Frame × Nat × Bool

def parts : Cursor → Parts
  | .need w s => (0, w, s, 0, false)
  | .index w s i => (1, w, s, i, false)
  | .give w s b => (2, w, s, 0, b)
  | .bad => (3, [], [], 0, false)

instance : Data Cursor := ⟨fun c => bits (parts c)⟩

variable {α : Type} [Data α] {r : Resource} {O : Oracle}

theorem can_parts {f : α → Cursor} (h : Can r O f) :
    Can r O (fun x => parts (f x)) :=
  h.recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem can_cursor {f : α → Cursor} (h : Can r O (fun x => parts (f x))) :
    Can r O f := h.recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem can_need {w : α → Word} {s : α → List Frame} (hw : Can r O w) (hs : Can r O s) :
    Can r O (fun x => Cursor.need (w x) (s x)) :=
  can_cursor ((can_const 0).pair (hw.pair (hs.pair (can_const (0,false)))))

theorem can_index {w : α → Word} {s : α → List Frame} {i : α → Nat}
    (hw : Can r O w) (hs : Can r O s) (hi : Can r O i) :
    Can r O (fun x => Cursor.index (w x) (s x) (i x)) :=
  can_cursor ((can_const 1).pair (hw.pair (hs.pair (hi.pair (can_const false)))))

theorem can_give {w : α → Word} {s : α → List Frame} {b : α → Bool}
    (hw : Can r O w) (hs : Can r O s) (hb : Can r O b) :
    Can r O (fun x => Cursor.give (w x) (s x) (b x)) :=
  can_cursor ((can_const 2).pair (hw.pair (hs.pair ((can_const 0).pair hb))))

theorem can_stack_empty {s : α → List Frame} (hs : Can r O s) :
    Can r O (fun x => (s x).isEmpty) := by
  apply (can_bits.comp hs).isEmpty.congr
  intro x
  cases s x with
  | nil => rfl
  | cons f t => cases f <;> rfl

theorem can_stack_tail {s : α → List Frame} (hs : Can r O s) :
    Can r O (fun x => (s x).tail) := by
  apply (can_bits.comp hs).tail.tail.tail.decode
  intro x
  cases s x with
  | nil => rfl
  | cons f t => cases f <;> rfl

theorem can_neg {s : α → List Frame} (hs : Can r O s) :
    Can r O (fun x => Frame.neg :: s x) :=
  ((can_const false).cons ((can_const false).cons
    ((can_const false).cons (can_bits.comp hs)))).decode (fun _ => rfl)

theorem can_left {s : α → List Frame} {d : α → Bool} (hd : Can r O d) (hs : Can r O s) :
    Can r O (fun x => Frame.left (d x) :: s x) :=
  ((can_const false).cons ((can_const true).cons
    (hd.cons (can_bits.comp hs)))).decode (fun _ => rfl)

theorem can_right {s : α → List Frame} {d b : α → Bool}
    (hd : Can r O d) (hb : Can r O b) (hs : Can r O s) :
    Can r O (fun x => Frame.right (d x) (b x) :: s x) :=
  ((can_const true).cons (hd.cons (hb.cons (can_bits.comp hs)))).decode (fun _ => rfl)

theorem can_read_need {w : α → Word} {s : α → List Frame} {v : α → Word}
    (hw : Can r O w) (hs : Can r O s) :
    Can r O (fun x => next (v x) (.need (w x) (s x))) := by
  apply (hw.tail.isEmpty.cond (can_const Cursor.bad)
    (hw.head.cond (can_need hw.tail.tail (can_left hw.tail.head hs))
      (hw.tail.head.cond (can_need hw.tail.tail (can_neg hs))
        (can_index hw.tail.tail hs (can_const 0))))).congr
  intro x
  rcases w x with _ | ⟨_ | _, _ | ⟨_ | _, w⟩⟩ <;> rfl

theorem can_read_index {w : α → Word} {s : α → List Frame} {v : α → Word} {i : α → Nat}
    (hw : Can r O w) (hs : Can r O s) (hv : Can r O v) (hi : Can r O i) :
    Can r O (fun x => next (v x) (.index (w x) (s x) (i x))) := by
  apply (hw.isEmpty.cond (can_const Cursor.bad)
    (hw.head.cond ((hi.lt hv.length).cond
      (can_give hw.tail hs (hv.atD hi)) (can_const Cursor.bad))
      (can_index hw.tail hs hi.succ))).congr
  intro x
  rcases w x with _ | ⟨_ | _,w⟩ <;> simp [next]

theorem can_read_give {w : α → Word} {s : α → List Frame} {v : α → Word} {b : α → Bool}
    (hw : Can r O w) (hs : Can r O s) (hb : Can r O b) :
    Can r O (fun x => next (v x) (.give (w x) (s x) (b x))) := by
  have h := can_bits.comp hs
  have d := h.tail.head
  have a := h.tail.tail.head
  have ht := can_stack_tail hs
  apply ((can_stack_empty hs).cond (can_give hw hs hb)
    (h.head.cond (can_give hw ht (d.cond (a.or hb) (a.and hb)))
      (d.cond (can_need hw (can_right a hb ht)) (can_give hw ht hb.not)))).congr
  intro x
  cases s x with
  | nil => rfl
  | cons f t => cases f <;> rfl

theorem can_read : Can r O (fun z : Word × Cursor => next z.1 z.2) := by
  have h := can_parts (can_snd (α := Word) (r := r) (O := O))
  have tag := h.fst
  have w := h.snd.fst
  have s := h.snd.snd.fst
  have i := h.snd.snd.snd.fst
  have b := h.snd.snd.snd.snd
  apply (tag.isZero.cond (can_read_need (v := Prod.fst) w s)
    ((tag.eqNat (can_const 1)).cond (can_read_index w s can_fst i)
      ((tag.eqNat (can_const 2)).cond (can_read_give (v := Prod.fst) w s b)
        (can_const Cursor.bad)))).congr
  rintro ⟨v,c⟩
  cases c <;> rfl

theorem can_active : Can r O active := by
  have h := can_parts (can_id (r := r) (O := O))
  apply ((h.fst.lt (can_const 2)).or
    ((h.fst.eqNat (can_const 2)).and (can_stack_empty h.snd.snd.fst).not)).congr
  intro c
  cases c <;> rfl

theorem can_result : Can r O result := by
  have h := can_parts (can_id (r := r) (O := O))
  apply ((h.fst.eqNat (can_const 2)).and
    ((h.snd.fst.isEmpty.and (can_stack_empty h.snd.snd.fst)).and h.snd.snd.snd.snd)).congr
  intro c
  cases c <;> rfl

end Audit.QBF.Reader
