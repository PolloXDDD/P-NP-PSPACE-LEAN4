import Audit.Arbitrary.Outputs

/-!
# Removing both derivations without changing any opposed reading

A model where the ordinary entry has a gap whenever A and B disagree
can satisfy the three premises. It cannot satisfy all six signed premises
of any opposed table. Intersecting consequence relations exploits this
difference even when the original system has no given semantics.
-/
namespace Audit.Arbitrary.Outputs
open Modal Argument Existence Reduction.Unknown

universe u

variable {V α : Type} {M : Model V α} {R : Logic} {T K : Table}

/-- Atomic consistency is inherited by every formula, even in the presence
of gaps, arbitrary accessibility, and names. -/
theorem consistent_eval (h : ∀ w c, (M.val w c).pos → ¬ (M.val w c).neg)
    (p : Formula α) (w : V) : Holds M w p → ¬ Against M w p := by
  induction p generalizing w with
  | atom c => exact h w c
  | neg p ih => exact fun hn hp => ih w hp hn
  | conj p q ih ik =>
    exact fun hp hn => hn.elim (ih w hp.1) (ik w hp.2)
  | disj p q ih ik =>
    exact fun hp hn => hp.elim (fun k => ih w k hn.1) (fun k => ik w k hn.2)
  | box p ih =>
    rintro h ⟨v,hv,hn⟩
    exact ih v (h v hv) hn
  | dia p ih =>
    rintro ⟨v,hv,hp⟩ hn
    exact ih v hp (hn v hv)
  | atW i p ih => exact ih _

def quiet : Family Comparison := fun M =>
  ∀ p, Holds M (M.name .A) p → Against M (M.name .B) p →
    ¬ Holds M (M.name .ordinary) p ∧ ¬ Against M (M.name .ordinary) p

theorem quiet_stable : Stable quiet := by
  intro U M h σ p
  unfold Holds Against
  rw [← eval_subst,← eval_subst,← eval_subst]
  exact h (p.subst σ)

def silentModel : Model World Comparison := exampleModel (fun _ => .neither) .yes

theorem silent_quiet : quiet silentModel := by
  have hc : ∀ w c, (silentModel.val w c).pos → ¬ (silentModel.val w c).neg := by
    intro w c
    cases w <;> first | exact fun h => h.elim | exact fun _ => id
  intro p ha hb
  have weak (i : World) := Reports.below_eval (M := silentModel)
    (w := .ordinary) (v := i) triangle_universal p
    (fun _ => ⟨fun h => h.elim,fun h => h.elim⟩)
  exact ⟨fun h => consistent_eval hc p .B ((weak .B).1 h) hb,
    fun h => consistent_eval hc p .A ha ((weak .A).2 h)⟩

theorem quiet_never_covers {U : Type} {M : Model U Comparison} (h : quiet M)
    (ht : Opposed T) : ¬ Covers T (signs M) := by
  intro hg
  obtain ⟨hp,hn⟩ := h (.atom .np) (hg (.pos .A .np) (ht _).1) (hg (.neg .B .np) (ht _).2)
  exact hn (hg (.neg .ordinary .np) fun k => hp (hg (.pos .ordinary .np) k))

def silence (R : Logic) : Logic := fun Γ p => R Γ p ∧ Consequence quiet Γ p

theorem silence_system (h : System R) : System (silence R) := by
  obtain ⟨p,q,hn⟩ := h.nonexplosive
  have ht := semantic_tarski quiet
  refine ⟨⟨?_,?_,?_⟩,?_,?_,⟨p,q,fun k => hn k.1⟩⟩
  · exact fun _ _ hp => ⟨h.consequence.assumption hp,ht.assumption hp⟩
  · exact fun _ _ _ e k => ⟨h.consequence.weakening e k.1,ht.weakening e k.2⟩
  · exact fun _ _ _ e k => ⟨h.consequence.cut (fun a b => (e a b).1) k.1,
      ht.cut (fun a b => (e a b).2) k.2⟩
  · exact fun σ _ _ k => ⟨h.substitution σ k.1,semantic_subst quiet_stable σ k.2⟩
  · exact fun _ _ k => ⟨h.extension k,fun M _ => k M⟩

theorem silence_modal (h : DistinguishesPossibility R) :
    DistinguishesPossibility (silence R) := by
  obtain ⟨p,hp⟩ := h
  exact ⟨p,fun k => hp k.1⟩

theorem silence_outputs (R : Logic) :
    Requests.Outputs (instanceOf.{u} (silence R)) False False := by
  have hg : Models silentModel .ordinary premises := free_ground _ _ trivial _
  exact ⟨iff_false_intro (fun k => (k.2 silentModel silent_quiet .ordinary hg).1),
    iff_false_intro (fun k => k.2 silentModel silent_quiet .ordinary hg)⟩

/-- The equivalence holds for every policy and every choice of ordinary
entries, with no assumption of an ordering on the two comparisons. -/
theorem silence_iff (h : System R) (ht : Opposed T) :
    Admits (instanceOf.{u} (silence R)) T K ↔ Admits (instanceOf.{u} R) T K := by
  rw [admits_sequents (instance_regular (silence_system h)),
    admits_sequents (instance_regular h)]
  constructor
  · intro k a ha hr
    exact k a ha ⟨hr,fun M hm w hg =>
      (quiet_never_covers hm ht ((models_baseline M w).mp hg)).elim⟩
  · exact fun k a ha hr => k a ha hr.1

theorem silence_spectra {W C : Spectrum} (h : System R)
    (hs : HasSpectra (instanceOf.{u} R) W C) :
    HasSpectra (instanceOf.{u} (silence R)) W C :=
  ⟨fun s => (silence_iff h (scenario_opposed s)).trans (hs.1 s),
   fun s => (silence_iff h (scenario_opposed s)).trans (hs.2 s)⟩

end Audit.Arbitrary.Outputs
