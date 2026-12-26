import Audit.Compiler.Execution

/-! Operaciones de pila. Se usa 1 como delimitador y 0 b para un bit b.
El sufijo tras el delimitador puede contener los datos de quien llama. -/
namespace Audit.Compiler
open Machine

def pack : Word → Word → Word
  | [], y => true :: y
  | b :: x, y => false :: b :: pack x y

theorem pack_length (w y : Word) : (pack w y).length = 2 * w.length + 1 + y.length := by
  induction w with
  | nil => simp [pack, Nat.add_comm]
  | cons b w ih => simp only [pack, List.length_cons, ih]; omega

def Side.tapes : Side → Word → Word → Tapes
  | .x, u, v => ⟨u, v⟩
  | .y, u, v => ⟨v, u⟩

def Side.test : Side → Test
  | .x => .x
  | .y => .y

def Side.other : Side → Side
  | .x => .y
  | .y => .x

def never : Option Bool → Bool := fun _ => false
def isTag : Option Bool → Bool := fun o => o == some false

def pop (d : Side) (f : Bool → Cmd) : Cmd :=
  .branch d.test never (fun o => f (o.getD false))

def rawLoop (d : Side) (f : Bool → Cmd) : Cmd :=
  .branch d.test Option.isSome (fun o => match o with | none => .skip | some b => f b)

def packLoop (d : Side) (f : Bool → Cmd) : Cmd :=
  .branch d.test isTag (fun o => if isTag o then pop d f else .skip)

variable {O : Oracle} {d : Side} {f : Bool → Cmd} {b : Bool} {x y : Word}
  {u v : Tapes} {m n : Nat}

theorem read_cons (O : Oracle) (d : Side) (b : Bool) (x y : Word) :
    d.test.read O (d.tapes (b :: x) y) = (some b, d.tapes x y) := by cases d <;> rfl

theorem read_nil (O : Oracle) (d : Side) (y : Word) :
    d.test.read O (d.tapes [] y) = (none, d.tapes [] y) := by cases d <;> rfl

theorem pop_exec (h : Exec .time O (f b) (d.tapes x y) u n) :
    Exec .time O (pop d f) (d.tapes (b :: x) y) u (1 + n) :=
  exit_exec (f := fun o => f (o.getD false)) (again := never) (read_cons ..) rfl h

theorem raw_nil (O : Oracle) (d : Side) (f : Bool → Cmd) (y : Word) :
    Exec .time O (rawLoop d f) (d.tapes [] y) (d.tapes [] y) 2 := by
  unfold rawLoop
  exact exit_exec (f := fun o => match o with | none => .skip | some a => f a)
    (again := Option.isSome) (read_nil ..) rfl (skip_exec ..)

theorem raw_cons (h : Exec .time O (f b) (d.tapes x y) u n)
    (more : Exec .time O (rawLoop d f) u v m) :
    Exec .time O (rawLoop d f) (d.tapes (b :: x) y) v (1 + (n + m)) := by
  exact repeat_exec (f := fun o => match o with | none => .skip | some a => f a)
    (again := Option.isSome) (read_cons ..) rfl h more

theorem pack_nil (O : Oracle) (d : Side) (f : Bool → Cmd) (x y : Word) :
    Exec .time O (packLoop d f) (d.tapes (pack [] x) y) (d.tapes x y) 2 := by
  exact exit_exec (f := fun o => if isTag o then pop d f else .skip)
    (again := isTag) (read_cons O d true x y) rfl (skip_exec ..)

theorem pack_cons (h : Exec .time O (f b) (d.tapes x y) u n)
    (more : Exec .time O (packLoop d f) u v m) :
    Exec .time O (packLoop d f) (d.tapes (false :: b :: x) y) v (1 + (1 + n + m)) := by
  exact repeat_exec (f := fun o => if isTag o then pop d f else .skip)
    (again := isTag) (read_cons O d false (b :: x) y) rfl (pop_exec h) more

