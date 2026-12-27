import Audit.Arbitrary.Extension.Teams

/-!
# The least visible modal extension of arbitrary required rules

Take every team that validates every uniform instance of the proposed
positive rules. A missing sequent has one counterteam. Different missing
sequents may use different teams without changing the realizing system.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence

universe u
variable {D P N : Rules} {W : Team}

def Pattern.applyTo (τ : Assignment) : Pattern → Pattern
  | .localClaim c => τ c
  | .fixed p => .fixed (replace τ p)
  | .neg a => .neg (a.applyTo τ)
  | .conj a b => .conj (a.applyTo τ) (b.applyTo τ)

theorem apply_fill (τ : Assignment) (a : Pattern) (i : World) :
    (a.applyTo τ).fill i = replace τ (a.fill i) := by
  induction a with
  | localClaim | fixed => rfl
  | neg _ ih => exact congrArg Term.neg ih
  | conj _ _ ih ik => simp only [Pattern.applyTo,Pattern.fill,replace,ih,ik]

def compose (σ τ : Assignment) : Assignment := fun c => (σ c).applyTo τ

theorem change_compose (σ τ : Assignment) (Y : Row) :
    change σ (change τ Y) = change (compose σ τ) Y := by
  have e : (fun i c => read (values (change τ Y)) ((σ c).fill i)) =
      (fun i c => read (values Y) (((compose σ τ) c).fill i)) := by
    funext i c
    rw [change_read,compose,apply_fill]
  exact congrArg bits e

theorem push_identity (W : Team) : pushRows (change Pattern.localClaim) W = W := by
  have e (Y : Row) : change Pattern.localClaim Y = Y := by funext a; cases a <;> rfl
  funext Y
  apply propext
  exact ⟨fun ⟨Z,h,k⟩ => (k.trans (e Z)).symm ▸ h,fun h => ⟨Y,h,(e Y).symm⟩⟩

theorem push_compose (σ τ : Assignment) (W : Team) :
    pushRows (change σ) (pushRows (change τ) W) = pushRows (change (compose σ τ)) W := by
  funext Y
  apply propext
  constructor
  · rintro ⟨_,⟨Z,h,rfl⟩,rfl⟩
    exact ⟨Z,h,change_compose _ _ _⟩
  · rintro ⟨Z,h,rfl⟩
    exact ⟨_,⟨Z,h,rfl⟩,(change_compose _ _ _).symm⟩

def Includes (P D : Rules) : Prop := ∀ Γ p, P Γ p → D Γ p

def Avoids (D N : Rules) : Prop := ∀ Γ p, N Γ p → ¬ D Γ p

def robust (P : Rules) : Teams := fun W => ∀ σ, models P (pushRows (change σ) W)

def generated (P : Rules) : Rules := entail (robust P)

theorem robust_invariant (P : Rules) : Invariant (robust P) := by
  intro τ W hw σ
  rw [push_compose]
  exact hw _

theorem robust_iff (P : Rules) (W : Team) :
    robust P W ↔ ∀ σ Γ p, P Γ p →
      (∀ q ∈ Γ, theory W (replace σ q)) → theory W (replace σ p) := by
  simp only [robust,models,satisfies,push_theory]

theorem generated_modal (P : Rules) : Criterion (generated P) :=
  team_criterion (robust_invariant P)

theorem contains_rules (P : Rules) : Includes P (generated P) := by
  intro Γ p h W hw f
  have k := hw Pattern.localClaim
  rw [push_identity] at k
  exact k Γ p h f

theorem generated_least (h : Criterion D) (inc : Includes P D) :
    Includes (generated P) D := by
  intro Γ p k
  rw [← criterion_models h]
  intro W hw
  apply k
  exact fun σ Δ q a => models_invariant h.uniform σ W hw Δ q (inc Δ q a)

theorem generated_iff (P : Rules) (Γ : List Term) (p : Term) :
    generated P Γ p ↔ ∀ D, Extendible.{u} D → Includes P D → D Γ p := by
  constructor
  · exact fun k _ h i => generated_least ((extension_iff _).mp h) i Γ p k
  · exact fun k => k _ ((extension_iff _).mpr (generated_modal P)) (contains_rules P)

def Fits (P N : Rules) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
    Includes P (direct (instanceOf.{u} R)) ∧ Avoids (direct (instanceOf.{u} R)) N

def Refutes (W : Team) (Γ : List Term) (p : Term) : Prop :=
  (∀ a ∈ Γ, theory W a) ∧ ¬ theory W p

