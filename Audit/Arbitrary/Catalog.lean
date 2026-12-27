import Audit.Arbitrary.Outputs

/-!
# Fixing both outputs in arbitrary and reindexable languages

A row for each permitted scenario controls the readings. An extra row
supports exactly the requested outputs on the original premises. Any of
its reindexings that covers a whole table contains every positive sign
and both objections at A, so it cannot introduce a new reading.
-/
namespace Audit.Arbitrary.Outputs
open Modal Argument Existence Reduction.Unknown Requests

universe u

variable {W C : Spectrum} {P N : Prop} {s t : Scenario} {K : Table}
variable {D : Renamings} {σ : Comparison → Comparison} {X : Row}

def entry (s : Scenario) (σ : Comparison → Comparison) (cert N : Prop) : Row :=
  row (fun i c => s.table i (σ c))
    (fun i c => ¬ s.table i (σ c) ∨ (i = .A ∧ ¬ cert) ∨ (i = .ordinary ∧ N))

def control (P N : Prop) (σ : Comparison → Comparison) : Row :=
  row (fun i c => i ≠ .ordinary ∨ P ∨ σ c = .np)
    (fun i c => match i with
      | .A => True
      | .B => σ c = .np
      | .ordinary => N)

def catalog (D : Renamings) (W C : Spectrum) (P N : Prop) (X : Row) : Prop :=
  X = (fun _ => True) ∨
    (∃ σ, D σ ∧ X = control P N σ) ∨
    ∃ s σ, D σ ∧ W s ∧ X = entry s σ (C s) N

theorem catalog_modal (D : Renamings) (W C : Spectrum) (P N : Prop) :
    Paraconsistent (canonical (catalog D W C P N)) ∧
      DistinguishesPossibility (canonical (catalog D W C P N)) := by
  apply modal_of_test
  left
  change signs (display (fun _ => True)) = _
  exact signs_display _

theorem catalog_substitution (W C : Spectrum) (P N : Prop) :
    AtomSubstitution (canonical (catalog allMaps W C P N)) := by
  intro σ Γ p hp V M hm w hg
  let τ : Comparison → Statement := fun c => .atom (σ c)
  have he : signs (revalue M τ) = changeLetters σ (signs M) := by
    funext a
    cases a <;> rfl
  have hr : catalog allMaps W C P N (signs (revalue M τ)) := by
    rw [he]
    change catalog allMaps W C P N (signs M) at hm
    rcases hm with h | ⟨f,_,h⟩ | ⟨s,f,_,hs,h⟩
    · left
      rw [h]
      funext a
      cases a <;> rfl
    · refine .inr (.inl ⟨f ∘ σ,trivial,?_⟩)
      rw [h]
      funext a
      cases a <;> rfl
    · refine .inr (.inr ⟨s,f ∘ σ,trivial,hs,?_⟩)
      rw [h]
      funext a
      cases a <;> rfl
  unfold Holds
  rw [eval_subst]
  exact hp (revalue M τ) hr w ((models_subst ..).mp hg)

theorem catalog_forces (hl : Limits W C P N) (hx : catalog D W C P N X) :
    (P → ∀ c, X (.pos .ordinary c)) ∧ (N → X (.neg .ordinary .np)) := by
  rcases hx with rfl | ⟨σ,_,rfl⟩ | ⟨s,σ,_,hw,rfl⟩
  · exact ⟨fun _ _ => trivial,fun _ => trivial⟩
  · exact ⟨fun hp _ => .inr (.inl hp),id⟩
  · refine ⟨fun hp c => ?_,fun hn => .inr (.inr ⟨rfl,hn⟩)⟩
    rw [hl.1 hp s hw]
    trivial

theorem catalog_outputs (hd : D id) (hl : Limits W C P N) :
    Requests.Outputs (instanceOf.{u} (canonical (catalog D W C P N))) P N := by
  let M := display (control P N id)
  have hm : namedModels (catalog D W C P N) M := by
    change catalog D W C P N (signs (display _))
    rw [signs_display]
    exact .inr (.inl ⟨id,hd,rfl⟩)
  have hg : Models M none premises :=
    (models_cons ..).mpr ⟨.inl (by decide : World.A ≠ .ordinary),
      (models_cons ..).mpr ⟨.inl (by decide : World.A ≠ .ordinary),
        (models_cons ..).mpr ⟨rfl,models_nil _ _⟩⟩⟩
  constructor
  · constructor
    · intro k
      have he : World.ordinary ≠ .ordinary ∨ P ∨ Comparison.space = .np := (k M hm none hg).2
      exact (he.resolve_left (fun e => e rfl)).resolve_right (by decide)
    · intro hp U V h _ _
      have e := (catalog_forces hl (D := D) (X := signs V) h).1 hp
      exact ⟨e .np,e .space⟩
  · constructor
    · exact fun k => k M hm none hg
    · intro hn U V h _ _
      exact (catalog_forces hl (D := D) (X := signs V) h).2 hn

/-- A single forbidden assertion separates each target from inappropriate
rows. For the top scenario use the false assertion at B. -/
def boundary : Scenario → World × Comparison
  | .neither => (.ordinary,.np)
  | .npOnly => (.ordinary,.space)
  | .both => (.B,.np)

def separator (t : Scenario) : Literal := .pos (boundary t).1 (boundary t).2

theorem separator_banned (t : Scenario) (K : Table) : banned t.table K (separator t) := by
  cases t <;> exact id

theorem control_covers (hg : Covers t.table (control P N σ)) :
    ∀ i c, control P N σ (.pos i c) :=
  fun _ c => .inr (.inr (hg (.neg .B c) id))

