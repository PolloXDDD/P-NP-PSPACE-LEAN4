import Audit.Arbitrary.Interpolation

/-!
# Realization under full uniform substitution

Each admissible pair of spectra has a single genuinely modal witness. Its
model family has a common component where all names agree and one component
for each permitted table. Endpoint components identify the ordinary name
with B or A. A component is either bivalent or propagates objections from B
to A. The choice is fixed for that component, so the family is stable under
substitution of arbitrary modal formulas.
-/
namespace Audit.Arbitrary.Structural
open Modal Argument Existence Reduction.Unknown

universe u
variable {V : Type} {M : Model V Comparison} {s t : Scenario} {W C : Spectrum}

def anchor : Scenario → Family Comparison
  | .neither => Pool.generated right
  | .npOnly => fun _ => True
  | .both => Pool.generated Pool.left

def Backward (M : Model V Comparison) : Prop :=
  ∀ p, Against M (M.name .B) p → Against M (M.name .A) p

def models (W C : Spectrum) : Family Comparison := fun M =>
  Pool.generated Pool.all M ∨ ∃ s, W s ∧ anchor s M ∧
    ((C s ∧ Bivalent M) ∨ (¬ C s ∧ Backward M))

def logic (W C : Spectrum) : Logic := Consequence (models W C)

theorem anchor_stable (s : Scenario) : Stable (anchor s) := by
  cases s
  · exact Pool.stable right
  · exact fun _ _ _ => trivial
  · exact Pool.stable Pool.left

theorem stable (W C : Spectrum) : Stable (models W C) := by
  rintro U N (hg | ⟨s,hw,ha,h⟩) σ
  · exact .inl (Pool.stable _ N hg σ)
  · refine .inr ⟨s,hw,anchor_stable s N ha σ,?_⟩
    rcases h with ⟨hc,hb⟩ | ⟨hc,hb⟩
    · exact .inl ⟨hc,fun w a => classical_fragment hb w (σ a)⟩
    · right
      refine ⟨hc,?_⟩
      intro p
      unfold Against
      rw [← eval_subst,← eval_subst]
      exact hb (p.subst σ)

theorem system (W C : Spectrum) :
    System (logic W C) ∧ DistinguishesPossibility (logic W C) := by
  have ht : models W C Pool.test := .inl (Pool.test_generated _)
  obtain ⟨hp,hm⟩ := modal_of_test ht
  exact ⟨semantic_system (stable W C) hp,hm⟩

def ordinaryValue : Scenario → Value → Comparison → Value
  | .neither, _, _ => .no
  | .npOnly, _, .np => .yes
  | .npOnly, _, .space => .no
  | .both, a, _ => a

def witness (s : Scenario) (a : Value) : Model World Comparison :=
  exampleModel (ordinaryValue s a) a

theorem anchored (s : Scenario) (a : Value) : anchor s (witness s a) := by
  cases s with
  | npOnly => exact trivial
  | neither =>
    apply (Pool.generated_iff (M := witness .neither a) (g := right) triangle_universal
      (fun _ _ h => h)).mpr
    intro i j h c
    cases i <;> cases j <;> first | rfl | contradiction
  | both =>
    apply (Pool.generated_iff (M := witness .both a) (g := Pool.left) triangle_universal
      (fun _ _ h => h)).mpr
    intro i j h c
    cases i <;> cases j <;> first | rfl | contradiction

theorem clean (s : Scenario) : Bivalent (witness s .yes) := by
  intro i c
  cases i <;> cases s <;> cases c <;>
    simp [witness,exampleModel,valuation,ordinaryValue,Value.yes,Value.no]

theorem dirty (s : Scenario) : Backward (witness s .both) := by
  intro p h
  exact (Reports.below_eval (M := witness s .both) (w := .B) (v := .A)
    triangle_universal p (fun _ => ⟨fun _ => trivial,fun _ => trivial⟩)).2 h

