import Audit.Arbitrary.Refinement.Filters

/-!
# Three restrictions on individual certification under formula substitution

We reason in closed designations. They need not be evaluations at points,
and no disjunction property is assumed. The three implications will also
be shown sufficient by a separate construction of modal models.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence
open Interpolation (Designation pull pull_closed use_one use_two clash_iff against_clash)

universe u

def Interpolates (x : Plan) : Prop :=
  x.live .neither → x.live .both → ¬ x.allows .neither .A .np →
    ¬ x.allows .both .A .np → x.live .npOnly

def Splits (x : Plan) : Prop :=
  x.allows .both .ordinary .np → ¬ x.allows .both .A .np →
    x.allows .npOnly .ordinary .np

def Joins (x : Plan) : Prop :=
  x.allows .npOnly .A .space → x.allows .npOnly .A .np

def ModalPlan (x : Plan) : Prop := Atomic x ∧ Interpolates x ∧ Splits x ∧ Joins x

variable {R : Logic} {d : Designation.{u}} {s : Scenario} {i : World} {c : Comparison}

/-- Exclusion of the objection in the least reading is exactly the bit
recorded for a true entry. At a false entry the objection is mandatory. -/
theorem omission (hs : (plan (instanceOf.{u} R)).live s) :
    (plan (instanceOf.{u} R)).allows s i c ↔
    ¬ Interpolation.no (least (instanceOf.{u} R) s.table) i (.atom c) := by
  have he := record_least hs (.neg i c)
  exact ⟨fun h k => he.mpr k h,
    fun k => Classical.byContradiction fun h => k (he.mp h)⟩

theorem interpolates (hs : System R) : Interpolates (plan (instanceOf.{u} R)) := by
  intro l h nl nh
  apply interpolate hs l h
  · exact fun k => nl ⟨trivial,k.weaken fun _ _ _ => trivial⟩
  · exact fun k => nh ⟨trivial,k.weaken fun _ _ _ => trivial⟩

/-- At 11 let p be opposed at A but certifiable at 0. Retain p, and
replace q by the clash of p with its negation. In the resulting 10
reading the ordinary p objection is still absent. -/
theorem splits (hs : System R) : Splits (plan (instanceOf.{u} R)) := by
  intro hk hx
  let S := instanceOf.{u} R
  let d := least S Scenario.both.table
  have hl : (plan S).live .both := (normal S _ _ _ hk).1
  have h : Reads S Scenario.both.table permissive d := least_iff.mpr hl
  have ha : Interpolation.no d .A (.atom .np) :=
    (record_least hl (.neg .A .np)).mp hx
  have ho : ¬ Interpolation.no d .ordinary (.atom .np) := (omission hl).mp hk
  have hm : (plan S).live .npOnly := Interpolation.split hs h .np ha ho
  let p : Statement := .atom .np
  let σ : Comparison → Statement
    | .np => p
    | .space => .conj p (.neg p)
  have ay : Interpolation.yes d .A p := (h.2.1 .A .np).mpr trivial
  have bn : Interpolation.no d .B p := h.2.2.1 .B .np id
  have oy : Interpolation.yes d .ordinary p := (h.2.1 .ordinary .np).mpr trivial
  refine forced (i := .ordinary) (c := .np) (pull_closed hs h.1 σ) hm ?_ ho
  rintro (⟨w,a⟩ | ⟨w,a⟩) k
  · cases w with
    | A =>
      cases a
      · exact ay
      · exact (clash_iff hs h.1).mpr ⟨ay,ha⟩
    | B => exact k.elim
    | ordinary =>
      cases a
      · exact oy
      · exact k.elim
  · cases w with
    | A => exact (k trivial).elim
    | B =>
      cases a
      · exact bn
      · exact against_clash hs h.1 (.inr bn)
    | ordinary =>
      cases a
      · exact (k trivial).elim
      · exact against_clash hs h.1 (.inl oy)

/-- At 10 a certifiable A objection for q forces one for p. Substitute
p ∨ q for p. This need only cover the six requirements. Even if the
disjunction acquires a positive sign at B, least closure suffices. -/
theorem joins (hs : System R) : Joins (plan (instanceOf.{u} R)) := by
  intro hk
  let S := instanceOf.{u} R
  let d := least S Scenario.npOnly.table
  have hl : (plan S).live .npOnly := (normal S _ _ _ hk).1
  have h : Reads S Scenario.npOnly.table permissive d := least_iff.mpr hl
  let p : Statement := .atom .np
  let q : Statement := .atom .space
  let σ : Comparison → Statement
    | .np => .disj p q
    | .space => q
  have pos (w : World) (hp : Scenario.npOnly.table w .np) :
      Interpolation.yes d w (.disj p q) :=
    use_one (p := .atW w p) hs h.1 (fun _ _ hg => Or.inl (hg _ (.head _)))
      ((h.2.1 w .np).mpr hp)
  have neg : Interpolation.no d .B (.disj p q) :=
    use_two (p := .neg (.atW .B p)) (q := .neg (.atW .B q)) hs h.1
      (fun _ _ hg => ⟨hg _ (.head _),hg _ (.tail _ (.head _))⟩)
      (h.2.2.1 .B .np id) (h.2.2.1 .B .space id)
  have absent : ¬ Interpolation.no d .A (.disj p q) := fun k =>
    (omission hl).mp hk (use_one (p := .neg (.atW .A (.disj p q))) hs h.1
      (fun _ _ hg => (hg _ (.head _)).2) k)
  refine forced (i := .A) (c := .np) (pull_closed hs h.1 σ) hl ?_ absent
  rintro (⟨w,a⟩ | ⟨w,a⟩) k
  · cases a
    · exact pos w k
    · exact (h.2.1 w .space).mpr k
  · cases a
    · cases w
      · exact (k trivial).elim
      · exact (k trivial).elim
      · exact neg
    · exact h.2.2.1 w .space k

theorem modal_necessary (hs : System R) : ModalPlan (plan (instanceOf.{u} R)) :=
  ⟨atomic_plan (system_reindexes hs),interpolates hs,splits hs,joins hs⟩

end Audit.Arbitrary.Refinement
