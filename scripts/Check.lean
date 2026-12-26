import Lean
import Audit

/- Segunda comprobación, fuera de la biblioteca matemática. Inspecciona el
entorno importado, incluidas las definiciones y las declaraciones auxiliares. -/
open Lean

run_cmd do
  let env ← getEnv
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  let mut count : Nat := 0
  let mut modules : NameSet := {}
  let mut used : Array Name := #[]
  for (n, info) in env.constants do
    let some idx := env.getModuleIdxFor? n | continue
    let modName := env.header.moduleNames[idx.toNat]!
    unless (`Audit).isPrefixOf modName do continue
    modules := modules.insert modName
    if let .axiomInfo _ := info then
      throwError "Axioma local {n}"
    for a in ← collectAxioms n do
      unless allowed.contains a do
        throwError "Dependencia fuera de la lista permitida, {n} usa {a}"
      if !used.contains a then used := used.push a
    count := count + 1
  if count == 0 then throwError "No se encontró la biblioteca Audit"
  logInfo m!"{count} declaraciones revisadas en {modules.toArray.size} módulos. Dependencias axiomáticas {used.qsort Name.lt}"
