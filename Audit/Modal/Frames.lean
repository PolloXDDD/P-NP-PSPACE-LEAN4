import Audit.Argument
import Audit.Modal.Pooling

/-!
Variar solo la accesibilidad no altera las premisas con nombres. En un
marco arbitrario se caracteriza cuándo tendrían fuerza suficiente para la
conclusión, dejando libres las valuaciones bilaterales.
-/
namespace Audit.Argument
open Modal

variable {W : Type}

def ValidOn (F : Frame W) : Relation Comparison :=
  fun Γ p => ∀ v, ValidIn ⟨F,v⟩ Γ p

theorem frame_iff (F : Frame W) (c : Comparison) :
    ValidOn F premises (equality .ordinary c) ↔ F.name .A = F.name .ordinary := by
  constructor
  · intro h
    let v : Valuation W Comparison := fun w _ => ⟨F.name .A = w,True⟩
    have hp : Models ⟨F,v⟩ (F.name .ordinary) premises :=
      (models_cons ..).mpr ⟨rfl,(models_cons ..).mpr
        ⟨rfl,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩
    exact h v _ hp
  · intro h v w hp
    have ha := choose_equality c ⟨F,v⟩ w hp
    change (v (F.name .A) c).pos at ha
    change (v (F.name .ordinary) c).pos
    rw [← h]
    exact ha

theorem bivalent_on_distinct {F : Frame W} (hd : Pool.Distinct F) :
    ∃ v, Bivalent (Model.mk F v) ∧ (∀ w, Models ⟨F,v⟩ w premises) ∧
      ∀ w c, ¬ Holds ⟨F,v⟩ w (equality .ordinary c) := by
  let v : Valuation W Comparison := fun w _ => .classical (F.name .A = w)
  have b : F.name .A ≠ F.name .B := fun h => World.noConfusion (hd _ _ h)
  have o : F.name .A ≠ F.name .ordinary := fun h => World.noConfusion (hd _ _ h)
  exact ⟨v,fun _ _ => Iff.rfl,fun _ => (models_cons ..).mpr
    ⟨rfl,(models_cons ..).mpr ⟨rfl,(models_cons ..).mpr ⟨b,models_nil _ _⟩⟩⟩,fun _ _ => o⟩

/-- Todo sistema correcto en las valuaciones bivalentes de al menos un marco
con nombres distintos está sujeto a la obstrucción, sea cual sea su relación. -/
theorem any_accessibility {R : Relation Comparison} {F : Frame W}
    (hd : Pool.Distinct F)
    (hs : ∀ v, Bivalent (Model.mk F v) → SoundIn R ⟨F,v⟩)
    (c : Comparison) : ¬ R premises (equality .ordinary c) := by
  obtain ⟨v,hv,hp,hn⟩ := bivalent_on_distinct hd
  exact fun h => hn (F.name .ordinary) c (hs v hv h _ (hp _))

end Audit.Argument
