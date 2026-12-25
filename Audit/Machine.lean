/-!
Máquinas de control finito con dos pilas binarias. La entrada se entrega en
la pila x, que también sirve de cinta de consulta y de salida de transductores.
El programa es una lista finita, no una función arbitraria de la entrada.
-/
namespace Audit.Machine

abbrev Word := List Bool
abbrev Language := Word → Prop
abbrev Oracle := Word → Bool
abbrev Class := Language → Prop
abbrev Path := Nat → Bool

def empty : Oracle := fun _ => false
def zeros : Path := fun _ => false

def language (O : Oracle) : Language := fun x => O x = true

/-- Cada instrucción tarda un paso. Los saltos son índices desde cero.
`pop` distingue pila vacía, bit 0 y bit 1. `reply` consulta y termina.
`coin` usa el bit de la rama en ese paso, siempre cero en modo determinista. -/
inductive Instr where
  | jump (k : Nat)
  | pushX (b : Bool) (k : Nat)
  | pushY (b : Bool) (k : Nat)
  | popX (onNil onZero onOne : Nat)
  | popY (onNil onZero onOne : Nat)
  | ask (no yes : Nat)
  | coin (onZero onOne : Nat)
  | halt (answer : Bool)
  | reply
  deriving DecidableEq, Repr

abbrev Program := List Instr

structure Config where
  pc : Nat
  x : Word
  y : Word
  out : Option Bool := none
  deriving DecidableEq, Repr

def start (x : Word) : Config := ⟨0, x, [], none⟩

def space (c : Config) : Nat := c.x.length + c.y.length

/-- Un salto inválido se queda en un bucle. -/
def fetch (M : Program) (pc : Nat) : Instr := M[pc]?.getD (.jump pc)

def execute (O : Oracle) (b : Bool) (c : Config) : Instr → Config
  | .jump k => {c with pc := k}
  | .pushX d k => {c with pc := k, x := d :: c.x}
  | .pushY d k => {c with pc := k, y := d :: c.y}
  | .popX k j l =>
    match c.x with
    | [] => {c with pc := k}
    | d :: w => {c with pc := if d then l else j, x := w}
  | .popY k j l =>
    match c.y with
    | [] => {c with pc := k}
    | d :: w => {c with pc := if d then l else j, y := w}
  | .ask j k => {c with pc := if O c.x then k else j}
  | .coin j k => {c with pc := if b then k else j}
  | .halt d => {c with out := some d}
  | .reply => {c with out := some (O c.x)}

def step (M : Program) (O : Oracle) (b : Bool) (c : Config) : Config :=
  match c.out with
  | none => execute O b c (fetch M c.pc)
  | some _ => c

def drop (t : Nat) (r : Path) : Path := fun i => r (i + t)

/-- Se cuenta también el paso de parada. El estado final es absorbente. -/
def run (M : Program) (O : Oracle) (r : Path) (c : Config) : Nat → Config
  | 0 => c
  | t + 1 => run M O (drop 1 r) (step M O (r 0) c) t

def det (M : Program) (O : Oracle) (x : Word) (t : Nat) : Config :=
  run M O zeros (start x) t

variable (M : Program) (O : Oracle) (r : Path) (c : Config) (t s : Nat)

theorem run_add :
    run M O r c (t + s) = run M O (drop t r) (run M O r c t) s := by
  induction t generalizing r c with
  | zero => rw [Nat.zero_add]; rfl
  | succ t ih =>
    rw [Nat.succ_add, run, run, ih]
    have e : drop t (drop 1 r) = drop (t + 1) r := by
      funext i
      simp [drop, Nat.add_assoc]
    rw [e]

theorem run_succ :
    run M O r c (t + 1) = step M O (r t) (run M O r c t) := by
  rw [run_add, run, run, drop, Nat.zero_add]

theorem run_stopped {b : Bool} (h : c.out = some b) : run M O r c t = c := by
  induction t generalizing r with
  | zero => rfl
  | succ t ih => rw [run, show step M O (r 0) c = c by simp [step, h], ih]

theorem run_stable {b : Bool} (h : (run M O r c t).out = some b) (ht : t ≤ s) :
    run M O r c s = run M O r c t := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le ht
  rw [run_add, run_stopped _ _ _ _ _ h]

theorem out_unique {a b : Bool} (ha : (run M O r c t).out = some a)
    (hb : (run M O r c s).out = some b) : a = b := by
  cases Nat.le_total t s with
  | inl h => rw [run_stable _ _ _ _ _ _ ha h] at hb; exact Option.some.inj (ha.symm.trans hb)
  | inr h => rw [run_stable _ _ _ _ _ _ hb h] at ha; exact Option.some.inj (ha.symm.trans hb)

theorem space_execute (b : Bool) (i : Instr) :
    space (execute O b c i) ≤ space c + 1 := by
  rcases c with ⟨pc, x, y, out⟩
  cases i <;> simp [space, execute]
  all_goals first | omega | (split <;> simp <;> omega)

theorem space_step (b : Bool) : space (step M O b c) ≤ space c + 1 := by
  unfold step
  split
  · apply space_execute
  · exact Nat.le_succ _

theorem space_run : space (run M O r c t) ≤ space c + t := by
  induction t with
  | zero => exact Nat.le_refl _
  | succ t ih =>
    rw [run_succ]
    exact Nat.le_trans (space_step ..) (Nat.add_le_add_right ih 1)

theorem query_length (x : Word) : (det M O x t).x.length ≤ x.length + t := by
  have h := space_run M O zeros (start x) t
  simp only [start, space, List.length_nil, Nat.add_zero] at h
  exact Nat.le_trans (Nat.le_add_right _ _) h

/-- La respuesta depende del oráculo, aunque no cambie el código. -/
theorem reply_spec (x : Word) :
    det [.reply] O x 1 = ⟨0, x, [], some (O x)⟩ := rfl

theorem different_runs (O' : Oracle) (x : Word) (h : O x ≠ O' x) :
    (det [.reply] O x 1).out ≠ (det [.reply] O' x 1).out :=
  fun he => h (Option.some.inj he)

end Audit.Machine
