import Audit.Arbitrary.Interface

/-!
# Full observations of an arbitrary language

Terms use precisely the operations exposed by the article interface.
They may have arbitrarily nested objections and conjunctions. An
interpretation can identify terms and may have additional formulas.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument

universe u v

inductive Term where
  | claim (i : World) (c : Comparison)
  | neg (p : Term)
  | conj (p q : Term)
  deriving DecidableEq, Repr

abbrev Theory := Term → Prop
abbrev Collection := Theory → Prop
abbrev Rules := List Term → Term → Prop

variable {L : Type u} {M : Type v} (S : Language L)

def interpret : Term → L
  | .claim i c => S.eqAt i c
  | .neg p => S.neg (interpret p)
  | .conj p q => S.conj (interpret p) (interpret q)

/-- All directly available answers, including order and repetitions. -/
def direct : Rules := fun Γ p => S.derives (Γ.map (interpret S)) (interpret S p)

/-- Everything a closed designation can report about visible terms. -/
def views : Collection :=
  fun X => ∃ d, Closed S d ∧ ∀ p, d (interpret S p) ↔ X p

def seeds (X : Theory) : L → Prop := fun z => ∃ p, X p ∧ z = interpret S p

def satisfies (D : Rules) (X : Theory) : Prop :=
  ∀ Γ p, D Γ p → (∀ q ∈ Γ, X q) → X p

def consequence (C : Collection) : Rules :=
  fun Γ p => ∀ X, C X → (∀ q ∈ Γ, X q) → X p

def Projects (X : Theory) : Prop := ∀ p q, X (.conj p q) → X p ∧ X q

/-- A family is determined by its valid finite sequents. -/
def Presented (C : Collection) : Prop := ∀ X, satisfies (consequence C) X → C X

def Admissible (C : Collection) : Prop := Presented C ∧ ∀ X, C X → Projects X

def Sound (C : Collection) (D : Rules) : Prop := ∀ Γ p, D Γ p → consequence C Γ p

variable {S} {X : Theory} {D : Rules} {C : Collection} {Γ : List Term} {p : Term}

theorem view_of_closed {d : L → Prop} (h : Closed S d) :
    views S (fun p => d (interpret S p)) :=
  ⟨d,h,fun _ => Iff.rfl⟩

theorem direct_sound (S : Language L) : Sound (views S) (direct S) := by
  rintro Δ z hz Y ⟨d,hd,e⟩ hy
  apply (e z).mp
  apply hd.2 hz
  intro a ha
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
  exact (e b).mpr (hy _ hb)

theorem projects_view (h : views S X) : Projects X := by
  obtain ⟨_,hd,e⟩ := h
  intro p q k
  obtain ⟨a,b⟩ := hd.1 _ _ ((e (.conj p q)).mpr k)
  exact ⟨(e p).mp a,(e q).mp b⟩

theorem lift_inputs {xs : List L} (h : ∀ a ∈ xs, seeds S X a) :
    ∃ Δ : List Term, (∀ q ∈ Δ, X q) ∧ xs = Δ.map (interpret S) := by
  induction xs with
  | nil => exact ⟨[],by simp,rfl⟩
  | cons a xs ih =>
    obtain ⟨z,hz,e⟩ := h a (.head _)
    obtain ⟨Δ,k,rfl⟩ := ih fun b hb => h b (.tail _ hb)
    exact ⟨z :: Δ,by simpa using And.intro hz k,by simp [e]⟩

/-- Infinite inputs need only a finite list of visible premises, even
when the hidden derivation goes through a larger universe of formulas. -/
theorem finite_visible :
    Hull S (seeds S X) (interpret S p) ↔
    ∃ Δ : List Term, (∀ q ∈ Δ, X q) ∧ consequence (views S) Δ p := by
  constructor
  · intro h
    obtain ⟨xs,rs,hx,hr,k⟩ := finite_support h
    obtain ⟨Δ,hg,rfl⟩ := lift_inputs hx
    refine ⟨Δ,hg,?_⟩
    rintro Y ⟨d,hd,e⟩ hy
    apply (e p).mp
    apply hd.contains (G := fun a => a ∈ Δ.map (interpret S)) _ (fragment_sound k (fun _ => id) hr)
    intro a ha
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
    exact (e q).mpr (hy _ hq)
  · rintro ⟨Δ,hg,h⟩
    exact h _ (view_of_closed (hull_closed S (seeds S X))) fun q hq =>
      .seed ⟨q,hg _ hq,rfl⟩

theorem views_admissible (S : Language L) : Admissible (views S) := by
  refine ⟨?_,fun _ => projects_view⟩
  intro Y h
  refine ⟨_,hull_closed S (seeds S Y),fun q => ⟨?_,fun k => .seed ⟨q,k,rfl⟩⟩⟩
  intro k
  obtain ⟨Δ,hg,hq⟩ := finite_visible.mp k
  exact h Δ q hq hg

theorem satisfies_all (h : C X) : satisfies (consequence C) X :=
  fun _ _ k => k _ h

theorem regular_direct (h : Regular S) : direct S = consequence (views S) := by
  funext Δ a
  apply propext
  refine ⟨direct_sound S Δ a,fun k => ?_⟩
  have hd := h (Δ.map (interpret S))
  exact k _ (view_of_closed hd.1) fun _ he => hd.2 _ (List.mem_map_of_mem he)

def ofLiteral : Literal → Term
  | .pos i c => .claim i c
  | .neg i c => .neg (.claim i c)

theorem interpret_literal (S : Language L) (a : Literal) :
    interpret S (ofLiteral a) = form S a := by cases a <;> rfl

theorem projects_rows (S : Language L) (Y : Row) :
    Realizes S Y ↔ ∃ Z, views S Z ∧ ∀ a, Z (ofLiteral a) ↔ Y a := by
  constructor
  · rintro ⟨d,hd,h⟩
    exact ⟨_,view_of_closed hd,fun a => by rw [interpret_literal]; exact h a⟩
  · rintro ⟨Z,⟨d,hd,h⟩,k⟩
    exact ⟨d,hd,fun a => by rw [← interpret_literal]; exact (h _).trans (k _)⟩

theorem views_policies {U : Language M} (h : views S = views U) (T K : Table) :
    Admits S T K ↔ Admits U T K := by
  apply admits_congr
  intro Y
  rw [projects_rows,projects_rows,h]

end Audit.Arbitrary.Observation
