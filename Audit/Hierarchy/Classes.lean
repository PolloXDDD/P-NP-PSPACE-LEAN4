import Audit.Hierarchy.Detector
import Audit.Compiler.Realization

/-!
DSPACE con consultas de un paso. El tamaño de las pilas incluye la
entrada al inicio y la consulta completa en cada interrogación.
-/
namespace Audit.Hierarchy
open Machine Compiler Universal

abbrev Rate := Nat → Nat

def DSPACE (O : Oracle) (S : Rate) : Class := fun L =>
  ∃ (M : Program) (c : Nat), ∀ x : Word,
    (∃ t, Halts (det M O x t)) ∧
    (∀ t, space (det M O x t) ≤ c*(S x.length + 1)) ∧
    (Accepts M O x ↔ L x)

/-- Forma discreta de S = o(T) para cotas finalmente positivas. -/
def LittleO (S T : Rate) : Prop :=
  ∀ c : Nat, ∃ N, ∀ n ≥ N, c * S n < T n

/-- Se construye T(n) en unario, con espacio O(T(n)+1) y oráculo vacío.
Los fragmentos recuperan el sufijo de pila del contexto que los invoca. -/
def Constructible (T : Rate) : Prop :=
  ∃ (c : Cmd) (k : Nat), ∀ x : Word,
    Works .space empty c x (T x.length) (k*(T x.length+1))

variable {S T : Rate} {O : Oracle} {L : Language}

theorem initial_bound {c : Cmd} {x : Word} {y b : Nat}
    (h : Works .space O c x y b) : x.length ≤ b := by
  obtain ⟨_,_,_,hs⟩ := h [] (at_self (c.emit 0 0))
  simpa [Resource.cost,Tapes.atPC,space,run] using hs rfl 0 (Nat.zero_le _)

theorem constructible_size (h : Constructible T) :
    ∃ k, ∀ n : Nat, n ≤ k*(T n+1) := by
  obtain ⟨_,k,hk⟩ := h
  exact ⟨k,fun n => by simpa using initial_bound (hk (List.replicate n false))⟩

theorem Constructible.grows (h : Constructible T) (b : Nat) :
    ∃ N, ∀ n ≥ N, b ≤ T n := by
  obtain ⟨k,hk⟩ := constructible_size h
  refine ⟨k*b+1,fun n hn => Nat.le_of_not_lt fun he => ?_⟩
  exact Nat.not_succ_le_self _ (Nat.le_trans hn (Nat.le_trans (hk n) (Nat.mul_le_mul_left k he)))

theorem LittleO.with_constant (h : LittleO S T) (ht : Constructible T) (c b : Nat) :
    ∃ N, ∀ n ≥ N, c*S n + b ≤ T n := by
  obtain ⟨i,hi⟩ := h (2*c)
  obtain ⟨j,hj⟩ := ht.grows (2*b)
  refine ⟨max i j,fun n hn => ?_⟩
  have h1 := hi n (by omega)
  have h2 := hj n (by omega)
  rw [Nat.mul_assoc] at h1
  omega

theorem small_prefix (S : Rate) (N : Nat) : ∃ m, ∀ n < N, S n ≤ m := by
  induction N with
  | zero => exact ⟨0,fun n hn => by omega⟩
  | succ N ih =>
    obtain ⟨m,hm⟩ := ih
    refine ⟨max m (S N),fun n hn => ?_⟩
    by_cases h : n = N
    · exact h.symm ▸ Nat.le_max_right m (S N)
    · exact Nat.le_trans (hm n (by omega)) (Nat.le_max_left _ _)

theorem inclusion (h : LittleO S T) (O : Oracle) : Included (DSPACE O S) (DSPACE O T) := by
  obtain ⟨N,hN⟩ := h 1
  obtain ⟨m,hm⟩ := small_prefix S N
  rintro L ⟨M,c,hc⟩
  refine ⟨M,c*(m+1),fun x => ⟨(hc x).1,fun t => ?_,(hc x).2.2⟩⟩
  rw [Nat.mul_assoc]
  refine Nat.le_trans ((hc x).2.1 t) (Nat.mul_le_mul_left c ?_)
  rw [Nat.succ_mul,Nat.mul_succ]
  cases Nat.lt_or_ge x.length N with
  | inl hl => have := hm _ hl; omega
  | inr hl => have := hN _ hl; omega

theorem pure_space (O : Oracle) {c : Cmd} {x : Word} {y b : Nat}
    (h : Works .space empty c x y b) :
    Works .space O (pureCode c) x y b := fun suffix => pure_exec (h suffix) O

/-- Se prepara (x,T(|x|)) y se ejecuta un fragmento lineal sobre el par. -/
theorem space_decider (ht : Constructible T) {f : Input → Bool} (hf : Linear O f) :
    DSPACE O T (fun x => f (x,T x.length) = true) := by
  obtain ⟨d,k,hd⟩ := ht
  obtain ⟨c,j,hc⟩ := hf
  let b := 50*(3*k+2) + j*(2*k+3)
  have hw (x : Word) : Works .space O (.seq (pairCmd .skip (pureCode d)) c)
      x (f (x,T x.length)) (b*(T x.length+1)) := by
    have hl := initial_bound (hd x)
    have hi : Works .time O .skip x x 1 := fun _ => skip_exec ..
    apply ((pair_space (hi.from_time .space) (pure_space O (hd x))).seq
      (hc (x,T x.length))).weaken
    rw [width_pair,width_word,width_nat]
    unfold b
    rw [Nat.add_mul, Nat.mul_assoc 50, Nat.mul_assoc j]
    apply Nat.add_le_add
    · apply Nat.mul_le_mul_left
      rw [Nat.add_mul, Nat.mul_assoc]
      omega
    · apply Nat.mul_le_mul_left
      rw [Nat.add_mul, Nat.mul_assoc]
      omega
  let body := Cmd.seq (pairCmd .skip (pureCode d)) c
  refine ⟨decision body,b+3,fun x => ?_⟩
  obtain ⟨t,he,_,hs⟩ := decision_moves (hw x)
  have hh : (det (decision body) O x t).out = some (f (x,T x.length)) := congrArg Config.out he
  have ht' : Halts (det (decision body) O x t) := ⟨_,hh⟩
  refine ⟨⟨t,ht'⟩,fun i => ?_,by rw [accepts_at_halt ht',hh,Option.some.injEq]⟩
  have hb : b*(T x.length+1)+3 ≤ (b+3)*(T x.length+1) := by rw [Nat.add_mul b 3]; omega
  cases Nat.le_total i t with
  | inl hi => exact Nat.le_trans (hs rfl i hi) hb
  | inr hi =>
    unfold det
    rw [run_stable _ _ _ _ _ _ hh hi]
    exact Nat.le_trans (hs rfl t (Nat.le_refl t)) hb

end Audit.Hierarchy
