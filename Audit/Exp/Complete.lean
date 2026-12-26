import Audit.Exp.Substitution
import Audit.Universal.Change

/-!
Construcción de un oráculo completo para EXP. Su lenguaje se define
sobre toda palabra, incluidas las mal formadas, mediante la ejecución
acotada de un programa universal. La reducción usa códigos válidos.
-/
namespace Audit.Exponential
open Machine Compiler Universal Results QBF

theorem zero_prefix (n : Nat) : pathPrefix zeros n = List.replicate n false := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pathPrefix,ih,List.replicate_succ']; rfl

def instanceCode (M : Program) (x : Word) (padding : Nat) : Word :=
  pack (code M) (pack x (List.replicate padding false))

theorem instance_length (M : Program) (x : Word) (n : Nat) :
    n ≤ (instanceCode M x n).length := by
  simp only [instanceCode,pack_length,List.length_replicate]
  omega

theorem can_instance (M : Program) (p : Poly) :
    Can .time empty (fun x => instanceCode M x (p.eval x.length)) :=
  can_bits.comp ((can_const (code M)).pair (can_id.pair (can_length.evalPoly p)))

def rebuild (z : Word × Nat) : Word :=
  let w := z.1
  let t := z.2
  bits ((firstField w,firstField (rest w),List.replicate t false),t)

theorem can_rebuild : Can .time empty rebuild :=
  can_bits.comp (((can_first.comp can_fst).pair
    ((can_first.comp (can_rest.comp can_fst)).pair (can_snd.replicate false))).pair can_snd)

theorem rebuild_spec (M : Program) (x : Word) (n t : Nat) :
    rebuild (instanceCode M x n,t) = input M x zeros t := by
  simp only [rebuild,instanceCode,first_pack,rest_pack,input,zero_prefix]
  rfl

def bounded (D : Program) (q : Poly) (z : Word × Nat) : Bool :=
  resultBit (det D empty (rebuild z) (q.eval (rebuild z).length)).x

theorem can_bounded (D : Program) (q : Poly) : Can .time empty (bounded D q) :=
  (can_resultBit empty).comp
    ((can_det can_query D).comp (can_rebuild.pair (can_rebuild.length.evalPoly q))).x

/-- Reloj de la forma 2^(|w|+1), con p(n) = 1·(n+1)^1. -/
def E (D : Program) (q : Poly) : Oracle := fun w => bounded D q (w,2^(w.length+1))

theorem E_in_EXP (D : Program) (q : Poly) : EXP (language (E D q)) := by
  apply (padding_iff _).mpr
  refine ⟨⟨1,1⟩,bounded D q,can_bounded D q,?_⟩
  funext w
  simp [language,E,padded,Poly.eval]

theorem E_correct {D : Program} {q : Poly} (h : Simulates D q empty empty)
    (M : Program) (x : Word) (n : Nat) :
    E D q (instanceCode M x n) =
      (det M empty x (2^((instanceCode M x n).length+1))).out.getD false := by
  let t := 2^((instanceCode M x n).length+1)
  have hh := (h M x zeros t).2
  unfold E bounded
  simp only [rebuild_spec]
  rw [hh,result_config]
  rfl

theorem E_hard {D : Program} {q : Poly} (h : Simulates D q empty empty) :
    HardFor EXP (language (E D q)) := by
  rintro L ⟨M,p,hM⟩
  apply (can_instance M p).reduces
  intro x
  have hl := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_succ_of_le (instance_length M x (p.eval x.length)))
  obtain ⟨hh,he⟩ := hM x
  unfold language
  rw [E_correct h, bool_out (Hardness.later_halts hh hl),
    ← accepts_at_halt (Hardness.later_halts hh hl),accepts_at_halt hh]
  exact he.symm

theorem exp_complete_exists :
    ∃ O, CompleteFor EXP (language O) ∧ PWith O = NPWith O ∧
      NPWith O = PSPACEWith O ∧ PSPACEWith O = EXP := by
  obtain ⟨D,q,h⟩ := universal_simulator
  have hc : CompleteFor EXP (language (E D q)) := ⟨E_in_EXP D q,E_hard (h empty)⟩
  exact ⟨E D q,hc,exp_complete_collapse hc⟩

theorem exp_lower_TQBF_iff :
    Included EXP (PWith A) ↔ PSPACE = EXP := by
  have e : PWith A = PSPACE := A_collapse.2.trans A_chain.2.2
  rw [e]
  exact ⟨included_antisymm (space_to_exp empty),fun h => by rw [h]; exact fun _ hi => hi⟩

end Audit.Exponential
