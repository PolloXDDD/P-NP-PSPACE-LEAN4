import Audit.Arbitrary.Observation.NoMarker
import Audit.Arbitrary.Requests

/-!
# Applying the representation to the original disputed context

With an opposed reading and both reports, failure of explosion has a
specific visible witness. It survives regular completion. The visible
rules are preserved exactly when they are already complete on terms.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument Reduction.Unknown

universe u v
variable {L : Type u} {M : Type v} {S : Language L} {U : Language M}
  {T K : Table} {X : Theory} {C : Collection} {D : Rules}

def dispute : List Term := [.claim .A .space,.claim .A .np,.neg (.claim .B .np)]
def first : Term := .claim .ordinary .np
def joint : Term := .conj first (.claim .ordinary .space)
def protest : Term := .neg first
def blocked : Term := .claim .B .np

def Pair (D : Rules) : Prop := D dispute joint ∧ D dispute protest

def Separates (C : Collection) : Prop :=
  ∃ Y, C Y ∧ (∀ p ∈ dispute, Y p) ∧ Y joint ∧ Y first ∧ Y protest ∧ ¬ Y blocked

theorem direct_pair (S : Language L) :
    Pair (direct S) ↔ S.derives (context S) (result S) ∧
      S.derives (context S) (objection S) := Iff.rfl

theorem pair_sound (h : Pair D) (hs : Sound C D) : Pair (consequence C) :=
  ⟨hs _ _ h.1,hs _ _ h.2⟩

/-- Only closure-level support for the two reports is needed. -/
theorem disputed_separation (ht : Opposed T) (hr : Admits S T K)
    (hp : Pair (consequence (views S))) : Separates (views S) := by
  obtain ⟨d,hd⟩ := hr
  let Y : Theory := fun p => d (interpret S p)
  have hy : views S Y := view_of_closed hd.1
  have hg : ∀ p ∈ dispute, Y p := by
    intro p k
    exact Requests.context_holds ht hd _ (List.mem_map_of_mem (f := interpret S) k)
  have hj := hp.1 _ hy hg
  exact ⟨Y,hy,hg,hj,(hd.1.1 _ _ hj).1,hp.2 _ hy hg,fun k =>
    (ht .np).2 ((hd.2.1 .B .np).mp k)⟩

theorem Separates.failure (h : Separates C) : SemanticFailure C := by
  obtain ⟨Y,hy,_,_,hp,hn,hb⟩ := h
  exact ⟨Y,hy,first,blocked,hp,hn,hb⟩

theorem Separates.excludes (h : Separates C) (hs : Sound C D) :
    ¬ D dispute blocked ∧ ¬ D [first,protest] blocked := by
  obtain ⟨Y,hy,hg,_,hp,hn,hb⟩ := h
  refine ⟨fun k => hb (hs _ _ k _ hy hg),fun k => hb (hs _ _ k _ hy ?_)⟩
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  rintro _ (rfl | rfl)
  · exact hp
  · exact hn

/-- An entirely visible regular replacement. Its direct relation equals
what was forced by all the original closed designations. -/
theorem report_completion (ht : Opposed T) (hr : Admits S T K)
    (hp : Pair (consequence (views S))) :
    ∃ U : Language Term, Regular U ∧ NonExplosive U ∧ views U = views S ∧
      direct U = consequence (views S) ∧ Pair (direct U) ∧
      ¬ direct U dispute blocked ∧ ¬ direct U [first,protest] blocked ∧
      ∀ T' K', Admits U T' K' ↔ Admits S T' K' := by
  have h := disputed_separation ht hr hp
  have hc := views_admissible S
  have k := bare_complete hc
  have hn := h.excludes (D := consequence (views S)) (fun _ _ => id)
  refine ⟨_,bare_regular hc,?_,k,bare_direct _,?_,?_,?_,views_policies k⟩
  · exact ⟨first,blocked,hn.2⟩
  · rwa [bare_direct]
  · rw [bare_direct]
    exact hn.1
  · rw [bare_direct]
    exact hn.2

/-- Under the same observations, exactly the sound subrelations are
possible as direct answers. Nonexplosion uses the two specified visible
terms, independently of the hidden marker. -/
theorem direct_range (h : Separates (views S)) (D : Rules) :
    (∃ U : Language (Option Term), views U = views S ∧ direct U = D ∧
      ¬ direct U [first,protest] blocked ∧ NonExplosive U ∧
      ∀ T' K', Admits U T' K' ↔ Admits S T' K') ↔ Sound (views S) D := by
  constructor
  · rintro ⟨U,e,k,_⟩
    rw [← e,← k]
    exact direct_sound U
  · intro hd
    have e := marked_views (views_admissible S) hd
    have k := marked_direct (views S) D
    have hf : ¬ direct (marked (views S) D) [first,protest] blocked := by
      rw [k]
      exact (h.excludes hd).2
    exact ⟨_,e,k,hf,visible_failure ⟨first,blocked,hf⟩,views_policies e⟩

theorem reports_regular_iff (ht : Opposed T) (hr : Admits S T K) (hp : Pair (direct S)) :
    (∃ U : Language Term, Regular U ∧ NonExplosive U ∧ views U = views S ∧ direct U = direct S) ↔
    direct S = consequence (views S) := by
  constructor
  · rintro ⟨U,r,_,he,k⟩
    rw [← k,regular_direct r,he]
  · intro k
    obtain ⟨U,r,n,e,h,_⟩ := report_completion ht hr (pair_sound hp (direct_sound _))
    exact ⟨U,r,n,e,h.trans k.symm⟩

end Audit.Arbitrary.Observation
