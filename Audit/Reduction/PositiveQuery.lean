import Audit.Reduction.Witness
import Audit.Transfer.Certificate

/-!
La consulta unaria acepta exactamente por una respuesta positiva. Si
existen certificados cortos verificables para esas respuestas, se pueden
incorporar al testigo no determinista sin comprobar las negativas.
-/
namespace Audit.Reduction
open Machine Compiler Separation Transfer

def unaryTest (x : Word) :=
  (det unaryProgram (fun _ => true) x (unaryClock.eval x.length)).out.getD false

theorem unaryTest_spec (x : Word) : unaryTest x = true ↔ x = ones x.length := by
  simp [unaryTest,det,unary_clock]

theorem can_unaryTest (O : Oracle) : Can .time O unaryTest :=
  ((can_det (can_const true) unaryProgram).comp
    (can_id.pair (can_length.evalPoly unaryClock))).result

def nested (v : Word × Word → Bool) (z : Word × Word) : Bool :=
  unaryTest z.1 && v (z.2.take z.1.length,z.2.drop z.1.length)

theorem can_nested {O : Oracle} {v : Word × Word → Bool} (hv : Can .time O v) :
    Can .time O (nested v) :=
  ((can_unaryTest O).comp can_fst).and (hv.comp
    ((can_snd.take can_fst.length).pair (can_snd.drop can_fst.length)))

theorem nested_spec {R : Oracle} {p : Poly} {v : Word × Word → Bool}
    (hv : Certificates (language R) (fun x => p.eval x.length) v) :
    Certificates (U R) (fun x => x.length+p.eval x.length) (nested v) := by
  intro x
  rw [unary_spec]
  simp only [nested,Bool.and_eq_true,unaryTest_spec]
  constructor
  · rintro ⟨z,hz,hx,hv'⟩
    have hl : (z.take x.length).length = x.length := List.length_take_of_le (by omega)
    refine ⟨hx,_,hl,(hv _).mp ⟨_,?_,hv'⟩⟩
    dsimp only
    rw [hl,List.length_drop,hz,Nat.add_sub_cancel_left]
  · rintro ⟨hx,w,hw,hr⟩
    obtain ⟨y,hy,he⟩ := (hv w).mpr hr
    dsimp only at hy
    refine ⟨w++y,by rw [List.length_append,hy,hw],hx,?_⟩
    rw [← hw,List.take_left,List.drop_left]
    exact he

theorem positive_query {R O : Oracle} (h : NPWith O (language R)) : NPWith O (U R) := by
  obtain ⟨p,v,hv,he⟩ := NP_certificates.mp h
  exact certificate_length (can_length.add (can_length.evalPoly p)) (can_nested hv) (nested_spec he)

/-- Basta la pertenencia de B a NP, sin exigir decidir B en P ni
certificados para Bᶜ. La pertenencia necesaria aquí queda abierta. -/
theorem easier_bridge : NP (language B) → NP (U B) ∧ P ≠ NP :=
  fun h => ⟨positive_query h,unary_remaining (positive_query h)⟩

theorem collapse_cost : P = NP → ¬ NP (language B) ∧ ¬ NP (U B) :=
  fun h => ⟨fun hb => (easier_bridge hb).2 h,fun hu => unary_remaining hu h⟩

end Audit.Reduction
