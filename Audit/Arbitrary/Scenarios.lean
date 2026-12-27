import Audit.Arbitrary.Representation

/-!
# Three hypothetical ordinary tables

The two witnesses fix A and B. The implication from the space comparison
to the NP comparison leaves three cases at the ordinary name. We compare
the policies admitted by one and the same system across these cases.
-/
namespace Audit.Arbitrary
open Modal Argument Existence

universe u v
variable {L : Type u} {S : Language L}

inductive Scenario where
  | neither
  | npOnly
  | both
  deriving DecidableEq, Repr

def Scenario.ordinary : Scenario → Comparison → Prop
  | .neither, _ => False
  | .npOnly, .np => True
  | .npOnly, .space => False
  | .both, _ => True

def Scenario.table (s : Scenario) : Table
  | .A, _ => True
  | .B, _ => False
  | .ordinary, c => s.ordinary c

theorem scenario_ext {s t : Scenario} (h : ∀ c, s.ordinary c ↔ t.ordinary c) : s = t := by
  have hp := h .np
  have hq := h .space
  cases s <;> cases t <;> simp_all [Scenario.ordinary]

/-- This characterizes the actual table without deciding which case obtains. -/
theorem actual_case (s : Scenario) :
    actual = s.table ↔ ∀ c, Article.comparisonAt Machine.empty c ↔ s.ordinary c := by
  constructor
  · exact fun h c => Iff.of_eq (congrFun (congrFun h .ordinary) c)
  · intro h
    funext i c
    apply propext
    cases i with
    | ordinary => exact h c
    | A => exact iff_true_intro (Results.positive_A c)
    | B => exact iff_false_intro (Results.negative_B c)

theorem actual_neither :
    actual = Scenario.neither.table ↔ Machine.P ≠ Machine.NP := by
  rw [actual_case]
  constructor
  · exact fun h => (h .np).mp
  · intro h c
    cases c
    · exact iff_false_intro h
    · exact iff_false_intro fun k => h (Compiler.ordinary_iff_space.mpr k).1

theorem actual_npOnly :
    actual = Scenario.npOnly.table ↔ Machine.P = Machine.NP ∧ Machine.P ≠ Machine.PSPACE := by
  rw [actual_case]
  exact ⟨fun h => ⟨(h .np).mpr trivial,(h .space).mp⟩,
    fun h c => by cases c; exact iff_true_intro h.1; exact iff_false_intro h.2⟩

theorem actual_both :
    actual = Scenario.both.table ↔ Article.ordinaryConclusion := by
  rw [actual_case]
  exact ⟨fun h => ⟨(h .np).mpr trivial,(h .space).mpr trivial⟩,
    fun h c => by cases c; exact iff_true_intro h.1; exact iff_true_intro h.2⟩

theorem actual_unique : ∃ s : Scenario, actual = s.table ∧
    ∀ t : Scenario, actual = t.table → t = s := by
  have existsCase : ∃ s : Scenario, actual = s.table := by
    by_cases hp : Machine.P = Machine.NP
    · by_cases hq : Machine.P = Machine.PSPACE
      · exact ⟨.both,actual_both.mpr ⟨hp,hq⟩⟩
      · exact ⟨.npOnly,actual_npOnly.mpr ⟨hp,hq⟩⟩
    · exact ⟨.neither,actual_neither.mpr hp⟩
  obtain ⟨s,hs⟩ := existsCase
  exact ⟨s,hs,fun t ht => scenario_ext fun c =>
    ((actual_case t).mp ht c).symm.trans ((actual_case s).mp hs c)⟩

/-- The two original existential questions leave precisely the middle case
uncovered. The languages need not live in the same universe. -/
theorem gap_iff :
    (¬ ExistsFaithful.{u} ∧ ¬ Reduction.Unknown.ExistsNegative.{v}) ↔
      actual = Scenario.npOnly.table := by
  rw [unknown_iff,Reduction.Unknown.unknown_negative_iff,actual_npOnly]
  constructor
  · rintro ⟨h,k⟩
    have hp := Classical.byContradiction k
    exact ⟨hp,fun hq => h ⟨hp,hq⟩⟩
  · exact fun h => ⟨fun k => h.2 k.2,fun k => k h.1⟩

abbrev Spectrum := Scenario → Prop

/-- W records permissive readings and C records fully certified readings.
Both predicates concern the same consequence relation. -/
def HasSpectra (S : Language L) (W C : Spectrum) : Prop :=
  (∀ s : Scenario, Admits S s.table permissive ↔ W s) ∧
  (∀ s : Scenario, Admits S s.table strict ↔ C s)

