import Audit.Arbitrary.Refinement.Probes
import Audit.Arbitrary.Catalog

/-!
# All certification policies of a single system

One scenario is either unavailable or has a largest effective policy.
We record only the true entries in that policy. The same data will be
classified together with exact derivability answers for the two outputs.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes

universe u v

structure Plan where
  live : Spectrum
  allows : Scenario → Table

def Plan.Normal (x : Plan) : Prop :=
  ∀ s i c, x.allows s i c → x.live s ∧ s.table i c

def Plan.accepts (x : Plan) : Answer :=
  fun q => x.live q.1 ∧ ∀ i c, q.1.table i c → q.2 i c → x.allows q.1 i c

variable {L : Type u} {M : Type v} {S : Language L} {R : Language M}
  {x y : Plan} {s t : Scenario} {i : World} {c : Comparison} {σ : Comparison → Comparison}

def plan (S : Language L) : Plan :=
  ⟨fun s => Admits S s.table permissive,
    fun s i c => s.table i c ∧ Admits S s.table (single i c)⟩

theorem normal (S : Language L) : (plan S).Normal :=
  fun _ _ _ h => ⟨(greatest_policy.mp h.2).1,h.1⟩

theorem plan_spec (S : Language L) : ask S = (plan S).accepts := by
  funext q
  apply propext
  rcases q with ⟨s,K⟩
  constructor
  · intro h
    refine ⟨(greatest_policy.mp h).1,fun i c ht hk => ⟨ht,Admits.weaken h ?_⟩⟩
    rintro j a ⟨rfl,rfl⟩
    exact hk
  · intro h
    exact greatest_policy.mpr ⟨h.1,fun i c hk hn ht =>
      (greatest_policy.mp (h.2 i c ht hk).2).2 i c ⟨rfl,rfl⟩ hn ht⟩

theorem Plan.permits (x : Plan) (s : Scenario) :
    x.accepts (s,permissive) ↔ x.live s :=
  ⟨And.left,fun h => ⟨h,fun _ _ _ k => k.elim⟩⟩

theorem Plan.one (hx : x.Normal) (s : Scenario) (i : World) (c : Comparison) :
    s.table i c ∧ x.accepts (s,single i c) ↔ x.allows s i c := by
  refine ⟨fun h => h.2.2 i c h.1 ⟨rfl,rfl⟩,fun h => ⟨(hx s i c h).2,(hx s i c h).1,?_⟩⟩
  rintro j a _ ⟨rfl,rfl⟩
  exact h

theorem plan_ext (hx : x.Normal) (hy : y.Normal)
    (h : ∀ q, x.accepts q ↔ y.accepts q) : x = y := by
  have hl : x.live = y.live :=
    funext fun s => propext ((x.permits s).symm.trans ((h _).trans (y.permits s)))
  have ha : x.allows = y.allows := by
    funext s i c
    apply propext
    rw [← Plan.one hx,← Plan.one hy,h]
  cases x
  cases y
  exact Plan.mk.injEq _ _ _ _ |>.mpr ⟨hl,ha⟩

theorem plan_eq_iff (hx : x.Normal) :
    plan S = x ↔ ∀ q, ask S q ↔ x.accepts q := by
  rw [plan_spec]
  exact ⟨fun h => h ▸ fun _ => Iff.rfl,plan_ext (normal _) hx⟩

/-- The least row, with an objection everywhere certification is unavailable. -/
def Plan.record (x : Plan) (s : Scenario) (σ : Comparison → Comparison) : Row :=
  row (fun i c => s.table i (σ c)) (fun i c => ¬ x.allows s i (σ c))

theorem record_least (hs : (plan S).live s) (a : Literal) :
    (plan S).record s id a ↔ least S s.table (form S a) := by
  have h := least_iff.mpr hs
  cases a with
  | pos i c => exact (h.2.1 i c).symm
  | neg i c =>
    constructor
    · intro hn
      apply Classical.byContradiction
      intro k
      apply hn
      refine ⟨Classical.byContradiction fun ht => k (h.2.2.1 i c ht),_,h.1,h.2.1,h.2.2.1,?_⟩
      rintro j a ⟨rfl,rfl⟩ e
      exact (k e).elim
    · exact fun hn k => (greatest_policy.mp k.2).2 i c ⟨rfl,rfl⟩ hn k.1

