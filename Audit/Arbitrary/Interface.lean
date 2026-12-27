import Audit.Arbitrary.Certification

/-!
# The twelve signed observations

A row records the designations of the six assertions and the six objections.
Rows can have gaps or gluts. The set of realizable rows hides intermediate
formulas but retains exactly the information needed to test readings.
-/
namespace Audit.Arbitrary
open Modal Argument Existence

universe u v
variable {L : Type u} {M : Type v} (S : Language L)

inductive Literal where
  | pos (i : World) (c : Comparison)
  | neg (i : World) (c : Comparison)
  deriving DecidableEq, Repr

abbrev Row := Literal → Prop

def row (P N : Table) : Row
  | .pos i c => P i c
  | .neg i c => N i c

def form : Literal → L
  | .pos i c => S.eqAt i c
  | .neg i c => S.neg (S.eqAt i c)

/-- Exact agreement, including the signs that are absent. -/
def Realizes (X : Row) : Prop :=
  ∃ d, Closed S d ∧ ∀ a, d (form S a) ↔ X a

def inputs (X : Row) (p : L) : Prop := ∃ a, X a ∧ p = form S a

/-- The visible part of closure in the full language. -/
def visible (X : Row) (a : Literal) : Prop := Hull S (inputs S X) (form S a)

/-- A Moore family is closed under intersections, including the empty one. -/
def Moore (C : Row → Prop) : Prop :=
  ∀ D : Row → Prop, (∀ X, D X → C X) → C (fun a => ∀ X, D X → X a)

variable {S} {X Y : Row} {a : Literal}

theorem visible_iff :
    visible S X a ↔ ∀ Y, Realizes S Y → (∀ b, X b → Y b) → Y a := by
  constructor
  · rintro h Y ⟨d,hd,hy⟩ k
    apply (hy a).mp
    apply hd.contains (G := inputs S X) _ h
    rintro _ ⟨b,hb,rfl⟩
    exact (hy b).mpr (k b hb)
  · intro h
    exact h (visible S X) ⟨_,hull_closed S (inputs S X),fun _ => Iff.rfl⟩
      (fun b hb => .seed ⟨b,hb,rfl⟩)

theorem realizes_iff : Realizes S X ↔ ∀ a, visible S X a → X a := by
  constructor
  · exact fun h b k => visible_iff.mp k X h (fun _ => id)
  · exact fun h => ⟨_,hull_closed S (inputs S X),fun b =>
      ⟨h b,fun hb => .seed ⟨b,hb,rfl⟩⟩⟩

theorem realizes_moore (S : Language L) : Moore (Realizes S) := by
  intro D h
  apply realizes_iff.mpr
  exact fun _ hv Y hy => visible_iff.mp hv Y (h Y hy) (fun _ k => k Y hy)

theorem admits_rows {T K : Table} :
    Admits S T K ↔ ∃ N, Realizes S (row T N) ∧
      (∀ i c, ¬ T i c → N i c) ∧ (∀ i c, K i c → N i c → ¬ T i c) := by
  constructor
  · rintro ⟨d,hd,he,ho,hk⟩
    refine ⟨fun i c => d (S.neg (S.eqAt i c)),⟨d,hd,?_⟩,ho,hk⟩
    rintro (⟨i,c⟩ | ⟨i,c⟩)
    · exact he i c
    · exact Iff.rfl
  · rintro ⟨N,⟨d,hd,h⟩,ho,hk⟩
    exact ⟨d,hd,fun i c => h (.pos i c),
      fun i c hn => (h (.neg i c)).mpr (ho i c hn),
      fun i c k hp => hk i c k ((h (.neg i c)).mp hp)⟩

theorem admits_congr {R : Language M} (h : ∀ X, Realizes S X ↔ Realizes R X)
    (T K : Table) : Admits S T K ↔ Admits R T K := by
  simp only [admits_rows,h]

/-- Each context generates a closed theory containing all its members.
This requires the relevant instances of assumption, cut and projection. -/
def Regular (S : Language L) : Prop :=
  ∀ Γ, Closed S (S.derives Γ) ∧ ∀ p ∈ Γ, S.derives Γ p

