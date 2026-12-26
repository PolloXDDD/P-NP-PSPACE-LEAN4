import Audit.Separation.Counting
import Audit.Compiler.Step

/-!
Cota de tiempo de un decisor que usa espacio acotado. Una repetición de
configuración antes de parar impediría la terminación determinista.
-/
namespace Audit.Hardness
open Machine Compiler Separation

def shortWords : Nat → List Word
  | 0 => words 0
  | n+1 => shortWords n ++ words (n+1)

theorem mem_words (x : Word) : x ∈ words x.length := by
  induction x with
  | nil => simp [words]
  | cons b x ih =>
    rw [List.length_cons, words, List.mem_append]
    cases b
    · exact Or.inl (List.mem_map.mpr ⟨_,ih,rfl⟩)
    · exact Or.inr (List.mem_map.mpr ⟨_,ih,rfl⟩)

theorem mem_shortWords (x : Word) {n : Nat} (h : x.length ≤ n) : x ∈ shortWords n := by
  induction n with
  | zero =>
    have he := List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero h)
    subst x
    exact mem_words []
  | succ n ih =>
    rw [shortWords, List.mem_append]
    by_cases he : x.length = n+1
    · exact Or.inr (he ▸ mem_words x)
    · exact Or.inl (ih (by omega))

theorem short_count (n : Nat) : (shortWords n).length ≤ 2 ^ (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [shortWords, List.length_append, words_count, Nat.pow_succ 2 (n+1)]
    omega

/-- Solo se cuentan configuraciones en ejecución. -/
def live (M : Program) (n : Nat) : List Config :=
  (List.range (cap M + 1)).flatMap fun pc =>
    (shortWords n).flatMap fun x =>
      (shortWords n).map fun y => ⟨pc,x,y,none⟩

def depth (M : Program) (n : Nat) : Nat := cap M + 1 + ((n + 1) + (n + 1))

theorem flat_count {α β : Type} (l : List α) (f : α → List β) (k : Nat)
    (h : ∀ a, (f a).length = k) : (l.flatMap f).length = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, h, Nat.succ_mul, Nat.add_comm]

theorem live_bound (M : Program) (n : Nat) : (live M n).length ≤ 2 ^ depth M n := by
  unfold live depth
  rw [flat_count _ _ ((shortWords n).length * (shortWords n).length)
    (fun _ => flat_count _ _ _ (fun _ => List.length_map _))]
  rw [List.length_range, Nat.pow_add, Nat.pow_add 2 (n+1) (n+1)]
  exact Nat.mul_le_mul (Nat.le_of_lt Nat.lt_two_pow_self) (Nat.mul_le_mul (short_count _) (short_count _))

theorem mem_live {M : Program} {O : Oracle} {x : Word} {t n : Nat}
    (hs : space (det M O x t) ≤ n) (hh : ¬ Halts (det M O x t)) :
    det M O x t ∈ live M n := by
  have hp : (det M O x t).pc ≤ cap M := run_pc ..
  rcases he : det M O x t with ⟨pc,u,v,_ | b⟩
  · rw [he] at hs hp
    change u.length + v.length ≤ n at hs
    exact List.mem_flatMap.mpr ⟨pc,List.mem_range.mpr (Nat.lt_succ_of_le hp),
      List.mem_flatMap.mpr ⟨u,mem_shortWords _ (by omega),
      List.mem_map.mpr ⟨v,mem_shortWords _ (by omega),rfl⟩⟩⟩
  · exact (hh ⟨b,congrArg Config.out he⟩).elim

theorem later_halts {M : Program} {O : Oracle} {x : Word} {i j : Nat}
    (hi : Halts (det M O x i)) (h : i ≤ j) : Halts (det M O x j) := by
  obtain ⟨b,hb⟩ := hi
  exact ⟨b,by unfold det; rw [run_stable _ _ _ _ _ _ hb h]; exact hb⟩

theorem cycle_halts {M : Program} {O : Oracle} {x : Word} {i j t : Nat}
    (h : i < j) (e : det M O x i = det M O x j) (ht : Halts (det M O x t)) :
    Halts (det M O x j) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    cases Nat.le_total t j with
    | inl hle => exact later_halts ht hle
    | inr hle =>
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hle
      apply ih (i+k) (by omega)
      unfold det at e ht ⊢
      rw [run_add, e]
      rw [run_add] at ht
      exact ht

theorem space_clock {M : Program} {O : Oracle} {x : Word} {n : Nat}
    (ht : ∃ t, Halts (det M O x t)) (hs : ∀ t, space (det M O x t) ≤ n) :
    Halts (det M O x (2 ^ depth M n)) := by
  obtain ⟨t,ht⟩ := ht
  apply Classical.byContradiction
  intro hn
  let N := 2 ^ depth M n
  have running (i : Nat) (h : i ∈ List.range (N+1)) : ¬ Halts (det M O x i) :=
    fun hi => hn (later_halts hi (Nat.le_of_lt_succ (List.mem_range.mp h)))
  let trace := (List.range (N+1)).map (det M O x)
  have hin : trace ⊆ live M n := by
    intro c hc
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hc
    exact mem_live (hs i) (running i hi)
  have hnd : trace.Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro i j hi hj hne he
    cases Nat.lt_or_gt_of_ne hne with
    | inl h => exact running j hj (cycle_halts h he ht)
    | inr h => exact running i hi (cycle_halts h he.symm ht)
  have hle := Nat.le_trans (hnd.length_le_of_subset hin) (live_bound M n)
  rw [show trace.length = N+1 by simp [trace]] at hle
  exact Nat.not_succ_le_self N hle

end Audit.Hardness
