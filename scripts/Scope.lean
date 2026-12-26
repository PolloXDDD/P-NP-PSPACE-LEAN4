import Lean
import Audit

/- Extrae tipos y dependencias del entorno verificado. El archivo se
ejecuta como herramienta de documentación, fuera de la biblioteca Audit. -/
open Lean

-- El inventario se descubre desde Lean, sin leer la lista de consultas.
def dependencies (env : Environment) (refs : Array Name) : Array String :=
  (refs.filter fun n =>
    match env.getModuleIdxFor? n with
    | none => false
    | some i => (`Audit).isPrefixOf env.header.moduleNames[i.toNat]!).map Name.toString

def inspectStatement (n : Name) (type : Expr) : MetaM Json := do
  let sig ← PrettyPrinter.ppSignature n
  let binders ← Meta.forallTelescope type fun xs _ => do
    let mut count : Nat := 0
    for x in xs do
      if ← Meta.isProp (← Meta.inferType x) then count := count + 1
    return (xs.size,count)
  return Json.mkObj [("type",toJson (sig.fmt.pretty 108)),("binders",toJson binders.1),
    ("proofBinders",toJson binders.2)]

set_option maxHeartbeats 0 in
set_option pp.fullNames true in
run_cmd do
  let env ← getEnv
  let mut unlocated : Nat := 0
  let mut rows := #[]
  let mut count : Nat := 0
  for (n, _) in env.constants do
    let some idx := env.getModuleIdxFor? n | continue
    let m := env.header.moduleNames[idx.toNat]!
    unless (`Audit).isPrefixOf m do continue
    let some info := env.checked.get.find? n | throwError "Falta {n} en el entorno del kernel"
    let inType := dependencies env info.type.getUsedConstants
    let inValue := dependencies env ((info.value? (allowOpaque := true)).getD (.sort .zero)).getUsedConstants
    let allRefs := dependencies env info.getUsedConstantsAsSet.toArray
    let mut statement := Json.null
    let mut sourceLine : Nat := 0
    if info.isTheorem then
      -- El acceso Core evita asignar la posición de un padre a sus auxiliares.
      if let some loc ← findDeclarationRangesCore? n then
        sourceLine := loc.selectionRange.pos.line
        statement ← Elab.Command.liftTermElabM (inspectStatement n info.type)
        count := count + 1
      else
        unlocated := unlocated + 1
    rows := rows.push (Json.mkObj [("name",toJson n.toString),("module",toJson m.toString),
      ("inType",toJson inType),("inValue",toJson inValue),
      ("refs",toJson allRefs),("statement",statement),("sourceLine",toJson sourceLine),
      ("isTheorem",toJson info.isTheorem),("projection",toJson (env.isProjectionFn n))]).compress
  if count == 0 then throwError "El entorno no contiene teoremas con ubicación propia"
  IO.FS.writeFile ".lake/alcance.jsonl" (String.intercalate "\n" rows.toList ++ "\n")
  logInfo m!"{count} firmas con ubicación propia, {unlocated} teoremas sin ubicación propia, {rows.size} declaraciones"
