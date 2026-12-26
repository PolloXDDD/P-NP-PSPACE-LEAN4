import Audit.Compiler.Simulation
import Audit.Hardness.Clock
import Audit.Hardness.Reach

/-! Corrección semántica de la reducción de una máquina de espacio
polinómico a TQBF. Su construcción en tiempo polinómico se verifica aparte. -/
namespace Audit.Hardness
open Machine QBF

def conditions (M : Program) (n : Nat) (x : Word) : Matrix :=
  .conj (setBits (blockSize M n) 0 (bit (serialize M n (start x))))
    (.var (blockSize M n + 1))

def matrix (M : Program) (n k : Nat) (x : Word) : Matrix :=
  .conj (conditions M n x) (reach M n 0 k)

def quantifiers (w k : Nat) : List Quant := exBlock (w+w) (rounds w k)

def instanceWord (M : Program) (n k : Nat) (x : Word) : Word :=
  encodeQBF (quantifiers (blockSize M n) k) (matrix M n k x)

def reduce (M : Program) (p : Poly) (x : Word) : Word :=
  let n := p.eval x.length + 1
  instanceWord M n (depth M n) x

variable {M : Program} {n k : Nat} {x v : Word}

theorem scope_conditions (h : blockSize M n + blockSize M n ≤ k) :
    wellScoped k (conditions M n x) := by
  have hw : 1 < blockSize M n := by unfold blockSize headerSize; omega
  exact ⟨scope_setBits (by omega) (by omega),show blockSize M n + 1 < k by omega⟩

theorem scope_matrix (hn : 0 < n) :
    wellScoped (quantifiers (blockSize M n) k).length (matrix M n k x) := by
  have he (w : Nat) : (quantifiers w k).length = mid w 0 + (rounds w k).length := by
    simp [quantifiers,exBlock,mid]
  rw [he]
  exact ⟨scope_conditions (by unfold mid; omega),scope_reach M hn 0 k⟩

theorem eval_conditions :
    eval v (conditions M n x) = true ↔
      Represents M n v 0 (start x) ∧ bit v (blockSize M n + 1) = true := by
  rw [conditions,eval_conj,eval_setBits,Represents,Contains,serial_length]
  exact Iff.rfl

theorem instance_iff (hn : 0 < n) :
    TQBF (instanceWord M n k x) ↔
      ∃ v : Word, v.length = mid (blockSize M n) 0 ∧
        (Represents M n v 0 (start x) ∧ bit v (blockSize M n + 1) = true) ∧
        Checks M n 0 k v := by
  rw [instanceWord,tqbf_spec,and_iff_right (scope_matrix hn),quantifiers,exBlock_spec]
  simp only [List.nil_append,mid,Nat.zero_add]
  apply exists_congr
  intro u
  apply and_congr_right
  intro hu
  rw [matrix,pull_conj (scope_conditions (Nat.le_of_eq hu.symm)),eval_conditions]
  exact Iff.rfl

theorem instance_correct (hn : 0 < n) (hs : ∀ i, space (det M empty x i) ≤ n) :
    TQBF (instanceWord M n k x) ↔ (det M empty x (2^k)).out.getD false = true := by
  let c := det M empty x
  let w := blockSize M n
  have hc : Trajectory M n c :=
    ⟨hs,fun i => run_succ M empty zeros (start x) i⟩
  have step (u y : Word) (hu : u.length = mid w 0)
      (hx : Represents M n u 0 (start x)) (hy : Contains u w y) (ly : y.length = w) :
      Checks M n 0 k u ↔ y = serialize M n (c (2^k)) := by
    have he := checks_iff hc hn k 0 0 u y hu hx (by rw [Nat.zero_add]; exact hy) ly
    rw [Nat.zero_add] at he
    exact he
  rw [instance_iff hn]
  constructor
  · rintro ⟨u,hu,⟨hx,hb⟩,hr⟩
    let y := tab w (fun i => bit u (w+i))
    have hy : Contains u w y := contains_tab.mpr (fun _ _ => rfl)
    have he := (step u y hu hx hy (tab_length ..)).mp hr
    rw [he] at hy
    exact (out_bit hy).symm.trans hb
  · intro hb
    obtain ⟨u,hu,hx,hy⟩ := fill_pair [] (serialize M n (start x)) (serialize M n (c (2^k)))
      (serial_length ..) (serial_length ..)
    simp only [List.nil_append, List.length_nil, Nat.zero_add] at hx hy
    have hu' : u.length = mid w 0 := by simpa [mid,w] using hu
    exact ⟨u,hu',⟨hx,(out_bit hy).trans hb⟩,(step u _ hu' hx hy (serial_length ..)).mpr rfl⟩

theorem reduce_correct {p : Poly} {L : Language} (h : DSpace empty L M p) (x : Word) :
    L x ↔ TQBF (reduce M p x) := by
  obtain ⟨ht,hs,he⟩ := h x
  let n := p.eval x.length + 1
  have hbound : ∀ i, space (det M empty x i) ≤ n := fun i => Nat.le_succ_of_le (hs i)
  have hh := space_clock ht hbound
  unfold n at hh
  unfold reduce
  dsimp only
  rw [instance_correct (Nat.succ_pos _) hbound, Compiler.bool_out hh,
      ← accepts_at_halt hh,he]

end Audit.Hardness
