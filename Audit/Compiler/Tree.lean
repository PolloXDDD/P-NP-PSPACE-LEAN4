import Audit.Compiler.Words

/-!
Evaluación en profundidad de un árbol de elecciones binarias, con una
palabra de cuantificadores. Cero indica ∃ y uno indica ∀. La hoja puede
usar cualquier cálculo ya realizado en espacio polinómico.
-/
namespace Audit.Compiler.Tree
open Machine

def combine (q left right : Bool) : Bool := if left == q then right else left

theorem combine_ex (a b : Bool) : combine false a b = true ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> decide

theorem combine_all (a b : Bool) : combine true a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

def value (leaf : Word → Bool) : Word → Word → Bool
  | [], v => leaf v
  | q :: qs, v =>
    combine q (value leaf qs (v ++ [false])) (value leaf qs (v ++ [true]))

theorem exists_value (leaf : Word → Bool) (n : Nat) (v : Word) :
    value leaf (List.replicate n false) v = true ↔
      ∃ w : Word, w.length = n ∧ leaf (v ++ w) = true := by
  induction n generalizing v with
  | zero => simp [value]
  | succ n ih =>
    rw [List.replicate_succ, value, combine_ex, ih, ih]
    constructor
    · rintro (⟨w,h,l⟩ | ⟨w,h,l⟩)
      · exact ⟨false :: w, by simp [h], by simpa using l⟩
      · exact ⟨true :: w, by simp [h], by simpa using l⟩
    · rintro ⟨_ | ⟨b,w⟩, h, l⟩
      · contradiction
      · cases b
        · exact Or.inl ⟨w, Nat.succ.inj h, by simpa using l⟩
        · exact Or.inr ⟨w, Nat.succ.inj h, by simpa using l⟩

variable {α : Type} [Data α] {O : Oracle}

/-- Parámetro, cuantificadores pendientes, cuantificadores ya recorridos,
asignación en orden inverso, sentido de recorrido, respuesta provisional. -/
abbrev State (α : Type) := α × Word × Word × Word × Bool × Bool

def active (s : State α) : Bool := !s.2.2.2.2.1 || !s.2.2.1.isEmpty

def next (test : α × Word → Bool) (s : State α) : State α :=
  let a := s.1
  let qs := s.2.1
  let stack := s.2.2.1
  let v := s.2.2.2.1
  let up := s.2.2.2.2.1
  let b := s.2.2.2.2.2
  if up then
    if !v.headD false && (b == stack.headD false) then
      (a, qs, stack, true :: v.tail, false, false)
    else
      (a, stack.headD false :: qs, stack.tail, v.tail, true, b)
  else
    if qs.isEmpty then
      (a, qs, stack, v, true, test (a, v.reverse))
    else
      (a, qs.tail, qs.headD false :: stack, false :: v, false, false)

theorem can_active : Can .space O (active (α := α)) :=
  can_snd.snd.snd.snd.fst.not.or can_snd.snd.fst.isEmpty.not

theorem can_next {test : α × Word → Bool} (h : Can .space O test) :
    Can .space O (next test) := by
  have a : Can .space O (fun s : State α => s.1) := can_fst
  have qs : Can .space O (fun s : State α => s.2.1) := can_snd.fst
  have st : Can .space O (fun s : State α => s.2.2.1) := can_snd.snd.fst
  have v : Can .space O (fun s : State α => s.2.2.2.1) := can_snd.snd.snd.fst
  have up : Can .space O (fun s : State α => s.2.2.2.2.1) := can_snd.snd.snd.snd.fst
  have b : Can .space O (fun s : State α => s.2.2.2.2.2) := can_snd.snd.snd.snd.snd
  exact up.cond
    ((v.head.not.and (b.eqBool st.head)).cond
      (a.pair (qs.pair (st.pair (((can_cons true).comp v.tail).pair (can_const (false,false))))))
      (a.pair ((st.head.cons qs).pair
        (st.tail.pair (v.tail.pair ((can_const true).pair b))))))
    (qs.isEmpty.cond
      (a.pair (qs.pair (st.pair (v.pair ((can_const true).pair (h.comp (a.pair v.reverse)))))))
      (a.pair (qs.tail.pair
        ((qs.head.cons st).pair (((can_cons false).comp v).pair (can_const (false,false)))))))

