import Audit.Reduction.Denial
import Audit.Reception

/-!
Segundo ensayo con la misma negación interna de la barrera. Esta vez
todos los informes se reciben en 0. La modalidad sigue distinguiendo
posibilidad de actualidad y no se identifica la fuente B con la fuente A.
-/
namespace Audit.Reduction.Inbox
open Modal Argument Barrier Article Machine

variable {W α : Type} {M : Model W α}

theorem common_sign (hu : Universal M.toFrame) :
    (∀ w p, Holds M w (absence p)) ↔
      ∀ a, (∀ v, (M.val v a).neg) ∨ (∀ u, (M.val u a).pos) := by
  constructor
  · exact fun h a => (absence_iff hu (M.name .ordinary) (.atom a)).mp (h _ _)
  intro h w p
  apply (absence_iff hu w p).mpr
  induction p with
  | atom a => exact h a
  | neg p ih => exact ih.symm
  | conj p q ih ik =>
    rcases ih with hn|hp
    · exact Or.inl fun v => Or.inl (hn v)
    · rcases ik with hm|hq
      · exact Or.inl fun v => Or.inr (hm v)
      · exact Or.inr fun v => ⟨hp v,hq v⟩
  | disj p q ih ik =>
    rcases ih with hn|hp
    · rcases ik with hm|hq
      · exact Or.inl fun v => ⟨hn v,hm v⟩
      · exact Or.inr fun v => Or.inr (hq v)
    · exact Or.inr fun v => Or.inl (hp v)
  | box p ih =>
    rcases ih with hn|hp
    · exact Or.inl fun v => ⟨v,hu v v,hn v⟩
    · exact Or.inr fun _ v _ => hp v
  | dia p ih =>
    rcases ih with hn|hp
    · exact Or.inl fun _ v _ => hn v
    · exact Or.inr fun v => ⟨v,hu v v,hp v⟩
  | atW i p ih =>
    rcases ih with hn|hp
    · exact Or.inl fun _ => hn _
    · exact Or.inr fun _ => hp _

def models : Family α := fun N => Reports.generated N ∧ ∀ w p, Holds N w (absence p)
def consequence : Relation α := Consequence models

theorem stable : Stable (models (α := α)) := by
  intro V N h σ
  refine ⟨Reports.stable N h.1 σ,fun w p => ?_⟩
  unfold Holds
  rw [← eval_subst]
  exact h.2 w (p.subst σ)

def exampleFrame : Model World Comparison :=
  ⟨triangle,fun w c => match c with
    | .np => match w with | .B => .no | _ => .both
    | .space => .yes⟩

theorem example_models : models exampleFrame := by
  have hu : Universal exampleFrame.toFrame := triangle_universal
  constructor
  · apply (Reports.generated_iff hu (fun _ _ h => h)).mpr
    intro w a
    cases a
    · exact ⟨fun _ => trivial,fun _ => trivial⟩
    · exact Reports.below_refl .yes
  · apply (common_sign hu).mpr
    intro a
    cases a
    · exact Or.inl fun w => by cases w <;> exact trivial
    · exact Or.inr fun _ => trivial

theorem example_premises (w : World) : Models exampleFrame w premises :=
  (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr
    ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩

theorem system : System (consequence (α := Comparison)) := by
  apply semantic_system stable
  refine ⟨.atom .np,equality .B .np,fun h => ?_⟩
  exact h exampleFrame example_models .ordinary
    ((models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩)

theorem modality : DistinguishesPossibility (consequence (α := Comparison)) := by
  refine ⟨.atom .np,fun h => ?_⟩
  exact h exampleFrame example_models .B
    ((models_cons ..).mpr ⟨⟨.A,trivial,trivial⟩,models_nil _ _⟩)

theorem without_barrier (p : Formula α) : consequence [] (absence p) :=
  fun _ h _ _ => h.2 _ _

theorem receive (i : World) (p : Formula α) :
    consequence [.atW i p] (.atW .ordinary p) :=
  fun N h => Reports.transfer i p N h.1

theorem no_uniform_forward : ¬ consequence [equality .ordinary .np] (equality .B .np) :=
  fun h => h exampleFrame example_models .ordinary ((models_cons ..).mpr ⟨trivial,models_nil _ _⟩)

theorem audit :
    System (consequence (α := Comparison)) ∧ DistinguishesPossibility (consequence (α := Comparison)) ∧
    (∀ p : Statement, consequence [] (absence p)) ∧
    consequence premises (coexist (.atom Comparison.np)) ∧
    consequence premises goal ∧ consequence premises (separation .ordinary .np) ∧
    (¬ consequence premises (equality .B .np)) ∧
    (¬ consequence premises (separation .ordinary .space)) ∧ ¬ SoundIn consequence concrete :=
  ⟨system,modality,without_barrier,fun _ h w hm => forced h.1.1 w hm,
    fun N h => Reception.article_received N h.1,
    fun N h => Reception.objection_received N h.1,
    fun h => h exampleFrame example_models .ordinary (example_premises _),
    fun h => h exampleFrame example_models .ordinary (example_premises _),
    fun h => (actual .np empty).2 (h (without_barrier (.atom Comparison.np)) empty (models_nil _ _))⟩

end Audit.Reduction.Inbox
