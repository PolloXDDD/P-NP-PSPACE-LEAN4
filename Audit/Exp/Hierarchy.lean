import Audit.Exp.Complete

/-!
Otro ejemplo de razonamiento relativizante. Un mismo programa y un
mismo reloj exponencial dan, para cada O, un lenguaje de EXPᴼ fuera de Pᴼ.
-/
namespace Audit.Exponential
open Machine Compiler Universal Separation

def selfInput (z : Word × Nat) :=
  bits ((firstField z.1,z.1,List.replicate z.2 false),z.2)

theorem can_selfInput : Can .time empty selfInput :=
  can_bits.comp (((can_first.comp can_fst).pair
    (can_fst.pair (can_snd.replicate false))).pair can_snd)

theorem self_spec {M : Program} {x : Word} (h : firstField x = code M) (t : Nat) :
    selfInput (x,t) = input M x zeros t := by
  simp only [selfInput,h,input,zero_prefix]
  rfl

def invert (D : Program) (q : Poly) (O : Oracle) (z : Word × Nat) : Bool :=
  let x := selfInput z
  !resultBit (det D O x (q.eval x.length)).x

theorem uniform_invert (D : Program) (q : Poly) : Uniform (invert D q) := by
  let prepare := fun z : Word × Nat =>
    (((D,selfInput z,[]) : Job),q.eval (selfInput z).length)
  have hp : Can .time empty prepare :=
    ((can_const D).pair (can_selfInput.pair (can_const []))).pair
      (can_selfInput.length.evalPoly q)
  have h := (uniform_snapshot.pre hp).map ((can_resultBit empty).comp can_id.x).not
  have hz : pathOf [] = zeros := by funext i; simp [pathOf,zeros]
  unfold invert
  simpa only [prepare,snapshot,hz,det] using h

def diagonalLanguage (D : Program) (q : Poly) (O : Oracle) : Language :=
  padded ⟨1,1⟩ (invert D q O)

/-- Se usa una longitud fresca para el polinomio propuesto y se completa
la entrada, que comienza por el código de su propia máquina. -/
theorem self_word (M : Program) (p : Poly) :
    ∃ x : Word, firstField x = code M ∧ p.eval x.length ≤ 2^(x.length+1) := by
  let k := 2*(code M).length + 1
  obtain ⟨n,hn,he⟩ := fresh_length p k
  let x := pack (code M) (List.replicate (n-k) false)
  have hx : x.length = n := by
    unfold x
    rw [pack_length,List.length_replicate]
    unfold k at *
    omega
  refine ⟨x,first_pack ..,?_⟩
  rw [hx]
  exact Nat.le_trans (Nat.le_of_lt he) (Nat.pow_le_pow_right (by decide) (Nat.le_succ _))

theorem diagonal_outside {D : Program} {q : Poly} {O : Oracle}
    (h : Simulates D q O O) : ¬ PWith O (diagonalLanguage D q O) := by
  rintro ⟨M,p,hM⟩
  obtain ⟨x,hx,ht⟩ := self_word M p
  obtain ⟨hh,he⟩ := hM x
  have hr := (h M x zeros (2^(x.length+1))).2
  have hs := Hardness.later_halts hh ht
  have hc : (Poly.mk 1 1).eval x.length = x.length+1 := by simp [Poly.eval]
  simp only [diagonalLanguage,padded,invert,hc,self_spec hx,hr,result_config] at he
  have ha := (accepts_at_halt hh).symm.trans (accepts_at_halt hs)
  have hf := (bool_out hs).trans (ha.symm.trans he)
  have hi (b : Bool) : ¬ (b = true ↔ (!b) = true) := by intro e; cases b <;> simp at e
  exact hi _ hf

theorem uniform_time_hierarchy :
    ∃ (M : Program) (p : Poly) (L : Oracle → Language), ∀ O, ETime O (L O) M p ∧ ¬ PWith O (L O) := by
  obtain ⟨D,q,hd⟩ := universal_simulator
  obtain ⟨M,p,h⟩ := uniform_padding ⟨1,1⟩ (uniform_invert D q)
  exact ⟨M,p,diagonalLanguage D q,fun O => ⟨h O,diagonal_outside (hd O)⟩⟩

theorem time_hierarchy (O : Oracle) :
    Included (PWith O) (EXPWith O) ∧ PWith O ≠ EXPWith O := by
  obtain ⟨M,p,L,h⟩ := uniform_time_hierarchy
  exact ⟨included_trans (P_subset_PSPACE O) (space_to_exp O),
    fun e => (h O).2 (e.symm ▸ (show EXPWith O (L O) from ⟨M,p,(h O).1⟩))⟩

end Audit.Exponential
