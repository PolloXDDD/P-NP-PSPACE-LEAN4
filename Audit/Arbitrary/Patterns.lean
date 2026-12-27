import Audit.Arbitrary.Structural

/-!
# Counting the possibilities

A pattern is one status for each of the three hypothetical ordinary tables.
The lists below enumerate *pairs of spectra*, never proofs or logics. The
membership theorems connect the computations to existence in any universe.
-/
namespace Audit.Arbitrary.Patterns
open Modal Existence

universe u

inductive Status where
  | absent
  | weak
  | certified
  deriving DecidableEq, Repr

structure Pattern where
  lower : Status
  middle : Status
  upper : Status
  deriving DecidableEq, Repr

def Pattern.get (p : Pattern) : Scenario → Status
  | .neither => p.lower
  | .npOnly => p.middle
  | .both => p.upper

def Pattern.W (p : Pattern) : Spectrum := fun s => p.get s ≠ .absent
def Pattern.C (p : Pattern) : Spectrum := fun s => p.get s = .certified

theorem nested (p : Pattern) : Nested p.W p.C :=
  fun _ h => by unfold Pattern.W; rw [show p.get _ = .certified from h]; decide

theorem status_ext {a b : Status}
    (hw : a ≠ .absent ↔ b ≠ .absent) (hc : a = .certified ↔ b = .certified) :
    a = b := by
  cases a <;> cases b <;> simp_all

theorem pattern_ext {p q : Pattern} (hw : p.W = q.W) (hc : p.C = q.C) : p = q := by
  have h (s) : p.get s = q.get s :=
    status_ext (Iff.of_eq (congrFun hw s)) (Iff.of_eq (congrFun hc s))
  cases p
  cases q
  exact congrArg (fun v => Pattern.mk (v .neither) (v .npOnly) (v .both)) (funext h)

theorem pattern_complete {W C : Spectrum} (h : Nested W C) :
    ∃ p : Pattern, p.W = W ∧ p.C = C := by
  classical
  let f := fun s => if C s then Status.certified else if W s then .weak else .absent
  let p := Pattern.mk (f .neither) (f .npOnly) (f .both)
  have he (s) : p.get s = f s := by cases s <;> rfl
  refine ⟨p,?_,?_⟩
  · funext s
    apply propext
    by_cases k : C s
    · simp [Pattern.W,he,f,k,h s k]
    · by_cases w : W s <;> simp [Pattern.W,he,f,k,w]
  · funext s
    apply propext
    by_cases k : C s <;> by_cases w : W s <;> simp [Pattern.C,he,f,k,w]

def statuses : List Status := [.absent,.weak,.certified]

def patterns : List Pattern :=
  statuses.flatMap fun x => statuses.flatMap fun y => statuses.map (Pattern.mk x y)

theorem complete (p : Pattern) : p ∈ patterns := by
  rcases p with ⟨x,y,z⟩
  have h (a : Status) : a ∈ statuses := by cases a <;> decide
  exact List.mem_flatMap.mpr ⟨x,h x,List.mem_flatMap.mpr
    ⟨y,h y,List.mem_map.mpr ⟨z,h z,rfl⟩⟩⟩

def atomicCheck (p : Pattern) : Bool :=
  decide ((p.middle ≠ .absent → p.lower ≠ .absent ∧ p.upper ≠ .absent) ∧
    (p.middle = .certified → p.lower = .certified ∧ p.upper = .certified))

def structuralCheck (p : Pattern) : Bool :=
  atomicCheck p && decide (p.lower ≠ .absent → p.upper ≠ .absent →
    p.lower = .certified ∨ p.upper = .certified ∨ p.middle ≠ .absent)

def atomic : List Pattern := patterns.filter atomicCheck
def structural : List Pattern := patterns.filter structuralCheck

theorem atomic_spec (p : Pattern) : p ∈ atomic ↔ AtomicConditions p.W p.C := by
  rw [atomic,List.mem_filter,and_iff_right (complete p),atomicCheck,decide_eq_true_eq,
    AtomicConditions,and_iff_right (nested p)]
  rfl

theorem structural_spec (p : Pattern) : p ∈ structural ↔ StructuralConditions p.W p.C := by
  rw [structural,List.mem_filter,and_iff_right (complete p),structuralCheck,
    Bool.and_eq_true,decide_eq_true_eq,StructuralConditions,← atomic_spec,atomic,List.mem_filter,
    and_iff_right (complete p)]
  rfl

theorem arbitrary_iff (p : Pattern) :
    p ∈ patterns ↔ ∃ (L : Type u) (S : Language L), NonExplosive S ∧ HasSpectra S p.W p.C :=
  ⟨fun _ => (unrestricted_iff ..).mpr (nested p),fun _ => complete p⟩

theorem reindex_iff (p : Pattern) :
    p ∈ atomic ↔ ∃ (L : Type u) (S : Language L),
      NonExplosive S ∧ Reindexes S ∧ HasSpectra S p.W p.C :=
  (atomic_spec p).trans (atomic_iff ..).symm

theorem modal_iff (p : Pattern) :
    p ∈ structural ↔ ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧
      HasSpectra (instanceOf.{u} R) p.W p.C :=
  (structural_spec p).trans (structural_iff ..).symm

def exceptional : Pattern := ⟨.weak,.absent,.weak⟩

/-- All counts are reduced in the Lean kernel. -/
theorem counts :
    patterns.Nodup ∧ patterns.length = 27 ∧ atomic.Nodup ∧ atomic.length = 14 ∧
    structural.Nodup ∧ structural.length = 13 := by decide

theorem unique_exception (p : Pattern) :
    (p ∈ atomic ∧ p ∉ structural) ↔ p = exceptional := by
  rcases p with ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> decide

end Audit.Arbitrary.Patterns
