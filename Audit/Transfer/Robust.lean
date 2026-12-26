import Audit.Transfer.Neighborhood

/-!
Un programa correcto para todas las modificaciones finitas de un
oráculo es correcto para cualquier oráculo. Esto da una transferencia
sin exigir una respuesta determinada para el problema del artículo.
-/
namespace Audit.Transfer
open Machine Separation Article QBF Argument Results Compiler

variable {m : Mode} {T : Oracle} {L : Language} {a : Plan}

theorem robust_plan :
    (∀ U, FiniteChange T U → Solves m U L a) ↔ ∀ U, Solves m U L a := by
  constructor
  · intro h U
    apply solves_near.mp
    exact (dense_orbit U T).mono (fun V hv => h V hv.2.symm)
  · exact fun h U _ => h U

theorem robust_witness (T : Oracle) (m : Mode) (L : Language) :
    (∃ a, ∀ U, FiniteChange T U → Solves m U L a) ↔ classes m empty L := by
  constructor
  · rintro ⟨a,ha⟩
    exact (membership ..).mpr ⟨a,robust_plan.mp ha empty⟩
  · intro h
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact ⟨a,robust_plan.mpr ha⟩

theorem pointwise_witness (T : Oracle) (m : Mode) (L : Language) :
    (∀ U, FiniteChange T U → ∃ a, Solves m U L a) ↔ classes m T L := by
  constructor
  · intro h
    exact (membership ..).mpr (h T (FiniteChange.refl T))
  · intro h U hu
    exact (membership ..).mp (hu.classes.membership m ▸ h)

theorem robust_finite (T : Oracle) (m : Mode) (L : Language) :
    (∃ xs : List Plan, ∀ U, FiniteChange T U → ∃ a ∈ xs, Solves m U L a) ↔
    classes m empty L := by
  constructor
  · rintro ⟨xs,h⟩
    apply (finite_candidates_iff (tail_approaches T)).mp
    refine ⟨xs,fun i => ?_⟩
    obtain ⟨a,ha,he⟩ := h (tail T i) (splice_finite empty T i).symm
    exact ⟨i,Nat.le_refl _,a,ha,fun x _ => he x⟩
  · intro h
    obtain ⟨a,ha⟩ := (robust_witness T m L).mpr h
    exact ⟨[a],fun U hu => ⟨a,List.mem_cons_self,ha U hu⟩⟩

theorem strict_order (m : Mode) :
    (∀ U, FiniteChange diagonal U → ∃ a, Solves m U (language diagonal) a) ∧
    ¬ ∃ xs : List Plan, ∀ U, FiniteChange diagonal U →
        ∃ a ∈ xs, Solves m U (language diagonal) a :=
  ⟨(pointwise_witness ..).mpr (time_in m _ (oracle_in_P _)),
   fun h => diagonal_outside m ((robust_finite ..).mp h)⟩

/-- Solo se anulan respuestas afirmativas. Cada conjunto de preguntas
que se borra es finito, y no es necesario cambiar respuestas negativas. -/
def deleteFrom (O : Oracle) (xs : List Word) : Oracle :=
  fun w => if w ∈ xs then false else O w

theorem delete_finite (O : Oracle) (xs : List Word) : FiniteChange O (deleteFrom O xs) :=
  finite_iff_table.mpr ⟨xs,fun _ h => (ite_eq_right h).symm⟩

theorem delete_table (O : Oracle) (k : Nat) : deleteFrom O (table k) = tail O k := by
  funext w
  simp only [deleteFrom,mem_table,tail,splice,empty]

theorem deletion_test (O : Oracle) (m : Mode) (L : Language) :
    (∃ xs : List Plan, ∀ qs : List Word, ∃ a ∈ xs, Solves m (deleteFrom O qs) L a) ↔
    classes m empty L := by
  constructor
  · rintro ⟨xs,h⟩
    apply (finite_candidates_iff (tail_approaches O)).mp
    refine ⟨xs,fun n => ?_⟩
    obtain ⟨a,ha,hb⟩ := h (table n)
    rw [delete_table] at hb
    exact ⟨n,Nat.le_refl _,a,ha,fun x _ => hb x⟩
  · intro h
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact ⟨[a],fun _ => ⟨a,List.mem_cons_self,ha _⟩⟩

/-- A cada comparación se le asocia la clase del lado derecho. -/
def target : Comparison → Mode
  | .np => .np
  | .space => .pspace

theorem comparison_inclusion (O : Oracle) (c : Comparison) :
    comparisonAt O c ↔ Included (classes (target c) O) (PWith O) := by
  have e : comparisonAt O c ↔ PWith O = classes (target c) O := by cases c <;> rfl
  rw [e]
  exact ⟨fun h => by rw [h]; exact fun _ hi => hi,included_antisymm (time_in _ _)⟩

/-- El lado derecho se evalúa en 0. Es importante no desplazarlo al
mismo tiempo que el oráculo de la máquina que lo simula. -/
theorem stable_inclusion (T : Oracle) (c : Comparison) :
    Interior T (fun U => Included (classes (target c) empty) (PWith U)) ↔
    comparisonAt empty c :=
  (interior_inclusion T .p _).trans (comparison_inclusion empty c).symm

theorem uniform_comparison (T : Oracle) (c : Comparison) :
    (∀ L, classes (target c) empty L →
      ∃ a, ∀ U, FiniteChange T U → Solves .p U L a) ↔ comparisonAt empty c := by
  rw [comparison_inclusion]
  exact ⟨fun h L hL => (robust_witness T .p L).mp (h L hL),
    fun h L hL => (robust_witness T .p L).mpr (h hL)⟩

/-- El artículo sí proporciona soluciones individuales para todos los
oráculos de esta familia y todos los lenguajes ordinarios indicados. -/
theorem pointwise_A (c : Comparison) (L : Language) (hL : classes (target c) empty L) :
    ∀ U, FiniteChange A U → ∃ a, Solves .p U L a :=
  (pointwise_witness A .p L).mpr (hardness_direction (in_space _ _ hL))

end Audit.Transfer
