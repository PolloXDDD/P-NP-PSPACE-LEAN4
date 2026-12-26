import Audit.Hierarchy.Cycle

/-! El bucle del detector y su salida. La elección del extremo de una
traza se usa para describir la función calculada. La realiza un fragmento
de código finito que solo compara las dos configuraciones presentes. -/
namespace Audit.Hierarchy
open Machine Compiler Universal Hardness

abbrev State := Input × Config × Config

def state (O : Oracle) (a : Input) (n : Nat) : State :=
  (a,trajectory O a n,trajectory O a (2*n+1))

def checking (z : State) : Bool := !(bits z.2.1 == bits z.2.2)

def moveBoth (O : Oracle) (z : State) : State :=
  (z.1,next O z.1 z.2.1,next O z.1 (next O z.1 z.2.2))

theorem linear_init (O : Oracle) : Linear O (fun a => state O a 0) :=
  lin_id.pair ((lin_start.comp lin_fst).pair
    ((linear_next O).comp (lin_id.pair (lin_start.comp lin_fst))))

theorem linear_check (O : Oracle) : Linear O checking :=
  (lin_eq.comp ((lin_bits.comp lin_snd.fst).pair (lin_bits.comp lin_snd.snd))).not

theorem linear_move (O : Oracle) : Linear O (moveBoth O) := by
  have fst : Linear O (fun z : State => z.1) := lin_fst
  have slow : Linear O (fun z : State => z.2.1) := lin_snd.fst
  have fast : Linear O (fun z : State => z.2.2) := lin_snd.snd
  have tick {f : State → Config} (hf : Linear O f) :
      Linear O (fun z : State => next O z.1 (f z)) := (linear_next O).comp (fst.pair hf)
  exact fst.pair ((tick slow).pair (tick (tick fast)))

theorem check_spec (O : Oracle) (a : Input) (n : Nat) :
    checking (state O a n) = false ↔ trajectory O a n = trajectory O a (2*n+1) := by
  simp only [checking,state,Bool.not_eq_false',beq_iff_eq]
  exact ⟨config_injective,congrArg bits⟩

theorem move_spec (O : Oracle) (a : Input) (n : Nat) :
    moveBoth O (state O a n) = state O a (n+1) := by
  unfold state
  rw [show 2*(n+1)+1 = 2*n+1+1+1 by omega]
  rfl

theorem state_bound (O : Oracle) :
    ∃ K : Nat, ∀ a n, width (state O a n) ≤ K * (width a + 1) := by
  obtain ⟨k,hk⟩ := bounded_trajectory O
  refine ⟨3*k+2,fun a n => ?_⟩
  rw [state,width_pair,width_pair (trajectory O a n),Nat.add_mul (3*k) 2,Nat.mul_assoc]
  have := hk a n
  have := hk a (2*n+1)
  omega

/-- Basta una reunión futura. El bucle puede detenerse antes. -/
theorem stop_trace (O : Oracle) (a : Input) (N : Nat)
    (hsize : ∀ n, width (state O a n) ≤ N) (i d : Nat)
    (h : checking (state O a (i+d)) = false) :
    ∃ t j, Trace checking (moveBoth O) N (state O a i) (state O a j) t ∧
      trajectory O a j = trajectory O a (2*j+1) := by
  induction d generalizing i with
  | zero => exact ⟨_,i,.done h (hsize i),(check_spec ..).mp h⟩
  | succ d ih =>
    cases he : checking (state O a i) with
    | false => exact ⟨_,i,.done he (hsize i),(check_spec ..).mp he⟩
    | true =>
      rw [show i+(d+1) = i+1+d by omega] at h
      obtain ⟨t,j,tr,hm⟩ := ih (i+1) h
      exact ⟨t+1,j,.more he (hsize i) (by rw [move_spec]; exact tr),hm⟩

theorem detector (O : Oracle) :
    ∃ f : Input → State, Linear O f ∧ ∀ a, ∃ i,
      f a = state O a i ∧ trajectory O a i = trajectory O a (2*i+1) := by
  obtain ⟨K,hK⟩ := state_bound O
  have ht (a : Input) : ∃ z, (∃ t,
      Trace checking (moveBoth O) (K*(width a+1)) (state O a 0) z t) ∧
      ∃ i, z = state O a i ∧ trajectory O a i = trajectory O a (2*i+1) := by
    obtain ⟨d,hd⟩ := trajectory_meets O a
    obtain ⟨t,j,tr,hj⟩ := stop_trace O a _ (hK a) 0 d
      (by rw [Nat.zero_add]; exact (check_spec ..).mpr hd)
    exact ⟨_,⟨t,tr⟩,j,rfl,hj⟩
  refine ⟨fun a => Classical.choose (ht a),?_,fun a => (Classical.choose_spec (ht a)).2⟩
  exact (linear_init O).loop (linear_check O) (linear_move O) K
    (fun a => (Classical.choose_spec (ht a)).1)

/-- Un código correctamente delimitado y que respeta el presupuesto
sigue la trayectoria real en todos los instantes. -/
theorem simulates {M : Program} {O : Oracle} {x : Word} {n : Nat}
    (hx : firstField x = code M) (hs : ∀ t, width (det M O x t) ≤ n) (t : Nat) :
    trajectory O (x,n) t = det M O x t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [trajectory,ih,next,ite_eq_left (hs t)]
    simp only [hx,dispatch_step,det,run_succ,zeros]

theorem complement (O : Oracle) :
    ∃ f : Input → Bool, Linear O f ∧ ∀ (M : Program) (x : Word) (n : Nat),
      firstField x = code M → (∃ t, Halts (det M O x t)) →
      (∀ t, width (det M O x t) ≤ n) →
      (f (x,n) = true ↔ ¬ Accepts M O x) := by
  obtain ⟨g,hg,h⟩ := detector O
  refine ⟨_,hg.snd.snd.result.not,?_⟩
  rintro M x n hx ⟨t,ht⟩ hs
  obtain ⟨i,hi,he⟩ := h (x,n)
  rw [simulates hx hs,simulates hx hs] at he
  have hh := cycle_halts (show i < 2*i+1 by omega) he ht
  rw [hi,accepts_at_halt hh]
  change (!(trajectory O (x,n) (2*i+1)).out.getD false = true) ↔ _
  rw [simulates hx hs]
  obtain ⟨b,hb⟩ := hh
  rw [hb]
  cases b <;> decide

end Audit.Hierarchy