theorem counterteam_iff (P : Rules) (Γ : List Term) (p : Term) :
    ¬ generated P Γ p ↔ ∃ W, robust P W ∧ Refutes W Γ p := by
  constructor
  · intro k
    exact Classical.byContradiction fun h => k fun W hw f =>
      Classical.byContradiction fun n => h ⟨W,hw,f,n⟩
  · exact fun ⟨W,hw,hg,hn⟩ k => hn (k _ hw hg)

/-- A single structural modal witness satisfies all required successes
and failures, even for an infinite family of externally specified tests. -/
theorem fits_iff (P N : Rules) :
    Fits.{u} P N ↔ ∀ Γ p, N Γ p → ∃ W, robust P W ∧ Refutes W Γ p := by
  constructor
  · rintro ⟨R,hs,_,ha,hb⟩ Γ p k
    exact (counterteam_iff _ _ _).mp fun e => hb _ _ k (generated_least (necessary hs) ha _ _ e)
  · intro k
    obtain ⟨R,h,m,e⟩ := (extension_iff.{u} _).mpr (generated_modal P)
    refine ⟨R,h,m,?_⟩
    rw [e]
    exact ⟨contains_rules P,fun Γ p z => (counterteam_iff _ _ _).mpr (k _ _ z)⟩

theorem generated_idempotent (P : Rules) : generated (generated P) = generated P := by
  funext Γ p
  exact propext ⟨generated_least (generated_modal P) (fun _ _ => id) Γ p,
    contains_rules (generated P) Γ p⟩

theorem least_unique (P D : Rules) (h : Criterion D) (inc : Includes P D)
    (least : ∀ E, Criterion E → Includes P E → Includes D E) : D = generated P := by
  funext Γ p
  exact propext ⟨least _ (generated_modal P) (contains_rules P) _ _,
    generated_least h inc _ _⟩

theorem generated_views {R : Logic} (hs : System R)
    (hp : Includes P (direct (instanceOf.{u} R))) (Y : Theory)
    (hy : views (instanceOf.{u} R) Y) :
    views (instanceOf.{u} (lift (generated P))) Y := by
  have h := generated_modal P
  have ht := instance_regular.{u} (lift_system h)
  apply (views_admissible _).1
  rw [← regular_direct ht,lift_exact]
  exact fun Γ p k => direct_sound _ _ _ (generated_least (necessary hs) hp Γ p k) Y hy

/-- The least relation preserves all readings possible in any extension
of the positive requirements. -/
theorem generated_reading {R : Logic} (hs : System R)
    (hp : Includes P (direct (instanceOf.{u} R))) {T K : Table}
    (hr : Admits (instanceOf.{u} R) T K) :
    Admits (instanceOf.{u} (lift (generated P))) T K := by
  obtain ⟨Y,hy,hk⟩ := admits_rows.mp hr
  obtain ⟨X,hx,e⟩ := (projects_rows _ _).mp hy
  exact admits_rows.mpr ⟨Y,(projects_rows _ _).mpr ⟨X,generated_views hs hp X hx,e⟩,hk⟩

/-- Separate satisfiability of each requested reading and each requested
failure under the same positive rules suffices for one common system.
Designations for different readings may be different. -/
theorem simultaneous (P N : Rules) (Q : Table → Table → Prop) :
    (∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
      Includes P (direct (instanceOf.{u} R)) ∧ Avoids (direct (instanceOf.{u} R)) N ∧
      ∀ T K, Q T K → Admits (instanceOf.{u} R) T K) ↔
    (∀ Γ p, N Γ p → ∃ W, robust P W ∧ Refutes W Γ p) ∧
    (∀ T K, Q T K → ∃ R : Logic, System R ∧
      Includes P (direct (instanceOf.{u} R)) ∧ Admits (instanceOf.{u} R) T K) := by
  constructor
  · rintro ⟨R,hs,hm,ha,hb,hc⟩
    exact ⟨(fits_iff.{u} P N).mp ⟨R,hs,hm,ha,hb⟩,fun t k e => ⟨R,hs,ha,hc t k e⟩⟩
  · rintro ⟨hn,hq⟩
    refine ⟨lift (generated P),lift_system (generated_modal P),(lifted_modal _).2,?_⟩
    rw [lift_exact]
    refine ⟨contains_rules P,fun Γ p k => (counterteam_iff _ _ _).mpr (hn Γ p k),?_⟩
    intro T K h
    obtain ⟨R,hs,ha,hk⟩ := hq T K h
    exact generated_reading hs ha hk

end Audit.Arbitrary.Extension
