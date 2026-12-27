import Audit.Arbitrary.Refinement.Questions

/-!
# The first split rules out nine adaptive probes

A binary tree with nine levels has enough leaves for 479 outcomes.
Every legal first question nevertheless leaves at least 259 on one branch.
This argument also handles arbitrary group questions and the subclass
with both article outputs known in advance to be absent.
-/
namespace Audit.Arbitrary.Refinement
open Probes

universe u

def obstructed (xs : List Code) (limit : Nat) : Bool :=
  questions.all fun q =>
    let n := (yes q xs).length
    decide (limit < n ∨ limit + n < xs.length)

theorem obstructed_spec {xs : List Code} {limit : Nat} :
    obstructed xs limit ↔
      ∀ q, limit < (yes q xs).length ∨ limit < (no q xs).length := by
  simp only [obstructed,List.all_eq_true,decide_eq_true_eq,mem_questions,true_implies]
  constructor <;> intro h q <;> specialize h q <;> have eq := sizes q xs <;> omega

theorem first_split {xs : List Code} {C : Answer → Prop} {n : Nat}
    (hd : xs.Nodup) (hw : Within xs C) (many : 1 < xs.length)
    (h : obstructed xs (2 ^ n)) : ¬ Identifies (n+1) C := by
  intro tree
  cases tree with
  | leaf k => exact (Nat.not_le_of_lt many) (leaf_bound k hd hw)
  | branch q hp hn =>
    rcases obstructed_spec.mp h (pack q) with k | k
    · exact (Nat.not_le_of_lt k) (capacity hp _ (hd.sublist List.filter_sublist) (within_yes hw q))
    · exact (Nat.not_le_of_lt k) (capacity hn _ (hd.sublist List.filter_sublist) (within_no hw q))

theorem Identifies.pad {C : Answer → Prop} {n m : Nat}
    (h : Identifies n C) (k : n ≤ m) : Identifies m C := by
  induction k with
  | refl => exact h
  | step _ ih =>
    exact .branch (.neither,permissive) (ih.restrict (fun _ e => e.1))
      (ih.restrict (fun _ e => e.1))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem sharp_first : obstructed plainCodes 258 ∧
    (yes (.npOnly,false,false,true,false) plainCodes).length = 259 := by decide +kernel

theorem unbalanced : obstructed plainCodes 256 := by
  apply obstructed_spec.mpr
  intro q
  have h := obstructed_spec.mp sharp_first.1 q
  omega

theorem nine_impossible : ¬ Identifies 9 quietRegular.{u} := by
  apply first_split (xs := plainCodes) (n := 8) (unique_codes false false).1
  · exact fun b hb => (quiet_iff _).mpr ((plain_answers b).mp hb)
  · rw [policy_counts.1]; decide
  · exact unbalanced

theorem adaptive_lower {n : Nat} (h : Identifies n quietRegular.{u}) : 10 ≤ n :=
  Classical.byContradiction fun k => nine_impossible.{u} (h.pad (by omega))

end Audit.Arbitrary.Refinement
