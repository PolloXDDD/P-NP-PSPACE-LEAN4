import Audit.Arbitrary.Pinning

/-!
# Why the positive source matters

One genuinely modal, regular calculus realizes the exceptional pattern. It
allows formulas built from both letters, negation, conjunction, disjunction
and the names B and 0 as substitution instances. Its language still contains
all three names and both modalities. It cannot support pinning at A.
-/
namespace Audit.Arbitrary.Sharpness
open Modal Argument Existence Reduction.Unknown Structural Patterns

universe u
variable {V : Type} {M : Model V Comparison}

def Away : Statement → Prop
  | .atom _ => True
  | .neg p => Away p
  | .conj p q | .disj p q => Away p ∧ Away q
  | .atW i p => i ≠ .A ∧ Away p
  | .box _ | .dia _ => False

def Substitutes (R : Logic) : Prop :=
  ∀ σ : Comparison → Statement, (∀ c, Away (σ c)) → ∀ ⦃Γ p⦄,
    R Γ p → R (Γ.map (Formula.subst σ)) (p.subst σ)

def BivalentAtB (M : Model V Comparison) : Prop :=
  ∀ c, (M.val (M.name .B) c).neg ↔ ¬ (M.val (M.name .B) c).pos

def family : Family Comparison := fun M =>
  Backward M ∧ (Pool.generated Pool.left M ∨ (Pool.generated right M ∧ BivalentAtB M))

def exampleLogic : Logic := Consequence family

theorem classical_at_B (hg : Pool.generated right M) (hb : BivalentAtB M)
    (p : Statement) (hp : Away p) :
    Against M (M.name .B) p ↔ ¬ Holds M (M.name .B) p := by
  unfold Against Holds
  induction p with
  | atom c => exact hb c
  | neg p ih => simp only [eval,Value.flip,ih hp,Classical.not_not]
  | conj p q ih ik =>
    simp only [eval,Value.meet,ih hp.1,ik hp.2]
    exact Classical.not_and_iff_not_or_not.symm
  | disj p q ih ik => simp only [eval,Value.join,ih hp.1,ik hp.2,not_or]
  | box | dia => exact hp.elim
  | atW i p ih =>
    have eq : right i = right .B := by
      cases i
      · rfl
      · exact (hp.1 rfl).elim
      · rfl
    rw [eval,Pool.same_eval hg eq]
    exact ih hp.2

theorem substitutes : Substitutes exampleLogic := by
  intro σ hσ Γ p h U N hm w hg
  have hr : family (revalue N σ) := by
    refine ⟨?_,?_⟩
    · intro q
      unfold Against
      rw [← eval_subst,← eval_subst]
      exact hm.1 _
    · rcases hm.2 with k | ⟨k,hb⟩
      · exact .inl (Pool.stable _ N k σ)
      · exact .inr ⟨Pool.stable _ N k σ,fun c => classical_at_B k hb (σ c) (hσ c)⟩
  unfold Holds
  rw [eval_subst]
  exact h (revalue N σ) hr w ((models_subst ..).mp hg)

theorem modal : Paraconsistent exampleLogic ∧ DistinguishesPossibility exampleLogic :=
  modal_of_test (D := family)
    ⟨common_backward (Pool.test_generated _),.inl (Pool.test_generated _)⟩

theorem excludes_certification (s : Scenario) :
    ¬ Admits (instanceOf.{u} exampleLogic) s.table strict := by
  intro h
  obtain ⟨U,N,hn,hg,he⟩ := separation_iff.mp h (.neg .A .np) ⟨trivial,trivial⟩
  exact he (hn.1 (.atom .np) (hg (.neg .B .np) id))

theorem excludes_middle :
    ¬ Admits (instanceOf.{u} exampleLogic) Scenario.npOnly.table permissive := by
  intro h
  obtain ⟨U,N,hn,hg,he⟩ := separation_iff.mp h (.pos .ordinary .space) id
  rcases hn.2 with ha | ⟨ha,hb⟩
  · exact he (upper_support ha hg)
  · exact (hb .np).mp (hg (.neg .B .np) id) (lower_support ha hg trivial)

theorem endpoint (s : Scenario) (h : s ≠ .npOnly) :
    Admits (instanceOf.{u} exampleLogic) s.table permissive := by
  have hw : family (witness s .both) := by
    refine ⟨dirty s,?_⟩
    cases s with
    | neither => exact .inr ⟨anchored .neither .both, fun _ => ⟨fun _ => id,fun _ => trivial⟩⟩
    | npOnly => exact (h rfl).elim
    | both => exact .inl (anchored .both .both)
  obtain ⟨hg,he⟩ := supports (a := .both) trivial s
  apply point_admits hw hg
  rintro (⟨i,c⟩ | ⟨i,c⟩) k hn
  · exact k ((he i c).mp hn)
  · exact k.1.elim

