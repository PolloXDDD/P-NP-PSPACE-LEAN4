import Audit.Arbitrary.Observation.Terms

/-!
# One hidden formula suffices for the whole interface

Both the complete table of direct sequents and the possible observations
of closed designations are parameters. This construction makes no
structural assumptions on direct derivability. In particular, weakening
and cut are not implicit in the word "derives".
-/
namespace Audit.Arbitrary.Observation
open Modal Argument

universe u
variable {C : Collection} {D : Rules} {X : Theory}

/-- The new formula is always designated in a closed designation.
Conjunction with it acts as the identity. -/
def meet : Option Term → Option Term → Option Term
  | none, b => b
  | a, none => a
  | some p, some q => some (.conj p q)

def marked (C : Collection) (D : Rules) : Language (Option Term) where
  eqAt i c := some (.claim i c)
  neg := Option.map Term.neg
  conj := meet
  derives Γ p :=
    match p with
    | none => Γ = []
    | some z => if none ∈ Γ then consequence C (Γ.filterMap id) z else D (Γ.filterMap id) z

theorem marked_term (C : Collection) (D : Rules) (p : Term) :
    interpret (marked C D) p = some p := by
  induction p with
  | claim => rfl
  | neg p ih => simp [interpret,marked] at ih ⊢; exact ih
  | conj p q ih ik =>
    change meet (interpret (marked C D) p) (interpret (marked C D) q) = _
    rw [ih,ik]
    rfl

theorem erase_some (Γ : List Term) : (Γ.map some).filterMap id = Γ := by
  induction Γ with
  | nil => rfl
  | cons a Γ ih => simp [ih]

theorem no_marker (Γ : List Term) : none ∉ Γ.map some := by simp

theorem marked_direct (C : Collection) (D : Rules) : direct (marked C D) = D := by
  have hf : interpret (marked C D) = some := funext (marked_term C D)
  funext Γ p
  rw [direct,hf]
  change (if none ∈ Γ.map some then _ else _) = _
  rw [ite_eq_right (no_marker Γ),erase_some]

theorem mark_rule {Γ : List Term} {p : Term} (h : consequence C Γ p) :
    (marked C D).derives (none :: Γ.map some) (some p) := by
  change (if none ∈ none :: Γ.map some then consequence C ((none :: Γ.map some).filterMap id) p
          else D ((none :: Γ.map some).filterMap id) p)
  rw [ite_eq_left (show none ∈ none :: Γ.map some from .head _)]
  change consequence C ((Γ.map some).filterMap id) p
  rw [erase_some]
  exact h

def extend (X : Theory) : Option Term → Prop
  | none => True
  | some p => X p

theorem marked_closed (hc : Admissible C) (hd : Sound C D) (hx : C X) :
    Closed (marked C D) (extend X) := by
  constructor
  · intro p q hp
    cases p <;> cases q
    · exact ⟨trivial,trivial⟩
    · exact ⟨trivial,hp⟩
    · exact ⟨hp,trivial⟩
    · exact hc.2 _ hx _ _ hp
  · intro Δ z h hg
    cases z with
    | none => exact trivial
    | some q =>
      change (if none ∈ Δ then consequence C (Δ.filterMap id) q else D (Δ.filterMap id) q) at h
      have k : consequence C (Δ.filterMap id) q := by
        split at h
        · exact h
        · exact hd _ _ h
      apply k X hx
      intro a ha
      obtain ⟨b,hb,e⟩ := List.mem_filterMap.mp ha
      change b = some a at e
      subst b
      exact hg _ hb

theorem marked_views (hc : Admissible C) (hd : Sound C D) : views (marked C D) = C := by
  funext Y
  apply propext
  constructor
  · rintro ⟨d,h,e⟩
    have ht : d none := h.2 (Γ := []) (p := none) rfl (by simp)
    have k (p : Term) : d (some p) ↔ Y p := by rw [← marked_term C D p]; exact e p
    apply hc.1
    intro Γ p hp hg
    apply (k p).mp
    apply h.2 (mark_rule hp)
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hm
    · exact ht
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hm
      exact (k q).mpr (hg q hq)
  · intro hy
    refine ⟨_,marked_closed hc hd hy,?_⟩
    intro p
    rw [marked_term]
    exact Iff.rfl

/-- This is deliberately the weak existential test from the original
interface. It may use the hidden formula. Visible failures are treated
separately. -/
theorem marked_nonexplosive (C : Collection) (D : Rules) : NonExplosive (marked C D) :=
  ⟨some (.claim .A .np),none,fun k => by cases k⟩

/-- Any pair satisfying these two conditions has a realizer of fixed
syntax, regardless of the universe of the original system. -/
theorem full_representation (C : Collection) (D : Rules) :
    (∃ S : Language (Option Term), NonExplosive S ∧ views S = C ∧ direct S = D) ↔
      Admissible C ∧ Sound C D := by
  constructor
  · rintro ⟨S,_,rfl,rfl⟩
    exact ⟨views_admissible S,direct_sound S⟩
  · rintro ⟨hc,hd⟩
    exact ⟨_,marked_nonexplosive C D,marked_views hc hd,marked_direct C D⟩

theorem compress {L : Type u} (S : Language L) :
    ∃ U : Language (Option Term), NonExplosive U ∧ views U = views S ∧ direct U = direct S ∧
      ∀ T K, Admits U T K ↔ Admits S T K := by
  obtain ⟨U,h,e,k⟩ := (full_representation _ _).mpr ⟨views_admissible S,direct_sound S⟩
  exact ⟨U,h,e,k,views_policies e⟩

end Audit.Arbitrary.Observation
