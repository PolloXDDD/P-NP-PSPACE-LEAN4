import Audit.LP

/-!
Normalización de las fórmulas de LP. Los literales con signo opuesto son
dos atributos de un átomo. Prohibir simultáneamente los dos soportes
viola la semántica trivaluada.
-/
namespace Audit.LP

structure Literal (α : Type) where
  name : α
  positive : Bool

inductive Normal (α : Type) where
  | lit (l : Literal α)
  | both (p q : Normal α)
  | either (p q : Normal α)

variable {α : Type}

def support (pol : Bool) (x : Value) : Bool := if pol then x.pos else x.neg

def Literal.read (v : Valuation α) (l : Literal α) : Bool := support l.positive (v l.name)

def normalize : Formula α → Bool → Normal α
  | .atom a, b => .lit ⟨a,b⟩
  | .neg p, b => normalize p (!b)
  | .conj p q, true => .both (normalize p true) (normalize q true)
  | .conj p q, false => .either (normalize p false) (normalize q false)
  | .disj p q, true => .either (normalize p true) (normalize q true)
  | .disj p q, false => .both (normalize p false) (normalize q false)

def Normal.read (v : Valuation α) : Normal α → Bool
  | .lit l => l.read v
  | .both p q => p.read v && q.read v
  | .either p q => p.read v || q.read v

theorem normalize_correct (v : Valuation α) (p : Formula α) (pol : Bool) :
    (normalize p pol).read v = support pol (eval v p) := by
  induction p generalizing pol with
  | atom => rfl
  | neg p h =>
    rw [normalize,h,eval]
    cases pol
    · exact (Value.flip_supports _).2.symm
    · exact (Value.flip_supports _).1.symm
  | conj p q hp hq =>
    cases pol <;> simp only [normalize,Normal.read,hp,hq,eval]
    · exact (Value.meet_supports ..).2.symm
    · exact (Value.meet_supports ..).1.symm
  | disj p q hp hq =>
    cases pol <;> simp only [normalize,Normal.read,hp,hq,eval]
    · exact (Value.join_supports ..).2.symm
    · exact (Value.join_supports ..).1.symm

theorem normalize_positive (v : Valuation α) (p : Formula α) :
    (normalize p true).read v = true ↔ Holds v p := by
  rw [normalize_correct]
  exact Iff.rfl

end Audit.LP
