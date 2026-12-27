import Audit.Arbitrary.Requests
import Audit.Arbitrary.Patterns

/-!
# How the two derivability answers constrain the reading spectra

A full system can substitute one formula for both comparison letters. This
connects absence of a derivation in the original three-premise context with
existence of a reading of a hypothetical table.
-/
namespace Audit.Arbitrary.Outputs
open Modal Argument Reduction.Unknown Existence Interpolation Requests

universe u

def Limits (W C : Spectrum) (P N : Prop) : Prop :=
  (P → ∀ s, W s → s = .both) ∧ (N → ∀ s, C s → s = .neither)

def Constraints (W C : Spectrum) (P N : Prop) : Prop :=
  StructuralConditions W C ∧ Limits W C P N ∧
    (N → ¬ P → W .neither) ∧ (P → ¬ N → W .both → C .both)

variable {L : Type u} {S : Language L} {W C : Spectrum} {P N : Prop}

theorem limits (h : HasSpectra S W C) (k : Demands S P N) : Limits W C P N := by
  constructor
  · intro hp s hw
    have e := (needed (scenario_opposed s) ((h.1 s).mpr hw) k).1 hp .space
    cases s <;> first | rfl | cases e
  · intro hn s hc
    have e := (needed (scenario_opposed s) ((h.2 s).mpr hc) k).2 hn trivial
    cases s <;> first | rfl | exact (e trivial).elim

variable {R : Logic} {d : Designation.{u}} {p : Statement}

