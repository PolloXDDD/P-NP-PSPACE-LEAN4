import Audit.Arbitrary.Separation

/-!
# Directed propagation of signs

A relation on the three names describes an entire signed fragment when its
upward-closed rows are exactly the realizable rows. The certification test
then reduces to comparisons along the arrows. A two-model construction
proves exactness even when the individual models must carry a common sign.
-/
namespace Audit.Arbitrary.Transport
open Modal Argument Existence

universe u
variable {L : Type u} {S : Language L}

abbrev Arrows := World → World → Prop

def Up (r : Arrows) (P : Table) : Prop := ∀ i j, r i j → ∀ c, P i c → P j c

def Flows (r : Arrows) (X : Row) : Prop :=
  ∀ i j, r i j → ∀ c,
    (X (.pos i c) → X (.pos j c)) ∧ (X (.neg i c) → X (.neg j c))

def Exact (S : Language L) (r : Arrows) : Prop :=
  ∀ X, Realizes S X ↔ Flows r X

def Trans (r : Arrows) : Prop := ∀ ⦃i j k⦄, r i j → r j k → r i k

/-- Positive truth goes forward. At a certified destination it must also
reflect back to every source that can send it an objection. -/
def Test (r : Arrows) (T K : Table) : Prop :=
  ∀ i j, r i j → ∀ c, (T i c → T j c) ∧ (K j c → T j c → T i c)

variable {r : Arrows} {T K : Table} {X : Row}

theorem row_iff {P N : Table} : Flows r (row P N) ↔ Up r P ∧ Up r N :=
  ⟨fun h => ⟨fun i j e c => (h i j e c).1,fun i j e c => (h i j e c).2⟩,
   fun h i j e c => ⟨h.1 i j e c,h.2 i j e c⟩⟩

theorem test_iff (h : Exact S r) (ht : Trans r) : Admits S T K ↔ Test r T K := by
  rw [admits_rows]
  constructor
  · rintro ⟨N,hr,hn,hk⟩ i j e c
    obtain ⟨hp,hq⟩ := row_iff.mp ((h _).mp hr)
    exact ⟨hp i j e c,fun k hj => Classical.byContradiction fun hi =>
      hk j c k (hq i j e c (hn i c hi)) hj⟩
  · intro t
    let N : Table := fun j c => ¬ T j c ∨ ∃ i, r i j ∧ ¬ T i c
    refine ⟨N,(h _).mpr (row_iff.mpr ⟨fun i j e c => (t i j e c).1,?_⟩),
      fun _ _ => Or.inl,?_⟩
    · intro i j e c k
      rcases k with hn | ⟨a,ha,hn⟩
      · exact .inr ⟨i,e,hn⟩
      · exact .inr ⟨a,ht ha e,hn⟩
    · rintro j c k (hn | ⟨i,e,hn⟩) hj
      · exact hn hj
      · exact hn ((t i j e c).2 k hj)

/-- The two completions fill one sign uniformly. Their intersection on
named signs is precisely the original row, including any gaps. -/
def fill (X : Row) (b : Bool) : Model World Comparison :=
  ⟨triangle,fun i c => if b then ⟨True,X (.neg i c)⟩ else ⟨X (.pos i c),True⟩⟩

def Captures (D : Family Comparison) (r : Arrows) : Prop :=
  (∀ {V : Type} (M : Model V Comparison), D M → Flows r (signs M)) ∧
    ∀ X, Flows r X → ∀ b, D (fill X b)

theorem fill_flows (h : Flows r X) (b : Bool) :
    Flows r (signs (fill X b)) := by
  intro i j e c
  cases b
  · exact ⟨(h i j e c).1,id⟩
  · exact ⟨id,(h i j e c).2⟩

theorem exact_of_models {D : Family Comparison} (h : Captures D r) :
    Exact (instanceOf.{u} (Consequence D)) r := by
  intro X
  constructor
  · rintro ⟨d,hd,hx⟩ i j e c
    have move (a b : Literal) (k : ∀ {V : Type} (M : Model V Comparison), D M →
        signs M a → signs M b) (ha : X a) : X b := by
      apply (hx b).mp
      have step : (instanceOf.{u} (Consequence D)).derives
          [form (instanceOf.{u} (Consequence D)) a] (form (instanceOf.{u} (Consequence D)) b) := by
        intro V M hm w hg
        have hp := hg _ (.head _)
        rw [form_down,signs_iff] at hp ⊢
        exact k M hm hp
      exact hd.2 step (fun _ hu => (List.mem_singleton.mp hu).symm ▸ (hx a).mpr ha)
    exact ⟨move _ _ (fun M hm => (h.1 M hm i j e c).1),
      move _ _ (fun M hm => (h.1 M hm i j e c).2)⟩
  · intro hx
    have hs (b : Bool) : SoundIn (Consequence D) (fill X b) :=
      fun _ _ k => k _ (h.2 X hx b)
    have hd (b : Bool) := closed_point.{u} (hs b) .ordinary
    refine ⟨_,closed_intersection hd,?_⟩
    intro a
    simp only [form_down,signs_iff]
    cases a with
    | pos i c =>
      exact ⟨fun t => t false,fun k b => by cases b; exact k; trivial⟩
    | neg i c =>
      exact ⟨fun t => t true,fun k b => by cases b; trivial; exact k⟩

