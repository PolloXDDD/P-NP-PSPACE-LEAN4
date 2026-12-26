import Audit.Machine

/-!
SAT y TQBF como lenguajes de palabras, con variables numeradas desde cero.
TQBF usa fórmulas cerradas en forma prenexa. Los tamaños de las variables
y del contexto se escriben en unario. Las codificaciones son prefijas.
-/
namespace Audit.QBF
open Machine

inductive Matrix where
  | var (index : Nat)
  | neg (p : Matrix)
  | conj (p q : Matrix)
  | disj (p q : Matrix)
  deriving DecidableEq, Repr

inductive Quant where
  | ex
  | all
  deriving DecidableEq, Repr

def wellScoped (n : Nat) : Matrix → Prop
  | .var i => i < n
  | .neg p => wellScoped n p
  | .conj p q | .disj p q => wellScoped n p ∧ wellScoped n q

/-- En las fórmulas bien formadas todos los índices están dentro de la asignación. -/
def eval (v : Word) : Matrix → Bool
  | .var i => v[i]?.getD false
  | .neg p => !(eval v p)
  | .conj p q => eval v p && eval v q
  | .disj p q => eval v p || eval v q

def quantified (m : Matrix) : List Quant → Word → Prop
  | [], v => eval v m = true
  | .ex :: qs, v => ∃ b, quantified m qs (v ++ [b])
  | .all :: qs, v => ∀ b, quantified m qs (v ++ [b])

def Satisfiable (n : Nat) (m : Matrix) : Prop :=
  ∃ v, v.length = n ∧ eval v m = true

def unary : Nat → Word → Word
  | 0, w => true :: w
  | n + 1, w => false :: unary n w

/-- 00 variable, 01 negación, 10 conjunción y 11 disyunción.
El último parámetro permite escribir antes de un sufijo cualquiera. -/
def write : Matrix → Word → Word
  | .var i, w => false :: false :: unary i w
  | .neg p, w => false :: true :: write p w
  | .conj p q, w => true :: false :: write p (write q w)
  | .disj p q, w => true :: true :: write p (write q w)

/-- 00 existencial, 01 universal, 1 fin de prefijo. -/
def put : List Quant → Word → Word
  | [], w => true :: w
  | .ex :: qs, w => false :: false :: put qs w
  | .all :: qs, w => false :: true :: put qs w

def encodeSAT (n : Nat) (m : Matrix) : Word := unary n (write m [])
def encodeQBF (qs : List Quant) (m : Matrix) : Word := put qs (write m [])

def SAT : Language := fun w =>
  ∃ n m, w = encodeSAT n m ∧ wellScoped n m ∧ Satisfiable n m

def TQBF : Language := fun w =>
  ∃ qs m, w = encodeQBF qs m ∧ wellScoped qs.length m ∧ quantified m qs []

/-- Función característica en la metateoría. Aquí no se atribuye ningún coste
ordinario a la decisión de TQBF. -/
noncomputable def A : Oracle := by
  classical
  exact fun w => decide (TQBF w)

theorem oracle_spec (w : Word) : A w = true ↔ TQBF w := by
  classical
  simp [A]

theorem nil_not_tqbf : ¬ TQBF [] := by
  rintro ⟨_ | ⟨q, qs⟩, m, h, _⟩
  · contradiction
  · cases q <;> contradiction

theorem oracle_language : language A = TQBF :=
  funext fun w => propext (oracle_spec w)

theorem unary_unique {n k : Nat} {u v : Word}
    (h : unary n u = unary k v) : n = k ∧ u = v := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [unary]
  | succ n ih =>
    cases k with
    | zero => simp [unary] at h
    | succ k =>
      obtain ⟨rfl, rfl⟩ := ih (List.cons.inj h).2
      exact ⟨rfl, rfl⟩

theorem write_unique {p f : Matrix} {u v : Word}
    (h : write p u = write f v) : p = f ∧ u = v := by
  induction p generalizing f u v with
  | var i =>
    cases f <;> simp [write] at h
    obtain ⟨rfl, rfl⟩ := unary_unique h
    exact ⟨rfl, rfl⟩
  | neg p ih =>
    cases f <;> simp [write] at h
    obtain ⟨rfl, rfl⟩ := ih h
    exact ⟨rfl, rfl⟩
  | conj p q hp hq | disj p q hp hq =>
    cases f <;> simp [write] at h
    obtain ⟨rfl, h'⟩ := hp h
    obtain ⟨rfl, rfl⟩ := hq h'
    exact ⟨rfl, rfl⟩

