import Audit.Arbitrary.Observation.NoMarker

/-!
# Identifying visible terms

When all formulas are interpretations of visible terms, missing closure
constraints can only arise from equalities between interpretations.
The largest possible identifications are defined from the two
observation predicates by a contextual equivalence, without guessing
a particular language. The predicates themselves may be undecidable.
-/
namespace Audit.Arbitrary.Observation

universe u
variable {L : Type u} {S : Language L} {C : Collection} {D : Rules} {X : Theory}
  {p q r s : Term}

/-- Every internal formula is denoted by a visible term. -/
def Covered (S : Language L) : Prop := ∀ z, ∃ p, interpret S p = z

def Respects (E : Term → Term → Prop) (X : Theory) : Prop :=
  ∀ p q, E p q → (X p ↔ X q)

def Kernel (S : Language L) : Term → Term → Prop := fun p q => interpret S p = interpret S q

theorem views_respect (h : views S X) : Respects (Kernel S) X := by
  obtain ⟨d,_,e⟩ := h
  intro a b hab
  rw [← e,← e,show interpret S a = interpret S b from hab]

/-- If the visible terms cover the language, no additional designation
constraint can be concealed behind a missing formula. -/
theorem covered_views (hs : Covered S) (X : Theory) :
    views S X ↔ Projects X ∧ satisfies (direct S) X ∧ Respects (Kernel S) X := by
  constructor
  · exact fun h => ⟨projects_view h,fun _ _ k => direct_sound S _ _ k _ h,views_respect h⟩
  · rintro ⟨hp,hd,he⟩
    have e (a : Term) : seeds S X (interpret S a) ↔ X a := by
      refine ⟨?_,fun k => ⟨a,k,rfl⟩⟩
      rintro ⟨b,hb,h⟩
      exact (he a b h).mpr hb
    refine ⟨_,⟨?_,?_⟩,e⟩
    · intro a b h
      obtain ⟨i,rfl⟩ := hs a
      obtain ⟨j,rfl⟩ := hs b
      have hh := hp i j ((e (.conj i j)).mp h)
      exact ⟨(e i).mpr hh.1,(e j).mpr hh.2⟩
    · intro Δ z h k
      obtain ⟨Γ,hg,rfl⟩ := lift_inputs k
      obtain ⟨a,rfl⟩ := hs z
      exact (e a).mpr (hd Γ a h hg)

theorem covered_failure (hs : Covered S) : NonExplosive S ↔ VisibleFailure (direct S) := by
  refine ⟨?_,visible_failure⟩
  rintro ⟨a,b,h⟩
  obtain ⟨p,rfl⟩ := hs a
  obtain ⟨q,rfl⟩ := hs b
  exact ⟨p,q,h⟩

/-- A single occurrence in a term, at any depth. -/
inductive Position : (Term → Term) → Prop where
  | hole : Position id
  | neg {f} : Position f → Position (fun p => .neg (f p))
  | left {f} : Position f → ∀ q, Position (fun p => .conj (f p) q)
  | right {f} : Position f → ∀ q, Position (fun p => .conj q (f p))

theorem Position.compose {f g : Term → Term} (h : Position f) (k : Position g) :
    Position (fun p => f (g p)) := by
  induction h with
  | hole => exact k
  | neg _ ih => exact .neg ih
  | left _ q ih => exact .left ih q
  | right _ q ih => exact .right ih q

theorem Position.equal {f : Term → Term} (h : Position f) (k : Kernel S p q) :
    Kernel S (f p) (f q) := by
  unfold Kernel at k ⊢
  induction h with
  | hole => exact k
  | neg _ ih => exact congrArg S.neg ih
  | left _ _ ih => exact congrArg (fun a => S.conj a _) ih
  | right _ _ ih => exact congrArg (S.conj _) ih

def Agree (C : Collection) (D : Rules) (p q : Term) : Prop :=
  (∀ X, C X → (X p ↔ X q)) ∧
  (∀ Γ, D Γ p ↔ D Γ q) ∧
  (∀ Γ Δ z, D (Γ ++ p :: Δ) z ↔ D (Γ ++ q :: Δ) z)

def Alias (C : Collection) (D : Rules) (p q : Term) : Prop :=
  ∀ f, Position f → Agree C D (f p) (f q)

theorem Alias.here (h : Alias C D p q) : Agree C D p q := h id .hole

theorem Alias.symm (h : Alias C D p q) : Alias C D q p :=
  fun f i => ⟨fun _ k => ((h f i).1 _ k).symm,fun Γ => ((h f i).2.1 Γ).symm,
    fun Γ Δ z => ((h f i).2.2 Γ Δ z).symm⟩

theorem Alias.trans (h : Alias C D p q) (k : Alias C D q r) : Alias C D p r :=
  fun f i => ⟨fun _ a => ((h f i).1 _ a).trans ((k f i).1 _ a),
    fun Γ => ((h f i).2.1 Γ).trans ((k f i).2.1 Γ),
    fun Γ Δ z => ((h f i).2.2 Γ Δ z).trans ((k f i).2.2 Γ Δ z)⟩

theorem Alias.inside {f : Term → Term} (h : Alias C D p q) (i : Position f) :
    Alias C D (f p) (f q) := fun _ j => h _ (j.compose i)

theorem Alias.conj (h : Alias C D p q) (k : Alias C D r s) :
    Alias C D (.conj p r) (.conj q s) :=
  (h.inside (.left .hole r)).trans (k.inside (.right .hole q))

def aliases (C : Collection) (D : Rules) : Setoid Term where
  r := Alias C D
  iseqv := ⟨fun _ _ _ => ⟨fun _ _ => Iff.rfl,fun _ => Iff.rfl,fun _ _ _ => Iff.rfl⟩,
    fun h => h.symm,fun h k => h.trans k⟩

theorem kernel_alias (h : Kernel S p q) : Alias (views S) (direct S) p q := by
  intro f hf
  have e := hf.equal h
  refine ⟨fun _ hy => views_respect hy _ _ e,?_,?_⟩
  · intro Γ
    unfold Kernel at e
    rw [direct,direct,e]
  · intro Γ Δ z
    unfold Kernel at e
    simp only [direct,List.map_append,List.map_cons,e]

end Audit.Arbitrary.Observation
