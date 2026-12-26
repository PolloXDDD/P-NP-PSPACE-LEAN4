import Audit.Transfer.Preimage
import Audit.Compiler.Nondeterminism
import Audit.QBF.Prefix

/-!
Sustitución de un oráculo que se decide en tiempo determinista polinómico.
La prueba para NP conserva las ramas mediante certificados explícitos.
-/
namespace Audit.Transfer
open Machine Compiler Cook

variable {O R : Oracle} {M : Program} {p : Poly} {L : Language}

/-- El empaquetado binario del compilador da a la fase no determinista
espacio para un certificado de longitud al menos p(|x|). -/
def pad (p : Poly) (x : Word) : Word := pack (List.replicate (p.eval x.length) false) x

theorem pad_length (p : Poly) (x : Word) : p.eval x.length ≤ (pad p x).length := by
  rw [pad,pack_length,List.length_replicate]
  omega

theorem can_pad (p : Poly) : Can .time R (pad p) :=
  can_bits.comp (((can_length.evalPoly p).replicate false).pair can_id)

def unpad (w : Word) : Word := (QBF.strip w []).1.tail

theorem unpad_pad (p : Poly) (x : Word) : unpad (pad p x) = x := by
  rw [unpad,pad,QBF.strip_pack]
  rfl

theorem can_unpad : Can .time R unpad := QBF.can_strip.fst.tail

theorem long_paths (M : Program) (O : Oracle) (x : Word) {n m : Nat} (h : n ≤ m) :
    (∃ w : Word, w.length = m ∧ (run M O (pathOf w) (start x) n).out = some true) ↔
    ∃ f, (run M O f (start x) n).out = some true := by
  constructor
  · rintro ⟨w,_,hw⟩
    exact ⟨_,hw⟩
  · rintro ⟨f,hf⟩
    refine ⟨pathPrefix f m,pathPrefix_length f m,?_⟩
    rw [run_paths M O x _ f n (fun _ hi => prefix_agrees f (Nat.lt_of_lt_of_le hi h))]
    exact hf

theorem simulate_NTime (hO : Can .time R O) (h : NTime O L M p) : NPWith R L := by
  let v := fun z : Word × Word =>
    (simulatePath M O (unpad z.1,z.2) (p.eval (unpad z.1).length)).out.getD false
  have hv : Can .time R v := by
    have hx : Can .time R (fun z : Word × Word => unpad z.1) := can_unpad.comp can_fst
    exact ((can_simulatePath_using hO M).comp
      ((hx.pair can_snd).pair (hx.length.evalPoly p))).result
  let K : Language := fun z => ∃ w : Word, w.length = z.length ∧ v (z,w) = true
  have hk : NPWith R K := certificate_NP hv (fun _ => Iff.rfl)
  apply preimage_NP (can_pad p) hk
  intro x
  rw [← (h x).2,← long_paths M O x (pad_length p x)]
  simp only [K,v,simulatePath,unpad_pad,bool_out ((h x).1 _)]

/-- El subprograma que resuelve cada consulta es determinista. -/
theorem substitute_NP (h : PWith R (language O)) : Included (NPWith O) (NPWith R) := by
  rintro L ⟨M,p,hM⟩
  exact simulate_NTime (can_oracle_of_time h) hM

theorem oracle_NP_eq (h : P (language O)) : NPWith O = NP := by
  refine included_antisymm (substitute_NP h) ?_
  intro L hL
  obtain ⟨M,p,_,hM⟩ := NP_lift O hL
  exact ⟨M,p,hM⟩

/-- La clase determinista ya obliga a decidir el oráculo, mediante
el programa de una instrucción que devuelve la respuesta. -/
def SameClasses (O R : Oracle) : Prop :=
  PWith O = PWith R ∧ NPWith O = NPWith R ∧ PSPACEWith O = PSPACEWith R

theorem SameClasses.refl (O : Oracle) : SameClasses O O := ⟨rfl,rfl,rfl⟩

theorem SameClasses.symm (h : SameClasses O R) : SameClasses R O :=
  ⟨h.1.symm,h.2.1.symm,h.2.2.symm⟩

theorem SameClasses.trans {T : Oracle} (h : SameClasses O R) (g : SameClasses R T) :
    SameClasses O T :=
  ⟨h.1.trans g.1,h.2.1.trans g.2.1,h.2.2.trans g.2.2⟩

theorem sameClasses_iff :
    SameClasses O R ↔ PWith R (language O) ∧ PWith O (language R) := by
  constructor
  · intro h
    exact ⟨h.1 ▸ oracle_in_P O,h.1.symm ▸ oracle_in_P R⟩
  · rintro ⟨ho,hr⟩
    exact ⟨included_antisymm (substitute_time ho) (substitute_time hr),
      included_antisymm (substitute_NP ho) (substitute_NP hr),
      included_antisymm (substitute_space (P_subset_PSPACE R ho))
        (substitute_space (P_subset_PSPACE O hr))⟩

theorem same_zero_iff (O : Oracle) :
    (PWith O = P ∧ NPWith O = NP ∧ PSPACEWith O = PSPACE) ↔ P (language O) := by
  constructor
  · intro h
    rw [← h.1]
    exact oracle_in_P O
  · intro h
    exact ⟨oracle_time_eq h,oracle_NP_eq h,oracle_space_eq (P_subset_PSPACE empty h)⟩

end Audit.Transfer
