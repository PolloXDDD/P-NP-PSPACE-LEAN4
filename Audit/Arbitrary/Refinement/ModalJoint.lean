import Audit.Arbitrary.Refinement.ModalClassification
import Audit.Arbitrary.Realization

/-!
# Joint modal classification for every individual policy

For one structural consequence relation the plan determines every policy
response. The two additional flags specify actual derivations from the
article's context. Both directions refer to this same relation.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes Outputs

universe u
variable {x : Plan} {G H : Prop} {R : Logic} {L : Type u} {S : Language L}

def Bounds (x : Plan) (G H : Prop) : Prop :=
  Demanded allMaps x G H ∧ (H → ¬ G → x.live .neither) ∧
  (G → ¬ H → x.live .both → Clean x .both)

def ModalExact (x : Plan) (G H : Prop) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
    Refinement.Exact (instanceOf.{u} R) x G H

theorem clean_iff (s : Scenario) :
    Admits S s.table strict ↔ (plan S).live s ∧ Clean (plan S) s := by
  change ask S (s,strict) ↔ _
  rw [plan_spec]
  exact ⟨fun h => ⟨h.1,fun i c k => h.2 _ _ k trivial⟩,
    fun h => ⟨h.1,fun i c k _ => h.2 i c k⟩⟩

theorem modal_bounds (hs : System R) (ho : Requests.Outputs (instanceOf.{u} R) G H) :
    Bounds (plan (instanceOf.{u} R)) G H := by
  refine ⟨demanded (all_maps (system_reindexes hs)) ho.demands,?_,?_⟩
  · intro h g
    exact lower_of_negative_only hs (ho.2.mpr h) (fun e => g (ho.1.mp e))
  · intro g h hu
    exact ((clean_iff _).mp (upper_of_positive_only hs (ho.1.mpr g)
      (fun e => h (ho.2.mp e)) (no_false_source hu))).2

/-- Every live component already has the necessary arrows for the outputs.
Adding new transport rules could change its policy answers. -/
theorem output_arrows (h : Bounds x G H) (s : Scenario) (hs : x.live s) :
    (G → arrow x s .A .ordinary) ∧ (H → arrow x s .B .ordinary) := by
  have noOrd (hn : H) (c : Comparison) : ¬ x.allows s .ordinary c :=
    h.1.2 hn s hs (fun _ => c) trivial
  constructor
  · intro hg
    have e := h.1.1 hg s hs
    subst s
    intro c
    refine ⟨fun _ => trivial,fun k => ?_⟩
    exact h.2.2 hg (fun hn => noOrd hn c k) hs .A c trivial
  · exact fun hn c => ⟨fun e => e.elim,fun k => (noOrd hn c k).elim⟩

theorem model_demands (h : Bounds x G H) :
    Requests.Demands (instanceOf.{u} (logic x)) G H := by
  constructor
  · intro g V M hm w hg
    have e (c : Comparison) : signs M (.pos .A c) → signs M (.pos .ordinary c) := by
      rcases hm with hm | ⟨s,hs,hm,_⟩
      · exact (hm.2.2 _ _ trivial c).1
      · exact (hm.2.2 _ _ ((output_arrows h s hs).1 g) c).1
    exact ⟨e .np (hg _ (.tail _ (.head _))),e .space (hg _ (.head _))⟩
  · intro k V M hm w hg
    have hb : signs M (.neg .B .np) := hg _ (.tail _ (.tail _ (.head _)))
    rcases hm with hm | ⟨s,hs,hm,_⟩
    · exact (hm.2.2 .B .ordinary trivial .np).2 hb
    · exact (hm.2.2 _ _ ((output_arrows h s hs).2 k) .np).2 hb

theorem silence_plan (hs : System R) :
    plan (instanceOf.{u} (silence R)) = plan (instanceOf.{u} R) := by
  rw [plan_eq_iff (normal _),← plan_spec]
  exact fun q => silence_iff hs (scenario_opposed q.1)

theorem no_reading_case (hx : ModalPlan x) (h : Bounds x G H)
    (hg : G) (hn : ¬ H) (hu : ¬ x.live .both) : ModalExact.{u} x G H := by
  obtain ⟨hs,hm,_⟩ := Transport.realize.{u} broadcast
  refine ⟨broadcastLogic,hs,hm,?_,⟨fun _ => hg,fun _ => broadcast_positive⟩,
    ⟨fun e => (broadcast_negative_fails e).elim,fun e => (hn e).elim⟩⟩
  apply (plan_eq_iff hx.1.1).mpr
  intro q
  exact ⟨fun k => (no_false_source k broadcast_block).elim,fun k =>
    (hu ((h.1.1 hg q.1 k.1) ▸ k.1)).elim⟩

theorem modal_joint_iff (x : Plan) (G H : Prop) :
    ModalExact.{u} x G H ↔ ModalPlan x ∧ Bounds x G H := by
  constructor
  · rintro ⟨R,hs,_,rfl,h⟩
    exact ⟨modal_necessary hs,modal_bounds hs h⟩
  · rintro ⟨hx,h⟩
    obtain ⟨hs,hm⟩ := logic_system x
    have he := model_plan.{u} hx.1.1 (modal_adequate hx)
    have hd := model_demands.{u} h
    by_cases hg : G
    · by_cases hn : H
      · exact ⟨_,hs,hm,he,⟨fun _ => hg,hd.1⟩,⟨fun _ => hn,hd.2⟩⟩
      by_cases hu : x.live .both
      · have hf : Admits (instanceOf.{u} (logic x)) Scenario.both.table strict := by
          rw [clean_iff,he]
          exact ⟨hu,h.2.2 hg hn hu⟩
        have k := ((upper_iff hs (hd.1 hg)).mp hf).1
        exact ⟨_,hs,hm,he,⟨fun _ => hg,hd.1⟩,⟨fun e => (k e).elim,hd.2⟩⟩
      · exact no_reading_case hx h hg hn hu
    · by_cases hn : H
      · have hl : (plan (instanceOf.{u} (logic x))).live .neither := he.symm ▸ h.2.1 hn hg
        have k := (lower_iff hs (hd.2 hn)).mp hl
        exact ⟨_,hs,hm,he,⟨fun e => (k e).elim,hd.1⟩,⟨fun _ => hn,hd.2⟩⟩
      · have k := silence_outputs.{u} (logic x)
        exact ⟨_,silence_system hs,silence_modal hm,(silence_plan hs).trans he,
          k.1.trans (iff_false_intro hg).symm,k.2.trans (iff_false_intro hn).symm⟩

def boundsCheck (b : Code) (g h : Bool) : Bool :=
  demandCheck true b g h &&
    (imp h (imp (!g) (b.on .neither)) &&
     imp g (imp (!h) (imp (b.on .both) (cleanBit b .both))))

def modalJoint (g h : Bool) := modalCodes.filter fun b => boundsCheck b g h

theorem modal_joint (g h : Bool) (b : Code) :
    b ∈ modalJoint g h ↔ ModalExact.{u} b.decode g h := by
  rw [modal_joint_iff,modalJoint,List.mem_filter,in_modal]
  simp only [boundsCheck,Bool.and_eq_true,demand_spec,imp_spec,minus,clean_spec]
  rfl

theorem modal_unique (g h : Bool) : (modalJoint g h).Nodup :=
  modal_distinct.sublist List.filter_sublist

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem modal_by_output : breakdown modalJoint = [23,2,7,3] := by decide +kernel

theorem modal_joint_count : (breakdown modalJoint).sum = 35 := by
  rw [modal_by_output]
  decide

end Audit.Arbitrary.Refinement
