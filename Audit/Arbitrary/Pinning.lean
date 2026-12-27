import Audit.Arbitrary.Patterns

/-!
# A single source suffices

The thirteen-pattern bound already holds in arbitrary syntax. In addition
to reindexing the letters, it suffices that a realized row can have its
first comparison read everywhere from A, with both signs copied faithfully.
No modalities, structural rules or negation laws are assumed in the bound.
-/
namespace Audit.Arbitrary
open Argument Modal Existence

universe u

def pinIndex (j i : World) : Comparison → World
  | .np => j
  | .space => i

def pin (j : World) (X : Row) : Row :=
  row (fun i c => X (.pos (pinIndex j i c) c))
    (fun i c => X (.neg (pinIndex j i c) c))

def Pins {L : Type u} (S : Language L) (j : World) : Prop :=
  ∀ X, Realizes S X → Realizes S (pin j X)

variable {L : Type u} {S : Language L} {X : Row} {s : Scenario}

theorem Realizes.reindex (h : Realizes S X) (hr : Reindexes S)
    (σ : Comparison → Comparison) : Realizes S (changeLetters σ X) := by
  obtain ⟨d,⟨hp,hd⟩,he⟩ := h
  obtain ⟨f,hf,hn,hc,hs⟩ := hr σ
  refine ⟨fun p => d (f p),⟨?_,?_⟩,?_⟩
  · intro p q h
    rw [hc] at h
    exact hp _ _ h
  · intro Γ p h hg
    apply hd (hs h)
    intro q hq
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
    exact hg r hr
  · rintro (⟨i,c⟩ | ⟨i,c⟩)
    · simp only [form,hf]
      exact he (.pos i (σ c))
    · simp only [form,hn,hf]
      exact he (.neg i (σ c))

theorem dirty_row (h : Admits S s.table permissive) (k : ¬ Admits S s.table strict) :
    ∃ N, Realizes S (row s.table N) ∧ (∀ i c, ¬ s.table i c → N i c) ∧
      ∃ i c, s.table i c ∧ N i c := by
  obtain ⟨N,hr,ho,_⟩ := admits_rows.mp h
  refine ⟨N,hr,ho,?_⟩
  apply Classical.byContradiction
  exact fun hn => k (admits_rows.mpr ⟨N,hr,ho,fun i c _ hd ht => hn ⟨i,c,ht,hd⟩⟩)

namespace Pinning

def swap : Comparison → Comparison
  | .np => .space
  | .space => .np

theorem lower (hr : Reindexes S) (hp : Pins S .A)
    (h : Admits S Scenario.neither.table permissive)
    (k : ¬ Admits S Scenario.neither.table strict) :
    ∃ X, Realizes S X ∧ Covers Scenario.npOnly.table X ∧
      ¬ X (.pos .B .space) ∧ ¬ X (.pos .ordinary .space) := by
  obtain ⟨N,hr₀,hn,i,a,hi,ha⟩ := dirty_row h k
  have hA : i = .A := by cases i <;> first | rfl | cases hi
  subst i
  have hb : N .B a := hn .B a id
  have ho : N .ordinary a := hn .ordinary a id
  refine ⟨_,hp _ (hr₀.reindex hr (fun _ => a)),?_,id,id⟩
  rintro (⟨i,c⟩ | ⟨i,c⟩) h
  all_goals
    cases i <;> cases c <;>
      first | exact trivial | exact ha | exact hb | exact ho | exact h | exact (h trivial).elim

theorem upper (hr : Reindexes S) (hp : Pins S .A)
    (h : Admits S Scenario.both.table permissive)
    (k : ¬ Admits S Scenario.both.table strict) :
    ∃ X, Realizes S X ∧ Covers Scenario.npOnly.table X ∧ ¬ X (.pos .B .np) := by
  obtain ⟨N,hr₁,hn,i,b,hi,hb⟩ := dirty_row h k
  have hB : N .B b := hn .B b id
  have e := hr₁.reindex hr (fun _ => b)
  cases i with
  | B => cases hi
  | ordinary =>
    refine ⟨_,e,?_,id⟩
    rintro (⟨i,c⟩ | ⟨i,c⟩) h
    all_goals
      cases i <;> cases c <;>
        first | exact trivial | exact hb | exact hB | exact h | exact (h trivial).elim
  | A =>
    refine ⟨_,(hp _ e).reindex hr swap,?_,id⟩
    rintro (⟨i,c⟩ | ⟨i,c⟩) h
    all_goals
      cases i <;> cases c <;>
        first | exact trivial | exact hb | exact hB | exact h | exact (h trivial).elim

