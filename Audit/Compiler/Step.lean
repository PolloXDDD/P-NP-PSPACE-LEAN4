import Audit.Compiler.Recursion

/-! Simulación uniforme de un paso. Solo se supone realizable la función
de respuesta, con el recurso y el oráculo de la máquina simuladora. -/
namespace Audit.Compiler
open Machine

abbrev Fields := Nat × Word × Word × Bool × Bool

def fields (c : Config) : Fields := (c.pc, c.x, c.y, c.out.isSome, c.out.getD false)

instance : Data Config := ⟨fun c => bits (fields c)⟩

theorem width_config (c : Config) : width c = 2 * c.pc + 2 * space c + 7 := by
  change width (fields c) = _
  simp [fields, space]
  omega

variable {α : Type} [Data α] {r : Resource} {R O : Oracle}

theorem Can.fieldsOf {f : α → Config} (h : Can r R f) : Can r R (fun a => fields (f a)) :=
  h.recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem Can.config {f : α → Config} (h : Can r R (fun a => fields (f a))) :
    Can r R f := h.recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem Can.pc {f : α → Config} (h : Can r R f) : Can r R (fun a => (f a).pc) :=
  h.fieldsOf.fst

theorem Can.x {f : α → Config} (h : Can r R f) : Can r R (fun a => (f a).x) :=
  h.fieldsOf.snd.fst

theorem Can.y {f : α → Config} (h : Can r R f) : Can r R (fun a => (f a).y) :=
  h.fieldsOf.snd.snd.fst

theorem Can.stopped {f : α → Config} (h : Can r R f) :
    Can r R (fun a => (f a).out.isSome) := h.fieldsOf.snd.snd.snd.fst

theorem Can.result {f : α → Config} (h : Can r R f) :
    Can r R (fun a => (f a).out.getD false) := h.fieldsOf.snd.snd.snd.snd

theorem can_running {pc : α → Nat} {x y : α → Word} (hp : Can r R pc)
    (hx : Can r R x) (hy : Can r R y) :
    Can r R (fun a => (⟨pc a, x a, y a, none⟩ : Config)) :=
  Can.config (hp.pair (hx.pair (hy.pair (can_const (false, false)))))

theorem can_stopped {pc : α → Nat} {x y : α → Word} {b : α → Bool} (hp : Can r R pc)
    (hx : Can r R x) (hy : Can r R y) (hb : Can r R b) :
    Can r R (fun a => (⟨pc a, x a, y a, some (b a)⟩ : Config)) :=
  Can.config (hp.pair (hx.pair (hy.pair ((can_const true).pair hb))))

theorem can_start : Can r R start := can_running (can_const 0) can_id (can_const [])

theorem can_execute (hO : Can r R O) {fb : α → Bool} {fc : α → Config}
    (hb : Can r R fb) (hc : Can r R fc) (i : Instr) :
    Can r R (fun a => execute O (fb a) {(fc a) with out := none} i) := by
  cases i with
  | jump k => exact can_running (can_const k) hc.x hc.y
  | pushX b k => exact can_running (can_const k) ((can_const b).cons hc.x) hc.y
  | pushY b k => exact can_running (can_const k) hc.x ((can_const b).cons hc.y)
  | popX k j l =>
    have hpc := hc.x.isEmpty.cond (can_const k) (hc.x.head.cond (can_const l) (can_const j))
    apply (can_running hpc hc.x.tail hc.y).congr
    intro a
    simp only [execute]
    cases (fc a).x <;> rfl
  | popY k j l =>
    have hpc := hc.y.isEmpty.cond (can_const k) (hc.y.head.cond (can_const l) (can_const j))
    apply (can_running hpc hc.x hc.y.tail).congr
    intro a
    simp only [execute]
    cases (fc a).y <;> rfl
  | ask j k => exact can_running ((hO.comp hc.x).cond (can_const k) (can_const j)) hc.x hc.y
  | coin j k => exact can_running (hb.cond (can_const k) (can_const j)) hc.x hc.y
  | halt b => exact can_stopped hc.pc hc.x hc.y (can_const b)
  | reply => exact can_stopped hc.pc hc.x hc.y (hO.comp hc.x)

def dispatch (M : Program) (O : Oracle) (b : Bool) (c : Config) (pc : Nat) : Config :=
  match M[pc]? with
  | some i => execute O b {c with out := none} i
  | none => c

theorem can_dispatch (hO : Can r R O) {fb : α → Bool} {fc : α → Config}
    (hb : Can r R fb) (hc : Can r R fc) (M : Program)
    {fpc : α → Nat} (hp : Can r R fpc) :
    Can r R (fun a => dispatch M O (fb a) (fc a) (fpc a)) := by
  induction M generalizing fpc with
  | nil => simpa [dispatch] using hc
  | cons i M ih =>
    apply (hp.isZero.cond (can_execute hO hb hc i) (ih hp.pred)).congr
    intro a
    cases fpc a <;> rfl

theorem can_step (hO : Can r R O) (M : Program) {fb : α → Bool} {fc : α → Config}
    (hb : Can r R fb) (hc : Can r R fc) :
    Can r R (fun a => step M O (fb a) (fc a)) := by
  apply (hc.stopped.cond hc (can_dispatch hO hb hc M hc.pc)).congr
  intro a
  rcases h : fc a with ⟨pc, x, y, _ | b⟩
  · simp only [step, dispatch, fetch]
    cases M[pc]? <;> rfl
  · rfl

def dest : Instr → Nat
  | .jump i | .pushX _ i | .pushY _ i => i
  | .popX i j k | .popY i j k => i + j + k
  | .ask i j | .coin i j => i + j
  | .halt _ | .reply => 0

def cap (M : Program) : Nat := (M.map dest).sum

theorem dest_le_cap {i : Instr} {M : Program} (h : i ∈ M) : dest i ≤ cap M := by
  induction M with
  | nil => contradiction
  | cons j M ih =>
    rw [show cap (j :: M) = dest j + cap M from rfl]
    cases h with
    | head => exact Nat.le_add_right ..
    | tail _ h => exact Nat.le_trans (ih h) (Nat.le_add_left ..)

theorem execute_pc (O : Oracle) (b : Bool) (c : Config) (i : Instr) :
    (execute O b c i).pc ≤ max c.pc (dest i) := by
  cases i <;> simp only [execute, dest]
  all_goals first | omega | (split <;> (try simp only) <;> first | omega | (split <;> omega))

theorem step_pc (M : Program) (O : Oracle) (c : Config) (b : Bool) :
    (step M O b c).pc ≤ max c.pc (cap M) := by
  unfold step fetch
  cases c.out with
  | some => exact Nat.le_max_left ..
  | none =>
    cases h : M[c.pc]? with
    | none => exact Nat.le_max_left ..
    | some i =>
      have hi := dest_le_cap (List.mem_of_getElem? h)
      exact Nat.le_trans (execute_pc O b c i) (show max c.pc (dest i) ≤ max c.pc (cap M) by omega)

theorem run_pc (M : Program) (O : Oracle) (x : Word) (w : Path) (t : Nat) :
    (run M O w (start x) t).pc ≤ cap M := by
  induction t with
  | zero => exact Nat.zero_le _
  | succ t ih =>
    rw [run_succ]
    exact Nat.le_trans (step_pc ..) (Nat.max_le.mpr ⟨ih, Nat.le_refl _⟩)

end Audit.Compiler
