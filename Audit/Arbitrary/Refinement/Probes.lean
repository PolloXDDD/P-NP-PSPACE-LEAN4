import Audit.Arbitrary.Silence

/-!
# Optimal fixed tests for the whole certification policy

A query fixes one of the three hypothetical scenarios and any subset of
the six named entries. Only its intersection with true entries matters.
The separating systems already have regular modal consequence, genuine
possibility and neither of the two outputs from the paper's premises.
We do not require uniform substitution for these lower-bound witnesses.
-/
namespace Audit.Arbitrary.Probes
open Modal Argument Existence Outputs

universe u v

abbrev Query := Scenario × Table
abbrev Key := Scenario × Option (World × Comparison)
abbrev Answer := Query → Prop

def ask {L : Type u} (S : Language L) (q : Query) : Prop :=
  Admits S q.1.table q.2

def single (i : World) (c : Comparison) : Table :=
  fun j a => j = i ∧ a = c

def query (x : Key) : Query :=
  (x.1, match x.2 with
    | none => permissive
    | some (i,c) => single i c)

def normalize (q : Query) : Query :=
  (q.1, fun i c => q.1.table i c ∧ q.2 i c)

def keys : List Key :=
  [(.neither,none), (.neither,some (.A,.np)), (.neither,some (.A,.space)),
   (.npOnly,none), (.npOnly,some (.A,.np)), (.npOnly,some (.A,.space)),
   (.npOnly,some (.ordinary,.np)),
   (.both,none), (.both,some (.A,.np)), (.both,some (.A,.space)),
   (.both,some (.ordinary,.np)), (.both,some (.ordinary,.space))]

def suite := keys.map query

theorem key_iff (s : Scenario) (k : Option (World × Comparison)) :
    (s,k) ∈ keys ↔ match k with
      | none => True
      | some (i,c) => s.table i c := by
  cases k with
  | none => cases s <;> decide
  | some p =>
    cases p with
    | mk i c => cases s <;> cases i <;> cases c <;> simp [keys,Scenario.table,Scenario.ordinary]

theorem single_unique {i j : World} {a b : Comparison} (h : single i a = single j b) :
    i = j ∧ a = b :=
  show single j b i a from h ▸ (show single i a i a from ⟨rfl,rfl⟩)

theorem distinct_from_empty (i : World) (c : Comparison) : single i c ≠ permissive :=
  fun e => show permissive i c from e ▸ (show single i c i c from ⟨rfl,rfl⟩)

theorem query_injective {x y : Key} (h : query x = query y) : x = y := by
  rcases x with ⟨s, _ | ⟨i,c⟩⟩ <;> rcases y with ⟨t, _ | ⟨j,a⟩⟩
  all_goals have e : s = t := congrArg Prod.fst h
  all_goals subst t
  · rfl
  · exact (distinct_from_empty j a (congrArg Prod.snd h.symm)).elim
  · exact (distinct_from_empty i c (congrArg Prod.snd h)).elim
  · obtain ⟨rfl,rfl⟩ := single_unique (i := i) (a := c) (j := j) (b := a) (congrArg Prod.snd h)
    rfl

theorem size : suite.Nodup ∧ suite.length = 12 := by
  refine ⟨?_,by rw [suite,List.length_map]; rfl⟩
  rw [suite,List.nodup_iff_pairwise_ne,List.pairwise_map]
  have hn : keys.Nodup := by decide
  exact hn.imp fun h e => h (query_injective e)

theorem normalized {q : Query} (h : q ∈ suite) : normalize q = q := by
  obtain ⟨⟨s,k⟩,hk,rfl⟩ := List.mem_map.mp h
  have ht := (key_iff s k).mp hk
  refine Prod.ext ?_ ?_
  · rfl
  funext i c
  apply propext
  refine ⟨And.right,fun hp => ⟨?_,hp⟩⟩
  cases k with
  | none => exact False.elim hp
  | some a =>
    rcases a with ⟨j,b⟩
    change i = j ∧ c = b at hp
    obtain ⟨rfl,rfl⟩ := hp
    exact ht

variable {L : Type u} {M : Type v} {S : Language L} {R : Language M}

theorem normalize_iff (S : Language L) (q : Query) :
    ask S (normalize q) ↔ ask S q := by
  refine ⟨?_,fun h => Admits.weaken h (fun _ _ k => k.2)⟩
  intro h
  exact greatest_policy.mpr ⟨(greatest_policy.mp h).1,fun i c k ho ht =>
    (greatest_policy.mp h).2 i c ⟨ht,k⟩ ho ht⟩

