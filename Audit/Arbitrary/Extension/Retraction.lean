import Audit.Arbitrary.Extension.Patterns

/-!
# Returning from modal formulas to visible terms

On the identity frame, boxes and diamonds both reduce to their operand.
An explicit name freezes the interpretation of its operand. This
translation is used only in one component of the extension.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation

def simplify : Statement → Pattern
  | .atom c => .localClaim c
  | .neg p => .neg (simplify p)
  | .conj p q => .conj (simplify p) (simplify q)
  | .disj p q => .neg (.conj (.neg (simplify p)) (.neg (simplify q)))
  | .box p | .dia p => simplify p
  | .atW i p => .fixed ((simplify p).fill i)

def localize (i : World) (p : Statement) : Term := (simplify p).fill i

theorem localize_formula (i : World) (p : Term) : localize i (formula p) = p := by
  induction p with
  | claim => rfl
  | neg _ ih => exact congrArg Term.neg ih
  | conj a b ih ik =>
    change Term.conj (localize i (formula a)) (localize i (formula b)) = _
    rw [ih,ik]

theorem localize_subst (σ : Comparison → Statement) (i : World) (p : Statement) :
    localize i (p.subst σ) = replace (simplify ∘ σ) (localize i p) := by
  unfold localize
  induction p generalizing i with
  | atom => rfl
  | neg _ ih => exact congrArg Term.neg (ih i)
  | conj _ _ ih ik | disj _ _ ih ik =>
    simp only [Formula.subst,simplify,Pattern.fill,replace,ih,ik]
  | box _ ih | dia _ ih => exact ih i
  | atW j _ ih => exact ih j

theorem diagonal_box (v : Values) (i : World) (p : Statement) :
    eval (diagonal v) i (.box p) = eval (diagonal v) i p := by
  apply Value.ext
  · exact ⟨fun k => k i rfl,fun k _ e => (show i = _ from e) ▸ k⟩
  · exact ⟨fun ⟨_,e,k⟩ => (show i = _ from e).symm ▸ k,fun k => ⟨i,rfl,k⟩⟩

theorem diagonal_dia (v : Values) (i : World) (p : Statement) :
    eval (diagonal v) i (.dia p) = eval (diagonal v) i p := by
  apply Value.ext
  · exact ⟨fun ⟨_,e,k⟩ => (show i = _ from e).symm ▸ k,fun k => ⟨i,rfl,k⟩⟩
  · exact ⟨fun k => k i rfl,fun k _ e => (show i = _ from e) ▸ k⟩

theorem localize_eval (v : Values) (i : World) (p : Statement) :
    read v (localize i p) = eval (diagonal v) i p := by
  unfold localize
  induction p generalizing i with
  | atom => rfl
  | neg _ ih => exact congrArg Value.flip (ih i)
  | conj _ _ ih ik => simp only [simplify,Pattern.fill,read,eval,ih,ik]
  | disj _ _ ih ik =>
    simp only [simplify,Pattern.fill,read,eval,ih,ik]
    rfl
  | box a ih => exact (ih i).trans (diagonal_box v i a).symm
  | dia a ih => exact (ih i).trans (diagonal_dia v i a).symm
  | atW j _ ih => exact ih j

theorem localize_base {Γ : List Statement} {p : Statement} (h : Entails Γ p) (i : World) :
    valid (Γ.map (localize i)) (localize i p) := by
  intro v hv
  rw [localize_eval]
  apply h (diagonal v) i
  intro q hq
  unfold Holds
  rw [← localize_eval]
  exact hv _ (List.mem_map_of_mem hq)

end Audit.Arbitrary.Extension
