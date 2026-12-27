import Audit.Arbitrary.Refinement.FourSigns

/-!
# What can still be removed after fixing every disputed sequent?

A source rule sends each formula from one name to another with no other
premises. The rules of any structural system form a preorder. Every
smaller preorder is achievable without changing a single derivation
from a context already displaying a dispute, or any reading of a table
whose entries vary with the world.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Outputs

universe u
variable {R S : Logic} {Γ : List Statement} {T K : Table} {i j : World}
  {r : Transport.Arrows}

def Preordered (r : Transport.Arrows) : Prop := (∀ i, r i i) ∧ Transport.Trans r

theorem source_preorder (hs : System R) : Preordered (Connects R) := by
  refine ⟨fun _ _ => hs.consequence.assumption (.head _),?_⟩
  intro a b c hab hbc p
  exact hs.consequence.cut (by simpa using hab p) (hbc p)

/-- One atomic test suffices for an unconditional rule, in either sign. -/
theorem source_positive (hs : System R) (c : Comparison) :
    R [equality i c] (equality j c) ↔ Connects R i j :=
  ⟨fun h p => hs.substitution (fun _ => p) h,fun h => h (.atom c)⟩

theorem source_negative (hs : System R) (c : Comparison) :
    R [separation i c] (separation j c) ↔ Connects R i j := by
  constructor
  · intro h p
    have hp : R [.atW i p] (.neg (.atW i (.neg p))) :=
      hs.extension fun _ _ hm => hm (.atW i p) (.head _)
    have h' : R [.neg (.atW i (.neg p))] (.neg (.atW j (.neg p))) :=
      hs.substitution (fun _ => .neg p) h
    have k := hs.consequence.cut (by simpa using hp) h'
    exact cut_one hs k fun _ _ hm => hm (.neg (.atW j (.neg p))) (.head _)
  · intro h
    have hp : R [separation i c] (.atW i (.neg (.atom c))) :=
      hs.extension fun _ _ hm => hm (separation i c) (.head _)
    have k := hs.consequence.cut (by simpa using hp) (h (.neg (.atom c)))
    exact cut_one hs k fun _ _ hm => hm (.atW j (.neg (.atom c))) (.head _)

theorem from_A (hs : System R) (h : Connects R .A .ordinary) : R premises goal := by
  apply (first_assertion_test hs).mp
  exact hs.consequence.weakening (by simp [barrier,equality]) (h (.atom .np))

theorem from_B (hs : System R) (h : Connects R .B .ordinary) :
    R premises (separation .ordinary .np) := by
  apply (first_objection_test hs).mp
  exact hs.consequence.weakening (by simp [barrier]) ((source_negative hs .np).mpr h)

/-- A disagreement already visible to base entailment, before applying
any extra rule of the system under audit. -/
def Disputed (Γ : List Statement) : Prop :=
  ∃ (a b : World) (p : Statement),
    Entails Γ (.atW a p) ∧ Entails Γ (.neg (.atW b p))

def Varies (T : Table) : Prop :=
  ∃ (i j : World) (c : Comparison), T i c ∧ ¬ T j c

theorem article_disputed : Disputed premises :=
  ⟨.A,.B,.atom .np,choose_equality .np,fun _ _ h => h _ (.tail _ (.tail _ (.head _)))⟩

theorem barrier_disputed : Disputed barrier := ⟨.A,.B,.atom .np,choose_A,choose_B⟩

theorem table_disputed (h : Varies T) :
    Disputed ((listing (baseline T)).map statement) := by
  obtain ⟨a,b,c,ha,hb⟩ := h
  exact ⟨a,b,.atom c,fun M w hm => (models_baseline M w).mp hm (.pos a c) ha,
    fun M w hm => (models_baseline M w).mp hm (.neg b c) hb⟩

def unopposed (r : Transport.Arrows) : Family Comparison := fun M =>
  Transport.models r M ∧ ∀ a b p, Holds M (M.name a) p → ¬ Against M (M.name b) p

