import Audit.Hardness.Blocks

/-! Fórmulas locales para escribir bits y desplazar las pilas. -/
namespace Audit.Hardness
open Machine QBF

def assign (n t : Nat) (f : Nat → Matrix) : Matrix :=
  every (fun i => equalBit (.var (t+i)) (f i)) n

def copy (n s t : Nat) := assign n t (fun i => .var (s+i))
def setBits (n t : Nat) (f : Nat → Bool) := assign n t (fun i => literal (f i))

variable {v x : Word} {n s t k : Nat} {f : Nat → Matrix} {g : Nat → Bool}

theorem eval_assign :
    eval v (assign n t f) = true ↔ ∀ i < n, bit v (t+i) = eval v (f i) := by
  unfold assign
  rw [eval_every]
  exact ⟨fun h i hi => eval_equal.mp (h i hi),fun h i hi => eval_equal.mpr (h i hi)⟩

theorem eval_copy : eval v (copy n s t) = true ↔ Same v t s n := eval_assign

theorem eval_setBits :
    eval v (setBits n t g) = true ↔ ∀ i < n, bit v (t+i) = g i := by
  rw [setBits, eval_assign]
  simp only [eval_lit]

theorem scope_assign (hk : 0 < k) (ht : t+n ≤ k) (hf : ∀ i < n, wellScoped k (f i)) :
    wellScoped k (assign n t f) :=
  scope_every hk fun i hi => scope_equal (show t+i < k by omega) (hf i hi)

theorem scope_copy (hk : 0 < k) (hs : s+n ≤ k) (ht : t+n ≤ k) :
    wellScoped k (copy n s t) :=
  scope_assign hk ht (fun i hi => show s+i < k by omega)

theorem scope_setBits (hk : 0 < k) (ht : t+n ≤ k) :
    wellScoped k (setBits n t g) :=
  scope_assign hk ht fun _ _ => scope_lit hk _

inductive Action where
  | keep
  | push (b : Bool)
  | pop

def applyAction (a : Action) (x : Word) : Word :=
  match a with
  | .keep => x
  | .push b => b::x
  | .pop => x.tail

def field (mask : Bool) (x : Word) (i : Nat) : Bool :=
  if mask then present x i else bit x i

def shifted (a : Action) (mask : Bool) (n s i : Nat) : Matrix :=
  match a with
  | .keep => .var (s+i)
  | .push b => if i == 0 then literal (mask || b) else .var (s+(i-1))
  | .pop => if i+1 < n then .var (s+(i+1)) else literal false

theorem field_end (mask : Bool) {i : Nat} (h : x.length ≤ i) : field mask x i = false := by
  cases mask <;> simp [field, present, bit, Nat.not_lt.mpr h]

theorem field_pop (mask : Bool) (x : Word) (i : Nat) :
    field mask x.tail i = field mask x (i+1) := by
  cases x <;> cases mask <;> simp [field, present, bit] <;> rfl

theorem field_push (mask b : Bool) (x : Word) (i : Nat) :
    field mask (b::x) (i+1) = field mask x i := by
  cases mask <;> simp [field, present, bit]

theorem eval_shifted (a : Action) (mask : Bool) (h : ∀ i < n, bit v (s+i) = field mask x i)
    (hx : x.length ≤ n) (i : Nat) (hi : i < n) :
    eval v (shifted a mask n s i) = field mask (applyAction a x) i := by
  cases a with
  | keep => exact h i hi
  | push b =>
    cases i with
    | zero =>
      change eval v (literal (mask || b)) = _
      rw [eval_lit]
      cases mask <;> simp [field, applyAction, bit, present]
    | succ i =>
      rw [applyAction, field_push]
      exact h i (by omega)
  | pop =>
    rw [shifted, applyAction, field_pop]
    split
    · exact h _ (by assumption)
    · rw [eval_lit, field_end mask (by omega)]

theorem scope_shifted (a : Action) (mask : Bool) (hk : 0 < k) (hs : s+n ≤ k)
    (i : Nat) (hi : i < n) : wellScoped k (shifted a mask n s i) := by
  cases a <;> simp only [shifted]
  all_goals first | (unfold wellScoped; omega) |
    (split <;> first | exact scope_lit hk _ | (unfold wellScoped; omega))

def action (a : Action) (n s t : Nat) : Matrix :=
  .conj (assign n t (shifted a true n s)) (assign n (t+n) (shifted a false n (s+n)))

theorem eval_action (a : Action) (h : Contains v s (stack n x)) (hx : x.length ≤ n) :
    eval v (action a n s t) = true ↔ Contains v t (stack n (applyAction a x)) := by
  obtain ⟨hm,hd⟩ := stack_iff.mp h
  rw [action, eval_conj, eval_assign, eval_assign, stack_iff]
  have hm' : ∀ i < n, eval v (shifted a true n s i) = present (applyAction a x) i :=
    eval_shifted a true hm hx
  have hd' : ∀ i < n, eval v (shifted a false n (s+n) i) = bit (applyAction a x) i :=
    eval_shifted a false hd hx
  constructor <;> rintro ⟨ha,hb⟩
  · exact ⟨fun i hi => (ha i hi).trans (hm' i hi),fun i hi => (hb i hi).trans (hd' i hi)⟩
  · exact ⟨fun i hi => (ha i hi).trans (hm' i hi).symm,
      fun i hi => (hb i hi).trans (hd' i hi).symm⟩

theorem scope_action (a : Action) (hk : 0 < k) (hs : s+n+n ≤ k) (ht : t+n+n ≤ k) :
    wellScoped k (action a n s t) :=
  ⟨scope_assign hk (by omega) (scope_shifted _ _ hk (by omega)),
   scope_assign hk ht (scope_shifted _ _ hk hs)⟩

def update (M : Program) (n s t pc : Nat) (out : Option Bool) (ax ay : Action) : Matrix :=
  .conj (setBits (headerSize M) t (control pc out)) (.conj
    (action ax n (xPos M s) (xPos M t))
    (action ay n (yPos M n s) (yPos M n t)))

theorem eval_update {M : Program} {c : Config} (h : Represents M n v s c)
    (hs : space c ≤ n) (pc : Nat) (out : Option Bool) (ax ay : Action) :
    eval v (update M n s t pc out ax ay) = true ↔
      Represents M n v t ⟨pc,applyAction ax c.x,applyAction ay c.y,out⟩ := by
  obtain ⟨_,hx,hy⟩ := rep_iff.mp h
  unfold space at hs
  rw [update, eval_conj, eval_conj, eval_setBits,
    eval_action ax hx (by omega), eval_action ay hy (by omega), rep_iff]

theorem scope_update {M : Program} (hk : 0 < k)
    (hs : s + blockSize M n ≤ k) (ht : t + blockSize M n ≤ k)
    (pc : Nat) (out : Option Bool) (ax ay : Action) :
    wellScoped k (update M n s t pc out ax ay) := by
  unfold blockSize at hs ht
  exact ⟨scope_setBits hk (by omega),
    scope_action _ hk (by unfold xPos; omega) (by unfold xPos; omega),
    scope_action _ hk (by unfold yPos xPos; omega) (by unfold yPos xPos; omega)⟩

end Audit.Hardness
