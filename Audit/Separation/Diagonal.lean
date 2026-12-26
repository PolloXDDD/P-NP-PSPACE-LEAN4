import Audit.Separation.Guess
import Audit.Separation.Enumeration
import Audit.Separation.Counting

/-!
Diagonalización por extensiones finitas. Una etapa congela todas las
respuestas hasta cierto tamaño, incluidas las negativas. El oráculo límite
preserva cada derrota, incluso para programas adaptativos.
-/
namespace Audit.Separation
open Machine

/-- Se incluyen todas las pilas x observadas antes del reloj, incluso
cuando la instrucción no consulta. Esta sobreestimación basta. -/
def seen (M : Program) (O : Oracle) (x : Word) (t : Nat) : List Word :=
  (List.range t).map fun i => (det M O x i).x

theorem step_agrees {O R : Oracle} (M : Program) (b : Bool) (c : Config)
    (h : O c.x = R c.x) : step M O b c = step M R b c := by
  unfold step
  cases fetch M c.pc <;> simp only [execute, h]

theorem det_agrees {O R : Oracle} (M : Program) (x : Word) (t : Nat)
    (h : ∀ w ∈ seen M O x t, O w = R w) :
    det M O x t = det M R x t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have hs : ∀ w ∈ seen M O x t, O w = R w := by
      intro w hw
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hw
      exact h _ (List.mem_map.mpr ⟨i, List.mem_range.mpr
        (Nat.lt_succ_of_lt (List.mem_range.mp hi)), rfl⟩)
    have hc := h (det M O x t).x (List.mem_map.mpr ⟨t, List.mem_range.mpr (Nat.lt_succ_self _), rfl⟩)
    unfold det at hc ⊢
    rw [run_succ, run_succ, step_agrees M (zeros t) _ hc]
    exact congrArg (step M R (zeros t)) (ih hs)

theorem seen_size (M : Program) (O : Oracle) (x : Word) (t : Nat) :
    (seen M O x t).length = t := by simp [seen]

theorem seen_bound {M : Program} {O : Oracle} {x w : Word} {t : Nat}
    (h : w ∈ seen M O x t) : w.length ≤ x.length + t := by
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp h
  exact Nat.le_trans (query_length M O i x)
    (Nat.add_le_add_left (Nat.le_of_lt (List.mem_range.mp hi)) _)

structure Segment where
  limit : Nat
  table : Oracle

def Agrees (s : Segment) (O : Oracle) : Prop :=
  ∀ w, w.length ≤ s.limit → O w = s.table w

def Defeats (s : Segment) (p : Plan) : Prop :=
  ∀ O, Agrees s O → ¬ DTime O (ExistsLength O) p.program p.clock

def Advances (s t : Segment) (p : Plan) : Prop :=
  s.limit < t.limit ∧ Agrees s t.table ∧ Defeats t p

def ones (n : Nat) : Word := List.replicate n true

theorem ones_length (n : Nat) : (ones n).length = n := List.length_replicate

/-- Una etapa efectiva. Las consultas fuera de la tabla anterior reciben
cero durante la simulación. Se modifica a lo sumo una respuesta. -/
def advance (s : Segment) (p : Plan) : Segment :=
  let n := fresh p.clock s.limit
  let t := p.clock.eval n
  let R : Oracle := fun w => if w.length ≤ s.limit then s.table w else false
  ⟨n+t,fun w =>
    if w.length = n ∧ w = missing (seen p.program R (ones n) t) n then
      decide ((det p.program R (ones n) t).out ≠ some true)
    else R w⟩

/-- La nueva longitud y la derrota quedan fijadas antes de completar
el oráculo. El enunciado señala exactamente la entrada unaria. -/
def FailsAt (p : Plan) (O : Oracle) (n : Nat) : Prop :=
  ¬ ((det p.program O (ones n) (p.clock.eval n)).out = some true ↔
    ExistsLength O (ones n))

theorem advance_spec (s : Segment) (p : Plan) :
    let n := fresh p.clock s.limit
    s.limit < n ∧ p.clock.eval n < 2 ^ n ∧ Agrees s (advance s p).table ∧
      ∀ O, Agrees (advance s p) O → FailsAt p O n := by
  let n := fresh p.clock s.limit
  obtain ⟨hn,hpow⟩ := fresh_spec p.clock s.limit
  change s.limit < n at hn
  let x := ones n
  have hx : x.length = n := ones_length n
  let t := p.clock.eval n
  let R : Oracle := fun w => if w.length ≤ s.limit then s.table w else false
  let trace := seen p.program R x t
  have hsize : trace.length < 2 ^ n := by
    unfold trace
    rw [seen_size]
    exact hpow
  let u := missing trace n
  have hu : u.length = n := (missing_spec trace n hsize).1
  have hmiss : u ∉ trace := (missing_spec trace n hsize).2
  let answer := (det p.program R x t).out
  let T : Oracle := fun w => if w.length = n ∧ w = u then decide (answer ≠ some true) else R w
  refine ⟨hn,hpow,?_,?_⟩
  · intro w hw
    have hne : w ≠ u := fun e => by rw [e, hu] at hw; omega
    change T w = s.table w
    simp [T, R, hne, hw]
  · intro O ho htime
    have eqrun : det p.program R x t = det p.program O x t := by
      apply det_agrees
      intro w hw
      have hlen := seen_bound hw
      rw [hx] at hlen
      have hne : w ≠ u := fun e => hmiss (e ▸ hw)
      rw [ho w hlen]
      change R w = T w
      simp [T, hne]
    have corr : answer = some true ↔ ExistsLength O x := by
      change (det p.program O x t).out = some true ↔ ExistsLength O x at htime
      rw [← eqrun] at htime
      exact htime
    by_cases ha : answer = some true
    · obtain ⟨w, hw, hwO⟩ := corr.mp ha
      rw [hx] at hw
      rw [ho w (by change w.length ≤ n + t; omega)] at hwO
      change T w = true at hwO
      simp [T, R, ha, hw, Nat.not_le_of_gt hn] at hwO
    · apply ha
      apply corr.mpr
      refine ⟨u, hu.trans hx.symm, ?_⟩
      rw [ho u (by change u.length ≤ n + t; omega)]
      change T u = true
      simp [T, ha, hu]

