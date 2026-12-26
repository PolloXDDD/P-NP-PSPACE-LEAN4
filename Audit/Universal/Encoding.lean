import Audit.QBF.Prefix
import Audit.Compiler.Step

/-! Código binario de programa. La tabla se compone de instrucciones
autodelimitadas. La palabra de código no contiene el oráculo. -/
namespace Audit.Universal
open Machine Compiler

abbrev Row := Nat × Nat × Nat × Nat × Bool

def row : Instr → Row
  | .jump i => (0,i,0,0,false)
  | .pushX b i => (1,i,0,0,b)
  | .pushY b i => (2,i,0,0,b)
  | .popX i j k => (3,i,j,k,false)
  | .popY i j k => (4,i,j,k,false)
  | .ask i j => (5,i,j,0,false)
  | .coin i j => (6,i,j,0,false)
  | .halt b => (7,0,0,0,b)
  | .reply => (8,0,0,0,false)

def instr (z : Row) : Instr :=
  let i := z.2.1
  let j := z.2.2.1
  let k := z.2.2.2.1
  let b := z.2.2.2.2
  match z.1 with
  | 0 => .jump i
  | 1 => .pushX b i
  | 2 => .pushY b i
  | 3 => .popX i j k
  | 4 => .popY i j k
  | 5 => .ask i j
  | 6 => .coin i j
  | 7 => .halt b
  | _ => .reply

theorem instr_row (i : Instr) : instr (row i) = i := by cases i <;> rfl

def code : Program → Word
  | [] => []
  | i::M => pack (bits (row i)) (code M)

instance : Data Program := ⟨code⟩

theorem width_program (M : Program) : width M = (code M).length := rfl

theorem code_bound (M : Program) : cap M + M.length ≤ (code M).length := by
  induction M with
  | nil => exact Nat.le_refl 0
  | cons i M ih =>
    have hb : dest i ≤ width (row i) := by
      cases i <;> simp [dest,row] <;> omega
    rw [show cap (i::M) = dest i + cap M from rfl,code,pack_length,List.length_cons]
    unfold width at hb
    omega

def firstField (w : Word) : Word := (QBF.strip w []).2.reverse
def rest (w : Word) : Word := (QBF.strip w []).1.tail

theorem first_pack (x y : Word) : firstField (pack x y) = x := by
  simp [firstField,QBF.strip_pack]

theorem rest_pack (x y : Word) : rest (pack x y) = y := by
  rw [rest,QBF.strip_pack]
  rfl

theorem rest_length (w : Word) : (rest w).length ≤ w.length := by
  have h (x y : Word) : (QBF.strip x y).1.length ≤ x.length := by
    induction x, y using QBF.strip.induct with
    | case1 b w y ih =>
      rw [QBF.strip]
      simp only [List.length_cons]
      omega
    | case2 w y h =>
      rw [QBF.strip]
      exact Nat.le_refl _
      exact h
  exact Nat.le_trans (show (rest w).length ≤ (QBF.strip w []).1.length by simp [rest]) (h ..)

def readRow (w : Word) : Row :=
  let a := rest w
  let b := rest a
  let c := rest b
  ((firstField w).length,(firstField a).length,(firstField b).length,
    (firstField c).length,(rest c).headD false)

theorem read_row (z : Row) : readRow (bits z) = z := by
  rcases z with ⟨a,b,c,d,e⟩
  change readRow (pack (bits a) (pack (bits b) (pack (bits c) (pack (bits d) [e])))) =
    (a,b,c,d,e)
  have hl (n : Nat) : (bits n).length = n := width_nat n
  simp only [readRow,first_pack,rest_pack,hl]
  rfl

def readProgram : Nat → Word → Program
  | 0, _ => []
  | t+1, w => if w.isEmpty then []
    else instr (readRow (firstField w)) :: readProgram t (rest w)

theorem pack_nonempty (x y : Word) : (pack x y).isEmpty = false := by cases x <;> rfl

theorem read_code (M : Program) (t : Nat) (h : M.length ≤ t) :
    readProgram t (code M) = M := by
  induction M generalizing t with
  | nil => cases t <;> rfl
  | cons i M ih =>
    cases t with
    | zero => contradiction
    | succ t =>
      simp only [readProgram,code,pack_nonempty,Bool.false_eq_true,ite_false,first_pack,
        rest_pack,read_row,instr_row,ih t (Nat.le_of_succ_le_succ h)]

def decode (w : Word) := readProgram w.length w

theorem decode_code (M : Program) : decode (code M) = M :=
  read_code M _ (Nat.le_trans (Nat.le_add_left ..) (code_bound M))

theorem code_injective : Function.Injective code := by
  intro M N h
  rw [← decode_code M,← decode_code N,h]

def scan (w : Word) : Nat → Word
  | 0 => w
  | j+1 => rest (scan w j)

theorem scan_length (w : Word) (j : Nat) : (scan w j).length ≤ w.length := by
  induction j with
  | zero => exact Nat.le_refl _
  | succ j ih => exact Nat.le_trans (rest_length _) ih

theorem scan_succ (w : Word) (j : Nat) : scan w (j+1) = scan (rest w) j := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg rest ih

theorem scan_code (M : Program) (i : Nat) : scan (code M) i = code (M.drop i) := by
  induction i generalizing M with
  | zero => simp [scan]
  | succ i ih =>
    rw [scan_succ]
    cases M with
    | nil => rw [show rest (code []) = code [] from rfl,ih,List.drop_nil,List.drop_nil]
    | cons a M => rw [code,rest_pack,ih,List.drop_succ_cons]

def lookup (w : Word) (i : Nat) : Row :=
  let s := scan w i
  if s.isEmpty then row (.jump i) else readRow (firstField s)

theorem lookup_code (M : Program) (i : Nat) :
    lookup (code M) i = row (fetch M i) := by
  have he : M[i]? = (M.drop i).head? := by simp
  unfold lookup fetch
  rw [scan_code,he]
  cases M.drop i with
  | nil => rfl
  | cons a N =>
    simp only [code,pack_nonempty,Bool.false_eq_true,ite_false,first_pack,read_row]
    rfl

end Audit.Universal
