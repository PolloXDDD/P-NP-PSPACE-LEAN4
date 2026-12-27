import Audit.Arbitrary.Observation.Backward

/-!
# Sharpness when neither ordinary report is present

Two constructions are needed. Without a permitted B-to-A edge a gap
at zero removes both derivations. With that edge, the remaining policy
map is already realized by a pure transmission calculus.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument Existence Refinement Outputs

universe u
variable {x : Plan} {G H J : Prop} {i j : World}

def Optimal (x : Plan) (G H J : Prop) : Prop :=
  ∃ R, Record.{u} R x G H J ∧ ∀ i j, Limit x G H i j → Connects R i j

def gapFamily (x : Plan) : Family Comparison := fun M =>
  family x M ∨ (quiet M ∧ Transport.models Transport.outward M)

def gapSystem (x : Plan) : Logic := Consequence (gapFamily x)

theorem gap_model (x : Plan) : gapFamily x silentModel := by
  refine .inr ⟨silent_quiet,triangle_universal,fun _ _ e => e,?_⟩
  rintro i j (rfl | rfl) c
  · exact ⟨id,id⟩
  · exact ⟨fun e => e.elim,fun e => e.elim⟩

theorem gap_structural (x : Plan) : System (gapSystem x) ∧ DistinguishesPossibility (gapSystem x) := by
  have st : Stable (gapFamily x) := by
    rintro V M (h | ⟨h,k⟩) σ
    · exact .inl (family_stable _ M h σ)
    · exact .inr ⟨quiet_stable M h σ,Transport.stable _ M k σ⟩
  obtain ⟨hp,hm⟩ := modal_of_test (D := gapFamily x)
    (Or.inl (Or.inl ⟨Pool.four_universal,Pool.four_distinct,fun _ _ _ _ => ⟨id,id⟩⟩))
  exact ⟨semantic_system st hp,hm⟩

theorem gap_plan (hx : ModalPlan x) : plan (instanceOf.{u} (gapSystem x)) = x := by
  apply Eq.trans _ (model_plan.{u} hx.1.1 (modal_adequate hx))
  rw [plan_eq_iff (normal _),← plan_spec]
  rintro ⟨s,K⟩
  unfold Probes.ask
  rw [admits_sequents (instance_regular (gap_structural x).1),
    admits_sequents (instance_regular (logic_system x).1)]
  constructor
  · intro k a ha hr
    apply k a ha
    rintro V M (h | ⟨h,_⟩) w hg
    · exact hr M h w hg
    · exact (quiet_never_covers h (scenario_opposed s) ((models_baseline M w).mp hg)).elim
  · exact fun k a ha hr => k a ha fun M h => hr M (.inl h)

theorem no_edge_outward (ne : ¬ Limit x False False .B .A) (k : Limit x False False i j) :
    Transport.outward i j := by
  cases i with
  | ordinary => exact .inr rfl
  | B =>
    cases j with
    | B => exact .inl rfl
    | A => exact (ne k).elim
    | ordinary => exact (k.2.2.1 rfl rfl).elim
  | A =>
    cases j with
    | A => exact .inl rfl
    | ordinary => exact (k.2.1 rfl rfl).elim
    | B =>
      have empty : Inactive x := fun s h => (k.1.1 s h .np).1 trivial
      exact (ne ⟨⟨fun s h => (empty s h).elim,fun g => g.elim⟩,fun h => (by cases h),
        fun _ h => (by cases h),fun _ _ _ s h => (empty s h).elim⟩).elim

theorem gap_optimal (hx : ModalPlan x) (ne : ¬ Limit x False False .B .A) :
    Optimal.{u} x False False False := by
  obtain ⟨hs,hm⟩ := gap_structural x
  have h : Models silentModel .ordinary premises := free_ground _ _ trivial _
  have ng : ¬ gapSystem x premises goal := fun k => (k silentModel (gap_model x) _ h).1
  have nn : ¬ gapSystem x premises (separation .ordinary .np) :=
    fun k => k silentModel (gap_model x) _ h
  have nj : ¬ gapSystem x premises (separation .ordinary .space) :=
    fun k => k silentModel (gap_model x) _ h
  refine ⟨_,⟨hs,hm,gap_plan hx,iff_false_intro ng,iff_false_intro nn,iff_false_intro nj⟩,?_⟩
  rintro a b k p V M (hc | ⟨_,ht⟩)
  · exact shared_source k.1.1 p M hc
  · exact transport_formula ht.1 (ht.2.2 a b (no_edge_outward ne k)) p

