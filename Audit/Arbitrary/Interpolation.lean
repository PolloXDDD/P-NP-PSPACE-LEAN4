import Audit.Arbitrary.Atomic

/-!
# A further constraint from full substitution

Suppose both endpoint tables have readings and neither has a certified
one. Uniform substitution of formulas forces a reading of the middle
table. The proof works with closed designations, without requiring
evaluation at a point or a disjunction property.
-/
namespace Audit.Arbitrary
open Modal Argument Existence

universe u

def StructuralConditions (W C : Spectrum) : Prop :=
  AtomicConditions W C ∧
  (W .neither → W .both → C .neither ∨ C .both ∨ W .npOnly)

namespace Interpolation

abbrev Designation := ULift.{u} Statement → Prop

def yes (d : Designation) (i : World) (p : Statement) : Prop := d ⟨.atW i p⟩
def no (d : Designation) (i : World) (p : Statement) : Prop := d ⟨.neg (.atW i p)⟩

def pull (d : Designation.{u}) (σ : Comparison → Statement) : Designation.{u} :=
  fun p => d ⟨p.down.subst σ⟩

variable {R : Logic} {d : Designation.{u}} {p q : Statement} {i : World}

theorem pull_closed_of (h : Closed (instanceOf R) d) (σ : Comparison → Statement)
    (hs : ∀ ⦃Γ p⦄, R Γ p → R (Γ.map (Formula.subst σ)) (p.subst σ)) :
    Closed (instanceOf R) (pull d σ) := by
  refine ⟨fun p q hq => h.1 ⟨p.down.subst σ⟩ ⟨q.down.subst σ⟩ hq,?_⟩
  intro Γ p hp hg
  let f := fun q : ULift.{u} Statement => (⟨q.down.subst σ⟩ : ULift.{u} Statement)
  have k : (instanceOf R).derives (Γ.map f) (f p) := by
    change R ((Γ.map f).map ULift.down) (p.down.subst σ)
    simpa only [f,List.map_map,Function.comp_def] using
      hs (Γ := Γ.map ULift.down) (p := p.down) hp
  apply h.2 k
  intro q hq
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  exact hg r hr

theorem pull_closed (hs : System R) (h : Closed (instanceOf R) d)
    (σ : Comparison → Statement) : Closed (instanceOf R) (pull d σ) :=
  pull_closed_of h σ (hs.substitution σ)

theorem use_base (ext : ∀ ⦃Γ p⦄, Entails Γ p → R Γ p) (h : Closed (instanceOf R) d)
    (he : Entails [p] q) (hp : d ⟨p⟩) : d ⟨q⟩ := by
  have k : (instanceOf.{u} R).derives [⟨p⟩] ⟨q⟩ := ext he
  exact h.2 k (fun r hr => (List.mem_singleton.mp hr).symm ▸ hp)

theorem use_one (hs : System R) (h : Closed (instanceOf R) d)
    (he : Entails [p] q) (hp : d ⟨p⟩) : d ⟨q⟩ :=
  use_base hs.extension h he hp

theorem use_two (hs : System R) (h : Closed (instanceOf R) d)
    {r : Statement} (he : Entails [p,q] r) (hp : d ⟨p⟩) (hq : d ⟨q⟩) : d ⟨r⟩ := by
  have k : (instanceOf.{u} R).derives [⟨p⟩,⟨q⟩] ⟨r⟩ := hs.extension he
  apply h.2 k
  intro t ht
  rcases List.mem_cons.mp ht with rfl | ht
  · exact hp
  · exact (List.mem_singleton.mp ht).symm ▸ hq

theorem lift_yes (hs : System R) (h : Closed (instanceOf R) d)
    (j : World) (hp : yes d i p) : yes d j (.atW i p) :=
  use_one (p := .atW i p) hs h (fun _ _ hg => hg (.atW i p) (.head _)) hp

theorem lift_no (hs : System R) (h : Closed (instanceOf R) d)
    (j : World) (hp : no d i p) : no d j (.atW i p) :=
  use_one (p := .neg (.atW i p)) hs h (fun _ _ hg => hg (.neg (.atW i p)) (.head _)) hp

