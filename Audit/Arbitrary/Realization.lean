import Audit.Arbitrary.Silence

/-!
# Joint realization under uniform substitution

First impose the requested transports on the components for the reading
spectra. The endpoint tests tell us when the resulting derivations are
exact. Two extra constructions handle empty spectra with a positive
derivation and systems with neither derivation.
-/
namespace Audit.Arbitrary.Outputs
open Modal Argument Existence Reduction.Unknown Requests

universe u

variable {W C : Spectrum} {P N : Prop} {s : Scenario} {K : Table}

def joint (W C : Spectrum) (P N : Prop) : Family Comparison := fun M =>
  Structural.models W C M ∧ Transport.models (routes P N) M

def combined (W C : Spectrum) (P N : Prop) : Logic := Consequence (joint W C P N)

theorem combined_system (W C : Spectrum) (P N : Prop) :
    System (combined W C P N) ∧ DistinguishesPossibility (combined W C P N) := by
  have ht : joint W C P N Pool.test :=
    ⟨.inl (Pool.test_generated _),Pool.four_universal,Pool.four_distinct,fun _ _ _ _ => ⟨id,id⟩⟩
  have hs : Stable (joint W C P N) := by
    intro U M h σ
    exact ⟨Structural.stable _ _ M h.1 σ,Transport.stable _ M h.2 σ⟩
  obtain ⟨hp,hm⟩ := modal_of_test ht
  exact ⟨semantic_system hs hp,hm⟩

theorem combined_demands (W C : Spectrum) (P N : Prop) :
    Demands (instanceOf.{u} (combined W C P N)) P N := by
  constructor
  · intro hp U M h
    exact (uniform_demands P N).1 hp M h.2
  · intro hn U M h
    exact (uniform_demands P N).2 hn M h.2

theorem restrict_reading (h : Admits (instanceOf.{u} (combined W C P N)) s.table K) :
    Admits (instanceOf.{u} (Structural.logic W C)) s.table K := by
  apply separation_iff.mpr
  intro a ha
  obtain ⟨U,M,hm,hg,hn⟩ := separation_iff.mp h a ha
  exact ⟨U,M,hm.1,hg,hn⟩

open Structural in
theorem joint_clean (h : Limits W C P N) (hw : W s) (hc : C s) :
    Admits (instanceOf.{u} (combined W C P N)) s.table strict := by
  have hm : joint W C P N (witness s .yes) := by
    refine ⟨.inr ⟨s,hw,anchored _ _,.inl ⟨hc,clean _⟩⟩,triangle_universal,fun _ _ e => e,?_⟩
    rintro i j (rfl | ⟨rfl,⟨k,rfl⟩ | ⟨k,rfl⟩⟩) c
    · exact ⟨id,id⟩
    · rw [h.1 k _ hw]
      exact ⟨id,id⟩
    · rw [h.2 k _ hc]
      exact ⟨id,id⟩
  obtain ⟨hg,he⟩ := supports (a := .yes) trivial s
  apply point_admits hm hg
  rintro (⟨i,c⟩ | ⟨i,c⟩) k hn
  · exact k ((he i c).mp hn)
  · exact (clean s i c).mp hn ((he i c).mpr k.2)

open Structural in
theorem joint_weak (h : Limits W C P N) (hw : W s) :
    Admits (instanceOf.{u} (combined W C P N)) s.table permissive := by
  by_cases hc : C s
  · exact (greatest_policy.mp (joint_clean h hw hc)).1
  have hm : joint W C P N (witness s .both) := by
    refine ⟨.inr ⟨s,hw,anchored _ _,.inr ⟨hc,dirty _⟩⟩,triangle_universal,fun _ _ e => e,?_⟩
    rintro i j (rfl | ⟨rfl,⟨k,rfl⟩ | ⟨_,rfl⟩⟩) c
    · exact ⟨id,id⟩
    · rw [h.1 k _ hw]
      exact ⟨id,id⟩
    · cases s <;> cases c <;> exact ⟨fun e => e.elim,fun _ => trivial⟩
  obtain ⟨hg,he⟩ := supports (a := .both) trivial s
  apply point_admits hm hg
  rintro (⟨i,c⟩ | ⟨i,c⟩) k hn
  · exact k ((he i c).mp hn)
  · exact k.1.elim

theorem combined_spectra (h : StructuralConditions W C) (hl : Limits W C P N) :
    HasSpectra (instanceOf.{u} (combined W C P N)) W C :=
  ⟨fun s => ⟨fun k => ((Structural.spectra h).1 s).mp (restrict_reading k),
      joint_weak hl⟩,
   fun s => ⟨fun k => ((Structural.spectra h).2 s).mp (restrict_reading k),
      fun k => joint_clean hl (h.1.1 s k) k⟩⟩

