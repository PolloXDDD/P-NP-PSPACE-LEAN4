import Audit.Arbitrary.Refinement.Counts

/-!
# Finite representatives of arbitrary certification questions

The input may be an arbitrary predicate. Both comparisons at B are
false in all three scenarios and impose no further constraint. Keeping
the four remaining bits suffices, even at internal nodes of a decision tree.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Probes

abbrev Question := Scenario × Four

def asQuery (q : Question) : Query := (q.1,fun i c => atEntry q.2 i c)

def answer (q : Question) (b : Code) : Bool :=
  let s := q.1
  let m := q.2
  let d := b.bits s
  b.on s && (imp m.1 d.1 && imp m.2.1 d.2.1 &&
    imp (entry s .np && m.2.2.1) d.2.2.1 &&
    imp (entry s .space && m.2.2.2) d.2.2.2)

theorem answer_spec (q : Question) (b : Code) :
    answer q b ↔ b.decode.accepts (asQuery q) := by
  simp only [answer,Bool.and_eq_true,imp_spec,entry_spec]
  constructor
  · rintro ⟨hs,⟨⟨ha,hb⟩,hp⟩,hq⟩
    refine ⟨hs,?_⟩
    intro i c ht hk
    cases i with
    | A =>
      cases c
      · exact ha hk
      · exact hb hk
    | B => exact ht.elim
    | ordinary =>
      cases c
      · exact hp ⟨ht,hk⟩
      · exact hq ⟨ht,hk⟩
  · intro h
    exact ⟨h.1,⟨⟨h.2 .A .np trivial,h.2 .A .space trivial⟩,
      fun k => h.2 .ordinary .np k.1 k.2⟩,fun k => h.2 .ordinary .space k.1 k.2⟩

noncomputable def pack (q : Query) : Question :=
  (q.1,truthBit (q.2 .A .np),truthBit (q.2 .A .space),
    truthBit (q.2 .ordinary .np),truthBit (q.2 .ordinary .space))

theorem pack_entry (q : Query) (i : World) (c : Comparison) (ht : q.1.table i c) :
    (asQuery (pack q)).2 i c ↔ q.2 i c := by
  cases i with
  | B => exact ht.elim
  | A | ordinary => cases c <;> exact truthBit_spec _

theorem pack_spec (q : Query) (b : Code) :
    answer (pack q) b ↔ b.decode.accepts q := by
  rw [answer_spec]
  exact ⟨fun h => ⟨h.1,fun i c ht k => h.2 i c ht ((pack_entry q i c ht).mpr k)⟩,
    fun h => ⟨h.1,fun i c ht k => h.2 i c ht ((pack_entry q i c ht).mp k)⟩⟩

def masks : List Four := options₄.filterMap id

theorem mem_masks (m : Four) : m ∈ masks :=
  List.mem_filterMap.mpr ⟨some m,mem_options₄ _,rfl⟩

def questions : List Question :=
  [Scenario.neither,.npOnly,.both].flatMap fun s => masks.map fun m => (s,m)

theorem mem_questions (q : Question) : q ∈ questions := by
  rcases q with ⟨s,m⟩
  exact List.mem_flatMap.mpr ⟨s,by cases s <;> decide,List.mem_map.mpr ⟨m,mem_masks m,rfl⟩⟩

def yes (q : Question) (xs : List Code) := xs.filter (answer q)
def no (q : Question) (xs : List Code) := xs.filter (fun b => !answer q b)

theorem sizes (q : Question) (xs : List Code) :
    (yes q xs).length + (no q xs).length = xs.length := by
  unfold yes no
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : answer q x <;> simp [h] <;> omega

/-- A response family is identified if each reachable leaf fixes every answer.
The split questions may be arbitrary predicates on the six entries. -/
inductive Identifies : Nat → (Answer → Prop) → Prop where
  | leaf {n C} : (∀ a b, C a → C b → a = b) → Identifies n C
  | branch {n C} (q : Query) :
      Identifies n (fun a => C a ∧ a q) →
      Identifies n (fun a => C a ∧ ¬ a q) → Identifies (n+1) C

theorem Identifies.restrict {n : Nat} {C D : Answer → Prop} (h : Identifies n C)
    (sub : ∀ a, D a → C a) : Identifies n D := by
  induction h generalizing D with
  | leaf k => exact .leaf fun a b ha hb => k a b (sub a ha) (sub b hb)
  | branch q _ _ ih ik =>
    exact .branch q (ih (fun a k => ⟨sub a k.1,k.2⟩)) (ik (fun a k => ⟨sub a k.1,k.2⟩))

def Within (xs : List Code) (C : Answer → Prop) : Prop :=
  ∀ b ∈ xs, C b.decode.accepts

theorem within_yes {xs : List Code} {C : Answer → Prop} (h : Within xs C) (q : Query) :
    Within (yes (pack q) xs) (fun a => C a ∧ a q) := by
  intro b hb
  obtain ⟨hm,ht⟩ := List.mem_filter.mp hb
  exact ⟨h b hm,(pack_spec q b).mp ht⟩

theorem within_no {xs : List Code} {C : Answer → Prop} (h : Within xs C) (q : Query) :
    Within (no (pack q) xs) (fun a => C a ∧ ¬ a q) := by
  intro b hb
  obtain ⟨hm,ht⟩ := List.mem_filter.mp hb
  exact ⟨h b hm,fun k => by simp [(pack_spec q b).mpr k] at ht⟩

theorem leaf_bound {xs : List Code} {C : Answer → Prop}
    (unique : ∀ a b, C a → C b → a = b) (hd : xs.Nodup) (hw : Within xs C) :
    xs.length ≤ 1 := by
  match xs with
  | [] => decide
  | [_] => exact Nat.le_refl 1
  | a :: b :: xs =>
    have e := unique _ _ (hw a (.head _)) (hw b (.tail _ (.head _)))
    have he : a = b := code_ext fun q => Iff.of_eq (congrFun e q)
    exact ((List.nodup_cons.mp hd).1 (he ▸ List.Mem.head _)).elim

theorem capacity {n : Nat} {C : Answer → Prop} (h : Identifies n C)
    (xs : List Code) (hd : xs.Nodup) (hw : Within xs C) :
    xs.length ≤ 2 ^ n := by
  induction h generalizing xs with
  | @leaf n C k => exact Nat.le_trans (leaf_bound k hd hw) (Nat.two_pow_pos n)
  | @branch n C q _ _ ih ik =>
    have hp := ih _ (hd.sublist List.filter_sublist) (within_yes hw q)
    have hn := ik _ (hd.sublist List.filter_sublist) (within_no hw q)
    rw [Nat.pow_succ,← sizes (pack q) xs]
    unfold yes no
    omega

end Audit.Arbitrary.Refinement
