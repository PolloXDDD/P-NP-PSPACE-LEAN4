import Audit.Arbitrary.Extension.FiniteQuotient

/-!
# Closed theories as intersections of bilateral evaluations

A team is a set of signed input rows. A term is designated by the team
when every member supports it. Its disjunctions are
evaluated pointwise before taking the intersection.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence

universe u
variable {D : Rules} {X : Theory} {S : Language (ULift.{u} Statement)}

abbrev Team := Row → Prop
abbrev Teams := Team → Prop

def theory (W : Team) : Theory := fun p => ∀ Y, W Y → support p Y

def points (X : Theory) : Team := fun Y => ∀ p, X p → support p Y

theorem respects_signature (h : satisfies valid X) {p q : Term} (e : signature p = signature q) :
    X p ↔ X q := by
  obtain ⟨a,b⟩ := valid_exchange.mpr e id .hole
  exact ⟨fun k => h _ _ a (by simpa using k),fun k => h _ _ b (by simpa using k)⟩

theorem finite_basis (h : satisfies valid X) :
    ∃ Γ : List Term, (∀ p ∈ Γ, X p) ∧ ∀ Y, (∀ p ∈ Γ, support p Y) ↔ points X Y := by
  obtain ⟨xs,hx⟩ := table_space_finite
  obtain ⟨ys,_,hy⟩ := select_predicate xs (fun a => X (representative a))
  have hm (a) : a ∈ ys ↔ X (representative a) := (hy a).trans (and_iff_right (hx a))
  refine ⟨ys.map representative,?_,?_⟩
  · intro p hp
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hp
    exact (hm _).mp ha
  · intro Y
    constructor
    · intro k p hp
      have he := representative_spec (signature p)
      have a := k _ (List.mem_map_of_mem ((hm _).mpr ((respects_signature h he).mpr hp)))
      rwa [same_support.mp he] at a
    · intro k p hp
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hp
      exact k _ ((hm _).mp ha)

theorem theory_valid (W : Team) : satisfies valid (theory W) :=
  fun _ _ k f Y hy => (table_valid _ _).mp k Y (fun a ha => f a ha Y hy)

theorem theory_points (h : satisfies valid X) : theory (points X) = X := by
  funext p
  apply propext
  constructor
  · intro k
    obtain ⟨Γ,hh,he⟩ := finite_basis h
    exact h Γ p ((table_valid _ _).mpr fun Y e => k Y ((he Y).mp e)) hh
  · exact fun k Y hy => hy p k

theorem represented_iff (X : Theory) : (∃ W, theory W = X) ↔ satisfies valid X :=
  ⟨fun ⟨W,e⟩ => e ▸ theory_valid W,fun h => ⟨_,theory_points h⟩⟩

theorem finite_theories : Listed {X : Theory // satisfies valid X} := by
  apply listed_rows.predicates.image (fun W => ⟨theory W,theory_valid W⟩)
  exact fun X => ⟨points X.val,Subtype.ext (theory_points X.property)⟩

/-- Every named pattern assignment acts on rows simultaneously at all six
entries. Its image on a team is the usual direct image of a set. -/
def change (σ : Assignment) (Y : Row) : Row :=
  bits (fun i c => read (values Y) ((σ c).fill i))

def pushRows (f : Row → Row) (W : Team) : Team := fun Y => ∃ Z, W Z ∧ Y = f Z

theorem change_read (σ : Assignment) (Y : Row) (p : Term) :
    read (values (change σ Y)) p = read (values Y) (replace σ p) := by
  induction p with
  | claim => rfl
  | neg _ ih => exact congrArg Value.flip ih
  | conj _ _ ih ik => simp only [read,replace,ih,ik]

theorem change_support (σ : Assignment) (Y : Row) (p : Term) :
    support p (change σ Y) ↔ support (replace σ p) Y := by
  unfold support
  rw [change_read]

theorem push_theory (σ : Assignment) (W : Team) (p : Term) :
    theory (pushRows (change σ) W) p ↔ theory W (replace σ p) := by
  constructor
  · exact fun h Y k => (change_support σ Y p).mp (h _ ⟨Y,k,rfl⟩)
  · rintro h _ ⟨Y,k,rfl⟩
    exact (change_support σ Y p).mpr (h Y k)

def Invariant (F : Teams) : Prop :=
  ∀ σ W, F W → F (pushRows (change σ) W)

def models (D : Rules) : Teams := fun W => satisfies D (theory W)

def entail (F : Teams) : Rules := fun Γ p =>
  ∀ W, F W → (∀ a ∈ Γ, theory W a) → theory W p

theorem models_invariant (h : Uniform D) : Invariant (models D) := by
  intro σ W hw Γ p k f
  apply (push_theory _ _ _).mpr
  apply hw _ _ (h σ _ _ k)
  intro z hz
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hz
  exact (push_theory _ _ _).mp (f a ha)

theorem team_criterion {F : Teams} (h : Invariant F) : Criterion (entail F) := by
  constructor
  · exact fun Γ p k W _ => theory_valid W Γ p k
  · exact fun _ _ _ f k W hw hg => k W hw fun a ha => f a ha W hw hg
  · intro σ Γ p k W hw f
    apply (push_theory _ _ _).mp
    exact k _ (h σ W hw) fun q hq =>
      (push_theory _ _ _).mpr (f _ (List.mem_map_of_mem hq))

theorem criterion_models (h : Criterion D) : entail (models D) = D := by
  funext Γ p
  apply propext
  constructor
  · intro a
    have hD : satisfies D (D Γ) := fun Δ q k f => h.cut Γ Δ q f k
    have hv : satisfies valid (D Γ) := fun Δ q k => hD Δ q (h.base _ _ k)
    have e := theory_points hv
    have hm : models D (points (D Γ)) := by
      rw [models,e]
      exact hD
    have hΓ : ∀ q ∈ Γ, theory (points (D Γ)) q := by
      rw [e]
      exact fun _ hq => h.member hq
    have k := a _ hm hΓ
    rwa [e] at k
  · exact fun a W hw => hw Γ p a

theorem team_extension_iff (D : Rules) :
    Extendible.{u} D ↔ ∃ F : Teams, Invariant F ∧ entail F = D := by
  rw [extension_iff]
  exact ⟨fun h => ⟨models D,models_invariant h.uniform,criterion_models h⟩,
    fun ⟨_,h,e⟩ => e ▸ team_criterion h⟩

/-- There are finitely many possible visible consequence relations even
though the lists and terms over which they are tested are unbounded. -/
theorem finitely_many_visible : Listed {D : Rules // Extendible.{u} D} := by
  have h : Listed {F : Teams // Invariant F} :=
    listed_rows.predicates.predicates.subtype Invariant
  apply h.image (fun F => ⟨entail F.val,(team_extension_iff _).mpr ⟨_,F.property,rfl⟩⟩)
  intro D
  obtain ⟨F,k,e⟩ := (team_extension_iff _).mp D.property
  exact ⟨⟨F,k⟩,Subtype.ext e⟩

end Audit.Arbitrary.Extension
