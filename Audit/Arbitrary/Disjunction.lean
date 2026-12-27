import Audit.Arbitrary.Policies

/-!
# Choosing a disjunct and the minimum number of models

We compare arbitrary designations of the Inbox calculus with designations
that split a specified set of disjunctions. For fixed opposed sources, two
three-world models suffice whenever a reading exists. Sometimes two are
necessary, even allowing one model with arbitrarily many worlds.
-/
namespace Audit.Arbitrary
open Modal Argument Existence Reduction Transport

universe u

variable {L : Type u} {S : Language L} {T K : Table} {d : L → Prop}

theorem reads_signs :
    Reads S T K d ↔ Closed S d ∧ Covers T (fun a => d (form S a)) ∧
      ∀ a, banned T K a → ¬ d (form S a) := by
  rw [reads_iff,required_eq,forbidden_eq]
  constructor
  · rintro ⟨hd,hg,hf⟩
    exact ⟨hd,fun a ha => hg _ ⟨a,ha,rfl⟩,fun a ha => hf _ ⟨a,ha,rfl⟩⟩
  · rintro ⟨hd,hg,hf⟩
    refine ⟨hd,?_,?_⟩
    · rintro _ ⟨a,ha,rfl⟩
      exact hg a ha
    · rintro _ ⟨a,ha,rfl⟩
      exact hf a ha

theorem Reads.replace {e : L → Prop} (h : Reads S T K d) (he : Closed S e)
    (hrow : ∀ a, e (form S a) ↔ d (form S a)) : Reads S T K e :=
  reads_signs.mpr ⟨he,fun a ha => (hrow a).mpr ((reads_signs.mp h).2.1 a ha),
    fun a ha k => (reads_signs.mp h).2.2 a ha ((hrow a).mp k)⟩

def atPoint {V : Type} (M : Model V Comparison) (w : V) (p : ULift.{u} Statement) : Prop :=
  Holds M w p.down

/-- This bound works for every family meeting the two completion conditions.
It preserves the actual named row of the original reading. -/
theorem two_models {D : Family Comparison} {r : Arrows} (hc : Captures D r)
    {d : ULift.{u} Statement → Prop} (hd : Reads (instanceOf (Consequence D)) T K d) :
    ∃ M N : Model World Comparison, D M ∧ D N ∧
      Reads (instanceOf.{u} (Consequence D)) T K
        (fun p => atPoint M .ordinary p ∧ atPoint N .ordinary p) ∧
      ∀ a, (signs M a ∧ signs N a) ↔ d (form (instanceOf (Consequence D)) a) := by
  let X : Row := fun a => d (form (instanceOf (Consequence D)) a)
  have hx : Flows r X := (exact_of_models.{u} hc X).mp ⟨d,hd.1,fun _ => Iff.rfl⟩
  have he (a : Literal) : (signs (fill X false) a ∧ signs (fill X true) a) ↔ X a := by
    cases a with
    | pos => exact ⟨And.left,fun k => ⟨k,trivial⟩⟩
    | neg => exact ⟨And.right,fun k => ⟨trivial,k⟩⟩
  have h (b : Bool) : Closed (instanceOf.{u} (Consequence D)) (atPoint (fill X b) .ordinary) :=
    closed_point (fun _ _ k => k _ (hc.2 _ hx b)) _
  refine ⟨_,_,hc.2 X hx false,hc.2 X hx true,hd.replace ?_ ?_,he⟩
  · exact ⟨fun p q k =>
      ⟨⟨((h false).1 p q k.1).1,((h true).1 p q k.2).1⟩,
        ⟨((h false).1 p q k.1).2,((h true).1 p q k.2).2⟩⟩,
      fun _ _ k g => ⟨(h false).2 k (fun _ hp => (g _ hp).1),
        (h true).2 k (fun _ hp => (g _ hp).2)⟩⟩
  · intro a
    simp only [atPoint,form_down,signs_iff]
    exact he a

namespace Disjunction

abbrev SystemLanguage := instanceOf.{u} Inbox.Derives

/-- Demand the disjunction property just for the selected source clauses. -/
def Resolves (U : Comparison → Prop) (d : ULift.{u} Statement → Prop) : Prop :=
  ∀ c, U c → d ⟨Sources.extra (.atom c)⟩ →
    d ⟨separation .A c⟩ ∨ d ⟨equality .B c⟩

def Prime (d : ULift.{u} Statement → Prop) : Prop :=
  ∀ p q, d ⟨.disj p q⟩ → d ⟨p⟩ ∨ d ⟨q⟩

def Single (T K : Table) : Prop :=
  ∃ (V : Type) (M : Model V Comparison) (w : V), Inbox.models M ∧
    Reads SystemLanguage.{u} T K (atPoint M w)

variable {U : Comparison → Prop} {e : ULift.{u} Statement → Prop}

theorem return_to_A (h : Opposed T) (hd : Reads SystemLanguage T K e)
    (hr : Resolves U e) (c : Comparison) (hc : U c) : e ⟨separation .A c⟩ := by
  have hp : e ⟨Sources.extra (.atom c)⟩ := hd.1.2 (Γ := []) (Sources.extra_inbox _) (by simp)
  exact (hr c hc hp).resolve_right fun k => (h c).2 ((hd.2.1 .B c).mp k)

