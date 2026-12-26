import Audit.Hierarchy.Read
import Audit.Universal.Change
import Audit.Hardness.Clock

/-!
Detección de ciclos de Floyd en una simulación con espacio limitado.
El límite se comprueba antes del siguiente paso. Al rebasarlo se
congela el estado. Esto garantiza terminación incluso en códigos inválidos.
-/
namespace Audit.Hierarchy
open Machine Compiler Universal Hardness

/-- El primer campo de la entrada se lee como una tabla de instrucciones.
La máquina simulada recibe toda la entrada, incluido ese campo. -/
abbrev Input := Word × Nat

def next (O : Oracle) (a : Input) (c : Config) : Config :=
  if width c ≤ a.2 then Universal.dispatch O (lookup (firstField a.1) c.pc,false,c)
  else c

def trajectory (O : Oracle) (a : Input) : Nat → Config
  | 0 => start a.1
  | n+1 => next O a (trajectory O a n)

theorem linear_next (O : Oracle) : Linear O (fun z : Input × Config => next O z.1 z.2) := by
  have hu : Linear O (fun z : Input × Config => lookup (firstField z.1.1) z.2.pc) :=
    lin_lookup.comp ((lin_first.comp lin_fst.fst).pair lin_snd.pc)
  have hl : Linear O (fun z : Input × Config => decide (width z.2 ≤ z.1.2)) :=
    (lin_bits.comp lin_snd).length.le lin_fst.snd
  exact (hl.cond (lin_dispatch.comp (hu.pair ((lin_const false).pair lin_snd))) lin_snd).congr
    fun z => by simp [next]

theorem bounded_trajectory (O : Oracle) : ∃ k : Nat, ∀ a n,
    width (trajectory O a n) ≤ k*(width a+1) := by
  obtain ⟨j,hj⟩ := (linear_next O).output
  refine ⟨3*j+7,fun a n => ?_⟩
  induction n with
  | zero =>
    rw [trajectory,width_config]
    change 2*0 + 2*a.1.length + 7 ≤ _
    have h : a.1.length ≤ width a := by cases a; simp; omega
    rw [Nat.add_mul (3*j) 7]
    omega
  | succ n ih =>
    rw [trajectory]
    by_cases h : width (trajectory O a n) ≤ a.2
    · have h2 : a.2 ≤ width a := by cases a; simp
      refine Nat.le_trans (hj (a,trajectory O a n)) ?_
      rw [width_pair,Nat.add_mul (3*j) 7,Nat.mul_comm 3 j,Nat.mul_assoc j]
      exact Nat.le_trans (Nat.mul_le_mul_left _ (by omega)) (Nat.le_add_right ..)
    · simpa only [next,ite_eq_right h] using ih

/-- Solo se usa la finitud de las configuraciones codificadas. No se
materializa la lista de todas ellas en el programa. -/
theorem repeat_config {f : Nat → Config} {N : Nat} (h : ∀ n, width (f n) ≤ N) :
    ∃ i j, i < j ∧ f i = f j := by
  apply Classical.byContradiction
  intro hn
  let m := (shortWords N).length
  let tr := (List.range (m+1)).map fun i => bits (f i)
  have hin : tr ⊆ shortWords N := by
    intro w hw
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hw
    exact mem_shortWords _ (h i)
  have hnd : tr.Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro i j _ _ hne he
    have e := config_injective (a := f i) (b := f j) he
    cases Nat.lt_or_gt_of_ne hne with
    | inl hlt => exact hn ⟨i,j,hlt,e⟩
    | inr hlt => exact hn ⟨j,i,hlt,e.symm⟩
  have hle := hnd.length_le_of_subset hin
  rw [show tr.length = m+1 by simp [tr]] at hle
  exact Nat.not_succ_le_self m hle

theorem meet_at {α : Type} (f : Nat → α) (s : α → α) (step : ∀ n, f (n+1) = s (f n))
    {i j : Nat} (h : i < j) (he : f i = f j) :
    ∃ n, f n = f (2*n+1) := by
  let d := j - i - 1
  have hj : j = i + (d+1) := by unfold d; omega
  have period (k : Nat) : f (i+k) = f (i+k+(d+1)) := by
    induction k with
    | zero => simpa only [Nat.add_zero,← hj] using he
    | succ k ih =>
      rw [← Nat.add_assoc,step,ih,show i+k+1+(d+1) = i+k+(d+1)+1 by omega,step]
  have many (k t : Nat) : f (i+k) = f (i+k+t*(d+1)) := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [Nat.succ_mul,← Nat.add_assoc,ih, Nat.add_assoc i k (t*(d+1))]
      exact period _
  let n := i + (i+1)*d
  have hn : n+1 = (i+1)*(d+1) := by unfold n; rw [Nat.mul_succ]; omega
  refine ⟨n,?_⟩
  rw [show 2*n+1 = n+(i+1)*(d+1) by omega]
  exact many _ _

theorem trajectory_meets (O : Oracle) (a : Input) :
    ∃ n, trajectory O a n = trajectory O a (2*n+1) := by
  obtain ⟨_,hb⟩ := bounded_trajectory O
  obtain ⟨_,_,hl,he⟩ := repeat_config (hb a)
  exact meet_at _ (next O a) (fun _ => rfl) hl he

end Audit.Hierarchy
