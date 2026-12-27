import Audit.Arbitrary.Compactness
import Audit.Reduction.Unknown

/-!
# Which objections can be certified?

The truth table T and the set K of places to certify are separate inputs.
Taking T to be the table of the actual comparisons recovers both original
existence questions. No decision procedure for the actual table is assumed.
-/
namespace Audit.Arbitrary
open Modal Argument Article Reduction.Unknown

universe u v
variable {L : Type u} (S : Language L)

abbrev Table := World → Comparison → Prop

def actual : Table := fun i c => comparisonAt (oracle i) c
def permissive : Table := fun _ _ => False
def strict : Table := fun _ _ => True

/-- At each place in K, an objection must certify falsity. Elsewhere,
an objection may coexist with a true equality. -/
def Reads (T K : Table) (d : L → Prop) : Prop :=
  Closed S d ∧
  (∀ i c, d (S.eqAt i c) ↔ T i c) ∧
  (∀ i c, ¬ T i c → d (S.neg (S.eqAt i c))) ∧
  (∀ i c, K i c → d (S.neg (S.eqAt i c)) → ¬ T i c)

def Admits (T K : Table) : Prop := ∃ d, Reads S T K d

/-- A true comparison requires its assertion. A false one requires its
objection. Different places are allowed to denote the same formula. -/
def required (T : Table) (p : L) : Prop :=
  ∃ i c, (T i c ∧ p = S.eqAt i c) ∨ (¬ T i c ∧ p = S.neg (S.eqAt i c))

def forbidden (T K : Table) (p : L) : Prop :=
  ∃ i c, (¬ T i c ∧ p = S.eqAt i c) ∨ (K i c ∧ T i c ∧ p = S.neg (S.eqAt i c))

def least (T : Table) : L → Prop := Hull S (required S T)

/-- The largest possible certification policy, provided any reading exists. -/
def safe (T : Table) : Table :=
  fun i c => least S T (S.neg (S.eqAt i c)) → ¬ T i c

variable {S} {T K J : Table} {d : L → Prop}

theorem reads_iff :
    Reads S T K d ↔ Closed S d ∧ (∀ p, required S T p → d p) ∧
      ∀ p, forbidden S T K p → ¬ d p := by
  constructor
  · rintro ⟨hc,he,ho,hk⟩
    refine ⟨hc,?_,?_⟩
    · rintro _ ⟨i,c,⟨h,rfl⟩ | ⟨h,rfl⟩⟩
      · exact (he i c).mpr h
      · exact ho i c h
    · rintro _ ⟨i,c,⟨h,rfl⟩ | ⟨k,h,rfl⟩⟩ hp
      · exact h ((he i c).mp hp)
      · exact hk i c k hp h
  · rintro ⟨hc,hg,hf⟩
    refine ⟨hc,fun i c => ⟨?_,?_⟩,?_,?_⟩
    · exact fun hp => Classical.byContradiction fun h =>
        hf _ ⟨i,c,.inl ⟨h,rfl⟩⟩ hp
    · exact fun h => hg _ ⟨i,c,.inl ⟨h,rfl⟩⟩
    · exact fun i c h => hg _ ⟨i,c,.inr ⟨h,rfl⟩⟩
    · exact fun i c k hp h => hf _ ⟨i,c,.inr ⟨k,h,rfl⟩⟩ hp

theorem admits_iff :
    Admits S T K ↔ Compatible S (required S T) (forbidden S T K) :=
  exists_congr fun _ => reads_iff

theorem Reads.contains (h : Reads S T K d) {p} (hp : least S T p) : d p :=
  h.1.contains (reads_iff.mp h).2.1 hp

theorem least_iff : Reads S T K (least S T) ↔ Admits S T K := by
  constructor
  · exact fun h => ⟨_,h⟩
  · intro h
    exact reads_iff.mpr ⟨hull_closed _ _,fun _ => Hull.seed,
      compatible_iff.mp (admits_iff.mp h)⟩

theorem Admits.weaken (h : Admits S T K) (sub : ∀ i c, J i c → K i c) :
    Admits S T J := by
  obtain ⟨d,hd,he,ho,hk⟩ := h
  exact ⟨d,hd,he,ho,fun i c j => hk i c (sub i c j)⟩

/-- One least reading works simultaneously for all feasible tests. Only
the exclusion of false assertions needs to be checked independently. -/
theorem certification_iff :
    Admits S T K ↔
      (∀ i c, least S T (S.eqAt i c) → T i c) ∧
      (∀ i c, K i c → safe S T i c) := by
  constructor
  · intro h
    have hs := least_iff.mpr h
    exact ⟨fun i c => (hs.2.1 i c).mp,hs.2.2.2⟩
  · rintro ⟨ha,hk⟩
    apply admits_iff.mpr
    apply compatible_iff.mpr
    rintro _ ⟨i,c,⟨h,rfl⟩ | ⟨k,h,rfl⟩⟩ hp
    · exact h (ha i c hp)
    · exact hk i c k hp h