/-- One direction of recovery. Positive answers on the suite already
determine inclusion of the two response sets. -/
theorem inclusion (h : ∀ q ∈ suite, ask S q → ask R q) (q : Query) :
    ask S q → ask R q := by
  rintro hx
  rcases q with ⟨s,K⟩
  have hw : Admits R s.table permissive := h (query (s,none))
    (List.mem_map_of_mem ((key_iff s none).mpr trivial)) (greatest_policy.mp hx).1
  apply greatest_policy.mpr
  refine ⟨hw,?_⟩
  intro i c hk ho ht
  have hh : Admits R s.table (single i c) := by
    apply h (query (s,some (i,c))) (List.mem_map_of_mem ((key_iff s _).mpr ht))
    apply Admits.weaken hx
    rintro j a ⟨rfl,rfl⟩
    exact hk
  exact (greatest_policy.mp hh).2 i c ⟨rfl,rfl⟩ ho ht

def Determines (C : Answer → Prop) (qs : List Query) : Prop :=
  ∀ a b, C a → C b → (∀ q ∈ qs, a q ↔ b q) → ∀ q, a q ↔ b q

def arbitrary (a : Answer) : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ a = ask S

def quietRegular (a : Answer) : Prop :=
  ∃ R : Logic, Paraconsistent R ∧ DistinguishesPossibility R ∧
    Regular (instanceOf.{u} R) ∧ Requests.Outputs (instanceOf.{u} R) False False ∧
    a = ask (instanceOf.{u} R)

theorem quiet_arbitrary {a : Answer} (h : quietRegular.{u} a) : arbitrary.{u} a := by
  obtain ⟨R,hp,_,_,_,e⟩ := h
  exact ⟨_,_,instance_nonexplosive hp,e⟩

theorem sufficient {qs : List Query} (cover : suite ⊆ qs.map normalize) :
    Determines arbitrary.{u} qs := by
  rintro _ _ ⟨L,S,_,rfl⟩ ⟨M,R,_,rfl⟩ h q
  have he (k : Query) (hk : k ∈ suite) : ask S k ↔ ask R k := by
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp (cover hk)
    exact (normalize_iff S x).trans ((h _ hx).trans (normalize_iff R x).symm)
  exact ⟨inclusion (fun k hk => (he k hk).mp) q,inclusion (fun k hk => (he k hk).mpr) q⟩

/-- Only one scenario can be active. Its permitted tests are exactly the
subsets of a chosen set of true entries. The gap row removes both outputs
without changing any policy answer. -/
def isolated (s : Scenario) (active : Prop) (allowed : Table) : Row → Prop :=
  fun X => X = (fun _ => True) ∨ X = signs silentModel ∨
    active ∧ X = row s.table (fun i c => ¬ s.table i c ∨ ¬ allowed i c)

def interval (s : Scenario) (active : Prop) (allowed : Table) : Answer :=
  fun q => q.1 = s ∧ active ∧ ∀ i c, s.table i c → q.2 i c → allowed i c

theorem isolated_spec (s : Scenario) (active : Prop) (allowed : Table) :
    ask (instanceOf.{u} (canonical (isolated s active allowed))) = interval s active allowed := by
  funext q
  rcases q with ⟨t,K⟩
  apply propext
  change Admits _ t.table K ↔ t = s ∧ active ∧ _
  rw [canonical_admits]
  constructor
  · intro h
    let X := row s.table (fun i c => ¬ s.table i c ∨ ¬ allowed i c)
    have only (a : Literal) (ha : banned t.table K a) :
        active ∧ Covers t.table X ∧ ¬ X a := by
      obtain ⟨Y,hY,hg,hn⟩ := h a ha
      rcases hY with rfl | rfl | ⟨ha,rfl⟩
      · exact (hn trivial).elim
      · exact (quiet_never_covers silent_quiet (scenario_opposed _) hg).elim
      · exact ⟨ha,hg,hn⟩
    obtain ⟨hon,hg,_⟩ := only (.pos .B .np) id
    have eq : t = s := scenario_ext fun c => ⟨hg (.pos .ordinary c),
      fun k => Classical.byContradiction fun ht => (only (.pos .ordinary c) ht).2.2 k⟩
    subst t
    exact ⟨rfl,hon,fun i c ht hk => Classical.byContradiction fun hn =>
      (only (.neg i c) ⟨hk,ht⟩).2.2 (.inr hn)⟩
  · rintro ⟨rfl,hon,h⟩ a ha
    refine ⟨_,.inr (.inr ⟨hon,rfl⟩),?_,?_⟩
    · rintro (⟨i,c⟩ | ⟨i,c⟩) h'
      · exact h'
      · exact .inl h'
    · cases a with
      | pos i c => exact ha
      | neg i c => exact fun hn => hn.elim (fun k => k ha.2) (fun k => k (h i c ha.2 ha.1))

