import Audit

/- Cada respuesta usa el algoritmo verificado por Experiment.answer_spec.
El orden de los encabezados es el de las proyecciones que siguen. -/
open Audit.Reduction.Experiment

def modes : List (String × Mode) :=
  [("base",.base),("denial",.denial),("reports",.reports),("inbox",.inbox),("uniform",.uniform)]

def questions : List (String × Target) :=
  [("dp",.possible .p),("dq",.possible .q),("dn",.possible .b),
   ("p0",.zero .p),("q0",.zero .q),("n0",.zero .b),
   ("article",.article),("joint",.joint),("pB",.atB),("nq0",.againstQ),
   ("coexist",.coexistence),("absence",.absence),("extra",.extra),("nA",.againstA)]

def bit (a : Bool) : String := if a then "1" else "0"

def main : IO Unit := do
  let bs := [false,true]
  IO.println (String.intercalate "\t" (["mode","p","q","b","modal"] ++ questions.map Prod.fst))
  for (name,m) in modes do
    for p in bs do
      for q in bs do
        for b in bs do
          let x : Switches := fun i => match i with | .p => p | .q => q | .b => b
          let row := questions.map (fun t => bit (answer m x t.2))
          IO.println (String.intercalate "\t" ([name,bit p,bit q,bit b,bit (m != .uniform)] ++ row))
