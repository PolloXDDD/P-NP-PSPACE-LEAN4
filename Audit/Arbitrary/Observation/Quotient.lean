import Audit.Arbitrary.Observation.Identities

/-!
# Exact criterion for dispensing with the extra formula

The quotient uses the largest equivalence compatible with every observed
designation, conclusion and premise position. There is no quantification
over alternative logics in the criterion.
-/
namespace Audit.Arbitrary.Observation

universe u v
variable {L : Type u} {S : Language L} {C : Collection} {D : Rules}

def Generated (C : Collection) (D : Rules) : Prop :=
  ∀ X, C X ↔ Projects X ∧ satisfies D X ∧ Respects (Alias C D) X

theorem covered_generated (hs : Covered S) : Generated (views S) (direct S) := by
  intro X
  constructor
  · intro hx
    exact ⟨projects_view hx,fun _ _ k => direct_sound S _ _ k _ hx,
      fun _ _ e => e.here.1 X hx⟩
  · rintro ⟨hp,hd,he⟩
    exact (covered_views hs _).mpr ⟨hp,hd,fun _ _ k => he _ _ (kernel_alias k)⟩

abbrev Carrier (C : Collection) (D : Rules) := Quotient (aliases C D)

def image (C : Collection) (D : Rules) : Term → Carrier C D := Quotient.mk (aliases C D)

theorem same_image {p q : Term} : image C D p = image C D q ↔ Alias C D p q :=
  ⟨fun h => Quotient.exact h,fun h => Quotient.sound h⟩

/-- Change the representatives of an entire premise list. Order,
multiplicity and the preceding list are left intact. -/
theorem replace_premises {Γ Δ : List Term} (e : Γ.map (image C D) = Δ.map (image C D))
    (ys : List Term) (p : Term) : D (ys ++ Γ) p ↔ D (ys ++ Δ) p := by
  induction Γ generalizing Δ ys with
  | nil =>
    cases Δ
    · exact Iff.rfl
    · cases e
  | cons a Γ ih =>
    cases Δ with
    | nil => cases e
    | cons b Δ =>
      obtain ⟨he,ht⟩ := List.cons.inj e
      have h := (same_image.mp he).here.2.2 ys Γ p
      exact h.trans (by simpa using ih ht (ys ++ [b]))

def factor (C : Collection) (D : Rules) : Language (Carrier C D) where
  eqAt i c := image C D (.claim i c)
  neg z := Quotient.liftOn z (fun p => image C D (.neg p))
    (fun _ _ h => same_image.mpr (Alias.inside h (.neg .hole)))
  conj z w := Quotient.liftOn₂ z w (fun p q => image C D (.conj p q))
    (fun _ _ _ _ h k => same_image.mpr (Alias.conj h k))
  derives Δ z := ∃ Γ p, Γ.map (image C D) = Δ ∧ image C D p = z ∧ D Γ p

theorem factor_interpret (C : Collection) (D : Rules) : interpret (factor C D) = image C D := by
  funext p
  induction p with
  | claim => rfl
  | neg a ih => rw [interpret,ih]; rfl
  | conj a b ih ik => rw [interpret,ih,ik]; rfl

theorem factor_covered (C : Collection) (D : Rules) : Covered (factor C D) := by
  intro z
  rw [factor_interpret]
  exact Quotient.exists_rep z

theorem factor_direct (C : Collection) (D : Rules) : direct (factor C D) = D := by
  funext Γ p
  rw [direct,factor_interpret]
  apply propext
  refine ⟨?_,fun h => ⟨Γ,p,rfl,rfl,h⟩⟩
  rintro ⟨Δ,q,he,hq,h⟩
  have k : D Δ q ↔ D Γ q := by simpa using replace_premises he [] q
  exact (same_image.mp hq).here.2.1 Γ |>.mp (k.mp h)

theorem factor_kernel (C : Collection) (D : Rules) : Kernel (factor C D) = Alias C D := by
  funext p q
  rw [Kernel,factor_interpret]
  exact propext same_image

theorem factor_views (h : Generated C D) : views (factor C D) = C := by
  funext X
  rw [propext (covered_views (factor_covered C D) X),factor_kernel,factor_direct]
  exact propext (h X).symm

/-- Every identification in any simultaneous realization also occurs in
this particular quotient. This does not require the other language to be
covered by the visible terms. -/
theorem largest_kernel (hc : views S = C) (hd : direct S = D)
    (p q : Term) (e : Kernel S p q) : Kernel (factor C D) p q := by
  rw [factor_kernel,← hc,← hd]
  exact kernel_alias e

theorem zero_iff (C : Collection) (D : Rules) :
    (∃ (L : Type) (U : Language L), Covered U ∧ views U = C ∧ direct U = D) ↔
      Generated C D := by
  constructor
  · rintro ⟨_,U,h,rfl,rfl⟩
    exact covered_generated h
  · exact fun h => ⟨_,_,factor_covered C D,factor_views h,factor_direct C D⟩

theorem zero_nonexplosive_iff (C : Collection) (D : Rules) :
    (∃ (L : Type) (U : Language L), Covered U ∧ NonExplosive U ∧ views U = C ∧ direct U = D) ↔
      Generated C D ∧ VisibleFailure D := by
  constructor
  · rintro ⟨_,U,h,k,rfl,rfl⟩
    exact ⟨covered_generated h,(covered_failure h).mp k⟩
  · rintro ⟨h,k⟩
    refine ⟨_,_,factor_covered C D,?_,factor_views h,factor_direct C D⟩
    apply visible_failure
    rw [factor_direct]
    exact k

/-- For any original language, zero or one additional formula is optimal.
The obstruction in the second branch excludes all universes. -/
theorem minimum_hidden (S : Language L) :
    ((Generated (views S) (direct S) ∧ VisibleFailure (direct S)) ∧
     ∃ (M : Type) (U : Language M), Covered U ∧ NonExplosive U ∧
       views U = views S ∧ direct U = direct S) ∨
    (¬ (Generated (views S) (direct S) ∧ VisibleFailure (direct S)) ∧
     (∀ (M : Type v) (U : Language M), NonExplosive U →
       views U = views S → direct U = direct S → ¬ Covered U) ∧
      ∃ U : Language (Option Term), NonExplosive U ∧ views U = views S ∧
        direct U = direct S ∧ ∃ z, (∀ p, interpret U p ≠ z) ∧
          (∀ w, w ≠ z → ∃ p, interpret U p = w)) := by
  by_cases h : Generated (views S) (direct S) ∧ VisibleFailure (direct S)
  · exact .inl ⟨h,(zero_nonexplosive_iff _ _).mpr h⟩
  · right
    refine ⟨h,?_,_,marked_nonexplosive _ _,marked_views (views_admissible S) (direct_sound S),
      marked_direct _ _,none,?_,?_⟩
    · intro M U k e t hc
      exact h (by rw [← e,← t]; exact ⟨covered_generated hc,(covered_failure hc).mp k⟩)
    · intro p
      rw [marked_term]
      simp
    · rintro (_ | p) hp
      · exact (hp rfl).elim
      · exact ⟨p,marked_term _ _ _⟩

end Audit.Arbitrary.Observation
