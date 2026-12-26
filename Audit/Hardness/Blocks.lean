import Audit.Hardness.Logic

/-! Bloques de bits dentro de una valoración y representación de configuraciones. -/
namespace Audit.Hardness
open Machine QBF

def tab (n : Nat) (f : Nat → Bool) : Word := (List.range n).map f

@[simp] theorem tab_length (n : Nat) (f : Nat → Bool) : (tab n f).length = n := by simp [tab]

theorem tab_bit {i n : Nat} (hi : i < n) (f : Nat → Bool) : bit (tab n f) i = f i := by
  simp [tab, bit, List.getElem?_map, List.getElem?_range hi]

/-- El bloque de v en el desplazamiento s coincide con toda la palabra w. -/
def Contains (v : Word) (s : Nat) (w : Word) : Prop :=
  ∀ i < w.length, bit v (s+i) = bit w i

def Same (v : Word) (s t n : Nat) : Prop :=
  ∀ i < n, bit v (s+i) = bit v (t+i)

variable {v u w z : Word} {s t n : Nat}

theorem bit_append_left {i : Nat} (hi : i < v.length) : bit (v ++ u) i = bit v i := by
  rw [bit, List.getElem?_append_left hi]; rfl

theorem bit_append_right {i : Nat} (hi : v.length ≤ i) :
    bit (v ++ u) i = bit u (i - v.length) := by
  rw [bit, List.getElem?_append_right hi]; rfl

theorem contains_tab {f : Nat → Bool} :
    Contains v s (tab n f) ↔ ∀ i < n, bit v (s+i) = f i := by
  unfold Contains
  rw [tab_length]
  exact ⟨fun h i hi => (h i hi).trans (tab_bit hi _),
    fun h i hi => (h i hi).trans (tab_bit hi _).symm⟩

theorem contains_append :
    Contains v s (u ++ w) ↔ Contains v s u ∧ Contains v (s + u.length) w := by
  constructor
  · intro h
    constructor
    · intro i hi
      rw [h i (by rw [List.length_append]; omega), bit_append_left hi]
    · intro i hi
      rw [Nat.add_assoc, h _ (by rw [List.length_append]; omega),
        bit_append_right (Nat.le_add_right ..), Nat.add_sub_cancel_left]
  · rintro ⟨ha,hb⟩ i hi
    rw [List.length_append] at hi
    cases Nat.lt_or_ge i u.length with
    | inl hl => rw [bit_append_left hl, ha i hl]
    | inr hr =>
      rw [bit_append_right hr, ← hb _ (by omega)]
      congr 1
      omega

theorem Contains.extend (h : Contains v s w) (hs : s + w.length ≤ v.length) (z : Word) :
    Contains (v ++ z) s w :=
  fun i hi => (bit_append_left (by omega)).trans (h i hi)

theorem contains_new (v u : Word) : Contains (v ++ u) v.length u := by
  intro i _
  rw [bit_append_right (Nat.le_add_right ..), Nat.add_sub_cancel_left]

theorem contains_extension (v u : Word) (h : s = v.length) : Contains (v ++ u) s u :=
  h.symm ▸ contains_new v u

theorem same_of_contains (hs : Contains v s w) (ht : Contains v t w) (hl : w.length = n) :
    Same v s t n :=
  fun i hi => (hs i (by omega)).trans (ht i (by omega)).symm

theorem Same.transfer (he : Same v s t n) (hl : w.length = n) :
    Contains v s w ↔ Contains v t w :=
  ⟨fun h i hi => (he i (by omega)).symm.trans (h i hi),
    fun h i hi => (he i (by omega)).trans (h i hi)⟩

def headerSize (M : Program) := M.length + 2
def blockSize (M : Program) (n : Nat) := headerSize M + 4*n

theorem block_pos (M : Program) (n : Nat) : 0 < blockSize M n := by
  unfold blockSize headerSize
  omega

/-- Dos bits de salida y un indicador por dirección válida del programa.
Un salto inválido queda sin indicador y su transición es la identidad. -/
def control (pc : Nat) (out : Option Bool) : Nat → Bool
  | 0 => out.isSome
  | 1 => out.getD false
  | i+2 => i == pc

def present (x : Word) (i : Nat) : Bool := decide (i < x.length)

def stack (n : Nat) (x : Word) : Word := tab n (present x) ++ tab n (bit x)

def serialize (M : Program) (n : Nat) (c : Config) : Word :=
  tab (headerSize M) (control c.pc c.out) ++ (stack n c.x ++ stack n c.y)

@[simp] theorem stack_length (n : Nat) (x : Word) : (stack n x).length = n + n := by
  simp [stack]

@[simp] theorem serial_length (M : Program) (n : Nat) (c : Config) :
    (serialize M n c).length = blockSize M n := by
  simp [serialize, blockSize]
  omega

def Represents (M : Program) (n : Nat) (v : Word) (s : Nat) (c : Config) : Prop :=
  Contains v s (serialize M n c)

def xPos (M : Program) (s : Nat) := s + headerSize M
def yPos (M : Program) (n s : Nat) := xPos M s + (n+n)

theorem rep_iff {M : Program} {c : Config} :
    Represents M n v s c ↔
    (∀ i < headerSize M, bit v (s+i) = control c.pc c.out i) ∧
    Contains v (xPos M s) (stack n c.x) ∧ Contains v (yPos M n s) (stack n c.y) := by
  rw [Represents, serialize, contains_append, contains_append, contains_tab, tab_length, stack_length]
  exact Iff.rfl

theorem stack_iff {x : Word} :
    Contains v s (stack n x) ↔
    (∀ i < n, bit v (s+i) = present x i) ∧
    (∀ i < n, bit v (s+n+i) = bit x i) := by
  rw [stack, contains_append, contains_tab, contains_tab, tab_length]

theorem out_bit {M : Program} {c : Config} (h : Represents M n v s c) :
    bit v (s+1) = c.out.getD false :=
  (rep_iff.mp h).1 1 (by unfold headerSize; omega)

end Audit.Hardness
