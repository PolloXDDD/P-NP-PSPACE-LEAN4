import Audit.Exp.Padding
import Audit.Universal.Read
import Audit.Transfer.Local

/-!
Si el lenguaje de un oráculo se decide en EXP, una máquina de espacio
polinómico que lo consulta tiene una simulación ordinaria en EXP. El
plazo común limita a la vez la trayectoria y la duración de cada consulta.
-/
namespace Audit.Exponential
open Machine Compiler Universal Hardness Transfer

def approx (D : Program) (t : Nat) : Oracle :=
  fun w => (det D empty w t).out.getD false

theorem approx_agrees {D : Program} {O : Oracle} {p : Poly} {n t : Nat}
    (h : ETime empty (language O) D p) (ht : 2^p.eval n ≤ t) :
    Agree O (approx D t) (n+1) := by
  intro w hw
  have hle : 2^p.eval w.length ≤ t :=
    Nat.le_trans (Nat.pow_le_pow_right (by decide) (p.mono (Nat.le_of_lt_succ hw))) ht
  obtain ⟨⟨b,hb⟩,he⟩ := h w
  apply Bool.eq_iff_iff.mpr
  unfold approx det
  rw [run_stable _ _ _ _ _ _ hb hle]
  exact ((bool_out ⟨b,hb⟩).trans he).symm

def traceAt (M D : Program) (z : Word × Nat) (i : Nat) :=
  det M (approx D z.2) z.1 i

theorem can_advance (M D : Program) :
    Can .time empty (fun z : (Word × Nat) × Nat × Config =>
      step M (approx D z.1.2) false z.2.2) := by
  let ctrl := fun z : (Word × Nat) × Nat × Config =>
    (lookup (code M) z.2.2.pc,false,z.2.2)
  have hc : Can .time empty ctrl :=
    (can_lookup.comp ((can_const (code M)).pair can_snd.snd.pc)).pair
      ((can_const false).pair can_snd.snd)
  have hr : Can .time empty (fun z => request (approx D z.1.2) (ctrl z)) :=
    (can_needs.comp hc).cond
      ((can_det can_query D).comp (can_snd.snd.x.pair can_fst.snd)).result (can_const false)
  exact (can_update.comp (hc.pair hr)).congr fun _ => dispatch_step ..

theorem can_traceAt (M D : Program) :
    Can .time empty (fun z : (Word × Nat) × Nat => traceAt M D z.1 z.2) := by
  refine can_recurse (traceAt M D) (can_start.comp can_fst) (can_advance M D)
    ?_ (num (2*cap M) + 2*arg + 7) ?_
  · intro a i
    unfold traceAt det
    rw [run_succ]
    rfl
  · rintro ⟨w,t⟩ i
    apply Nat.le_trans (det_size M (approx D t) w i)
    change _ ≤ 2*cap M + 2*(width (w,t) + i) + 7
    simp
    omega

def answer (M D : Program) (z : Word × Nat) : Bool := (traceAt M D z z.2).out.getD false

theorem can_answer (M D : Program) : Can .time empty (answer M D) :=
  ((can_traceAt M D).comp (can_id.pair can_snd)).result

theorem space_oracle_exp {O : Oracle} (ho : EXP (language O)) :
    Included (PSPACEWith O) EXP := by
  obtain ⟨D,r,hd⟩ := ho
  rintro L ⟨M,p,hm⟩
  obtain ⟨q,hq⟩ := (depthBound M p + (ofPoly r).after (ofPoly p)).poly
  apply (padding_iff L).mpr
  refine ⟨q,answer M D,can_answer M D,?_⟩
  funext x
  apply propext
  let n := p.eval x.length
  let t := 2^q.eval x.length
  have hb : depth M n + r.eval n ≤ q.eval x.length := hq _
  have hs : 2^depth M n ≤ t :=
    Nat.pow_le_pow_right (by decide) (by omega)
  have hr : 2^r.eval n ≤ t :=
    Nat.pow_le_pow_right (by decide) (by omega)
  have hh : Halts (det M O x t) :=
    later_halts (space_clock (hm x).1 (hm x).2.1) hs
  have eq := det_agree_space M x (approx_agrees hd hr) (hm x).2.1 t
  change L x ↔ (det M (approx D t) x t).out.getD false = true
  rw [← eq,bool_out hh,← accepts_at_halt hh]
  exact (hm x).2.2.symm

theorem exp_chain {O : Oracle} (h : CompleteFor EXP (language O)) :
    Included EXP (PWith O) ∧ Included (PWith O) (NPWith O) ∧ Included (NPWith O) EXP :=
  ⟨hard_lower h.2,P_subset_NP O,included_trans (NP_subset_PSPACE O) (space_oracle_exp h.1)⟩

theorem exp_complete_collapse {O : Oracle} (h : CompleteFor EXP (language O)) :
    PWith O = NPWith O ∧ NPWith O = PSPACEWith O ∧ PSPACEWith O = EXP := by
  obtain ⟨hl,hp,hn⟩ := exp_chain h
  have hs := space_oracle_exp h.1
  exact ⟨included_antisymm hp (included_trans hn hl),
    included_antisymm (NP_subset_PSPACE O) (included_trans hs (included_trans hl hp)),
    included_antisymm hs (included_trans hl (P_subset_PSPACE O))⟩

end Audit.Exponential
