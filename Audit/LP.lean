/-!
Lógica objeto. El artículo no fija conectivos ni reglas. Usamos la matriz
trivaluada de LP de Priest. Cada valor tiene al menos un soporte. Los
juicios de satisfacción y consecuencia se hacen en la metateoría de Lean.
-/
namespace Audit.LP

inductive Value where
  | t     -- solo verdadero
  | f     -- solo falso
  | both  -- ambos
  deriving DecidableEq, Repr

namespace Value

def pos : Value → Bool
  | .t | .both => true
  | .f => false

def neg : Value → Bool
  | .f | .both => true
  | .t => false

def flip : Value → Value
  | .t => .f
  | .f => .t
  | .both => .both

def meet : Value → Value → Value
  | .f, _ | _, .f => .f
  | .t, .t => .t
  | _, _ => .both

def join : Value → Value → Value
  | .t, _ | _, .t => .t
  | .f, .f => .f
  | _, _ => .both

theorem supports (x : Value) : x.pos = true ∨ x.neg = true := by
  cases x <;> decide

theorem flip_supports (x : Value) :
    x.flip.pos = x.neg ∧ x.flip.neg = x.pos := by cases x <;> decide

theorem meet_supports (x y : Value) :
    (x.meet y).pos = (x.pos && y.pos) ∧ (x.meet y).neg = (x.neg || y.neg) := by
  cases x <;> cases y <;> decide

theorem join_supports (x y : Value) :
    (x.join y).pos = (x.pos || y.pos) ∧ (x.join y).neg = (x.neg && y.neg) := by
  cases x <;> cases y <;> decide

theorem double_flip (x : Value) : x.flip.flip = x := by cases x <;> rfl

end Value

inductive Formula (α : Type) where
  | atom (a : α)
  | neg (p : Formula α)
  | conj (p q : Formula α)
  | disj (p q : Formula α)
  deriving Repr

variable {α : Type}

abbrev Valuation (α : Type) := α → Value

def eval (v : Valuation α) : Formula α → Value
  | .atom a => v a
  | .neg p => (eval v p).flip
  | .conj p q => (eval v p).meet (eval v q)
  | .disj p q => (eval v p).join (eval v q)

def Holds (v : Valuation α) (p : Formula α) : Prop := (eval v p).pos = true

def Models (v : Valuation α) (Γ : List (Formula α)) : Prop :=
  ∀ p ∈ Γ, Holds v p

def Entails (Γ : List (Formula α)) (p : Formula α) : Prop :=
  ∀ v, Models v Γ → Holds v p

/-- Equivalencia en un contexto, por preservación de designación en ambos sentidos. -/
def Equivalent (Γ : List (Formula α)) (p q : Formula α) : Prop :=
  ∀ v, Models v Γ → (Holds v p ↔ Holds v q)

/-- Lectura material opcional de una implicación. No es el juicio de consecuencia. -/
def material (p q : Formula α) : Formula α := .disj (.neg p) q

def bicond (p q : Formula α) : Formula α := .conj (material p q) (material q p)

variable (v : Valuation α) (p q : Formula α)

@[simp] theorem models_nil : Models v [] := by
  intro r h
  cases h

@[simp] theorem models_cons (Γ : List (Formula α)) :
    Models v (p :: Γ) ↔ Holds v p ∧ Models v Γ := by
  constructor
  · exact fun h => ⟨h _ (.head _), fun r hr => h r (.tail _ hr)⟩
  · rintro ⟨hp, hΓ⟩ r hr
    cases hr with
    | head => exact hp
    | tail _ hr => exact hΓ _ hr

theorem holds_neg : Holds v (.neg p) ↔ (eval v p).neg = true := by
  unfold Holds
  rw [eval, (Value.flip_supports _).1]

@[simp] theorem holds_conj :
    Holds v (.conj p q) ↔ Holds v p ∧ Holds v q := by
  unfold Holds
  rw [eval, (Value.meet_supports _ _).1, Bool.and_eq_true]

