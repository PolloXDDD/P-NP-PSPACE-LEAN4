import Audit.Universal.Change
import Audit.Reduction.Unary
import Audit.Transfer.Robust

/-!
La consecuencia semántica para procedimientos uniformes. Se especifican
las propiedades comunes a las máquinas por su contenido, y se prueban
en cada mundo. No se presupone que toda prueba tenga esta forma.
-/
namespace Audit.Reduction
open Machine Compiler Article Argument Separation QBF Results

/-- El mismo código binario sirve en cada mundo. Se proporciona un
simulador común y se permite ejecutar las consultas del mundo considerado. -/
structure CommonFacts (D : Program) (q : Poly) (O : Oracle) : Prop where
  representation : ∀ M, Universal.decode (Universal.code M) = M
  enumeration : ∀ p, enumerate (index p) = p
  query : ∀ w, (det [.reply] O w 1).out = some (O w)
  simulation : Universal.Simulates D q O O
  lower : Included (PWith O) (NPWith O)
  upper : Included (NPWith O) (PSPACEWith O)
  guess : NTime O (U O) unaryProgram unaryClock

theorem common_facts : ∃ D q, ∀ O, CommonFacts D q O := by
  obtain ⟨D,q,h⟩ := Universal.universal_simulator
  exact ⟨D,q,fun O => ⟨Universal.decode_code,enumerate_index,fun _ => rfl,h O,
    P_subset_NP O,NP_subset_PSPACE O,unary_machine O⟩⟩

/-- Compromiso de una deducción uniforme a partir de hechos H. El
cuantificador abarca al oráculo vacío, A, B y todos los demás. -/
def ConsequenceOf (H F : Oracle → Prop) : Prop := ∀ O, H O → F O

theorem at_zero {H F : Oracle → Prop} (h : ConsequenceOf H F) (h0 : H empty) :
    F empty := h empty h0

theorem uniform_inclusions :
    ∀ O, Included (PWith O) (NPWith O) ∧ Included (NPWith O) (PSPACEWith O) :=
  fun O => ⟨P_subset_NP O,NP_subset_PSPACE O⟩

theorem no_uniform_polarity {H : Oracle → Prop} (ha : H A) (hb : H B) (c : Comparison) :
    ¬ ConsequenceOf H (EqualAt c) ∧ ¬ ConsequenceOf H (fun O => ¬ EqualAt c O) :=
  ⟨fun h => negative_B c (h B hb),fun h => h A ha (positive_A c)⟩

theorem common_facts_insufficient :
    ∃ D q, (∀ O, CommonFacts D q O) ∧ ∀ c,
      (¬ ConsequenceOf (CommonFacts D q) (EqualAt c)) ∧
      (¬ ConsequenceOf (CommonFacts D q) (fun O => ¬ EqualAt c O)) := by
  obtain ⟨D,q,h⟩ := common_facts
  exact ⟨D,q,h,fun c => no_uniform_polarity (h A) (h B) c⟩

/-- Dos oráculos con las mismas garantías generales se distinguen
mirando la respuesta a una única palabra. -/
theorem common_facts_distinguishable :
    ∃ D q, CommonFacts D q empty ∧ CommonFacts D q B ∧
      (det [.reply] empty [] 1).out = some false ∧
      (det [.reply] B [] 1).out = some true := by
  obtain ⟨D,q,h⟩ := common_facts
  exact ⟨D,q,h empty,h B,rfl,congrArg some B_nil⟩

/-- La diagonal proporciona una separación relativa. Para concluir
por el lenguaje U B directamente en 0 harían falta ambas pertenencias
con los signos indicados y en el mismo mundo. -/
def UnaryBridge : Prop := NP (U B) ∧ ¬ P (U B)

theorem unary_bridge_implies : UnaryBridge → P ≠ NP :=
  fun h e => h.2 (e.symm ▸ h.1)

theorem unary_zero : U empty = (fun _ => False) := by
  funext x
  apply propext
  constructor
  · rintro ⟨_,_,_,_,h⟩
    contradiction
  · exact False.elim

theorem unary_zero_in_P : P (U empty) := by
  rw [unary_zero]
  exact (can_const (r := .time) (O := empty) false).time_decides
    (fun _ => ⟨fun h => by contradiction,False.elim⟩)

theorem unary_change :
    U empty ≠ U B ∧ P (U empty) ∧ ¬ PWith B (U B) ∧ NPWith B (U B) := by
  have hb := (unary_empty B).mpr B_nil
  exact ⟨fun e => zero_unary_false (e.symm ▸ hb),unary_zero_in_P,unary_not_in_P,unary_in_NP _⟩
  where
    zero_unary_false : ¬ U empty [] := by rw [unary_zero]; exact id

theorem if_B_is_easy :
    P (language B) → UnaryBridge := by
  intro h
  have he := (Transfer.same_zero_iff B).mpr h
  exact ⟨he.2.1 ▸ unary_in_NP B,fun hp => unary_not_in_P (he.1.symm ▸ hp)⟩

/-- El resultado concreto en 0 para el testigo del artículo al
reemplazar el oráculo sin cambiar el programa. -/
theorem unary_same_program_fails :
    NTime B (U B) unaryProgram unaryClock ∧
    NTime empty (U empty) unaryProgram unaryClock ∧
    ¬ ∃ p, NTime empty (U B) unaryProgram p := by
  refine ⟨unary_machine _,unary_machine _,?_⟩
  rintro ⟨p,h⟩
  obtain ⟨r,hr⟩ := (h []).2.mpr ((unary_empty B).mpr B_nil)
  have hh : (run unaryProgram empty r (start []) (unaryClock.eval 0)).out = some false :=
    unary_clock empty [] r
  exact Bool.false_ne_true (out_unique unaryProgram empty r _ _ _ hh hr)

end Audit.Reduction