theorem supports {a : Value} (ha : a.pos) (s : Scenario) :
    Covers s.table (signs (witness s a)) ∧
      ∀ i c, (signs (witness s a) (.pos i c) ↔ s.table i c) := by
  constructor
  · rintro (⟨i,c⟩ | ⟨i,c⟩) h <;>
      cases i <;> cases c <;> cases s <;>
      first | exact ha | exact trivial | exact h | exact (h trivial).elim
  · intro i c
    cases i <;> cases c <;> cases s <;> first | exact Iff.rfl | exact iff_true_intro ha

theorem realize_clean (hw : W s) (hc : C s) :
    Admits (instanceOf.{u} (logic W C)) s.table strict := by
  have hm : models W C (witness s .yes) :=
    .inr ⟨s,hw,anchored _ _,.inl ⟨hc,clean _⟩⟩
  obtain ⟨hg,he⟩ := supports (a := .yes) trivial s
  apply point_admits hm hg
  rintro (⟨i,c⟩ | ⟨i,c⟩) h hn
  · exact h ((he i c).mp hn)
  · exact (clean s i c).mp hn ((he i c).mpr h.2)

theorem realize_weak (C : Spectrum) (hw : W s) :
    Admits (instanceOf.{u} (logic W C)) s.table permissive := by
  by_cases hc : C s
  · exact (greatest_policy.mp (realize_clean hw hc)).1
  have hm : models W C (witness s .both) :=
    .inr ⟨s,hw,anchored _ _,.inr ⟨hc,dirty _⟩⟩
  obtain ⟨hg,he⟩ := supports (a := .both) trivial s
  apply point_admits hm hg
  rintro (⟨i,c⟩ | ⟨i,c⟩) h hn
  · exact h ((he i c).mp hn)
  · exact h.1.elim

theorem transfer {g : Pool.Grouping} {i j : World} {c : Comparison}
    (h : Pool.generated g M) (he : g i = g j) (hp : signs M (.pos i c)) :
    signs M (.pos j c) := by
  change (M.val (M.name j) c).pos
  rw [← (Pool.generated_iff h.1 h.2.1).mp h i j he c]
  exact hp

theorem common_backward (h : Pool.generated Pool.all M) : Backward M := by
  intro p hp
  unfold Against
  rw [Pool.same_eval (i := .A) (j := .B) h rfl]
  exact hp

theorem upper_support (h : anchor .both M) (hg : Covers t.table (signs M)) :
    signs M (.pos .ordinary .space) :=
  transfer (g := Pool.left) (i := .A) h rfl (hg _ trivial)

theorem lower_support (h : anchor .neither M) (hg : Covers t.table (signs M))
    (ht : t.ordinary .np) : signs M (.pos .B .np) :=
  transfer (g := right) (i := .ordinary) h rfl (hg _ ht)

/-- A bivalent component with an endpoint anchor can cover only its own
ordinary case. A component for the middle case has no anchor constraint. -/
theorem locate (ha : anchor s M) (hb : Bivalent M) (hg : Covers t.table (signs M)) :
    s = t ∨ s = .npOnly := by
  cases s with
  | npOnly => exact .inr rfl
  | neither =>
    have hn : ¬ t.ordinary .np := fun hp =>
      (hb (M.name .B) .np).mp (hg (.neg .B .np) id) (lower_support ha hg hp)
    cases t
    · exact .inl rfl
    · exact (hn trivial).elim
    · exact (hn trivial).elim
  | both =>
    have hn : ¬ ¬ t.ordinary .space := fun hp =>
      (hb (M.name .ordinary) .space).mp (hg (.neg .ordinary .space) hp) (upper_support ha hg)
    cases t
    · exact (hn id).elim
    · exact (hn id).elim
    · exact .inl rfl

