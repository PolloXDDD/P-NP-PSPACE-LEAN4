import Audit.Reduction.Derivation

/-!
Minimalidad respecto de las premisas del artículo. Se admiten cualquier
sublista, permutaciones y repeticiones. La necesidad de las fuentes se
prueba para el cálculo completo, no por inspección de un árbol particular.
-/
namespace Audit.Reduction.Inbox
open Modal Argument

def omitPositive (c : Comparison) : Model World Comparison :=
  Global.constant (fun d => if d = c then .no else .both)

theorem constant_models {v : Comparison → Value} (ht : ∀ a, (v a).pos ∨ (v a).neg) :
    models (Global.constant v) := by
  have h := Global.constant_models v
  refine ⟨((Barrier.both_directions h.1 h.2.1).mp h.2.2).2,?_⟩
  apply (common_sign h.1).mpr
  intro a
  rcases ht a with hp|hn
  · exact Or.inr (fun _ => hp)
  · exact Or.inl (fun _ => hn)

theorem omit_models (c : Comparison) : models (omitPositive c) := by
  apply constant_models
  intro a
  right
  split <;> trivial

variable {Γ : List Statement}

theorem needs_positive (h : Γ ⊆ premises) (c : Comparison)
    (d : Derives Γ (equality .ordinary c)) : equality .A c ∈ Γ := by
  apply Classical.byContradiction
  intro hn
  have hm : Models (omitPositive c) .ordinary Γ := by
    intro q hq
    have hp := h hq
    simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl|rfl|rfl
    · cases c
      · exact trivial
      · exact (hn hq).elim
    · cases c
      · exact (hn hq).elim
      · exact trivial
    · cases c <;> exact trivial
  have he := (adequacy ..).mp d _ (omit_models c) .ordinary hm
  cases c <;> exact he

theorem needs_negative (h : Γ ⊆ premises)
    (d : Derives Γ (separation .ordinary .np)) : separation .B .np ∈ Γ := by
  apply Classical.byContradiction
  intro hn
  let v := fun _ : Comparison => Value.yes
  have hm : Models (Global.constant v) .ordinary Γ := by
    intro q hq
    have hp := h hq
    simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl|rfl|rfl
    · exact trivial
    · exact trivial
    · exact (hn hq).elim
  exact (adequacy ..).mp d _ (constant_models (v := v) (fun _ => Or.inl trivial)) .ordinary hm

theorem deliver_positive {c : Comparison} (h : equality .A c ∈ Γ) :
    Nonempty (Tree Γ (equality .ordinary c)) := by
  obtain ⟨t⟩ := Tree.from_mem h
  exact ⟨.deliver (.possible t)⟩

theorem deliver_negative (h : separation .B .np ∈ Γ) :
    Nonempty (Tree Γ (separation .ordinary .np)) := by
  obtain ⟨t⟩ := Tree.from_mem h
  exact ⟨.pullNeg (.deliver (.possible (.pushNeg t)))⟩

theorem exact_positive (h : Γ ⊆ premises) (c : Comparison) :
    Derives Γ (equality .ordinary c) ↔ equality .A c ∈ Γ :=
  ⟨needs_positive h c,fun hx => let ⟨d⟩ := deliver_positive hx; d.tableau⟩

theorem exact_negative (h : Γ ⊆ premises) :
    Derives Γ (separation .ordinary .np) ↔ separation .B .np ∈ Γ :=
  ⟨needs_negative h,fun hx => let ⟨d⟩ := deliver_negative hx; d.tableau⟩

theorem and_iff (Γ : List Statement) (p q : Statement) :
    Derives Γ (.conj p q) ↔ Derives Γ p ∧ Derives Γ q := by
  rw [calculus_eq]
  exact ⟨fun h => ⟨fun N hn w hm => (h N hn w hm).1,fun N hn w hm => (h N hn w hm).2⟩,
    fun h => fun N hn w hm => ⟨h.1 N hn w hm,h.2 N hn w hm⟩⟩

theorem exact_goal (h : Γ ⊆ premises) :
    Derives Γ goal ↔ equality .A .np ∈ Γ ∧ equality .A .space ∈ Γ := by
  rw [goal,and_iff,exact_positive h,exact_positive h]

theorem exact_joint (h : Γ ⊆ premises) : Derives Γ joint ↔ premises ⊆ Γ := by
  rw [joint,and_iff,exact_goal h,exact_negative h]
  constructor
  · rintro ⟨⟨hp,hq⟩,hn⟩ x hx
    simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at hx
    rcases hx with rfl|rfl|rfl <;> assumption
  · intro g
    exact ⟨⟨g (.tail _ (.head _)),g (.head _)⟩,g (.tail _ (.tail _ (.head _)))⟩

/-- Cada premisa del artículo se reconoce por su literal al proyectar
los nombres y las modalidades. Una conjunción conserva el orden. -/
def inputs : Statement → List Nat
  | .atom .space => [0]
  | .atom .np => [1]
  | .neg (.atom .np) => [2]
  | .conj p q => inputs p ++ inputs q
  | _ => []

/-- Ningún paso salvo la recepción puede aumentar el número de
apariciones de @0. Una recepción añade exactamente una. -/
def cost : Statement → Nat
  | .atom _ => 0
  | .neg p | .box p | .dia p => cost p
  | .conj p q | .disj p q => cost p + cost q
  | .atW i p => cost p + if i = .ordinary then 1 else 0

theorem premise_cost {i : Nat} {p : Statement} (h : premises[i]? = some p) :
    [i] = inputs (Global.project p) ∧ cost p = 0 := by
  have hi : i < 3 := List.getElem?_eq_some_iff.mp h |>.choose
  match i with
  | 0 | 1 | 2 =>
    have hp := Option.some.inj h
    subst p
    exact ⟨rfl,rfl⟩
  | _ + 3 => omega

/-- La cota vale para todos los árboles del fragmento. Posibilidad
puede volver a ocultar un @0, por lo que se prueba una desigualdad. -/
theorem provenance {p : Statement} (d : Tree premises p) :
    d.sources = inputs (Global.project p) ∧ cost p ≤ d.deliveries := by
  induction d with
  | premise i h =>
    exact ⟨(premise_cost h).1,Nat.le_of_eq (premise_cost h).2⟩
  | pair l r il ir =>
    exact ⟨by simp only [Tree.sources,il.1,ir.1,Global.project,inputs],Nat.add_le_add il.2 ir.2⟩
  | pushNeg t ih | pullNeg t ih => exact ih
  | possible t ih => exact ⟨ih.1,Nat.le_trans (Nat.le_add_right _ _) ih.2⟩
  | deliver t ih => exact ⟨ih.1,Nat.add_le_add_right ih.2 1⟩

/-- Se alcanza el mínimo de recepciones y las hojas están forzadas. -/
theorem optimal :
    (∀ d : Tree premises goal,
      d.sources = [1,0] ∧ articleTree.deliveries ≤ d.deliveries) ∧
    (∀ d : Tree premises (separation .ordinary .np),
      d.sources = [2] ∧ objectionTree.deliveries ≤ d.deliveries) ∧
    (∀ d : Tree premises joint,
      d.sources = [1,0,2] ∧ jointTree.deliveries ≤ d.deliveries) :=
  ⟨fun d => provenance d,fun d => provenance d,fun d => provenance d⟩

end Audit.Reduction.Inbox
