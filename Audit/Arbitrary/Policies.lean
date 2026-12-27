import Audit.Arbitrary.Calculi

/-!
# Certification policies for the calculi in the audit

The sources have opposite truth values for both letters. A destination
receiving both signs must permit an objection to its true comparison.
All results up to the section on actual readings are independent of the
meaning of these letters in complexity theory.
-/
namespace Audit.Arbitrary
open Modal Argument Article Existence Reduction Transport

universe u v

def Opposed (T : Table) : Prop := ∀ c, T .A c ∧ ¬ T .B c

def OpenAt (K : Table) (i : World) : Prop := ∀ c, ¬ K i c

variable {T K : Table}

theorem scenario_opposed (s : Scenario) : Opposed s.table := fun _ => ⟨trivial,id⟩

theorem actual_opposed : Opposed actual := fun c => ⟨Results.positive_A c,Results.negative_B c⟩

theorem base_policy (T K : Table) : Admits (instanceOf.{u} Entails) T K := by
  apply (test_iff base_exact (fun _ _ _ e f => e.trans f)).mpr
  rintro i j rfl c
  exact ⟨id,fun _ => id⟩

theorem pool_policy (g : Pool.Grouping) :
    Admits (instanceOf.{u} (Pool.consequence g)) T K ↔
    ∀ i j, g i = g j → ∀ c, T i c ↔ T j c := by
  have ht : Trans (grouped g) := fun _ _ _ e f => Eq.trans e f
  rw [test_iff (pool_exact g) ht]
  exact ⟨fun h i j e c => ⟨(h i j e c).1,(h j i e.symm c).1⟩,
    fun h i j e c => ⟨(h i j e c).mp,fun _ => (h i j e c).mpr⟩⟩

theorem incoming_test (h : Opposed T) :
    Test incoming T K ↔ (∀ c, T .ordinary c) ∧ OpenAt K .ordinary := by
  constructor
  · intro e
    have ht (c) := (e .A .ordinary (.inr rfl) c).1 (h c).1
    exact ⟨ht,fun c k => (h c).2 ((e .B .ordinary (.inr rfl) c).2 k (ht c))⟩
  · rintro ⟨ht,hk⟩ i j (rfl | rfl) c
    · exact ⟨id,fun _ => id⟩
    · exact ⟨fun _ => ht c,fun k => (hk c k).elim⟩

theorem reports_policy (h : Opposed T) :
    Admits (instanceOf.{u} Reports.Derives) T K ↔
      (∀ c, T .ordinary c) ∧ OpenAt K .ordinary :=
  (test_iff reports_exact trans_incoming).trans (incoming_test h)

theorem inbox_policy (h : Opposed T) :
    Admits (instanceOf.{u} Inbox.Derives) T K ↔
      (∀ c, T .ordinary c) ∧ OpenAt K .ordinary :=
  (test_iff inbox_exact trans_incoming).trans (incoming_test h)

theorem denial_policy (h : Opposed T) :
    Admits (instanceOf.{u} Denial.Derives) T K ↔
      (∀ c, ¬ T .ordinary c) ∧ OpenAt K .A := by
  rw [test_iff denial_exact trans_outward]
  constructor
  · intro e
    have hn (c) : ¬ T .ordinary c := fun k => (h c).2 ((e .ordinary .B (.inr rfl) c).1 k)
    exact ⟨hn,fun c k => hn c ((e .ordinary .A (.inr rfl) c).2 k (h c).1)⟩
  · rintro ⟨hn,hk⟩ i j (rfl | rfl) c
    · exact ⟨id,fun _ => id⟩
    · refine ⟨fun h => (hn c h).elim,?_⟩
      cases j
      · exact fun _ => id
      · exact fun k => (hk c k).elim
      · exact fun _ hp => ((h c).2 hp).elim

theorem identification_policy (h : Opposed T) :
    Admits (instanceOf.{u} Identification.Derives) T K ↔
      (∀ c, T .ordinary c) ∧ OpenAt K .ordinary ∧ OpenAt K .A := by
  rw [test_iff identified_exact trans_identified]
  constructor
  · intro e
    have hi := (incoming_test (K := K) h).mp fun i j k => e i j (.inl k)
    exact ⟨hi.1,hi.2,fun c k => (h c).2 ((e .B .A (.inr rfl) c).2 k (h c).1)⟩
  · rintro ⟨ht,ho,ha⟩ i j (e | rfl) c
    · exact (incoming_test h).mpr ⟨ht,ho⟩ i j e c
    · exact ⟨fun _ => (h c).1,fun k => (ha c k).elim⟩

theorem global_impossible (h : Opposed T) :
    ¬ Admits (instanceOf.{u} Global.proof) T K := by
  rw [test_iff global_exact (show Trans everywhere from fun _ _ _ _ _ => trivial)]
  exact fun e => (h .np).2 ((e .A .B trivial .np).1 (h .np).1)

theorem all_ordinary_iff : (∀ c, actual .ordinary c) ↔ ordinaryConclusion :=
  ⟨fun h => ⟨h .np,h .space⟩, fun h c => by cases c; exact h.1; exact h.2⟩

theorem none_ordinary_iff : (∀ c, ¬ actual .ordinary c) ↔ Machine.P ≠ Machine.NP :=
  ⟨fun h => h .np, fun h c => by
    cases c
    · exact h
    · exact fun k => h (Compiler.ordinary_iff_space.mpr k).1⟩

/-- A single fixed calculus, still protecting A against false objections,
matches the original existential positive question. -/
theorem fixed_positive_iff :
    Admits (instanceOf.{u} Inbox.Derives) actual (fun i _ => i = .A) ↔ ExistsFaithful.{v} := by
  rw [inbox_policy actual_opposed,all_ordinary_iff,unknown_iff]
  exact and_iff_left (fun _ h => by cases h)

/-- Denial is interpretable exactly in the case described by the negative
existence theorem. It does not derive the objection from the article alone. -/
theorem fixed_negative_iff :
    (Admits (instanceOf.{u} Denial.Derives) actual permissive ↔ Unknown.ExistsNegative.{v}) ∧
    ¬ Denial.Derives premises (separation .ordinary .np) := by
  refine ⟨?_,fun h => Denial.no_B_transfer ((Denial.adequacy ..).mp h)⟩
  rw [denial_policy actual_opposed,none_ordinary_iff,Unknown.unknown_negative_iff]
  exact and_iff_left (fun _ => id)

theorem fixed_gap_iff :
    (¬ Admits (instanceOf.{u} Inbox.Derives) actual permissive ∧
     ¬ Admits (instanceOf.{v} Denial.Derives) actual permissive) ↔
    Machine.P = Machine.NP ∧ Machine.P ≠ Machine.PSPACE := by
  rw [inbox_policy actual_opposed,denial_policy actual_opposed,
    and_iff_left (show OpenAt permissive .ordinary from fun _ => id),
    and_iff_left (show OpenAt permissive .A from fun _ => id),
    all_ordinary_iff,none_ordinary_iff,← unknown_iff.{u},← Unknown.unknown_negative_iff.{v},
    gap_iff,actual_npOnly]

end Audit.Arbitrary
