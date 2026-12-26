import Audit.Transfer.Certificate
import Audit.Separation.Diagonal

/-!
Simulación no determinista con certificados para respuestas de ambos
signos. La transcripción ofrece en cada paso el bit de rama, el bit
atribuido al oráculo y una prueba de ese bit para el contenido de x.
Se valida incluso en pasos que no necesitan consultar.
-/
namespace Audit.Transfer.Transcript
open Machine Compiler

abbrev Clocks := Bool → Poly
abbrev Tests := Bool → Word × Word → Bool
abbrev State := Config × Word × Bool

def Correct (O : Oracle) (p : Clocks) (v : Tests) : Prop :=
  ∀ b, Certificates (fun x => O x = b) (fun x => (p b).eval x.length) (v b)

def coin (s : State) := s.2.1.headD false
def bit (s : State) := s.2.1.tail.headD false
def payload (s : State) := s.2.1.tail.tail
def need (p : Clocks) (s : State) := (p (bit s)).eval s.1.x.length
def proofWord (p : Clocks) (s : State) := (payload s).take (need p s)

def valid (p : Clocks) (v : Tests) (s : State) :=
  (s.2.2 && ((proofWord p s).length == need p s)) && v (bit s) (s.1.x,proofWord p s)

def tick (M : Program) (p : Clocks) (v : Tests) (s : State) : State :=
  (step M (fun _ => bit s) (coin s) s.1,(payload s).drop (need p s),valid p v s)

def play (M : Program) (p : Clocks) (v : Tests) (s : State) : Nat → State
  | 0 => s
  | n+1 => tick M p v (play M p v s n)

variable {O R : Oracle} {M : Program} {p : Clocks} {v : Tests}

theorem play_first (s : State) (t : Nat) :
    play M p v s (t+1) = play M p v (tick M p v s) t := by
  induction t with
  | zero => rfl
  | succ t ih => exact congrArg (tick M p v) ih

theorem valid_step (h : Correct O p v) {s : State} (hs : valid p v s = true) :
    s.2.2 = true ∧ step M (fun _ => bit s) (coin s) s.1 = step M O (coin s) s.1 := by
  simp only [valid,Bool.and_eq_true,beq_iff_eq] at hs
  have he : O s.1.x = bit s := (h (bit s) s.1.x).mp ⟨_,hs.1.2,hs.2⟩
  exact ⟨hs.1.1,Separation.step_agrees M _ _ he.symm⟩

theorem sound (h : Correct O p v) (s : State) (t : Nat)
    (hs : (play M p v s t).2.2 = true) :
    s.2.2 = true ∧ ∃ r, (play M p v s t).1 = run M O r s.1 t := by
  induction t generalizing s with
  | zero => exact ⟨hs,zeros,rfl⟩
  | succ t ih =>
    rw [play_first] at hs ⊢
    obtain ⟨hv,r,hr⟩ := ih _ hs
    obtain ⟨ht,he⟩ := valid_step (M := M) h (s := s) hv
    let a : Path := fun i => match i with
      | 0 => coin s
      | i+1 => r i
    refine ⟨ht,a,?_⟩
    rw [hr,run,show (tick M p v s).1 = step M O (coin s) s.1 from he]
    rfl

def block (p : Clocks) (n : Nat) := 2 + (p false).eval n + (p true).eval n

theorem block_bound (p : Clocks) {m n : Nat} (b : Bool) (h : m ≤ n) :
    (p b).eval m + 2 ≤ block p n := by
  have := (p b).mono h
  cases b <;> unfold block at * <;> omega

theorem tick_good (c : Config) (b : Bool) (y : Word)
    (hy : y.length = (p (O c.x)).eval c.x.length)
    (he : v (O c.x) (c.x,y) = true) (w : Word) :
    tick M p v (c,b :: O c.x :: (y++w),true) = (step M O b c,w,true) := by
  have hs := Separation.step_agrees (O := fun _ => O c.x) (R := O) M b c rfl
  simp only [tick,coin,bit,payload,proofWord,need,valid,List.tail_cons,List.headD_cons,← hy,
    List.take_left,List.drop_left,he,hs]
  simp

/-- La transcripción válida deja intacta cualquier cola de relleno. -/
theorem complete (h : Correct O p v) (M : Program) (c : Config) (r : Path)
    (n t : Nat) (hn : space c + t ≤ n) :
    ∃ w : Word, w.length ≤ t * block p n ∧ ∀ z,
      play M p v (c,w++z,true) t = (run M O r c t,z,true) := by
  induction t generalizing c r with
  | zero => exact ⟨[],Nat.zero_le _,fun _ => rfl⟩
  | succ t ih =>
    have hb : c.x.length ≤ n := by unfold space at hn; omega
    obtain ⟨y,hy,he⟩ := (h (O c.x) c.x).mpr rfl
    change y.length = (p (O c.x)).eval c.x.length at hy
    have hs := space_step M O c (r 0)
    obtain ⟨w,hw,ht⟩ := ih (step M O (r 0) c) (drop 1 r) (by omega)
    refine ⟨r 0 :: O c.x :: (y++w),?_,fun z => ?_⟩
    · have := block_bound p (O c.x) hb
      rw [List.length_cons,List.length_cons,List.length_append,hy,Nat.succ_mul]
      omega
    · rw [List.cons_append,List.cons_append,List.append_assoc,play_first,tick_good _ _ y hy he]
      exact ht z

end Audit.Transfer.Transcript
