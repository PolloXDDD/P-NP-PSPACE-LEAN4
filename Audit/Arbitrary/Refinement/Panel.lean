import Audit.Arbitrary.Refinement.Search

/-!
# Certificates for fixed and adaptive bounds on a finite response class

For a lower bound on a fixed list, choose pairs of realizable responses
so that every question separates at most one pair. For an upper bound,
check that the answer vectors separate all codes. Neither argument
restricts the questions permitted to a competing strategy.
-/
namespace Audit.Arbitrary.Refinement
open Probes

variable {xs : List Code} {C : Answer → Prop}

def Separates (xs : List Code) (qs : List Question) : Bool :=
  xs.all fun b => xs.all fun c => b == c ||
    qs.any fun q => answer q b != answer q c

theorem fixed_upper {qs : List Question} (h : Separates xs qs)
    (sub : ∀ a, C a → ResponseIn xs a) : Determines C (qs.map asQuery) := by
  intro a b ha hb he q
  obtain ⟨i,hi,rfl⟩ := sub _ ha
  obtain ⟨j,hj,rfl⟩ := sub _ hb
  have k := List.all_eq_true.mp (List.all_eq_true.mp h i hi) j hj
  rcases Bool.or_eq_true_iff.mp k with e | e
  · rw [beq_iff_eq.mp e]
  · obtain ⟨p,hp,hne⟩ := List.any_eq_true.mp e
    have eq := he _ (List.mem_map_of_mem hp)
    exact (bne_iff_ne.mp hne (Bool.coe_iff_coe.mp
      ((answer_spec p i).trans (eq.trans (answer_spec p j).symm)))).elim

abbrev Pair := Code × Code

def hits (ws : List Pair) (q : Question) :=
  ws.filter (fun w => answer q w.1 != answer q w.2)

def Packing (xs : List Code) (ws : List Pair) : Bool :=
  (ws.all fun w => xs.contains w.1 && xs.contains w.2 && w.1 != w.2) &&
  (questions.all fun q => decide ((hits ws q).length ≤ 1))

noncomputable def assigned (ws : List Pair) (q : Query) : Pair :=
  (hits ws (pack q)).headD (⟨none,none,none⟩,⟨none,none,none⟩)

theorem only_hit {ws : List Pair} (hc : Packing xs ws)
    {q : Query} {w : Pair} (h : w ∈ hits ws (pack q)) : assigned ws q = w := by
  have hn := of_decide_eq_true
    (List.all_eq_true.mp (Bool.and_eq_true_iff.mp hc).2 _ (mem_questions (pack q)))
  unfold assigned
  generalize hits ws (pack q) = ys at h hn ⊢
  match ys with
  | [] => cases h
  | [_] => exact (List.mem_singleton.mp h).symm
  | _ :: _ :: _ => simp at hn

theorem fixed_lower {ws : List Pair} (hc : Packing xs ws) (hd : ws.Nodup)
    (hw : Within xs C) {qs : List Query} (h : Determines C qs) :
    ws.length ≤ qs.length := by
  have sub : ws ⊆ qs.map (assigned ws) := by
    intro w hm
    obtain ⟨⟨ha,hb⟩,hne⟩ := by
      have k := List.all_eq_true.mp (Bool.and_eq_true_iff.mp hc).1 w hm
      simpa only [Bool.and_eq_true,List.contains_iff_mem,bne_iff_ne] using k
    apply Classical.byContradiction
    intro k
    apply hne
    apply code_ext
    apply h _ _ (hw _ ha) (hw _ hb)
    intro q hq
    rw [← pack_spec,← pack_spec]
    apply Bool.eq_iff_iff.mp
    apply Classical.byContradiction
    intro ne
    have hit : w ∈ hits ws (pack q) := List.mem_filter.mpr ⟨hm,bne_iff_ne.mpr ne⟩
    exact k (List.mem_map.mpr ⟨q,hq,only_hit hc hit⟩)
  simpa using hd.length_le_of_subset sub

theorem adaptive_upper {pool : List Question} {n : Nat} (h : succeeds pool n xs)
    (sub : ∀ a, C a → ResponseIn xs a) : Identifies n C :=
  (succeeds_sound pool n xs h).restrict sub

theorem adaptive_size {n : Nat} (hd : xs.Nodup) (hw : Within xs C)
    (h : Identifies n C) : xs.length ≤ 2^n :=
  capacity h xs hd hw

end Audit.Arbitrary.Refinement