theorem resolves_iff (h : Opposed T) :
    (∃ d, Reads SystemLanguage.{u} T K d ∧ Resolves U d) ↔
      (∀ c, T .ordinary c) ∧ OpenAt K .ordinary ∧ (∀ c, U c → ¬ K .A c) := by
  constructor
  · rintro ⟨d,hd,hr⟩
    have ht := (inbox_policy h).mp ⟨d,hd⟩
    exact ⟨ht.1,ht.2,fun c hc k => hd.2.2.2 .A c k (return_to_A h hd hr c hc) (h c).1⟩
  · rintro ⟨ho,hk,ha⟩
    let N : Table := fun i c => i ≠ .A ∨ U c
    have hf : Flows incoming (row T N) := by
      apply row_iff.mpr
      constructor
      · rintro i j (rfl | rfl) c k
        · exact k
        · exact ho c
      · rintro i j (rfl | rfl) c k
        · exact k
        · exact .inl (by decide)
    obtain ⟨d,hd,he⟩ := (inbox_exact.{u} _).mpr hf
    refine ⟨d,⟨hd,fun i c => he (.pos i c),?_,?_⟩,?_⟩
    · intro i c k
      exact (he (.neg i c)).mpr (.inl (fun e => k (e.symm ▸ (h c).1)))
    · intro i c k hn ht
      cases i with
      | B => exact (h c).2 ht
      | ordinary => exact hk c k
      | A => exact ha c (((he (.neg .A c)).mp hn).resolve_left (fun f => f rfl)) k
    · exact fun c hc _ => .inl ((he (.neg .A c)).mpr (.inr hc))

def doubleSource : Model World Comparison :=
  ⟨triangle,fun i _ => match i with | .B => .no | _ => .both⟩

theorem doubleSource_model : Inbox.models doubleSource := by
  constructor
  · exact (Reports.generated_iff (M := doubleSource) triangle_universal (fun _ _ h => h)).mpr
      (fun _ _ => ⟨fun _ => trivial,fun _ => trivial⟩)
  · apply (Inbox.common_sign (M := doubleSource) triangle_universal).mpr
    exact fun _ => .inl (fun i => by cases i <;> trivial)

theorem single_of_policy (h : Opposed T) (ho : ∀ c, T .ordinary c)
    (hk : OpenAt K .ordinary) (ha : OpenAt K .A) : Single.{u} T K := by
  have hs : SoundIn Inbox.Derives doubleSource :=
    fun _ _ d => (Inbox.adequacy ..).mp d _ doubleSource_model
  refine ⟨_,doubleSource,.ordinary,doubleSource_model,closed_point hs _,?_,?_,?_⟩
  · intro i c
    cases i
    · exact (iff_true_intro (ho c)).symm
    · exact (iff_true_intro (h c).1).symm
    · exact (iff_false_intro (h c).2).symm
  · intro i _ _
    cases i <;> trivial
  · intro i c k _ hp
    cases i
    · exact hk c k
    · exact ha c k
    · exact (h c).2 hp

theorem single_prime (h : Single.{u} T K) : ∃ d, Reads SystemLanguage.{u} T K d ∧ Prime d := by
  obtain ⟨_,_,_,_,h⟩ := h
  exact ⟨_,h,fun _ _ k => k⟩

theorem prime_policy (h : Opposed T)
    (hp : ∃ d, Reads SystemLanguage.{u} T K d ∧ Prime d) :
    (∀ c, T .ordinary c) ∧ OpenAt K .ordinary ∧ OpenAt K .A := by
  obtain ⟨d,hd,hp⟩ := hp
  have hr : Resolves (fun _ => True) d := fun _ _ => hp _ _
  have k := (resolves_iff h).mp ⟨d,hd,hr⟩
  exact ⟨k.1,k.2.1,fun c => k.2.2 c trivial⟩

theorem single_iff (h : Opposed T) :
    Single.{u} T K ↔ Admits (instanceOf.{u} Identification.Derives) T K := by
  rw [identification_policy h]
  exact ⟨fun k => prime_policy h (single_prime k),fun k => single_of_policy h k.1 k.2.1 k.2.2⟩

theorem prime_iff (h : Opposed T) :
    (∃ d, Reads SystemLanguage.{u} T K d ∧ Prime d) ↔ Single.{u} T K := by
  rw [single_iff h]
  exact ⟨fun k => (identification_policy h).mpr (prime_policy h k),
    fun k => single_prime ((single_iff h).mpr k)⟩

/-- The bound of two models is attained exactly when a feasible policy
protects at least one comparison at A. -/
theorem exactly_two_iff (h : Opposed T) :
    ((∃ M N : Model World Comparison, Inbox.models M ∧ Inbox.models N ∧
      Reads SystemLanguage.{u} T K (fun p => atPoint M .ordinary p ∧ atPoint N .ordinary p)) ∧
      ¬ Single.{u} T K) ↔
    (∀ c, T .ordinary c) ∧ OpenAt K .ordinary ∧ ¬ OpenAt K .A := by
  rw [single_iff h,identification_policy h]
  constructor
  · rintro ⟨⟨_,_,_,_,hd⟩,hn⟩
    have ⟨ho,hk⟩ := (inbox_policy h).mp ⟨_,hd⟩
    exact ⟨ho,hk,fun ha => hn ⟨ho,hk,ha⟩⟩
  · rintro ⟨ho,hk,hn⟩
    have ht := (inbox_policy.{u} (K := K) h).mpr ⟨ho,hk⟩
    refine ⟨?_,fun he => hn he.2.2⟩
    unfold SystemLanguage
    rw [Inbox.calculus_eq] at ht ⊢
    obtain ⟨d,hd⟩ := ht
    have hc : Captures Inbox.models incoming :=
      ⟨fun _ k => named_incoming k.1,fun _ => fill_inbox⟩
    obtain ⟨M,N,hm,hN,hr,_⟩ := two_models hc hd
    exact ⟨M,N,hm,hN,hr⟩

end Disjunction
end Audit.Arbitrary
