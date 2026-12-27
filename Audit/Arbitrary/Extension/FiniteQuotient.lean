import Audit.Arbitrary.Extension.NormalForms

/-!
# The sharp finite bound on the observable quotient

Every structural system identifies at least the terms with identical
support functions. Base entailment identifies precisely these terms.
The same finite domain maps onto every canonical observable quotient.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence

universe u v
variable {L : Type u} {S : Language L} {C : Collection} {D : Rules}
  {p q : Term} {R : Logic}

theorem same_support : signature p = signature q ↔ support p = support q :=
  ⟨congrArg Subtype.val,fun e => Subtype.ext e⟩

theorem signature_inside (h : signature p = signature q)
    {f : Term → Term} (i : Position f) : signature (f p) = signature (f q) := by
  have k := one_table.mp (same_support.mp h)
  apply same_support.mpr
  apply one_table.mpr
  intro w
  induction i with
  | hole => exact k w
  | neg _ ih => exact congrArg Value.flip ih
  | left _ _ ih | right _ _ ih => simp only [read,ih]

theorem valid_exchange : Interchange valid p q ↔ signature p = signature q := by
  constructor
  · intro h
    obtain ⟨a,b⟩ := h id .hole
    apply same_support.mpr
    funext X
    apply propext
    exact ⟨fun e => (table_valid _ _).mp a X (by simpa using e),
      fun e => (table_valid _ _).mp b X (by simpa using e)⟩
  · intro h f i
    have e := same_support.mp (signature_inside h i)
    rw [table_valid,table_valid]
    exact ⟨fun _ k => e ▸ k (f p) (.head _),fun _ k => e.symm ▸ k (f q) (.head _)⟩

theorem extends_alias (hd : D = consequence C) (hb : ExtendsBase D)
    (e : signature p = signature q) : Alias C D p q := by
  apply (consequence_alias hd).mpr
  intro f hf
  have k := valid_exchange.mpr e f hf
  exact ⟨hb _ _ k.1,hb _ _ k.2⟩

noncomputable def fromTable (C : Collection) (D : Rules) (a : TableSpace) : Carrier C D :=
  image C D (representative a)

theorem image_signature (hd : D = consequence C) (hb : ExtendsBase D) (p : Term) :
    fromTable C D (signature p) = image C D p :=
  same_image.mpr (extends_alias hd hb (representative_spec _))

theorem table_onto (hd : D = consequence C) (hb : ExtendsBase D) :
    Onto (fromTable C D) := by
  intro z
  obtain ⟨a,rfl⟩ := Quotient.exists_rep z
  exact ⟨_,image_signature hd hb a⟩

theorem quotient_finite (hd : D = consequence C) (hb : ExtendsBase D) :
    Listed (Carrier C D) :=
  table_space_finite.image _ (table_onto hd hb)

theorem modal_quotient (hs : System R) :
    let S := instanceOf.{u} R
    let U := factor (views S) (direct S)
    Listed (Carrier (views S) (direct S)) ∧ Covered U ∧
    direct U = direct S ∧ views U = views S ∧
    (∀ T K, Admits U T K ↔ Admits S T K) ∧
    Onto (fromTable (views S) (direct S)) := by
  have h := instance_regular.{u} hs
  have e := factor_views (regular_generated h)
  have k := (necessary.{u} hs).base
  exact ⟨quotient_finite (regular_direct h) k,factor_covered _ _,factor_direct _ _,e,
    views_policies e,table_onto (regular_direct h) k⟩

theorem base_direct : direct (instanceOf.{u} Entails) = valid := by
  funext Γ a
  exact propext ((direct_formula _ _ _).trans (valid_iff _ _).symm)

theorem base_system : System (Entails (α := Comparison)) :=
  entailment_system .np .space (by decide)

theorem base_alias :
    Alias (views (instanceOf.{u} Entails)) (direct (instanceOf.{u} Entails)) p q ↔
    signature p = signature q := by
  rw [regular_alias (instance_regular base_system),base_direct,valid_exchange]

theorem base_sharp :
    let S := instanceOf.{u} Entails
    let f := fromTable (views S) (direct S)
    Onto f ∧ ∀ a b, f a = f b → a = b := by
  refine ⟨(modal_quotient.{u} base_system).2.2.2.2.2,?_⟩
  intro a b e
  have k := base_alias.mp (same_image.mp e)
  rwa [representative_spec,representative_spec] at k

/-- Any realization of the base direct answers requires at least one
distinct internal formula for each proper monotone support table. The
language may have other hidden formulas and need not be regular. -/
theorem base_lower (h : direct S = valid) :
    ∀ a b, interpret S (representative a) = interpret S (representative b) → a = b := by
  intro a b e
  have k := kernel_alias (S := S) (p := representative a) (q := representative b) e
  rw [h] at k
  have m : Interchange valid (representative a) (representative b) := by
    intro f i
    have u (d : Term) : valid [d] d := fun _ hg => hg _ (.head _)
    exact ⟨((k f i).2.1 _).mp (u _),((k f i).2.1 _).mpr (u _)⟩
  have z := valid_exchange.mp m
  rwa [representative_spec,representative_spec] at z

end Audit.Arbitrary.Extension
