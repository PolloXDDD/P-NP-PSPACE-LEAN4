import Audit.Arbitrary.Separation

/-!
# Exact spectra with and without reindexing

In a permissive-only case both assertions at A receive objections too.
Every other entry is bivalent. This keeps two distinct ordinary tables
from covering each other's requirements. A full row witnesses nonexplosion
without affecting any of the readings being tested.
-/
namespace Audit.Arbitrary
open Modal Argument Existence

universe u
abbrev Renamings := (Comparison → Comparison) → Prop

def Matches (s t : Scenario) (σ : Comparison → Comparison) : Prop :=
  ∀ c, t.ordinary c ↔ s.ordinary (σ c)

def Respects (D : Renamings) (U : Spectrum) : Prop :=
  ∀ s t σ, D σ → Matches s t σ → U s → U t

def sample (s : Scenario) (σ : Comparison → Comparison) (clean : Prop) : Row :=
  row (fun i c => s.table i (σ c))
    (fun i c => (¬ s.table i (σ c)) ∨ (i = .A ∧ ¬ clean))

def collection (D : Renamings) (W C : Spectrum) (X : Row) : Prop :=
  X = (fun _ => True) ∨
    ∃ s σ, D σ ∧ W s ∧ X = sample s σ (C s)

variable {s t : Scenario} {σ : Comparison → Comparison} {b : Prop}
variable {W C : Spectrum} {D : Renamings}

theorem Matches.table (h : Matches s t σ) (i : World) (c : Comparison) :
    t.table i c ↔ s.table i (σ c) := by
  cases i
  · exact h c
  · exact Iff.rfl
  · exact Iff.rfl

theorem sample_covers : Covers t.table (sample s σ b) ↔ Matches s t σ := by
  constructor
  · intro h c
    refine ⟨h (.pos .ordinary c),?_⟩
    intro hp
    apply Classical.byContradiction
    intro hn
    exact (h (.neg .ordinary c) hn).elim (fun k => k hp) (fun k => by cases k.1)
  · rintro h (⟨i,c⟩ | ⟨i,c⟩) hk
    · exact (h.table i c).mp hk
    · exact Or.inl (fun k => hk ((h.table i c).mpr k))

theorem collection_admits (D : Renamings) (W C : Spectrum) (t : Scenario) (k : Prop) :
    Admits (instanceOf.{u} (canonical (collection D W C))) t.table (fun _ _ => k) ↔
      ∃ s σ, D σ ∧ W s ∧ (k → C s) ∧ Matches s t σ := by
  rw [canonical_admits]
  constructor
  · intro h
    by_cases hk : k
    · obtain ⟨X,hx,hg,hn⟩ := h (.neg .A .np) ⟨hk,trivial⟩
      rcases hx with rfl | ⟨s,σ,hd,hw,rfl⟩
      · exact (hn trivial).elim
      · exact ⟨s,σ,hd,hw,fun _ => Classical.byContradiction fun hc =>
          hn (.inr ⟨rfl,hc⟩),sample_covers.mp hg⟩
    · obtain ⟨X,hx,hg,hn⟩ := h (.pos .B .np) (fun hf => hf)
      rcases hx with rfl | ⟨s,σ,hd,hw,rfl⟩
      · exact (hn trivial).elim
      · exact ⟨s,σ,hd,hw,fun k => (hk k).elim,sample_covers.mp hg⟩
  · rintro ⟨s,σ,hd,hw,hc,h⟩ a ha
    refine ⟨_,Or.inr ⟨s,σ,hd,hw,rfl⟩,sample_covers.mpr h,?_⟩
    cases a with
    | pos i c => exact fun hp => ha ((h.table i c).mpr hp)
    | neg i c =>
      exact fun hn => hn.elim (fun h' => h' ((h.table i c).mp ha.2))
        (fun h' => h'.2 (hc ha.1))

