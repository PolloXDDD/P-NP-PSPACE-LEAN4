import Audit.Hardness.Actions

/-! Fórmula para el paso determinista ordinario, con paradas absorbentes
y el mismo comportamiento ante direcciones inválidas que en Machine.step. -/
namespace Audit.Hardness
open Machine QBF

def popTest (n s : Nat) (onNil onZero onOne : Matrix) : Matrix :=
  mux (.var s) (mux (.var (s+n)) onOne onZero) onNil

def instruction (M : Program) (n s t j : Nat) : Instr → Matrix
  | .jump k | .ask k _ | .coin k _ => update M n s t k none .keep .keep
  | .pushX b k => update M n s t k none (.push b) .keep
  | .pushY b k => update M n s t k none .keep (.push b)
  | .popX k z o => popTest n (xPos M s)
      (update M n s t k none .pop .keep)
      (update M n s t z none .pop .keep)
      (update M n s t o none .pop .keep)
  | .popY k z o => popTest n (yPos M n s)
      (update M n s t k none .keep .pop)
      (update M n s t z none .keep .pop)
      (update M n s t o none .keep .pop)
  | .halt b => update M n s t j (some b) .keep .keep
  | .reply => update M n s t j (some false) .keep .keep

def dispatch (M : Program) (n s t : Nat) : Nat → Program → Matrix
  | _, [] => copy (blockSize M n) s t
  | j, i :: l => mux (.var (s+(j+2))) (instruction M n s t j i) (dispatch M n s t (j+1) l)

def transition (M : Program) (n s t : Nat) : Matrix :=
  mux (.var s) (copy (blockSize M n) s t) (dispatch M n s t 0 M)

variable {M : Program} {v x : Word} {s t n k : Nat} {c : Config}

theorem eval_pop (h : Contains v s (stack n x)) (hn : 0 < n) (a b d : Matrix) :
    eval v (popTest n s a b d) =
      eval v (match x with | [] => a | false :: _ => b | true :: _ => d) := by
  obtain ⟨hp,hb⟩ := stack_iff.mp h
  have he : eval v (.var s) = present x 0 := hp 0 hn
  have hd : eval v (.var (s+n)) = bit x 0 := hb 0 hn
  rw [popTest, eval_mux, eval_mux, he, hd]
  rcases x with _ | ⟨_ | _,x⟩ <;> rfl

theorem eval_instruction (h : Represents M n v s c) (hs : space c ≤ n)
    (hn : 0 < n) (hr : c.out = none) (i : Instr) :
    eval v (instruction M n s t c.pc i) = true ↔
      Represents M n v t (execute empty false c i) := by
  rcases c with ⟨pc,x,y,out⟩
  change out = none at hr
  subst out
  obtain ⟨_,hx,hy⟩ := rep_iff.mp h
  cases i with
  | popX k z o =>
    rw [instruction,eval_pop hx hn]
    rcases x with _ | ⟨_ | _,x⟩ <;> exact eval_update h hs _ _ _ _
  | popY k z o =>
    rw [instruction,eval_pop hy hn]
    rcases y with _ | ⟨_ | _,y⟩ <;> exact eval_update h hs _ _ _ _
  | _ => exact eval_update h hs _ _ _ _

theorem eval_stay (h : Represents M n v s c) :
    eval v (copy (blockSize M n) s t) = true ↔ Represents M n v t c := by
  rw [eval_copy]
  exact ⟨fun he => (he.transfer (serial_length M n c)).mpr h,
    fun ht => same_of_contains ht h (serial_length ..)⟩

theorem eval_dispatch (h : Represents M n v s c) (hs : space c ≤ n)
    (hn : 0 < n) (hr : c.out = none)
    (j : Nat) (l : Program) (hj : j ≤ c.pc) (hl : j + l.length = M.length) :
    eval v (dispatch M n s t j l) = true ↔
      Represents M n v t (match l[c.pc - j]? with
      | none => c
      | some i => execute empty false c i) := by
  induction l generalizing j with
  | nil => simp only [dispatch, List.getElem?_nil]; exact eval_stay h
  | cons i l ih =>
    rw [List.length_cons] at hl
    have e : eval v (.var (s+(j+2))) = (j == c.pc) :=
      (rep_iff.mp h).1 (j+2) (by unfold headerSize; omega)
    rw [dispatch, eval_mux, e]
    by_cases he : j = c.pc
    · subst j
      rw [Nat.sub_self, beq_self_eq_true]
      exact eval_instruction h hs hn hr i
    · have hne : (j == c.pc) = false := by simp [he]
      rw [hne, show c.pc - j = (c.pc - (j+1)) + 1 by omega, List.getElem?_cons_succ]
      exact ih (j+1) (by omega) (by omega)

theorem eval_transition (h : Represents M n v s c) (hs : space c ≤ n) (hn : 0 < n) :
    eval v (transition M n s t) = true ↔ Represents M n v t (step M empty false c) := by
  have e : eval v (.var s) = c.out.isSome :=
    (rep_iff.mp h).1 0 (by unfold headerSize; omega)
  rw [transition, eval_mux, e]
  unfold step
  cases ho : c.out with
  | some b => exact eval_stay h
  | none =>
    have ht := eval_dispatch (t := t) h hs hn ho 0 M (Nat.zero_le _) (Nat.zero_add _)
    rw [Nat.sub_zero] at ht
    unfold fetch
    cases hf : M[c.pc]? <;> rw [hf] at ht <;> exact ht

theorem scope_pop {a b d : Matrix} (hs : s+n < k)
    (ha : wellScoped k a) (hb : wellScoped k b) (hd : wellScoped k d) :
    wellScoped k (popTest n s a b d) :=
  scope_mux (show s < k by omega) (scope_mux hs hd hb) ha

theorem scope_instruction (hs : s + blockSize M n ≤ k) (ht : t + blockSize M n ≤ k)
    (hn : 0 < n) (j : Nat) (i : Instr) : wellScoped k (instruction M n s t j i) := by
  have hk : 0 < k := by have := block_pos M n; omega
  have hu := scope_update hk hs ht
  have hx : xPos M s + n < k := by unfold blockSize at hs; unfold xPos; omega
  have hy : yPos M n s + n < k := by unfold blockSize at hs; unfold yPos xPos; omega
  cases i with
  | popX => exact scope_pop hx (hu ..) (hu ..) (hu ..)
  | popY => exact scope_pop hy (hu ..) (hu ..) (hu ..)
  | _ => exact hu ..

theorem scope_dispatch (hs : s + blockSize M n ≤ k) (ht : t + blockSize M n ≤ k)
    (hn : 0 < n) (j : Nat) (l : Program) (hl : j + l.length = M.length) :
    wellScoped k (dispatch M n s t j l) := by
  induction l generalizing j with
  | nil => exact scope_copy (by have := block_pos M n; omega) hs ht
  | cons i l ih =>
    rw [List.length_cons] at hl
    have hj : s+(j+2) < k := by unfold blockSize headerSize at hs; omega
    exact scope_mux hj (scope_instruction hs ht hn j i) (ih (j+1) (by omega))

theorem scope_transition (hs : s + blockSize M n ≤ k) (ht : t + blockSize M n ≤ k)
    (hn : 0 < n) : wellScoped k (transition M n s t) := by
  have hp : s < k := by have := block_pos M n; omega
  exact scope_mux hp (scope_copy (by omega) hs ht) (scope_dispatch hs ht hn 0 M (Nat.zero_add _))

end Audit.Hardness
