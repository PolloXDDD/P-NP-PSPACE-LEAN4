import Audit.Hierarchy.Memory
import Audit.Compiler.Loop

/-! Fragmentos que gastan a lo sumo k·(n+1) celdas, con n igual a
la longitud codificada de su entrada. No se impone cota de tiempo. -/
namespace Audit.Hierarchy
open Machine Compiler

variable {α β γ δ : Type} [Data α] [Data β] [Data γ] [Data δ] {O : Oracle}

def Linear (O : Oracle) (f : α → β) : Prop :=
  ∃ c : Cmd, ∃ k : Nat, ∀ a, Works .space O c a (f a) (k * (width a + 1))

theorem fromTime {f : α → β} (c : Cmd) (k : Nat)
    (h : ∀ a, Works .time O c a (f a) (k * (width a + 1))) : Linear O f :=
  ⟨c,k+1,fun a => ((h a).from_time .space).weaken (by rw [Nat.succ_mul]; omega)⟩

theorem Linear.output {f : α → β} (h : Linear O f) :
    ∃ k : Nat, ∀ a, width (f a) ≤ k * (width a + 1) := by
  obtain ⟨_,k,hk⟩ := h
  exact ⟨k+1,fun a => Nat.le_trans (hk a).output (by rw [Nat.succ_mul]; omega)⟩

theorem Linear.comp {f : α → β} {g : β → γ} (hg : Linear O g) (hf : Linear O f) :
    Linear O (fun a => g (f a)) := by
  obtain ⟨c,k,hk⟩ := hf
  obtain ⟨d,j,hj⟩ := hg
  refine ⟨.seq c d,k+j*(k+1),fun a => ((hk a).seq (hj (f a))).weaken ?_⟩
  rw [Nat.add_mul,Nat.mul_assoc, Nat.succ_mul]
  exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (by have := (hk a).output; omega)) _

theorem Linear.pair {f : α → β} {g : α → γ} (hf : Linear O f) (hg : Linear O g) :
    Linear O (fun a => (f a,g a)) := by
  obtain ⟨c,k,hk⟩ := hf
  obtain ⟨d,j,hj⟩ := hg
  refine ⟨pairCmd c d,50*(k+j+1),fun a => (pair_space (hk a) (hj a)).weaken ?_⟩
  rw [Nat.mul_assoc,Nat.succ_mul (k+j),Nat.add_mul k j]
  omega

theorem Linear.congr {f g : α → β} (h : Linear O f) (he : ∀ x, f x = g x) : Linear O g :=
  funext he ▸ h

theorem Linear.recode {f : α → β} (h : Linear O f) {i : γ → α} {g : γ → δ}
    (hi : ∀ x, bits (i x) = bits x) (ho : ∀ x, bits (f (i x)) = bits (g x)) :
    Linear O g := by
  obtain ⟨c,k,hk⟩ := h
  refine ⟨c,k,fun a y => ?_⟩
  have hh := hk (i a) y
  unfold width at hh
  rw [hi,ho] at hh
  exact hh

theorem lin_id : Linear O (fun a : α => a) := by
  apply fromTime .skip 1
  exact fun _ _ => (skip_exec ..).weaken (by simp [Resource.cost])

theorem lin_bits : Linear O (fun x : α => bits x) :=
  (lin_id (α := α)).recode (i := id) (fun _ => rfl) (fun _ => rfl)

theorem Linear.decode {f : α → Word} {g : α → β} (h : Linear O f)
    (he : ∀ a, f a = bits (g a)) : Linear O g :=
  h.recode (i := id) (fun _ => rfl) he

theorem lin_const (b : β) : Linear O (fun _ : α => b) := by
  apply fromTime (.seq (clear .x) (writeWord (bits b))) (width b + 3)
  intro a y
  apply ((clear_exec O .x (bits a) y).seq (writeWord_exec ..)).weaken
  simp only [Resource.cost,Resource.join,width,Nat.add_mul,Nat.mul_succ]
  omega

theorem lin_fst : Linear O (fun z : α × β => z.1) := by
  apply fromTime first 8
  rintro ⟨a,b⟩ y
  apply (first_exec O (bits a) (bits b) y).weaken
  rw [width_pair]
  simp only [Resource.cost,width]
  omega

theorem lin_snd : Linear O (fun z : α × β => z.2) := by
  apply fromTime (discard .x) 3
  rintro ⟨a,b⟩ y
  apply (discard_exec O .x (bits a) (bits b) y).weaken
  change _ ≤ 3 * (width (a,b)+1)
  rw [width_pair]
  unfold width
  omega

theorem Linear.fst {f : α → β × γ} (h : Linear O f) : Linear O (fun a => (f a).1) :=
  lin_fst.comp h

theorem Linear.snd {f : α → β × γ} (h : Linear O f) : Linear O (fun a => (f a).2) :=
  lin_snd.comp h

theorem lin_select {g h : α → β} (hg : Linear O g) (hh : Linear O h) :
    Linear O (fun z : Bool × α => if z.1 then g z.2 else h z.2) := by
  obtain ⟨c,k,hk⟩ := hg
  obtain ⟨d,j,hj⟩ := hh
  refine ⟨selectCmd c d,k+j+4,?_⟩
  rintro ⟨b,a⟩ y
  have ht : Exec .space O (if b then c else d) ⟨bits a,y⟩ ⟨bits (if b then g a else h a),y⟩
      (Resource.space.cost y.length ((k+j)*(width a+1))) := by
    cases b
    · exact ((hj a).weaken (Nat.mul_le_mul_right _ (Nat.le_add_left ..))) y
    · exact ((hk a).weaken (Nat.mul_le_mul_right _ (Nat.le_add_right ..))) y
  apply (select_exec ht).weaken
  have hl : width a ≤ width (b,a) := by simp
  have hm := Nat.mul_le_mul_left (k+j) (Nat.add_le_add_right hl 1)
  rw [Nat.add_mul (k+j) 4]
  simp only [Resource.cost,width] at *
  omega

theorem Linear.cond {f : γ → Bool} {g h : γ → β} (hf : Linear O f) (hg : Linear O g)
    (hh : Linear O h) : Linear O (fun x => if f x then g x else h x) :=
  (lin_select hg hh).comp (hf.pair lin_id)

theorem Linear.not {f : α → Bool} (h : Linear O f) : Linear O (fun x => !(f x)) :=
  (h.cond (lin_const false) (lin_const true)).congr (by intro x; cases f x <;> rfl)

theorem Linear.and {f g : α → Bool} (h : Linear O f) (k : Linear O g) :
    Linear O (fun x => f x && g x) :=
  (h.cond k (lin_const false)).congr (by intro x; cases f x <;> rfl)

theorem Linear.or {f g : α → Bool} (h : Linear O f) (k : Linear O g) :
    Linear O (fun x => f x || g x) :=
  (h.cond (lin_const true) k).congr (by intro x; cases f x <;> rfl)

end Audit.Hierarchy
