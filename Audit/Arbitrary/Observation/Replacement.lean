import Audit.Arbitrary.Observation.Reduction

/-!
# Contextual replacement in regular and unrestricted systems

The canonical quotient only merges terms that have the same effect
under every visible occurrence. For regular systems it suffices to
compare the corresponding unary sequents in those positions.
-/
namespace Audit.Arbitrary.Observation

universe u
variable {L : Type u} {S : Language L} {C : Collection} {D : Rules}
  {p q : Term}

theorem agreement_of_views (h : D = consequence C)
    (e : ∀ X, C X → (X p ↔ X q)) : Agree C D p q := by
  subst D
  refine ⟨e,fun Γ => ?_,fun Γ Δ z => ?_⟩
  · exact ⟨fun k Y hy a => (e Y hy).mp (k Y hy a),
      fun k Y hy a => (e Y hy).mpr (k Y hy a)⟩
  · have he (Y : Theory) (hy : C Y) :
        (∀ a ∈ Γ ++ p :: Δ, Y a) ↔ (∀ a ∈ Γ ++ q :: Δ, Y a) := by
      simp only [List.forall_mem_append,List.forall_mem_cons,e Y hy]
    exact ⟨fun k Y hy a => k Y hy ((he Y hy).mpr a),
      fun k Y hy a => k Y hy ((he Y hy).mp a)⟩

def Interchange (D : Rules) (p q : Term) : Prop :=
  ∀ f, Position f → D [f p] (f q) ∧ D [f q] (f p)

theorem consequence_alias (h : D = consequence C) :
    Alias C D p q ↔ Interchange D p q := by
  constructor
  · intro k f hf
    rw [h]
    exact ⟨fun _ hy a => ((k f hf).1 _ hy).mp (a _ (.head _)),
      fun _ hy a => ((k f hf).1 _ hy).mpr (a _ (.head _))⟩
  · intro k f hf
    apply agreement_of_views h
    have e := k f hf
    rw [h] at e
    exact fun _ hy => ⟨fun a => e.1 _ hy (by simpa using a),fun a => e.2 _ hy (by simpa using a)⟩

theorem regular_alias (h : Regular S) :
    Alias (views S) (direct S) p q ↔ Interchange (direct S) p q :=
  consequence_alias (regular_direct h)

theorem regular_generated (h : Regular S) : Generated (views S) (direct S) := by
  intro X
  constructor
  · exact fun k => ⟨projects_view k,fun _ _ e => direct_sound S _ _ e _ k,
      fun _ _ e => e.here.1 X k⟩
  · rintro ⟨_,k,_⟩
    rw [regular_direct h] at k
    exact (views_admissible S).1 X k

theorem regular_image (h : Regular S) :
    let U := factor (views S) (direct S)
    views U = views S ∧ direct U = direct S ∧
      (∀ a b, interpret U a = interpret U b ↔ Interchange (direct S) a b) := by
  refine ⟨factor_views (regular_generated h),factor_direct _ _,?_⟩
  intro a b
  rw [factor_interpret,same_image,regular_alias h]

/-- The quotient can be essential for a representation without any extra
formula. Here all terms denote a single object and no rule is available. -/
def merged : Language Unit :=
  ⟨fun _ _ => (),id,fun _ _ => (),fun _ _ => False⟩

theorem merged_covered : Covered merged :=
  fun z => ⟨.claim .A .np,by cases z; rfl⟩

theorem quotient_matters :
    NonExplosive merged ∧ Generated (views merged) (direct merged) ∧
      views (bare (direct merged)) ≠ views merged := by
  refine ⟨⟨(),(),id⟩,covered_generated merged_covered,?_⟩
  let X : Theory := fun a => a = .claim .A .np
  have hx : views (bare (direct merged)) X := by
    apply (bare_views _ _).mpr
    exact ⟨fun _ _ h => (by cases h),fun _ _ h => False.elim h⟩
  intro e
  rw [e] at hx
  have k := views_respect hx (.claim .A .np) (.claim .B .np) rfl
  cases k.mp rfl

end Audit.Arbitrary.Observation
