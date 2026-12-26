import Audit.Compiler.Bounds
import Audit.Compiler.Copy

/-!
Una función es realizable si un fragmento finito opera sobre sus
codificaciones y respeta una cota polinómica uniforme. Las demostraciones
siguientes componen código para la máquina original, sin cambiar su coste.
-/
namespace Audit.Compiler
open Machine

class Data (α : Type) where
  bits : α → Word

export Data (bits)

variable {α β γ δ : Type} [Data α] [Data β] [Data γ] [Data δ]

instance : Data Word := ⟨id⟩
instance : Data Bool := ⟨fun b => [b]⟩
instance : Data Nat := ⟨fun n => List.replicate n false⟩
instance : Data (α × β) := ⟨fun x => pack (bits x.1) (bits x.2)⟩

def width (a : α) : Nat := (bits a).length

@[simp] theorem bits_word (x : Word) : bits x = x := rfl
@[simp] theorem width_word (x : Word) : width x = x.length := rfl
@[simp] theorem width_bool (b : Bool) : width b = 1 := rfl
@[simp] theorem width_nat (n : Nat) : width n = n := List.length_replicate
@[simp] theorem width_pair (a : α) (b : β) :
    width (a, b) = 2 * width a + 1 + width b := pack_length _ _

def Works (r : Resource) (O : Oracle) (c : Cmd) (a : α) (b : β) (n : Nat) : Prop :=
  ∀ y, Exec r O c ⟨bits a, y⟩ ⟨bits b, y⟩ (r.cost y.length n)

def Can (r : Resource) (O : Oracle) (f : α → β) : Prop :=
  ∃ c : Cmd, ∃ p : Bound, ∀ a, Works r O c a (f a) (p (width a))

variable {r : Resource} {O : Oracle} {c d : Cmd} {m n k : Nat} {a : α} {b : β} {g : γ}

theorem Works.weaken (h : Works r O c a b m) (hle : m ≤ n) : Works r O c a b n := by
  intro y
  exact (h y).weaken (by cases r <;> simp [Resource.cost, hle])

theorem Works.from_time (h : Works .time O c a b m) (r : Resource) :
    Works r O c a b (width a + m) := by
  intro y
  exact ((h y).from_time r).weaken
    (by cases r <;> simp only [Resource.cost, Tapes.size, width] <;> omega)

theorem Works.output (h : Works r O c a b m) : width b ≤ width a + m := by
  let M := c.emit 0 0
  obtain ⟨t, he, ht, hs⟩ := h [] (at_self M)
  cases r with
  | time =>
    have hb := space_run M O zeros (Tapes.atPC ⟨bits a, []⟩ 0) t
    rw [he] at hb
    exact Nat.le_trans hb (Nat.add_le_add_left (ht rfl) _)
  | space =>
    specialize hs rfl t (Nat.le_refl t)
    rw [he] at hs
    exact Nat.le_trans (show width b ≤ m by simpa [space, Tapes.atPC, Resource.cost, width] using hs)
      (Nat.le_add_left ..)

