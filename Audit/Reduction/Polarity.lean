import Audit.Reduction.Quantifiers
import Audit.Modal.Reports

/-!
Lectura del cuantificador mediante □ con accesibilidad universal.
El primer esquema conserva la designación. El segundo conserva el par
de soportes. La negación del lenguaje objeto intercambia los signos.
-/
namespace Audit.Reduction
open Modal Argument Article Machine

variable {W α : Type} {M : Model W α}

/-- El bicondicional metalingüístico entre las designaciones en 0 y □. -/
def BoxSupport (M : Model W α) : Prop :=
  ∀ p, Holds M (M.name .ordinary) p ↔ Holds M (M.name .ordinary) (.box p)

/-- Igualdad del valor completo para cada fórmula, incluidas las negaciones. -/
def BoxValue (M : Model W α) : Prop :=
  ∀ p, eval M (M.name .ordinary) p = eval M (M.name .ordinary) (.box p)

/-- Los nombres se mantienen. El valor de cualquier fórmula es invariante. -/
def Homogeneous (M : Model W α) : Prop :=
  ∀ p u v, eval M u p = eval M v p

theorem box_as_all (h : Universal M.toFrame) (w : W) (p : Formula α) :
    Holds M w (.box p) ↔ ∀ v, Holds M v p :=
  ⟨fun hp v => hp v (h w v),fun hp v _ => hp v⟩

theorem dia_as_exists (h : Universal M.toFrame) (w : W) (p : Formula α) :
    Holds M w (.dia p) ↔ ∃ v, Holds M v p :=
  ⟨fun ⟨v,_,hp⟩ => ⟨v,hp⟩,fun ⟨v,hp⟩ => ⟨v,h w v,hp⟩⟩

theorem box_support_iff (h : Universal M.toFrame) :
    BoxSupport M ↔ ∀ a v, Reports.Below (M.val (M.name .ordinary) a) (M.val v a) := by
  constructor
  · intro hb a v
    exact ⟨fun hp => (hb (.atom a)).mp hp v (h _ _),
      fun hn => (hb (.neg (.atom a))).mp hn v (h _ _)⟩
  · intro hb p
    exact ⟨fun hp v _ => (Reports.below_eval h p (fun a => hb a v)).1 hp,
      fun hp => hp _ (h _ _)⟩

theorem homogeneous_iff_atoms (h : Universal M.toFrame) :
    Homogeneous M ↔ ∀ a u v, M.val u a = M.val v a := by
  constructor
  · exact fun H a => H (.atom a)
  · intro H p u v
    have le (x y : W) := Reports.below_eval h (w := x) (v := y) p
      (fun a => by rw [H a x y]; exact Reports.below_refl _)
    exact Value.ext ⟨(le u v).1,(le v u).1⟩ ⟨(le u v).2,(le v u).2⟩

theorem box_value_iff (h : Universal M.toFrame) :
    BoxValue M ↔ Homogeneous M := by
  constructor
  · intro hb
    have eq (p : Formula α) (u : W) :
        Holds M (M.name .ordinary) p ↔ Holds M u p := by
      constructor
      · intro hp
        unfold Holds at hp
        rw [hb p] at hp
        exact hp u (h _ _)
      · intro hp
        have hn : Against M (M.name .ordinary) (.box (.neg p)) := ⟨u,h _ _,hp⟩
        unfold Against at hn
        rw [← hb (.neg p)] at hn
        exact hn
    intro p u v
    exact Value.ext ((eq p u).symm.trans (eq p v))
      ((eq (.neg p) u).symm.trans (eq (.neg p) v))
  · intro he p
    let o := M.name .ordinary
    apply Value.ext
    · exact ⟨fun hp u _ => (he p o u) ▸ hp,fun hp => hp o (h o o)⟩
    · exact ⟨fun hn => ⟨o,h o o,hn⟩,fun ⟨u,_,hn⟩ => (he p u o) ▸ hn⟩

theorem concrete_laws (c : Comparison) :
    ((Holds concrete empty (.atom c) ↔ Holds concrete empty (.box (.atom c))) ↔
      EqualityLaw c) ∧
    ((Holds concrete empty (.neg (.atom c)) ↔ Holds concrete empty (.box (.neg (.atom c)))) ↔
      SeparationLaw c) := by
  rw [box_as_all concrete_universal,box_as_all concrete_universal]
  exact ⟨Iff.rfl,Iff.rfl⟩

/-- Cada átomo en 0 recibe un signo. Los otros dos puntos pueden recibir
ambos. No se usa la ausencia de información para invalidar el paso. -/
def oneSided (b : Bool) : Model World Comparison :=
  ⟨triangle,fun w _ => match w with
    | .ordinary => if b then .yes else .no
    | .A | .B => .both⟩

theorem oneSided_box (b : Bool) : BoxSupport (oneSided b) := by
  apply (box_support_iff (M := oneSided b) triangle_universal).mpr
  intro a v
  cases v
  · exact Reports.below_refl _
  · exact ⟨fun _ => trivial,fun _ => trivial⟩
  · exact ⟨fun _ => trivial,fun _ => trivial⟩

theorem oneSided_premises (b : Bool) (w : World) : Models (oneSided b) w premises :=
  (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr
    ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩

theorem oneSided_total (b : Bool) (w : World) (c : Comparison) :
    Holds (oneSided b) w (.atom c) ∨ Holds (oneSided b) w (.neg (.atom c)) := by
  cases b <;> cases w <;> first | exact Or.inl trivial | exact Or.inr trivial

theorem oneSided_not_full (b : Bool) : ¬ BoxValue (oneSided b) := by
  intro hv
  have he := (box_value_iff (M := oneSided b) triangle_universal).mp hv
    (.atom Comparison.np) .A .ordinary
  cases b
  · exact Eq.mp (congrArg Value.pos he) trivial
  · exact Eq.mp (congrArg Value.neg he) trivial

/-- Incluso si el esquema de designación se cumple para TODAS las
fórmulas, la inferencia desde un signo en un solo mundo puede fallar. -/
theorem object_countermodels (c : Comparison) :
    (∃ M : Model World Comparison, Universal M.toFrame ∧ BoxSupport M ∧
      Models M .ordinary premises ∧ Holds M .ordinary (separation .B c) ∧
      ¬ Holds M .ordinary (separation .ordinary c)) ∧
    (∃ M : Model World Comparison, Universal M.toFrame ∧ BoxSupport M ∧
      Models M .ordinary premises ∧ Holds M .ordinary (equality .A c) ∧
      ¬ Holds M .ordinary (equality .ordinary c)) :=
  ⟨⟨oneSided true,triangle_universal,oneSided_box _,oneSided_premises _ _,trivial,id⟩,
   ⟨oneSided false,triangle_universal,oneSided_box _,oneSided_premises _ _,trivial,id⟩⟩

theorem no_concrete_box_support : ¬ BoxSupport concrete := by
  intro h
  have hp := (concrete_laws .np).1.mp (h (.atom .np))
  have hn := (concrete_laws .np).2.mp (h (.neg (.atom .np)))
  exact incompatible_laws .np ⟨hp,hn⟩

theorem no_concrete_box_value : ¬ BoxValue concrete := by
  intro h
  apply no_concrete_box_support
  intro p
  unfold Holds
  rw [h p]

end Audit.Reduction
