import Audit.Existence
import Audit.Modal.Reports

/-!
¿Puede la regla ser puramente lógica y seguir siendo correcta cuando
el lenguaje también expresa observaciones de máquinas? Basta sustituir
las dos letras por una misma prueba de comportamiento con tiempo acotado.
-/
namespace Audit.Operational
open Machine QBF Argument Modal Article Results Separation Existence

inductive Observable where
  | classes (c : Comparison)
  | output (M : Program) (x : Word) (t : Nat) (b : Bool)

def meaning (O : Oracle) : Observable → Prop
  | .classes c => comparisonAt O c
  | .output M x t b => (det M O x t).out = some b

noncomputable def real : Model Oracle Observable :=
  ⟨concrete.toFrame,fun O a => .classical (meaning O a)⟩

def embed (c : Comparison) : Formula Observable := .atom (.classes c)

theorem embedding (O : Oracle) (p : Statement) :
    eval real O (p.subst embed) = eval concrete O p := eval_subst _ _ _ _

def sample : Word := encodeSAT 1 (.var 0)

/-- Dos observaciones concretas del oráculo mediante programas finitos.
La primera exige que el programa de SAT acepte la variable x₀.
La segunda exige que la consulta vacía reciba respuesta negativa. -/
def diagnostic : Formula Observable :=
  .conj (.atom (.output satProgram sample 30 true)) (.atom (.output [.reply] [] 1 false))

theorem diagnostic_spec (O : Oracle) :
    Holds real O diagnostic ↔ O (expand sample) = true ∧ O [] = false := by
  change ((det satProgram O sample (budget.eval sample.length)).out = some true ∧
    (det [.reply] O [] 1).out = some false) ↔ _
  rw [program_output,reply_spec]
  simp only [Option.some.injEq]

theorem diagnostic_yes : Holds real A diagnostic := by
  apply (diagnostic_spec _).mpr
  refine ⟨(oracle_spec _).mpr ((sat_iff_tqbf _).mp yes_instance),?_⟩
  cases h : A [] with
  | false => rfl
  | true => exact (nil_not_tqbf ((oracle_spec _).mp h)).elim

theorem diagnostic_empty : ¬ Holds real empty diagnostic :=
  fun h => Bool.false_ne_true ((diagnostic_spec _).mp h).1

theorem diagnostic_B : ¬ Holds real B diagnostic :=
  fun h => Bool.false_ne_true (((diagnostic_spec _).mp h).2.symm.trans B_nil)

/-- El significado de los informes se distingue observando la misma
ejecución finita con el oráculo vacío. -/
theorem reported_answer :
    let p := Formula.atom (Observable.output satProgram sample 30 true)
    let N := Reports.summary real
    Holds N empty p ∧ Holds N empty (.neg p) ∧
      (det satProgram empty sample 30).out = some false := by
  have yes := ((holds_conj ..).mp diagnostic_yes).1
  have no : (det satProgram empty sample 30).out = some false :=
    program_output empty sample
  refine ⟨⟨A,Or.inr ⟨rfl,trivial⟩,yes⟩,⟨empty,Or.inl rfl,?_⟩,no⟩
  change (det satProgram empty sample 30).out ≠ some true
  rw [no]
  decide

def replace : Observable → Formula Observable := fun _ => diagnostic

def extendedPremises := premises.map (Formula.subst embed)

theorem diagnostic_premises (w : Oracle) :
    Models real w (extendedPremises.map (Formula.subst replace)) := by
  have hn : Holds real w (.neg (.atW .B diagnostic)) :=
    (classical_fragment (M := real) (fun _ _ => Iff.rfl) w (.atW .B diagnostic)).mpr diagnostic_B
  change Models real w [.atW .A diagnostic,.atW .A diagnostic,.neg (.atW .B diagnostic)]
  exact (models_cons ..).mpr ⟨diagnostic_yes,(models_cons ..).mpr
    ⟨diagnostic_yes,(models_cons ..).mpr ⟨hn,models_nil _ _⟩⟩⟩

/-- Obstrucción independiente de lo que valgan P, NP y PSPACE ordinarias.
La estabilidad exigida es respecto de sustituciones por observaciones. -/
theorem substitution_obstruction {S : Relation Observable}
    (hs : Substitution S) (hf : SoundIn S real) (c : Comparison) :
    ¬ S extendedPremises ((equality .ordinary c).subst embed) := by
  intro h
  exact diagnostic_empty (hf (hs replace h) empty (diagnostic_premises _))

def ExtendsToMachines (R : Logic) : Prop :=
  ∃ S : Relation Observable, Substitution S ∧ SoundIn S real ∧
    ∀ ⦃Γ p⦄, R Γ p → S (Γ.map (Formula.subst embed)) (p.subst embed)

theorem no_structural_extension :
    ¬ ∃ R : Logic, System R ∧ DerivesArticle R ∧ ExtendsToMachines R := by
  rintro ⟨_,h,hd,S,hs,hf,he⟩
  exact substitution_obstruction hs hf .np (he ((steps_iff h).mp hd .np))

/-- Dentro del vocabulario pequeño, una regla de forma pura que da una
de las dos metas debe también funcionar al sustituir ambas letras por una
sola. En el modelo real los dos resultados sobre B son separaciones. -/
theorem single_step_price {R : Logic} (hs : Substitution R) (hf : Faithful R)
    (c : Comparison) (hd : R premises (equality .ordinary c)) : ordinaryConclusion := by
  have close (d : Comparison) : comparisonAt empty d := by
    let σ : Comparison → Statement := fun _ => .atom d
    have hp : Models concrete empty (premises.map (Formula.subst σ)) := by
      change Models concrete empty [equality .A d,equality .A d,separation .B d]
      exact (models_cons ..).mpr ⟨positive_A d,(models_cons ..).mpr
        ⟨positive_A d,(models_cons ..).mpr ⟨negative_B d,models_nil _ _⟩⟩⟩
    exact hf (hs σ hd) empty hp
  exact ⟨close .np,close .space⟩

end Audit.Operational
