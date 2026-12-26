import Audit.Classes

/-! Cuentas elementales para encontrar una longitud nueva y una palabra
de esa longitud que una computación determinista no llega a consultar. -/
namespace Audit.Separation
open Machine

theorem square_le_power {m : Nat} (hm : 4 ≤ m) : m * m ≤ 2 ^ m := by
  induction m with
  | zero => contradiction
  | succ m ih =>
    by_cases h : 4 ≤ m
    · have he := ih h
      have h3 := Nat.mul_le_mul_right m (show 3 ≤ m by omega)
      rw [Nat.succ_mul, Nat.mul_succ, Nat.pow_succ]
      omega
    · have he : m = 3 := by omega
      subst m
      decide

def fresh (p : Poly) (k : Nat) := 2 ^ (k + p.coeff + p.degree + 4)

theorem fresh_spec (p : Poly) (k : Nat) :
    k < fresh p k ∧ p.eval (fresh p k) < 2 ^ (fresh p k) := by
  let m := k + p.coeff + p.degree + 4
  have hm : 4 ≤ m := by unfold m; omega
  have hlarge : k < 2 ^ m :=
    Nat.lt_trans (show k < m by unfold m; omega) Nat.lt_two_pow_self
  refine ⟨hlarge, ?_⟩
  change p.eval (2 ^ m) < 2 ^ (2 ^ m)
  have hbase : 2 ^ m + 1 ≤ 2 ^ (m + 1) := by
    rw [Nat.pow_succ 2 m]
    have hpos := Nat.two_pow_pos m
    omega
  have hsmall : p.coeff + (m + 1) * p.degree < 2 ^ m := by
    have h := Nat.mul_le_mul_left m (show p.degree + 1 ≤ m by unfold m; omega)
    have h' : p.coeff + p.degree < m := by unfold m; omega
    rw [Nat.mul_succ] at h
    rw [Nat.succ_mul]
    exact Nat.lt_of_lt_of_le (by omega) (square_le_power hm)
  apply Nat.lt_of_le_of_lt _ (Nat.pow_lt_pow_right (by decide : 1 < 2) hsmall)
  rw [Nat.pow_add 2 p.coeff ((m + 1) * p.degree), Nat.pow_mul 2 (m + 1) p.degree]
  exact Nat.mul_le_mul (Nat.le_of_lt Nat.lt_two_pow_self) (Nat.pow_le_pow_left hbase _)

theorem fresh_length (p : Poly) (k : Nat) :
    ∃ n > k, p.eval n < 2 ^ n := ⟨fresh p k,fresh_spec p k⟩

def words : Nat → List Word
  | 0 => [[]]
  | n + 1 => (words n).map (List.cons false) ++ (words n).map (List.cons true)

theorem words_count (n : Nat) : (words n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [words, ih, Nat.pow_succ, Nat.mul_two]

theorem words_length {w : Word} {n : Nat} (h : w ∈ words n) : w.length = n := by
  induction n generalizing w with
  | zero => simp [words] at h; rw [h]; rfl
  | succ n ih =>
    simp only [words, List.mem_append, List.mem_map] at h
    rcases h with ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩ <;> simp [ih hu]

theorem words_unique (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    have hp (b : Bool) : ((words n).map (List.cons b)).Nodup :=
      List.Pairwise.map _ (fun _ _ h e => h (List.cons.inj e).2) ih
    rw [words, List.nodup_append]
    refine ⟨hp false, hp true, ?_⟩
    intro x hx y hy
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hy
    simp

def missing (xs : List Word) (n : Nat) : Word :=
  ((words n).find? fun w => decide (w ∉ xs)).getD []

theorem missing_spec (xs : List Word) (n : Nat) (h : xs.length < 2 ^ n) :
    (missing xs n).length = n ∧ missing xs n ∉ xs := by
  unfold missing
  cases he : (words n).find? (fun w => decide (w ∉ xs)) with
  | some a =>
    have hm := List.find?_some he
    exact ⟨words_length (List.mem_of_find?_eq_some he),of_decide_eq_true hm⟩
  | none =>
    have sub : words n ⊆ xs := by
      intro w hw
      by_cases hmem : w ∈ xs
      · exact hmem
      · exact (List.find?_eq_none.mp he w hw (decide_eq_true hmem)).elim
    have hle := (words_unique n).length_le_of_subset sub
    rw [words_count] at hle
    exact (Nat.not_le_of_gt h hle).elim

theorem missing_word (xs : List Word) (n : Nat) (h : xs.length < 2 ^ n) :
    ∃ w, w.length = n ∧ w ∉ xs := ⟨missing xs n,missing_spec xs n h⟩

end Audit.Separation