theorem collection_spectra (hd : D id) (hw : Respects D W) (hc : Respects D C)
    (hn : Nested W C) :
    HasSpectra (instanceOf.{u} (canonical (collection D W C))) W C := by
  constructor
  · intro t
    unfold permissive
    rw [collection_admits]
    exact ⟨fun ⟨s,σ,hσ,hs,_,h⟩ => hw s t σ hσ h hs,
      fun h => ⟨t,id,hd,h,fun k => k.elim,fun _ => Iff.rfl⟩⟩
  · intro t
    unfold strict
    rw [collection_admits]
    exact ⟨fun ⟨s,σ,hσ,_,hs,h⟩ => hc s t σ hσ h (hs trivial),
      fun h => ⟨t,id,hd,hn t h,fun _ => h,fun _ => Iff.rfl⟩⟩

theorem collection_modal (D : Renamings) (W C : Spectrum) :
    Paraconsistent (canonical (collection D W C)) ∧
      DistinguishesPossibility (canonical (collection D W C)) := by
  apply modal_of_test
  left
  change signs (display (fun _ => True)) = _
  exact signs_display _

def onlyId : Renamings := fun σ => σ = id
def allMaps : Renamings := fun _ => True

theorem respects_id (U : Spectrum) : Respects onlyId U := by
  rintro s t σ (rfl : σ = id) e h
  exact (scenario_ext (s := t) (t := s) e).symm ▸ h

theorem respects_all {U : Spectrum} (hu : Endpoints U) : Respects allMaps U := by
  intro s t σ _ h hs
  cases s with
  | neither =>
    have e : t = .neither := scenario_ext fun c => h c
    exact e.symm ▸ hs
  | both =>
    have e : t = .both := scenario_ext fun c => h c
    exact e.symm ▸ hs
  | npOnly =>
    cases t
    · exact (hu hs).1
    · exact hs
    · exact (hu hs).2

def changeLetters (σ : Comparison → Comparison) (X : Row) : Row :=
  row (fun i c => X (.pos i (σ c))) (fun i c => X (.neg i (σ c)))

theorem collection_substitution (W C : Spectrum) :
    AtomSubstitution (canonical (collection allMaps W C)) := by
  intro σ Γ p hp V M hm w hg
  let τ : Comparison → Statement := fun c => .atom (σ c)
  have he : signs (revalue M τ) = changeLetters σ (signs M) := by
    funext a
    cases a <;> rfl
  have hr : collection allMaps W C (signs (revalue M τ)) := by
    rw [he]
    change collection allMaps W C (signs M) at hm
    rcases hm with h | ⟨s,f,_,hs,h⟩
    · left
      rw [h]
      funext a
      cases a <;> rfl
    · right
      refine ⟨s,f ∘ σ,trivial,hs,?_⟩
      rw [h]
      funext a
      cases a <;> rfl
  unfold Holds
  rw [eval_subst]
  exact hp (revalue M τ) hr w ((models_subst ..).mp hg)

/-- No restrictions on the pair beyond inclusion. The witnesses already
have a regular consequence relation and genuine modality. -/
theorem unrestricted_iff (W C : Spectrum) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ HasSpectra S W C) ↔ Nested W C := by
  constructor
  · exact fun ⟨_,_,_,h⟩ => h.nested
  · intro hn
    exact ⟨_,instanceOf (canonical (collection onlyId W C)),
      instance_nonexplosive (collection_modal onlyId W C).1,
      collection_spectra (D := onlyId) rfl (respects_id W) (respects_id C) hn⟩

/-- Allowing every substitution of a letter by a letter forces the two
endpoint implications. They are also sufficient. -/
theorem atomic_iff (W C : Spectrum) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧ HasSpectra S W C) ↔
      AtomicConditions W C := by
  constructor
  · exact fun ⟨_,_,_,hr,h⟩ => h.atomic hr
  · rintro ⟨hn,hw,hc⟩
    exact ⟨_,instanceOf (canonical (collection allMaps W C)),
      instance_nonexplosive (collection_modal allMaps W C).1,
      instance_reindexes (collection_substitution W C),
      collection_spectra (D := allMaps) trivial (respects_all hw) (respects_all hc) hn⟩

end Audit.Arbitrary
