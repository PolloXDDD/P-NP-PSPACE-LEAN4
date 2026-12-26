import Audit.Logic.Profiles
import Audit.Modal.Reports

/-!
Marco universal finito con tres puntos reservados. Los nombres se mantienen
distintos incluso cuando dos puntos tienen el mismo perfil.
-/
namespace Audit.Modal.Reports
open Filtration

abbrev Point (n : Nat) := Sum (Key n) World

def points (n : Nat) : List (Point n) :=
  (states n).map Sum.inl ++ [.inr .ordinary,.inr .A,.inr .B]

theorem points_length (n : Nat) : (points n).length = 4 ^ n + 3 := by
  rw [points,List.length_append,List.length_map,states_length]
  rfl

def diagram (n : Nat) : Diagram (Point n) := ⟨fun _ => points n,Sum.inr⟩

theorem universal (n : Nat) : Universal (diagram n).frame := by
  intro w u
  change u ∈ points n
  cases u with
  | inl x => exact List.mem_append.mpr (Or.inl (List.mem_map_of_mem (states_all x)))
  | inr i => cases i <;> simp [points]

theorem distinct (n : Nat) : Pool.Distinct (diagram n).frame :=
  fun _ _ h => Sum.inr.inj h

variable {W α : Type} (M : Model W α) (Φ : List (Formula α))

noncomputable def back : Point Φ.length → W
  | .inl x => pick M Φ x
  | .inr i => M.name i

noncomputable def small : Model (Point Φ.length) α :=
  ⟨(diagram Φ.length).frame,fun x => M.val (back M Φ x)⟩

theorem small_generated (h : generated M) : generated (small M Φ) := by
  apply (generated_iff (M := small M Φ) (universal _) (distinct _)).mpr
  exact fun w a => (generated_iff h.1 h.2.1).mp h (back M Φ w) a

theorem all_points (hu : Universal M.toFrame) (w : Point Φ.length)
    (P : W → Prop) (hp : ∀ u, P (pick M Φ (project M Φ u)) ↔ P u) :
    (∀ t, (small M Φ).rel w t → P (back M Φ t)) ↔
      ∀ u, M.rel (back M Φ w) u → P u := by
  constructor
  · exact fun h u _ => (hp u).mp (h (.inl (project M Φ u)) (universal _ _ _))
  · exact fun h _ _ => h _ (hu _ _)

theorem some_point (hu : Universal M.toFrame) (w : Point Φ.length)
    (P : W → Prop) (hp : ∀ u, P (pick M Φ (project M Φ u)) ↔ P u) :
    (∃ t, (small M Φ).rel w t ∧ P (back M Φ t)) ↔
      ∃ u, M.rel (back M Φ w) u ∧ P u := by
  constructor
  · exact fun ⟨t,_,h⟩ => ⟨_,hu _ _,h⟩
  · exact fun ⟨u,_,h⟩ => ⟨.inl (project M Φ u),universal _ _ _,(hp u).mpr h⟩

theorem truth (hu : Universal M.toFrame) (p : Formula α) (hp : parts p ⊆ Φ) (w : Point Φ.length) :
    eval (small M Φ) w p = eval M (back M Φ w) p := by
  induction p generalizing w with
  | atom => rfl
  | neg p ih => rw [eval,eval,ih (fun _ k => hp (.tail _ k))]
  | atW i p ih => exact ih (fun _ k => hp (.tail _ k)) (.inr i)
  | conj p q ih ik | disj p q ih ik =>
    have h₁ : parts p ⊆ Φ := fun _ k => hp (.tail _ (List.mem_append.mpr (Or.inl k)))
    have h₂ : parts q ⊆ Φ := fun _ k => hp (.tail _ (List.mem_append.mpr (Or.inr k)))
    rw [eval,eval,ih h₁,ik h₂]
  | box p ih =>
    have h : parts p ⊆ Φ := fun _ k => hp (.tail _ k)
    simp only [eval,ih h]
    apply Value.ext
    · exact all_points M Φ hu w (fun u => (eval M u p).pos)
        (fun u => by rw [selected M Φ u (h (mem_parts p))])
    · exact some_point M Φ hu w (fun u => (eval M u p).neg)
        (fun u => by rw [selected M Φ u (h (mem_parts p))])
  | dia p ih =>
    have h : parts p ⊆ Φ := fun _ k => hp (.tail _ k)
    simp only [eval,ih h]
    apply Value.ext
    · exact some_point M Φ hu w (fun u => (eval M u p).pos)
        (fun u => by rw [selected M Φ u (h (mem_parts p))])
    · exact all_points M Φ hu w (fun u => (eval M u p).neg)
        (fun u => by rw [selected M Φ u (h (mem_parts p))])

theorem holds_small (hu : Universal M.toFrame) (p : Formula α) (hp : parts p ⊆ Φ) (w : W) :
    Holds (small M Φ) (.inl (project M Φ w)) p ↔ Holds M w p := by
  unfold Holds
  rw [truth M Φ hu p hp,back,selected M Φ w (hp (mem_parts p))]

end Audit.Modal.Reports
