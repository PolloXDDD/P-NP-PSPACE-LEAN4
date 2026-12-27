import Audit.Arbitrary.Closure

/-!
# Finite obstructions

We can restrict both the designated inputs and the original sequents.
The language, the connectives and the two mandatory projections stay fixed.
There is no computability hypothesis on formulas or on derivability.
-/
namespace Audit.Arbitrary

universe u
variable {L : Type u} (S : Language L)

abbrev Sequent (L : Type u) := List L × L

/-- Retain exactly the listed sequents. A separate hypothesis checks that
each of them is available in the original system. -/
def fragment (rs : List (Sequent L)) : Language L :=
  { S with derives := fun Γ p => (Γ,p) ∈ rs }

def Available (rs : List (Sequent L)) : Prop :=
  ∀ r ∈ rs, S.derives r.1 r.2

variable {S} {G F : L → Prop} {p : L}
variable {xs ys : List L} {rs ss : List (Sequent L)}

theorem fragment_mono (h : Hull (fragment S rs) (· ∈ xs) p)
    (hx : xs ⊆ ys) (hr : rs ⊆ ss) : Hull (fragment S ss) (· ∈ ys) p := by
  induction h with
  | seed h => exact .seed (hx h)
  | left _ ih => exact .left ih
  | right _ ih => exact .right ih
  | step h _ ih => exact .step (hr h) ih

theorem fragment_sound (h : Hull (fragment S rs) (· ∈ xs) p)
    (hx : ∀ x ∈ xs, G x) (hr : Available S rs) : Hull S G p := by
  induction h with
  | seed h => exact .seed (hx _ h)
  | left _ ih => exact .left ih
  | right _ ih => exact .right ih
  | step h _ ih => exact .step (hr _ h) ih

/-- Collect the supports for all premises of one step. Lists allow both
permutations and duplicates without a decidable equality assumption. -/
theorem gather_supports (Γ : List L)
    (ih : ∀ q ∈ Γ, ∃ (xs : List L) (rs : List (Sequent L)), (∀ x ∈ xs, G x) ∧ Available S rs ∧
      Hull (fragment S rs) (· ∈ xs) q) :
    ∃ (xs : List L) (rs : List (Sequent L)), (∀ x ∈ xs, G x) ∧ Available S rs ∧
      ∀ q ∈ Γ, Hull (fragment S rs) (· ∈ xs) q := by
  induction Γ with
  | nil => exact ⟨[],[],by simp,by simp [Available],by simp⟩
  | cons q Γ tail =>
    obtain ⟨xs,rs,hx,hr,hq⟩ := ih q (.head _)
    obtain ⟨ys,ss,hy,hs,ht⟩ := tail (fun p hp => ih p (.tail _ hp))
    refine ⟨xs ++ ys,rs ++ ss,?_,?_,?_⟩
    · exact fun x h => (List.mem_append.mp h).elim (hx x) (hy x)
    · exact fun r h => (List.mem_append.mp h).elim (hr r) (hs r)
    · intro p hp
      cases hp with
      | head => exact fragment_mono hq (List.subset_append_left ..) (List.subset_append_left ..)
      | tail _ h =>
        exact fragment_mono (ht _ h) (List.subset_append_right ..) (List.subset_append_right ..)

theorem finite_support (h : Hull S G p) :
    ∃ (xs : List L) (rs : List (Sequent L)), (∀ x ∈ xs, G x) ∧ Available S rs ∧ Hull (fragment S rs) (· ∈ xs) p := by
  induction h with
  | @seed p h =>
    exact ⟨[p],[],by simpa using h,by simp [Available],.seed (.head _)⟩
  | left _ ih =>
    obtain ⟨xs,rs,hx,hr,h⟩ := ih
    exact ⟨xs,rs,hx,hr,.left h⟩
  | right _ ih =>
    obtain ⟨xs,rs,hx,hr,h⟩ := ih
    exact ⟨xs,rs,hx,hr,.right h⟩
  | @step Γ p h _ ih =>
    obtain ⟨xs,rs,hx,hr,hs⟩ := gather_supports Γ ih
    refine ⟨xs,(Γ,p) :: rs,hx,?_,.step (List.Mem.head _) ?_⟩
    · intro r hmem
      cases hmem with
      | head => exact h
      | tail _ k => exact hr r k
    · exact fun q hq => fragment_mono (hs q hq) (List.Subset.refl _)
        (fun _ hm => .tail _ hm)

/-- Satisfiability of all finite tests implies a single global designation.
It suffices to test one forbidden output at a time. -/
theorem compactness :
    Compatible S G F ↔ ∀ (xs : List L) (rs : List (Sequent L)) (q : L),
      (∀ x ∈ xs, G x) → Available S rs → F q →
        Compatible (fragment S rs) (· ∈ xs) (· = q) := by
  simp only [compatible_iff]
  constructor
  · rintro h xs rs q hx hr hf _ rfl hp
    exact h _ hf (fragment_sound hp hx hr)
  · intro h q hf hp
    obtain ⟨xs,rs,hx,hr,k⟩ := finite_support hp
    exact h xs rs q hx hr hf q rfl k

theorem finite_obstruction :
    ¬ Compatible S G F ↔ ∃ (xs : List L) (rs : List (Sequent L)) (q : L),
      (∀ x ∈ xs, G x) ∧ Available S rs ∧ F q ∧ Hull (fragment S rs) (· ∈ xs) q := by
  rw [conflict_iff]
  constructor
  · rintro ⟨q,hq,h⟩
    obtain ⟨xs,rs,hx,hr,k⟩ := finite_support h
    exact ⟨xs,rs,q,hx,hr,hq,k⟩
  · exact fun ⟨_,_,q,hx,hr,hq,k⟩ => ⟨q,hq,fragment_sound k hx hr⟩

end Audit.Arbitrary
