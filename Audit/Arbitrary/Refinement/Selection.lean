import Audit.Arbitrary.Refinement.SourceRules

/-!
# Choosing A or B alone, with all disputed answers fixed

Every feasible modal profile has a realizer where each available output
comes from its corresponding single source. Either direct inference can
then be removed independently without altering the disputed theory.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Outputs

universe u
variable {R : Logic} {x : Plan} {G H J A B : Prop} {i j : World}

structure Record (R : Logic) (x : Plan) (G H J : Prop) : Prop where
  system : System R
  modal : DistinguishesPossibility R
  policy : plan (instanceOf.{u} R) = x
  positive : R premises goal ↔ G
  negative : R premises (separation .ordinary .np) ↔ H
  second : R premises (separation .ordinary .space) ↔ J

theorem Record.exactSigns (h : Record.{u} R x G H J) : FourSigns.{u} x G G H J :=
  ⟨R,h.system,h.modal,h.policy,(each_iff_goal h.system .np).trans h.positive,
    (each_iff_goal h.system .space).trans h.positive,h.negative,h.second⟩

theorem record_iff : FourSigns.{u} x G G H J ↔ ∃ R, Record.{u} R x G H J := by
  refine ⟨?_,fun ⟨_,h⟩ => h.exactSigns⟩
  rintro ⟨R,hs,hm,he,hp,_,hh,hj⟩
  exact ⟨R,hs,hm,he,(each_iff_goal hs .np).symm.trans hp,hh,hj⟩

theorem Record.trimmed (h : Record.{u} R x G H J) (r : Transport.Arrows) :
    Record.{u} (trim R r) x G H J :=
  ⟨trim_system h.system _,trim_modal h.modal _,(trim_plan h.system _).trans h.policy,
    (trim_disputed article_disputed _ _).trans h.positive,
    (trim_disputed article_disputed _ _).trans h.negative,
    (trim_disputed article_disputed _ _).trans h.second⟩

theorem Record.sources (h : Record.{u} R x G H J) :
    (Connects R .A .ordinary → G) ∧ (Connects R .B .ordinary → H) :=
  ⟨fun k => h.positive.mp (from_A h.system k),fun k => h.negative.mp (from_B h.system k)⟩

/-- An arrow shared by all live components acts on all formulas. -/
theorem shared_source (h : ∀ s, x.live s → arrow x s i j) : Connects (logic x) i j := by
  rintro p V M (hm | ⟨s,k,hm,_⟩)
  · exact transport_formula hm.1 (hm.2.2 i j trivial) p
  · exact transport_formula hm.1 (hm.2.2 i j (h s k)) p

theorem island_source (i j : World) : Connects islandLogic i j := by
  rintro p V M (hm | ⟨hm,_⟩)
  · exact fun _ _ => (isolated_eval hm p j).1
  · exact transport_formula hm.1 (hm.2.2 i j trivial) p

theorem unrestricted_source {r : Transport.Arrows} (h : r i j) :
    Connects (Consequence (Transport.models r)) i j :=
  fun p _ _ hm => transport_formula hm.1 (hm.2.2 _ _ h) p

def Selectable (x : Plan) (G H J : Prop) : Prop :=
  ∃ R, Record.{u} R x G H J ∧ (G → Connects R .A .ordinary) ∧ (H → Connects R .B .ordinary)

theorem live_choice (hx : ModalPlan x) (h : Bounds x G H) (he : Extra x G H J)
    (hl : ¬ Inactive x) (ho : G ∨ H) :
    Record.{u} (logic x) x G H J ∧ (G → Connects (logic x) .A .ordinary) ∧
    (H → Connects (logic x) .B .ordinary) := by
  obtain ⟨hs,hm⟩ := logic_system x
  have hp := model_plan.{u} hx.1.1 (modal_adequate hx)
  have a : G → Connects (logic x) .A .ordinary :=
    fun g => shared_source fun s k => (output_arrows h s k).1 g
  have b : H → Connects (logic x) .B .ordinary :=
    fun k => shared_source fun s l => (output_arrows h s l).2 k
  refine ⟨⟨hs,hm,hp,⟨?_,fun g => from_A hs (a g)⟩,⟨?_,fun k => from_B hs (b k)⟩,?_⟩,a,b⟩
  · intro hg
    apply Classical.byContradiction
    intro ng
    have hn := ho.resolve_left ng
    have hw : (plan (instanceOf.{u} (logic x))).live .neither := hp.symm ▸ h.2.1 hn ng
    exact ((lower_iff hs (from_B hs (b hn))).mp hw) hg
  · intro hn
    apply Classical.byContradiction
    intro nh
    have g := ho.resolve_right nh
    have hu : x.live .both := Classical.byContradiction fun k =>
      hl fun s l => k ((h.1.1 g s l) ▸ l)
    have hc : Admits (instanceOf.{u} (logic x)) Scenario.both.table strict := by
      rw [clean_iff,hp]
      exact ⟨hu,h.2.2 g nh hu⟩
    exact ((upper_iff hs (from_A hs (a g))).mp hc).1 hn
  · refine iff_of_false (fun k => hl ?_) fun j => hl (he j).2.2
    rw [← hp]
    exact inactive_of_source (second_objection_forces hs k).2.2

