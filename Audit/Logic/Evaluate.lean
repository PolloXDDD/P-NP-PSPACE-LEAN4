import Audit.Logic.ReportNormal
import Audit.Argument

/-!
Evaluador ejecutable de ambos signos en un diagrama finito. La corrección
conecta el código booleano con los juicios de la lógica objeto.
-/
namespace Audit.Modal.Finite

structure Bits where
  pos : Bool
  neg : Bool
  deriving DecidableEq, Repr

def Bits.value (b : Bits) : Value := ⟨b.pos = true,b.neg = true⟩

def yes : Bits := ⟨true,false⟩
def no : Bits := ⟨false,true⟩
def both : Bits := ⟨true,true⟩
def neither : Bits := ⟨false,false⟩

variable {L W α : Type}

def compute (r : L → Bool) : Normal L → Bool
  | .top => true
  | .bot => false
  | .lit l => r l
  | .both p q => compute r p && compute r q
  | .either p q => compute r p || compute r q

theorem compute_spec {r : L → Bool} {v : L → Prop} (h : ∀ l, r l = true ↔ v l)
    (p : Normal L) : compute r p = true ↔ p.read v := by
  induction p with
  | top | bot => simp [compute,Normal.read]
  | lit l => exact h l
  | both p q ih ik | either p q ih ik => simp [compute,Normal.read,ih,ik]

def evaluate (D : Diagram W) (r : Literal W α → Bool) (w : W) (p : Formula α) : Bits :=
  ⟨compute r (normalize D p w true),compute r (normalize D p w false)⟩

theorem evaluate_spec (D : Diagram W) {r : Literal W α → Bool} {v : Valuation W α}
    (h : ∀ l, r l = true ↔ readLiteral v l) (w : W) (p : Formula α) :
    (evaluate D r w p).value = eval ⟨D.frame,v⟩ w p := by
  apply Value.ext
  · exact (compute_spec h _).trans (normalize_correct D v p w true)
  · exact (compute_spec h _).trans (normalize_correct D v p w false)

abbrev Data (W α : Type) := W → α → Bits

def valuation (v : Data W α) : Valuation W α := fun u a => (v u a).value

def raw (v : Data W α) (l : Literal W α) : Bool :=
  if l.sign then (v l.point l.atom).pos else (v l.point l.atom).neg

theorem raw_spec (v : Data W α) (l : Literal W α) :
    raw v l = true ↔ readLiteral (valuation v) l := by
  rcases l with ⟨_,_,b⟩
  cases b <;> rfl

theorem direct (D : Diagram W) (v : Data W α) (w : W) (p : Formula α) :
    (evaluate D (raw v) w p).value = eval ⟨D.frame,valuation v⟩ w p :=
  evaluate_spec D (raw_spec v) w p

def reports [DecidableEq W] (D : Diagram W) (v : Data W α) (l : Literal W α) : Bool :=
  compute (raw v) (Reports.expand D l)

theorem reports_spec [DecidableEq W] (D : Diagram W) (hu : Universal D.frame)
    (v : Data W α) (w : W) (p : Formula α) :
    (evaluate D (reports D v) w p).value = eval (Reports.summary ⟨D.frame,valuation v⟩) w p := by
  apply evaluate_spec (v := (Reports.summary ⟨D.frame,valuation v⟩).val)
  exact fun l => (compute_spec (raw_spec v) _).trans (Reports.expand_spec D hu _ l)

open Argument

def three : Diagram World := ⟨fun _ => [.ordinary,.A,.B],id⟩

theorem three_universal : Universal three.frame := by
  intro w u
  change u ∈ [World.ordinary,World.A,World.B]
  cases u <;> simp

/-- Los valores ordinarios de este ejemplo son elecciones proposicionales.
No son respuestas a los dos problemas matemáticos abiertos. -/
def sample (u : World) (_ : Comparison) : Bits := if u = .A then yes else no

def localValue (p : Statement) := evaluate three (raw sample) .ordinary p
def receptionValue (p : Statement) := evaluate three (reports three sample) .ordinary p

theorem sample_values :
    localValue goal = no ∧ receptionValue goal = both ∧
    localValue (possible .np) = yes ∧ localValue (possibleNeg .np) = yes ∧
    localValue (.dia (.conj (.atom .np) (.neg (.atom .np)))) = no ∧
    receptionValue (equality .B .np) = no := by decide

end Audit.Modal.Finite