/-- A closed designation covering all six requirements must include
each objection missing from the greatest effective policy. -/
theorem forced {d : L → Prop} (hd : Closed S d) (ht : (plan S).live t)
    (hg : ∀ a, baseline t.table a → d (form S a))
    (miss : ¬ d (form S (.neg i c))) : (plan S).allows t i c := by
  apply Classical.byContradiction
  intro k
  apply miss
  apply hd.contains _ ((record_least ht (.neg i c)).mp k)
  rw [required_eq]
  rintro _ ⟨a,ha,rfl⟩
  exact hg a ha

def Maps (S : Language L) (D : Renamings) : Prop :=
  ∀ σ, D σ → ∃ f : L → L,
    (∀ i c, f (S.eqAt i c) = S.eqAt i (σ c)) ∧
    (∀ p, f (S.neg p) = S.neg (f p)) ∧
    (∀ p q, f (S.conj p q) = S.conj (f p) (f q)) ∧
    ∀ ⦃Γ p⦄, S.derives Γ p → S.derives (Γ.map f) (f p)

theorem identity_maps (S : Language L) : Maps S onlyId := by
  rintro _ (rfl : _ = id)
  exact ⟨id,fun _ _ => rfl,fun _ => rfl,fun _ _ => rfl,by simp⟩

theorem all_maps (h : Reindexes S) : Maps S allMaps := fun σ _ => h σ

theorem change_record {D : Renamings} (hm : Maps S D) (hσ : D σ)
    (hs : (plan S).live s) : Realizes S ((plan S).record s σ) := by
  obtain ⟨f,ha,hn,hc,hr⟩ := hm σ hσ
  let d := least S s.table
  have hd : Closed S d := (least_iff.mpr hs).1
  refine ⟨fun p => d (f p),⟨?_,?_⟩,?_⟩
  · intro p q h
    rw [hc] at h
    exact hd.1 _ _ h
  · intro Γ p h hg
    apply hd.2 (hr h)
    intro q hq
    obtain ⟨r,he,rfl⟩ := List.mem_map.mp hq
    exact hg _ he
  · intro a
    cases a with
    | pos i c =>
      simp only [form,ha]
      exact (record_least hs (.pos i (σ c))).symm
    | neg i c =>
      simp only [form,hn,ha]
      exact (record_least hs (.neg i (σ c))).symm

/-- A change of letters may turn the least row for s into a row covering
all requirements of t without preserving the table itself. -/
def Coherent (D : Renamings) (x : Plan) : Prop :=
  ∀ s t σ, D σ → x.live s → x.live t → Covers t.table (x.record s σ) →
    ∀ i c, x.allows s i (σ c) → x.allows t i c

theorem coherent {D : Renamings} (hm : Maps S D) : Coherent D (plan S) := by
  intro s t σ hσ hs ht hg i c ha
  obtain ⟨d,hd,hx⟩ := change_record hm hσ hs
  exact forced hd ht (fun a h => (hx _).mpr (hg a h)) (fun k => (hx _).mp k ha)

def Plain (x : Plan) : Prop := x.Normal ∧ Coherent onlyId x

def Atomic (x : Plan) : Prop := x.Normal ∧ Endpoints x.live ∧ Coherent allMaps x

theorem plain_plan (S : Language L) : Plain (plan S) :=
  ⟨normal S,coherent (identity_maps S)⟩

theorem atomic_plan (h : Reindexes S) : Atomic (plan S) :=
  ⟨normal S,endpoints_of_reindex h False (plan S).live (fun _ => Iff.rfl),coherent (all_maps h)⟩

theorem cover_iff (hx : x.Normal) :
    Covers t.table (x.record s σ) ↔
    (∀ c, t.ordinary c → s.ordinary (σ c)) ∧
    (∀ c, x.allows s .ordinary (σ c) → t.ordinary c) := by
  constructor
  · exact fun h => ⟨fun c => h (.pos .ordinary c),fun c k =>
      Classical.byContradiction fun ht => h (.neg .ordinary c) ht k⟩
  · rintro ⟨hp,hn⟩ (⟨i,c⟩ | ⟨i,c⟩) h
    · cases i
      · exact hp c h
      · trivial
      · exact h.elim
    · cases i
      · exact fun k => h (hn c k)
      · exact (h trivial).elim
      · exact fun k => h (hx s _ _ k).2

end Audit.Arbitrary.Refinement
