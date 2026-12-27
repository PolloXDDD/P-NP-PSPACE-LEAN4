import Audit.Arbitrary.Catalog
import Audit.Arbitrary.Realization

/-!
# Enumerating reading spectra with two exact derivability answers

The flags count derivations from the three article premises. They are
independent coordinates of a candidate profile. Existence of a single
witness system is equivalent to passing the corresponding filter.
-/
namespace Audit.Arbitrary.JointPatterns
open Patterns Outputs

universe u

structure Profile where
  readings : Pattern
  positive : Bool
  negative : Bool
  deriving DecidableEq, Repr

def profiles : List Profile :=
  patterns.flatMap fun p => [⟨p,false,false⟩,⟨p,true,false⟩,⟨p,false,true⟩,⟨p,true,true⟩]

theorem all_profiles (x : Profile) : x ∈ profiles := by
  rcases x with ⟨p,g,h⟩
  refine List.mem_flatMap.mpr ⟨p,complete p,?_⟩
  cases g <;> cases h <;> simp

theorem profile_complete {W C : Spectrum} (h : Nested W C) (P N : Prop) :
    ∃ x : Profile, x.readings.W = W ∧ x.readings.C = C ∧
      (x.positive ↔ P) ∧ (x.negative ↔ N) := by
  classical
  obtain ⟨p,hw,hc⟩ := pattern_complete h
  exact ⟨⟨p,decide P,decide N⟩,hw,hc,decide_eq_true_iff,decide_eq_true_iff⟩

theorem profile_ext {x y : Profile} (hw : x.readings.W = y.readings.W)
    (hc : x.readings.C = y.readings.C)
    (hp : x.positive ↔ y.positive) (hn : x.negative ↔ y.negative) : x = y := by
  have he := pattern_ext hw hc
  have eg := Bool.coe_iff_coe.mp hp
  have eh := Bool.coe_iff_coe.mp hn
  cases x
  cases y
  exact Profile.mk.injEq _ _ _ _ _ _ |>.mpr ⟨he,eg,eh⟩

def limitsCheck (x : Profile) : Bool :=
  decide ((x.positive → x.readings.lower = .absent ∧ x.readings.middle = .absent) ∧
    (x.negative → x.readings.middle ≠ .certified ∧ x.readings.upper ≠ .certified))

def atomicTest (x : Profile) : Bool := atomicCheck x.readings && limitsCheck x

def modalTest (x : Profile) : Bool :=
  structuralCheck x.readings && (limitsCheck x && decide
    ((x.negative → ¬ x.positive → x.readings.lower ≠ .absent) ∧
      (x.positive → ¬ x.negative → x.readings.upper ≠ .absent → x.readings.upper = .certified)))

def arbitrary : List Profile := profiles.filter limitsCheck
def reindex : List Profile := profiles.filter atomicTest
def modal : List Profile := profiles.filter modalTest

theorem limits_spec (x : Profile) :
    limitsCheck x ↔ Limits x.readings.W x.readings.C x.positive x.negative := by
  rw [limitsCheck,decide_eq_true_eq]
  constructor
  · rintro ⟨hp,hn⟩
    constructor
    · intro h s k
      cases s
      · exact (k (hp h).1).elim
      · exact (k (hp h).2).elim
      · rfl
    · intro h s k
      cases s
      · rfl
      · exact ((hn h).1 k).elim
      · exact ((hn h).2 k).elim
  · rintro ⟨hp,hn⟩
    exact ⟨fun h => ⟨(Classical.byContradiction fun k => by cases hp h .neither k),
        Classical.byContradiction fun k => by cases hp h .npOnly k⟩,
      fun h => ⟨(fun k => by cases hn h .npOnly k),fun k => by cases hn h .both k⟩⟩

theorem arbitrary_spec (x : Profile) :
    x ∈ arbitrary ↔ ArbitraryFits.{u} x.readings.W x.readings.C x.positive x.negative := by
  rw [exact_arbitrary_iff,and_iff_right (nested _),arbitrary,List.mem_filter,
    and_iff_right (all_profiles x),limits_spec]

theorem reindex_spec (x : Profile) :
    x ∈ reindex ↔ AtomicFits.{u} x.readings.W x.readings.C x.positive x.negative := by
  rw [exact_atomic_iff,← atomic_spec,atomic,List.mem_filter,and_iff_right (complete _),
    reindex,List.mem_filter,and_iff_right (all_profiles x),atomicTest,Bool.and_eq_true,
    limits_spec]

theorem modal_spec (x : Profile) :
    x ∈ modal ↔ ModalFits.{u} x.readings.W x.readings.C x.positive x.negative := by
  rw [exact_modal_iff,Constraints,← structural_spec,structural,List.mem_filter,
    and_iff_right (complete _),modal,List.mem_filter,and_iff_right (all_profiles x),
    modalTest,Bool.and_eq_true,Bool.and_eq_true,limits_spec,decide_eq_true_eq]
  rfl

def breakdown (xs : List Profile) : List Nat :=
  let count := fun g h => (xs.filter fun x => x.positive == g && x.negative == h).length
  [count false false,count true false,count false true,count true true]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1500000 in
theorem enumeration : profiles.Nodup ∧ profiles.length = 108 := by decide

theorem distinct : arbitrary.Nodup ∧ reindex.Nodup ∧ modal.Nodup :=
  ⟨List.Nodup.sublist List.filter_sublist enumeration.1,
   List.Nodup.sublist List.filter_sublist enumeration.1,
   List.Nodup.sublist List.filter_sublist enumeration.1⟩

set_option maxRecDepth 4096 in
theorem counts :
    arbitrary.length = 44 ∧ reindex.length = 27 ∧ modal.length = 22 := by decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1500000 in
/-- In order, neither output, only the conjunction, only the objection, both. -/
theorem by_output :
    breakdown arbitrary = [27,3,12,2] ∧ breakdown reindex = [14,3,8,2] ∧
      breakdown modal = [13,2,5,2] := by decide

end Audit.Arbitrary.JointPatterns