theorem regular_iff :
    Regular S ↔ ∀ Γ p, S.derives Γ p ↔ Hull S (· ∈ Γ) p := by
  constructor
  · exact fun h Γ _ => ⟨fun hp => .step hp (fun _ hx => .seed hx),
      (h Γ).1.contains (h Γ).2⟩
  · intro h Γ
    have he : S.derives Γ = Hull S (· ∈ Γ) := funext fun p => propext (h Γ p)
    rw [he]
    exact ⟨hull_closed _ _,fun _ hp => .seed hp⟩

theorem instance_regular_of {R : Logic} (ht : Tarski R)
    (he : ∀ ⦃Γ p⦄, Entails Γ p → R Γ p) :
    Regular (instanceOf.{u} R) := by
  intro Γ
  refine ⟨⟨?_,?_⟩,fun _ hq => ht.assumption (List.mem_map_of_mem hq)⟩
  · intro p q hp
    have hl : R [.conj p.down q.down] p.down := he fun _ _ hΓ =>
      (holds_conj ..).mp (hΓ _ (.head _)) |>.1
    have hr : R [.conj p.down q.down] q.down := he fun _ _ hΓ =>
      (holds_conj ..).mp (hΓ _ (.head _)) |>.2
    have ha : ∀ z ∈ [Formula.conj p.down q.down], R (Γ.map ULift.down) z := by
      intro z hz
      obtain rfl := List.mem_singleton.mp hz
      exact hp
    exact ⟨ht.cut ha hl,ht.cut ha hr⟩
  · intro Δ p hp hd
    apply ht.cut _ hp
    intro q hq
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
    exact hd r hr

theorem instance_regular {R : Logic} (h : System R) :
    Regular (instanceOf.{u} R) :=
  instance_regular_of h.consequence h.extension

/-- Hidden proofs may use any formulas. For a regular relation, rows still
determine *direct* derivability for every signed list and signed target. -/
theorem literal_iff (h : Regular S) (Γ : List Literal) (a : Literal) :
    S.derives (Γ.map (form S)) (form S a) ↔
      ∀ X, Realizes S X → (∀ b ∈ Γ, X b) → X a := by
  constructor
  · rintro hp X ⟨d,hd,hx⟩ hg
    apply (hx a).mp
    apply hd.2 hp
    intro q hq
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hq
    exact (hx b).mpr (hg b hb)
  · intro k
    let d := S.derives (Γ.map (form S))
    exact k (fun b => d (form S b)) ⟨d,(h _).1,fun _ => Iff.rfl⟩
      (fun _ hb => (h _).2 _ (List.mem_map_of_mem hb))

/-- A single list covers all visible signs. -/
def literals : List Literal :=
  [.pos .A .np, .pos .A .space, .pos .B .np, .pos .B .space,
   .pos .ordinary .np, .pos .ordinary .space,
   .neg .A .np, .neg .A .space, .neg .B .np, .neg .B .space,
   .neg .ordinary .np, .neg .ordinary .space]

theorem literals_complete (a : Literal) : a ∈ literals := by
  cases a with
  | pos i c | neg i c => cases i <;> cases c <;> decide

theorem literals_size : literals.Nodup ∧ literals.length = 12 := by decide

/-- The definition is classical because the input row is an arbitrary predicate. -/
noncomputable def listing (X : Row) : List Literal := by
  classical
  exact literals.filter (fun a => decide (X a))

theorem mem_listing : a ∈ listing X ↔ X a := by
  simp [listing,literals_complete]

theorem listing_test (h : Regular S) (X : Row) :
    Realizes S X ↔ ∀ b, S.derives ((listing X).map (form S)) (form S b) → X b := by
  simp only [literal_iff h,mem_listing,← visible_iff,← realizes_iff]

theorem literal_equivalence {R : Language M} (hs : Regular S) (hr : Regular R) :
    (∀ X, Realizes S X ↔ Realizes R X) ↔
    ∀ Γ : List Literal, ∀ a,
      S.derives (Γ.map (form S)) (form S a) ↔ R.derives (Γ.map (form R)) (form R a) := by
  constructor
  · intro h Γ b
    simp only [literal_iff hs,literal_iff hr,h]
  · intro h X
    rw [listing_test hs,listing_test hr]
    simp only [h]

end Audit.Arbitrary
