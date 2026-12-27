import Audit.Arbitrary.Extension.Least

/-!
# A test for simultaneous rules and reading requests

Accepting a table and policy amounts to rejecting all its banned
sequents. Excluding that same reading requires a choice of at least
one banned sequent to derive. All choices enter the same set of rules.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence

universe u
variable {R : Logic} {T K : Table} {P N : Rules}

abbrev Requests := Table → Table → Prop

noncomputable def baselineList (T : Table) : List Term := (listing (baseline T)).map ofLiteral

theorem of_literal_formula (a : Literal) : formula (ofLiteral a) = statement a := by
  cases a <;> rfl

theorem policy_iff (hs : System R) :
    Admits (instanceOf.{u} R) T K ↔
    ∀ a, banned T K a → ¬ direct (instanceOf.{u} R) (baselineList T) (ofLiteral a) := by
  rw [admits_sequents (instance_regular hs)]
  have e : formula ∘ ofLiteral = statement := funext of_literal_formula
  simp only [direct_formula,baselineList,List.map_map,e,of_literal_formula]

theorem required_teams (P : Rules) (T K : Table) :
    Admits (instanceOf.{u} (lift (generated P))) T K ↔
    ∀ a, banned T K a → ∃ W, robust P W ∧ Refutes W (baselineList T) (ofLiteral a) := by
  rw [policy_iff (lift_system (generated_modal P)),lift_exact]
  simp only [counterteam_iff]

def Combined (P N : Rules) (accept reject : Requests) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
    Includes P (direct (instanceOf.{u} R)) ∧ Avoids (direct (instanceOf.{u} R)) N ∧
    (∀ T K, accept T K → Admits (instanceOf.{u} R) T K) ∧
    (∀ T K, reject T K → ¬ Admits (instanceOf.{u} R) T K)

abbrev Choice := Table → Table → Literal

def requireMore (P : Rules) (reject : Requests) (f : Choice) : Rules :=
  fun Γ p => P Γ p ∨ ∃ T K, reject T K ∧ Γ = baselineList T ∧ p = ofLiteral (f T K)

def avoidMore (N : Rules) (accept : Requests) : Rules :=
  fun Γ p => N Γ p ∨ ∃ T K a, accept T K ∧ banned T K a ∧
    Γ = baselineList T ∧ p = ofLiteral a

def Certificate (P N : Rules) (accept reject : Requests) : Prop :=
  ∃ f : Choice, (∀ T K, reject T K → banned T K (f T K)) ∧
    ∀ Γ p, avoidMore N accept Γ p →
      ∃ W, robust (requireMore P reject f) W ∧ Refutes W Γ p

theorem choose_banned (hs : System R) (reject : Requests)
    (he : ∀ T K, reject T K → ¬ Admits (instanceOf.{u} R) T K) :
    ∃ f : Choice, ∀ T K, reject T K → banned T K (f T K) ∧
      direct (instanceOf.{u} R) (baselineList T) (ofLiteral (f T K)) := by
  have h (T K) : ∃ a, reject T K → banned T K a ∧
      direct (instanceOf.{u} R) (baselineList T) (ofLiteral a) := by
    by_cases ht : reject T K
    · apply Classical.byContradiction
      intro h
      apply he T K ht
      apply (policy_iff hs).mpr
      exact fun a k e => h ⟨a,fun _ => ⟨k,e⟩⟩
    · exact ⟨.pos .A .np,fun e => (ht e).elim⟩
  exact ⟨fun T K => Classical.choose (h T K),fun T K => Classical.choose_spec (h T K)⟩

/-- The right hand side requests a choice among twelve literals for each
exclusion, then a counterteam for each required failure. It does not
quantify over candidate logics. -/
theorem combined_iff (P N : Rules) (accept reject : Requests) :
    Combined.{u} P N accept reject ↔ Certificate P N accept reject := by
  constructor
  · rintro ⟨R,hs,hm,hp,hn,ha,hr⟩
    obtain ⟨f,hf⟩ := choose_banned hs reject hr
    refine ⟨f,fun T K h => (hf T K h).1,?_⟩
    apply (fits_iff.{u} _ _).mp
    refine ⟨R,hs,hm,?_,?_⟩
    · rintro Γ p (h | ⟨T,K,k,rfl,rfl⟩)
      · exact hp _ _ h
      · exact (hf T K k).2
    · rintro Γ p (h | ⟨T,K,a,k,e,rfl,rfl⟩)
      · exact hn _ _ h
      · exact (policy_iff hs).mp (ha T K k) a e
  · rintro ⟨f,hf,h⟩
    obtain ⟨R,hs,hm,hp,hn⟩ := (fits_iff.{u} _ _).mpr h
    refine ⟨R,hs,hm,fun Γ p k => hp Γ p (.inl k),fun Γ p k => hn Γ p (.inl k),?_,?_⟩
    · exact fun T K k => (policy_iff hs).mpr fun a e =>
        hn _ _ (.inr ⟨T,K,a,k,e,rfl,rfl⟩)
    · exact fun T K k e => (policy_iff hs).mp e _ (hf T K k)
        (hp _ _ (.inr ⟨T,K,k,rfl,rfl⟩))

end Audit.Arbitrary.Extension
