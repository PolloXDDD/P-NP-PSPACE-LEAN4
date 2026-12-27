import Audit.Arbitrary.Extension.ModalLift
import Audit.Arbitrary.Observation.Reports

/-!
# Simultaneously preserving sequents and all designation observations

An arbitrary system can fail visible completeness even if every one of
its direct rules is sound. The additional test below is necessary when
both kinds of observations have to be kept.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence

universe u v
variable {L : Type u} {S : Language L} {D : Rules} {C : Collection}

theorem collection_ext {Y : Collection} (hc : Presented C) (hy : Presented Y)
    (e : consequence C = consequence Y) : C = Y := by
  funext X
  apply propext
  constructor
  · intro k
    apply hy
    rw [← e]
    exact satisfies_all k
  · intro k
    apply hc
    rw [e]
    exact satisfies_all k

theorem semantic_cut (C : Collection) (Γ Δ : List Term) (p : Term)
    (f : ∀ q ∈ Δ, consequence C Γ q) (h : consequence C Δ p) :
    consequence C Γ p :=
  fun _ k a => h _ k fun q e => f q e _ k a

def ExtendsBase (D : Rules) : Prop := ∀ Γ p, valid Γ p → D Γ p

def CompleteMatch (C : Collection) (D : Rules) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
    views (instanceOf.{v} R) = C ∧ direct (instanceOf.{v} R) = D

theorem lift_observations (hc : Presented C) (h : Criterion D)
    (e : D = consequence C) : views (instanceOf.{v} (lift D)) = C := by
  apply collection_ext (views_admissible _).1 hc
  rw [← regular_direct (instance_regular (lift_system h)),lift_exact,e]

theorem match_iff (C : Collection) (D : Rules) :
    CompleteMatch.{v} C D ↔ Presented C ∧ D = consequence C ∧ ExtendsBase D ∧ Uniform D := by
  constructor
  · rintro ⟨R,h,_,rfl,rfl⟩
    have k := necessary.{v} h
    exact ⟨(views_admissible _).1,regular_direct (instance_regular h),k.base,k.uniform⟩
  · rintro ⟨hc,rfl,hb,hu⟩
    have k : Criterion (consequence C) := ⟨hb,semantic_cut C,hu⟩
    exact ⟨_,lift_system k,(lifted_modal _).2,lift_observations hc k rfl,lift_exact _⟩

/-- The original system may include arbitrarily many invisible formulas.
Its direct rules need only be complete for visible sequents. -/
theorem unknown_extension_iff (S : Language L) :
    (∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
      views (instanceOf.{v} R) = views S ∧ direct (instanceOf.{v} R) = direct S ∧
      ∀ T K, Admits (instanceOf.{v} R) T K ↔ Admits S T K) ↔
    direct S = consequence (views S) ∧ ExtendsBase (direct S) ∧ Uniform (direct S) := by
  constructor
  · rintro ⟨R,h,m,e,k,_⟩
    exact ((match_iff _ _).mp ⟨R,h,m,e,k⟩).2
  · intro h
    obtain ⟨R,k,m,e,d⟩ := (match_iff.{v} _ _).mpr ⟨(views_admissible S).1,h⟩
    exact ⟨R,k,m,e,d,views_policies e⟩

theorem regular_extension (hr : Regular S) :
    CompleteMatch.{v} (views S) (direct S) ↔
    ExtendsBase (direct S) ∧ Uniform (direct S) :=
  (match_iff _ _).trans ⟨fun k => k.2.2,fun h => ⟨(views_admissible S).1,regular_direct hr,h⟩⟩

/-- Reconstruct any full system on the visible interface using only
the frozen-name and local comparison patterns of the construction. -/
theorem modal_retraction {R : Logic} (hs : System R) :
    let S := instanceOf.{u} R
    let R' := lift (direct S)
    System R' ∧ DistinguishesPossibility R' ∧
      direct (instanceOf.{v} R') = direct S ∧ views (instanceOf.{v} R') = views S ∧
      (∀ T K, Admits (instanceOf.{v} R') T K ↔ Admits S T K) := by
  have h := necessary.{u} hs
  have he := lift_observations.{v} (views_admissible _).1 h (regular_direct (instance_regular hs))
  exact ⟨lift_system h,(lifted_modal _).2,lift_exact _,he,views_policies he⟩

/-- In the report case there is an explicit visible counterexample to
explosion, independent of the auxiliary modal component. -/
theorem reports_survive {T K : Table} (ht : Opposed T) (hr : Admits S T K)
    (h : Pair (direct S)) (hc : Criterion (direct S)) :
    let R := lift (direct S)
    System R ∧ DistinguishesPossibility R ∧ R premises goal ∧
    R premises (separation .ordinary .np) ∧ ¬ R premises (equality .B .np) ∧
    ¬ R [equality .ordinary .np,separation .ordinary .np] (equality .B .np) := by
  have he := lift_exact.{0} (direct S)
  have ho := disputed_separation ht hr (pair_sound h (direct_sound _))
  obtain ⟨k,b⟩ := ho.excludes (direct_sound S)
  rw [← he] at h k b
  exact ⟨lift_system hc,(lifted_modal _).2,h.1,h.2,k,b⟩

end Audit.Arbitrary.Extension
