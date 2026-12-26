import Audit.QBF.ReaderCode

/-! Terminación y cota del lector. La prueba incluso da tiempo polinómico
para la matriz con asignación fija. -/
namespace Audit.QBF.Reader
open Machine Compiler

def weight : List Frame → Nat
  | [] => 0
  | .left _ :: s => 4 + weight s
  | _ :: s => 1 + weight s

def rank : Cursor → Nat
  | .bad => 0
  | .need w s => 6 * w.length + weight s + 2
  | .index w s i => 6 * w.length + weight s + 2 * i + 1
  | .give w s _ => 6 * w.length + weight s

theorem stack_bound (s : List Frame) : s.length ≤ weight s := by
  induction s with
  | nil => exact Nat.zero_le _
  | cons f s ih => cases f <;> simp only [weight, List.length_cons] <;> omega

theorem rank_decreases (v : Word) (c : Cursor) (h : active c = true) :
    rank (next v c) < rank c := by
  cases c with
  | bad => contradiction
  | need w s =>
    rcases w with _ | ⟨_ | _, _ | ⟨_ | _, w⟩⟩ <;>
      simp only [next, rank, weight, List.length_nil, List.length_cons] <;> omega
  | index w s i =>
    rcases w with _ | ⟨_ | _, w⟩
    · simp [next, rank]
    · simp only [next, rank, List.length_cons]; omega
    · rw [next]; split <;> simp only [rank, List.length_cons] <;> omega
  | give w s b =>
    cases s with
    | nil => contradiction
    | cons f s => cases f <;> simp only [next, rank, weight] <;> omega

theorem width_bound (c : Cursor) : width c ≤ 6 * rank c + 12 := by
  change width (parts c) ≤ _
  cases c with
  | bad => decide
  | need w s | index w s _ | give w s _ =>
    have hs := stack_bound s
    simp only [parts, width_pair, width_nat, width_word, stack_width, width_bool, rank]
    omega

def scanStep (z : Word × Cursor) := (z.1, next z.1 z.2)
def scanning (z : Word × Cursor) := active z.2

theorem terminates (v : Word) (c : Cursor) (n N : Nat)
    (hn : rank c ≤ n) (hs : 2 * v.length + 6 * n + 13 ≤ N) :
    ∃ d k, k ≤ n ∧ Trace scanning scanStep N (v,c) (v,d) k ∧ (result d = true ↔ good v c) := by
  induction n generalizing c with
  | zero =>
    have h : active c = false := by
      cases he : active c with
      | false => rfl
      | true => have := rank_decreases v c he; omega
    have hw := width_bound c
    exact ⟨c,0,Nat.le_refl _,Trace.done h (by rw [width_pair, width_word]; omega),
      (terminal v h).symm⟩
  | succ n ih =>
    have hw := width_bound c
    have hsize : width (v,c) ≤ N := by rw [width_pair, width_word]; omega
    cases h : active c with
    | false => exact ⟨c,0,Nat.zero_le _,Trace.done h hsize,(terminal v h).symm⟩
    | true =>
      have hr := rank_decreases v c h
      obtain ⟨d,k,hk,tr,he⟩ := ih (next v c) (by omega) (by omega)
      exact ⟨d,k+1,Nat.succ_le_succ hk,Trace.more h hsize tr,he.trans (invariant v c)⟩

/-- Evaluador ejecutable del lector para una asignación fija. Cada paso
activo disminuye el rango. -/
def drive (v : Word) : Nat → Cursor → Bool
  | 0, c => result c
  | t+1, c => if active c then drive v t (next v c) else result c

theorem drive_spec (v : Word) (t : Nat) (c : Cursor) (h : rank c ≤ t) :
    drive v t c = true ↔ good v c := by
  induction t generalizing c with
  | zero =>
    have hs : active c = false := by
      cases e : active c with
      | false => rfl
      | true => have := rank_decreases v c e; omega
    exact (terminal v hs).symm
  | succ t ih =>
    cases e : active c with
    | false => simpa [drive,e] using (terminal v e).symm
    | true =>
      have hr := rank_decreases v c e
      rw [drive,ite_eq_left e,ih _ (by omega),invariant]

def check (z : Word × Word) : Bool :=
  let c := Cursor.need z.1 []
  drive z.2 (rank c) c

theorem check_spec (w v : Word) : check (w,v) = true ↔ MatrixTrue w v :=
  (drive_spec v _ (.need w []) (Nat.le_refl _)).trans (initial w v)

theorem can_check {r : Resource} {O : Oracle} : Can r O check := by
  let size := (40 * arg + 30 : Bound)
  let time := (6 * arg + 2 : Bound)
  let init := fun z : Word × Word => (z.2, Cursor.need z.1 [])
  have facts (z : Word × Word) :
      ∃ d k, k ≤ time (width z) ∧
        Trace scanning scanStep (size (width z)) (init z) (z.2,d) k ∧
        (result d = true ↔ good z.2 (.need z.1 [])) := by
    obtain ⟨w,v⟩ := z
    apply terminates v (.need w [])
    · change _ ≤ 6 * width (w,v) + 2
      simp only [rank, weight, width_pair, width_word]
      omega
    · change 2 * v.length + 6 * (6 * width (w,v) + 2) + 13 ≤ 40 * width (w,v) + 30
      simp only [width_pair, width_word]
      omega
  let finish := fun z : Word × Word => (z.2,Classical.choose (facts z))
  have hi : Can r O init := can_snd.pair (can_need can_fst (can_const []))
  have he : Can r O finish := by
    refine hi.loop (test := scanning) (step := scanStep) (can_active.comp can_snd)
      (can_fst.pair can_read) size time ?_
    intro z
    obtain ⟨k,hk,tr,_⟩ := Classical.choose_spec (facts z)
    exact ⟨k,fun _ => hk,tr⟩
  apply (can_result.comp he.snd).congr
  rintro ⟨w,v⟩
  obtain ⟨_,_,_,h⟩ := Classical.choose_spec (facts (w,v))
  exact Bool.eq_iff_iff.mpr ((h.trans (initial w v)).trans (check_spec w v).symm)

end Audit.QBF.Reader
