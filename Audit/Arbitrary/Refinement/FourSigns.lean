import Audit.Arbitrary.Refinement.NamedTriviality

/-!
# Refining the joint modal profiles by all four signed answers at zero

The flags are external truth values of derivability queries. An objection
is an object-language negation. Its absence is a different predicate.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Outputs

universe u
variable {R : Logic} {x : Plan} {P Q H J : Prop}

def Inactive (x : Plan) : Prop := ∀ s, ¬ x.live s

theorem inactive_eq (hx : x.Normal) (he : Inactive x) {y : Plan}
    (hy : y.Normal) (hf : Inactive y) : x = y :=
  plan_ext hx hy fun _ =>
    iff_of_false (fun k => he _ k.1) (fun k => hf _ k.1)

theorem inactive_of_source (h : R premises (equality .B .np)) :
    Inactive (plan (instanceOf.{u} R)) :=
  fun _ k => no_false_source k h

/-- Record the two positive answers separately as in the manuscript. -/
def FourSigns (x : Plan) (P Q H J : Prop) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ plan (instanceOf.{u} R) = x ∧
    (R premises (equality .ordinary .np) ↔ P) ∧
    (R premises (equality .ordinary .space) ↔ Q) ∧
    (R premises (separation .ordinary .np) ↔ H) ∧
    (R premises (separation .ordinary .space) ↔ J)

def Extra (x : Plan) (P H J : Prop) : Prop := J → P ∧ H ∧ Inactive x

theorem extra_of_second (hs : System R) (he : plan (instanceOf.{u} R) = x)
    (hp : R premises goal ↔ P) (hh : R premises (separation .ordinary .np) ↔ H)
    (hj : R premises (separation .ordinary .space)) : P ∧ H ∧ Inactive x := by
  obtain ⟨p,h,b⟩ := second_objection_forces hs hj
  exact ⟨hp.mp p,hh.mp h,he ▸ inactive_of_source b⟩

theorem both_empty (hx : x.Normal) (he : Inactive x)
    (hp : P) (hq : Q) (hh : H) : FourSigns.{u} x P Q H J := by
  by_cases hj : J
  · obtain ⟨hs,hm⟩ := island_system
    obtain ⟨g,h,b⟩ := second_objection_forces hs island_second
    exact ⟨_,hs,hm,inactive_eq (normal _) (inactive_of_source @b) hx he,
      iff_of_true ((each_iff_goal hs .np).mpr g) hp,
      iff_of_true ((each_iff_goal hs .space).mpr g) hq,iff_of_true h hh,
      iff_of_true island_second hj⟩
  · obtain ⟨hs,hm,g,h,b,j⟩ := agreement_answers
    exact ⟨_,hs,hm,inactive_eq (normal _) (inactive_of_source @b) hx he,
      iff_of_true ((each_iff_goal hs .np).mpr g) hp,
      iff_of_true ((each_iff_goal hs .space).mpr g) hq,iff_of_true h hh,iff_of_false j hj⟩

theorem four_signs_iff (x : Plan) (P Q H J : Prop) :
    FourSigns.{u} x P Q H J ↔ (P ↔ Q) ∧ ModalExact.{u} x P H ∧ Extra x P H J := by
  constructor
  · rintro ⟨R,hs,hm,he,hp,hq,hh,hj⟩
    have g := (each_iff_goal hs .np).symm.trans hp
    exact ⟨g.symm.trans ((each_iff_goal hs .space).symm.trans hq),⟨R,hs,hm,he,g,hh⟩,
      fun j => extra_of_second hs he g hh (hj.mpr j)⟩
  · rintro ⟨e,⟨R,hs,hm,he,hp,hh⟩,h⟩
    by_cases k : P ∧ H ∧ Inactive x
    · exact both_empty (he ▸ normal _) k.2.2 k.1 (e.mp k.1) k.2.1
    · exact ⟨R,hs,hm,he,(each_iff_goal hs .np).trans hp,
        (each_iff_goal hs .space).trans (hp.trans e),hh,
        iff_of_false (fun hj => k (extra_of_second hs he hp hh hj)) (fun j => k (h j))⟩

def emptyCode : Code := ⟨none,none,none⟩

theorem empty_iff (b : Code) : Inactive b.decode ↔ b = emptyCode := by
  have h : Inactive emptyCode.decode := by
    intro s
    cases s <;> exact Bool.false_ne_true
  refine ⟨fun k => code_ext ?_,fun e => e ▸ h⟩
  rw [inactive_eq b.normal k emptyCode.normal h]
  exact fun _ => Iff.rfl

/-- The four possible (P,H) pairs when J is false, then the only possible
pair when J is true. The first two positive tests have identical answers. -/
def signedCodes (p q h j : Bool) : List Code :=
  if p == q then
    if j then
      if p && h then [emptyCode] else []
    else modalJoint p h
  else []

theorem signed_spec (b : Code) (p q h j : Bool) :
    b ∈ signedCodes p q h j ↔ FourSigns.{u} b.decode p q h j := by
  rw [four_signs_iff,signedCodes,Extra,empty_iff]
  have he : ModalExact.{u} emptyCode.decode True True := by
    obtain ⟨hs,hm,g,k,hb,_⟩ := agreement_answers
    exact ⟨_,hs,hm,inactive_eq (normal _) (inactive_of_source @hb)
      emptyCode.normal ((empty_iff _).mpr rfl),iff_true_intro g,iff_true_intro k⟩
  have hm := (modal_joint.{u} true true emptyCode).mpr (by simpa using he)
  rw [← modal_joint.{u} p h b]
  cases p <;> cases q <;> cases h <;> cases j <;> simp
  exact fun e => e ▸ hm

theorem signed_unique (p q h j : Bool) : (signedCodes p q h j).Nodup := by
  unfold signedCodes
  split
  · split
    · split <;> simp
    · exact modal_unique _ _
  · exact .nil

def signBreakdown (j : Bool) : List Nat :=
  breakdown (fun p h => signedCodes p p h j)

theorem signed_count : (signBreakdown false).sum + (signBreakdown true).sum = 36 := by
  have he : signBreakdown false = breakdown modalJoint := rfl
  rw [he,modal_by_output]
  decide

end Audit.Arbitrary.Refinement
