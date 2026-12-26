import Audit

/- Datos del explorador sin conexión. Cada dígito en base cuatro codifica
dos bits, primero apoyo y luego objeción. El dígito menos significativo
representa p en el punto ordinario. -/
open Audit Modal Modal.Finite Argument

def position (w : World) (c : Comparison) : Nat :=
  (match w with | .ordinary => 0 | .A => 2 | .B => 4) +
    (match c with | .np => 0 | .space => 1)

def modelAt (n : Nat) : Data World Comparison := fun w c =>
  let j := n / (4 ^ position w c) % 4
  ⟨decide (j ≥ 2),j % 2 == 1⟩

def columns : List Statement :=
  [equality .A .np, separation .B .np, equality .A .space,
   equality .ordinary .np, equality .ordinary .space, goal,
   separation .ordinary .np, separation .ordinary .space,
   possible .np, possibleNeg .np, .dia (.conj (.atom .np) (.neg (.atom .np))),
   .box (.atom .np), .box (.dia (.atom .np)), .box (.dia (.neg (.atom .np))),
   equality .B .np, equality .B .space, .conj (possible .np) (possibleNeg .np)]

def columnText (v : Literal World Comparison → Bool) : String :=
  String.ofList (columns.map (fun p =>
    let b := evaluate three v .ordinary p
    Char.ofNat (48 + b.pos.toNat * 2 + b.neg.toNat)))

def row (n : Nat) : String :=
  let v := modelAt n
  columnText (raw v) ++ columnText (reports three v)

def main : IO Unit := do
  let out ← IO.getStdout
  for n in [:4^6] do
    out.putStrLn (row n)
