import Audit.Modal

/-!
Eliminación sintáctica de modalidades sobre un diagrama de sucesores finitos.
Cada literal especifica el punto, el átomo y el soporte que se exige.
Los dos signos de un mismo átomo se tratan como datos independientes.
-/
namespace Audit.Modal

structure Diagram (W : Type) where
  next : W → List W
  name : World → W

variable {α W L : Type}

def Diagram.frame (D : Diagram W) : Frame W :=
  ⟨fun w u => u ∈ D.next w,D.name⟩

inductive Normal (L : Type) where
  | top
  | bot
  | lit (l : L)
  | both (p q : Normal L)
  | either (p q : Normal L)

def Normal.read (v : L → Prop) : Normal L → Prop
  | .top => True
  | .bot => False
  | .lit l => v l
  | .both p q => p.read v ∧ q.read v
  | .either p q => p.read v ∨ q.read v

def Normal.every (f : W → Normal L) : List W → Normal L
  | [] => .top
  | x :: xs => .both (f x) (every f xs)

def Normal.any (f : W → Normal L) : List W → Normal L
  | [] => .bot
  | x :: xs => .either (f x) (any f xs)

theorem Normal.every_spec (v : L → Prop) (f : W → Normal L) (xs : List W) :
    (every f xs).read v ↔ ∀ x ∈ xs, (f x).read v := by
  induction xs with
  | nil => simp [every,read]
  | cons x xs ih => simp [every,read,ih]

theorem Normal.any_spec (v : L → Prop) (f : W → Normal L) (xs : List W) :
    (any f xs).read v ↔ ∃ x ∈ xs, (f x).read v := by
  induction xs with
  | nil => simp [any,read]
  | cons x xs ih =>
    simp only [any,read,ih,List.mem_cons]
    constructor
    · rintro (h | ⟨u,hu,h⟩)
      · exact ⟨x,Or.inl rfl,h⟩
      · exact ⟨u,Or.inr hu,h⟩
    · rintro ⟨u,(rfl | hu),h⟩
      · exact Or.inl h
      · exact Or.inr ⟨u,hu,h⟩

structure Literal (W α : Type) where
  point : W
  atom : α
  sign : Bool

def support (b : Bool) (x : Value) : Prop := if b then x.pos else x.neg

def readLiteral (v : Valuation W α) (l : Literal W α) : Prop :=
  support l.sign (v l.point l.atom)

def normalize (D : Diagram W) : Formula α → W → Bool → Normal (Literal W α)
  | .atom a, w, b => .lit ⟨w,a,b⟩
  | .neg p, w, b => normalize D p w (!b)
  | .conj p q, w, true => .both (normalize D p w true) (normalize D q w true)
  | .conj p q, w, false => .either (normalize D p w false) (normalize D q w false)
  | .disj p q, w, true => .either (normalize D p w true) (normalize D q w true)
  | .disj p q, w, false => .both (normalize D p w false) (normalize D q w false)
  | .box p, w, true => .every (fun u => normalize D p u true) (D.next w)
  | .box p, w, false => .any (fun u => normalize D p u false) (D.next w)
  | .dia p, w, true => .any (fun u => normalize D p u true) (D.next w)
  | .dia p, w, false => .every (fun u => normalize D p u false) (D.next w)
  | .atW i p, _, b => normalize D p (D.name i) b

theorem normalize_correct (D : Diagram W) (v : Valuation W α) (p : Formula α) (w : W) (b : Bool) :
    (normalize D p w b).read (readLiteral v) ↔ support b (eval ⟨D.frame,v⟩ w p) := by
  induction p generalizing w b with
  | atom => rfl
  | neg p ih => cases b <;> exact ih _ _
  | atW _ p ih => exact ih _ _
  | conj p q ih ik | disj p q ih ik =>
    cases b <;> simp only [normalize,Normal.read,ih,ik] <;> rfl
  | box p ih | dia p ih =>
    cases b <;> simp only [normalize,Normal.every_spec,Normal.any_spec,ih] <;> rfl

theorem normalize_positive (D : Diagram W) (v : Valuation W α) (p : Formula α) (w : W) :
    (normalize D p w true).read (readLiteral v) ↔ Holds ⟨D.frame,v⟩ w p :=
  normalize_correct D v p w true

/-- Se puede recuperar cualquier asignación de signos mediante dos soportes. -/
theorem read_surjective (r : Literal W α → Prop) : ∃ v, readLiteral v = r := by
  refine ⟨fun w a => ⟨r ⟨w,a,true⟩,r ⟨w,a,false⟩⟩,?_⟩
  funext l
  rcases l with ⟨_,_,b⟩
  cases b <;> rfl

end Audit.Modal
