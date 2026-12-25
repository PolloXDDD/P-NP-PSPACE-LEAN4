import Audit.Machine

/-! Transformaciones locales de código. No se añade ningún principio de
eliminación de oráculos. Solo se compilan el oráculo vacío y la elección fija. -/
namespace Audit.Machine

def withoutQueries : Instr → Instr
  | .ask j _ => .jump j
  | .reply => .halt false
  | i => i

def withoutCoins : Instr → Instr
  | .coin j _ => .jump j
  | i => i

def usesOracle : Instr → Bool
  | .ask .. | .reply => true
  | _ => false

def noOracle (M : Program) : Prop := ∀ i ∈ M, usesOracle i = false

theorem withoutQueries_pure (M : Program) : noOracle (M.map withoutQueries) := by
  intro i hi
  obtain ⟨j, _, rfl⟩ := List.mem_map.mp hi
  cases j <;> rfl

theorem fetch_map (M : Program) (f : Instr → Instr) (pc : Nat)
    (hj : ∀ k, f (.jump k) = .jump k) :
    fetch (M.map f) pc = f (fetch M pc) := by
  unfold fetch
  rw [List.getElem?_map]
  cases M[pc]? <;> simp [hj]

theorem step_map (M : Program) (f : Instr → Instr) (O O' : Oracle) (b b' : Bool)
    (hj : ∀ k, f (.jump k) = .jump k)
    (he : ∀ c i, execute O b c (f i) = execute O' b' c i) (c : Config) :
    step (M.map f) O b c = step M O' b' c := by
  unfold step
  rw [fetch_map _ _ _ hj, he]

theorem run_withoutQueries (M : Program) (O : Oracle) (r : Path) (c : Config) (t : Nat) :
    run (M.map withoutQueries) O r c t = run M empty r c t := by
  induction t generalizing r c with
  | zero => rfl
  | succ t ih =>
    rw [run, run, step_map M withoutQueries O empty (r 0) (r 0)
      (fun _ => rfl) (by intro a i; cases i <;> rfl), ih]

theorem run_withoutCoins (M : Program) (O : Oracle) (r : Path) (c : Config) (t : Nat) :
    run (M.map withoutCoins) O r c t = run M O zeros c t := by
  induction t generalizing r c with
  | zero => rfl
  | succ t ih =>
    rw [run, run, step_map M withoutCoins O O (r 0) false
      (fun _ => rfl) (by intro a i; cases i <;> rfl), ih]
    rfl

theorem pure_fixed {M : Program} (h : noOracle M) : M.map withoutQueries = M := by
  refine (List.map_congr_left (g := id) ?_).trans (List.map_id _)
  intro i hi
  specialize h i hi
  cases i <;> first | rfl | contradiction

theorem pure_invariant {M : Program} (h : noOracle M) (O : Oracle)
    (r : Path) (c : Config) (t : Nat) : run M O r c t = run M empty r c t := by
  have he := run_withoutQueries M O r c t
  rw [pure_fixed h] at he
  exact he

/-- La igualdad de todas las ejecuciones caracteriza exactamente al oráculo vacío. -/
def SameBehavior (O : Oracle) : Prop :=
  ∀ (M : Program) (x : Word) (t : Nat), det M O x t = det M empty x t

theorem sameBehavior_iff (O : Oracle) : SameBehavior O ↔ O = empty := by
  constructor
  · intro h
    funext x
    have he := congrArg Config.out (h [.reply] x 1)
    exact Option.some.inj he
  · rintro rfl M x t
    rfl

/-- Incluso si se observa solo aceptación definitiva, basta una instrucción. -/
def SameAcceptance (O : Oracle) : Prop :=
  ∀ (M : Program) (x : Word),
    (∃ t, (det M O x t).out = some true) ↔ (∃ t, (det M empty x t).out = some true)

theorem sameAcceptance_iff (O : Oracle) : SameAcceptance O ↔ O = empty := by
  constructor
  · intro h
    funext x
    cases hx : O x with
    | false => rfl
    | true =>
      obtain ⟨t, ht⟩ := (h [.reply] x).mp ⟨1, congrArg some hx⟩
      have e : true = false := out_unique [.reply] empty zeros (start x) t 1 ht rfl
      contradiction
  · rintro rfl M x
    exact Iff.rfl

end Audit.Machine
