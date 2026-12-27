import Audit.Arbitrary.Refinement.ModalJoint
import Audit.Arbitrary.JointPatterns

/-!
# Forgetting individual certification choices

The projections below identify the images of the refined classifications
with the earlier lists of joint profiles. Membership is proved in both
directions using a witness for the same consequence relation.
-/
namespace Audit.Arbitrary.Refinement
open Modal Existence Patterns JointPatterns

universe u

def coarseStatus (b : Code) (s : Scenario) : Status :=
  if b.on s then (if cleanBit b s then .certified else .weak) else .absent

def coarse (b : Code) : Pattern :=
  ⟨coarseStatus b .neither,coarseStatus b .npOnly,coarseStatus b .both⟩

theorem coarse_get (b : Code) (s : Scenario) : (coarse b).get s = coarseStatus b s := by
  cases s <;> rfl

theorem coarse_live (b : Code) (s : Scenario) : (coarse b).W s ↔ b.decode.live s := by
  rw [Pattern.W,coarse_get,coarseStatus]
  change _ ↔ b.on s
  cases b.on s <;> cases cleanBit b s <;> decide

theorem coarse_clean (b : Code) (s : Scenario) :
    (coarse b).C s ↔ b.decode.live s ∧ Clean b.decode s := by
  rw [Pattern.C,coarse_get,coarseStatus,← clean_spec]
  change _ ↔ b.on s ∧ cleanBit b s
  cases b.on s <;> cases cleanBit b s <;> decide

variable {L : Type u} {S : Language L} {b : Code} {p : Profile}

theorem coarse_spectra (h : plan S = b.decode) :
    HasSpectra S (coarse b).W (coarse b).C := by
  constructor
  · intro s
    rw [coarse_live,← h]
    exact Iff.rfl
  · intro s
    rw [coarse_clean,clean_iff,h]

theorem coarse_unique (h : plan S = b.decode) (k : HasSpectra S p.readings.W p.readings.C) :
    coarse b = p.readings := by
  have j := coarse_spectra h
  exact pattern_ext (funext fun s => propext ((j.1 s).symm.trans (k.1 s)))
    (funext fun s => propext ((j.2 s).symm.trans (k.2 s)))

theorem forget_plain (p : Profile) :
    p ∈ JointPatterns.arbitrary ↔
      ∃ b ∈ plainJoint p.positive p.negative, coarse b = p.readings := by
  rw [JointPatterns.arbitrary_spec.{0}]
  constructor
  · rintro ⟨L,S,hn,hs,ho⟩
    have e := (decode_encode (normal S)).symm
    exact ⟨_,(plain_joint.{0} _ _ _).mpr ⟨L,S,hn,e,ho⟩,coarse_unique e hs⟩
  · rintro ⟨b,hb,he⟩
    obtain ⟨L,S,hn,e,ho⟩ := (plain_joint.{0} _ _ _).mp hb
    exact ⟨L,S,hn,he ▸ coarse_spectra e,ho⟩

theorem forget_letters (p : Profile) :
    p ∈ JointPatterns.reindex ↔
      ∃ b ∈ atomicJoint p.positive p.negative, coarse b = p.readings := by
  rw [JointPatterns.reindex_spec.{0}]
  constructor
  · rintro ⟨L,S,hn,hr,hs,ho⟩
    have e := (decode_encode (normal S)).symm
    exact ⟨_,(atomic_joint.{0} _ _ _).mpr ⟨L,S,hn,hr,e,ho⟩,coarse_unique e hs⟩
  · rintro ⟨b,hb,he⟩
    obtain ⟨L,S,hn,hr,e,ho⟩ := (atomic_joint.{0} _ _ _).mp hb
    exact ⟨L,S,hn,hr,he ▸ coarse_spectra e,ho⟩

theorem forget_modal (p : Profile) :
    p ∈ JointPatterns.modal ↔
      ∃ b ∈ modalJoint p.positive p.negative, coarse b = p.readings := by
  rw [JointPatterns.modal_spec.{0}]
  constructor
  · rintro ⟨R,hs,hm,he,ho⟩
    have e := (decode_encode (normal (instanceOf.{0} R))).symm
    exact ⟨_,(modal_joint.{0} _ _ _).mpr ⟨R,hs,hm,e,ho⟩,coarse_unique e he⟩
  · rintro ⟨b,hb,he⟩
    obtain ⟨R,hs,hm,e,ho⟩ := (modal_joint.{0} _ _ _).mp hb
    exact ⟨R,hs,hm,he ▸ coarse_spectra e,ho⟩

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
/-- The two profiles lost to regularity are invisible at the old resolution. -/
theorem regular_preimages :
    JointPatterns.reindex.all (fun p =>
      (regularJoint p.positive p.negative).any fun b => coarse b == p.readings) := by
  decide +kernel

theorem forget_regular (p : Profile) :
    p ∈ JointPatterns.reindex ↔
      ∃ b ∈ regularJoint p.positive p.negative, coarse b = p.readings := by
  constructor
  · intro h
    obtain ⟨b,hb,he⟩ := List.any_eq_true.mp (List.all_eq_true.mp regular_preimages p h)
    exact ⟨b,hb,beq_iff_eq.mp he⟩
  · rintro ⟨b,hb,he⟩
    exact (forget_letters p).mpr ⟨b,(List.mem_filter.mp hb).1,he⟩

end Audit.Arbitrary.Refinement
