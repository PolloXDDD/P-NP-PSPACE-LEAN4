import Audit.QBF.Space
import Audit.Query
import Audit.Cook.Complete
import Audit.Separation.Counting

/-!
Evaluación ejecutable de TQBF por recorrido completo y de SAT por medio
de esa evaluación. El reloj de la máquina con oráculo y el contador de
hojas del recorrido son magnitudes distintas.
-/
namespace Audit.Executable
open Machine QBF Compiler

theorem treeCheck_eq_A : treeCheck = A := by
  funext w
  exact Bool.eq_iff_iff.mpr ((treeCheck_spec w).trans (oracle_spec w).symm)

def runSAT (w : Word) : Option Bool :=
  (det satProgram treeCheck w (budget.eval w.length)).out

theorem runSAT_eq (w : Word) : runSAT w = some (treeCheck (expand w)) :=
  program_output treeCheck w

theorem runSAT_spec (w : Word) : runSAT w = some true ↔ SAT w := by
  rw [runSAT_eq,Option.some.injEq,treeCheck_spec,sat_iff_tqbf]

/-- Instrumentación que suma las hojas de los dos subárboles aun si uno
de sus valores bastaría para anticipar la respuesta. -/
def visit (leaf : Word → Bool) : Word → Word → Bool × Nat
  | [], v => (leaf v,1)
  | q :: qs, v =>
    let l := visit leaf qs (v ++ [false])
    let r := visit leaf qs (v ++ [true])
    (Tree.combine q l.1 r.1,l.2+r.2)

theorem visit_spec (leaf : Word → Bool) (qs v : Word) :
    visit leaf qs v = (Tree.value leaf qs v,2^qs.length) := by
  induction qs generalizing v with
  | nil => rfl
  | cons q qs ih =>
    rw [visit,ih,ih,Tree.value,List.length_cons,Nat.pow_succ,Nat.mul_two]

def measured (w : Word) : Bool × Nat :=
  if validPrefix w then visit (fun v => Reader.check (matrixPart w,v)) (quantPart w) []
  else (false,0)

theorem measured_spec (w : Word) :
    measured w = (treeCheck w,if validPrefix w then 2 ^ (quantPart w).length else 0) := by
  unfold measured treeCheck truthTree
  cases h : validPrefix w <;> simp [visit_spec]

theorem measured_correct (w : Word) :
    (measured (expand w)).1 = true ↔ SAT w := by
  rw [measured_spec]
  exact (treeCheck_spec _).trans (sat_iff_tqbf w).symm

theorem exact_leaves (n : Nat) (p : Matrix) :
    (measured (expand (encodeSAT n p))).2 = 2 ^ n := by
  let qs := List.replicate n Quant.ex
  obtain ⟨hv,_,hq⟩ := prefix_valid qs (write p [])
  rw [encodeSAT,expand_unary,measured_spec,ite_eq_left hv,hq]
  simp [qs]

def family (n : Nat) : Word := encodeSAT (n+1) (.var 0)

theorem family_size (n : Nat) : (family n).length = n+5 := by
  unfold family encodeSAT
  rw [Cook.unary_length]
  rfl

theorem family_yes (n : Nat) : SAT (family n) := by
  apply (sat_spec ..).mpr
  exact ⟨Nat.zero_lt_succ _,true :: List.replicate n false,by simp,rfl⟩

theorem shift_clock (p : Poly) (n : Nat) :
    p.eval (n+5) ≤ (Poly.mk (p.coeff * 6 ^ p.degree) p.degree).eval n := by
  simp only [Poly.eval,Nat.mul_assoc,← Nat.mul_pow]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)

/-- Para todo reloj hay una entrada satisfacible de longitud arbitrariamente
grande en que *este recorrido completo* examina más hojas que la cota.
El enunciado no dice nada sobre el coste de otros algoritmos de SAT. -/
theorem exhaustive_cost (p : Poly) (k : Nat) :
    ∃ x : Word, k < x.length ∧ SAT x ∧ p.eval x.length < (measured (expand x)).2 := by
  obtain ⟨n,hn,hp⟩ := Separation.fresh_length ⟨p.coeff * 6 ^ p.degree,p.degree⟩ k
  refine ⟨family n,by rw [family_size]; omega,family_yes n,?_⟩
  rw [family_size,family,exact_leaves]
  exact Nat.lt_trans (Nat.lt_of_le_of_lt (shift_clock p n) hp)
    (Nat.pow_lt_pow_right (by decide : 1 < 2) (Nat.lt_succ_self n))

theorem no_leaf_clock :
    ¬ ∃ p : Poly, ∀ x, (measured (expand x)).2 ≤ p.eval x.length := by
  rintro ⟨p,h⟩
  obtain ⟨x,_,_,hx⟩ := exhaustive_cost p 0
  exact Nat.not_le_of_gt hx (h x)

end Audit.Executable
