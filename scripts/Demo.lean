import Audit

/- Evaluación de ejemplos reproducibles. Los teoremas que justifican la
interpretación y los contadores están en Audit.Executable y Audit.Query. -/
open Audit Machine QBF Executable

def bitText (w : Word) : String :=
  String.ofList (w.map (fun b => if b then '1' else '0'))

def answerText : Option Bool → String
  | some true => "acepta"
  | some false => "rechaza"
  | none => "sigue en curso"

def sampleRun (title : String) (w : Word) : IO Unit := do
  let t := budget.eval w.length
  let q := expand w
  let direct := measured q
  let emptyResult := (det satProgram empty w t).out
  let withTQBF := runSAT w
  if withTQBF != some direct.1 then throw (IO.userError "Las dos evaluaciones difieren")
  IO.println s!"{title}   {bitText w}   {bitText q}   {t}   {answerText withTQBF}   {answerText emptyResult}   {direct.2}"

open Audit.Modal.Finite Audit.Argument in
def modalExamples : IO Unit := do
  IO.println "Ejemplo proposicional de tres mundos. Cada par indica apoyo y objeción."
  IO.println "Fórmula     local     recepción"
  let bits := fun b : Bits => s!"{b.pos.toNat}{b.neg.toNat}"
  let rows : List (String × Statement) := [
    ("@A p",equality .A .np), ("@B p",equality .B .np), ("@B ¬p",separation .B .np),
    ("@A q",equality .A .space), ("◇p",possible .np), ("◇¬p",possibleNeg .np),
    ("◇(p∧¬p)",.dia (.conj (.atom .np) (.neg (.atom .np)))),
    ("□p",.box (.atom .np)), ("@o p",equality .ordinary .np),
    ("@o ¬p",separation .ordinary .np), ("meta",goal)]
  for (name,p) in rows do
    IO.println s!"{name}     {bits (localValue p)}     {bits (receptionValue p)}"
  IO.println ""

def main : IO Unit := do
  modalExamples
  IO.println "SAT   entrada   consulta   reloj   TQBF   vacío   hojas"
  sampleRun "x₀" Examples.sample
  sampleRun "x₀ ∧ ¬x₀" (encodeSAT 1 (.conj (.var 0) (.neg (.var 0))))
  sampleRun "índice libre" (encodeSAT 0 (.var 0))
  sampleRun "sin delimitador" [false,false]
  IO.println ""
  IO.println "TQBF con matriz x₀ = x₁"
  IO.println s!"∀∃   {treeCheck (encodeQBF [.all,.ex] Examples.sameBit)}"
  IO.println s!"∃∀   {treeCheck (encodeQBF [.ex,.all] Examples.sameBit)}"
  IO.println ""
  IO.println "variables   longitud SAT   reloj con oráculo   hojas del recorrido completo"
  for n in [1,2,4,8,12,16] do
    let w := family (n-1)
    let (ok,count) := measured (expand w)
    if !ok || count != 2^n then throw (IO.userError "Error en el recorrido")
    IO.println s!"{n}   {w.length}   {budget.eval w.length}   {count}"
