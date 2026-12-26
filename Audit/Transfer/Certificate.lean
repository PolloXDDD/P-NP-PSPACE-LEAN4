import Audit.Transfer.Substitute

/-!
Certificados con longitud explícita. Un prefijo codificado deja espacio
para adivinar el certificado de longitud b(x). Las decisiones posteriores
ignoran los bits de relleno que sobran.
-/
namespace Audit.Transfer
open Machine Compiler Cook

variable {O : Oracle} {L : Language}

def Certificates (L : Language) (b : Word → Nat) (v : Word × Word → Bool) : Prop :=
  ∀ x, (∃ y : Word, y.length = b x ∧ v (x,y) = true) ↔ L x

theorem extend_word {w : Word} {n : Nat} (h : w.length ≤ n) :
    ∃ z : Word, z.length = n ∧ z.take w.length = w := by
  refine ⟨w ++ List.replicate (n-w.length) false,?_,List.take_left⟩
  rw [List.length_append,List.length_replicate]
  omega

theorem certificate_length {b : Word → Nat} {v : Word × Word → Bool}
    (hb : Can .time O b) (hv : Can .time O v) (he : Certificates L b v) : NPWith O L := by
  let en := fun x => pack (List.replicate (b x) false) x
  have eh (x) : unpad (en x) = x := by unfold unpad en; rw [QBF.strip_pack]; rfl
  have el (x) : b x ≤ (en x).length := by simp [en,pack_length]; omega
  have hc : Can .time O en := can_bits.comp ((hb.replicate false).pair can_id)
  let check := fun z : Word × Word =>
    v (unpad z.1,z.2.take (b (unpad z.1)))
  have hd : Can .time O check := by
    have hx : Can .time O (fun z : Word × Word => unpad z.1) := can_unpad.comp can_fst
    exact hv.comp (hx.pair (can_snd.take (hb.comp hx)))
  let K : Language := fun x => ∃ y : Word, y.length = x.length ∧ check (x,y) = true
  have hk : NPWith O K := certificate_NP hd (fun _ => Iff.rfl)
  apply preimage_NP hc hk
  intro x
  rw [← he x]
  simp only [K,check,eh]
  constructor
  · rintro ⟨z,hz,hv⟩
    have hl := el x
    exact ⟨_,List.length_take_of_le (by omega),hv⟩
  · rintro ⟨y,hy,hv⟩
    obtain ⟨z,hz,ht⟩ := extend_word (show y.length ≤ (en x).length by rw [hy]; exact el x)
    rw [hy] at ht
    exact ⟨z,hz,by rw [ht]; exact hv⟩

def testPath (M : Program) (p : Poly) (O : Oracle) (z : Word × Word) : Bool :=
  (simulatePath M O z (p.eval z.1.length)).out.getD false

theorem can_testPath (M : Program) (p : Poly) (O : Oracle) :
    Can .time O (testPath M p O) :=
  ((can_simulatePath_using can_query M).comp (can_id.pair (can_fst.length.evalPoly p))).result

theorem testPath_spec {M : Program} {p : Poly} (h : NTime O L M p) :
    Certificates L (fun x => p.eval x.length) (testPath M p O) := by
  intro x
  rw [← (h x).2,← finite_paths]
  simp only [testPath,simulatePath,bool_out ((h x).1 _)]

theorem NP_certificates :
    NPWith O L ↔ ∃ (p : Poly) (v : Word × Word → Bool),
      Can .time O v ∧ Certificates L (fun x => p.eval x.length) v :=
  ⟨fun ⟨M,p,h⟩ => ⟨p,_,can_testPath M p O,testPath_spec h⟩,
    fun ⟨p,_,hv,h⟩ => certificate_length (can_length.evalPoly p) hv h⟩

end Audit.Transfer