/-- Deliver both signs from A to every name. This forces the positive goal
and a false assertion at B, blocking every reading of the three tables. -/
def broadcast : Transport.Arrows := fun i j => i = j ∨ i = .A

def broadcastLogic : Logic := Consequence (Transport.models broadcast)

theorem broadcast_positive : broadcastLogic premises goal := by
  intro U M h w hg
  exact ⟨(h.2.2 .A .ordinary (.inr rfl) .np).1 (hg _ (.tail _ (.head _))),
    (h.2.2 .A .ordinary (.inr rfl) .space).1 (hg _ (.head _))⟩

theorem broadcast_block : broadcastLogic premises (equality .B .np) := by
  intro U M h w hg
  exact (h.2.2 .A .B (.inr rfl) .np).1 (hg _ (.tail _ (.head _)))

theorem broadcast_negative_fails : ¬ broadcastLogic premises (separation .ordinary .np) := by
  let M : Model World Comparison :=
    ⟨triangle,fun i _ => if i = .B then .both else .yes⟩
  have h : Transport.models broadcast M := by
    refine ⟨triangle_universal,fun _ _ e => e,?_⟩
    rintro i j (rfl | rfl) c
    · exact ⟨id,id⟩
    · cases j <;> exact ⟨id,fun k => k.elim⟩
  have hg : Models M .ordinary premises :=
    (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,
      (models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩⟩
  exact fun k => k M h .ordinary hg

def ModalFits (W C : Spectrum) (P N : Prop) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ Fits (instanceOf.{u} R) W C P N

theorem broadcast_fits (h : Constraints W C P N) (hp : P) (hn : ¬ N) (hw : ¬ W .both) :
    ModalFits.{u} W C P N := by
  have noW (s) : ¬ W s := fun k => hw ((h.2.1.1 hp s k) ▸ k)
  have noR (s : Scenario) (K : Table) : ¬ Admits (instanceOf.{u} broadcastLogic) s.table K :=
    fun k => no_false_source k broadcast_block
  obtain ⟨hs,hm,_⟩ := Transport.realize.{u} broadcast
  refine ⟨broadcastLogic,hs,hm,⟨?_,?_⟩,⟨fun _ => hp,fun _ => broadcast_positive⟩,?_⟩
  · exact fun s => (iff_false_intro (noR s _)).trans (iff_false_intro (noW s)).symm
  · exact fun s => (iff_false_intro (noR s _)).trans
      (iff_false_intro (fun k => noW s (h.1.1.1 s k))).symm
  · exact ⟨fun k => (broadcast_negative_fails k).elim,fun k => (hn k).elim⟩

/-- The spectral conditions, output limits and two one-sided endpoint
requirements are jointly sufficient in a single genuinely modal system. -/
theorem exact_modal_iff (W C : Spectrum) (P N : Prop) :
    ModalFits.{u} W C P N ↔ Constraints W C P N := by
  constructor
  · exact fun ⟨_,hs,_,h⟩ => constraints hs h
  · intro h
    obtain ⟨hs,hm⟩ := combined_system W C P N
    have he := combined_spectra.{u} h.1 h.2.1
    have hd := combined_demands.{u} W C P N
    by_cases hp : P
    · by_cases hn : N
      · exact ⟨_,hs,hm,he,⟨fun _ => hp,hd.1⟩,⟨fun _ => hn,hd.2⟩⟩
      by_cases hw : W .both
      · have hc := (he.2 .both).mpr (h.2.2.2 hp hn hw)
        have k := ((upper_iff hs (hd.1 hp)).mp hc).1
        exact ⟨_,hs,hm,he,⟨fun _ => hp,hd.1⟩,⟨fun e => (k e).elim,hd.2⟩⟩
      · exact broadcast_fits h hp hn hw
    · by_cases hn : N
      · have hw := (he.1 .neither).mpr (h.2.2.1 hn hp)
        have k := (lower_iff hs (hd.2 hn)).mp hw
        exact ⟨_,hs,hm,he,⟨fun e => (k e).elim,hd.1⟩,⟨fun _ => hn,hd.2⟩⟩
      · have k := silence_outputs.{u} (combined W C P N)
        exact ⟨_,silence_system hs,silence_modal hm,silence_spectra hs he,
          k.1.trans (iff_false_intro hp).symm,k.2.trans (iff_false_intro hn).symm⟩

end Audit.Arbitrary.Outputs
