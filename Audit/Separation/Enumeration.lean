import Audit.Classes

/-! Enumeración de todos los programas finitos equipados con un reloj.
Basta la sobreyectividad. La construcción del oráculo puede usar elección. -/
namespace Audit.Separation
open Machine

structure Plan where
  program : Program
  clock : Poly

def pair (a b : Nat) : Nat := (a + b) * (a + b) + a

theorem pair_lt {a b c d : Nat} (h : a + b < c + d) : pair a b < pair c d := by
  have e : (a + b + 1) * (a + b + 1) ≤ (c + d) * (c + d) := Nat.mul_le_mul h h
  rw [Nat.succ_mul, Nat.mul_succ] at e
  unfold pair
  omega

theorem pair_eq {a b c d : Nat} : pair a b = pair c d ↔ a = c ∧ b = d := by
  constructor
  · intro he
    have h : a + b = c + d := by
      apply Nat.le_antisymm
      · exact Nat.le_of_not_lt (fun h => (Nat.ne_of_lt (pair_lt h)) he.symm)
      · exact Nat.le_of_not_lt (fun h => (Nat.ne_of_lt (pair_lt h)) he)
    unfold pair at he
    rw [h] at he
    omega
  · rintro ⟨rfl, rfl⟩
    rfl

def encodeInstr : Instr → Nat
  | .jump n => pair 0 n
  | .pushX b n => pair 1 (pair b.toNat n)
  | .pushY b n => pair 2 (pair b.toNat n)
  | .popX k i j => pair 3 (pair k (pair i j))
  | .popY k i j => pair 4 (pair k (pair i j))
  | .ask i j => pair 5 (pair i j)
  | .coin i j => pair 6 (pair i j)
  | .halt b => pair 7 b.toNat
  | .reply => pair 8 0

theorem bit_eq {a b : Bool} : a.toNat = b.toNat ↔ a = b := by
  cases a <;> cases b <;> decide

theorem instr_eq {a b : Instr} : encodeInstr a = encodeInstr b ↔ a = b := by
  cases a <;> cases b <;> simp [encodeInstr, pair_eq, bit_eq]

def encodeProgram : Program → Nat
  | [] => 0
  | i :: is => pair (encodeInstr i) (encodeProgram is) + 1

theorem program_eq {M N : Program} : encodeProgram M = encodeProgram N ↔ M = N := by
  induction M generalizing N with
  | nil => cases N <;> simp [encodeProgram]
  | cons i M ih => cases N <;> simp [encodeProgram, pair_eq, instr_eq, ih]

def index (p : Plan) : Nat := pair (encodeProgram p.program) (pair p.clock.coeff p.clock.degree)

theorem index_injective : Function.Injective index := by
  rintro ⟨M, c, d⟩ ⟨N, e, f⟩ h
  simp only [index, pair_eq, program_eq] at h
  obtain ⟨rfl, rfl, rfl⟩ := h
  rfl

noncomputable def enumerate (n : Nat) : Plan := by
  classical
  exact if h : ∃ t, index t = n then Classical.choose h else ⟨[], 0, 0⟩

theorem enumerate_index (t : Plan) : enumerate (index t) = t := by
  have h : ∃ u, index u = index t := ⟨t, rfl⟩
  unfold enumerate
  rw [dite_eq_left h]
  exact index_injective (Classical.choose_spec h)

theorem all_plans : Function.Surjective enumerate := fun t => ⟨index t, enumerate_index t⟩

end Audit.Separation
