import Audit.Machine

/-!
Fragmentos reubicables para la misma máquina de dos pilas.
Cada salida es un salto a una dirección del programa circundante.
-/
namespace Audit.Compiler
open Machine

structure Tapes where
  x : Word
  y : Word
  deriving Repr

def Tapes.atPC (s : Tapes) (pc : Nat) : Config := ⟨pc, s.x, s.y, none⟩
def Tapes.size (s : Tapes) : Nat := s.x.length + s.y.length

inductive Side where | x | y

def Side.push : Side → Bool → Tapes → Tapes
  | .x, b, s => ⟨b :: s.x, s.y⟩
  | .y, b, s => ⟨s.x, b :: s.y⟩

def Side.instr : Side → Bool → Nat → Instr
  | .x => .pushX
  | .y => .pushY

/-- La prueba constante negativa permite compilar las consultas a 0 como saltos. -/
inductive Test where | x | y | query | negative

def Test.read (O : Oracle) : Test → Tapes → Option Bool × Tapes
  | .x, ⟨[], ys⟩ => (none, ⟨[], ys⟩)
  | .x, ⟨b :: xs, ys⟩ => (some b, ⟨xs, ys⟩)
  | .y, ⟨xs, []⟩ => (none, ⟨xs, []⟩)
  | .y, ⟨xs, b :: ys⟩ => (some b, ⟨xs, ys⟩)
  | .query, s => (some (O s.x), s)
  | .negative, s => (some false, s)

def Test.instr (t : Test) (k : Option Bool → Nat) : Instr :=
  match t with
  | .x => .popX (k none) (k (some false)) (k (some true))
  | .y => .popY (k none) (k (some false)) (k (some true))
  | .query => .ask (k (some false)) (k (some true))
  | .negative => .jump (k (some false))

theorem test_step (O : Oracle) (t : Test) (s : Tapes) (k : Option Bool → Nat) (pc : Nat) :
    execute O false (s.atPC pc) (t.instr k) =
    (t.read O s).2.atPC (k (t.read O s).1) := by
  cases t with
  | negative => rfl
  | query =>
    change {s.atPC pc with pc := if O s.x then k (some true) else k (some false)} =
      s.atPC (k (some (O s.x)))
    cases O s.x <;> rfl
  | x | y =>
    rcases s with ⟨_ | ⟨a, u⟩, _ | ⟨b, v⟩⟩
    all_goals first | rfl | (cases a <;> rfl) | (cases b <;> rfl)

inductive Cmd where
  | skip
  | push (side : Side) (bit : Bool)
  | seq (a b : Cmd)
  /-- La bifurcación extrae el bit superior si hay uno, salvo en las consultas.
  Si `again` vale true, la rama vuelve a su propia prueba. -/
  | branch (test : Test) (again : Option Bool → Bool) (body : Option Bool → Cmd)

namespace Cmd

def size : Cmd → Nat
  | .skip | .push .. => 1
  | .seq a b => size a + size b
  | .branch _ _ f => 1 + (size (f none) + (size (f (some false)) + size (f (some true))))

def addr (f : Option Bool → Cmd) (pc : Nat) : Option Bool → Nat
  | none => pc + 1
  | some false => pc + 1 + (f none).size
  | some true => pc + 1 + (f none).size + (f (some false)).size

def emit : Cmd → Nat → Nat → Program
  | .skip, _, k => [.jump k]
  | .push d b, _, k => [d.instr b k]
  | .seq a b, pc, k => a.emit pc (pc + a.size) ++ b.emit (pc + a.size) k
  | .branch t r f, pc, k =>
    t.instr (addr f pc) ::
      (emit (f none) (addr f pc none) (if r none then pc else k) ++
      (emit (f (some false)) (addr f pc (some false)) (if r (some false) then pc else k) ++
       emit (f (some true)) (addr f pc (some true)) (if r (some true) then pc else k)))

theorem emit_length (a : Cmd) (pc k : Nat) : (a.emit pc k).length = a.size := by
  induction a generalizing pc k with
  | skip | push => rfl
  | seq a b ha hb => simp only [emit, List.length_append, ha, hb, size]
  | branch t r f ih =>
    simp only [emit, List.length_cons, List.length_append, ih, size, Nat.add_comm 1]

end Cmd

/-- La relación de inclusión de un fragmento se comprueba sobre el código real. -/
def At (M : Program) (pc : Nat) (l : Program) : Prop :=
  ∀ j i, l[j]? = some i → fetch M (pc + j) = i

variable {M l l' : Program} {pc : Nat} {i : Instr}

theorem at_self (M : Program) : At M 0 M := by
  intro j i h
  simp [fetch, h]

theorem At.head (h : At M pc (i :: l)) : fetch M pc = i := h 0 _ rfl

theorem At.tail (h : At M pc (i :: l)) : At M (pc + 1) l := by
  intro j a he
  rw [show pc + 1 + j = pc + (j + 1) by omega]
  exact h (j + 1) a he

theorem At.left (h : At M pc (l ++ l')) : At M pc l := by
  intro j a he
  apply h
  rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp he).choose]
  exact he

theorem At.right (h : At M pc (l ++ l')) : At M (pc + l.length) l' := by
  intro j a he
  rw [Nat.add_assoc]
  apply h
  rw [List.getElem?_append_right (Nat.le_add_right _ _), Nat.add_sub_cancel_left, he]

theorem At.right_emit {a : Cmd} {p k : Nat} (h : At M pc (a.emit p k ++ l)) :
    At M (pc + a.size) l := by
  simpa only [Cmd.emit_length] using h.right

theorem At.body {t : Test} {r : Option Bool → Bool} {f : Option Bool → Cmd} {k : Nat}
    (h : At M pc ((Cmd.branch t r f).emit pc k)) (o : Option Bool) :
    At M (Cmd.addr f pc o) ((f o).emit (Cmd.addr f pc o) (if r o then pc else k)) := by
  rw [Cmd.emit] at h
  rcases o with _ | (_ | _)
  · exact h.tail.left
  · exact h.tail.right_emit.left
  · exact h.tail.right_emit.right_emit

end Audit.Compiler
