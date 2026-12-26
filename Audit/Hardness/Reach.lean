import Audit.Hardness.Link
import Audit.Hardness.Transition

/-! La fórmula de profundidad k verifica exactamente 2^k pasos. -/
namespace Audit.Hardness
open Machine QBF

def rounds (w : Nat) : Nat → List Quant
  | 0 => []
  | k+1 => exBlock w (.all :: exBlock (w+w) (rounds w k))

def reach (M : Program) (n s : Nat) : Nat → Matrix
  | 0 => transition M n s (s + blockSize M n)
  | k+1 => .conj (link (blockSize M n) s) (reach M n (nextPos (blockSize M n) s) k)

def Checks (M : Program) (n s k : Nat) (v : Word) : Prop :=
  quantified (reach M n s k) (rounds (blockSize M n) k) v

variable {M : Program} {n w s k : Nat} {v : Word}

theorem round_length (w k : Nat) :
    (rounds w (k+1)).length = w + (1 + (w+w)) + (rounds w k).length := by
  simp only [rounds, exBlock, List.length_append, List.length_replicate, List.length_cons]
  omega

theorem scope_reach (M : Program) (hn : 0 < n) (s k : Nat) :
    wellScoped (mid (blockSize M n) s + (rounds (blockSize M n) k).length) (reach M n s k) := by
  induction k generalizing s with
  | zero =>
    apply scope_transition _ _ hn <;> unfold mid <;> omega
  | succ k ih =>
    have he (w : Nat) : mid w s + (rounds w (k+1)).length =
        mid w (nextPos w s) + (rounds w k).length := by
      rw [round_length]
      unfold nextPos flag mid
      omega
    rw [he,reach]
    exact ⟨scope_link (Nat.le_add_right ..),ih _⟩

theorem checks_more (hv : v.length = mid (blockSize M n) s) :
    Checks M n s (k+1) v ↔
      ∃ z : Word, z.length = blockSize M n ∧ ∀ b : Bool,
        ∃ u : Word, u.length = blockSize M n + blockSize M n ∧
          eval (extend v z b u) (link (blockSize M n) s) = true ∧
          Checks M n (nextPos (blockSize M n) s) k (extend v z b u) := by
  rw [Checks,reach,rounds,exBlock_spec]
  apply exists_congr
  intro z
  apply and_congr_right
  intro hz
  rw [quantified]
  apply forall_congr'
  intro b
  rw [exBlock_spec]
  apply exists_congr
  intro u
  apply and_congr_right
  intro hu
  exact pull_conj (scope_link (Nat.le_of_eq (extended_size hv hz hu b).symm)) _

/-- Trayectoria real de la máquina. No se exige que dos configuraciones
arbitrarias sean alcanzables ni se presupone el resultado de la reducción. -/
def Trajectory (M : Program) (n : Nat) (c : Nat → Config) : Prop :=
  (∀ i, space (c i) ≤ n) ∧ (∀ i, c (i+1) = step M empty false (c i))

theorem checks_iff {c : Nat → Config} (hc : Trajectory M n c) (hn : 0 < n)
    (k i s : Nat) (v y : Word) (hv : v.length = mid (blockSize M n) s)
    (hx : Represents M n v s (c i)) (hy : Contains v (s+blockSize M n) y)
    (ly : y.length = blockSize M n) :
    Checks M n s k v ↔ y = serialize M n (c (i + 2^k)) := by
  induction k generalizing i s v y with
  | zero =>
    rw [Nat.pow_zero,hc.2]
    change eval v (transition M n s (s+blockSize M n)) = true ↔ _
    rw [eval_transition hx (hc.1 i) hn]
    exact ⟨fun h => hy.unique h (ly.trans (serial_length ..).symm),fun e => by rw [e] at hy; exact hy⟩
  | succ k ih =>
    let w := blockSize M n
    let x := serialize M n (c i)
    let z₀ := serialize M n (c (i + 2^k))
    have lx : x.length = w := serial_length ..
    have lz : z₀.length = w := serial_length ..
    have he : i + 2^(k+1) = (i+2^k) + 2^k := by rw [Nat.pow_succ]; omega
    rw [checks_more hv,he]
    constructor
    · rintro ⟨z,hz,h⟩
      obtain ⟨u,hu,hl,hr⟩ := h false
      have hp := (link_spec hv lx ly hz hx hy false u).mp hl
      have ez : z = z₀ :=
        (ih i _ _ z (extended_size hv hz hu false) hp.1 hp.2 hz).mp hr
      subst z
      obtain ⟨u',hu',hl',hr'⟩ := h true
      have hp' := (link_spec hv lx ly lz hx hy true u').mp hl'
      exact (ih (i+2^k) _ _ y (extended_size hv lz hu' true) hp'.1 hp'.2 ly).mp hr'
    · intro ey
      refine ⟨z₀,lz,fun b => ?_⟩
      obtain ⟨u,hu,hl⟩ := link_realizable hv lx ly lz hx hy b
      refine ⟨u,hu,hl,?_⟩
      have hp := (link_spec hv lx ly lz hx hy b u).mp hl
      cases b
      · exact (ih i _ _ z₀ (extended_size hv lz hu false) hp.1 hp.2 lz).mpr rfl
      · exact (ih (i+2^k) _ _ y (extended_size hv lz hu true) hp.1 hp.2 ly).mpr ey

end Audit.Hardness
