import Audit.Arbitrary.Transport
import Audit.Reduction.Identification

/-!
# Exact signed fragments of existing systems

The extra absence scheme can change disjunctions while preserving every
sequent between lists of named signs and a single named sign. The proofs
here use the existing adequacy theorems for the actual calculi.
-/
namespace Audit.Arbitrary.Transport
open Modal Argument Reduction Existence

universe u
variable {V : Type} {M : Model V Comparison} {X : Row}

def incoming : Arrows := fun i j => i = j ∨ j = .ordinary
def outward : Arrows := fun i j => i = j ∨ i = .ordinary
def identified : Arrows := fun i j => incoming i j ∨ j = .A
def everywhere : Arrows := fun _ _ => True
def grouped (g : Pool.Grouping) : Arrows := fun i j => g i = g j

theorem trans_incoming : Trans incoming := by
  rintro i j k e (rfl | rfl)
  · exact e
  · exact .inr rfl

theorem trans_outward : Trans outward := by
  rintro i j k (rfl | rfl) e
  · exact e
  · exact .inr rfl

theorem trans_identified : Trans identified := by
  rintro i j k e ((rfl | rfl) | rfl)
  · exact e
  · exact .inl (.inr rfl)
  · exact .inr rfl

theorem fill_common (X : Row) (b : Bool) :
    ∀ w p, Holds (fill X b) w (Barrier.absence p) := by
  apply (Inbox.common_sign (M := fill X b) triangle_universal).mpr
  intro c
  cases b
  · exact .inl (fun _ => trivial)
  · exact .inr (fun _ => trivial)

theorem named_incoming (h : Reports.generated M) : Flows incoming (signs M) := by
  rintro i j (rfl | rfl) c
  · exact ⟨id,id⟩
  · exact (Reports.generated_iff h.1 h.2.1).mp h (M.name i) c

theorem fill_reports (h : Flows incoming X) (b : Bool) : Reports.generated (fill X b) :=
  (Reports.generated_iff (M := fill X b) triangle_universal (fun _ _ e => e)).mpr
    (fun i c => fill_flows h b i .ordinary (.inr rfl) c)

theorem fill_inbox (h : Flows incoming X) (b : Bool) : Inbox.models (fill X b) :=
  ⟨fill_reports h b,fill_common X b⟩

theorem reports_exact : Exact (instanceOf.{u} Reports.Derives) incoming := by
  rw [Reports.calculus_eq]
  exact exact_of_models (D := Reports.generated) ⟨fun _ => named_incoming,fun _ => fill_reports⟩

theorem inbox_exact : Exact (instanceOf.{u} Inbox.Derives) incoming := by
  rw [Inbox.calculus_eq]
  exact exact_of_models (D := Inbox.models) ⟨fun _ h => named_incoming h.1,fun _ => fill_inbox⟩

theorem denial_exact : Exact (instanceOf.{u} Denial.Derives) outward := by
  rw [Denial.calculus_eq]
  apply exact_of_models (D := Denial.models)
  constructor
  · rintro U N ⟨hu,_,hb,_⟩ i j (rfl | rfl) c
    · exact ⟨id,id⟩
    · exact (box_support_iff hu).mp hb c (N.name j)
  · intro X h b
    exact ⟨triangle_universal,fun _ _ e => e,
      (box_support_iff (M := fill X b) triangle_universal).mpr
        (fun c j => fill_flows h b .ordinary j (.inr rfl) c),fill_common X b⟩

theorem identified_exact : Exact (instanceOf.{u} Identification.Derives) identified := by
  rw [Identification.calculus_eq]
  apply exact_of_models (D := Identification.models)
  constructor
  · rintro U N ⟨h,ha⟩ i j (e | rfl) c
    · exact named_incoming h.1 i j e c
    · have k : Reports.Below (N.val (N.name i) c) (N.val (N.name .ordinary) c) :=
        named_incoming h.1 i .ordinary (.inr rfl) c
      have eq : N.val (N.name .A) c = N.val (N.name .ordinary) c := ha (.atom c)
      rw [← eq] at k
      exact k
  · intro X h b
    refine ⟨fill_inbox (fun i j e => h i j (.inl e)) b,?_⟩
    intro p
    have l := Reports.below_eval (M := fill X b) (w := .A) (v := .ordinary)
      triangle_universal p (fill_flows h b .A .ordinary (.inl (.inr rfl)))
    have r := Reports.below_eval (M := fill X b) (w := .ordinary) (v := .A)
      triangle_universal p (fill_flows h b .ordinary .A (.inr rfl))
    exact Value.ext ⟨l.1,r.1⟩ ⟨l.2,r.2⟩

