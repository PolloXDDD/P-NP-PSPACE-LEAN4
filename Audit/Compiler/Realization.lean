import Audit.Compiler.Loop
import Audit.Reduction

/-! Extracción de programas de las pruebas de realizabilidad. -/
namespace Audit.Compiler
open Machine

def returns (pc : Nat) : Program :=
  [.popX (pc+1) (pc+1) (pc+2), .halt false, .halt true]

def decision (c : Cmd) : Program := c.emit 0 c.size ++ returns c.size

theorem return_moves (r : Resource) (O : Oracle) {M : Program} {pc : Nat}
    (h : At M pc (returns pc)) (b : Bool) :
    Moves r M O ⟨pc, [b], [], none⟩ ⟨pc + 1 + b.toNat, [], [], some b⟩ 3 := by
  have h0 : fetch M pc = .popX (pc+1) (pc+1) (pc+2) := h.head
  have h1 : fetch M (pc+1) = .halt false := h.tail.head
  have h2 : fetch M (pc+2) = .halt true := h.tail.tail.head
  have ht : Moves .time M O ⟨pc, [b], [], none⟩ ⟨pc + 1 + b.toNat, [], [], some b⟩ 2 := by
    refine ⟨2, ?_, fun _ => Nat.le_refl _, (fun h => nomatch h)⟩
    cases b <;> simp [run, step, execute, h0, h1, h2]
  exact (ht.from_time r).weaken (by cases r <;> simp [space, Resource.cost])

def answer (c : Cmd) (b : Bool) : Config :=
  ⟨c.size + 1 + b.toNat, [], [], some b⟩

theorem decision_moves {r : Resource} {O : Oracle} {c : Cmd} {x : Word} {b : Bool} {n : Nat}
    (h : Works r O c x b n) :
    Moves r (decision c) O (start x) (answer c b) (n + 3) := by
  have hm := at_self (decision c)
  unfold decision at hm
  have hret := hm.right_emit
  rw [Nat.zero_add] at hret
  exact ((h [] hm.left).thenDo (return_moves r O hret b)).weaken
    (by cases r <;> simp [Resource.join, Resource.cost] <;> omega)

variable {O : Oracle} {L : Language} {f : Word → Bool}

theorem Can.time_decides (h : Can .time O f) (he : ∀ x, f x = true ↔ L x) :
    PWith O L := by
  obtain ⟨c, p, hp⟩ := h
  obtain ⟨q, hq⟩ := (p + 3).poly
  refine ⟨decision c, q, fun x => ?_⟩
  obtain ⟨t, ht, hle, _⟩ := decision_moves (hp x)
  have hh : (det (decision c) O x t).out = some (f x) := congrArg Config.out ht
  have htime : t ≤ q.eval x.length := Nat.le_trans (hle rfl) (hq _)
  unfold det
  rw [run_stable _ _ _ _ _ _ hh htime, ht]
  exact ⟨⟨_, rfl⟩, by simp [answer, he]⟩

theorem Can.space_decides (h : Can .space O f) (he : ∀ x, f x = true ↔ L x) :
    PSPACEWith O L := by
  obtain ⟨c, p, hp⟩ := h
  obtain ⟨q, hq⟩ := (p + 3).poly
  refine ⟨decision c, q, fun x => ?_⟩
  obtain ⟨t, ht, _, hle⟩ := decision_moves (hp x)
  have hh : (det (decision c) O x t).out = some (f x) := congrArg Config.out ht
  have hhalt : Halts (det (decision c) O x t) := ⟨_, hh⟩
  refine ⟨⟨t, hhalt⟩, ?_, ?_⟩
  · intro i
    cases Nat.le_total i t with
    | inl hti => exact Nat.le_trans (hle rfl i hti) (hq _)
    | inr hti =>
      unfold det
      rw [run_stable _ _ _ _ _ _ hh hti]
      exact Nat.le_trans (hle rfl t (Nat.le_refl _)) (hq _)
  · rw [accepts_at_halt hhalt, hh, Option.some.injEq]
    exact he x

def transduce (c : Cmd) : Program := c.emit 0 c.size ++ [.halt false]

theorem Can.reduces {K : Language} {g : Word → Word} (h : Can .time empty g)
    (he : ∀ x, L x ↔ K (g x)) : Reduces L K := by
  obtain ⟨c, p, hp⟩ := h
  obtain ⟨q, hq⟩ := (p + 1).poly
  refine ⟨(transduce c).map withoutQueries, q, g, withoutQueries_pure _, ?_, he⟩
  intro x
  have hm := at_self (transduce c)
  unfold transduce at hm
  have hret := hm.right_emit.head
  rw [Nat.zero_add] at hret
  obtain ⟨t, ht, hle, _⟩ := hp x [] hm.left
  have halt : run (transduce c) empty zeros (start x) (t + 1) =
      ⟨c.size, g x, [], some false⟩ := by
    rw [run_succ]
    unfold transduce start
    rw [show (⟨0, x, [], none⟩ : Config) = (Tapes.atPC ⟨bits x, []⟩ 0) from rfl, ht]
    change execute empty false _ (fetch _ c.size) = _
    rw [hret]
    rfl
  have htime : t+1 ≤ q.eval x.length := Nat.le_trans (Nat.add_le_add_right (hle rfl) 1) (hq _)
  have hh : (det (transduce c) empty x (t+1)).out = some false := congrArg Config.out halt
  unfold det
  rw [run_withoutQueries, run_stable _ _ _ _ _ _ hh htime, halt]
  exact ⟨⟨false, rfl⟩, rfl⟩

end Audit.Compiler
