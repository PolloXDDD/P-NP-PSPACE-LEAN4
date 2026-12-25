import Audit.Simulation

/-! Tiempo determinista, tiempo no determinista y espacio determinista.
Las cotas son de la forma c · (n+1)^d y no dependen de la entrada ni de la rama. -/
namespace Audit.Machine

structure Poly where
  coeff : Nat
  degree : Nat
  deriving DecidableEq, Repr

def Poly.eval (p : Poly) (n : Nat) : Nat := p.coeff * (n + 1) ^ p.degree
def Poly.inflate (p : Poly) : Poly := ⟨p.coeff + 1, p.degree + 1⟩

theorem Poly.covers (p : Poly) (n : Nat) : n + p.eval n ≤ p.inflate.eval n := by
  have he : (n + 1) ^ p.degree ≤ (n + 1) ^ (p.degree + 1) :=
    Nat.pow_le_pow_right (Nat.succ_pos _) (Nat.le_succ _)
  have hn : n ≤ (n + 1) ^ (p.degree + 1) := by
    have hh := Nat.pow_le_pow_right (Nat.succ_pos n) (Nat.succ_le_succ (Nat.zero_le p.degree))
    rw [Nat.pow_one] at hh
    exact Nat.le_trans (Nat.le_succ n) hh
  simp only [Poly.eval, Poly.inflate, Nat.succ_mul]
  rw [Nat.add_comm n]
  exact Nat.add_le_add (Nat.mul_le_mul_left _ he) hn

def Halts (c : Config) : Prop := ∃ b, c.out = some b

def Accepts (M : Program) (O : Oracle) (x : Word) : Prop :=
  ∃ t, (det M O x t).out = some true

def DTime (O : Oracle) (L : Language) (M : Program) (p : Poly) : Prop :=
  ∀ x, Halts (det M O x (p.eval x.length)) ∧
       ((det M O x (p.eval x.length)).out = some true ↔ L x)

def NTime (O : Oracle) (L : Language) (M : Program) (p : Poly) : Prop :=
  ∀ x, (∀ r, Halts (run M O r (start x) (p.eval x.length))) ∧
       ((∃ r, (run M O r (start x) (p.eval x.length)).out = some true) ↔ L x)

def DSpace (O : Oracle) (L : Language) (M : Program) (p : Poly) : Prop :=
  ∀ x, (∃ t, Halts (det M O x t)) ∧
       (∀ t, space (det M O x t) ≤ p.eval x.length) ∧ (Accepts M O x ↔ L x)

def PWith (O : Oracle) : Class := fun L => ∃ M p, DTime O L M p
def NPWith (O : Oracle) : Class := fun L => ∃ M p, NTime O L M p
def PSPACEWith (O : Oracle) : Class := fun L => ∃ M p, DSpace O L M p

/-- El oráculo vacío se puede compilar sin consultas. -/
def P : Class := PWith empty
def NP : Class := NPWith empty
def PSPACE : Class := PSPACEWith empty

def Included (C D : Class) : Prop := ∀ ⦃L⦄, C L → D L

theorem included_antisymm {C D : Class} (h : Included C D) (k : Included D C) : C = D :=
  funext fun _ => propext ⟨fun hL => h hL, fun hL => k hL⟩

theorem included_trans {C D E : Class} (h : Included C D) (k : Included D E) :
    Included C E := fun _ hL => k (h hL)

theorem P_subset_NP (O : Oracle) : Included (PWith O) (NPWith O) := by
  rintro L ⟨M, p, h⟩
  refine ⟨M.map withoutCoins, p, fun x => ?_⟩
  rcases h x with ⟨ht, ha⟩
  constructor
  · intro r
    rw [run_withoutCoins]
    exact ht
  · constructor
    · rintro ⟨r, hr⟩
      rw [run_withoutCoins] at hr
      exact ha.mp hr
    · intro hx
      exact ⟨zeros, by rw [run_withoutCoins]; exact ha.mpr hx⟩

