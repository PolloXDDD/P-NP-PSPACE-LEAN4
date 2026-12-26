import Audit.Existence

/-!
La justificación del paso a la afirmación matemática solo necesita que una
igualdad con soporte positivo sea correcta. Se deja libre el soporte negativo.
Se permite incluso que haya contradicciones en la interpretación testigo.
-/
namespace Audit.Positive
open Machine QBF Argument Modal Article Results Separation Existence

/-- El criterio solo controla los dos átomos en los puntos nombrados.
No incluye una afirmación de existencia de soporte positivo. -/
def Reflects {W : Type} (M : Model W Comparison) : Prop :=
  ∀ i c, Holds M (M.name i) (.atom c) → comparisonAt (oracle i) c

def PositiveWitness : Prop :=
  ∃ (R : Logic) (M : Model Oracle Comparison),
    Paraconsistent R ∧ DerivesArticle R ∧ SoundIn R M ∧
    (∀ w, Models M w premises) ∧ Reflects M

def GlutWitness : Prop :=
  ∃ (R : Logic) (M : Model Oracle Comparison),
    System R ∧ DistinguishesPossibility R ∧ DerivesArticle R ∧
    M.toFrame = concrete.toFrame ∧ SoundIn R M ∧ (∀ w, Models M w premises) ∧
    (∀ O c, Holds M O (.atom c) ↔ comparisonAt O c) ∧
    (∀ c, Holds M A (.atom c) ∧ Holds M A (.neg (.atom c)))

/-- Se acepta cualquier tipo de puntos, sin hipótesis de bivalencia o de
completitud. Basta una interpretación en la que las premisas estén designadas. -/
theorem positive_necessity {W : Type} {M : Model W Comparison} {w : W} {R : Logic}
    (hd : DerivesArticle R) (hs : SoundIn R M) (hm : Models M w premises) (hr : Reflects M) :
    ordinaryConclusion := by
  obtain ⟨p,q⟩ := (holds_conj ..).mp (hs hd w hm)
  exact ⟨hr .ordinary .np p,hr .ordinary .space q⟩

/-- Los dos soportes son independientes. Se aceptan todas las objeciones.
Añadir objeciones no certifica ninguna igualdad nueva. -/
noncomputable def contested : Model Oracle Comparison :=
  ⟨concrete.toFrame,fun O c => ⟨comparisonAt O c,True⟩⟩

theorem contested_premises (w : Oracle) : Models contested w premises :=
  (models_cons ..).mpr ⟨positive_A .space,(models_cons ..).mpr
    ⟨positive_A .np,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩

theorem contested_both (c : Comparison) :
    Holds contested A (.atom c) ∧ Holds contested A (.neg (.atom c)) :=
  ⟨positive_A c,trivial⟩

theorem contested_reflects : Reflects contested := fun _ _ h => h

theorem glut_to_positive : GlutWitness → PositiveWitness := by
  rintro ⟨R,M,hs,_,hd,hF,hc,hm,he,_⟩
  refine ⟨R,M,hs.nonexplosive,hd,hc,hm,?_⟩
  intro i c h
  have e : M.name i = oracle i := congrArg (fun F => F.name i) hF
  rw [e] at h
  exact (he _ _).mp h

theorem glut_iff : GlutWitness ↔ ordinaryConclusion := by
  constructor
  · intro h
    obtain ⟨_,_,_,hd,hs,hm,hr⟩ := glut_to_positive h
    exact positive_necessity hd hs (hm empty) hr
  · intro h
    have hp := (faithful_pool_iff Pool.left).mp (left_iff.mpr h)
    have hg : Pool.generated Pool.left contested := by
      apply (Pool.generated_iff (M := contested) concrete_universal OracleWorlds.distinct).mpr
      exact fun i j e c => Value.ext (hp i j e c) Iff.rfl
    exact ⟨Pool.consequence Pool.left,contested,Pool.is_system _ .np,Pool.genuinely_modal _ .np,
      combined_derivation rfl,rfl,fun _ _ k => k contested hg,contested_premises,
      fun _ _ => Iff.rfl,contested_both⟩

theorem positive_iff : PositiveWitness ↔ ordinaryConclusion := by
  constructor
  · rintro ⟨_,_,_,hd,hs,hm,hr⟩
    exact positive_necessity hd hs (hm empty) hr
  · exact fun h => glut_to_positive (glut_iff.mpr h)

/-- El agregado de todos los informes falla incluso este criterio unilateral. -/
theorem combined_fails_positive : ¬ Reflects OracleWorlds.combined :=
  fun h => B_separates (h .B .np
    ((Value.both_iff _).mp (OracleWorlds.combined_both .B .np)).1)

end Audit.Positive
