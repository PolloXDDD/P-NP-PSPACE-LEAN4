import Audit.LP

/-!
Reconstrucción proposicional. Los índices son nombres sintácticos.
La interpretación concreta en clases de lenguajes se da en Audit.Article.
-/
namespace Audit.Argument
open LP

inductive World where
  | ordinary
  | A  -- nombre reservado para TQBF
  | B  -- nombre del supuesto testigo de separación
  deriving DecidableEq, Repr

inductive Comparison where
  | np     -- P = NP
  | space  -- P = PSPACE
  deriving DecidableEq, Repr

structure Claim where
  world : World
  comparison : Comparison
  deriving DecidableEq, Repr

abbrev Statement := Formula Claim

def equality (w : World) (c : Comparison) : Statement := .atom ⟨w, c⟩

def separation (w : World) (c : Comparison) : Statement := .neg (equality w c)

/-- Las dos premisas de la primera parte del artículo, ya con testigos nombrados. -/
def barrier : List Statement := [equality .A .np, separation .B .np]

/-- Se concede también el resultado relativizado de la segunda parte. -/
def premises : List Statement := equality .A .space :: barrier

/-- El esquema de equivalencia propuesto, formulado como una regla en contexto. -/
def transfer (w : World) (c : Comparison) : Prop :=
  Equivalent premises (equality w c) (equality .ordinary c)

/-- Los dos índices dan átomos diferentes, incluso para el mismo par de clases. -/
theorem different_atoms (c : Comparison) :
    (Claim.mk .A c) ≠ (Claim.mk .B c) := by simp

theorem choose_A : Entails barrier (equality .A .np) :=
  fun _ h => h _ (.head _)

theorem choose_B : Entails barrier (separation .B .np) :=
  fun _ h => h _ (.tail _ (.head _))

theorem choose_equality (c : Comparison) : Entails premises (equality .A c) := by
  cases c with
  | np => exact fun _ h => h _ (.tail _ (.head _))
  | space => exact fun _ h => h _ (.head _)

/-- La parte ordinaria de la valuación puede elegirse libremente. -/
def valuation (ground : Comparison → Value) (a : Value) : Valuation Claim
  | ⟨.ordinary, c⟩ => ground c
  | ⟨.A, _⟩ => a
  | ⟨.B, _⟩ => .f

theorem free_ground (g : Comparison → Value) (a : Value) (ha : a.pos = true) :
    Models (valuation g a) premises := by
  simp only [premises, barrier, models_cons, models_nil]
  exact ⟨ha, ha, rfl, trivial⟩

/-- Modelo con soporte clásico para todos los átomos y las dos metas falsas. -/
def classicalCounter : Valuation Claim := valuation (fun _ => .f) .t

theorem coexistence :
    Models classicalCounter premises ∧
    ∀ p : Statement, ¬ (Holds classicalCounter p ∧ Holds classicalCounter (.neg p)) := by
  refine ⟨free_ground _ _ rfl, ?_⟩
  intro p hp
  have e : classicalCounter = classicalValue ∘ (fun a => decide (a.world = .A)) := by
    funext x
    cases x with
    | mk w c => cases w <;> rfl
  rw [holds_both, e, classical_embedding] at hp
  generalize classicalEval _ p = b at hp
  cases b <;> simp [classicalValue] at hp

theorem first_step_fails : ¬ Entails barrier (equality .ordinary .np) := by
  intro h
  exact Bool.false_ne_true (h classicalCounter ((models_cons ..).mp coexistence.1).2)

theorem conclusion_fails (c : Comparison) :
    ¬ Entails premises (equality .ordinary c) :=
  fun h => Bool.false_ne_true (h classicalCounter coexistence.1)

theorem joint_conclusion_fails :
    ¬ Entails premises (.conj (equality .ordinary .np) (equality .ordinary .space)) :=
  fun h => conclusion_fails .np (fun v hv => (holds_conj ..).mp (h v hv) |>.1)

theorem equivalence_fails (c : Comparison) : ¬ transfer .A c :=
  fun h => conclusion_fails c (fun v hv => (h v hv).mp (choose_equality c v hv))

theorem material_equivalence_fails (c : Comparison) :
    ¬ Entails premises (bicond (equality .A c) (equality .ordinary c)) :=
  fun h => Bool.false_ne_true (h classicalCounter coexistence.1)

/-- Si se añade incluso la negación para el *mismo* oráculo, tampoco hay transporte. -/
theorem even_with_contradiction (c : Comparison) :
    ¬ Entails (separation .A c :: premises) (equality .ordinary c) := by
  intro h
  let v := valuation (fun _ => .f) .both
  have m : Models v (separation .A c :: premises) :=
    (models_cons ..).mpr ⟨rfl, free_ground _ _ rfl⟩
  exact Bool.false_ne_true (h v m)

/-- Tampoco se deduce la separación ordinaria, ni se justifica escoger B para ello. -/
theorem no_negative_transfer (c : Comparison) :
    ¬ Entails premises (separation .ordinary c) :=
  fun h => Bool.false_ne_true (h (valuation (fun _ => .t) .t) (free_ground _ _ rfl))

end Audit.Argument