theorem advances (s : Segment) (p : Plan) : Advances s (advance s p) p := by
  obtain ⟨hn,_,ha,hf⟩ := advance_spec s p
  refine ⟨Nat.lt_of_lt_of_le hn (Nat.le_add_right ..),ha,?_⟩
  intro O ho h
  apply hf O ho
  simpa only [ones_length] using (h (ones (fresh p.clock s.limit))).2

theorem extend (s : Segment) (p : Plan) : ∃ t, Advances s t p := ⟨advance s p,advances s p⟩

def stage : Nat → Segment
  | 0 => ⟨0, fun _ => true⟩  -- ε queda fijada para distinguir B de TQBF
  | i + 1 => advance (stage i) (enumerate i)

theorem stage_step (i : Nat) : Advances (stage i) (stage (i+1)) (enumerate i) := by
  rw [stage]
  exact advances _ _

theorem stage_bound (i : Nat) : i ≤ (stage i).limit := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih => exact Nat.lt_of_le_of_lt ih (stage_step i).1

theorem stage_mono {i j : Nat} (h : i ≤ j) :
    (stage i).limit ≤ (stage j).limit ∧ Agrees (stage i) (stage j).table := by
  induction h with
  | refl => exact ⟨Nat.le_refl _, fun _ _ => rfl⟩
  | step h ih =>
    obtain ⟨hlt, hag, _⟩ := stage_step _
    refine ⟨Nat.le_trans ih.1 (Nat.le_of_lt hlt), ?_⟩
    exact fun w hw => (hag w (Nat.le_trans hw ih.1)).trans (ih.2 w hw)

/-- Se detiene al llegar a la primera tabla que ya ha fijado w. -/
def readAt (w : Word) (i : Nat) : Nat → Bool
  | 0 => (stage i).table w
  | t+1 => if w.length ≤ (stage i).limit then (stage i).table w else readAt w (i+1) t

def B : Oracle := fun w => readAt w 0 w.length

theorem readAt_spec (w : Word) (i t : Nat) :
    readAt w i t = (stage (i+t)).table w := by
  induction t generalizing i with
  | zero => rfl
  | succ t ih =>
    rw [readAt]
    split
    · exact ((stage_mono (Nat.le_add_right ..)).2 w (by assumption)).symm
    · rw [ih,show i+1+t = i+(t+1) by omega]

theorem B_spec (w : Word) : B w = (stage w.length).table w := by
  rw [B,readAt_spec,Nat.zero_add]

theorem B_nil : B [] = true := rfl

theorem B_agrees (i : Nat) : Agrees (stage i) B := by
  intro w hw
  rw [B_spec]
  cases Nat.le_total i w.length with
  | inl h => exact (stage_mono h).2 w hw
  | inr h => exact ((stage_mono h).2 w (stage_bound _)).symm

def challenge (i : Nat) := fresh (enumerate i).clock (stage i).limit

theorem stage_failure (i : Nat) :
    (stage i).limit < challenge i ∧ (enumerate i).clock.eval (challenge i) < 2^(challenge i) ∧
    FailsAt (enumerate i) B (challenge i) := by
  obtain ⟨hn,hs,_,hf⟩ := advance_spec (stage i) (enumerate i)
  exact ⟨hn,hs,hf B (B_agrees (i+1))⟩

theorem witness_not_in_P : ¬ PWith B (ExistsLength B) := by
  rintro ⟨M, p, h⟩
  obtain ⟨i, hi⟩ := all_plans ⟨M, p⟩
  have hn := (stage_step i).2.2 B (B_agrees _)
  rw [hi] at hn
  exact hn h

theorem B_separates : PWith B ≠ NPWith B := by
  intro h
  apply witness_not_in_P
  rw [h]
  exact witness_in_NP B

theorem separating_oracle : ∃ O : Oracle, PWith O ≠ NPWith O := ⟨B, B_separates⟩

end Audit.Separation