/-- Keep the shared arrows except for nonidentity arrows entering zero. -/
def outwardPart (x : Plan) : Transport.Arrows := fun i j =>
  Shared x i j ∧ (j = .ordinary → i = .ordinary)

theorem outward_preorder (x : Plan) : Preordered (outwardPart x) := by
  refine ⟨fun _ => ⟨fun _ _ _ => ⟨id,id⟩,id⟩,?_⟩
  intro a b c h k
  exact ⟨fun s l z =>
    ⟨(k.1 s l z).1 ∘ (h.1 s l z).1,(h.1 s l z).2 ∘ (k.1 s l z).2⟩,h.2 ∘ k.2⟩

theorem limit_outward (h : Limit x False False i j) : outwardPart x i j := by
  refine ⟨h.1.1,?_⟩
  intro e
  cases i
  · rfl
  · exact (h.2.1 rfl e).elim
  · exact (h.2.2.1 rfl e).elim

theorem outward_live (hx : ModalPlan x) (ba : Limit x False False .B .A)
    {s : Scenario} {K : Table} (h : Transport.Test (outwardPart x) s.table K) : x.live s := by
  have ha : ¬ Inactive x := by
    intro k
    have e : outwardPart x .A .B :=
      ⟨fun t ht => (k _ ht).elim,fun e => by cases e⟩
    exact (h .A .B e .np).1 trivial
  by_cases hu : x.live .both
  · have noA : ¬ x.allows .both .A .np :=
      fun k => (hx.1.1 .both .B .np ((ba.1.1 .both hu .np).2 k)).2
    have zo := ba.2.2.2 rfl rfl id .both hu .np trivial
    have mid := (hx.1.1 _ _ _ (hx.2.2.1 zo noA)).1
    cases s with
    | neither => exact (hx.1.2.1 mid).1
    | npOnly => exact mid
    | both => exact hu
  · have lo (t : Scenario) (e : x.live t) : t = .neither := by
      cases t with
      | neither => rfl
      | npOnly => exact (hu (hx.1.2.1 e).2).elim
      | both => exact (hu e).elim
    have ob : outwardPart x .ordinary .B := by
      refine ⟨?_,fun _ => rfl⟩
      intro t ht
      have e := lo t ht
      subst t
      exact fun c => ⟨id,fun k => ((hx.1.1 _ _ c k).2).elim⟩
    have k := (h .ordinary .B ob .np).1
    cases s with
    | neither => exact Classical.byContradiction fun e => ha fun t ht => e (lo t ht ▸ ht)
    | npOnly => exact (k trivial).elim
    | both => exact (k trivial).elim

theorem outward_policy (hx : ModalPlan x) (ba : Limit x False False .B .A)
    (s : Scenario) (K : Table) :
    Transport.Test (outwardPart x) s.table K ↔ x.accepts (s,K) := by
  constructor
  · intro h
    have hl := outward_live hx ba h
    refine ⟨hl,?_⟩
    intro i c ht hk
    cases i with
    | ordinary => exact ba.2.2.2 rfl rfl id s hl c ht
    | A => exact ((h _ _ (limit_outward ba) c).2 hk ht).elim
    | B => exact ht.elim
  · intro h i j e c
    have f := e.1 s h.1 c
    exact ⟨f.1,fun k t => (hx.1.1 s i c (f.2 (h.2 j c t k))).2⟩

def lowPoint : Model World Comparison :=
  ⟨triangle,fun i _ => if i = .ordinary then .neither else .both⟩

theorem low_model (x : Plan) : Transport.models (outwardPart x) lowPoint := by
  refine ⟨triangle_universal,fun _ _ e => e,?_⟩
  intro a b h c
  by_cases e : b = .ordinary
  · have k := h.2 e
    subst a b
    exact ⟨id,id⟩
  · cases b <;> first | contradiction | exact ⟨fun _ => trivial,fun _ => trivial⟩