theorem interval_realized (s : Scenario) (active : Prop) (allowed : Table) :
    quietRegular.{u} (interval s active allowed) := by
  let C := isolated s active allowed
  have ht : namedModels C Pool.test := by
    left
    change signs (display (fun _ => True)) = _
    exact signs_display _
  have hg : Models silentModel .ordinary premises := free_ground _ _ trivial _
  have hm : namedModels C silentModel := .inr (.inl rfl)
  obtain ⟨hp,hd⟩ := modal_of_test ht
  refine ⟨canonical C,hp,hd,canonical_regular C,?_,(isolated_spec s active allowed).symm⟩
  exact ⟨iff_false_intro (fun k => (k silentModel hm .ordinary hg).1),
    iff_false_intro (fun k => k silentModel hm .ordinary hg)⟩

/-- Every essential probe has a pair of witnesses that agree on every
query outside its normalization class. This includes arbitrary group tests. -/
theorem neighbors (k : Query) (hk : k ∈ suite) :
    ∃ a b : Answer, quietRegular.{u} a ∧ quietRegular.{u} b ∧
      a k ∧ ¬ b k ∧ ∀ q, normalize q ≠ k → (a q ↔ b q) := by
  obtain ⟨⟨s,t⟩,ht,rfl⟩ := List.mem_map.mp hk
  cases t with
  | none =>
    refine ⟨_,_,interval_realized s True permissive,interval_realized s False permissive,
      ⟨rfl,trivial,fun _ _ _ h => h⟩,fun k => k.2.1,?_⟩
    intro q e
    refine ⟨fun h => (e ?_).elim,fun h => h.2.1.elim⟩
    refine Prod.ext h.1 ?_
    funext i c
    apply propext
    change (q.1.table i c ∧ q.2 i c) ↔ False
    exact ⟨fun k => h.2.2 i c (h.1 ▸ k.1) k.2,False.elim⟩
  | some z =>
    rcases z with ⟨i,c⟩
    have hx : s.table i c := (key_iff ..).mp ht
    refine ⟨_,_,interval_realized s True (single i c),interval_realized s True permissive,
      ⟨rfl,trivial,fun _ _ _ h => h⟩,fun h => h.2.2 i c hx ⟨rfl,rfl⟩,?_⟩
    intro q e
    refine ⟨fun h => ⟨h.1,trivial,?_⟩,fun h => ⟨h.1,trivial,fun j a hj hh =>
      False.elim (h.2.2 j a hj hh)⟩⟩
    intro j a hj hh
    obtain ⟨rfl,rfl⟩ := h.2.2 j a hj hh
    apply e
    refine Prod.ext h.1 ?_
    funext l b
    apply propext
    change (q.1.table l b ∧ q.2 l b) ↔ single j a l b
    refine ⟨fun k => h.2.2 l b (h.1 ▸ k.1) k.2,?_⟩
    rintro ⟨rfl,rfl⟩
    exact ⟨h.1.symm ▸ hj,hh⟩

theorem necessary {qs : List Query} (h : Determines quietRegular.{u} qs) :
    suite ⊆ qs.map normalize := by
  intro k hk
  obtain ⟨a,b,ha,hb,hk₁,hk₂,he⟩ := neighbors.{u} k hk
  apply Classical.byContradiction
  intro hn
  have same : ∀ q ∈ qs, a q ↔ b q :=
    fun q hq => he q fun e => hn (List.mem_map.mpr ⟨q,hq,e⟩)
  exact hk₂ ((h a b ha hb same k).mp hk₁)

theorem optimal_iff (qs : List Query) :
    (Determines arbitrary.{u} qs ↔ suite ⊆ qs.map normalize) ∧
    (Determines quietRegular.{u} qs ↔ suite ⊆ qs.map normalize) := by
  have weak : Determines arbitrary.{u} qs → Determines quietRegular.{u} qs :=
    fun h a b ha hb => h a b (quiet_arbitrary ha) (quiet_arbitrary hb)
  exact ⟨⟨fun h => necessary (weak h),sufficient⟩,⟨necessary,fun h => weak (sufficient h)⟩⟩

/-- Even if both derivability answers are known in advance to be negative,
no smaller fixed list of certification queries suffices in this class. -/
theorem optimal :
    Determines arbitrary.{u} suite ∧ suite.length = 12 ∧
    ∀ qs, Determines quietRegular.{u} qs → 12 ≤ qs.length := by
  refine ⟨sufficient ?_,size.2,?_⟩
  · exact fun _ h => List.mem_map.mpr ⟨_,h,normalized h⟩
  · intro qs h
    have k := size.1.length_le_of_subset (necessary h)
    rwa [List.length_map,size.2] at k

end Audit.Arbitrary.Probes
