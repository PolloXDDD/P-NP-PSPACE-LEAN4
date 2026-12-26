import Audit

/- Imprime datos del árbol dependiente. Cada etiqueta se obtiene del
índice de fórmula del constructor que Lean ha comprobado. -/
open Audit Modal Argument Reduction.Inbox

def label : World → String
  | .ordinary => "0"
  | .A => "A"
  | .B => "B"

def render : Statement → String
  | .atom .np => "p"
  | .atom .space => "q"
  | .neg p => "¬" ++ render p
  | .conj p q => "(" ++ render p ++ " ∧ " ++ render q ++ ")"
  | .disj p q => "(" ++ render p ++ " ∨ " ++ render q ++ ")"
  | .box p => "□" ++ render p
  | .dia p => "◇" ++ render p
  | .atW i p => "@" ++ label i ++ " " ++ render p

def branch (last : Bool) : List String → List String
  | [] => []
  | top :: rest =>
      ((if last then "└─ " else "├─ ") ++ top) ::
      rest.map (fun s => (if last then "   " else "│  ") ++ s)

def stepLabel {Γ : List Statement} {p : Statement} (_ : Tree Γ p) (rule : String) : String :=
  render p ++ "  [" ++ rule ++ "]"

def treeLines {Γ : List Statement} : {p : Statement} → Tree Γ p → List String
  | _,d@(.premise i _) => [stepLabel d s!"premisa {i}"]
  | _,d@(.pair l r) => stepLabel d "conjunción" :: (branch false (treeLines l) ++ branch true (treeLines r))
  | _,d@(.pushNeg t) => stepLabel d "introducir ¬ tras @" :: branch true (treeLines t)
  | _,d@(.pullNeg t) => stepLabel d "sacar ¬ de @" :: branch true (treeLines t)
  | _,d@(.possible t) => stepLabel d "posibilidad" :: branch true (treeLines t)
  | _,d@(.deliver t) => stepLabel d "recepción en 0" :: branch true (treeLines t)

def main : IO Unit := do
  for line in treeLines jointTree do IO.println line
  IO.println ""
  IO.println s!"Índices de las hojas {jointTree.sources}"
  IO.println s!"Recepciones en 0 por la conclusión del artículo  {articleTree.deliveries}"
  IO.println s!"Recepciones en 0 por la objeción                 {objectionTree.deliveries}"