/-- Una palabra puede ir sin codificar cuando ocupa la pila entera. -/
def frame (coded : Bool) (w z : Word) : Word := if coded then pack w z else w ++ z

def addBit (d : Side) (coded b : Bool) : Cmd :=
  if coded then .seq (.push d b) (.push d false) else .push d b

theorem addBit_exec (O : Oracle) (d : Side) (coded b : Bool) (x y z : Word) :
    Exec .time O (addBit d.other coded b) (d.tapes x (frame coded z y))
      (d.tapes x (frame coded (b :: z) y)) 2 := by
  cases d <;> cases coded
  · exact (push_exec O _ .y b).weaken (by decide)
  · exact (push_exec O _ .y b).seq (push_exec O _ .y false)
  · exact (push_exec O _ .x b).weaken (by decide)
  · exact (push_exec O _ .x b).seq (push_exec O _ .x false)

def moveLoop (d : Side) (src dst : Bool) : Cmd :=
  if src then packLoop d (addBit d.other dst) else rawLoop d (addBit d.other dst)

theorem moveLoop_exec (O : Oracle) (d : Side) (src dst : Bool) (w x y z : Word)
    (hx : src = false → x = []) :
    Exec .time O (moveLoop d src dst) (d.tapes (frame src w x) (frame dst z y))
      (d.tapes x (frame dst (w.reverse ++ z) y)) (4 * w.length + 2) := by
  induction w generalizing z with
  | nil =>
    cases src with
    | false =>
      rw [hx rfl]
      exact raw_nil ..
    | true => exact pack_nil ..
  | cons b w ih =>
    rw [List.reverse_cons, List.append_assoc, List.singleton_append, List.length_cons]
    specialize ih (b :: z)
    have h := addBit_exec O d dst b (frame src w x) y z
    cases src
    · exact (raw_cons (b := b) (f := addBit d.other dst) h ih).weaken (by omega)
    · exact (pack_cons (b := b) (f := addBit d.other dst) h ih).weaken (by omega)

def move (d : Side) (src dst : Bool) : Cmd :=
  .seq (if dst then .push d.other true else .skip) (moveLoop d src dst)

theorem move_exec (O : Oracle) (d : Side) (src dst : Bool) (w x y : Word)
    (hx : src = false → x = []) :
    Exec .time O (move d src dst) (d.tapes (frame src w x) y)
      (d.tapes x (frame dst w.reverse y)) (4 * w.length + 3) := by
  have h := moveLoop_exec O d src dst w x y [] hx
  rw [List.append_nil] at h
  have hi : Exec .time O (if dst then .push d.other true else .skip)
      (d.tapes (frame src w x) y) (d.tapes (frame src w x) (frame dst [] y)) 1 := by
    cases d <;> cases dst <;> first | exact skip_exec .. | exact push_exec ..
  exact (hi.seq h).weaken (by simp only [Resource.join]; omega)

theorem move_packed (O : Oracle) (d : Side) (w x y : Word) :
    Exec .time O (move d true true) (d.tapes (pack w x) y)
      (d.tapes x (pack w.reverse y)) (4 * w.length + 3) :=
  move_exec O d true true w x y (by simp)

theorem move_raw (O : Oracle) (d : Side) (w y : Word) :
    Exec .time O (move d false true) (d.tapes w y)
      (d.tapes [] (pack w.reverse y)) (4 * w.length + 3) := by
  simpa only [frame, Bool.false_eq_true, List.append_nil, ite_false, ite_true] using
    move_exec O d false true w [] y (fun _ => rfl)

theorem move_restore (O : Oracle) (d : Side) (w x : Word) :
    Exec .time O (move d true false) (d.tapes (pack w.reverse x) [])
      (d.tapes x w) (4 * w.length + 3) := by
  simpa [frame] using move_exec O d true false w.reverse x [] (by simp)

end Audit.Compiler