theorem clash_iff (hs : System R) (h : Closed (instanceOf R) d) :
    yes d i (.conj p (.neg p)) ↔ yes d i p ∧ no d i p := by
  constructor
  · intro k
    exact ⟨use_one (p := .atW i (.conj p (.neg p))) hs h (fun _ _ hg => (hg _ (.head _)).1) k,
      use_one (p := .atW i (.conj p (.neg p))) hs h (fun _ _ hg => (hg _ (.head _)).2) k⟩
  · exact fun k => use_two (p := .atW i p) (q := .neg (.atW i p)) hs h
      (fun _ _ hg => ⟨hg _ (.head _),hg _ (.tail _ (.head _))⟩) k.1 k.2

theorem against_clash (hs : System R) (h : Closed (instanceOf R) d)
    (hp : yes d i p ∨ no d i p) : no d i (.conj p (.neg p)) := by
  rcases hp with hp|hn
  · exact use_one (p := .atW i p) hs h (fun _ _ hg => Or.inr (hg _ (.head _))) hp
  · exact use_one (p := .neg (.atW i p)) hs h (fun _ _ hg => Or.inl (hg _ (.head _))) hn

theorem middle (h : Closed (instanceOf R) d)
    (ha : ∀ c, yes d .A (.atom c))
    (hb : ∀ c, ¬ yes d .B (.atom c))
    (hn : ∀ c, no d .B (.atom c))
    (hp : yes d .ordinary (.atom .np))
    (hq : ¬ yes d .ordinary (.atom .space))
    (hr : no d .ordinary (.atom .space)) :
    Admits (instanceOf.{u} R) Scenario.npOnly.table permissive := by
  refine ⟨d,h,?_,?_,fun _ _ k => k.elim⟩
  · intro w c
    cases w with
    | A => exact iff_true_intro (ha c)
    | B => exact iff_false_intro (hb c)
    | ordinary =>
      cases c
      · exact iff_true_intro hp
      · exact iff_false_intro hq
  · intro w c k
    cases w with
    | A => exact (k trivial).elim
    | B => exact hn c
    | ordinary =>
      cases c
      · exact (k trivial).elim
      · exact hr

variable {d₀ d₁ : Designation.{u}}

/-- An objection at the ordinary name in the upper table supplies both
signs there. At the lower table use an A-glut as a named constant for p.
The two pullbacks agree on all required middle signs and jointly exclude
the unwanted assertions. -/
theorem splice (hs : System R)
    (h₀ : Reads (instanceOf R) Scenario.neither.table permissive d₀)
    (h₁ : Reads (instanceOf R) Scenario.both.table permissive d₁)
    (a b : Comparison) (ha : no d₀ .A (.atom a)) (hb : no d₁ .ordinary (.atom b)) :
    Admits (instanceOf.{u} R) Scenario.npOnly.table permissive := by
  let σ : Comparison → Statement
    | .np => equality .A a
    | .space => .atom a
  let τ : Comparison → Statement := fun _ => .atom b
  let e := pull d₀ σ
  let f := pull d₁ τ
  have he := pull_closed hs h₀.1 σ
  have hf := pull_closed hs h₁.1 τ
  have hd : Closed (instanceOf R) (fun p => e p ∧ f p) :=
    ⟨fun p q k => ⟨⟨(he.1 p q k.1).1,(hf.1 p q k.2).1⟩,
      ⟨(he.1 p q k.1).2,(hf.1 p q k.2).2⟩⟩,
      fun _ _ k g => ⟨he.2 k (fun p h => (g p h).1),hf.2 k (fun p h => (g p h).2)⟩⟩
  have ay : yes d₀ .A (.atom a) := (h₀.2.1 .A a).mpr trivial
  have bn : no d₁ .B (.atom b) := h₁.2.2.1 .B b (fun k => k)
  apply middle hd
  · intro c
    refine ⟨?_,(h₁.2.1 .A b).mpr trivial⟩
    cases c
    · exact lift_yes hs h₀.1 .A ay
    · exact ay
  · exact fun _ k => (h₁.2.1 .B b).mp k.2
  · intro c
    refine ⟨?_,bn⟩
    cases c
    · exact lift_no hs h₀.1 .B ha
    · exact h₀.2.2.1 .B a (fun k => k)
  · exact ⟨lift_yes hs h₀.1 .ordinary ay,(h₁.2.1 .ordinary b).mpr trivial⟩
  · exact fun k => (h₀.2.1 .ordinary a).mp k.1
  · exact ⟨h₀.2.2.1 .ordinary a (fun k => k),hb⟩

