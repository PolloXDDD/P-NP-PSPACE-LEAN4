import Audit.Arbitrary.Scenarios

/-!
# A separate model for each excluded sign

A reading of a semantic consequence relation need not be evaluation at a
point. Its existence is equivalent to a family of separation tests. For each
forbidden sign we may use a different model of all the required signs.
-/
namespace Audit.Arbitrary
open Modal Argument Existence

universe u
variable {L : Type u} {S : Language L} {T K : Table}

def baseline (T : Table) : Row := row T (fun i c => ¬ T i c)

def banned (T K : Table) : Row :=
  row (fun i c => ¬ T i c) (fun i c => K i c ∧ T i c)

def Covers (T : Table) (X : Row) : Prop := ∀ a, baseline T a → X a

theorem required_eq (S : Language L) (T : Table) :
    required S T = inputs S (baseline T) := by
  funext p
  apply propext
  constructor
  · rintro ⟨i,c,⟨h,e⟩ | ⟨h,e⟩⟩
    · exact ⟨.pos i c,h,e⟩
    · exact ⟨.neg i c,h,e⟩
  · rintro ⟨(⟨i,c⟩ | ⟨i,c⟩),h,e⟩
    · exact ⟨i,c,.inl ⟨h,e⟩⟩
    · exact ⟨i,c,.inr ⟨h,e⟩⟩

theorem forbidden_eq (S : Language L) (T K : Table) :
    forbidden S T K = inputs S (banned T K) := by
  funext p
  apply propext
  constructor
  · rintro ⟨i,c,⟨h,e⟩ | ⟨k,h,e⟩⟩
    · exact ⟨.pos i c,h,e⟩
    · exact ⟨.neg i c,⟨k,h⟩,e⟩
  · rintro ⟨(⟨i,c⟩ | ⟨i,c⟩),h,e⟩
    · exact ⟨i,c,.inl ⟨h,e⟩⟩
    · exact ⟨i,c,.inr ⟨h.1,h.2,e⟩⟩

theorem admits_visible :
    Admits S T K ↔ ∀ a, banned T K a → ¬ visible S (baseline T) a := by
  rw [admits_iff,compatible_iff,required_eq,forbidden_eq]
  constructor
  · exact fun h a ha => h _ ⟨a,ha,rfl⟩
  · rintro h _ ⟨a,ha,rfl⟩
    exact h a ha

theorem visible_listing (h : Regular S) (X : Row) (a : Literal) :
    visible S X a ↔ S.derives ((listing X).map (form S)) (form S a) := by
  simp only [literal_iff h,mem_listing,visible_iff]

theorem baseline_size (T : Table) : (listing (baseline T)).length = 6 := by
  classical
  have one (i : World) (c : Comparison) :
      ((pair i c).filter (fun a => decide (baseline T a))).length = 1 := by
    by_cases h : T i c <;> simp [pair,baseline,row,h]
  simp only [listing,literals,List.filter_append,List.length_append,one]

/-- The tests for all forbidden targets use a common list of six signed
premises. They need not all have the same countermodel. -/
theorem admits_sequents {R : Logic} (h : Regular (instanceOf.{u} R)) :
    Admits (instanceOf.{u} R) T K ↔
    ∀ a, banned T K a → ¬ R ((listing (baseline T)).map statement) (statement a) := by
  rw [admits_visible]
  have e (a : Literal) : visible (instanceOf.{u} R) (baseline T) a ↔
      R ((listing (baseline T)).map statement) (statement a) := by
    rw [visible_listing h]
    change R (((listing (baseline T)).map (form (instanceOf.{u} R))).map ULift.down)
      (form (instanceOf.{u} R) a).down ↔ _
    rw [List.map_map,show ULift.down ∘ form (instanceOf.{u} R) = statement
      from funext (form_down _),form_down]
  simp only [e]

theorem models_baseline {U : Type} (M : Model U Comparison) (w : U) :
    Models M w ((listing (baseline T)).map statement) ↔ Covers T (signs M) := by
  simp only [Models,List.forall_mem_map,mem_listing,signs_iff,Covers]

theorem separation_iff {D : Family Comparison} :
    Admits (instanceOf.{u} (Consequence D)) T K ↔
    ∀ a, banned T K a →
      ∃ (U : Type) (M : Model U Comparison), D M ∧ Covers T (signs M) ∧ ¬ signs M a := by
  have hr : Regular (instanceOf.{u} (Consequence D)) :=
    instance_regular_of (semantic_tarski _) (fun _ _ h _ M _ => h M)
  rw [admits_sequents hr]
  constructor
  · intro h a ha
    apply Classical.byContradiction
    intro k
    apply h a ha
    intro U M hm w hg
    apply (signs_iff ..).mpr
    exact Classical.byContradiction fun hn => k ⟨U,M,hm,(models_baseline M w).mp hg,hn⟩
  · intro h a ha hp
    obtain ⟨U,M,hm,hg,hn⟩ := h a ha
    exact hn ((signs_iff ..).mp (hp M hm (M.name .ordinary) ((models_baseline ..).mpr hg)))

theorem point_admits {D : Family Comparison} {U : Type} {M : Model U Comparison}
    (h : D M) (hg : Covers T (signs M)) (hn : ∀ a, banned T K a → ¬ signs M a) :
    Admits (instanceOf.{u} (Consequence D)) T K :=
  separation_iff.mpr fun a ha => ⟨U,M,h,hg,hn a ha⟩

theorem canonical_admits {C : Row → Prop} :
    Admits (instanceOf.{u} (canonical C)) T K ↔
      ∀ a, banned T K a → ∃ X, C X ∧ Covers T X ∧ ¬ X a := by
  unfold canonical
  rw [separation_iff]
  constructor
  · intro h a ha
    obtain ⟨U,M,hm,hg,hn⟩ := h a ha
    exact ⟨signs M,hm,hg,hn⟩
  · intro h a ha
    obtain ⟨X,hx,hg,hn⟩ := h a ha
    refine ⟨_,display X,?_⟩
    change C (signs (display X)) ∧ _
    rw [signs_display]
    exact ⟨hx,hg,hn⟩

end Audit.Arbitrary
