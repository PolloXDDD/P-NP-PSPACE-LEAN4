import Audit.Arbitrary.Observation.OneMarker

/-!
# When no hidden formulas are needed

Regularity determines all direct answers from the observed theories.
A direct consequence relation with fewer answers can still have the
same closed designations. One hidden formula is sometimes necessary,
even allowing identification of distinct terms.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument

universe u
variable {C : Collection} {D : Rules} {X : Theory} {L : Type u} {S : Language L}

def bare (D : Rules) : Language Term := ⟨Term.claim,Term.neg,Term.conj,D⟩

theorem bare_term (D : Rules) (p : Term) : interpret (bare D) p = p := by
  induction p with
  | claim => rfl
  | neg p ih => exact congrArg Term.neg ih
  | conj p q ih ik =>
    change Term.conj (interpret (bare D) p) (interpret (bare D) q) = _
    rw [ih,ik]

theorem bare_direct (D : Rules) : direct (bare D) = D := by
  have e : interpret (bare D) = id := funext (bare_term D)
  funext Γ p
  rw [direct,e,List.map_id]
  rfl

theorem bare_views (D : Rules) (X : Theory) :
    views (bare D) X ↔ Projects X ∧ satisfies D X := by
  constructor
  · intro hx
    refine ⟨projects_view hx,fun Γ p hp => direct_sound _ Γ p ?_ X hx⟩
    rw [bare_direct]
    exact hp
  · exact fun h => ⟨X,⟨h.1,fun _ _ => h.2 _ _⟩,fun p => by rw [bare_term]⟩

theorem bare_complete (hc : Admissible C) : views (bare (consequence C)) = C := by
  funext Y
  exact propext ((bare_views _ _).trans
    ⟨fun k => hc.1 _ k.2,fun k => ⟨hc.2 _ k,satisfies_all k⟩⟩)

theorem bare_regular (hc : Admissible C) : Regular (bare (consequence C)) := by
  intro Γ
  change Closed (bare (consequence C)) (consequence C Γ) ∧ _
  refine ⟨⟨?_,?_⟩,fun q hq _ _ k => k q hq⟩
  · intro a b h
    exact ⟨fun _ hy k => (hc.2 _ hy a b (h _ hy k)).1,
      fun _ hy k => (hc.2 _ hy a b (h _ hy k)).2⟩
  · exact fun _ _ h f _ hy k => h _ hy (fun z hz => f z hz _ hy k)

theorem regular_representation (C : Collection) (D : Rules) :
    (∃ U : Language Term, Regular U ∧ views U = C ∧ direct U = D) ↔
    Admissible C ∧ D = consequence C := by
  constructor
  · rintro ⟨U,h,rfl,rfl⟩
    exact ⟨views_admissible U,regular_direct h⟩
  · rintro ⟨hc,rfl⟩
    exact ⟨_,bare_regular hc,bare_complete hc,bare_direct _⟩

/-- Failure of explosion witnessed entirely inside the visible syntax. -/
def VisibleFailure (D : Rules) : Prop := ∃ p q, ¬ D [p,.neg p] q

/-- A contradiction in one observed theory with a missing conclusion. -/
def SemanticFailure (C : Collection) : Prop :=
  ∃ X, C X ∧ ∃ p q, X p ∧ X (.neg p) ∧ ¬ X q

theorem visible_failure (h : VisibleFailure (direct S)) : NonExplosive S := by
  obtain ⟨p,q,k⟩ := h
  exact ⟨interpret S p,interpret S q,k⟩

theorem failure_of_sound (hs : Sound C D) (h : SemanticFailure C) : VisibleFailure D := by
  obtain ⟨Y,hy,p,q,hp,hn,hq⟩ := h
  refine ⟨p,q,fun k => hq (hs _ _ k _ hy ?_)⟩
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  rintro _ (rfl | rfl)
  · exact hp
  · exact hn

theorem failure_iff (C : Collection) :
    VisibleFailure (consequence C) ↔ SemanticFailure C := by
  refine ⟨?_,failure_of_sound (fun _ _ => id)⟩
  rintro ⟨p,q,k⟩
  apply Classical.byContradiction
  exact fun h => k fun Y hy hg => Classical.byContradiction fun hq =>
    h ⟨Y,hy,p,q,hg _ (.head _),hg _ (.tail _ (.head _)),hq⟩

/-- All regular systems with a visible counterexample can be replaced
by a regular nonexplosive calculus on the visible terms alone. -/
theorem regular_compress (hr : Regular S) (hn : VisibleFailure (direct S)) :
    ∃ U : Language Term, Regular U ∧ NonExplosive U ∧ views U = views S ∧
      direct U = direct S ∧ ∀ T K, Admits U T K ↔ Admits S T K := by
  obtain ⟨U,r,e,k⟩ := (regular_representation _ _).mpr ⟨views_admissible S,regular_direct hr⟩
  exact ⟨U,r,visible_failure (k.symm ▸ hn),e,k,views_policies e⟩

/-- A theorem of the closure without any direct visible theorem forces a
genuinely hidden theorem, even if the visible interpretation has aliases. -/
theorem hidden_needed {p : Term} (hc : consequence (views S) [] p)
    (hd : ∀ q, ¬ direct S [] q) :
    ∃ z, S.derives [] z ∧ ∀ q, z ≠ interpret S q := by
  have he : ∃ z, S.derives [] z := by
    apply Classical.byContradiction
    intro hn
    have closed : Closed S (fun _ => False) := by
      refine ⟨fun _ _ h => h.elim,?_⟩
      intro Γ z h hg
      cases Γ with
      | nil => exact hn ⟨_,h⟩
      | cons a _ => exact hg a (.head _)
    exact hc _ (view_of_closed closed) (by simp)
  obtain ⟨z,hz⟩ := he
  exact ⟨z,hz,fun q e => hd q (by rw [direct,List.map_nil,← e]; exact hz)⟩

def projected : Collection := Projects
def anchored (p : Term) : Collection := fun Y => Projects Y ∧ Y p

theorem anchored_admissible (p : Term) : Admissible (anchored p) := by
  refine ⟨?_,fun _ h => h.1⟩
  intro Y h
  refine ⟨?_,h [] p (fun _ k _ => k.2) (by simp)⟩
  intro a b e
  exact ⟨h [.conj a b] a (fun _ k g => (k.1 a b (g _ (.head _))).1) (by simpa using e),
    h [.conj a b] b (fun _ k g => (k.1 a b (g _ (.head _))).2) (by simpa using e)⟩

theorem empty_projected (p : Term) : ¬ consequence projected [] p :=
  fun k => k (fun _ => False) (fun _ _ h => h.elim) (by simp)

/-- Here direct derivations include assumption, cut and conjunction
projection. It is the mismatch between direct and closed observations
that necessitates a hidden formula in every simultaneous realization. -/
theorem one_is_sharp (p : Term) :
    (∃ U : Language (Option Term), NonExplosive U ∧
      views U = anchored p ∧ direct U = consequence projected) ∧
    (∀ S : Language L, views S = anchored p → direct S = consequence projected →
      ∃ z, S.derives [] z ∧ ∀ q, z ≠ interpret S q) := by
  refine ⟨(full_representation _ _).mpr ⟨anchored_admissible p,
    fun _ _ h _ k => h _ k.1⟩,?_⟩
  intro U h k
  apply hidden_needed (p := p)
  · rw [h]
    exact fun _ hy _ => hy.2
  · rw [k]
    exact empty_projected

end Audit.Arbitrary.Observation
