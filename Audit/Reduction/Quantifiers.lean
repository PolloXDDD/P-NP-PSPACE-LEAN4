import Audit.Results

/-!
La reducción propuesta, en Prop. El caso cero es una especialización
de la cuantificación universal. Se aíslan las dos posibles polaridades y
la diferencia entre conservar un resultado y recuperar un testigo.
-/
namespace Audit.Reduction
open Machine Argument Article Results QBF Separation

variable {I : Type} {z : I} {F : I → Prop}

/-- Bicondicional de la propuesta, con la cuantificación a la derecha. -/
def AllIff (z : I) (F : I → Prop) : Prop := F z ↔ ∀ i, F i

/-- Invarianza punto a punto, con la cuantificación por fuera. -/
def Invariant (z : I) (F : I → Prop) : Prop := ∀ i, F i ↔ F z

/-- Recuperar el enunciado base a partir de un solo testigo. -/
def ReflectOne (z : I) (F : I → Prop) : Prop := (∃ i, F i) → F z

/-- Una prueba uniforme suministra el resultado general y su instancia. -/
theorem specialize_zero (z : I) (h : ∀ i, F i) : F z := h z

theorem all_iff_forward :
    AllIff z F ↔ (F z → ∀ i, F i) :=
  ⟨Iff.mp,fun h => ⟨h,fun ha => ha z⟩⟩

theorem reflect_one_iff : ReflectOne z F ↔ ∀ i, F i → F z :=
  ⟨fun h i hi => h ⟨i,hi⟩,fun h ⟨i,hi⟩ => h i hi⟩

theorem invariant_iff :
    Invariant z F ↔ AllIff z F ∧ ReflectOne z F :=
  ⟨fun h => ⟨all_iff_forward.mpr (fun hz i => (h i).mpr hz),
      reflect_one_iff.mpr (fun i => (h i).mp)⟩,
   fun h i => ⟨(reflect_one_iff.mp h.2) i,fun hz => h.1.mp hz i⟩⟩

/-- Contraposición válida sin eliminación de doble negación. -/
theorem contra_at (h : AllIff z F) (i : I) (hi : ¬ F i) : ¬ F z :=
  fun hz => hi (h.mp hz i)

theorem contra_converse (h : AllIff z (fun i => ¬ F i)) (i : I) (hi : F i) :
    ¬ ¬ F z := fun hz => h.mp hz i hi

/-- Aquí la doble negación se elimina en la metalógica clásica de Lean. -/
theorem opposite_polarity :
    AllIff z F ↔ ReflectOne z (fun i => ¬ F i) := by
  constructor
  · exact fun h ⟨i,hi⟩ => contra_at h i hi
  · intro h
    exact all_iff_forward.mpr fun hz i => Classical.byContradiction fun hi => h ⟨i,hi⟩ hz

theorem opposite_polarity_neg :
    AllIff z (fun i => ¬ F i) ↔ ReflectOne z F := by
  constructor
  · exact fun h ⟨i,hi⟩ => Classical.byContradiction (contra_converse h i hi)
  · intro h
    exact all_iff_forward.mpr fun hz i hi => hz (h ⟨i,hi⟩)

theorem invariant_both :
    Invariant z F ↔ AllIff z F ∧ AllIff z (fun i => ¬ F i) :=
  invariant_iff.trans (and_congr_right fun _ => opposite_polarity_neg.symm)

/-- Modelo de dos puntos para el paso escrito. En cero hay igualdad.
La separación en otro índice no da separación en cero. -/
theorem quantifier_countermodel :
    ∃ (F : Bool → Prop), AllIff false (fun i => ¬ F i) ∧
      F false ∧ ¬ F true ∧ ¬ ReflectOne false (fun i => ¬ F i) := by
  let F := fun i : Bool => i = false
  have h : ¬ F true := Ne.symm Bool.false_ne_true
  exact ⟨F,⟨fun hn => (hn rfl).elim,fun ha => ha false⟩,rfl,h,fun g => g ⟨true,h⟩ rfl⟩

theorem invalid_syllogism :
    ¬ ∀ (F : Bool → Prop), AllIff false (fun i => ¬ F i) → ¬ F true → ¬ F false := by
  obtain ⟨F,h,h0,h1,_⟩ := quantifier_countermodel
  exact fun r => r F h h1 h0