/-- Substitute the same formula into both slots. No new premises are
assumed at the other comparison. -/
theorem constant_context (ha : yes d .A p) (hb : no d .B p) :
    ∀ q ∈ context (instanceOf R), pull d (fun _ => p) q := by
  intro q hq
  simp only [context,List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl <;> first | exact ha | exact hb

theorem positive_rule (hs : System R) (hd : Closed (instanceOf R) d)
    (h : R premises goal) (ha : yes d .A p) (hb : no d .B p) :
    yes d .ordinary p := by
  have k := pull_closed hs hd (fun _ => p)
  have hg : (instanceOf.{u} R).derives (context (instanceOf R)) (result (instanceOf R)) := h
  exact (k.1 _ _ (k.2 hg (constant_context ha hb))).1

theorem negative_rule (hs : System R) (hd : Closed (instanceOf R) d)
    (h : R premises (separation .ordinary .np)) (ha : yes d .A p) (hb : no d .B p) :
    no d .ordinary p := by
  have k := pull_closed hs hd (fun _ => p)
  have hg : (instanceOf.{u} R).derives (context (instanceOf R)) (objection (instanceOf R)) := h
  exact k.2 hg (constant_context ha hb)

/-- A glut at B upgrades the negative rule to positive support. Use the
negative rule on the disjunction of a formula with its negation. -/
theorem from_glut_B (hs : System R) (hd : Closed (instanceOf R) d)
    (h : R premises (separation .ordinary .np))
    (ha : yes d .A p) (hb : no d .B p) (hy : yes d .B p) : yes d .ordinary p := by
  let q : Statement := .disj p (.neg p)
  have a : yes d .A q := use_one (p := .atW .A p) hs hd
    (fun _ _ hg => Or.inl (hg _ (.head _))) ha
  have b : no d .B q := use_two (p := .neg (.atW .B p)) (q := .atW .B p) hs hd
    (fun _ _ hg => ⟨hg _ (.head _),hg _ (.tail _ (.head _))⟩) hb hy
  exact use_one (p := .neg (.atW .ordinary q)) hs hd
    (fun _ _ hg => (hg _ (.head _)).2) (negative_rule hs hd h a b)

/-- Dually the positive rule reflects an A-glut at the ordinary name. -/
theorem from_glut_A (hs : System R) (hd : Closed (instanceOf R) d)
    (h : R premises goal) (ha : yes d .A p) (hb : no d .B p) (hn : no d .A p) :
    no d .ordinary p :=
  ((clash_iff hs hd).mp (positive_rule hs hd h
    ((clash_iff hs hd).mpr ⟨ha,hn⟩) (against_clash hs hd (.inr hb)))).2

/-- Use the conjunction of the two letters as a single test formula.
At A it is asserted. At B it is opposed. If the positive goal fails,
the negative rule forces a reading where both ordinary comparisons fail. -/
theorem lower_of_negative_only (hs : System R)
    (hn : R premises (separation .ordinary .np)) (hp : ¬ R premises goal) :
    Admits (instanceOf.{u} R) Scenario.neither.table permissive := by
  let S := instanceOf.{u} R
  let d := S.derives (context S)
  let p : Statement := .conj (.atom .np) (.atom .space)
  have ⟨hd,hg⟩ := instance_regular.{u} hs (context S)
  have ha : yes d .A p := use_two (p := equality .A .np) (q := equality .A .space)
    hs hd (fun _ _ k => ⟨k _ (.head _),k _ (.tail _ (.head _))⟩)
    (hg _ (.tail _ (.head _))) (hg _ (.head _))
  have hb : no d .B p := use_one (p := separation .B .np) hs hd
    (fun _ _ k => Or.inl (k _ (.head _))) (hg _ (.tail _ (.tail _ (.head _))))
  have ho : ¬ yes d .ordinary p := fun k => hp (use_one (p := .atW .ordinary p) (q := goal)
    hs hd (fun _ _ h => h (.atW .ordinary p) (.head _)) k)
  have hy : ¬ yes d .B p := fun k => ho (from_glut_B hs hd hn ha hb k)
  have hx := negative_rule hs hd hn ha hb
  refine ⟨_,pull_closed hs hd (fun _ => p),?_,?_,fun _ _ k => k.elim⟩
  · intro i _
    cases i
    · exact iff_false_intro ho
    · exact iff_true_intro ha
    · exact iff_false_intro hy
  · intro i _ k
    cases i
    · exact hx
    · exact (k trivial).elim
    · exact hb

/-- In the positive-only case the only further obstacle to a certified
upper reading is a derivation of the false B assertion from the context. -/
theorem upper_of_positive_only (hs : System R)
    (hp : R premises goal) (hn : ¬ R premises (separation .ordinary .np))
    (hy : ¬ R premises (equality .B .np)) :
    Admits (instanceOf.{u} R) Scenario.both.table strict := by
  let S := instanceOf.{u} R
  let d := S.derives (context S)
  let p : Statement := .atom .np
  have ⟨hd,hg⟩ := instance_regular.{u} hs (context S)
  have ha : yes d .A p := hg _ (.tail _ (.head _))
  have hb : no d .B p := hg _ (.tail _ (.tail _ (.head _)))
  have ho := positive_rule hs hd hp ha hb
  have he : ¬ no d .A p := fun k => hn (from_glut_A hs hd hp ha hb k)
  refine ⟨_,pull_closed hs hd (fun _ => p),?_,?_,?_⟩
  · intro i _
    cases i
    · exact iff_true_intro ho
    · exact iff_true_intro ha
    · exact iff_false_intro hy
  · intro i _ k
    cases i
    · exact (k trivial).elim
    · exact (k trivial).elim
    · exact hb
  · intro i _ _ k ht
    cases i
    · exact hn k
    · exact he k
    · exact ht

theorem no_false_source {s : Scenario} {K : Table}
    (h : Admits (instanceOf.{u} R) s.table K) : ¬ R premises (equality .B .np) := by
  obtain ⟨d,hd⟩ := h
  intro hp
  have hg : (instanceOf.{u} R).derives (context (instanceOf R))
      ((instanceOf R).eqAt .B .np) := hp
  exact (hd.2.1 .B .np).mp (hd.1.2 hg (context_holds (scenario_opposed _) hd))

theorem lower_iff (hs : System R) (hn : R premises (separation .ordinary .np)) :
    Admits (instanceOf.{u} R) Scenario.neither.table permissive ↔ ¬ R premises goal := by
  refine ⟨?_,lower_of_negative_only hs hn⟩
  intro ha hp
  have hd : Demands (instanceOf.{u} R) True True := ⟨fun _ => hp,fun _ => hn⟩
  exact (needed (scenario_opposed _) ha hd).1 trivial .np

theorem upper_iff (hs : System R) (hp : R premises goal) :
    Admits (instanceOf.{u} R) Scenario.both.table strict ↔
      ¬ R premises (separation .ordinary .np) ∧ ¬ R premises (equality .B .np) := by
  refine ⟨fun ha => ⟨?_,no_false_source ha⟩,fun k => upper_of_positive_only hs hp k.1 k.2⟩
  intro hn
  have hd : Demands (instanceOf.{u} R) True True := ⟨fun _ => hp,fun _ => hn⟩
  exact (needed (scenario_opposed _) ha hd).2 trivial trivial trivial

def Fits (S : Language L) (W C : Spectrum) (P N : Prop) : Prop :=
  HasSpectra S W C ∧ Requests.Outputs S P N

theorem constraints (hs : System R) (h : Fits (instanceOf.{u} R) W C P N) :
    Constraints W C P N := by
  refine ⟨h.1.structural hs,limits h.1 h.2.demands,?_,?_⟩
  · intro hn hp
    exact (h.1.1 _).mp ((lower_iff hs (h.2.2.mpr hn)).mpr (fun k => hp (h.2.1.mp k)))
  · intro hp hn hw
    exact (h.1.2 _).mp ((upper_iff hs (h.2.1.mpr hp)).mpr
      ⟨fun k => hn (h.2.2.mp k),no_false_source ((h.1.1 _).mpr hw)⟩)

end Audit.Arbitrary.Outputs
