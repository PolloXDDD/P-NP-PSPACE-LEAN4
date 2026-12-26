import Audit.Reduction.Method

/-!
Interpretación extensional de la propuesta de homomorfismo. Se elige
como estructura el orden de inclusión de lenguajes. Se distingue el
transporte de dos clases, su inversa sobre el par y la simulación
efectiva de todos los programas.
-/
namespace Audit.Reduction.Maps
open Machine Transfer Article Argument Results Separation QBF

def Monotone (f : Class → Class) : Prop :=
  ∀ ⦃C D⦄, Included C D → Included (f C) (f D)

variable {I : Type} {s t : I → Class}

/-- Extensión por unión de todas las imágenes de las clases incluidas.
No se presupone que se pueda decidir la inclusión. -/
def extension (s t : I → Class) (D : Class) : Class :=
  fun L => ∃ i, Included (s i) D ∧ t i L

theorem extension_mono (s t : I → Class) : Monotone (extension s t) :=
  fun _ _ h _ ⟨i,hi,he⟩ => ⟨i,included_trans hi h,he⟩

theorem interpolate :
    (∃ f : Class → Class, Monotone f ∧ ∀ i, f (s i) = t i) ↔
      ∀ i j, Included (s i) (s j) → Included (t i) (t j) := by
  constructor
  · rintro ⟨f,hf,he⟩ i j h
    rw [← he i,← he j]
    exact hf h
  · intro h
    refine ⟨extension s t,extension_mono ..,fun j => included_antisymm ?_ ?_⟩
    · rintro L ⟨i,hi,hl⟩
      exact h i j hi hl
    · exact fun _ hl => ⟨j,fun _ hL => hL,hl⟩

def endpoint (T : Oracle) (c : Comparison) (j : Bool) :=
  if j then classes (target c) T else PWith T

def Acts (f : Class → Class) (S T : Oracle) (c : Comparison) : Prop :=
  f (PWith S) = PWith T ∧ f (classes (target c) S) = classes (target c) T

def Transport (S T : Oracle) (c : Comparison) : Prop :=
  ∃ f : Class → Class, Monotone f ∧ Acts f S T c

theorem endpoints (S : Oracle) (c : Comparison) :
    comparisonAt S c ↔ PWith S = classes (target c) S := by cases c <;> rfl

theorem congruence {S T : Oracle} {c : Comparison} {f : Class → Class} (h : Acts f S T c) :
    comparisonAt S c → comparisonAt T c :=
  fun he => (endpoints ..).mpr
    (h.1.symm.trans ((congrArg f ((endpoints ..).mp he)).trans h.2))

/-- Para los dos extremos de una inclusión, respetar las igualdades
basta para construir una extensión monótona. -/
theorem transport_iff (S T : Oracle) (c : Comparison) :
    Transport S T c ↔ (comparisonAt S c → comparisonAt T c) := by
  constructor
  · rintro ⟨_,_,h⟩
    exact congruence h
  · intro h
    have ho : ∀ i j, Included (endpoint S c i) (endpoint S c j) →
        Included (endpoint T c i) (endpoint T c j) := by
      intro i j hi
      cases i <;> cases j
      · exact fun _ hL => hL
      · exact time_in _ _
      · exact (comparison_inclusion T c).mp (h ((comparison_inclusion S c).mpr hi))
      · exact fun _ hL => hL
    obtain ⟨f,hf,he⟩ := interpolate.mpr ho
    exact ⟨f,hf,he false,he true⟩

theorem mere_function (S T : Oracle) (c : Comparison) :
    (∃ f : Class → Class, Acts f S T c) ↔ Transport S T c :=
  ⟨fun ⟨_,h⟩ => (transport_iff ..).mpr (congruence h),fun ⟨f,_,h⟩ => ⟨f,h⟩⟩

theorem preserves_separation {S T : Oracle} {c : Comparison}
    (h : Transport S T c) (ht : ¬ comparisonAt T c) : ¬ comparisonAt S c :=
  fun hs => ht ((transport_iff ..).mp h hs)

/-- Con un mapa en cada dirección las composiciones son la identidad
en las dos clases nombradas de cada mundo. -/
theorem roundtrip {f g : Class → Class} {S T : Oracle} {c : Comparison}
    (h : Acts f S T c) (k : Acts g T S c) :
    (∀ i, g (f (endpoint S c i)) = endpoint S c i) ∧
    (∀ i, f (g (endpoint T c i)) = endpoint T c i) := by
  constructor
  · intro i
    cases i
    · exact (congrArg g h.1).trans k.1
    · exact (congrArg g h.2).trans k.2
  · intro i
    cases i
    · exact (congrArg f k.1).trans h.1
    · exact (congrArg f k.2).trans h.2

theorem maps_iff_law (c : Comparison) :
    ((∀ O, Transport empty O c) ↔ EqualityLaw c) ∧
    ((∀ O, Transport O empty c) ↔ SeparationLaw c) := by
  constructor
  · exact ⟨fun h => all_iff_forward.mpr (fun he O => (transport_iff ..).mp (h O) he),
      fun h O => (transport_iff ..).mpr (fun he => h.mp he O)⟩
  · exact ⟨fun h => opposite_polarity_neg.mpr (fun ⟨O,he⟩ => (transport_iff ..).mp (h O) he),
      fun h O => (transport_iff ..).mpr (fun he => (opposite_polarity_neg (F := EqualAt c) (z := empty)).mp h ⟨O,he⟩)⟩

theorem direction (c : Comparison) :
    Transport empty A c ∧ Transport B empty c ∧
    (Transport A empty c ↔ comparisonAt empty c) ∧
    (Transport empty B c ↔ ¬ comparisonAt empty c) ∧ ¬ Transport A B c :=
  ⟨(transport_iff ..).mpr (fun _ => positive_A c),
    (transport_iff ..).mpr (fun h => (negative_B c h).elim),
    ⟨fun h => (transport_iff ..).mp h (positive_A c),
      fun he => (transport_iff ..).mpr (fun _ => he)⟩,
    ⟨fun h => preserves_separation h (negative_B c),
      fun he => (transport_iff ..).mpr (fun h => (he h).elim)⟩,
    fun h => preserves_separation h (negative_B c) (positive_A c)⟩

theorem no_two_way (c : Comparison) :
    ¬ ∀ O, Transport empty O c ∧ Transport O empty c := by
  intro h
  exact incompatible_laws c
    ⟨(maps_iff_law c).1.mp (fun O => (h O).1),(maps_iff_law c).2.mp (fun O => (h O).2)⟩

/-- Un traslado abstracto B → 0 siempre existe. En cambio la eliminación
efectiva de B tendría consecuencias ordinarias adicionales. -/
theorem map_vs_program :
    Transport B empty .np ∧ (Transport empty B .np ↔ P ≠ NP) ∧
    (Transport A empty .np ↔ P = NP) ∧
    ((∃ D q, Universal.Simulates D q empty B) → P ≠ NP) :=
  ⟨(direction .np).2.1,(direction .np).2.2.2.1,(direction .np).2.2.1,
    fun h => unary_bridge_implies (if_B_is_easy ((Universal.simulator_iff B empty).mp h))⟩

end Audit.Reduction.Maps
