import Audit.Arbitrary.Policies

/-!
# Which derivations can a policy support?

Use the original three-premise context. The two flags ask for the article's
conjunction and the ordinary NP objection, respectively. For each choice
there will be one fixed witness calculus independent of both the truth
table and the policy. Only the reading may depend on them.
-/
namespace Audit.Arbitrary.Requests
open Modal Argument Existence Reduction.Unknown Transport

universe u

variable {L : Type u} {S : Language L} {T K : Table} {P N : Prop}

def Demands (S : Language L) (P N : Prop) : Prop :=
  (P → S.derives (context S) (result S)) ∧
  (N → S.derives (context S) (objection S))

def Possible (T K : Table) (P N : Prop) : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ Admits S T K ∧ Demands S P N

def WithLetters (T K : Table) (P N : Prop) : Prop :=
  ∃ (L : Type u) (S : Language L),
    NonExplosive S ∧ Reindexes S ∧ Admits S T K ∧ Demands S P N

def WithModality (T K : Table) (P N : Prop) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
    Admits (instanceOf.{u} R) T K ∧ Demands (instanceOf.{u} R) P N

theorem context_holds {d : L → Prop} (h : Opposed T) (hr : Reads S T K d) :
    ∀ p ∈ context S, d p := by
  intro p hp
  simp only [context,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl | rfl | rfl
  · exact (hr.2.1 .A .space).mpr (h _).1
  · exact (hr.2.1 .A .np).mpr (h _).1
  · exact hr.2.2.1 .B .np (h _).2

theorem needed (h : Opposed T) (hr : Admits S T K) (hd : Demands S P N) :
    (P → ∀ c, T .ordinary c) ∧ (N → K .ordinary .np → ¬ T .ordinary .np) := by
  obtain ⟨d,hr⟩ := hr
  have hc := context_holds h hr
  constructor
  · intro hp c
    have k := hr.1.1 _ _ (hr.1.2 (hd.1 hp) hc)
    cases c
    · exact (hr.2.1 _ _).mp k.1
    · exact (hr.2.1 _ _).mp k.2
  · exact fun hn hk => hr.2.2.2 .ordinary .np hk (hr.1.2 (hd.2 hn) hc)

theorem needed_all (h : Opposed T) (hr : Admits S T K) (hd : Demands S P N)
    (hs : Reindexes S) :
    (P → ∀ c, T .ordinary c) ∧ (N → ∀ c, K .ordinary c → ¬ T .ordinary c) := by
  refine ⟨(needed h hr hd).1,fun hn c => ?_⟩
  have hc := hr.reindex hs (fun _ => c)
  exact (needed (fun _ => h c) hc hd).2 hn

/-- The bare-language witness moves positive assertions from A and only
the requested NP objection from B. -/
def selective (P N : Prop) : Family Comparison := fun M =>
  (P → ∀ c, (M.val (M.name .A) c).pos → (M.val (M.name .ordinary) c).pos) ∧
  (N → (M.val (M.name .B) .np).neg → (M.val (M.name .ordinary) .np).neg)

theorem selective_modal (P N : Prop) :
    Paraconsistent (Consequence (selective P N)) ∧
    DistinguishesPossibility (Consequence (selective P N)) :=
  modal_of_test ⟨fun _ _ => id,fun _ => id⟩

theorem selective_demands (P N : Prop) :
    Demands (instanceOf.{u} (Consequence (selective P N))) P N := by
  constructor
  · intro hp V M h w hg
    exact ⟨h.1 hp .np (hg _ (.tail _ (.head _))),h.1 hp .space (hg _ (.head _))⟩
  · intro hn V M h w hg
    exact h.2 hn (hg _ (.tail _ (.tail _ (.head _))))

theorem selective_iff (h : Opposed T) :
    Admits (instanceOf.{u} (Consequence (selective P N))) T K ↔
      (P → ∀ c, T .ordinary c) ∧ (N → K .ordinary .np → ¬ T .ordinary .np) := by
  constructor
  · exact fun hr => needed h hr (selective_demands P N)
  · rintro ⟨hp,hn⟩
    let Y : Table := fun i c => ¬ T i c ∨ (N ∧ i = .ordinary ∧ c = .np)
    let M : Model World Comparison := ⟨triangle,fun i c => ⟨T i c,Y i c⟩⟩
    have hm : selective P N M :=
      ⟨fun k c _ => hp k c,fun k _ => .inr ⟨k,rfl,rfl⟩⟩
    apply point_admits hm
    · rintro (⟨i,c⟩ | ⟨i,c⟩) k
      · exact k
      · exact .inl k
    · rintro (⟨i,c⟩ | ⟨i,c⟩) k b
      · exact k b
      · change Y i c at b
        rcases b with he | ⟨n,rfl,rfl⟩
        · exact he k.2
        · exact hn n k.1 k.2

theorem possible_iff (h : Opposed T) :
    Possible.{u} T K P N ↔
      (P → ∀ c, T .ordinary c) ∧ (N → K .ordinary .np → ¬ T .ordinary .np) := by
  constructor
  · exact fun ⟨_,_,_,hr,hd⟩ => needed h hr hd
  · exact fun k => ⟨_,_,instance_nonexplosive (selective_modal P N).1,
      (selective_iff h).mpr k,selective_demands P N⟩

/-- The structural witness transports both signs of both letters along
the selected routes. No derived fact about the ordinary table is built in. -/
def routes (P N : Prop) : Arrows := fun i j =>
  i = j ∨ (j = .ordinary ∧ ((P ∧ i = .A) ∨ (N ∧ i = .B)))

theorem routes_trans (P N : Prop) : Trans (routes P N) := by
  rintro i j k (rfl | ⟨rfl,e⟩) h
  · exact h
  rcases h with rfl | ⟨rfl,_⟩ <;> exact .inr ⟨rfl,e⟩

def uniform (P N : Prop) : Logic := Consequence (models (routes P N))

theorem uniform_demands (P N : Prop) : Demands (instanceOf.{u} (uniform P N)) P N := by
  constructor
  · intro hp V M h w hg
    have e : routes P N .A .ordinary := .inr ⟨rfl,.inl ⟨hp,rfl⟩⟩
    exact ⟨(h.2.2 _ _ e .np).1 (hg _ (.tail _ (.head _))),
      (h.2.2 _ _ e .space).1 (hg _ (.head _))⟩
  · intro hn V M h w hg
    have e : routes P N .B .ordinary := .inr ⟨rfl,.inr ⟨hn,rfl⟩⟩
    exact (h.2.2 _ _ e .np).2 (hg _ (.tail _ (.tail _ (.head _))))

theorem uniform_iff (h : Opposed T) :
    Admits (instanceOf.{u} (uniform P N)) T K ↔
    (P → ∀ c, T .ordinary c) ∧ (N → ∀ c, K .ordinary c → ¬ T .ordinary c) := by
  unfold uniform
  rw [test_iff (realize (routes P N)).2.2 (routes_trans P N)]
  constructor
  · intro k
    exact ⟨fun hp c => (k .A .ordinary (.inr ⟨rfl,.inl ⟨hp,rfl⟩⟩) c).1 (h c).1,
      fun hn c hc ht => (h c).2
        ((k .B .ordinary (.inr ⟨rfl,.inr ⟨hn,rfl⟩⟩) c).2 hc ht)⟩
  · rintro ⟨hp,hn⟩ i j (rfl | ⟨rfl,⟨k,rfl⟩ | ⟨k,rfl⟩⟩) c
    · exact ⟨id,fun _ => id⟩
    · exact ⟨fun _ => hp k c,fun _ _ => (h c).1⟩
    · exact ⟨fun t => ((h c).2 t).elim,fun hc ht => (hn k c hc ht).elim⟩

theorem modal_to_letters (h : WithModality.{u} T K P N) : WithLetters.{u} T K P N := by
  obtain ⟨R,hs,_,hr,hd⟩ := h
  exact ⟨_,instanceOf R,instance_nonexplosive hs.nonexplosive,system_reindexes hs,hr,hd⟩

theorem modal_iff (h : Opposed T) :
    WithModality.{u} T K P N ↔
      (P → ∀ c, T .ordinary c) ∧ (N → ∀ c, K .ordinary c → ¬ T .ordinary c) := by
  constructor
  · intro k
    obtain ⟨_,_,_,hs,hr,hd⟩ := modal_to_letters k
    exact needed_all h hr hd hs
  · intro k
    obtain ⟨hs,hm,_⟩ := realize.{u} (routes P N)
    exact ⟨uniform P N,hs,hm,(uniform_iff h).mpr k,uniform_demands P N⟩

theorem letters_iff (h : Opposed T) :
    WithLetters.{u} T K P N ↔ WithModality.{u} T K P N := by
  constructor
  · exact fun ⟨_,_,_,hs,hr,hd⟩ => (modal_iff h).mpr (needed_all h hr hd hs)
  · exact modal_to_letters

/-- Exact outputs on the three-premise context. An unrequested output must
be underivable. -/
def Outputs (S : Language L) (P N : Prop) : Prop :=
  (S.derives (context S) (result S) ↔ P) ∧
  (S.derives (context S) (objection S) ↔ N)

theorem Outputs.demands (h : Outputs S P N) : Demands S P N := ⟨h.1.mpr,h.2.mpr⟩

theorem test_no {P N : Prop} (hn : ¬ P) :
    models (routes P N) (exampleModel (fun _ => .no) .yes) := by
  refine ⟨triangle_universal,fun _ _ he => he,?_⟩
  rintro i j (rfl | ⟨rfl,⟨k,rfl⟩ | ⟨_,rfl⟩⟩) c
  · exact ⟨id,id⟩
  · exact (hn k).elim
  · exact ⟨id,id⟩

theorem test_yes {P N : Prop} (hn : ¬ N) :
    models (routes P N) (exampleModel (fun _ => .yes) .yes) := by
  refine ⟨triangle_universal,fun _ _ he => he,?_⟩
  rintro i j (rfl | ⟨rfl,⟨_,rfl⟩ | ⟨k,rfl⟩⟩) c
  · exact ⟨id,id⟩
  · exact ⟨id,id⟩
  · exact (hn k).elim

theorem to_selective {V : Type} {M : Model V Comparison} (h : models (routes P N) M) :
    selective P N M :=
  ⟨fun k c => (h.2.2 .A .ordinary (.inr ⟨rfl,.inl ⟨k,rfl⟩⟩) c).1,
   fun k => (h.2.2 .B .ordinary (.inr ⟨rfl,.inr ⟨k,rfl⟩⟩) .np).2⟩

theorem uniform_outputs (P N : Prop) : Outputs (instanceOf.{u} (uniform P N)) P N := by
  refine ⟨⟨?_,(uniform_demands P N).1⟩,⟨?_,(uniform_demands P N).2⟩⟩
  · intro h
    exact Classical.byContradiction fun k =>
      (h _ (test_no (N := N) k) .ordinary (free_ground _ _ trivial _)).1
  · intro h
    exact Classical.byContradiction fun k =>
      h _ (test_yes (P := P) k) .ordinary (free_ground _ _ trivial _)

theorem selective_outputs (P N : Prop) :
    Outputs (instanceOf.{u} (Consequence (selective P N))) P N := by
  refine ⟨⟨?_,(selective_demands P N).1⟩,⟨?_,(selective_demands P N).2⟩⟩
  · intro h
    exact Classical.byContradiction fun k =>
      (h _ (to_selective (test_no (N := N) k)) .ordinary (free_ground _ _ trivial _)).1
  · intro h
    exact Classical.byContradiction fun k =>
      h _ (to_selective (test_yes (P := P) k)) .ordinary (free_ground _ _ trivial _)

/-- Certifying all the sources still leaves the ordinary objection free.
Only a test on the output itself forces its intended negative meaning. -/
theorem negative_policy (K : Table) :
    Possible.{u} actual K False True ↔ (K .ordinary .np → Machine.P ≠ Machine.NP) := by
  rw [possible_iff actual_opposed]
  exact ⟨fun k => k.2 trivial,fun k => ⟨fun hf => hf.elim,fun _ => k⟩⟩

theorem positive_policy (K : Table) :
    WithModality.{u} actual K True False ↔ Article.ordinaryConclusion := by
  rw [modal_iff actual_opposed,← all_ordinary_iff]
  exact ⟨fun k => k.1 trivial,fun k => ⟨fun _ => k,fun hf => hf.elim⟩⟩

theorem joint_policy (K : Table) :
    Possible.{u} actual K True True ↔ Article.ordinaryConclusion ∧ ¬ K .ordinary .np := by
  rw [possible_iff actual_opposed,← all_ordinary_iff]
  exact ⟨fun k => ⟨k.1 trivial,fun a => k.2 trivial a (k.1 trivial _)⟩,
    fun k => ⟨fun _ => k.1,fun _ ha => (k.2 ha).elim⟩⟩

theorem joint_modal_policy (K : Table) :
    WithModality.{u} actual K True True ↔ Article.ordinaryConclusion ∧ OpenAt K .ordinary := by
  rw [modal_iff actual_opposed,← all_ordinary_iff]
  exact ⟨fun k => ⟨k.1 trivial,fun c a => k.2 trivial c a (k.1 trivial _)⟩,
    fun k => ⟨fun _ => k.1,fun _ c ha => (k.2 c ha).elim⟩⟩

/-- One policy separates the arbitrary and substitution-invariant questions
without any assumption about the actual ordinary equalities. -/
theorem space_only :
    let K : Table := fun i c => i = .ordinary ∧ c = .space
    Possible.{u} actual K False True ∧
      (WithLetters.{u} actual K False True ↔ Machine.P ≠ Machine.PSPACE) := by
  intro K
  rw [negative_policy,letters_iff actual_opposed,modal_iff actual_opposed]
  refine ⟨?_,fun h => h.2 trivial .space ⟨rfl,rfl⟩,?_⟩
  · intro h
    cases h.2
  · intro h
    refine ⟨fun k => k.elim,?_⟩
    rintro _ c ⟨_,rfl⟩
    exact h

end Audit.Arbitrary.Requests