theorem certified_only (hc : Endpoints C)
    (h : Admits (instanceOf.{u} (logic W C)) t.table strict) : C t := by
  obtain ⟨V,M,hm,hg,he⟩ := separation_iff.mp h (.neg .A .np) ⟨trivial,trivial⟩
  have hn : ¬ Backward M := fun k => he (k (.atom .np) (hg (.neg .B .np) id))
  rcases hm with h | ⟨s,_,ha,⟨hs,hb⟩ | ⟨_,h⟩⟩
  · exact (hn (common_backward h)).elim
  · rcases locate ha hb hg with rfl | rfl
    · exact hs
    · cases t
      · exact (hc hs).1
      · exact hs
      · exact (hc hs).2
  · exact (hn h).elim

/-- Omitting the ordinary space assertion rules out every upper component.
A certified lower component would force the lower scenario itself. -/
theorem lower_test (h : Admits (instanceOf.{u} (logic W C)) t.table permissive)
    (ht : ¬ t.ordinary .space) :
    W .npOnly ∨ (W .neither ∧ (C .neither → t = .neither)) := by
  obtain ⟨V,M,hm,hg,he⟩ := separation_iff.mp h (.pos .ordinary .space) ht
  rcases hm with h | ⟨s,hw,ha,hc⟩
  · exact (he (transfer (i := .A) h rfl (hg (.pos .A .space) trivial))).elim
  cases s with
  | both => exact (he (upper_support ha hg)).elim
  | npOnly => exact .inl hw
  | neither =>
    right
    refine ⟨hw,fun hcert => ?_⟩
    have hb := (hc.resolve_right (fun k => k.1 hcert)).2
    exact ((locate ha hb hg).resolve_right (by decide)).symm

/-- Omitting the B assertion with ordinary NP support is dual to the
previous test on the two endpoint components. -/
theorem upper_test (h : Admits (instanceOf.{u} (logic W C)) t.table permissive)
    (ht : t.ordinary .np) :
    W .npOnly ∨ (W .both ∧ (C .both → t = .both)) := by
  obtain ⟨V,M,hm,hg,he⟩ := separation_iff.mp h (.pos .B .np) id
  rcases hm with h | ⟨s,hw,ha,hc⟩
  · exact (he (transfer (i := .A) h rfl (hg (.pos .A .np) trivial))).elim
  cases s with
  | neither => exact (he (lower_support ha hg ht)).elim
  | npOnly => exact .inl hw
  | both =>
    right
    refine ⟨hw,fun hcert => ?_⟩
    have hb := (hc.resolve_right (fun k => k.1 hcert)).2
    exact ((locate ha hb hg).resolve_right (by decide)).symm

theorem weak_only (hc : StructuralConditions W C)
    (h : Admits (instanceOf.{u} (logic W C)) t.table permissive) : W t := by
  cases t with
  | neither => exact (lower_test h id).elim (fun k => (hc.1.2.1 k).1) And.left
  | both => exact (upper_test h trivial).elim (fun k => (hc.1.2.1 k).2) And.left
  | npOnly =>
    rcases lower_test h id with k | ⟨hw₀,h₀⟩
    · exact k
    rcases upper_test h trivial with k | ⟨hw₁,h₁⟩
    · exact k
    rcases hc.2 hw₀ hw₁ with k | k | k
    · cases h₀ k
    · cases h₁ k
    · exact k

theorem spectra (h : StructuralConditions W C) :
    HasSpectra (instanceOf.{u} (logic W C)) W C :=
  ⟨fun _ => ⟨weak_only h,realize_weak C⟩,
   fun s => ⟨certified_only h.1.2.2,fun k => realize_clean (h.1.1 s k) k⟩⟩

end Audit.Arbitrary.Structural

namespace Audit.Arbitrary
open Modal Argument Existence

universe u

/-- Necessary and sufficient conditions under the repository's full modal
system axioms. The witness still distinguishes possibility from actuality. -/
theorem structural_iff (W C : Spectrum) :
    (∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
      HasSpectra (instanceOf.{u} R) W C) ↔ StructuralConditions W C := by
  constructor
  · exact fun ⟨_,hs,_,h⟩ => h.structural hs
  · intro h
    exact ⟨Structural.logic W C,(Structural.system W C).1,(Structural.system W C).2,
      Structural.spectra h⟩

end Audit.Arbitrary
