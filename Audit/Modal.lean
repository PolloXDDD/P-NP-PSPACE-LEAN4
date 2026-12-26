/-!
Lógica objeto modal paraconsistente con semántica bilateral de Kripke.
Se usan los cuatro estados de información de Belnap y Dunn. El artículo
no elige una matriz ni axiomas modales. La interpretación de los nombres
es parte del marco. La negación de la lógica objeto permuta los soportes.
-/
namespace Audit.Modal

inductive World where
  | ordinary
  | A
  | B
  deriving DecidableEq, Repr

/-- Los soportes de afirmación y de refutación son independientes. -/
structure Value where
  pos : Prop
  neg : Prop

namespace Value

def yes : Value := ⟨True, False⟩
def no : Value := ⟨False, True⟩
def both : Value := ⟨True, True⟩
def neither : Value := ⟨False, False⟩
def classical (P : Prop) : Value := ⟨P, ¬ P⟩

def flip (x : Value) : Value := ⟨x.neg, x.pos⟩
def meet (x y : Value) : Value := ⟨x.pos ∧ y.pos, x.neg ∨ y.neg⟩
def join (x y : Value) : Value := ⟨x.pos ∨ y.pos, x.neg ∧ y.neg⟩

theorem ext {x y : Value} (hp : x.pos ↔ y.pos) (hn : x.neg ↔ y.neg) : x = y := by
  cases x
  cases y
  exact Value.mk.injEq _ _ _ _ |>.mpr ⟨propext hp,propext hn⟩

theorem double_flip (x : Value) : x.flip.flip = x := rfl

theorem both_iff (x : Value) : x = both ↔ x.pos ∧ x.neg :=
  ⟨fun h => h.symm ▸ (show both.pos ∧ both.neg from ⟨trivial,trivial⟩),
    fun h => ext (iff_true_intro h.1) (iff_true_intro h.2)⟩

theorem neither_iff (x : Value) : x = neither ↔ ¬ x.pos ∧ ¬ x.neg :=
  ⟨fun h => h.symm ▸ (show ¬ neither.pos ∧ ¬ neither.neg from ⟨id,id⟩),
    fun h => ext (iff_false_intro h.1) (iff_false_intro h.2)⟩

end Value

inductive Formula (α : Type) where
  | atom (a : α)
  | neg (p : Formula α)
  | conj (p q : Formula α)
  | disj (p q : Formula α)
  | box (p : Formula α)
  | dia (p : Formula α)
  | atW (i : World) (p : Formula α)
  deriving Repr

structure Frame (W : Type) where
  rel : W → W → Prop
  name : World → W

abbrev Valuation (W α : Type) := W → α → Value

structure Model (W α : Type) extends Frame W where
  val : Valuation W α

variable {α β W : Type}

def eval (M : Model W α) (w : W) : Formula α → Value
  | .atom a => M.val w a
  | .neg p => (eval M w p).flip
  | .conj p q => (eval M w p).meet (eval M w q)
  | .disj p q => (eval M w p).join (eval M w q)
  | .box p => ⟨∀ u, M.rel w u → (eval M u p).pos, ∃ u, M.rel w u ∧ (eval M u p).neg⟩
  | .dia p => ⟨∃ u, M.rel w u ∧ (eval M u p).pos, ∀ u, M.rel w u → (eval M u p).neg⟩
  | .atW i p => eval M (M.name i) p

def Holds (M : Model W α) (w : W) (p : Formula α) : Prop := (eval M w p).pos
def Against (M : Model W α) (w : W) (p : Formula α) : Prop := (eval M w p).neg
def Models (M : Model W α) (w : W) (Γ : List (Formula α)) : Prop := ∀ p ∈ Γ, Holds M w p

abbrev Relation (α : Type) := List (Formula α) → Formula α → Prop

/-- Consecuencia local en un modelo concreto. -/
def ValidIn (M : Model W α) : Relation α :=
  fun Γ p => ∀ w, Models M w Γ → Holds M w p

/-- Consecuencia local en todos los marcos, con todos los nombres y valuaciones. -/
def Entails : Relation α := fun Γ p => ∀ {U : Type} (M : Model U α), ValidIn M Γ p

def Equivalent (Γ : List (Formula α)) (p q : Formula α) : Prop :=
  Entails (p :: Γ) q ∧ Entails (q :: Γ) p

def material (p q : Formula α) : Formula α := .disj (.neg p) q
def bicond (p q : Formula α) : Formula α := .conj (material p q) (material q p)

variable (M : Model W α) (w : W) (p q : Formula α)

@[simp] theorem models_nil : Models M w [] := fun _ h => by cases h

@[simp] theorem models_cons (Γ : List (Formula α)) :
    Models M w (p :: Γ) ↔ Holds M w p ∧ Models M w Γ := by
  constructor
  · exact fun h => ⟨h _ (.head _), fun r hr => h r (.tail _ hr)⟩
  · rintro ⟨hp,hΓ⟩ r hr
    cases hr with
    | head => exact hp
    | tail _ hr => exact hΓ _ hr

@[simp] theorem holds_neg : Holds M w (.neg p) ↔ Against M w p := Iff.rfl
@[simp] theorem holds_conj : Holds M w (.conj p q) ↔ Holds M w p ∧ Holds M w q := Iff.rfl
@[simp] theorem holds_disj : Holds M w (.disj p q) ↔ Holds M w p ∨ Holds M w q := Iff.rfl
@[simp] theorem holds_at (i : World) : Holds M w (.atW i p) ↔ Holds M (M.name i) p := Iff.rfl
@[simp] theorem holds_box : Holds M w (.box p) ↔ ∀ u, M.rel w u → Holds M u p := Iff.rfl
@[simp] theorem holds_dia : Holds M w (.dia p) ↔ ∃ u, M.rel w u ∧ Holds M u p := Iff.rfl

theorem holds_both : Holds M w p ∧ Holds M w (.neg p) ↔ eval M w p = .both :=
  (Value.both_iff _).symm

theorem box_duality : eval M w (.neg (.box p)) = eval M w (.dia (.neg p)) := rfl
theorem dia_duality : eval M w (.neg (.dia p)) = eval M w (.box (.neg p)) := rfl

/-- Sustitución uniforme de fórmulas por átomos. Los nombres quedan fijos. -/
def Formula.subst (σ : α → Formula β) : Formula α → Formula β
  | .atom a => σ a
  | .neg a => .neg (a.subst σ)
  | .conj a b => .conj (a.subst σ) (b.subst σ)
  | .disj a b => .disj (a.subst σ) (b.subst σ)
  | .box a => .box (a.subst σ)
  | .dia a => .dia (a.subst σ)
  | .atW i a => .atW i (a.subst σ)

def revalue (N : Model W β) (σ : α → Formula β) : Model W α :=
  ⟨N.toFrame, fun u a => eval N u (σ a)⟩

theorem eval_subst (N : Model W β) (σ : α → Formula β) :
    eval N w (p.subst σ) = eval (revalue N σ) w p := by
  induction p generalizing w with
  | atom => rfl
  | neg p ih | atW _ p ih | box p ih | dia p ih =>
    simp only [Formula.subst,eval,ih,revalue]
  | conj p q ih ik | disj p q ih ik => simp only [Formula.subst,eval,ih,ik]

theorem models_subst (N : Model W β) (σ : α → Formula β) (Γ : List (Formula α)) :
    Models N w (Γ.map (Formula.subst σ)) ↔ Models (revalue N σ) w Γ := by
  simp only [Models,List.forall_mem_map,Holds,eval_subst]

end Audit.Modal
