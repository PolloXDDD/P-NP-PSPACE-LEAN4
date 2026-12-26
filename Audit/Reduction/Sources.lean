import Audit.Reduction.Provenance

/-!
Qué queda del contenido de las fuentes al añadir «sin barrera».
La semántica de recepción sola conserva las dos respuestas originales.
La negación interna de la coexistencia exige un signo adicional.
-/
namespace Audit.Reduction.Sources
open Modal Argument Barrier Article Machine

variable {W α : Type} {M : Model W α}

/-- Una versión de la invarianza que sí recoge la lectura de informes.
El cuantificador de la derecha es existencial para los dos signos. -/
def ExistentialLaw (M : Model W α) : Prop :=
  ∀ p, Holds M (M.name .ordinary) p ↔ ∃ v, Holds M v p

theorem existential_iff (hu : Universal M.toFrame) (hd : Pool.Distinct M.toFrame) :
    ExistentialLaw M ↔ Reports.generated M := by
  rw [← Inbox.delivery_iff hu hd]
  constructor
  · intro h p w hm
    exact (h p).mpr ((dia_as_exists hu w p).mp (hm _ (.head _)))
  · intro h p
    exact ⟨fun hp => ⟨_,hp⟩,fun hp => h p (M.name .ordinary)
      ((models_cons ..).mpr ⟨(dia_as_exists hu ..).mpr hp,models_nil _ _⟩)⟩

/-- Si se exige la designación de la negación interna, aparece una
objeción en A o apoyo a la igualdad en B. -/
def extra (p : Formula α) : Formula α :=
  .disj (.neg (.atW .A p)) (.atW .B p)

theorem additional_sign (hu : Universal M.toFrame) (w : W) (p : Formula α) :
    Holds M w (absence p) → Holds M w (extra p) := by
  intro h
  rcases (absence_iff hu w p).mp h with hn|hp
  · exact Or.inl (hn (M.name .A))
  · exact Or.inr (hp (M.name .B))

theorem one_source_both (hu : Universal M.toFrame) (w : W) (p : Formula α)
    (ha : Holds M (M.name .A) p) (hb : Against M (M.name .B) p)
    (h : Holds M w (absence p)) :
    eval M (M.name .A) p = .both ∨ eval M (M.name .B) p = .both := by
  rcases additional_sign hu w p h with hn|hp
  · exact Or.inl ((Value.both_iff _).mpr ⟨ha,hn⟩)
  · exact Or.inr ((Value.both_iff _).mpr ⟨hp,hb⟩)

theorem in_inbox {N : Model W Comparison} {w : W} (hn : Inbox.models N)
    (hm : Models N w premises) (h : ¬ Holds N w (equality .B .np)) :
    N.val (N.name .A) .np = .both := by
  have hc := additional_sign hn.1.1 w (.atom .np) (hn.2 _ _)
  exact (Value.both_iff _).mpr ⟨choose_equality .np N w hm,Or.resolve_right hc h⟩

/-- La disyunción es un teorema del cálculo reforzado. -/
theorem extra_inbox (p : Statement) : Inbox.Derives [] (extra p) :=
  (Inbox.adequacy ..).mpr fun _ hn w _ => additional_sign hn.1.1 w p (hn.2 _ _)

/-- El contramodelo dual del de Inbox.test_model. En este caso la
objeción sigue ausente en A y ambos signos aparecen en B. -/
def high : Model World Comparison :=
  ⟨triangle,fun w c => match c with
    | .np => match w with | .A => .yes | _ => .both
    | .space => .yes⟩

theorem high_model : Inbox.models high ∧ Models high .ordinary premises := by
  have hu : Universal high.toFrame := triangle_universal
  refine ⟨⟨(Reports.generated_iff hu (fun _ _ h => h)).mpr ?_,(Inbox.common_sign hu).mpr ?_⟩,?_⟩
  · intro w a
    cases a
    · exact ⟨fun _ => trivial,fun _ => trivial⟩
    · exact Reports.below_refl _
  · intro a
    exact Or.inr fun w => by cases w <;> cases a <;> exact trivial
  · exact (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr
      ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩

theorem disjunction_only :
    Inbox.Derives premises (extra (.atom .np)) ∧
    ¬ Inbox.Derives premises (separation .A .np) ∧
    ¬ Inbox.Derives premises (equality .B .np) :=
  ⟨(Inbox.adequacy ..).mpr (fun _ hn w _ => additional_sign hn.1.1 w _ (hn.2 _ _)),
    fun h => (Inbox.adequacy ..).mp h high high_model.1 .ordinary high_model.2,
    Inbox.no_explosion_after_delivery.2.1⟩

/-- Modelo de informes sobre todos los oráculos, con A y B intactos. -/
theorem actual_reports (c : Comparison) (O : Oracle) :
    ExistentialLaw Reception.received ∧
    Holds Reception.received O Inbox.joint ∧
    Reception.received.val empty c = .both ∧
    Reception.received.val QBF.A c = .yes ∧
    Reception.received.val Separation.B c = .no ∧
    ¬ Holds Reception.received O (extra (.atom c)) ∧
    ¬ Holds Reception.received O (absence (.atom c)) := by
  obtain ⟨ha,hn,hb,hm⟩ := Reception.sources c
  have he : ¬ Holds Reception.received O (extra (.atom c)) :=
    fun h => h.elim hn hb
  exact ⟨(existential_iff Reception.generated.1 Reception.generated.2.1).mpr Reception.generated,
    (Reports.adequacy ..).mp Inbox.jointTree.reports _ Reception.generated O
      (Reception.premises_received O),Reception.received_both c,
    Value.ext (iff_true_intro ha) (iff_false_intro hn),
    Value.ext (iff_false_intro hb) (iff_true_intro hm),
    he,fun h => he (additional_sign Reception.generated.1 O _ h)⟩

theorem reception_alone :
    SoundIn Reports.Derives Reception.received ∧
    ¬ SoundIn Inbox.Derives Reception.received ∧
    ¬ Reports.Derives premises (extra (.atom .np)) ∧
    ¬ Reports.Derives premises (absence (.atom .np)) := by
  have h := (actual_reports .np empty).2.2.2.2.2
  have hs : SoundIn Reports.Derives Reception.received :=
    fun _ _ d => (Reports.adequacy ..).mp d _ Reception.generated
  exact ⟨hs,fun hg => h.1 (hg (extra_inbox _) empty (models_nil _ _)),
    fun d => h.1 (hs d empty (Reception.premises_received empty)),
    fun d => h.2 (hs d empty (Reception.premises_received empty))⟩

end Audit.Reduction.Sources