def Nested (W C : Spectrum) : Prop := ∀ s, C s → W s

def Endpoints (U : Spectrum) : Prop := U .npOnly → U .neither ∧ U .both

def AtomicConditions (W C : Spectrum) : Prop := Nested W C ∧ Endpoints W ∧ Endpoints C

/-- All maps of the two comparison letters, including those identifying
them, lift to translations preserving the listed operations and sequents. -/
def Reindexes (S : Language L) : Prop :=
  ∀ σ : Comparison → Comparison, ∃ f : L → L,
    (∀ i c, f (S.eqAt i c) = S.eqAt i (σ c)) ∧
    (∀ p, f (S.neg p) = S.neg (f p)) ∧
    (∀ p q, f (S.conj p q) = S.conj (f p) (f q)) ∧
    ∀ ⦃Γ p⦄, S.derives Γ p → S.derives (Γ.map f) (f p)

def AtomSubstitution (R : Logic) : Prop :=
  ∀ σ : Comparison → Comparison, ∀ ⦃Γ p⦄, R Γ p →
    R (Γ.map (Formula.subst (fun c => .atom (σ c)))) (p.subst (fun c => .atom (σ c)))

theorem instance_reindexes {R : Logic} (h : AtomSubstitution R) :
    Reindexes (instanceOf.{u} R) := by
  intro σ
  let τ : Comparison → Statement := fun c => .atom (σ c)
  refine ⟨fun p => ⟨p.down.subst τ⟩,fun _ _ => rfl,fun _ => rfl,fun _ _ => rfl,?_⟩
  intro Γ p hp
  have k := h σ (Γ := Γ.map ULift.down) (p := p.down) hp
  rw [List.map_map] at k
  change R _ (p.down.subst τ)
  simpa only [List.map_map,Function.comp_def] using k

theorem system_reindexes {R : Logic} (h : System R) : Reindexes (instanceOf.{u} R) :=
  instance_reindexes fun σ => h.substitution (fun c => .atom (σ c))

theorem Admits.reindex {T K : Table} (h : Admits S T K) (hr : Reindexes S)
    (σ : Comparison → Comparison) :
    Admits S (fun i c => T i (σ c)) (fun i c => K i (σ c)) := by
  obtain ⟨d,⟨hp,hd⟩,he,ho,hk⟩ := h
  obtain ⟨f,hf,hn,hc,hs⟩ := hr σ
  refine ⟨fun p => d (f p),⟨?_,?_⟩,?_,?_,?_⟩
  · intro p q h
    rw [hc] at h
    exact hp _ _ h
  · intro Γ p h hg
    apply hd (hs h)
    exact fun q hq => by
      obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
      exact hg r hr
  · intro i c
    simp only [hf]
    exact he i (σ c)
  · intro i c h
    rw [hn,hf]
    exact ho i (σ c) h
  · intro i c h k
    rw [hn,hf] at k
    exact hk i (σ c) h k

variable {W C : Spectrum}

theorem HasSpectra.nested (h : HasSpectra S W C) : Nested W C :=
  fun s hs => (h.1 s).mp (greatest_policy.mp ((h.2 s).mpr hs)).1

theorem endpoints_of_reindex (hr : Reindexes S) (k : Prop) (U : Spectrum)
    (h : ∀ s : Scenario, Admits S s.table (fun _ _ => k) ↔ U s) : Endpoints U := by
  intro hm
  have h0 := ((h .npOnly).mpr hm).reindex hr (fun _ => .space)
  have h1 := ((h .npOnly).mpr hm).reindex hr (fun _ => .np)
  have e0 : (fun i (_ : Comparison) => Scenario.npOnly.table i .space) = Scenario.neither.table := by
    funext i c
    cases i <;> rfl
  have e1 : (fun i (_ : Comparison) => Scenario.npOnly.table i .np) = Scenario.both.table := by
    funext i c
    cases i <;> rfl
  rw [e0] at h0
  rw [e1] at h1
  exact ⟨(h .neither).mp h0,(h .both).mp h1⟩

theorem HasSpectra.atomic (h : HasSpectra S W C) (hr : Reindexes S) :
    AtomicConditions W C :=
  ⟨h.nested,endpoints_of_reindex hr False W h.1,endpoints_of_reindex hr True C h.2⟩

end Audit.Arbitrary
