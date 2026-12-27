import Audit.Arbitrary.Refinement.Projection
import Audit.Arbitrary.Refinement.Letters

/-!
# Testing a full modal system

The fixed optimum stays at nine. With adaptive queries the 23 possible
response maps can be identified in five questions.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes

universe u

def modalClass (a : Answer) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ a = ask (instanceOf.{u} R)

def modalQuiet (a : Answer) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
    Requests.Outputs (instanceOf.{u} R) False False ∧ a = ask (instanceOf.{u} R)

theorem modal_sub {a : Answer} (h : modalQuiet.{u} a) : modalClass.{u} a := by
  obtain ⟨R,hs,hm,_,e⟩ := h
  exact ⟨R,hs,hm,e⟩

theorem modal_codes (a : Answer) (h : modalClass.{u} a) : ResponseIn modalCodes a := by
  obtain ⟨R,hs,hm,rfl⟩ := h
  obtain ⟨b,e,_⟩ := encodable (instanceOf.{u} R)
  exact ⟨b,(modal_membership.{u} _).mpr ⟨R,hs,hm,e⟩,e⟩

theorem modal_all : Within modalCodes modalQuiet.{u} := by
  intro b hb
  obtain ⟨R,hs,hm,e⟩ := (modal_membership.{u} b).mp hb
  refine ⟨_,Outputs.silence_system hs,Outputs.silence_modal hm,Outputs.silence_outputs R,?_⟩
  rw [← e,plan_spec,plan_spec,silence_plan hs]

theorem modal_quiet_iff (a : Answer) :
    modalQuiet.{u} a ↔ modalClass.{u} a := by
  refine ⟨modal_sub,fun h => ?_⟩
  obtain ⟨b,hb,rfl⟩ := modal_codes _ h
  exact modal_all b hb

def modalPairs : List Pair :=
  let l := some (false,false)
  let l' := some (true,true)
  let m := some (false,false,false)
  let ma := some (true,false,true)
  let mab := some (true,true,false)
  let mp := some (false,false,true)
  let m' := some (true,true,true)
  let h := some (false,false,false,false)
  let ha := some (true,true,false,false)
  let h' := some (true,true,true,true)
  [(⟨none,none,h'⟩,⟨l,none,h'⟩),(⟨l,ma,h'⟩,⟨l',ma,h'⟩),
   (⟨l',none,h'⟩,⟨l',m,h'⟩),(⟨l',m,h'⟩,⟨l',mp,h'⟩),
   (⟨l',mp,h'⟩,⟨l',ma,h'⟩),(⟨l',ma,h'⟩,⟨l',m',h'⟩),
   (⟨l',none,none⟩,⟨l',none,h⟩),(⟨l',none,h⟩,⟨l',none,ha⟩),
   (⟨l',mab,ha⟩,⟨l',mab,h'⟩)]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem modal_test_certificate :
    Packing modalCodes modalPairs ∧ modalPairs.Nodup ∧
      succeeds basic 5 modalCodes := by decide +kernel

theorem modal_fixed :
    Determines modalClass.{u} (nine.map asQuery) ∧ (nine.map asQuery).length = 9 ∧
    ∀ qs, Determines modalQuiet.{u} qs → 9 ≤ qs.length := by
  refine ⟨?_,rfl,fun _ h => fixed_lower modal_test_certificate.1
    modal_test_certificate.2.1 modal_all h⟩
  have sub {a : Answer} (k : modalClass.{u} a) : letterClass.{u} a := by
    obtain ⟨R,hs,_,e⟩ := k
    exact ⟨_,_,instance_nonexplosive hs.nonexplosive,system_reindexes hs,e⟩
  exact fun a b ha hb => letter_fixed.{u}.1 a b (sub ha) (sub hb)

theorem modal_adaptive (n : Nat) :
    (Identifies n modalClass.{u} ↔ 5 ≤ n) ∧
    (Identifies n modalQuiet.{u} ↔ 5 ≤ n) := by
  have h : Identifies n modalClass.{u} → Identifies n modalQuiet.{u} :=
    fun t => t.restrict fun _ => modal_sub
  have lo (t : Identifies n modalQuiet.{u}) : 5 ≤ n := by
    apply Classical.byContradiction
    intro k
    have e := adaptive_size modal_distinct modal_all (t.pad (m := 4) (by omega))
    rw [modal_certificate.1] at e
    exact (by decide : ¬ 23 ≤ 2^4) e
  have hi : Identifies 5 modalClass.{u} :=
    adaptive_upper modal_test_certificate.2.2 modal_codes
  exact ⟨⟨fun t => lo (h t),hi.pad⟩,⟨lo,fun k => h (hi.pad k)⟩⟩

end Audit.Arbitrary.Refinement
