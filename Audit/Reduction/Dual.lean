import Audit.Reduction.Reception
import Audit.Logic.ReportAdequacy

/-!
Dualidad en el orden de información para traducir el cálculo de
propagación al de recepción. El complemento componente a componente
pertenece a la metalógica. No es la negación de las fórmulas.
-/
namespace Audit.Reduction.Dual
open Modal Argument

variable {α W : Type} {M : Model W α}

def invert (v : Value) : Value := ⟨¬ v.pos,¬ v.neg⟩
def mirror (M : Model W α) : Model W α := ⟨M.toFrame,fun w a => invert (M.val w a)⟩

theorem involution (v : Value) : invert (invert v) = v :=
  Value.ext Classical.not_not Classical.not_not

theorem twice (M : Model W α) : mirror (mirror M) = M := by
  cases M
  simp only [mirror,involution]

def swap : Formula α → Formula α
  | .atom a => .atom a
  | .neg p => .neg (swap p)
  | .conj p q => .disj (swap p) (swap q)
  | .disj p q => .conj (swap p) (swap q)
  | .box p => .dia (swap p)
  | .dia p => .box (swap p)
  | .atW i p => .atW i (swap p)

theorem eval_swap (M : Model W α) (w : W) (p : Formula α) :
    eval (mirror M) w (swap p) = invert (eval M w p) := by
  classical
  induction p generalizing w with
  | atom => rfl
  | neg p ih => rw [swap,eval,ih,eval]; rfl
  | atW i p ih => exact ih _
  | conj p q ih ik =>
    simp only [swap,eval,ih,ik]
    exact Value.ext Classical.not_and_iff_not_or_not.symm not_or.symm
  | disj p q ih ik =>
    simp only [swap,eval,ih,ik]
    exact Value.ext not_or.symm Classical.not_and_iff_not_or_not.symm
  | box p ih =>
    simp only [swap,eval,ih,invert,Classical.not_forall,not_exists,not_and]
    apply Value.ext
    · exact ⟨fun ⟨u,h,hp⟩ => ⟨u,h,hp⟩,fun ⟨u,h,hp⟩ => ⟨u,h,hp⟩⟩
    · exact Iff.rfl
  | dia p ih =>
    simp only [swap,eval,ih,invert,Classical.not_forall,not_exists,not_and]
    apply Value.ext
    · exact Iff.rfl
    · exact ⟨fun ⟨u,h,hp⟩ => ⟨u,h,hp⟩,fun ⟨u,h,hp⟩ => ⟨u,h,hp⟩⟩

theorem designation (M : Model W α) (w : W) (p : Formula α) :
    Holds (mirror M) w (swap p) ↔ ¬ Holds M w p := by
  unfold Holds
  rw [eval_swap]
  rfl

theorem reverse_order (x y : Value) :
    Reports.Below (invert x) (invert y) ↔ Reports.Below y x := by
  constructor
  · intro h
    exact ⟨fun a => Classical.byContradiction fun b => h.1 b a,
      fun a => Classical.byContradiction fun b => h.2 b a⟩
  · intro h
    exact ⟨fun a b => a (h.1 b),fun a b => a (h.2 b)⟩

theorem generated_iff (hu : Universal M.toFrame) (hd : Pool.Distinct M.toFrame) :
    Reports.generated (mirror M) ↔ BoxSupport M := by
  rw [Reports.generated_iff (M := mirror M) hu hd,box_support_iff hu]
  constructor
  · exact fun h a w => (reverse_order _ _).mp (h w a)
  · exact fun h w a => (reverse_order _ _).mpr (h a w)

end Audit.Reduction.Dual