/-- The rules may specify only direct links. Closure sees their paths. -/
inductive Reach (r : Arrows) (i : World) : World → Prop where
  | refl : Reach r i i
  | next {j k} : Reach r i j → r j k → Reach r i k

theorem reach_trans (r : Arrows) : Trans (Reach r) := by
  intro i j k h g
  induction g with
  | refl => exact h
  | next _ e ih => exact .next ih e

theorem flows_paths : Flows (Reach r) X ↔ Flows r X := by
  constructor
  · exact fun h i j e => h i j (.next .refl e)
  · intro h i j path c
    induction path with
    | refl => exact ⟨id,id⟩
    | next _ e ih => exact ⟨(h _ _ e c).1 ∘ ih.1,(h _ _ e c).2 ∘ ih.2⟩

theorem Exact.paths (h : Exact S r) : Exact S (Reach r) :=
  fun X => (h X).trans flows_paths.symm

theorem path_test (h : Exact S r) : Admits S T K ↔ Test (Reach r) T K :=
  test_iff h.paths (reach_trans r)

def propagate (r : Arrows) (X : Row) : Row :=
  row (fun j c => ∃ i, Reach r i j ∧ X (.pos i c))
    (fun j c => ∃ i, Reach r i j ∧ X (.neg i c))

theorem propagate_flows (r : Arrows) (X : Row) : Flows r (propagate r X) := by
  intro i j e c
  exact ⟨fun ⟨w,p,k⟩ => ⟨w,.next p e,k⟩,fun ⟨w,p,k⟩ => ⟨w,.next p e,k⟩⟩

/-- Every forced sign has a single source of the same polarity and letter. -/
theorem visible_path (h : Exact S r) (X : Row) (a : Literal) :
    visible S X a ↔ propagate r X a := by
  rw [visible_iff]
  constructor
  · intro k
    apply k _ ((h _).mpr (propagate_flows r X))
    rintro (⟨i,c⟩ | ⟨i,c⟩) ha <;> exact ⟨i,.refl,ha⟩
  · intro k Y hy hg
    have hf := (h.paths _).mp hy
    cases a with
    | pos i c =>
      obtain ⟨w,p,u⟩ := k
      exact (hf w i p c).1 (hg _ u)
    | neg i c =>
      obtain ⟨w,p,u⟩ := k
      exact (hf w i p c).2 (hg _ u)

theorem literal_path (hs : Regular S) (h : Exact S r) (Γ : List Literal) (a : Literal) :
    S.derives (Γ.map (form S)) (form S a) ↔ propagate r (· ∈ Γ) a := by
  rw [← visible_path h,visible_iff,literal_iff hs]

/-- Every directed relation has such a realization, without any need
for the worlds on an arrow to coincide. -/
def models (r : Arrows) : Family Comparison := fun M =>
  Universal M.toFrame ∧ Pool.Distinct M.toFrame ∧ Flows r (signs M)

theorem generated (r : Arrows) : Captures (models r) r :=
  ⟨fun _ h => h.2.2,fun _ h b => ⟨triangle_universal,fun _ _ he => he,fill_flows h b⟩⟩

theorem stable (r : Arrows) : Stable (models r) := by
  intro V M h σ
  refine ⟨h.1,h.2.1,?_⟩
  intro i j e c
  exact Reports.below_eval h.1 (w := M.name i) (v := M.name j) (σ c) (h.2.2 i j e)

theorem realize (r : Arrows) :
    System (Consequence (models r)) ∧ DistinguishesPossibility (Consequence (models r)) ∧
      Exact (instanceOf.{u} (Consequence (models r))) r := by
  have ht : models r Pool.test :=
    ⟨Pool.four_universal,Pool.four_distinct,fun _ _ _ _ => ⟨id,id⟩⟩
  obtain ⟨hp,hm⟩ := modal_of_test ht
  exact ⟨semantic_system (stable _) hp,hm,exact_of_models (generated _)⟩

end Audit.Arbitrary.Transport
