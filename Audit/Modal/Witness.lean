import Audit.Modal.Pooling

/-!
La construcción sigue siendo paraconsistente y genuinamente modal para
cualquier agrupación, incluso si todos los informes nombrados se combinan.
Un cuarto punto distingue la posibilidad de la actualidad.
-/
namespace Audit.Modal.Pool

variable {α : Type}

def four : Frame (Option World) := ⟨fun _ _ => True,some⟩
theorem four_universal : Universal four := fun _ _ => trivial
theorem four_distinct : Distinct four := fun _ _ h => Option.some.inj h

def test : Model (Option World) α :=
  ⟨four,fun w _ => match w with
    | none => .no
    | some _ => .both⟩

theorem test_generated (g : Grouping) : generated g (test (α := α)) :=
  (generated_iff (M := test) four_universal four_distinct).mpr fun _ _ _ _ => rfl

theorem non_explosive (g : Grouping) (a : α) :
    Paraconsistent (consequence (α := α) g) := by
  refine ⟨.atom a,.box (.atom a),fun h => ?_⟩
  have hm : Models test (some .A) [.atom a,.neg (.atom a)] :=
    (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩
  exact (holds_box ..).mp (h test (test_generated g) _ hm) none trivial

theorem genuinely_modal (g : Grouping) (a : α) :
    DistinguishesPossibility (consequence (α := α) g) := by
  refine ⟨.atom a,fun h => ?_⟩
  have hm : Models test none [.dia (.atom a)] :=
    (models_cons ..).mpr ⟨(holds_dia ..).mpr ⟨some .A,trivial,trivial⟩,models_nil _ _⟩
  exact h test (test_generated g) none hm

theorem is_system (g : Grouping) (a : α) : System (consequence (α := α) g) :=
  semantic_system (stable g) (non_explosive g a)

/-- El agrupamiento controla exactamente qué nombres se pueden intercambiar
por regla lógica, incluso con un vocabulario de un solo átomo. -/
theorem transfer_iff (g : Grouping) (i j : World) (a : α) :
    consequence g [.atW i (.atom a)] (.atW j (.atom a)) ↔ g i = g j := by
  constructor
  · intro h
    let N : Model (Option World) α := ⟨four,fun w _ => .classical (g i = g (w.getD i))⟩
    have hn : generated g N := by
      apply (generated_iff (M := N) four_universal four_distinct).mpr
      intro u v huv b
      change Value.classical (g i = g u) = Value.classical (g i = g v)
      rw [huv]
    exact h N hn none ((models_cons ..).mpr ⟨(show g i = g i from rfl),models_nil _ _⟩)
  · exact fun hg => transfer hg _

end Audit.Modal.Pool
