import Audit.Arbitrary.Refinement.Lower

/-!
# Verified adaptive identification

The greedy rule below maximizes the smaller of the two remaining lists.
Ties are settled in the displayed order. Its optimality here follows from
a checked depth bound and the first-split obstruction. No general claim
about the optimality of greedy search is needed.
-/
namespace Audit.Arbitrary.Refinement
open Probes

universe u

def noneMask : Four := (false,false,false,false)
def firstA : Four := (true,false,false,false)
def secondA : Four := (false,true,false,false)
def firstOrdinary : Four := (false,false,true,false)
def secondOrdinary : Four := (false,false,false,true)

def basic : List Question :=
  [(.neither,noneMask),(.neither,firstA),(.neither,secondA),
   (.npOnly,noneMask),(.npOnly,firstA),(.npOnly,secondA),(.npOnly,firstOrdinary),
   (.both,noneMask),(.both,firstA),(.both,secondA),(.both,firstOrdinary),(.both,secondOrdinary)]

def score (xs : List Code) (q : Question) : Nat :=
  let n := (yes q xs).length
  min n (xs.length - n)

def choose (pool : List Question) (xs : List Code) : Question :=
  (pool.foldl (fun best q =>
    let k := score xs q
    if best.2 < k then (q,k) else best) ((.neither,noneMask),0)).1

/-- The checked Boolean evaluates the entire finite decision tree, including
both branches of every split. -/
def succeeds (pool : List Question) : Nat → List Code → Bool
  | 0, xs => decide (xs.length ≤ 1)
  | n+1, xs =>
    if xs.length ≤ 1 then true else
    let q := choose pool xs
    succeeds pool n (yes q xs) && succeeds pool n (no q xs)

def ResponseIn (xs : List Code) (a : Answer) : Prop :=
  ∃ b ∈ xs, a = b.decode.accepts

theorem singleton_tree (n : Nat) {xs : List Code} (h : xs.length ≤ 1) :
    Identifies n (ResponseIn xs) := by
  apply Identifies.leaf
  rintro _ _ ⟨a,ha,rfl⟩ ⟨b,hb,rfl⟩
  match xs with
  | [] => cases ha
  | [_] => rw [List.mem_singleton.mp ha,List.mem_singleton.mp hb]
  | _ :: _ :: _ => simp at h

theorem succeeds_sound (pool : List Question) (n : Nat) (xs : List Code)
    (h : succeeds pool n xs) : Identifies n (ResponseIn xs) := by
  induction n generalizing xs with
  | zero => exact singleton_tree _ (of_decide_eq_true h)
  | succ n ih =>
    by_cases hx : xs.length ≤ 1
    · exact singleton_tree _ hx
    simp only [succeeds,hx,ite_false] at h
    obtain ⟨hp,hn⟩ := Bool.and_eq_true_iff.mp h
    let q := choose pool xs
    apply Identifies.branch (asQuery q)
    · apply (ih (yes q xs) hp).restrict
      rintro _ ⟨⟨b,hb,rfl⟩,he⟩
      exact ⟨b,List.mem_filter.mpr ⟨hb,(answer_spec q b).mpr he⟩,rfl⟩
    · apply (ih (no q xs) hn).restrict
      rintro _ ⟨⟨b,hb,rfl⟩,he⟩
      have k : ¬ answer q b := fun e => he ((answer_spec q b).mp e)
      exact ⟨b,List.mem_filter.mpr ⟨hb,by simpa using k⟩,rfl⟩

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem first_choice :
    choose basic plainCodes = (.npOnly,firstOrdinary) := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem greedy_ten : succeeds basic 10 plainCodes := by decide +kernel

theorem ten_suffice : Identifies 10 arbitrary.{u} := by
  apply (succeeds_sound basic _ _ greedy_ten).restrict
  exact fun a h => (plain_complete a).mp h

theorem adaptive_iff (n : Nat) :
    (Identifies n arbitrary.{u} ↔ 10 ≤ n) ∧
    (Identifies n quietRegular.{u} ↔ 10 ≤ n) := by
  have h : Identifies n arbitrary.{u} → Identifies n quietRegular.{u} :=
    fun t => t.restrict fun _ => quiet_arbitrary
  exact ⟨⟨fun t => adaptive_lower (h t),ten_suffice.pad⟩,
    ⟨adaptive_lower,fun k => h (ten_suffice.pad k)⟩⟩

end Audit.Arbitrary.Refinement