theorem accepts_at_halt {M : Program} {O : Oracle} {x : Word} {t : Nat}
    (h : Halts (det M O x t)) :
    Accepts M O x ↔ (det M O x t).out = some true := by
  obtain ⟨b, hb⟩ := h
  constructor
  · rintro ⟨s, hs⟩
    rw [out_unique M O zeros (start x) t s hb hs] at hb
    exact hb
  · exact fun ht => ⟨t, ht⟩

theorem time_to_space {M : Program} {O : Oracle} {L : Language} {p : Poly}
    (h : DTime O L M p) : DSpace O L M p.inflate := by
  intro x
  rcases h x with ⟨ht, ha⟩
  refine ⟨⟨_, ht⟩, ?_, (accepts_at_halt ht).trans ha⟩
  intro t
  have bound : ∀ k ≤ p.eval x.length, space (det M O x k) ≤ p.inflate.eval x.length := by
    intro k hk
    have hs := space_run M O zeros (start x) k
    have he : space (start x) = x.length := rfl
    rw [he] at hs
    exact Nat.le_trans hs (Nat.le_trans (Nat.add_le_add_left hk _) (p.covers _))
  cases Nat.le_total t (p.eval x.length) with
  | inl hle => exact bound _ hle
  | inr hle =>
    obtain ⟨b, hb⟩ := ht
    unfold det
    rw [run_stable M O zeros (start x) _ _ hb hle]
    exact bound _ (Nat.le_refl _)

theorem P_subset_PSPACE (O : Oracle) : Included (PWith O) (PSPACEWith O) := by
  rintro L ⟨M, p, h⟩
  exact ⟨M, p.inflate, time_to_space h⟩

theorem P_lift (O : Oracle) {L : Language} (h : P L) :
    ∃ M p, noOracle M ∧ DTime O L M p := by
  obtain ⟨M, p, hM⟩ := h
  refine ⟨M.map withoutQueries, p, withoutQueries_pure _, ?_⟩
  simpa only [DTime, det, run_withoutQueries] using hM

theorem NP_lift (O : Oracle) {L : Language} (h : NP L) :
    ∃ M p, noOracle M ∧ NTime O L M p := by
  obtain ⟨M, p, hM⟩ := h
  exact ⟨M.map withoutQueries, p, withoutQueries_pure _,
    by simpa only [NTime, run_withoutQueries] using hM⟩

theorem PSPACE_lift (O : Oracle) {L : Language} (h : PSPACE L) :
    ∃ M p, noOracle M ∧ DSpace O L M p := by
  obtain ⟨M, p, hM⟩ := h
  exact ⟨M.map withoutQueries, p, withoutQueries_pure _,
    by simpa only [DSpace, Accepts, det, run_withoutQueries] using hM⟩

theorem ordinary_P (L : Language) :
    P L ↔ ∃ M p, noOracle M ∧ DTime empty L M p := by
  constructor
  · exact P_lift empty
  · rintro ⟨M, p, _, h⟩
    exact ⟨M, p, h⟩

theorem ordinary_NP (L : Language) :
    NP L ↔ ∃ M p, noOracle M ∧ NTime empty L M p := by
  constructor
  · exact NP_lift empty
  · rintro ⟨M, p, _, h⟩
    exact ⟨M, p, h⟩

theorem ordinary_PSPACE (L : Language) :
    PSPACE L ↔ ∃ M p, noOracle M ∧ DSpace empty L M p := by
  constructor
  · exact PSPACE_lift empty
  · rintro ⟨M, p, _, h⟩
    exact ⟨M, p, h⟩

theorem oracle_in_P (O : Oracle) : PWith O (language O) := by
  refine ⟨[.reply], ⟨1, 0⟩, fun x => ?_⟩
  change Halts (det [.reply] O x 1) ∧ ((det [.reply] O x 1).out = some true ↔ O x = true)
  rw [reply_spec]
  exact ⟨⟨_, rfl⟩, ⟨fun h => Option.some.inj h, fun h => congrArg some h⟩⟩

end Audit.Machine
