import Audit.Reduction.Method
import Audit.Modal.Systems

/-!
Una relación de accesibilidad computacional. Sus aristas requieren
simulaciones polinómicas en ambos sentidos. El intérprete que las
justifica recibe el programa como parte de la entrada.
-/
namespace Audit.Transfer
open Machine Argument Article Results QBF Separation Modal

def Accessible (T U : Oracle) : Prop :=
  (∃ D p, Audit.Universal.Simulates D p T U) ∧ (∃ N q, Audit.Universal.Simulates N q U T)

theorem accessible_iff (T U : Oracle) : Accessible T U ↔ SameClasses T U := by
  rw [Accessible,Audit.Universal.simulator_iff,Audit.Universal.simulator_iff,
    sameClasses_iff,and_comm]

theorem accessible_zero (O : Oracle) : Accessible empty O ↔ P (language O) := by
  rw [accessible_iff]
  exact (show SameClasses empty O ↔ SameClasses O empty from
    ⟨SameClasses.symm,SameClasses.symm⟩).trans (same_zero_iff O)

theorem accessible_A : Accessible empty A ↔ ordinaryConclusion := by
  rw [accessible_zero,oracle_language,ordinary_iff_tqbf]

theorem accessible_B : Accessible empty B → P ≠ NP :=
  fun h => Reduction.unary_bridge_implies (Reduction.if_B_is_easy ((accessible_zero B).mp h))

theorem accessible_finite {T U : Oracle} (h : FiniteChange T U) : Accessible T U :=
  (accessible_iff T U).mpr h.classes

theorem accessible_comparison {T U : Oracle} (h : Accessible T U) (c : Comparison) :
    comparisonAt T c ↔ comparisonAt U c :=
  ((accessible_iff ..).mp h).comparison c

theorem not_accessible_pair : ¬ Accessible A B :=
  fun h => negative_B .np ((accessible_comparison h .np).mp A_collapse.1)

noncomputable def similarity : Frame Oracle := ⟨Accessible,oracle⟩

theorem similarity_frame : EquivalenceFrame similarity := by
  refine ⟨fun T => (accessible_iff T T).mpr (SameClasses.refl _),?_,?_⟩
  · intro T U V h g
    exact (accessible_iff ..).mpr (((accessible_iff ..).mp h).trans ((accessible_iff ..).mp g))
  · intro T U h
    exact (accessible_iff ..).mpr ((accessible_iff ..).mp h).symm

theorem similarity_not_universal : ¬ Modal.Universal similarity :=
  fun h => not_accessible_pair (h A B)

/-- Las comparaciones de complejidad se interpretan de forma positiva
mediante testigos fijos en vecindades arbitrariamente pequeñas. El
soporte de objeción registra separaciones de mundos próximos. -/
def certified (T : Oracle) (c : Comparison) : Prop :=
  ∀ L, classes (target c) T L → ∃ a, Near T (fun U => Solves .p U L a)

theorem certified_iff (T : Oracle) (c : Comparison) :
    certified T c ↔ comparisonAt T c := by
  rw [comparison_inclusion]
  constructor
  · intro h L hL
    obtain ⟨a,ha⟩ := h L hL
    exact (membership .p T L).mpr ⟨a,solves_near.mp ha⟩
  · intro h L hL
    obtain ⟨a,ha⟩ := (membership .p T L).mp (h hL)
    exact ⟨a,solves_near.mpr ha⟩

noncomputable def checked : Model Oracle Comparison :=
  ⟨similarity,fun T c => ⟨certified T c,Near T (fun U => ¬ comparisonAt U c)⟩⟩

theorem checked_facts (T : Oracle) (c : Comparison) :
    (Holds checked T (.atom c) ↔ comparisonAt T c) ∧ Holds checked T (.neg (.atom c)) :=
  ⟨certified_iff T c,(near_both T c).2⟩

theorem checked_premises (T : Oracle) : Models checked T premises :=
  (models_cons ..).mpr ⟨(certified_iff A .space).mpr (positive_A .space),
    (models_cons ..).mpr ⟨(certified_iff A .np).mpr (positive_A .np),
    (models_cons ..).mpr ⟨(near_both B .np).2,models_nil _ _⟩⟩⟩

theorem checked_nonexplosion : Paraconsistent (ValidIn checked) := by
  refine ⟨.atom .np,equality .B .np,fun h => ?_⟩
  have hp := (checked_facts A .np).1.mpr (positive_A .np)
  have hn := (checked_facts A .np).2
  have hq := h A ((models_cons ..).mpr ⟨hp,(models_cons ..).mpr ⟨hn,models_nil _ _⟩⟩)
  exact negative_B .np ((certified_iff B .np).mp hq)

/-- Reflexión para la posibilidad de una igualdad apoyada por testigos.
El origen de su justificación es la simulación entre mundos accesibles. -/
theorem checked_possibility (T : Oracle) (c : Comparison) :
    Holds checked T (.dia (.atom c)) ↔ comparisonAt T c := by
  constructor
  · rintro ⟨U,hu,hc⟩
    exact (accessible_comparison hu c).mpr ((certified_iff U c).mp hc)
  · intro h
    exact ⟨T,similarity_frame.1 T,(certified_iff T c).mpr h⟩

theorem checked_zero :
    (Holds checked empty (.dia (.atom .np)) ↔ P = NP) ∧
    (Holds checked empty (.dia (.atom .space)) ↔ P = PSPACE) ∧
    (Holds checked empty goal ↔ ordinaryConclusion) := by
  refine ⟨checked_possibility ..,checked_possibility ..,?_⟩
  exact and_congr (certified_iff empty .np) (certified_iff empty .space)

theorem checked_objection_not_separation :
    Holds checked A (.neg (.atom .np)) ∧ ¬ (PWith A ≠ NPWith A) :=
  ⟨(checked_facts A .np).2,fun h => h A_collapse.1⟩

end Audit.Transfer
