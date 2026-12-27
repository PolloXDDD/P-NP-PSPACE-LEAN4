import Audit

/- Export the quantitative results. These strings play no role in any proof. -/
open Audit.Arbitrary Audit.Arbitrary.Refinement

namespace PolicyReport

def bits (xs : List Bool) := String.join (xs.map fun b => if b then "1" else "0")

def statuses (b : Code) : List String :=
  [match b.lower with
    | none => "-"
    | some (a,d) => bits [a,d],
   match b.middle with
    | none => "-"
    | some (a,d,p) => bits [a,d,p],
   match b.upper with
    | none => "-"
    | some (a,d,p,q) => bits [a,d,p,q]]

def flags : List (Bool × Bool × String) :=
  [(false,false,"Neither"),(true,false,"G"),(false,true,"H"),(true,true,"Both")]

def answers (test : Bool → Bool → List Code) (b : Code) : String :=
  let out := flags.filterMap fun (g,h,name) => if b ∈ test g h then some name else none
  if out.isEmpty then "-" else String.intercalate ", " out

def header : List String := ["00","10","11","Letter maps","Regular with letter maps","Full modal"]

def record (b : Code) : List String :=
  statuses b ++ [answers atomicJoint b,answers regularJoint b,answers modalJoint b]

def row (xs : List String) : String := "| " ++ String.intercalate " | " xs ++ " |"

def full : IO Unit := do
  IO.println (String.intercalate "\t" (header ++ ["Arbitrary"]))
  for b in plainCodes do
    IO.println (String.intercalate "\t" (record b ++ [answers plainJoint b]))

def compact : IO Unit := do
  IO.println "# All policy maps admitting every letter map"
  IO.println ""
  IO.println "[Interpretation and proofs](Certification.md) · [Complete data for arbitrary systems](PolicyMaps.tsv) · [Lean exporter](../scripts/Policies.lean)"
  IO.println ""
  IO.println "A dash in a scenario column means no reading. A bit of 1 allows certification there."
  IO.println "The bit order is A at p, A at q, 0 at p, 0 at q. Only true entries appear."
  IO.println "Thus 11 in the 00 column means that both objections at A can be certified."
  IO.println "In the 11 column, 1100 means that both A objections can be certified and neither ordinary objection can."
  IO.println ""
  IO.println "Each item in a result cell is a separate exact outcome for one system. G is the ordinary conjunction alone,"
  IO.println "H is the ordinary NP objection alone, Both means both derivations and Neither means neither derivation."
  IO.println "A dash in a result column means the response map is impossible in that class."
  IO.println ""
  IO.println (row header)
  IO.println (row (header.map fun _ => "---"))
  for b in atomicCodes do
    IO.println (row (record b))
  let totals := [atomicJoint,regularJoint,modalJoint].map fun f => s!"**{(breakdown f).sum}**"
  IO.println (row (["**Joint profiles**","",""] ++ totals))
  IO.println ""
  IO.println "The [projection theorems](../Audit/Arbitrary/Refinement/Projection.lean) recover the [earlier table](Patterns.md) by retaining only permissive and fully certified readings."

open Audit.Arbitrary.Observation

def networkHeader : List String :=
  ["00","10","11","G","H","J","A->0","B->0","0->A","0->B","A->B","B->A",
   "exchange A and 0","exchange B and 0","live"]

def network (p : Profile) : List String :=
  let ((g,h,j),b,k) := p
  statuses b ++ [g,h,j,k.a0,k.b0,k.za,k.zb,k.ab,k.ba,swapsA p,swapsB p,liveProfile p].map
    (fun v => if v then "1" else "0")

def networks : IO Unit := do
  IO.println (String.intercalate "\t" networkHeader)
  for p in profiles do
    IO.println (String.intercalate "\t" (network p))

end PolicyReport

def main (args : List String) : IO Unit := do
  match args with
  | [] => PolicyReport.compact
  | ["--tsv"] => PolicyReport.full
  | ["--networks"] => PolicyReport.networks
  | _ => throw (IO.userError "Expected no arguments, --tsv or --networks")