theorem low_context : Models lowPoint .ordinary premises := by
  intro p h
  simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl <;> exact trivial

theorem outward_optimal (hx : ModalPlan x) (ba : Limit x False False .B .A) :
    Optimal.{u} x False False False := by
  obtain ⟨hs,hm,he⟩ := Transport.realize.{u} (outwardPart x)
  refine ⟨_,⟨hs,hm,?_,?_,?_,?_⟩,fun _ _ e => unrestricted_source (limit_outward e)⟩
  · rw [plan_eq_iff hx.1.1]
    rintro ⟨s,K⟩
    exact (Transport.test_iff he (outward_preorder x).2).trans (outward_policy hx ba s K)
  · exact iff_false_intro (fun k => (k lowPoint (low_model x) _ low_context).1)
  · exact iff_false_intro (fun k => k lowPoint (low_model x) _ low_context)
  · exact iff_false_intro (fun k => k lowPoint (low_model x) _ low_context)

theorem optimal_exists (h : FourSigns.{u} x G G H J) : Optimal.{u} x G H J := by
  by_cases k : G ∨ H
  · obtain ⟨R,hR,a⟩ := maximum_reports h k
    exact ⟨R,hR,fun i j e => a i j e.1⟩
  have ng : ¬ G := fun g => k (.inl g)
  have nh : ¬ H := fun n => k (.inr n)
  obtain ⟨_,hm,he⟩ := (four_signs_iff _ _ _ _ _).mp h
  have nj : ¬ J := fun j => ng (he j).1
  have hx := ((modal_joint_iff _ _ _).mp hm).1
  rw [propext (iff_false_intro ng),propext (iff_false_intro nh),propext (iff_false_intro nj)]
  by_cases ba : Limit x False False .B .A
  · exact outward_optimal hx ba
  · exact gap_optimal hx ba

/-- All allowed arrows coexist, and the pointwise test therefore
automatically defines a preorder on every feasible profile. -/
theorem maximum_network (h : FourSigns.{u} x G G H J) :
    Network.{u} x G H J (Limit x G H) ∧ Preordered (Limit x G H) := by
  obtain ⟨R,k,m⟩ := optimal_exists h
  have e : Connects R = Limit x G H := by
    funext i j
    exact propext ⟨network_limit k,m i j⟩
  exact ⟨⟨R,k,e⟩,e ▸ source_preorder k.system⟩

/-- Simultaneous classification of all policy answers, four signed
conclusions and the entire direct transmission relation. -/
theorem network_iff (x : Plan) (G H J : Prop) (r : Transport.Arrows) :
    Network.{u} x G H J r ↔ FourSigns.{u} x G G H J ∧ Preordered r ∧
      ∀ i j, r i j → Limit x G H i j := by
  constructor
  · rintro ⟨R,k,rfl⟩
    exact ⟨k.exactSigns,source_preorder k.system,fun _ _ => network_limit k⟩
  · rintro ⟨h,hr,hk⟩
    obtain ⟨R,k,m⟩ := optimal_exists h
    refine ⟨_,k.trimmed r,?_⟩
    funext i j
    exact propext ((trim_source hr).trans ⟨And.right,fun t => ⟨m _ _ (hk _ _ t),t⟩⟩)

/-- One fixed full disputed theory serves every permitted preorder. -/
theorem common_theory (h : FourSigns.{u} x G G H J) :
    ∃ R, Record.{u} R x G H J ∧ Connects R = Limit x G H ∧
      ∀ r, Network.{u} x G H J r → ∃ S, Record.{u} S x G H J ∧ Connects S = r ∧
        SameDisputes S R ∧ SameReadings.{u} S R := by
  obtain ⟨R,k,e⟩ := (maximum_network h).1
  refine ⟨R,k,e,?_⟩
  intro r hv
  obtain ⟨_,hr,hm⟩ := (network_iff _ _ _ _ _).mp hv
  rw [← e] at hm
  refine ⟨_,k.trimmed r,?_,fun _ h' => trim_disputed h' r,fun _ _ h' => trim_admits k.system r h'⟩
  funext i j
  exact propext ((trim_source hr).trans ⟨And.right,fun t => ⟨hm _ _ t,t⟩⟩)

end Audit.Arbitrary.Observation
