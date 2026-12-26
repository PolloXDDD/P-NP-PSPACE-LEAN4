import Audit.Modal.Reports
import Audit.Positive

/-!
Aplicación de la semántica de informes a los oráculos genuinos. El punto
distinguido almacena lo comunicado por cualquier mundo. Esto permite examinar
la lectura de la «superposición» del artículo sin identificar A y B.
-/
namespace Audit.Reception
open Machine QBF Argument Modal Article Results Separation Existence

noncomputable def received := Reports.summary concrete

theorem generated : Reports.generated received :=
  ⟨concrete_universal,OracleWorlds.distinct,concrete.val,rfl⟩

theorem keeps_sources (c : Comparison) :
    received.val A c = concrete.val A c ∧ received.val B c = concrete.val B c :=
  ⟨Reports.other (M := concrete) A_nonempty c,Reports.other (M := concrete) B_nonempty c⟩

theorem received_both (c : Comparison) : received.val empty c = .both := by
  have he : received.val empty c =
      Value.mk (∃ U, comparisonAt U c) (∃ U, ¬ comparisonAt U c) :=
    Reports.at_summary concrete_universal c
  rw [he]
  exact (Value.both_iff _).mpr ⟨⟨A,positive_A c⟩,⟨B,negative_B c⟩⟩

theorem sources (c : Comparison) :
    (received.val A c).pos ∧ ¬ (received.val A c).neg ∧
    ¬ (received.val B c).pos ∧ (received.val B c).neg := by
  rw [(keeps_sources c).1,(keeps_sources c).2]
  exact ⟨positive_A c,fun h => h (positive_A c),negative_B c,negative_B c⟩

theorem premises_received (w : Oracle) : Models received w premises :=
  (models_cons ..).mpr ⟨(sources .space).1,(models_cons ..).mpr
    ⟨(sources .np).1,(models_cons ..).mpr ⟨(sources .np).2.2.2,models_nil _ _⟩⟩⟩

theorem article_received : DerivesArticle Reports.consequence := by
  apply (steps_iff (Reports.is_system .np)).mpr
  intro c U M h w hm
  exact (Reports.upwards h (M.name .A) (.atom c)).1 (choose_equality c M w hm)

theorem objection_received : Reports.consequence premises (separation .ordinary .np) := by
  intro U M h w hm
  exact (Reports.upwards h (M.name .B) (.atom .np)).2 (hm _ (.tail _ (.tail _ (.head _))))

theorem neither_source_replaced :
    ¬ Connects Reports.consequence .A .B ∧ ¬ Connects Reports.consequence .B .A ∧
    ¬ Connects Reports.consequence .ordinary .A ∧ ¬ Connects Reports.consequence .ordinary .B := by
  have test (i j : World) (p : Statement) (hi : Holds received (oracle i) p)
      (hj : ¬ Holds received (oracle j) p) : ¬ Connects Reports.consequence i j :=
    fun h => hj (h p received generated empty ((models_cons ..).mpr ⟨hi,models_nil _ _⟩))
  have k := sources .np
  have b := (Value.both_iff _).mp (received_both .np)
  exact ⟨test .A .B (.atom .np) k.1 k.2.2.1,
    test .B .A (.neg (.atom .np)) k.2.2.2 k.2.1,
    test .ordinary .A (.neg (.atom .np)) b.2 k.2.1,
    test .ordinary .B (.atom .np) b.1 k.2.2.1⟩

/-- La misma regla que deja seleccionar la igualdad también transporta la
objeción. Una interpretación bivalente correcta no puede validar ambas. -/
theorem no_faithfulness : ¬ Faithful Reports.consequence := by
  intro h
  exact (h objection_received empty (all_premises _)) (sound_derivation h article_received).1

theorem positive_price : Positive.Reflects received ↔ ordinaryConclusion := by
  constructor
  · exact Positive.positive_necessity (R := Reports.consequence) article_received
      (fun _ _ hd => hd received generated) (premises_received empty)
  · intro h i c hp
    cases i with
    | A => exact positive_A c
    | B => exact ((sources c).2.2.1 hp).elim
    | ordinary =>
      cases c
      · exact h.1
      · exact h.2

/-- Testigo de existencia con tres nombres separados, posibilidad no trivial
y fuentes que conservan sus respuestas opuestas sin intercambiarse. -/
theorem directed_witness :
    ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ DerivesArticle R ∧
      R premises (separation .ordinary .np) ∧ ¬ Connects R .A .B ∧ ¬ Connects R .B .A ∧
      SoundIn R received ∧ ¬ Faithful R :=
  ⟨Reports.consequence,Reports.is_system .np,Reports.genuinely_modal .np,article_received,
    objection_received,neither_source_replaced.1,neither_source_replaced.2.1,
    fun _ _ hd => hd received generated,no_faithfulness⟩

end Audit.Reception
