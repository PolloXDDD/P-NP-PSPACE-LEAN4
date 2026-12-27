import Audit.Arbitrary.Observation.Names

/-!
# A substitution language with no modal operators

A pattern can refer to a local comparison, a fixed named term, or a
negation or conjunction of such expressions. A uniform replacement
assigns one pattern to each comparison and instantiates it at all names.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence

universe u
variable {V : Type} {N : Model V Comparison}

inductive Pattern where
  | localClaim (c : Comparison)
  | fixed (p : Term)
  | neg (a : Pattern)
  | conj (a b : Pattern)
  deriving DecidableEq, Repr

def Pattern.fill (i : World) : Pattern → Term
  | .localClaim c => .claim i c
  | .fixed p => p
  | .neg a => .neg (a.fill i)
  | .conj a b => .conj (a.fill i) (b.fill i)

def Pattern.render : Pattern → Statement
  | .localClaim c => .atom c
  | .fixed p => formula p
  | .neg a => .neg a.render
  | .conj a b => .conj a.render b.render

abbrev Assignment := Comparison → Pattern

def replace (σ : Assignment) : Term → Term
  | .claim i c => (σ c).fill i
  | .neg p => .neg (replace σ p)
  | .conj p q => .conj (replace σ p) (replace σ q)

/-- A direct sequent must be stable under the same assignment in every
premise and in the target. This definition only mentions visible syntax. -/
def Uniform (D : Rules) : Prop :=
  ∀ σ : Assignment, ∀ Γ p, D Γ p → D (Γ.map (replace σ)) (replace σ p)

theorem fill_eval (a : Pattern) (i : World) (w : V) :
    eval N w (formula (a.fill i)) = eval N (N.name i) a.render := by
  induction a with
  | localClaim => rfl
  | fixed p => exact at_any p w (N.name i)
  | neg _ ih => exact congrArg Value.flip ih
  | conj _ _ ih ik => simp only [Pattern.fill,formula,eval,Pattern.render,ih,ik]

theorem replace_eval (σ : Assignment) (p : Term) (w : V) :
    eval N w (formula (replace σ p)) =
      eval N w ((formula p).subst (Pattern.render ∘ σ)) := by
  induction p with
  | claim i c => exact fill_eval (σ c) i w
  | neg _ ih => exact congrArg Value.flip ih
  | conj _ _ ih ik => simp only [replace,formula,Formula.subst,eval,ih,ik]

abbrev Values := World → Comparison → Value

def read (v : Values) : Term → Value
  | .claim i c => v i c
  | .neg p => (read v p).flip
  | .conj p q => (read v p).meet (read v q)

/-- Bilateral truth-table validity on six independently valued claims. -/
def valid : Rules := fun Γ p =>
  ∀ v : Values, (∀ q ∈ Γ, (read v q).pos) → (read v p).pos

def extract (M : Model V Comparison) : Values := fun i c => M.val (M.name i) c

theorem read_eval (M : Model V Comparison) (w : V) (p : Term) :
    read (extract M) p = eval M w (formula p) := by
  induction p with
  | claim => rfl
  | neg _ ih => exact congrArg Value.flip ih
  | conj _ _ ih ik => simp only [read,formula,eval,ih,ik]

def diagonal (v : Values) : Model World Comparison := ⟨⟨Eq,id⟩,v⟩

theorem valid_iff (Γ : List Term) (p : Term) :
    valid Γ p ↔ Entails (Γ.map formula) (formula p) := by
  constructor
  · intro k W M w hg
    unfold Holds
    rw [← read_eval]
    apply k
    intro q hq
    rw [read_eval]
    exact hg _ (List.mem_map_of_mem hq)
  · intro k v hv
    change (read (extract (diagonal v)) p).pos
    rw [read_eval (diagonal v) .ordinary]
    apply k (diagonal v) .ordinary
    intro a ha
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
    unfold Holds
    rw [← read_eval]
    exact hv q hq

theorem direct_formula (R : Logic) (Γ : List Term) (p : Term) :
    direct (instanceOf.{u} R) Γ p ↔ R (Γ.map formula) (formula p) := by
  change R ((Γ.map (interpret (instanceOf.{u} R))).map ULift.down)
    (interpret (instanceOf.{u} R) p).down ↔ _
  rw [List.map_map,show ULift.down ∘ interpret (instanceOf.{u} R) = formula
    from funext (down R),down]

/-- The three conditions do not quantify over candidate modal systems. -/
structure Criterion (D : Rules) : Prop where
  base : ∀ Γ p, valid Γ p → D Γ p
  cut : ∀ Γ Δ p, (∀ q ∈ Δ, D Γ q) → D Δ p → D Γ p
  uniform : Uniform D

theorem necessary {R : Logic} (h : System R) : Criterion (direct (instanceOf.{u} R)) := by
  constructor
  · intro Γ p k
    exact (direct_formula _ _ _).mpr (h.extension ((valid_iff _ _).mp k))
  · intro Γ Δ p f hp
    apply (direct_formula _ _ _).mpr
    apply h.consequence.cut _ ((direct_formula _ _ _).mp hp)
    intro z hz
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hz
    exact (direct_formula _ _ _).mp (f q hq)
  · intro σ Γ p hp
    apply (direct_formula _ _ _).mpr
    let τ := Pattern.render ∘ σ
    have k := h.substitution τ ((direct_formula _ _ _).mp hp)
    have hs : R ((Γ.map (replace σ)).map formula) ((formula p).subst τ) := by
      apply h.consequence.cut _ k
      intro z hz
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hz
      obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
      apply h.extension
      intro W M w hg
      unfold Holds
      rw [← replace_eval (N := M) σ q w]
      exact hg _ (List.mem_map_of_mem (List.mem_map_of_mem hq))
    apply Refinement.cut_one h hs
    intro W M w hg
    unfold Holds
    rw [replace_eval]
    exact hg _ (.head _)

end Audit.Arbitrary.Extension
