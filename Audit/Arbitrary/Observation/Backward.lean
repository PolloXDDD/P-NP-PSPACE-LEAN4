import Audit.Arbitrary.Observation.Networks

/-!
# What can a reverse edge force without any ordinary report?

B sending its information to A forces both signs of the first letter at
A. If the first objection at zero is absent, every true ordinary entry
of every live table is certifiable. The proof uses arbitrary formula
substitution and works without a disjunction property.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument Existence Refinement Outputs
open Interpolation (Designation yes no use_one use_two pull_closed)

universe u
variable {x : Plan} {G H J : Prop} {i j : World} {R : Logic}

/-- Certification at every true entry of the ordinary row. -/
def ClearZero (x : Plan) : Prop :=
  ∀ s, x.live s → ∀ c, s.table .ordinary c → x.allows s .ordinary c

def checkTerm (positive : Bool) : Statement :=
  if positive then .disj (.atom .np) (equality .A .np)
  else .conj (.atom .np) (equality .A .np)

theorem check_signs (hs : System R) {d : Designation.{u}} (hd : Closed (instanceOf R) d)
    (ha : d ⟨equality .A .np⟩) (hb : d ⟨separation .B .np⟩)
    (hn : d ⟨separation .A .np⟩) (b : Bool) :
    yes d .A (checkTerm b) ∧ no d .B (checkTerm b) ∧
    (b = true → yes d .ordinary (checkTerm b)) ∧
    (b = false → no d .ordinary (checkTerm b)) ∧
    (b = true → no d .ordinary (checkTerm b) → d ⟨separation .ordinary .np⟩) := by
  cases b
  · exact ⟨use_one (p := equality .A .np) hs hd (fun _ _ h => ⟨h _ (.head _),h _ (.head _)⟩) ha,
      use_one (p := separation .B .np) hs hd (fun _ _ h => Or.inl (h _ (.head _))) hb,
      fun e => (by cases e),fun _ => use_one (p := separation .A .np) hs hd (fun _ _ h => Or.inr (h _ (.head _))) hn,
      fun e => (by cases e)⟩
  · exact ⟨use_one (p := equality .A .np) hs hd (fun _ _ h => Or.inl (h _ (.head _))) ha,
      use_two (p := separation .B .np) (q := separation .A .np) hs hd (fun _ _ h => ⟨h _ (.head _),h _ (.tail _ (.head _))⟩) hb hn,
      fun _ => use_one (p := equality .A .np) hs hd (fun _ _ h => Or.inr (h _ (.head _))) ha,fun e => (by cases e),
      fun _ k => use_one (p := .neg (.atW .ordinary (checkTerm true))) hs hd (fun _ _ h => (h _ (.head _)).1) k⟩

theorem backward_clear (hs : System R) (h : Connects R .B .A)
    (nh : ¬ R premises (separation .ordinary .np)) :
    ClearZero (plan (instanceOf.{u} R)) := by
  classical
  intro s hl c hc
  let S := instanceOf.{u} R
  let d := S.derives (context S)
  have hd : Closed S d := (instance_regular hs (context S)).1
  have hg := (instance_regular hs (context S)).2
  have ha : d ⟨equality .A .np⟩ := hg _ (.tail _ (.head _))
  have hb : d ⟨separation .B .np⟩ := hg _ (.tail _ (.tail _ (.head _)))
  have hba : S.derives [⟨separation .B .np⟩] ⟨separation .A .np⟩ :=
    (source_negative hs .np).mpr h
  have hn : d ⟨separation .A .np⟩ := hd.2 hba (by simpa using hb)
  let σ := fun a => checkTerm (decide (s.table .ordinary a))
  have hσ (a) := check_signs hs hd ha hb hn (decide (s.table .ordinary a))
  refine forced (i := .ordinary) (c := c) (pull_closed hs hd σ) hl ?_ ?_
  · rintro (⟨w,a⟩ | ⟨w,a⟩) k
    · cases w
      · exact (hσ a).2.2.1 (decide_eq_true k)
      · exact (hσ a).1
      · exact k.elim
    · cases w
      · exact (hσ a).2.2.2.1 (decide_eq_false k)
      · exact (k trivial).elim
      · exact (hσ a).2.1
  · exact fun k => nh ((hσ c).2.2.2.2 (decide_eq_true hc) k)

/-- Six possible off-diagonal edges. The tests for each direction are
independent of the choice of witness calculus. -/
def Limit (x : Plan) (G H : Prop) : Transport.Arrows := fun i j =>
  Permitted x G H i j ∧ (i = .A → j = .ordinary → G) ∧
    (i = .B → j = .ordinary → H) ∧ (i = .B → j = .A → ¬ H → ClearZero x)

theorem network_limit (k : Record.{u} R x G H J) (h : Connects R i j) : Limit x G H i j := by
  refine ⟨network_bound k h,?_,?_,?_⟩
  · rintro rfl rfl
    exact k.sources.1 h
  · rintro rfl rfl
    exact k.sources.2 h
  · rintro rfl rfl nh
    rw [← k.policy]
    exact backward_clear k.system h (fun e => nh (k.negative.mp e))

end Audit.Arbitrary.Observation
