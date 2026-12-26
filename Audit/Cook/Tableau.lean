import Audit.Hardness.Reduction
import Audit.Compiler.Nondeterminism

/-!
Reducción de Cook y Levin adaptada a las dos pilas. La matriz contiene
una fila por instante del reloj y deja libre la elección de rama.
-/
namespace Audit.Cook
open Machine QBF Hardness

def one : Instr → Instr
  | .coin _ j => .jump j
  | i => i

def alternate (M : Program) : Program := M.map one

theorem alternate_step (M : Program) (c : Config) :
    step (alternate M) empty false c = step M empty true c :=
  step_map M one empty empty false true (fun _ => rfl) (by intro c i; cases i <;> rfl) c

theorem header_alt (M : Program) : headerSize (alternate M) = headerSize M := by
  simp [headerSize,alternate]

theorem rep_alt (M : Program) (n : Nat) (v : Word) (s : Nat) (c : Config) :
    Represents (alternate M) n v s c ↔ Represents M n v s c := by
  simp only [Represents,serialize,header_alt]

def eitherStep (M : Program) (n s t : Nat) :=
  Matrix.disj (transition M n s t) (transition (alternate M) n s t)

variable {M : Program} {n s t k : Nat} {v x : Word} {c : Config}

theorem eval_either (hx : Represents M n v s c) (hs : space c ≤ n) (hn : 0 < n) :
    eval v (eitherStep M n s t) = true ↔
      ∃ b, Represents M n v t (step M empty b c) := by
  rw [eitherStep, eval, Bool.or_eq_true, eval_transition hx hs hn,
    eval_transition ((rep_alt ..).mpr hx) hs hn, alternate_step, rep_alt]
  constructor
  · rintro (h | h)
    · exact ⟨false,h⟩
    · exact ⟨true,h⟩
  · rintro ⟨_ | _,h⟩
    · exact Or.inl h
    · exact Or.inr h

theorem scope_either (hs : s + blockSize M n ≤ k) (ht : t + blockSize M n ≤ k)
    (hn : 0 < n) : wellScoped k (eitherStep M n s t) := by
  have he : blockSize (alternate M) n = blockSize M n := by rw [blockSize,header_alt]; rfl
  exact ⟨scope_transition hs ht hn,scope_transition (by rw [he]; exact hs) (by rw [he]; exact ht) hn⟩

def firstRow (M : Program) (n : Nat) (x : Word) :=
  setBits (blockSize M n) 0 (bit (serialize M n (start x)))

def row (M : Program) (n i : Nat) : Nat := i * blockSize M n

def tableau (M : Program) (n : Nat) (x : Word) : Nat → Matrix
  | 0 => firstRow M n x
  | i+1 => .conj (eitherStep M n (row M n i) (row M n (i+1))) (tableau M n x i)

theorem row_succ (M : Program) (n i : Nat) :
    row M n (i+1) = row M n i + blockSize M n := by rw [row,Nat.succ_mul]; rfl

theorem row_zero (M : Program) (n : Nat) : row M n 0 = 0 := Nat.zero_mul _

theorem initial_row :
    eval v (firstRow M n x) = true ↔ Represents M n v 0 (start x) := by
  rw [firstRow, eval_setBits, Represents, Contains, serial_length]

theorem scope_tableau (M : Program) (hn : 0 < n) (x : Word) (t : Nat) :
    wellScoped (row M n (t+1)) (tableau M n x t) := by
  induction t with
  | zero =>
    rw [row_succ,row_zero,Nat.zero_add]
    exact scope_setBits (block_pos ..) (Nat.le_of_eq (Nat.zero_add _))
  | succ i ih =>
    rw [row_succ _ _ (i+1),tableau]
    exact ⟨scope_either (by rw [← row_succ]; omega) (Nat.le_refl _) hn,
      scope_mono ih (Nat.le_add_right ..)⟩

/-- Se escogen los bits de control de forma compatible con el prefijo que
ya se había reconstruido. -/
theorem extend_path (M : Program) (x : Word) (r : Path) (t : Nat) (b : Bool) :
    ∃ f, run M empty f (start x) (t+1) = step M empty b (run M empty r (start x) t) := by
  let f := fun i => if i = t then b else r i
  have hf : ∀ i < t, f i = r i := by intro i hi; simp [f,Nat.ne_of_lt hi]
  exact ⟨f,by rw [run_succ, Compiler.run_paths _ _ _ f r _ hf,show f t = b by simp [f]]⟩