theorem selectable_live (hx : ModalPlan x) (h : Bounds x G H) (he : Extra x G H J)
    (hl : ¬ Inactive x) (ho : G ∨ H) : Selectable.{u} x G H J :=
  ⟨_,live_choice hx h he hl ho⟩

theorem selectable_inactive (hx : x.Normal) (hl : Inactive x) (hg : G)
    (he : Extra x G H J) : Selectable.{u} x G H J := by
  by_cases hj : J
  · obtain ⟨hs,hm⟩ := island_system
    obtain ⟨g,h,b⟩ := second_objection_forces hs island_second
    exact ⟨_,⟨hs,hm,inactive_eq (normal _) (inactive_of_source @b) hx hl,
      iff_of_true g hg,iff_of_true h (he hj).2.1,iff_of_true island_second hj⟩,
      fun _ => island_source _ _,fun _ => island_source _ _⟩
  by_cases hh : H
  · obtain ⟨hs,hm,g,h,b,j⟩ := agreement_answers
    exact ⟨_,⟨hs,hm,inactive_eq (normal _) (inactive_of_source @b) hx hl,
      iff_of_true g hg,iff_of_true h hh,iff_of_false j hj⟩,
      fun _ => unrestricted_source trivial,fun _ => unrestricted_source trivial⟩
  · obtain ⟨hs,hm,_⟩ := Transport.realize.{u} broadcast
    have nj : ¬ broadcastLogic premises (separation .ordinary .space) :=
      fun k => broadcast_negative_fails (second_objection_forces hs k).2.1
    exact ⟨_,⟨hs,hm,inactive_eq (normal _) (inactive_of_source @broadcast_block) hx hl,
      iff_of_true broadcast_positive hg,iff_of_false broadcast_negative_fails hh,
      iff_of_false nj hj⟩,fun _ => unrestricted_source (Or.inr rfl),fun k => (hh k).elim⟩

theorem selectable_iff : Selectable.{u} x G H J ↔ FourSigns.{u} x G G H J := by
  refine ⟨fun ⟨_,h,_⟩ => h.exactSigns,fun h => ?_⟩
  by_cases k : G ∨ H
  · obtain ⟨_,ha,he⟩ := (four_signs_iff _ _ _ _ _).mp h
    obtain ⟨hx,hd⟩ := (modal_joint_iff _ _ _).mp ha
    by_cases hl : Inactive x
    · exact selectable_inactive hx.1.1 hl
        (k.elim id fun hn => Classical.byContradiction fun ng => hl _ (hd.2.1 hn ng)) he
    · exact selectable_live hx hd he hl k
  · obtain ⟨R,hr⟩ := record_iff.mp h
    exact ⟨R,hr,fun g => (k (Or.inl g)).elim,fun n => (k (Or.inr n)).elim⟩

/-- The only optional edges end at 0. The other off-diagonal edges are absent. -/
def toZero (A B : Prop) : Transport.Arrows := fun i j =>
  i = j ∨ (j = .ordinary ∧ ((i = .A ∧ A) ∨ (i = .B ∧ B)))

theorem toZero_preorder (A B : Prop) : Preordered (toZero A B) := by
  refine ⟨fun _ => Or.inl rfl,?_⟩
  rintro i j k (rfl | ⟨rfl,_⟩) e
  · exact e
  · have hk : k = .ordinary := by
      rcases e with rfl | ⟨h,_⟩
      · rfl
      · exact h
    subst k
    exact .inr ⟨rfl,by assumption⟩