@[simp] theorem holds_disj :
    Holds v (.disj p q) ↔ Holds v p ∨ Holds v q := by
  unfold Holds
  rw [eval, (Value.join_supports _ _).1, Bool.or_eq_true]

theorem holds_both :
    Holds v p ∧ Holds v (.neg p) ↔ eval v p = .both := by
  rw [holds_neg]
  unfold Holds
  cases eval v p <;> decide

theorem equivalent_iff (Γ : List (Formula α)) :
    Equivalent Γ p q ↔ Entails (p :: Γ) q ∧ Entails (q :: Γ) p := by
  constructor
  · intro h
    constructor
    · intro w hw
      obtain ⟨hp, hΓ⟩ := (models_cons ..).mp hw
      exact (h w hΓ).mp hp
    · intro w hw
      obtain ⟨hq, hΓ⟩ := (models_cons ..).mp hw
      exact (h w hΓ).mpr hq
  · rintro ⟨h, k⟩ w hw
    exact ⟨fun hp => h w ((models_cons ..).mpr ⟨hp, hw⟩),
      fun hq => k w ((models_cons ..).mpr ⟨hq, hw⟩)⟩

/-- Una inconsistencia no impide extraer cada uno de los dos conjuntandos. -/
theorem project_left : Entails [.conj p q] p := by
  intro w h
  exact ((holds_conj ..).mp (h _ (.head _))).1

/-- Una inferencia válida en LP vale también restringiendo a valores clásicos. -/
def classicalValue (b : Bool) : Value := if b then .t else .f

def classicalEval (w : α → Bool) : Formula α → Bool
  | .atom a => w a
  | .neg r => !(classicalEval w r)
  | .conj r s => classicalEval w r && classicalEval w s
  | .disj r s => classicalEval w r || classicalEval w s

theorem classical_embedding (w : α → Bool) :
    eval (classicalValue ∘ w) p = classicalValue (classicalEval w p) := by
  induction p with
  | atom => rfl
  | neg r ih => rw [eval, classicalEval, ih]; cases classicalEval w r <;> rfl
  | conj r s hr hs =>
    rw [eval, classicalEval, hr, hs]
    cases classicalEval w r <;> cases classicalEval w s <;> rfl
  | disj r s hr hs =>
    rw [eval, classicalEval, hr, hs]
    cases classicalEval w r <;> cases classicalEval w s <;> rfl

theorem classical_holds (w : α → Bool) :
    Holds (classicalValue ∘ w) p ↔ classicalEval w p = true := by
  unfold Holds
  rw [classical_embedding]
  cases classicalEval w p <;> decide

theorem entails_classically {Γ : List (Formula α)} {r : Formula α}
    (h : Entails Γ r) (w : α → Bool) (hw : ∀ s ∈ Γ, classicalEval w s = true) :
    classicalEval w r = true :=
  (classical_holds r w).mp (h _ fun s hs => (classical_holds s w).mpr (hw s hs))

/-- Testigo explícito de no explosión. El valor de un átomo no fija el del otro. -/
def inconsistent : Valuation Bool
  | true => .both
  | false => .f

theorem non_explosion :
    ¬ Entails [.atom true, .neg (.atom true)] (.atom false) := by
  intro h
  have m : Models inconsistent [.atom true, .neg (.atom true)] :=
    (models_cons ..).mpr ⟨rfl, (models_cons ..).mpr ⟨rfl, models_nil _⟩⟩
  exact Bool.false_ne_true (h inconsistent m)

/-- Con el condicional material de LP incluso el bicondicional puede fallar
como regla de transporte de la designación. -/
theorem material_detachment_fails :
    ¬ Entails [.atom true, bicond (.atom true) (.atom false)] (.atom false) := by
  intro h
  have m : Models inconsistent [.atom true, bicond (.atom true) (.atom false)] :=
    (models_cons ..).mpr ⟨rfl, (models_cons ..).mpr ⟨rfl, models_nil _⟩⟩
  exact Bool.false_ne_true (h inconsistent m)

end Audit.LP
