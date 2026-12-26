import Audit.Classes

/-! Enumeración de todos los programas finitos equipados con un reloj.
La decodificación es ejecutable. Los índices no canónicos pueden repetirse. -/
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

theorem sqrt_pair (a b : Nat) : Nat.sqrt (pair a b) = a + b := by
  let r := Nat.sqrt (pair a b)
  have hlo : r*r ≤ pair a b := Nat.sqrt_le _
  have hhi : pair a b < (r+1)*(r+1) := Nat.lt_succ_sqrt _
  change r = a+b
  by_cases h : r < a+b
  · have e := Nat.mul_le_mul h h
    exact (Nat.not_le_of_gt hhi (Nat.le_trans e (Nat.le_add_right ..))).elim
  · by_cases g : a+b < r
    · have e := Nat.mul_le_mul g g
      rw [Nat.succ_mul,Nat.mul_succ] at e
      unfold pair at hlo
      omega
    · omega

def unpair (n : Nat) : Nat × Nat :=
  let m := Nat.sqrt n
  let a := n - m*m
  (a,m-a)

theorem unpair_pair (a b : Nat) : unpair (pair a b) = (a,b) := by
  unfold unpair
  rw [sqrt_pair]
  simp [pair]

def decodeInstr (n : Nat) : Instr :=
  let z := unpair n
  let a := unpair z.2
  let b := unpair a.2
  match z.1 with
  | 0 => .jump z.2
  | 1 => .pushX (a.1 == 1) a.2
  | 2 => .pushY (a.1 == 1) a.2
  | 3 => .popX a.1 b.1 b.2
  | 4 => .popY a.1 b.1 b.2
  | 5 => .ask a.1 a.2
  | 6 => .coin a.1 a.2
  | 7 => .halt (z.2 == 1)
  | _ => .reply

theorem decodeInstr_encode (i : Instr) : decodeInstr (encodeInstr i) = i := by
  have hb (b : Bool) : (b.toNat == 1) = b := by cases b <;> rfl
  cases i <;> simp [decodeInstr,encodeInstr,unpair_pair,hb]

def readProgram : Nat → Nat → Program
  | 0, _ | _, 0 => []
  | t+1, n+1 => decodeInstr (unpair n).1 :: readProgram t (unpair n).2

theorem readProgram_encode (M : Program) (t : Nat) (ht : M.length ≤ t) :
    readProgram t (encodeProgram M) = M := by
  induction M generalizing t with
  | nil => cases t <;> rfl
  | cons i M ih =>
    cases t with
    | zero => contradiction
    | succ t =>
      rw [encodeProgram,readProgram,unpair_pair,decodeInstr_encode,ih t (Nat.le_of_succ_le_succ ht)]

theorem length_le_code (M : Program) : M.length ≤ encodeProgram M := by
  induction M with
  | nil => exact Nat.le_refl 0
  | cons i M ih =>
    simp only [List.length_cons,encodeProgram,pair]
    have hl (n : Nat) : n ≤ n*n := by
      cases n
      · exact Nat.le_refl 0
      · rw [Nat.mul_succ]; omega
    have h := hl (encodeInstr i + encodeProgram M)
    omega

def enumerate (n : Nat) : Plan :=
  let t := unpair n
  let p := unpair t.2
  ⟨readProgram t.1 t.1, p.1, p.2⟩

theorem enumerate_index (t : Plan) : enumerate (index t) = t := by
  simp only [enumerate,index,unpair_pair,readProgram_encode _ _ (length_le_code _)]

theorem all_plans : Function.Surjective enumerate := fun t => ⟨index t, enumerate_index t⟩

end Audit.Separation