def Selects (R : Logic) (A B : Prop) : Prop :=
  (R selectedA goal ↔ A) ∧ (R [separation .B .np] (separation .ordinary .np) ↔ B)

theorem selects_toZero (hs : System R) (he : Connects R = toZero A B) : Selects R A B := by
  rw [Selects,selection_goal hs,source_negative hs,he]
  simp [toZero]

/-- The outer witness is fixed before the two source decisions. Thus
all four choices, when feasible, preserve exactly the same consequences
of every disputed context, not just the four answers recorded at 0. -/
theorem independent_selection (h : FourSigns.{u} x G G H J) :
    ∃ R, Record.{u} R x G H J ∧ ∀ A B : Prop, (A → G) → (B → H) →
      ∃ S, Record.{u} S x G H J ∧ SameDisputes S R ∧ SameReadings.{u} S R ∧
        Connects S = toZero A B ∧ Selects S A B := by
  obtain ⟨R,hr,ha,hb⟩ := selectable_iff.mpr h
  refine ⟨R,hr,?_⟩
  intro a b ka kb
  have ht := toZero_preorder a b
  have inc : ∀ i j, toZero a b i j → Connects R i j := by
    rintro i j (rfl | ⟨rfl,(⟨rfl,hg⟩ | ⟨rfl,hh⟩)⟩)
    · exact (source_preorder hr.system).1 _
    · exact ha (ka hg)
    · exact hb (kb hh)
  have he : Connects (trim R (toZero a b)) = toZero a b := by
    funext i j
    exact propext ((trim_source ht).trans ⟨And.right,fun k => ⟨inc _ _ k,k⟩⟩)
  exact ⟨_,hr.trimmed _,fun _ ht' => trim_disputed ht' _,fun _ _ k => trim_admits hr.system _ k,
    he,selects_toZero (trim_system hr.system _) he⟩

def SourceProfile (x : Plan) (G H J A B : Prop) : Prop :=
  ∃ R, Record.{u} R x G H J ∧ Selects R A B

theorem source_profiles (x : Plan) (G H J A B : Prop) :
    SourceProfile.{u} x G H J A B ↔ FourSigns.{u} x G G H J ∧ (A → G) ∧ (B → H) := by
  constructor
  · rintro ⟨R,h,a,b⟩
    exact ⟨h.exactSigns,fun k => h.sources.1 ((selection_goal h.system).mp (a.mpr k)),
      fun k => h.sources.2 ((source_negative h.system _).mp (b.mpr k))⟩
  · rintro ⟨h,a,b⟩
    obtain ⟨_,_,k⟩ := independent_selection h
    obtain ⟨S,hs,_,_,_,e⟩ := k A B a b
    exact ⟨S,hs,e⟩

def sourceCodes (g h j a b : Bool) : List Code :=
  if imp a g && imp b h then signedCodes g g h j else []

theorem source_spec (c : Code) (g h j a b : Bool) :
    c ∈ sourceCodes g h j a b ↔ SourceProfile.{u} c.decode g h j a b := by
  rw [source_profiles,← signed_spec.{u},sourceCodes]
  split
  · rename_i k
    simp only [Bool.and_eq_true,imp_spec] at k
    exact ⟨fun hm => ⟨hm,k⟩,And.left⟩
  · rename_i k
    simp only [Bool.and_eq_true,imp_spec] at k
    exact iff_of_false (List.not_mem_nil) (fun h => k h.2)

theorem source_unique (g h j a b : Bool) : (sourceCodes g h j a b).Nodup := by
  unfold sourceCodes
  split
  · exact signed_unique _ _ _ _
  · exact .nil

def sourceBreakdown (j : Bool) : List Nat :=
  [(breakdown (sourceCodes false false j)).sum,(breakdown (sourceCodes true false j)).sum,
   (breakdown (sourceCodes false true j)).sum,(breakdown (sourceCodes true true j)).sum]

theorem source_count :
    sourceBreakdown false = [23,4,14,12] ∧ sourceBreakdown true = [0,0,0,4] ∧
    (sourceBreakdown false).sum + (sourceBreakdown true).sum = 57 := by
  have h := modal_by_output
  simp only [breakdown,List.cons.injEq] at h
  simp [sourceBreakdown,breakdown,sourceCodes,signedCodes,imp,h.1,h.2.1,h.2.2.1,h.2.2.2.1]

end Audit.Arbitrary.Refinement