end Pinning

theorem pin_interpolation (hr : Reindexes S) (hp : Pins S .A)
    (h₀ : Admits S Scenario.neither.table permissive)
    (h₁ : Admits S Scenario.both.table permissive)
    (k₀ : ¬ Admits S Scenario.neither.table strict)
    (k₁ : ¬ Admits S Scenario.both.table strict) :
    Admits S Scenario.npOnly.table permissive := by
  obtain ⟨X,hx,cx,hb,ho⟩ := Pinning.lower hr hp h₀ k₀
  obtain ⟨Y,hy,cy,hn⟩ := Pinning.upper hr hp h₁ k₁
  apply admits_visible.mpr
  rintro (⟨i,c⟩ | ⟨i,c⟩) ha hv
  · have dx := visible_iff.mp hv X hx cx
    have dy := visible_iff.mp hv Y hy cy
    cases i <;> cases c <;> first | exact ha trivial | exact hn dy | exact hb dx | exact ho dx
  · exact ha.1

theorem HasSpectra.pinned {W C : Spectrum} (h : HasSpectra S W C)
    (hr : Reindexes S) (hp : Pins S .A) : StructuralConditions W C := by
  refine ⟨h.atomic hr,fun h₀ h₁ => ?_⟩
  by_cases k₀ : C .neither
  · exact .inl k₀
  by_cases k₁ : C .both
  · exact .inr (.inl k₁)
  exact .inr (.inr ((h.1 _).mp (pin_interpolation hr hp ((h.1 _).mpr h₀) ((h.1 _).mpr h₁)
    (fun k => k₀ ((h.2 _).mp k)) (fun k => k₁ ((h.2 _).mp k)))))

open Interpolation

/-- Replace just the NP letter by its evaluation at one fixed name. -/
def pinLetter (j : World) : Comparison → Statement
  | .np => equality j .np
  | .space => .atom .space

theorem pins_of_rule {R : Logic} (j : World)
    (ext : ∀ ⦃Γ p⦄, Entails Γ p → R Γ p)
    (hs : ∀ ⦃Γ p⦄, R Γ p → R (Γ.map (Formula.subst (pinLetter j))) (p.subst (pinLetter j))) :
    Pins (instanceOf.{u} R) j := by
  rintro X ⟨d,hd,hx⟩
  refine ⟨_,pull_closed_of hd (pinLetter j) hs,?_⟩
  intro a
  let b : Literal := match a with
    | .pos i c => .pos (pinIndex j i c) c
    | .neg i c => .neg (pinIndex j i c) c
  have hb : pin j X a = X b := by cases a <;> rfl
  rw [hb,← hx]
  let f := (form (instanceOf.{u} R) a).down.subst (pinLetter j)
  let g := (form (instanceOf.{u} R) b).down
  have he (V : Type) (M : Model V Comparison) (w : V) : Holds M w f ↔ Holds M w g := by
    cases a with
    | pos i c | neg i c => cases c <;> exact Iff.rfl
  exact ⟨use_base (p := f) (q := g) ext hd (fun M w h => (he _ M w).mp (h _ (.head _))),
    use_base (p := g) (q := f) ext hd (fun M w h => (he _ M w).mpr (h _ (.head _)))⟩

theorem system_pins {R : Logic} (h : System R) (i : World) : Pins (instanceOf.{u} R) i :=
  pins_of_rule i h.extension (h.substitution (pinLetter i))

/-- The same thirteen possibilities already characterize arbitrary systems
that support the two specified operations on observations. -/
theorem pinned_iff (W C : Spectrum) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ Pins S .A ∧
      HasSpectra S W C) ↔ StructuralConditions W C := by
  constructor
  · exact fun ⟨_,_,_,hr,hp,h⟩ => h.pinned hr hp
  · intro h
    obtain ⟨R,hs,_,k⟩ := (structural_iff.{u} ..).mpr h
    exact ⟨_,instanceOf R,instance_nonexplosive hs.nonexplosive,
      system_reindexes hs,system_pins hs .A,k⟩

end Audit.Arbitrary