theorem Works.seq (h : Works r O c a b m) (h' : Works r O d b g n) :
    Works r O (.seq c d) a g (m + n) := by
  intro y
  exact ((h y).seq (h' y)).weaken (by cases r <;> simp only [Resource.cost, Resource.join] <;> omega)

theorem Can.of_time {f : α → β} (h : Can .time O f) (r : Resource) : Can r O f := by
  obtain ⟨c, p, hp⟩ := h
  exact ⟨c, arg + p, fun a => (hp a).from_time r⟩

theorem Can.output {f : α → β} (h : Can r O f) :
    ∃ p : Bound, ∀ a, width (f a) ≤ p (width a) := by
  obtain ⟨c, p, hp⟩ := h
  exact ⟨arg + p, fun a => (hp a).output⟩

theorem Can.comp {f : α → β} {g : β → γ} (hg : Can r O g) (hf : Can r O f) :
    Can r O (fun x => g (f x)) := by
  obtain ⟨c, p, hp⟩ := hf
  obtain ⟨d, q, hq⟩ := hg
  exact ⟨.seq c d, p + q.after (arg + p), fun a =>
    (hp a).seq ((hq _).weaken (q.mono (hp a).output))⟩

theorem Can.congr {f g : α → β} (h : Can r O f) (he : ∀ x, f x = g x) : Can r O g :=
  funext he ▸ h

theorem can_id : Can r O (fun x : α => x) := by
  apply Can.of_time
  exact ⟨.skip, 1, fun _ _ => skip_exec ..⟩

def writeWord : Word → Cmd
  | [] => .skip
  | b :: w => .seq (writeWord w) (.push .x b)

theorem writeWord_exec (O : Oracle) (w y : Word) :
    Exec .time O (writeWord w) ⟨[], y⟩ ⟨w, y⟩ (w.length + 1) := by
  induction w with
  | nil => exact skip_exec ..
  | cons b w ih => exact ih.seq (push_exec O _ .x b)

theorem can_const (b : β) : Can r O (fun _ : α => b) := by
  apply Can.of_time
  exact ⟨.seq (clear .x) (writeWord (bits b)), 2 * arg + 2 + num (width b + 1),
    fun a y => (clear_exec O .x (bits a) y).seq (writeWord_exec ..)⟩

theorem can_fst : Can r O (fun z : α × β => z.1) := by
  apply Can.of_time
  refine ⟨first, 8 * arg + 8, ?_⟩
  rintro ⟨a, b⟩ y
  apply (first_exec O (bits a) (bits b) y).weaken
  change _ ≤ 8 * width (a, b) + 8
  rw [width_pair]
  unfold width
  omega

theorem can_snd : Can r O (fun z : α × β => z.2) := by
  apply Can.of_time
  refine ⟨discard .x, 3 * arg + 2, ?_⟩
  rintro ⟨a, b⟩ y
  apply (discard_exec O .x (bits a) (bits b) y).weaken
  change _ ≤ 3 * width (a, b) + 2
  rw [width_pair]
  unfold width
  omega

theorem Can.fst {f : α → β × γ} (h : Can r O f) : Can r O (fun a => (f a).1) :=
  can_fst.comp h

theorem Can.snd {f : α → β × γ} (h : Can r O f) : Can r O (fun a => (f a).2) :=
  can_snd.comp h

def pairCmd (c d : Cmd) : Cmd :=
  .seq save (.seq c (.seq swap (.seq d (move .y true true))))

theorem Works.pair (h : Works r O c a b m) (h' : Works r O d a g n) :
    Works r O (pairCmd c d) a (b, g)
      (copyCost (width a) + copyCost (width b + width a) + 12 * (width a + width b + width g) +
        m + n + 10) := by
  intro y
  have h1 := (save_exec O (bits a) y).from_time r
  have h2 := h (pack (bits a).reverse y)
  have h3 := (swap_exec O (bits b) (bits a) y).from_time r
  have h4 := h' (pack (bits b).reverse y)
  have h5 := (finish_pair O (bits b) (bits g) y).from_time r
  apply (h1.seq (h2.seq (h3.seq (h4.seq h5)))).weaken
  cases r <;> simp only [Resource.cost, Resource.join, Tapes.size, pack_length,
    List.length_reverse, width] <;> omega

theorem Can.pair {f : α → β} {g : α → γ} (hf : Can r O f) (hg : Can r O g) :
    Can r O (fun a => (f a, g a)) := by
  obtain ⟨c, p, hp⟩ := hf
  obtain ⟨d, q, hq⟩ := hg
  let u := arg + p
  let v := arg + q
  refine ⟨pairCmd c d, copyBound + copyBound.after (u + arg) + 12 * (arg + u + v) + p + q + 10, ?_⟩
  intro a
  apply ((hp a).pair (hq a)).weaken
  have hu : width (f a) ≤ u (width a) := (hp a).output
  have hv : width (g a) ≤ v (width a) := (hq a).output
  have hc : copyCost (width (f a) + width a) ≤ copyBound (u (width a) + width a) :=
    copyBound.mono (Nat.add_le_add_right hu _)
  change _ ≤ copyCost (width a) + copyBound (u (width a) + width a) +
    12 * (width a + u (width a) + v (width a)) + p (width a) + q (width a) + 10
  omega

end Audit.Compiler
