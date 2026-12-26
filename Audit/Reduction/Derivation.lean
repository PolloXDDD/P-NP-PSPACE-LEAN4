import Audit.Reduction.Steps

/-!
Derivación explícita del artículo. p nombra P = NP, q nombra P = PSPACE.
La lista de premisas, en orden de índice desde cero, es @A q, @A p, ¬@B p.
Todas las hojas remiten por índice a esa lista.
-/
namespace Audit.Reduction.Inbox
open Modal Argument Article Results Machine

/-- Las dos igualdades se reciben por separado. -/
def sourceP : Tree premises (equality .A .np) := .premise 1 rfl
def sourceQ : Tree premises (equality .A .space) := .premise 0 rfl

def possibleP : Tree premises (.dia (.atom .np)) := .possible sourceP
def possibleQ : Tree premises (.dia (.atom .space)) := .possible sourceQ

def ordinaryP : Tree premises (equality .ordinary .np) := .deliver possibleP
def ordinaryQ : Tree premises (equality .ordinary .space) := .deliver possibleQ

def articleTree : Tree premises goal := .pair ordinaryP ordinaryQ

/-- Una objeción también es un informe. La regla se aplica a ¬p. -/
def sourceObjection : Tree premises (separation .B .np) := .premise 2 rfl
def signedAtB : Tree premises (.atW .B (.neg (.atom .np))) := .pushNeg sourceObjection
def possibleObjection : Tree premises (.dia (.neg (.atom .np))) := .possible signedAtB
def signedAtZero : Tree premises (.atW .ordinary (.neg (.atom .np))) := .deliver possibleObjection
def objectionTree : Tree premises (separation .ordinary .np) := .pullNeg signedAtZero

/-- Se pueden retener los dos signos en una misma conclusión. -/
def joint : Statement := .conj goal (separation .ordinary .np)
def jointTree : Tree premises joint := .pair articleTree objectionTree

theorem leaves :
    articleTree.sources = [1,0] ∧ objectionTree.sources = [2] ∧
    articleTree.deliveries = 2 ∧ objectionTree.deliveries = 1 ∧
    jointTree.sources = [1,0,2] ∧ jointTree.deliveries = 3 :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

/-- El árbol se verifica en el cálculo de informes incluso antes de
imponer el esquema de ausencia de barrera. -/
theorem explicit_derivation :
    Reports.Derives premises joint ∧ Derives premises goal ∧
      Derives premises (separation .ordinary .np) ∧ Derives premises joint :=
  ⟨jointTree.reports,articleTree.tableau,objectionTree.tableau,jointTree.tableau⟩

/-- Desactivar la recepción invalida cualquiera de las dos rutas.
El argumento cubre todos los árboles del fragmento, no solo los exhibidos. -/
theorem reception_required :
    (∀ d : Tree premises goal, 0 < d.deliveries) ∧
    (∀ d : Tree premises (separation .ordinary .np), 0 < d.deliveries) := by
  constructor
  · intro d
    apply Nat.lt_of_not_ge
    intro he
    have hg := d.sound (M := classicalCounter) triangle_universal
      (fun h => (Nat.not_lt_of_ge he h).elim) .ordinary (coexistence.1 _)
    exact hg.1
  · intro d
    apply Nat.lt_of_not_ge
    intro he
    exact d.sound (M := oneSided true) triangle_universal
      (fun h => (Nat.not_lt_of_ge he h).elim) .ordinary (oneSided_premises _ _)

/-- En este contramodelo las premisas y la conclusión conjunta tienen
apoyo. La igualdad en B y la objeción a q en 0 siguen sin apoyo. -/
theorem test_model :
    models exampleFrame ∧ Models exampleFrame .ordinary premises ∧
    Holds exampleFrame .ordinary joint ∧
    eval exampleFrame .ordinary (.atom .np) = .both ∧
    eval exampleFrame .ordinary (.atom .space) = .yes ∧
    eval exampleFrame .B (.atom .np) = .no ∧
    ¬ Holds exampleFrame .ordinary (equality .B .np) ∧
    ¬ Holds exampleFrame .ordinary (separation .ordinary .space) :=
  ⟨example_models,example_premises _,(adequacy ..).mp jointTree.tableau _
    example_models .ordinary (example_premises _),rfl,rfl,rfl,id,id⟩

/-- Incluso con la contradicción a la vista como premisa adicional,
ni siquiera el cálculo completo deriva la igualdad en B. -/
theorem no_explosion_after_delivery :
    ¬ Derives (joint :: premises) (equality .B .np) ∧
    ¬ Derives premises (equality .B .np) ∧
    ¬ Nonempty (Tree premises (equality .B .np)) := by
  have hc := test_model.2.2.1
  have hn : ¬ Derives premises (equality .B .np) :=
    fun h => (adequacy ..).mp h _ example_models .ordinary (example_premises _)
  exact ⟨fun h => (adequacy ..).mp h _ example_models .ordinary
    ((models_cons ..).mpr ⟨hc,example_premises _⟩),hn,fun ⟨d⟩ => hn d.tableau⟩

/-- Precio exacto de cada aplicación de la regla de recepción si se
exige que el destino exprese igualdad o separación de clases reales. -/
theorem delivery_price (c : Comparison) :
    (ValidIn concrete [.dia (.atom c)] (equality .ordinary c) ↔ comparisonAt empty c) ∧
    (ValidIn concrete [.dia (.neg (.atom c))] (separation .ordinary c) ↔ ¬ comparisonAt empty c) :=
  ⟨⟨fun h => h empty ((models_cons ..).mpr ⟨(OracleWorlds.two_possibilities c _).1,models_nil _ _⟩),
     fun h _ _ => h⟩,
    ⟨fun h => h empty ((models_cons ..).mpr ⟨(OracleWorlds.two_possibilities c _).2,models_nil _ _⟩),
     fun h _ _ => h⟩⟩

theorem no_concrete_delivery : ¬ Delivery concrete := by
  intro h
  have hp : P = NP := (delivery_price .np).1.mp (h (.atom .np))
  have hn : P ≠ NP := (delivery_price .np).2.mp
    (fun w hm => h (.neg (.atom .np)) w hm)
  exact hn hp

end Audit.Reduction.Inbox
