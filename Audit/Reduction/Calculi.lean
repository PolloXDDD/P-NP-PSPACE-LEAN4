import Audit.Reduction.Dual

/-!
Cálculos por tableaux para los dos sentidos de circulación de informes.
Las traducciones son sobre la sintaxis, con las dos letras p y q del
artículo. El criterio de cierre no consulta hechos de complejidad.
-/
namespace Audit.Reduction.Inbox
open Modal Argument Barrier

def scheme : List Statement := [absence (.atom .np),absence (.atom .space)]
def Derives : Relation Comparison := fun Γ p => Reports.Derives (scheme ++ Γ) p

theorem scheme_spec {W : Type} {M : Model W Comparison} (hu : Universal M.toFrame) (w : W) :
    Models M w scheme ↔ ∀ u p, Holds M u (absence p) := by
  rw [common_sign hu]
  constructor
  · intro h a
    cases a
    · exact (absence_iff hu w (.atom .np)).mp (h _ (.head _))
    · exact (absence_iff hu w (.atom .space)).mp (h _ (.tail _ (.head _)))
  · intro h
    exact (models_cons ..).mpr ⟨(absence_iff hu w (.atom .np)).mpr (h .np),
      (models_cons ..).mpr ⟨(absence_iff hu w (.atom .space)).mpr (h .space),models_nil _ _⟩⟩

theorem adequacy (Γ : List Statement) (p : Statement) : Derives Γ p ↔ consequence Γ p := by
  rw [Derives,Reports.adequacy]
  constructor
  · intro h W N hn w hm
    apply h N hn.1 w
    intro q hq
    rcases List.mem_append.mp hq with hq|hq
    · exact (scheme_spec hn.1.1 w).mpr hn.2 q hq
    · exact hm _ hq
  · intro h W N hn w hm
    have hs : Models N w scheme := fun _ hq => hm _ (List.mem_append_left _ hq)
    exact h N ⟨hn,(scheme_spec hn.1 w).mp hs⟩ w (fun _ hq => hm _ (List.mem_append_right _ hq))

theorem calculus_eq : Derives = consequence :=
  funext fun Γ => funext fun p => propext (adequacy Γ p)

end Audit.Reduction.Inbox

namespace Audit.Reduction.Denial
open Modal Argument Barrier Dual

def clash (a : Comparison) : Statement :=
  .conj (equality .ordinary a) (separation .ordinary a)

def exceptions : List Statement → Statement
  | [] => .disj (clash .np) (clash .space)
  | p :: Γ => .disj (swap p) (exceptions Γ)

def Derives : Relation Comparison := fun Γ p => Reports.Derives [swap p] (exceptions Γ)

variable {W : Type} (M : Model W Comparison) (w : W)

theorem clash_iff (a : Comparison) :
    Holds (mirror M) w (clash a) ↔ ¬ Total M (M.name .ordinary) (.atom a) := not_or.symm

theorem exception_iff (Γ : List Statement) :
    Holds (mirror M) w (exceptions Γ) ↔
      ¬ (Models M w Γ ∧ ∀ a, Total M (M.name .ordinary) (.atom a)) := by
  induction Γ with
  | nil =>
    rw [exceptions,holds_disj,clash_iff,clash_iff,
      and_iff_right (models_nil M w),← Classical.not_and_iff_not_or_not]
    exact not_congr ⟨fun h a => by cases a; exact h.1; exact h.2,fun h => ⟨h _,h _⟩⟩
  | cons p Γ ih =>
    rw [exceptions,holds_disj,designation,ih,← Classical.not_and_iff_not_or_not,models_cons,
      and_assoc]

theorem adequacy (Γ : List Statement) (p : Statement) : Derives Γ p ↔ consequence Γ p := by
  rw [Derives,Reports.adequacy]
  constructor
  · intro h V N hn u hm
    apply Classical.byContradiction
    intro he
    have hg := (generated_iff hn.1 hn.2.1).mpr hn.2.2.1
    have hh := h (mirror N) hg u
      ((models_cons ..).mpr ⟨(designation N u p).mpr he,models_nil _ _⟩)
    exact (exception_iff N u Γ).mp hh
      ⟨hm,(absence_scheme hn.1 hn.2.2.1).mp hn.2.2.2⟩
  · intro h V N hn u hm
    have hu : Universal (mirror N).toFrame := hn.1
    have hd : Pool.Distinct (mirror N).toFrame := hn.2.1
    have hb := (generated_iff (M := mirror N) hu hd).mp (by rw [twice]; exact hn)
    have ha := (designation (mirror N) u p)
    have he := exception_iff (mirror N) u Γ
    rw [twice] at ha he
    apply he.mpr
    rintro ⟨hΓ,ht⟩
    exact ha.mp (hm _ (.head _)) (h (mirror N) ⟨hu,hd,hb,(absence_scheme hu hb).mpr ht⟩ u hΓ)

theorem calculus_eq : Derives = consequence :=
  funext fun Γ => funext fun p => propext (adequacy Γ p)

end Audit.Reduction.Denial
