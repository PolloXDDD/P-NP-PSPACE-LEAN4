import Audit

/- Evaluación de ejemplos reproducibles. Los teoremas que justifican la
interpretación y los contadores están en Audit.Executable, Audit.Query,
Audit.Reduction.Unary, Audit.Separation y Audit.Transfer.Program. -/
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
    ("□p",.box (.atom .np)), ("@0 p",equality .ordinary .np),
    ("@0 ¬p",separation .ordinary .np), ("meta",goal)]
  for (name,p) in rows do
    IO.println s!"{name}     {bits (localValue p)}     {bits (receptionValue p)}"
  IO.println ""

def thresholdExamples : IO Unit := do
  let x := Examples.sample
  let q := expand x
  IO.println s!"SAT {bitText x} con consulta {bitText q} de longitud {q.length}"
  IO.println "k   tail A k   cut A k"
  for k in [0,1,5,6,7,8] do
    let runOn := fun O => (det satProgram O x (budget.eval x.length)).out
    let down := runOn (Transfer.tail treeCheck k)
    let up := runOn (Transfer.cut treeCheck k)
    if down != some (decide (k ≤ q.length)) || up != some (decide (q.length < k)) then
      throw (IO.userError "El corte de la consulta no coincide")
    IO.println s!"{k}   {answerText down}   {answerText up}"
  IO.println ""

open Audit.Separation Audit.Reduction in
def unaryExamples : IO Unit := do
  let bits := Universal.code unaryProgram
  if Universal.decode bits != unaryProgram then throw (IO.userError "Falló la decodificación")
  let plan : Plan := ⟨[.reply],⟨1,0⟩⟩
  let i := index plan
  let decoded := enumerate i
  if decoded.program != plan.program || decoded.clock.coeff != 1 || decoded.clock.degree != 0 then
    throw (IO.userError "Falló la enumeración")
  IO.println s!"Programa unario de {unaryProgram.length} instrucciones. Código binario de {bits.length} bits."
  IO.println s!"Índice de [reply] con reloj constante 1 en la enumeración   {i}"
  let runWord := fun O r (w : Word) =>
    (run unaryProgram O r (start w) (unaryClock.eval w.length)).out
  let showWord := fun (w : Word) => if w.isEmpty then "ε" else bitText w
  IO.println "Entrada   rama de ceros con B   rama de ceros con oráculo vacío"
  for x in [[],[false],ones 1] do
    let a := runWord B zeros x
    let b := runWord empty zeros x
    if a != some x.isEmpty || b != some false then throw (IO.userError "Falló el ejemplo unario")
    IO.println s!"{showWord x}   {answerText a}   {answerText b}"
  let n := challenge 0
  let t := (enumerate 0).clock.eval n
  let u := List.replicate n false
  if n != 16 || t != 0 || runWord B zeros (ones n) != some true then
    throw (IO.userError "La primera etapa no coincide")
  IO.println s!"Etapa 0 de B. Longitud {n}, reloj {t}, testigo {bitText u}."
  IO.println ""
  let test : Oracle := fun v => v == [false,false,false]
  let word := ones 3
  let single := (det [.reply] test word 1).out
  let first := runWord test zeros word
  let last := runWord test (fun _ => true) word
  if single != some false || first != some true || last != some false then
    throw (IO.userError "Falló el ejemplo de una sola consulta")
  IO.println "Ejemplo independiente. Oráculo finito que solo acepta 000, entrada 111."
  IO.println s!"[reply] pregunta 111 y {answerText single}."
  IO.println s!"El programa unario pregunta 000 en una rama y {answerText first}."
  IO.println s!"En la rama que pregunta 111, {answerText last}."
  IO.println ""

def main : IO Unit := do
  modalExamples
  unaryExamples
  thresholdExamples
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
