import Audit.Compiler.Bounds
import Audit.Hardness.Clock

/-! Tiempo exponencial determinista y cálculo de cotas sin constantes
externas. Los exponentes también se justifican con polinomios. -/
namespace Audit.Exponential
open Machine Compiler Hardness

def ETime (O : Oracle) (L : Language) (M : Program) (p : Poly) : Prop :=
  ∀ x, Halts (det M O x (2 ^ p.eval x.length)) ∧
    ((det M O x (2 ^ p.eval x.length)).out = some true ↔ L x)

def EXPWith (O : Oracle) : Class := fun L => ∃ M p, ETime O L M p
def EXP : Class := EXPWith empty

def SingleExp (f : Nat → Nat) : Prop := ∃ p : Bound, ∀ n, f n ≤ 2 ^ p n

variable {f g : Nat → Nat}

theorem SingleExp.polynomial (b : Bound) : SingleExp b :=
  ⟨b,fun _ => Nat.le_of_lt Nat.lt_two_pow_self⟩

theorem SingleExp.power (b : Bound) : SingleExp (fun n => 2 ^ b n) :=
  ⟨b,fun _ => Nat.le_refl _⟩

theorem SingleExp.enlarge (h : SingleExp g) (k : ∀ n, f n ≤ g n) : SingleExp f := by
  obtain ⟨p,hp⟩ := h
  exact ⟨p,fun n => Nat.le_trans (k n) (hp n)⟩

theorem SingleExp.mul (h : SingleExp f) (k : SingleExp g) :
    SingleExp (fun n => f n * g n) := by
  obtain ⟨p,hp⟩ := h
  obtain ⟨q,hq⟩ := k
  refine ⟨p+q,fun n => ?_⟩
  rw [show (p+q).val n = p n + q n from rfl,Nat.pow_add]
  exact Nat.mul_le_mul (hp n) (hq n)

theorem SingleExp.add (h : SingleExp f) (k : SingleExp g) :
    SingleExp (fun n => f n + g n) := by
  obtain ⟨p,hp⟩ := h
  obtain ⟨q,hq⟩ := k
  refine ⟨p+q+1,fun n => ?_⟩
  change f n + g n ≤ 2 ^ (p n + q n + 1)
  have h1 := Nat.le_trans (hp n)
    (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_add_right (p n) (q n)))
  have h2 := Nat.le_trans (hq n)
    (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_add_left (q n) (p n)))
  rw [Nat.pow_succ,Nat.mul_two]
  exact Nat.add_le_add h1 h2

theorem SingleExp.after (h : SingleExp f) (b : Bound) : SingleExp (fun n => b (f n)) := by
  obtain ⟨p,hp⟩ := h.add (SingleExp.polynomial 1)
  obtain ⟨q,hq⟩ := b.poly
  refine ⟨num q.coeff + p * num q.degree,fun n => ?_⟩
  change b (f n) ≤ 2 ^ (q.coeff + p n * q.degree)
  apply Nat.le_trans (hq _)
  rw [Poly.eval,Nat.pow_add,Nat.pow_mul]
  exact Nat.mul_le_mul (Nat.le_of_lt Nat.lt_two_pow_self)
    (Nat.pow_le_pow_left (hp n) q.degree)

theorem SingleExp.clock (h : SingleExp f) :
    ∃ p : Poly, ∀ n, f n ≤ 2 ^ p.eval n := by
  obtain ⟨b,hb⟩ := h
  obtain ⟨p,hp⟩ := b.poly
  exact ⟨p,fun n => Nat.le_trans (hb n) (Nat.pow_le_pow_right (by decide) (hp n))⟩

def depthBound (M : Program) (p : Poly) : Bound :=
  num (cap M+1) + ((ofPoly p+1) + (ofPoly p+1))

theorem space_to_exp (O : Oracle) : Included (PSPACEWith O) (EXPWith O) := by
  rintro L ⟨M,p,hM⟩
  obtain ⟨q,hq⟩ := (depthBound M p).poly
  refine ⟨M,q,fun x => ?_⟩
  have hh := space_clock (hM x).1 (hM x).2.1
  have ht : Halts (det M O x (2^q.eval x.length)) :=
    later_halts hh (Nat.pow_le_pow_right (by decide) (hq _))
  exact ⟨ht,(accepts_at_halt ht).symm.trans (hM x).2.2⟩

end Audit.Exponential