/-- On constant source scenarios the one missing assertion identifies the
target, even if the two comparison letters have been interchanged. -/
theorem locate_entry {cert : Prop} (hg : Covers t.table (entry s σ cert N))
    (he : ¬ entry s σ cert N (separator t)) :
    s = t ∨ (s = .npOnly ∧ σ ≠ id) := by
  have hp : t.ordinary .np → s.ordinary (σ .np) := hg (.pos .ordinary .np)
  have hq : t.ordinary .space → s.ordinary (σ .space) := hg (.pos .ordinary .space)
  cases s with
  | neither =>
    cases t
    · exact .inl rfl
    · exact (hp trivial).elim
    · exact (hp trivial).elim
  | both =>
    cases t
    · exact (he trivial).elim
    · exact (he trivial).elim
    · exact .inl rfl
  | npOnly =>
    by_cases e : σ = id
    · subst σ
      cases t
      · exact (he trivial).elim
      · exact .inl rfl
      · exact (hq trivial).elim
    · exact .inr ⟨rfl,e⟩

theorem catalog_weak (hw : ∀ f, D f → f ≠ id → Endpoints W)
    (h : Admits (instanceOf.{u} (canonical (catalog D W C P N))) t.table permissive) :
    W t := by
  obtain ⟨X,hx,hg,he⟩ := canonical_admits.mp h (separator t) (separator_banned t permissive)
  rcases hx with rfl | ⟨σ,_,rfl⟩ | ⟨s,σ,hd,hs,rfl⟩
  · exact (he trivial).elim
  · exact (he (control_covers hg _ _)).elim
  · rcases locate_entry hg he with rfl | ⟨rfl,hσ⟩
    · exact hs
    · cases t
      · exact (hw _ hd hσ hs).1
      · exact hs
      · exact (hw _ hd hσ hs).2

theorem catalog_strict (hl : Limits W C P N) (hc : Respects D C)
    (h : Admits (instanceOf.{u} (canonical (catalog D W C P N))) t.table strict) :
    C t := by
  obtain ⟨X,hx,hg,he⟩ := canonical_admits.mp h (.neg .A .np) ⟨trivial,trivial⟩
  rcases hx with rfl | ⟨σ,_,rfl⟩ | ⟨s,σ,hd,_,rfl⟩
  · exact (he trivial).elim
  · exact (he trivial).elim
  · have hs : C s := Classical.byContradiction fun k => he (.inr (.inl ⟨rfl,k⟩))
    refine hc s t σ hd ?_ hs
    intro c
    refine ⟨hg (.pos .ordinary c),fun k => Classical.byContradiction fun ht => ?_⟩
    rcases hg (.neg .ordinary c) ht with h | ⟨h,_⟩ | ⟨_,hn⟩
    · exact h k
    · cases h
    · rw [hl.2 hn s hs] at k
      exact k

theorem catalog_admits (hd : D id) (hl : Limits W C P N) (hs : W s) {b : Prop}
    (hc : b → C s) :
    Admits (instanceOf.{u} (canonical (catalog D W C P N))) s.table (fun _ _ => b) := by
  apply canonical_admits.mpr
  intro a ha
  refine ⟨entry s id (C s) N,.inr (.inr ⟨s,id,hd,hs,rfl⟩),?_,?_⟩
  · rintro (⟨i,c⟩ | ⟨i,c⟩) h
    · exact h
    · exact .inl h
  · cases a with
    | pos i c => exact ha
    | neg i c =>
      have h : s.table i c := ha.2
      have e := hc ha.1
      rintro (hn | ⟨_,hk⟩ | ⟨rfl,hn⟩)
      · exact hn h
      · exact hk e
      · rw [hl.2 hn s e] at h
        exact h

theorem catalog_fits (hd : D id) (hl : Limits W C P N) (hn : Nested W C)
    (hw : ∀ f, D f → f ≠ id → Endpoints W) (hc : Respects D C) :
    Fits (instanceOf.{u} (canonical (catalog D W C P N))) W C P N :=
  ⟨⟨fun _ => ⟨catalog_weak hw,fun k => catalog_admits hd hl k (fun e => e.elim)⟩,
    fun s => ⟨catalog_strict hl hc,fun k => catalog_admits hd hl (hn s k) (fun _ => k)⟩⟩,
    catalog_outputs hd hl⟩

def ArbitraryFits (W C : Spectrum) (P N : Prop) : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ Fits S W C P N

def AtomicFits (W C : Spectrum) (P N : Prop) : Prop :=
  ∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ Fits S W C P N

theorem exact_arbitrary_iff (W C : Spectrum) (P N : Prop) :
    ArbitraryFits.{u} W C P N ↔ Nested W C ∧ Limits W C P N := by
  constructor
  · exact fun ⟨_,_,_,h⟩ => ⟨h.1.nested,limits h.1 h.2.demands⟩
  · rintro ⟨h,hl⟩
    exact ⟨_,_,instance_nonexplosive (catalog_modal onlyId W C P N).1,
      catalog_fits rfl hl h (fun _ e he => (he e).elim) (respects_id C)⟩

theorem exact_atomic_iff (W C : Spectrum) (P N : Prop) :
    AtomicFits.{u} W C P N ↔ AtomicConditions W C ∧ Limits W C P N := by
  constructor
  · exact fun ⟨_,_,_,hr,h⟩ => ⟨h.1.atomic hr,limits h.1 h.2.demands⟩
  · rintro ⟨⟨h,hw,hc⟩,hl⟩
    exact ⟨_,_,instance_nonexplosive (catalog_modal allMaps W C P N).1,
      instance_reindexes (catalog_substitution W C P N),
      catalog_fits trivial hl h (fun _ _ _ => hw) (respects_all hc)⟩

end Audit.Arbitrary.Outputs