theorem unopposed_stable (r : Transport.Arrows) : Stable (unopposed r) := by
  intro V M h σ
  refine ⟨Transport.stable _ M h.1 σ,?_⟩
  intro a b p
  unfold Holds Against
  rw [← eval_subst,← eval_subst]
  exact h.2 a b (p.subst σ)

/-- The true points form the upward cone of the chosen source.
No letter has negative support. -/
def cone (r : Transport.Arrows) (a : World) : Model World Comparison :=
  ⟨triangle,fun b _ => ⟨r a b,False⟩⟩

theorem cone_model (hr : Preordered r) (a : World) : unopposed r (cone r a) := by
  refine ⟨⟨triangle_universal,fun _ _ e => e,fun _ _ e _ => ⟨fun k => hr.2 k e,id⟩⟩,?_⟩
  intro b c p hp hn
  have inc (j : World) := Reports.below_eval (M := cone r a) (w := j) (v := a)
    triangle_universal p (fun _ => ⟨fun _ => hr.1 a,id⟩)
  exact consistent_eval (M := cone r a) (fun _ _ _ => id) p a ((inc b).1 hp) ((inc c).2 hn)

theorem transport_formula {V : Type} {M : Model V Comparison} (hu : Universal M.toFrame)
    (h : ∀ c, Reports.Below (M.val (M.name i) c) (M.val (M.name j) c))
    (p : Statement) : ValidIn M [.atW i p] (.atW j p) :=
  fun _ hm => (Reports.below_eval hu p h).1 (hm _ (.head _))

def trim (R : Logic) (r : Transport.Arrows) : Logic :=
  fun Δ a => R Δ a ∧ Consequence (unopposed r) Δ a

theorem trim_system (hs : System R) (r : Transport.Arrows) : System (trim R r) := by
  obtain ⟨p,q,hn⟩ := hs.nonexplosive
  have ht := semantic_tarski (unopposed r)
  refine ⟨⟨?_,?_,?_⟩,?_,?_,⟨p,q,fun k => hn k.1⟩⟩
  · exact fun _ _ hp => ⟨hs.consequence.assumption hp,ht.assumption hp⟩
  · exact fun _ _ _ e k => ⟨hs.consequence.weakening e k.1,ht.weakening e k.2⟩
  · exact fun _ _ _ e k => ⟨hs.consequence.cut (fun a b => (e a b).1) k.1,
      ht.cut (fun a b => (e a b).2) k.2⟩
  · exact fun σ _ _ k => ⟨hs.substitution σ k.1,semantic_subst (unopposed_stable r) σ k.2⟩
  · exact fun _ _ k => ⟨hs.extension k,fun M _ => k M⟩

theorem trim_modal (hm : DistinguishesPossibility R) (r : Transport.Arrows) :
    DistinguishesPossibility (trim R r) := by
  obtain ⟨p,hp⟩ := hm
  exact ⟨p,fun k => hp k.1⟩

theorem trim_source (hr : Preordered r) :
    Connects (trim R r) i j ↔ Connects R i j ∧ r i j := by
  constructor
  · intro h
    have k := (h (.atom .np)).2 (cone r i) (cone_model hr i) .ordinary
    exact ⟨fun p => (h p).1,k (by simp only [Models,List.forall_mem_singleton]; exact hr.1 i)⟩
  · exact fun h p => ⟨h.1 p,fun _ hm =>
      transport_formula hm.1.1 (hm.1.2.2 i j h.2) p⟩

theorem trim_disputed (h : Disputed Γ) (r : Transport.Arrows) (p : Statement) :
    trim R r Γ p ↔ R Γ p := by
  obtain ⟨a,b,q,ha,hb⟩ := h
  exact ⟨And.left,fun k => ⟨k,fun M hm w hg => (hm.2 a b q (ha M w hg) (hb M w hg)).elim⟩⟩

theorem trim_admits (hs : System R) (r : Transport.Arrows) (hv : Varies T) :
    Admits (instanceOf.{u} (trim R r)) T K ↔ Admits (instanceOf.{u} R) T K := by
  rw [admits_sequents (instance_regular (trim_system hs r)),
    admits_sequents (instance_regular hs)]
  simp only [trim_disputed (table_disputed hv)]

