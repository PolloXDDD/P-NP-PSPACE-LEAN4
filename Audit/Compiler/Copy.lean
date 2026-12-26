import Audit.Compiler.Transfer

/-! Duplicación y proyecciones sin instrucciones de copia de coste unitario.
Las operaciones conservan el sufijo y de quien llama. -/
namespace Audit.Compiler
open Machine

def clear (d : Side) : Cmd := rawLoop d (fun _ => .skip)
def discard (d : Side) : Cmd := packLoop d (fun _ => .skip)

theorem clear_exec (O : Oracle) (d : Side) (x y : Word) :
    Exec .time O (clear d) (d.tapes x y) (d.tapes [] y) (2 * x.length + 2) := by
  induction x with
  | nil => exact raw_nil ..
  | cons b x ih =>
    exact (raw_cons (b := b) (f := fun _ => .skip) (skip_exec ..) ih).weaken
      (by rw [List.length_cons]; omega)

theorem discard_exec (O : Oracle) (d : Side) (w x y : Word) :
    Exec .time O (discard d) (d.tapes (pack w x) y) (d.tapes x y) (3 * w.length + 2) := by
  induction w with
  | nil => exact pack_nil ..
  | cons b w ih =>
    exact (pack_cons (b := b) (f := fun _ => .skip) (skip_exec ..) ih).weaken
      (by rw [List.length_cons]; omega)

/-- Inserta b bajo el bloque superior de x. Si se duplica, lo inserta también
en el propio bloque. Los dos recorridos de ese bloque cuentan en el reloj. -/
def insertBelow (dup b : Bool) : Cmd :=
  .seq (move .x true true) (.seq (.push .x b) (.seq (move .y true true)
    (if dup then addBit .x true b else .skip)))

theorem insert_exec (O : Oracle) (dup b : Bool) (p x y : Word) :
    Exec .time O (insertBelow dup b) ⟨pack p x, y⟩
      ⟨pack (if dup then b :: p else p) (b :: x), y⟩ (8 * p.length + 9) := by
  have h := move_packed O .y p.reverse y (b :: x)
  rw [List.reverse_reverse, List.length_reverse] at h
  have he : Exec .time O (if dup then addBit .x true b else .skip)
      ⟨pack p (b :: x), y⟩ ⟨pack (if dup then b :: p else p) (b :: x), y⟩ 2 := by
    cases dup
    · exact (skip_exec ..).weaken (by decide)
    · exact addBit_exec O .y true b y (b :: x) p
  exact ((move_packed O .x p x y).seq ((push_exec O _ .x b).seq (h.seq he))).weaken
    (by simp only [Resource.join]; omega)

def insertAll (dup : Bool) : Cmd := packLoop .y (insertBelow dup)

theorem insertAll_exec (O : Oracle) (dup : Bool) (w p x y : Word) (N : Nat)
    (hN : w.length + p.length ≤ N) :
    Exec .time O (insertAll dup) ⟨pack p x, pack w y⟩
      ⟨pack (if dup then w.reverse ++ p else p) (w.reverse ++ x), y⟩
      ((8 * N + 12) * (w.length + 1)) := by
  induction w generalizing x p with
  | nil =>
    simp only [List.reverse_nil, List.nil_append, ite_self, List.length_nil, Nat.zero_add, Nat.mul_one]
    exact (pack_nil O .y (insertBelow dup) y (pack p x)).weaken (by omega)
  | cons b w ih =>
    rw [List.length_cons] at hN
    have hle : w.length + (if dup then b :: p else p).length ≤ N := by
      cases dup <;> simp <;> omega
    specialize ih _ (b :: x) hle
    have h := pack_cons (d := .y) (f := insertBelow dup) (b := b)
      (x := pack w y) (y := pack p x) (insert_exec O dup b p x (pack w y)) ih
    rw [List.length_cons, Nat.mul_succ, List.reverse_cons, List.append_assoc, List.append_assoc,
      List.singleton_append, List.singleton_append]
    cases dup <;> exact h.weaken (by omega)

def save : Cmd :=
  .seq (move .x false true) (.seq (.push .x true) (.seq (insertAll true) (move .x true true)))

def swap : Cmd :=
  .seq (move .x false true) (.seq (move .y true true)
    (.seq (insertAll false) (move .x true true)))

def copyCost (N : Nat) : Nat := 12 * N + 10 + (8 * N + 12) * (N + 1)

theorem save_exec (O : Oracle) (x y : Word) :
    Exec .time O save ⟨x, y⟩ ⟨x, pack x.reverse y⟩ (copyCost x.length) := by
  have h := insertAll_exec O true x.reverse [] [] y x.length (by simp)
  simp only [List.reverse_reverse, List.length_reverse, List.append_nil, ite_true] at h
  exact ((move_raw O .x x y).seq ((push_exec O _ .x true).seq
    (h.seq (move_packed O .x x x y)))).weaken (by simp only [Resource.join, copyCost]; omega)

theorem swap_exec (O : Oracle) (x w y : Word) :
    Exec .time O swap ⟨x, pack w.reverse y⟩ ⟨w, pack x.reverse y⟩ (copyCost (x.length + w.length)) := by
  let N := x.length + w.length
  have h := insertAll_exec O false w.reverse x [] y N (by simp [N, Nat.add_comm])
  simp only [List.reverse_reverse, List.length_reverse, List.append_nil, Bool.false_eq_true, ite_false] at h
  have hm := move_packed O .y x.reverse (pack w.reverse y) []
  rw [List.reverse_reverse, List.length_reverse] at hm
  have ht := Nat.mul_le_mul_left (8 * N + 12) (show w.length + 1 ≤ N + 1 by unfold N; omega)
  exact ((move_raw O .x x _).seq (hm.seq (h.seq (move_packed O .x x w y)))).weaken
    (by simp only [Resource.join, copyCost, N] at *; omega)

def first : Cmd :=
  .seq (move .x true true) (.seq (clear .x) (move .y true false))

theorem first_exec (O : Oracle) (u v y : Word) :
    Exec .time O first ⟨pack u v, y⟩ ⟨u, y⟩ (8 * u.length + 2 * v.length + 8) := by
  exact ((move_packed O .x u v y).seq
    ((clear_exec O .x v _).seq (move_restore O .y u y))).weaken
    (by simp only [Resource.join]; omega)

theorem finish_pair (O : Oracle) (u v y : Word) :
    Exec .time O (move .y true true) ⟨v, pack u.reverse y⟩ ⟨pack u v, y⟩ (4 * u.length + 3) := by
  have h := move_packed O .y u.reverse y v
  rw [List.reverse_reverse, List.length_reverse] at h
  exact h

end Audit.Compiler
