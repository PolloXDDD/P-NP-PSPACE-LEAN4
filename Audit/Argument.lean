import Audit.Modal.Laws

/-!
Reconstrucción del argumento en el lenguaje modal. El índice de un oráculo es
un nombre de mundo, conservado por el operador de satisfacción @. El átomo
solo identifica las clases que se comparan.
-/
namespace Audit.Argument
open Modal

inductive Comparison where
  | np
  | space
  deriving DecidableEq, Repr

abbrev Statement := Formula Comparison

def equality (i : World) (c : Comparison) : Statement := .atW i (.atom c)
def separation (i : World) (c : Comparison) : Statement := .neg (equality i c)

def barrier : List Statement := [equality .A .np, separation .B .np]
def premises : List Statement := equality .A .space :: barrier
def goal : Statement := .conj (equality .ordinary .np) (equality .ordinary .space)

def transfer (i : World) (c : Comparison) : Prop :=
  Equivalent premises (equality i c) (equality .ordinary c)

def possible (c : Comparison) : Statement := .atW .ordinary (.dia (.atom c))
def possibleNeg (c : Comparison) : Statement := .atW .ordinary (.dia (.neg (.atom c)))

/-- Tres mundos distintos y acceso universal. Es un marco de equivalencia. -/
def triangle : Frame World := ⟨fun _ _ => True,id⟩

theorem triangle_universal : Universal triangle := fun _ _ => trivial
theorem three_distinct : triangle.name .ordinary ≠ triangle.name .A ∧
    triangle.name .ordinary ≠ triangle.name .B ∧ triangle.name .A ≠ triangle.name .B :=
  ⟨by decide,by decide,by decide⟩

def valuation (g : Comparison → Value) (a : Value) : Valuation World Comparison
  | .ordinary, c => g c
  | .A, _ => a
  | .B, _ => .no

def exampleModel (g : Comparison → Value) (a : Value) : Model World Comparison :=
  ⟨triangle, valuation g a⟩

theorem choose_A : Entails barrier (equality .A .np) := fun _ _ h => h _ (.head _)
theorem choose_B : Entails barrier (separation .B .np) := fun _ _ h => h _ (.tail _ (.head _))

theorem choose_equality (c : Comparison) : Entails premises (equality .A c) := by
  cases c with
  | np => exact fun _ _ h => h _ (.tail _ (.head _))
  | space => exact fun _ _ h => h _ (.head _)

theorem free_ground (g : Comparison → Value) (a : Value) (ha : a.pos) (w : World) :
    Models (exampleModel g a) w premises :=
  (models_cons ..).mpr ⟨ha,(models_cons ..).mpr ⟨ha,(models_cons ..).mpr
    ⟨trivial,models_nil _ _⟩⟩⟩

def classicalCounter : Model World Comparison := exampleModel (fun _ => .no) .yes

theorem counter_bivalent : Bivalent classicalCounter := by
  intro w c
  cases w <;> simp [classicalCounter,exampleModel,valuation,Value.yes,Value.no]

theorem coexistence :
    (∀ w, Models classicalCounter w premises) ∧
    ∀ w (p : Statement), ¬ (Holds classicalCounter w p ∧ Holds classicalCounter w (.neg p)) :=
  ⟨free_ground _ _ trivial,no_glut counter_bivalent⟩

/-- Incluye la lectura modal más favorable, en la que se puede llegar a A y B. -/
theorem possibilities {W : Type} (M : Model W Comparison) (w : W)
    (hA : M.rel (M.name .ordinary) (M.name .A)) (hB : M.rel (M.name .ordinary) (M.name .B))
    (h : Models M w premises) :
    Holds M w (possible .np) ∧ Holds M w (possibleNeg .np) ∧ Holds M w (possible .space) := by
  have lift (i : World) (p : Statement) (hi : M.rel (M.name .ordinary) (M.name i))
      (hp : Holds M (M.name i) p) : Holds M w (.atW .ordinary (.dia p)) :=
    (holds_at ..).mpr ((holds_dia ..).mpr ⟨_,hi,hp⟩)
  exact ⟨lift .A _ hA (choose_equality .np M w h),
    lift .B _ hB (h _ (.tail _ (.tail _ (.head _)))),lift .A _ hA (choose_equality .space M w h)⟩

theorem first_step_fails : ¬ Entails barrier (equality .ordinary .np) :=
  fun h => h classicalCounter .ordinary ((models_cons ..).mp (coexistence.1 _)).2

theorem conclusion_fails (c : Comparison) : ¬ Entails premises (equality .ordinary c) :=
  fun h => h classicalCounter .ordinary (coexistence.1 _)

theorem joint_conclusion_fails : ¬ Entails premises goal :=
  fun h => conclusion_fails .np (fun M w hm => (holds_conj ..).mp (h M w hm) |>.1)

theorem equivalence_fails (c : Comparison) : ¬ transfer .A c :=
  fun h => conclusion_fails c (fun M w hm =>
    h.1 M w ((models_cons ..).mpr ⟨choose_equality c M w hm,hm⟩))

theorem material_equivalence_fails (c : Comparison) :
    ¬ Entails premises (bicond (equality .A c) (equality .ordinary c)) := by
  intro h
  have k := ((holds_conj ..).mp (h classicalCounter .ordinary (coexistence.1 _))).1
  exact ((holds_disj ..).mp k).elim id id

theorem even_with_contradiction (c : Comparison) :
    ¬ Entails (separation .A c :: premises) (equality .ordinary c) :=
  fun h => h (exampleModel (fun _ => .no) .both) .ordinary
    ((models_cons ..).mpr ⟨trivial,free_ground _ _ trivial _⟩)

theorem no_negative_transfer (c : Comparison) : ¬ Entails premises (separation .ordinary c) :=
  fun h => h (exampleModel (fun _ => .yes) .yes) .ordinary (free_ground _ _ trivial _)

/-- Ni la posibilidad necesaria de los dos signos, ni una contradicción
posible, ni exigir las premisas en cada punto, fuerzan la igualdad actual. -/
def strengthened (c : Comparison) : List Statement :=
  .box (.dia (.atom c)) :: .box (.dia (.neg (.atom c))) ::
    .dia (.conj (.atom c) (.neg (.atom c))) :: premises

theorem strong_counter (c : Comparison) :
    ∃ M : Model World Comparison, Universal M.toFrame ∧ M.name = id ∧
      (∀ w, Models M w (strengthened c)) ∧ ∀ w, ¬ Holds M w (equality .ordinary c) := by
  let N := exampleModel (fun _ => .no) .both
  refine ⟨N,triangle_universal,rfl,?_,fun _ h => h⟩
  intro w
  apply (models_cons ..).mpr
  refine ⟨(holds_box ..).mpr (fun _ _ => (holds_dia ..).mpr ⟨.A,trivial,trivial⟩),?_⟩
  apply (models_cons ..).mpr
  refine ⟨(holds_box ..).mpr (fun _ _ => (holds_dia ..).mpr ⟨.B,trivial,trivial⟩),?_⟩
  exact (models_cons ..).mpr ⟨(holds_dia ..).mpr
    ⟨.A,trivial,(holds_conj ..).mpr ⟨trivial,trivial⟩⟩,free_ground _ _ trivial _⟩

theorem strong_failure (c : Comparison) : ¬ Entails (strengthened c) (equality .ordinary c) := by
  obtain ⟨M,_,_,hm,hn⟩ := strong_counter c
  exact fun h => hn .ordinary (h M .ordinary (hm _))

end Audit.Argument