theorem greatest_policy :
    Admits S T K ↔ Admits S T permissive ∧ (∀ i c, K i c → safe S T i c) := by
  rw [certification_iff,certification_iff (K := permissive)]
  exact ⟨fun h => ⟨⟨h.1,fun _ _ k => k.elim⟩,h.2⟩,fun h => ⟨h.1.1,h.2⟩⟩

/-- The baseline premise also covers the empty family of tests. -/
theorem joint_certification {ι : Type v} (policies : ι → Table) :
    Admits S T (fun i c => ∃ j, policies j i c) ↔
      Admits S T permissive ∧ ∀ j, Admits S T (policies j) := by
  constructor
  · intro h
    exact ⟨(greatest_policy.mp h).1,fun j => h.weaken fun _ _ k => ⟨j,k⟩⟩
  · rintro ⟨h,hs⟩
    exact greatest_policy.mpr ⟨h,fun i c ⟨j,k⟩ => (greatest_policy.mp (hs j)).2 i c k⟩

/-- A genuine failure to interpret the whole language already occurs for
a finite list of its sequents. The named facts are held fixed. -/
theorem finite_test :
    Admits S T K ↔ ∀ rs, Available S rs → Admits (fragment S rs) T K := by
  constructor
  · rintro ⟨d,⟨hp,hd⟩,he,ho,hk⟩ rs hr
    exact ⟨d,⟨hp,fun _ _ h => hd (hr _ h)⟩,he,ho,hk⟩
  · intro h
    apply admits_iff.mpr
    apply compactness.mpr
    intro xs rs q hx hr hf
    obtain ⟨d,hc,hg,hn⟩ := admits_iff.mp (h rs hr)
    exact ⟨d,hc,fun x hmem => hg x (hx x hmem),fun _ e => e.symm ▸ hn q hf⟩

theorem permissive_iff : Reads S actual permissive d ↔ Reading S d :=
  ⟨fun ⟨⟨hp,hc⟩,he,ho,_⟩ => ⟨he,ho,hp,hc⟩,
   fun h => ⟨⟨h.project,h.correct⟩,h.equality,h.objection,fun _ _ k => k.elim⟩⟩

theorem strict_iff : Reads S actual strict d ↔ Reading S d ∧ Certifies S d :=
  ⟨fun ⟨⟨hp,hc⟩,he,ho,hk⟩ => ⟨⟨he,ho,hp,hc⟩,fun i c => hk i c trivial⟩,
   fun ⟨h,k⟩ => ⟨⟨h.project,h.correct⟩,h.equality,h.objection,fun i c _ => k i c⟩⟩

/-- Reformulation of the original positive question without quantifying
over designations. -/
theorem positive_hull_iff :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧
      S.derives (context S) (result S) ∧
      ∀ i c, least S actual (S.eqAt i c) → actual i c) ↔ ordinaryConclusion := by
  rw [← unknown_iff.{u}]
  constructor
  · rintro ⟨L,S,hn,hd,h⟩
    have k : Admits S actual permissive :=
      certification_iff.mpr ⟨h,fun _ _ k => k.elim⟩
    exact ⟨L,S,_,hn,permissive_iff.mp (least_iff.mpr k),hd⟩
  · rintro ⟨L,S,d,hn,hr,hd⟩
    exact ⟨L,S,hn,hd,(certification_iff.mp ⟨d,permissive_iff.mpr hr⟩).1⟩

/-- For the negative question the same least designation must also avoid
every objection to a true comparison. -/
theorem negative_hull_iff :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧
      S.derives (context S) (objection S) ∧
      (∀ i c, least S actual (S.eqAt i c) → actual i c) ∧
      ∀ i c, safe S actual i c) ↔ Machine.P ≠ Machine.NP := by
  rw [← unknown_negative_iff.{u}]
  constructor
  · rintro ⟨L,S,hn,hd,ha,hk⟩
    have k : Admits S actual strict := certification_iff.mpr ⟨ha,fun i c _ => hk i c⟩
    obtain ⟨hr,hc⟩ := strict_iff.mp (least_iff.mpr k)
    exact ⟨L,S,_,hn,hr,hc,hd⟩
  · rintro ⟨L,S,d,hn,hr,hc,hd⟩
    have h := (certification_iff (S := S) (K := strict) (T := actual)).mp
      ⟨d,strict_iff.mpr ⟨hr,hc⟩⟩
    exact ⟨L,S,hn,hd,h.1,fun i c => h.2 i c trivial⟩

end Audit.Arbitrary