theorem put_unique {qs rs : List Quant} {u v : Word}
    (h : put qs u = put rs v) : qs = rs ∧ u = v := by
  induction qs generalizing rs with
  | nil =>
    cases rs with
    | nil => exact ⟨rfl, (List.cons.inj h).2⟩
    | cons r rs => cases r <;> simp [put] at h
  | cons q qs ih =>
    cases rs with
    | nil => cases q <;> simp [put] at h
    | cons r rs =>
      cases q <;> cases r <;> simp [put] at h
      all_goals
        obtain ⟨rfl, rfl⟩ := ih h
        exact ⟨rfl, rfl⟩

theorem sat_spec (n : Nat) (m : Matrix) :
    SAT (encodeSAT n m) ↔ wellScoped n m ∧ Satisfiable n m := by
  constructor
  · rintro ⟨k, p, h, hp⟩
    obtain ⟨rfl, hw⟩ := unary_unique h
    obtain ⟨rfl, _⟩ := write_unique hw
    exact hp
  · exact fun h => ⟨n, m, rfl, h⟩

theorem tqbf_spec (qs : List Quant) (m : Matrix) :
    TQBF (encodeQBF qs m) ↔ wellScoped qs.length m ∧ quantified m qs [] := by
  constructor
  · rintro ⟨rs, p, h, hp⟩
    obtain ⟨rfl, hw⟩ := put_unique h
    obtain ⟨rfl, _⟩ := write_unique hw
    exact hp
  · exact fun h => ⟨qs, m, rfl, h⟩

theorem exists_prefix (n : Nat) (m : Matrix) (v : Word) :
    quantified m (List.replicate n .ex) v ↔
    ∃ u : Word, u.length = n ∧ eval (v ++ u) m = true := by
  induction n generalizing v with
  | zero => simp [quantified]
  | succ n ih =>
    rw [List.replicate_succ, quantified]
    constructor
    · rintro ⟨b, hb⟩
      obtain ⟨u, hu, hm⟩ := (ih _).mp hb
      exact ⟨b :: u, by simp [hu], by simpa using hm⟩
    · rintro ⟨_ | ⟨b, u⟩, hu, hm⟩
      · contradiction
      · exact ⟨b, (ih _).mpr ⟨u, Nat.succ.inj hu, by simpa using hm⟩⟩

theorem existential_closure (n : Nat) (m : Matrix) :
    quantified m (List.replicate n .ex) [] ↔ Satisfiable n m := by
  simp [exists_prefix, Satisfiable]

/-- Cambio sintáctico de prefijo. Se duplica cada cero inicial y se copia
el resto sin examinar la matriz. Está definido en todas las palabras. -/
def expand : Word → Word
  | [] => []
  | true :: w => true :: w
  | false :: w => false :: false :: expand w

theorem expand_unary (n : Nat) (w : Word) :
    expand (unary n w) = put (List.replicate n .ex) w := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [unary, expand, List.replicate_succ, put, ih]

theorem expand_length (w : Word) : (expand w).length ≤ 2 * w.length := by
  induction w with
  | nil => exact Nat.le_refl _
  | cons b w ih => cases b <;> simp [expand] <;> omega

/-- Si la imagen es un prefijo válido, el original declara exactamente el
número de variables correspondiente y todos los cuantificadores son ∃. -/
theorem expand_reflects {w u : Word} {qs : List Quant}
    (h : expand w = put qs u) :
    ∃ n, qs = List.replicate n .ex ∧ w = unary n u := by
  induction w generalizing qs with
  | nil =>
    cases qs with
    | nil => contradiction
    | cons q qs => cases q <;> contradiction
  | cons b w ih =>
    cases qs with
    | nil =>
      cases b <;> simp [expand, put] at h
      exact ⟨0, rfl, congrArg (List.cons true) h⟩
    | cons q qs =>
      cases b <;> cases q <;> simp [expand, put] at h
      obtain ⟨n, rfl, rfl⟩ := ih h
      exact ⟨n + 1, (List.replicate_succ ..).symm, rfl⟩

theorem sat_iff_tqbf (w : Word) : SAT w ↔ TQBF (expand w) := by
  constructor
  · rintro ⟨n, m, rfl, hs, he⟩
    refine ⟨List.replicate n .ex, m, expand_unary _ _, ?_, (existential_closure ..).mpr he⟩
    simpa only [List.length_replicate] using hs
  · rintro ⟨qs, m, h, hs, he⟩
    obtain ⟨n, rfl, rfl⟩ := expand_reflects h
    exact ⟨n, m, rfl, by simpa only [List.length_replicate] using hs,
      (existential_closure ..).mp he⟩

end Audit.QBF
