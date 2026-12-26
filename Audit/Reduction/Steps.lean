import Audit.Reduction.Calculi

/-!
Árboles de prueba tipados para la parte del cálculo que usa el artículo.
El tipo retiene los pasos, sus fórmulas y las posiciones de las premisas.
Cada árbol se traduce a los tableaux ya comprobados. No se requiere que
este fragmento por sí solo sea completo para todas las fórmulas modales.
-/
namespace Audit.Reduction.Inbox
open Modal Argument

variable {α W : Type} {M : Model W α}

/-- Para cualquier fórmula posible se puede presentar su informe en 0.
Esto es una condición semántica sobre un modelo, no un axioma de Lean. -/
def Delivery (M : Model W α) : Prop :=
  ∀ p, ValidIn M [.dia p] (.atW .ordinary p)

theorem delivery_iff (hu : Universal M.toFrame) (hd : Pool.Distinct M.toFrame) :
    Delivery M ↔ Reports.generated M := by
  constructor
  · intro h
    apply (Reports.generated_iff hu hd).mpr
    intro u a
    have move (p : Formula α) (hp : Holds M u p) : Holds M (M.name .ordinary) p :=
      h p u ((models_cons ..).mpr ⟨⟨u,hu _ _,hp⟩,models_nil _ _⟩)
    exact ⟨move (.atom a),move (.neg (.atom a))⟩
  · exact fun h p => Reports.possible_to_report p M h

/-- No hay regla de explosión ni regla para enviar un informe de 0 a B. -/
inductive Tree (Γ : List (Formula α)) : Formula α → Type where
  | premise (i : Nat) {p} (source : Γ[i]? = some p) : Tree Γ p
  | pair {p q} : Tree Γ p → Tree Γ q → Tree Γ (.conj p q)
  | pushNeg {i p} : Tree Γ (.neg (.atW i p)) → Tree Γ (.atW i (.neg p))
  | pullNeg {i p} : Tree Γ (.atW i (.neg p)) → Tree Γ (.neg (.atW i p))
  | possible {i p} : Tree Γ (.atW i p) → Tree Γ (.dia p)
  | deliver {p} : Tree Γ (.dia p) → Tree Γ (.atW .ordinary p)

namespace Tree

variable {Γ : List (Formula α)} {p : Formula α}

def deliveries : {q : Formula α} → Tree Γ q → Nat
  | _,.premise _ _ => 0
  | _,.pair left right => deliveries left + deliveries right
  | _,.pushNeg t | _,.pullNeg t | _,.possible t => deliveries t
  | _,.deliver t => deliveries t + 1

def sources : {q : Formula α} → Tree Γ q → List Nat
  | _,.premise i _ => [i]
  | _,.pair left right => sources left ++ sources right
  | _,.pushNeg t | _,.pullNeg t | _,.possible t | _,.deliver t => sources t

/-- Un árbol sin recepción es correcto en cualquier marco universal.
Solo para un árbol que entrega algún mensaje se usa Delivery. -/
theorem sound (d : Tree Γ p) (hu : Universal M.toFrame)
    (hr : 0 < d.deliveries → Delivery M) : ValidIn M Γ p := by
  intro w hm
  induction d with
  | premise i source => exact hm _ (List.mem_of_getElem? source)
  | pair l r il ir =>
    simp only [deliveries] at hr
    exact ⟨il (fun h => hr (by omega)),ir (fun h => hr (by omega))⟩
  | pushNeg t ih | pullNeg t ih => exact ih hr
  | possible t ih => exact name_to_dia (hu _ _) (ih hr)
  | deliver t ih =>
    have hd := hr (Nat.succ_pos _)
    exact hd _ w ((models_cons ..).mpr ⟨ih (fun _ => hd),models_nil _ _⟩)

theorem reports (d : Tree Γ p) : Reports.Derives Γ p := by
  apply (Reports.adequacy ..).mpr
  intro V N hn
  exact d.sound hn.1 (fun _ => (delivery_iff hn.1 hn.2.1).mpr hn)

theorem tableau {Δ : List Statement} {q : Statement} (d : Tree Δ q) : Derives Δ q := by
  apply (adequacy ..).mpr
  intro V N hn
  exact (Reports.adequacy ..).mp d.reports N hn.1

theorem from_mem (h : p ∈ Γ) : Nonempty (Tree Γ p) := by
  obtain ⟨i,hi⟩ := List.mem_iff_getElem?.mp h
  exact ⟨.premise i hi⟩

end Tree
end Audit.Reduction.Inbox