theorem global_exact : Exact (instanceOf.{u} Global.proof) everywhere := by
  rw [Global.proof_eq]
  apply exact_of_models (D := Global.models)
  constructor
  · intro U N h i j _ c
    have e : N.val (N.name i) c = N.val (N.name j) c :=
      Global.homogeneous h (.atom c) _ _
    change Reports.Below (N.val (N.name i) c) (N.val (N.name j) c)
    rw [e]
    exact Reports.below_refl _
  · intro X h b
    refine ⟨triangle_universal,fun _ _ e => e,?_⟩
    apply (box_value_iff (M := fill X b) triangle_universal).mpr
    apply (homogeneous_iff_atoms triangle_universal).mpr
    intro c i j
    have l := fill_flows h b i j trivial c
    have g := fill_flows h b j i trivial c
    exact Value.ext ⟨l.1,g.1⟩ ⟨l.2,g.2⟩

theorem pool_exact (g : Pool.Grouping) :
    Exact (instanceOf.{u} (Pool.consequence g)) (grouped g) := by
  apply exact_of_models (D := Pool.generated g)
  constructor
  · intro U N h i j e c
    change Reports.Below (N.val (N.name i) c) (N.val (N.name j) c)
    rw [(Pool.generated_iff h.1 h.2.1).mp h i j e c]
    exact Reports.below_refl _
  · intro X h b
    apply (Pool.generated_iff (M := fill X b) triangle_universal (fun _ _ e => e)).mpr
    intro i j e c
    have l := fill_flows h b i j e c
    have g := fill_flows h b j i e.symm c
    exact Value.ext ⟨l.1,g.1⟩ ⟨l.2,g.2⟩

theorem base_exact : Exact (instanceOf.{u} Entails) Eq := by
  let D : Family Comparison := fun _ => True
  have e : Entails (α := Comparison) = Consequence D := by
    funext Γ p
    exact propext ⟨fun k _ M _ => k M,fun k _ M => k M trivial⟩
  rw [e]
  apply exact_of_models
  refine ⟨?_,fun _ _ _ => trivial⟩
  rintro U N _ i j rfl c
  exact ⟨id,id⟩

theorem inbox_rows (X : Row) :
    Realizes (instanceOf.{u} Inbox.Derives) X ↔ Realizes (instanceOf.{u} Reports.Derives) X :=
  (inbox_exact X).trans (reports_exact X).symm

theorem inbox_system : System Inbox.Derives := by
  rw [Inbox.calculus_eq]
  exact Inbox.system

/-- The two tableaux agree on every signed sequent, including arbitrary
repetitions, inconsistent inputs and the empty context. -/
theorem literal_conservativity (Γ : List Literal) (a : Literal) :
    Inbox.Derives (Γ.map statement) (statement a) ↔
    Reports.Derives (Γ.map statement) (statement a) := by
  have hs : System (Reports.Derives (α := Comparison)) := by
    rw [Reports.calculus_eq]
    exact Reports.is_system .np
  have h := (literal_equivalence (instance_regular.{0} inbox_system)
    (instance_regular.{0} hs)).mp inbox_rows Γ a
  have eq (R : Logic) : ULift.down ∘ form (instanceOf.{0} R) = statement := funext (form_down R)
  change Inbox.Derives ((Γ.map (form (instanceOf.{0} Inbox.Derives))).map ULift.down)
    (form (instanceOf.{0} Inbox.Derives) a).down ↔
    Reports.Derives ((Γ.map (form (instanceOf.{0} Reports.Derives))).map ULift.down)
    (form (instanceOf.{0} Reports.Derives) a).down at h
  rwa [List.map_map,List.map_map,eq,eq,form_down,form_down] at h

theorem disjunction_separates (c : Comparison) :
    Inbox.Derives [] (Sources.extra (.atom c)) ∧ ¬ Reports.Derives [] (Sources.extra (.atom c)) := by
  refine ⟨Sources.extra_inbox _,fun h => ?_⟩
  let M := exampleModel (fun _ => .both) .yes
  have hm : Reports.generated M :=
    (Reports.generated_iff (M := M) triangle_universal (fun _ _ e => e)).mpr
      (fun _ _ => ⟨fun _ => trivial,fun _ => trivial⟩)
  exact ((Reports.adequacy ..).mp h M hm .ordinary (models_nil _ _)).elim id id

end Audit.Arbitrary.Transport