theorem state_size (a : α) (qs st v : Word) (up b : Bool) :
    width (a, qs, st, v, up, b) =
    2 * width a + 2 * qs.length + 2 * st.length + 2 * v.length + 8 := by
  simp only [width_pair, width_word, width_bool]
  omega

/-- Prueba con continuación. Una vez evaluado el subárbol se puede continuar
con cualquier recorrido válido que parta de su respuesta. -/
theorem traverse (test : α × Word → Bool) (a : α) (qs st v : Word)
    (N : Nat) (hN : 2 * width a + 4 * qs.length + 2 * st.length + 2 * v.length + 8 ≤ N)
    (finish : State α) {n : Nat}
    (rest : Trace active (next test) N
      (a, qs, st, v, true, value (fun u => test (a,u)) qs v.reverse) finish n) :
    ∃ j, Trace active (next test) N (a, qs, st, v, false, false) finish j := by
  induction qs generalizing st v n with
  | nil =>
    refine ⟨n+1, Trace.more rfl ?_ rest⟩
    rw [state_size]
    simpa using hN
  | cons q qs ih =>
    rw [List.length_cons] at hN
    let L := value (fun u => test (a,u)) qs (v.reverse ++ [false])
    let R := value (fun u => test (a,u)) qs (v.reverse ++ [true])
    change Trace _ _ _ (a, q :: qs, st, v, true, combine q L R) _ _ at rest
    have sub (b : Bool) :
        2 * width a + 4 * qs.length + 2 * (q :: st).length + 2 * (b :: v).length + 8 ≤ N := by
      simp only [List.length_cons]; omega
    have small (b ans : Bool) : width (a, qs, q :: st, b :: v, true, ans) ≤ N := by
      rw [state_size, List.length_cons, List.length_cons]; omega
    have cont : ∃ k, Trace active (next test) N (a, qs, q :: st, false :: v, true, L) finish k := by
      cases h : (L == q) with
      | false =>
        rw [combine, h] at rest
        refine ⟨n+1, Trace.more rfl (small ..) ?_⟩
        simpa only [next, List.headD_cons, List.tail_cons, Bool.not_false, Bool.true_and, h,
          Bool.false_eq_true, ite_false, ite_true] using rest
      | true =>
        rw [combine, h] at rest
        have right : Trace active (next test) N
            (a, qs, q :: st, true :: v, true, R) finish (n+1) :=
          Trace.more rfl (small ..) rest
        unfold R at right
        rw [← List.reverse_cons] at right
        obtain ⟨m, hm⟩ := ih _ _ (sub true) right
        refine ⟨m+1, Trace.more rfl (small ..) ?_⟩
        simpa only [next, List.headD_cons, List.tail_cons, Bool.not_false, Bool.true_and, h,
          ite_true] using hm
    obtain ⟨k, hk⟩ := cont
    unfold L at hk
    rw [← List.reverse_cons] at hk
    obtain ⟨m, hm⟩ := ih _ _ (sub false) hk
    exact ⟨m+1, Trace.more rfl (by rw [state_size, List.length_cons]; omega) hm⟩

theorem can_value {test : α × Word → Bool} (h : Can .space O test) :
    Can .space O (fun z : α × Word => value (fun u => test (z.1,u)) z.2 []) := by
  let init := fun z : α × Word => (z.1, z.2, ([] : Word), ([] : Word), false, false)
  let result := fun z : α × Word =>
    (z.1, z.2, ([] : Word), ([] : Word), true, value (fun u => test (z.1,u)) z.2 [])
  have hi : Can .space O init :=
    can_fst.pair (can_snd.pair (can_const (([] : Word), ([] : Word), false, false)))
  have hf : Can .space O result := by
    refine hi.spaceLoop can_active (can_next h) (4 * arg + 8) ?_
    rintro ⟨a, qs⟩
    change ∃ _, Trace _ _ (4 * width (a,qs) + 8) _ _ _
    apply traverse test a qs [] [] _ _ _ (n := 0)
    · exact Trace.done rfl (by simp only [width_pair, width_word,
        width_bool, List.length_nil]; omega)
    · simp only [width_pair, width_word, List.length_nil]
      omega
  exact hf.snd.snd.snd.snd.snd

end Audit.Compiler.Tree
