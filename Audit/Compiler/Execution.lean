import Audit.Compiler.Code

/-! Corrección local de los fragmentos para el ejecutor `Machine.run`.
Los tiempos se suman. Los máximos de uso de las dos pilas se combinan por máximo. -/
namespace Audit.Compiler
open Machine

inductive Resource where | time | space

def Resource.join : Resource → Nat → Nat → Nat
  | .time => fun a b => a + b
  | .space => fun a b => max a b

def Resource.cost : Resource → Nat → Nat → Nat
  | .time, _, t => t
  | .space, n, t => n + t

def Moves (r : Resource) (M : Program) (O : Oracle) (a b : Config) (k : Nat) : Prop :=
  ∃ t, run M O zeros a t = b ∧ (r = .time → t ≤ k) ∧
       (r = .space → ∀ j ≤ t, space (run M O zeros a j) ≤ k)

def Exec (r : Resource) (O : Oracle) (c : Cmd) (a b : Tapes) (n : Nat) : Prop :=
  ∀ ⦃M pc k⦄, At M pc (c.emit pc k) → Moves r M O (a.atPC pc) (b.atPC k) n

variable {r : Resource} {O : Oracle} {M : Program} {a b c : Config} {m n k : Nat}

theorem Moves.weaken (h : Moves r M O a b m) (hle : m ≤ n) : Moves r M O a b n := by
  obtain ⟨t, he, ht, hs⟩ := h
  exact ⟨t, he, fun hr => Nat.le_trans (ht hr) hle,
    fun hr j hj => Nat.le_trans (hs hr j hj) hle⟩

theorem Moves.thenDo (h : Moves r M O a b m) (h' : Moves r M O b c n) :
    Moves r M O a c (r.join m n) := by
  obtain ⟨u, hu, htu, hsu⟩ := h
  obtain ⟨v, hv, htv, hsv⟩ := h'
  refine ⟨u + v, ?_, ?_, ?_⟩
  · rw [run_add, hu]
    exact hv
  · rintro rfl
    exact Nat.add_le_add (htu rfl) (htv rfl)
  · rintro rfl j hj
    cases Nat.le_total j u with
    | inl hle => exact Nat.le_trans (hsu rfl _ hle) (Nat.le_max_left ..)
    | inr hle =>
      obtain ⟨w, rfl⟩ := Nat.exists_eq_add_of_le hle
      rw [run_add, hu]
      exact Nat.le_trans (hsv rfl w (by omega)) (Nat.le_max_right ..)

theorem Moves.from_time (h : Moves .time M O a b m) (r : Resource) :
    Moves r M O a b (r.cost (space a) m) := by
  obtain ⟨t, he, ht, _⟩ := h
  refine ⟨t, he, ?_, ?_⟩
  · rintro rfl; exact ht rfl
  · rintro rfl j hj
    exact Nat.le_trans (space_run ..) (Nat.add_le_add_left (Nat.le_trans hj (ht rfl)) _)

theorem moves_step (r : Resource) (h : step M O false a = b) :
    Moves r M O a b (r.cost (space a) 1) :=
  Moves.from_time ⟨1, h, fun _ => Nat.le_refl _, fun h => nomatch h⟩ r

variable {s u v w : Tapes} {d e : Cmd} {t : Test} {o : Option Bool}
  {f : Option Bool → Cmd} {again : Option Bool → Bool}

theorem Exec.weaken (h : Exec r O d s u m) (hle : m ≤ n) : Exec r O d s u n :=
  fun _ _ _ ha => (h ha).weaken hle

theorem Exec.from_time (h : Exec .time O d s u m) (r : Resource) :
    Exec r O d s u (r.cost s.size m) := fun _ _ _ ha => (h ha).from_time r

theorem Exec.seq (h : Exec r O d s u m) (h' : Exec r O e u v n) :
    Exec r O (.seq d e) s v (r.join m n) := by
  intro M pc k ha
  rw [Cmd.emit] at ha
  exact (h ha.left).thenDo (h' ha.right_emit)

theorem skip_exec (O : Oracle) (s : Tapes) : Exec .time O .skip s s 1 := by
  intro M pc k ha
  apply moves_step
  change execute O false _ (fetch M pc) = _
  rw [Cmd.emit] at ha
  rw [ha.head]
  rfl

theorem push_exec (O : Oracle) (s : Tapes) (side : Side) (b : Bool) :
    Exec .time O (.push side b) s (side.push b s) 1 := by
  intro M pc k ha
  apply moves_step
  change execute O false _ (fetch M pc) = _
  rw [Cmd.emit] at ha
  rw [ha.head]
  cases side <;> rfl

theorem move_branch {pc : Nat} (h : At M pc ((Cmd.branch t again f).emit pc k))
    (read : t.read O s = (o, u)) (r : Resource) :
    Moves r M O (s.atPC pc) (u.atPC (Cmd.addr f pc o)) (r.cost s.size 1) := by
  apply moves_step
  change execute O false _ (fetch M pc) = _
  rw [Cmd.emit] at h
  rw [h.head, test_step, read]

theorem exit_exec (read : t.read O s = (o, u)) (exit : again o = false)
    (h : Exec r O (f o) u v n) :
    Exec r O (.branch t again f) s v (r.join (r.cost s.size 1) n) := by
  intro M pc k ha
  have hb := ha.body o
  simp [exit] at hb
  exact (move_branch ha read r).thenDo (h hb)

theorem repeat_exec (read : t.read O s = (o, u)) (more : again o = true)
    (h : Exec r O (f o) u v n) (h' : Exec r O (.branch t again f) v w m) :
    Exec r O (.branch t again f) s w (r.join (r.cost s.size 1) (r.join n m)) := by
  intro M pc k ha
  have hb := ha.body o
  simp [more] at hb
  exact (move_branch ha read r).thenDo ((h hb).thenDo (h' ha))

end Audit.Compiler
