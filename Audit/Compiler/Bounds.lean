import Audit.Classes

/-! Cálculo de cotas. La composición de fragmentos no introduce funciones
arbitrarias en el lugar de los polinomios de la definición de las clases. -/
namespace Audit.Machine

def Poly.add (p q : Poly) : Poly := ⟨p.coeff + q.coeff, p.degree + q.degree⟩
def Poly.mul (p q : Poly) : Poly := ⟨p.coeff * q.coeff, p.degree + q.degree⟩
def Poly.comp (p q : Poly) : Poly :=
  ⟨p.coeff * (q.coeff + 1) ^ p.degree, q.degree * p.degree⟩

theorem Poly.mono (p : Poly) {i j : Nat} (h : i ≤ j) : p.eval i ≤ p.eval j :=
  Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.succ_le_succ h) _)

theorem Poly.add_bound (p q : Poly) (n : Nat) :
    p.eval n + q.eval n ≤ (p.add q).eval n := by
  simp only [Poly.eval, Poly.add, Nat.add_mul]
  exact Nat.add_le_add
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (Nat.succ_pos _) (Nat.le_add_right _ _)))
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (Nat.succ_pos _) (Nat.le_add_left _ _)))

theorem Poly.mul_eq (p q : Poly) (n : Nat) :
    p.eval n * q.eval n = (p.mul q).eval n := by
  simp only [Poly.eval, Poly.mul, Nat.pow_add]
  ac_rfl

theorem Poly.comp_bound (p q : Poly) (n : Nat) :
    p.eval (q.eval n) ≤ (p.comp q).eval n := by
  simp only [Poly.eval, Poly.comp, Nat.pow_mul, Nat.mul_assoc]
  rw [← Nat.mul_pow, Nat.succ_mul]
  have h := Nat.one_le_pow q.degree _ (Nat.succ_pos n)
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.add_le_add_left h _) _)

end Audit.Machine

namespace Audit.Compiler
open Machine

structure Bound where
  val : Nat → Nat
  mono : ∀ {i j}, i ≤ j → val i ≤ val j
  poly : ∃ p : Poly, ∀ n, val n ≤ p.eval n

instance : CoeFun Bound (fun _ => Nat → Nat) := ⟨Bound.val⟩

def arg : Bound := ⟨id, fun h => h, ⟨⟨1, 1⟩, by simp [Poly.eval]⟩⟩
def num (n : Nat) : Bound :=
  ⟨fun _ => n, fun _ => Nat.le_refl _, ⟨⟨n, 0⟩, by simp [Poly.eval]⟩⟩
def ofPoly (p : Poly) : Bound := ⟨p.eval, p.mono, p, fun _ => Nat.le_refl _⟩

instance (n : Nat) : OfNat Bound n := ⟨num n⟩

instance : Add Bound where
  add p q := {
    val := fun n => p n + q n
    mono := fun h => Nat.add_le_add (p.mono h) (q.mono h)
    poly := by
      obtain ⟨a, ha⟩ := p.poly
      obtain ⟨b, hb⟩ := q.poly
      exact ⟨a.add b, fun n => Nat.le_trans (Nat.add_le_add (ha n) (hb n)) (a.add_bound b n)⟩
  }

instance : Mul Bound where
  mul p q := {
    val := fun n => p n * q n
    mono := fun h => Nat.mul_le_mul (p.mono h) (q.mono h)
    poly := by
      obtain ⟨a, ha⟩ := p.poly
      obtain ⟨b, hb⟩ := q.poly
      exact ⟨a.mul b, fun n => by rw [← Poly.mul_eq]; exact Nat.mul_le_mul (ha n) (hb n)⟩
  }

def Bound.after (p q : Bound) : Bound where
  val n := p (q n)
  mono h := p.mono (q.mono h)
  poly := by
    obtain ⟨a, ha⟩ := p.poly
    obtain ⟨b, hb⟩ := q.poly
    exact ⟨a.comp b, fun n =>
      Nat.le_trans (ha _) (Nat.le_trans (a.mono (hb n)) (a.comp_bound b n))⟩

def copyBound : Bound := 12 * arg + 10 + (8 * arg + 12) * (arg + 1)

end Audit.Compiler