/-- El mismo error se puede observar en una sola consulta real usando
el conjunto vacío como base y el oráculo B como testigo. -/
def RejectsEmptyQuery (O : Oracle) : Prop :=
  (det [.reply] O [] 1).out = some false

theorem machine_countermodel :
    AllIff empty (fun O => ¬ RejectsEmptyQuery O) ∧
    ¬ RejectsEmptyQuery B ∧ RejectsEmptyQuery empty := by
  have h : RejectsEmptyQuery empty := rfl
  refine ⟨⟨fun hn => (hn h).elim,fun ha => ha empty⟩,?_,h⟩
  intro he
  exact Bool.false_ne_true ((Option.some.inj (show some (B []) = some false from he)).symm.trans B_nil)

/-- Se pone el argumento de oráculo al final para cuantificar sobre él. -/
def EqualAt (c : Comparison) (O : Oracle) : Prop := comparisonAt O c

def EqualityLaw (c : Comparison) : Prop := AllIff empty (EqualAt c)
def SeparationLaw (c : Comparison) : Prop := AllIff empty (fun O => ¬ EqualAt c O)
def AbsoluteLaw (c : Comparison) : Prop := Invariant empty (EqualAt c)

/-- El razonamiento reparado desde B se obtiene usando la ley positiva. -/
theorem B_reduction (c : Comparison) :
    EqualityLaw c → ¬ comparisonAt empty c :=
  fun h => contra_at (F := EqualAt c) h B (negative_B c)

/-- En la dirección dual, A invalida la separación universal. -/
theorem A_reduction (c : Comparison) :
    SeparationLaw c → ¬ ¬ comparisonAt empty c :=
  fun h => contra_converse (F := EqualAt c) h A (positive_A c)

theorem universal_results_fail (c : Comparison) :
    (¬ ∀ O, comparisonAt O c) ∧ (¬ ∀ O, ¬ comparisonAt O c) :=
  ⟨fun h => negative_B c (h B),fun h => h A (positive_A c)⟩

/-- Coste lógico exacto de cada ley, dado el par de oráculos construido.
Ninguna de las leyes se declara como hecho del modelo. -/
theorem equality_law_iff (c : Comparison) :
    EqualityLaw c ↔ ¬ comparisonAt empty c :=
  ⟨B_reduction c,fun h => ⟨fun he => (h he).elim,fun ha => ha empty⟩⟩

theorem separation_law_iff (c : Comparison) :
    SeparationLaw c ↔ comparisonAt empty c :=
  ⟨fun h => Classical.byContradiction (A_reduction c h),
    fun h => ⟨fun hn => (hn h).elim,fun ha => ha empty⟩⟩

theorem absolute_impossible (c : Comparison) : ¬ AbsoluteLaw c :=
  no_uniform_transfer c

theorem incompatible_laws (c : Comparison) : ¬ (EqualityLaw c ∧ SeparationLaw c) :=
  fun h => A_reduction c h.2 (B_reduction c h.1)

/-- El paso del texto como condicional en las clases concretas.
El contraejemplo lógico general no determina por sí solo este condicional. -/
theorem written_step_iff (c : Comparison) :
    (SeparationLaw c → ¬ comparisonAt B c → ¬ comparisonAt empty c) ↔
    ¬ comparisonAt empty c :=
  ⟨fun h he => h ((separation_law_iff c).mpr he) (negative_B c) he,fun h _ _ => h⟩

theorem np_laws :
    ((P = NP ↔ ∀ O, PWith O = NPWith O) ↔ P ≠ NP) ∧
    ((P ≠ NP ↔ ∀ O, PWith O ≠ NPWith O) ↔ P = NP) ∧
    ¬ (∀ O, (PWith O = NPWith O ↔ P = NP)) :=
  ⟨equality_law_iff .np,separation_law_iff .np,absolute_impossible .np⟩

theorem space_laws :
    ((P = PSPACE ↔ ∀ O, PWith O = PSPACEWith O) ↔ P ≠ PSPACE) ∧
    ((P ≠ PSPACE ↔ ∀ O, PWith O ≠ PSPACEWith O) ↔ P = PSPACE) ∧
    ¬ (∀ O, (PWith O = PSPACEWith O ↔ P = PSPACE)) :=
  ⟨equality_law_iff .space,separation_law_iff .space,absolute_impossible .space⟩

end Audit.Reduction