theorem exceptional_spectra :
    HasSpectra (instanceOf.{u} exampleLogic) exceptional.W exceptional.C := by
  constructor
  · intro s
    cases s
    · exact iff_of_true (endpoint .neither (by decide)) (by unfold Pattern.W; decide)
    · exact iff_of_false excludes_middle (by unfold Pattern.W; decide)
    · exact iff_of_true (endpoint .both (by decide)) (by unfold Pattern.W; decide)
  · intro s
    exact iff_of_false (excludes_certification _) (by unfold Pattern.C; cases s <;> decide)

theorem extension ⦃Γ p⦄ (h : Entails Γ p) : exampleLogic Γ p := fun N _ => h N

theorem reindexes : Reindexes (instanceOf.{u} exampleLogic) :=
  instance_reindexes fun σ => substitutes (fun c => .atom (σ c)) (fun _ => trivial)

theorem pins_iff (j : World) : Pins (instanceOf.{u} exampleLogic) j ↔ j ≠ .A := by
  constructor
  · rintro h rfl
    have he := exceptional_spectra.pinned reindexes h
    have k := (structural_spec _).mpr he
    exact ((unique_exception exceptional).mpr rfl).2 k
  · intro h
    apply pins_of_rule _ extension
    exact substitutes _ (fun c => by cases c; exact ⟨h,trivial⟩; exact trivial)

theorem exception_of_gap {W C : Spectrum} (h : AtomicConditions W C)
    (hk : ¬ StructuralConditions W C) : W = exceptional.W ∧ C = exceptional.C := by
  obtain ⟨p,hp,hq⟩ := pattern_complete h.1
  subst W C
  have e : p = exceptional := (unique_exception p).mp
    ⟨(atomic_spec _).mpr h,fun k => hk ((structural_spec _).mp k)⟩
  rw [e]
  exact ⟨rfl,rfl⟩

/-- Even allowing all propositional substitutions with the two names B
and 0 leaves the fourteen possibilities from reindexing. -/
theorem away_iff (W C : Spectrum) :
    (∃ R : Logic, Tarski R ∧ (∀ ⦃Γ p⦄, Entails Γ p → R Γ p) ∧ Substitutes R ∧
      Paraconsistent R ∧ DistinguishesPossibility R ∧ HasSpectra (instanceOf.{u} R) W C) ↔
    AtomicConditions W C := by
  constructor
  · rintro ⟨R,_,_,hs,_,_,h⟩
    exact h.atomic (instance_reindexes (fun σ => hs (fun c => .atom (σ c)) (fun _ => trivial)))
  · intro h
    by_cases hk : StructuralConditions W C
    · obtain ⟨R,hs,hm,he⟩ := (structural_iff.{u} ..).mpr hk
      exact ⟨R,hs.consequence,hs.extension,fun σ _ => hs.substitution σ,hs.nonexplosive,hm,he⟩
    · obtain ⟨e,f⟩ := exception_of_gap h hk
      rw [e,f]
      exact ⟨exampleLogic,semantic_tarski _,extension,substitutes,modal.1,modal.2,exceptional_spectra⟩

/-- Arbitrary syntax, with any prescribed set of names at which the first
letter can be pinned. Only membership of A changes the classification. -/
theorem names_iff (J : World → Prop) (W C : Spectrum) :
    (∃ (L : Type u) (S : Language L), NonExplosive S ∧ Reindexes S ∧
      (∀ i, J i → Pins S i) ∧ HasSpectra S W C) ↔
      AtomicConditions W C ∧ (J .A → StructuralConditions W C) := by
  constructor
  · rintro ⟨_,_,_,hr,hp,h⟩
    exact ⟨h.atomic hr,fun k => h.pinned hr (hp .A k)⟩
  · rintro ⟨h,ha⟩
    by_cases hk : StructuralConditions W C
    · obtain ⟨R,hs,_,he⟩ := (structural_iff.{u} ..).mpr hk
      exact ⟨_,instanceOf R,instance_nonexplosive hs.nonexplosive,system_reindexes hs,
        fun i _ => system_pins hs i,he⟩
    · obtain ⟨e,f⟩ := exception_of_gap h hk
      rw [e,f]
      refine ⟨_,instanceOf exampleLogic,instance_nonexplosive modal.1,reindexes,?_,exceptional_spectra⟩
      rintro i hi
      apply (pins_iff i).mpr
      rintro rfl
      exact hk (ha hi)

end Audit.Arbitrary.Sharpness