/-- If the upper reading has an A-glut but no ordinary glut on that
letter, substitute the contradiction itself for the space comparison. -/
theorem split (hs : System R)
    (h : Reads (instanceOf R) Scenario.both.table permissive d)
    (a : Comparison) (ha : no d .A (.atom a)) (ho : ¬ no d .ordinary (.atom a)) :
    Admits (instanceOf.{u} R) Scenario.npOnly.table permissive := by
  let σ : Comparison → Statement
    | .np => .atom a
    | .space => .conj (.atom a) (.neg (.atom a))
  have ay : yes d .A (.atom a) := (h.2.1 .A a).mpr trivial
  have byes : ¬ yes d .B (.atom a) := (h.2.1 .B a).mp
  have bn : no d .B (.atom a) := h.2.2.1 .B a (fun k => k)
  have oy : yes d .ordinary (.atom a) := (h.2.1 .ordinary a).mpr trivial
  apply middle (pull_closed hs h.1 σ)
  · intro c
    cases c
    · exact ay
    · exact (clash_iff hs h.1).mpr ⟨ay,ha⟩
  · intro c
    cases c
    · exact byes
    · exact fun k => byes ((clash_iff hs h.1).mp k).1
  · intro c
    cases c
    · exact bn
    · exact against_clash hs h.1 (Or.inr bn)
  · exact oy
  · exact fun k => ho ((clash_iff hs h.1).mp k).2
  · exact against_clash hs h.1 (Or.inl oy)

/-- If certification fails, some true place necessarily carries both signs
in the reading being considered. -/
theorem forced_glut {s : Scenario}
    (h : Reads (instanceOf R) s.table permissive d)
    (k : ¬ Admits (instanceOf.{u} R) s.table strict) :
    ∃ i c, s.table i c ∧ no d i (.atom c) := by
  apply Classical.byContradiction
  intro hg
  exact k ⟨d,h.1,h.2.1,h.2.2.1,fun i c _ hn hp => hg ⟨i,c,hp,hn⟩⟩

end Interpolation

open Interpolation

theorem interpolate {R : Logic} (hs : System R)
    (h₀ : Admits (instanceOf.{u} R) Scenario.neither.table permissive)
    (h₁ : Admits (instanceOf.{u} R) Scenario.both.table permissive)
    (k₀ : ¬ Admits (instanceOf.{u} R) Scenario.neither.table strict)
    (k₁ : ¬ Admits (instanceOf.{u} R) Scenario.both.table strict) :
    Admits (instanceOf.{u} R) Scenario.npOnly.table permissive := by
  obtain ⟨d₀,hd₀⟩ := h₀
  obtain ⟨d₁,hd₁⟩ := h₁
  obtain ⟨i,a,hi,ha⟩ := forced_glut hd₀ k₀
  have hA : i = .A := by cases i <;> first | rfl | cases hi
  subst i
  by_cases ho : ∃ b, no d₁ .ordinary (.atom b)
  · obtain ⟨b,hb⟩ := ho
    exact splice hs hd₀ hd₁ a b ha hb
  · obtain ⟨j,b,hj,hb⟩ := forced_glut hd₁ k₁
    cases j with
    | B => exact hj.elim
    | ordinary => exact (ho ⟨b,hb⟩).elim
    | A => exact Interpolation.split hs hd₁ b hb (fun hn => ho ⟨b,hn⟩)

theorem HasSpectra.structural {R : Logic} {W C : Spectrum}
    (h : HasSpectra (instanceOf.{u} R) W C) (hs : System R) : StructuralConditions W C := by
  refine ⟨h.atomic (system_reindexes hs),?_⟩
  intro h₀ h₁
  by_cases k₀ : C .neither
  · exact .inl k₀
  by_cases k₁ : C .both
  · exact .inr (.inl k₁)
  exact .inr (.inr ((h.1 _).mp (interpolate hs ((h.1 _).mpr h₀) ((h.1 _).mpr h₁)
    (fun k => k₀ ((h.2 _).mp k)) (fun k => k₁ ((h.2 _).mp k)))))

end Audit.Arbitrary