theorem trim_plan (hs : System R) (r : Transport.Arrows) :
    plan (instanceOf.{u} (trim R r)) = plan (instanceOf.{u} R) := by
  rw [plan_eq_iff (normal _),← plan_spec]
  exact fun q => trim_admits hs r ⟨.A,.B,.np,scenario_opposed q.1 .np⟩

/-- Choosing both positive reports, without using the report from B. -/
def selectedA : List Statement := [equality .A .space,equality .A .np]

theorem selection_iff (hs : System R) (c : Comparison) :
    R selectedA (equality .ordinary c) ↔ Connects R .A .ordinary := by
  constructor
  · intro h p
    have k : R [.atW .A p,.atW .A p] (.atW .ordinary p) :=
      hs.substitution (fun _ => p) h
    exact hs.consequence.weakening (by simp) k
  · intro h
    apply hs.consequence.weakening _ ((source_positive hs c).mpr h)
    cases c <;> simp [selectedA]

theorem selection_goal (hs : System R) :
    R selectedA goal ↔ Connects R .A .ordinary := by
  constructor
  · intro h
    exact (selection_iff hs .np).mp (cut_one hs h fun _ _ hg => (hg _ (.head _)).1)
  · intro h
    have a := (selection_iff hs .np).mpr h
    have b := (selection_iff hs .space).mpr h
    have k : R [equality .ordinary .np,equality .ordinary .space] goal :=
      hs.extension fun _ _ hg => ⟨hg _ (.head _),hg _ (.tail _ (.head _))⟩
    apply hs.consequence.cut _ k
    simp only [List.mem_cons,List.not_mem_nil,or_false]
    rintro _ (rfl | rfl)
    · exact a
    · exact b

def SameDisputes (R S : Logic) : Prop :=
  ∀ Γ, Disputed Γ → ∀ p, R Γ p ↔ S Γ p

def SameReadings (R S : Logic) : Prop :=
  ∀ T K, Varies T → (Admits (instanceOf.{u} R) T K ↔ Admits (instanceOf.{u} S) T K)

theorem source_realization (hs : System R) (hm : DistinguishesPossibility R)
    (r : Transport.Arrows) :
    (∃ S : Logic, System S ∧ DistinguishesPossibility S ∧
       (∀ Γ p, S Γ p → R Γ p) ∧ SameDisputes S R ∧ SameReadings.{u} S R ∧ Connects S = r) ↔
    Preordered r ∧ (∀ i j, r i j → Connects R i j) := by
  constructor
  · rintro ⟨S,k,_,inc,_,_,rfl⟩
    exact ⟨source_preorder k,fun _ _ h p => inc _ _ (h p)⟩
  · rintro ⟨hr,inc⟩
    refine ⟨trim R r,trim_system hs _,trim_modal hm _,fun _ _ h => h.1,
      fun _ h => trim_disputed h _,fun _ _ h => trim_admits hs _ h,?_⟩
    funext i j
    exact propext ((trim_source hr).trans ⟨And.right,fun h => ⟨inc _ _ h,h⟩⟩)

/-- Even the entire consequence theory of the paper's premises does not
require any unconditional transfer between distinct names. -/
theorem remove_all_sources (hs : System R) (hm : DistinguishesPossibility R) :
    ∃ S : Logic, System S ∧ DistinguishesPossibility S ∧ SameDisputes S R ∧
      SameReadings.{u} S R ∧ Connects S = Eq ∧
      (∀ p, S premises p ↔ R premises p) ∧ (∀ p, S barrier p ↔ R barrier p) ∧
      (∀ c, ¬ S selectedA (equality .ordinary c)) ∧
      ¬ S [separation .B .np] (separation .ordinary .np) := by
  obtain ⟨S,h,k,_,hd,hr,he⟩ := (source_realization.{u} hs hm Eq).mpr
    ⟨⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩,fun i _ e => e ▸ (source_preorder hs).1 i⟩
  refine ⟨S,h,k,hd,hr,he,hd _ article_disputed,hd _ barrier_disputed,?_,?_⟩
  · intro c
    rw [selection_iff h,he]
    decide
  · rw [source_negative h,he]
    decide

end Audit.Arbitrary.Refinement
