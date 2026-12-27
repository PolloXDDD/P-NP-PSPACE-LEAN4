import Audit.Arbitrary.Extension.Complete

/-!
# Finite truth tables for all visible terms

The twelve signs are independent inputs. The positive support function
already determines negative support through an order-reversing duality.
The arguments use predicates to describe finite sets. No large truth
table is evaluated by a trusted external procedure.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation

def Listed (α : Type) : Prop := ∃ xs : List α, ∀ a, a ∈ xs

variable {α β : Type}

def selections : List α → List (List α)
  | [] => [[]]
  | a :: xs =>
    let ys := selections xs
    ys ++ ys.map (a :: ·)

theorem selections_length (xs : List α) : (selections xs).length = 2 ^ xs.length := by
  induction xs with
  | nil => rfl
  | cons _ _ ih => simp [selections,ih,Nat.pow_succ,Nat.mul_two]

theorem select_predicate (xs : List α) (X : α → Prop) :
    ∃ ys, ys ∈ selections xs ∧ ∀ a, a ∈ ys ↔ a ∈ xs ∧ X a := by
  induction xs with
  | nil => exact ⟨[],.head _,by simp⟩
  | cons a xs ih =>
    obtain ⟨ys,h,k⟩ := ih
    by_cases ha : X a
    · refine ⟨a :: ys,List.mem_append.mpr (.inr (List.mem_map_of_mem h)),?_⟩
      intro b
      by_cases e : b = a
      · subst b
        simp [ha]
      · simp [e,k]
    · refine ⟨ys,List.mem_append.mpr (.inl h),?_⟩
      intro b
      by_cases e : b = a
      · subst b
        simp [ha,k]
      · simp [e,k]

theorem listed_predicates (xs : List α) (h : ∀ a, a ∈ xs) :
    ∃ ys : List (α → Prop), ys.length = 2 ^ xs.length ∧ ∀ X, X ∈ ys := by
  refine ⟨(selections xs).map (fun zs a => a ∈ zs),by rw [List.length_map,selections_length],?_⟩
  intro X
  obtain ⟨zs,k,e⟩ := select_predicate xs X
  exact List.mem_map.mpr ⟨zs,k,funext fun a => propext ((e a).trans (and_iff_right (h a)))⟩

theorem Listed.predicates (h : Listed α) : Listed (α → Prop) := by
  obtain ⟨xs,hx⟩ := h
  obtain ⟨ys,_,k⟩ := listed_predicates xs hx
  exact ⟨ys,k⟩

theorem Listed.image (h : Listed α) (f : α → β) (surj : ∀ b, ∃ a, f a = b) :
    Listed β := by
  obtain ⟨xs,hx⟩ := h
  refine ⟨xs.map f,?_⟩
  intro b
  obtain ⟨a,rfl⟩ := surj b
  exact List.mem_map_of_mem (hx a)

theorem Listed.subtype (h : Listed α) (P : α → Prop) : Listed {a // P a} := by
  classical
  obtain ⟨xs,hx⟩ := h
  let f (a : α) := if k : P a then some (⟨a,k⟩ : {z // P z}) else none
  refine ⟨xs.filterMap f,?_⟩
  rintro ⟨a,k⟩
  exact List.mem_filterMap.mpr ⟨a,hx a,by simp [f,k]⟩

theorem rows_covered : ∃ xs : List Row, xs.length = 4096 ∧ ∀ X, X ∈ xs := by
  obtain ⟨xs,e,h⟩ := listed_predicates literals literals_complete
  rw [literals_size.2] at e
  exact ⟨xs,e,h⟩

theorem listed_rows : Listed Row := by
  obtain ⟨xs,_,h⟩ := rows_covered
  exact ⟨xs,h⟩

def values (X : Row) : Values := fun i c => ⟨X (.pos i c),X (.neg i c)⟩

def bits (v : Values) : Row := row (fun i c => (v i c).pos) (fun i c => (v i c).neg)

theorem values_bits (v : Values) : values (bits v) = v := rfl

def dual (X : Row) : Row := row (fun i c => ¬ X (.neg i c)) (fun i c => ¬ X (.pos i c))

theorem dual_dual (X : Row) : dual (dual X) = X := by
  funext a
  cases a <;> exact propext Classical.not_not

def support (p : Term) (X : Row) : Prop := (read (values X) p).pos

theorem duality (p : Term) (X : Row) :
    (read (values X) p).neg ↔ ¬ support p (dual X) := by
  induction p generalizing X with
  | claim => exact Classical.not_not.symm
  | neg a ih =>
    change support a X ↔ ¬ (read (values (dual X)) a).neg
    rw [ih,dual_dual,Classical.not_not]
  | conj a b ih ik =>
    change (read (values X) a).neg ∨ (read (values X) b).neg ↔
      ¬ (support a (dual X) ∧ support b (dual X))
    rw [ih,ik]
    constructor
    · exact fun h k => h.elim (fun e => e k.1) (fun e => e k.2)
    · intro h
      by_cases e : support a (dual X)
      · exact .inr (fun z => h ⟨e,z⟩)
      · exact .inl e

theorem one_table {p q : Term} :
    support p = support q ↔ ∀ v : Values, read v p = read v q := by
  constructor
  · intro e v
    rw [← values_bits v]
    apply Value.ext
    · exact iff_of_eq (congrFun e _)
    · rw [duality,duality,e]
  · intro e
    funext X
    unfold support
    rw [e]

theorem table_valid (Γ : List Term) (p : Term) :
    valid Γ p ↔ ∀ X, (∀ q ∈ Γ, support q X) → support p X :=
  ⟨fun h X => h (values X),fun h v => h (bits v)⟩

end Audit.Arbitrary.Extension