theorem tableau_sound (hn : x.length+t < n) (h : eval v (tableau M n x t) = true) :
    ∃ r, Represents M n v (row M n t) (run M empty r (start x) t) := by
  induction t with
  | zero =>
    rw [row_zero]
    exact ⟨zeros,initial_row.mp h⟩
  | succ i ih =>
    rw [tableau,eval_conj] at h
    obtain ⟨r,hr⟩ := ih (by omega) h.2
    have hs : space (run M empty r (start x) i) ≤ n :=
      Nat.le_trans (space_run ..) (show x.length + i ≤ n by omega)
    obtain ⟨b,hb⟩ := (eval_either hr hs (by omega)).mp h.1
    obtain ⟨f,hf⟩ := extend_path M x r i b
    exact ⟨f,by rw [hf]; exact hb⟩

theorem tableau_complete (hn : x.length+t < n) (M : Program) (r : Path) :
    ∃ v : Word, v.length = row M n (t+1) ∧ eval v (tableau M n x t) = true ∧
      Represents M n v (row M n t) (run M empty r (start x) t) := by
  induction t with
  | zero =>
    let u := serialize M n (start x)
    have he : Represents M n u 0 (start x) := by
      intro i _
      rw [Nat.zero_add]
    rw [row_succ,row_zero,Nat.zero_add]
    exact ⟨u,serial_length ..,initial_row.mpr he,he⟩
  | succ i ih =>
    obtain ⟨v,hv,he,hr⟩ := ih (by omega)
    let u := serialize M n (run M empty r (start x) (i+1))
    have hu : Represents M n (v++u) (row M n (i+1)) (run M empty r (start x) (i+1)) :=
      contains_extension v u hv.symm
    refine ⟨v++u,?_,?_,hu⟩
    · rw [List.length_append,hv,show u.length = blockSize M n from serial_length ..,row_succ M n (i+1)]
    · have hold := hr.extend (by rw [serial_length,hv,row_succ]; exact Nat.le_refl _) u
      have hs : space (run M empty r (start x) i) ≤ n :=
        Nat.le_trans (space_run ..) (show x.length + i ≤ n by omega)
      have hscope : wellScoped v.length (tableau M n x i) := by
        rw [hv]; exact scope_tableau M (by omega) x i
      rw [tableau,eval_conj,eval_append hscope]
      refine ⟨(eval_either hold hs (by omega)).mpr ⟨r i,?_⟩,he⟩
      rw [← run_succ]
      exact hu

def formula (M : Program) (n t : Nat) (x : Word) :=
  Matrix.conj (tableau M n x t) (.var (row M n t + 1))

theorem sat_tableau (M : Program) (hn : x.length+t < n) :
    SAT (encodeSAT (row M n (t+1)) (formula M n t x)) ↔
      ∃ r, (run M empty r (start x) t).out = some true := by
  have hscope : wellScoped (row M n (t+1)) (formula M n t x) := by
    refine ⟨scope_tableau M (by omega) x t,?_⟩
    change row M n t + 1 < row M n (t+1)
    rw [row_succ]
    unfold blockSize headerSize
    omega
  rw [sat_spec,and_iff_right hscope]
  constructor
  · rintro ⟨v,_,h⟩
    rw [formula,eval_conj] at h
    obtain ⟨r,hr⟩ := tableau_sound hn h.1
    have ha : (run M empty r (start x) t).out.getD false = true :=
      (out_bit hr).symm.trans h.2
    refine ⟨r,?_⟩
    cases he : (run M empty r (start x) t).out <;> simp_all
  · rintro ⟨r,hr⟩
    obtain ⟨v,hv,he,hc⟩ := tableau_complete hn M r
    have ho := out_bit hc
    rw [hr] at ho
    exact ⟨v,hv,eval_conj.mpr ⟨he,ho⟩⟩

def reduce (M : Program) (p : Poly) (x : Word) :=
  let t := p.eval x.length
  let n := x.length + t + 1
  encodeSAT (row M n (t+1)) (formula M n t x)

theorem reduce_correct {L : Language} {p : Poly} (h : NTime empty L M p) (x : Word) :
    L x ↔ SAT (reduce M p x) :=
  (h x).2.symm.trans (sat_tableau M (Nat.lt_succ_self _)).symm

end Audit.Cook
