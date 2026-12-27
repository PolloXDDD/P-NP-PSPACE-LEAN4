import Audit.Arbitrary.Refinement.ModalLimits

/-!
# Modal realizers from the information order of each least row

A live scenario supplies a three-world model. An arrow records inclusion
of both signs for both letters in its least row. Such arrows are preserved
when arbitrary formulas replace the letters. If there are no gluts in the
row, we also retain bivalence. A separate component with equal named values
ensures genuine possibility and nonexplosion.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence Probes

universe u

def Clean (x : Plan) (s : Scenario) : Prop :=
  ∀ i c, s.table i c → x.allows s i c

def arrow (x : Plan) (s : Scenario) : Transport.Arrows := fun i j =>
  ∀ c, (s.table i c → s.table j c) ∧ (x.allows s j c → x.allows s i c)

def component (x : Plan) (s : Scenario) : Family Comparison :=
  fun M => Transport.models (arrow x s) M ∧ (Clean x s → Bivalent M)

def family (x : Plan) : Family Comparison := fun M =>
  Transport.models (fun _ _ => True) M ∨ ∃ s, x.live s ∧ component x s M

def logic (x : Plan) : Logic := Consequence (family x)

def witness (x : Plan) (s : Scenario) : Model World Comparison :=
  ⟨triangle,fun i c => ⟨s.table i c,¬ x.allows s i c⟩⟩

/-- Any bivalent component covering a table must respect its positive
arrows in that table. Other components have only the live requirement. -/
def Candidate (x : Plan) (s t : Scenario) : Prop :=
  x.live s ∧ (Clean x s → Transport.Up (arrow x s) t.table)

def Forced (x : Plan) (t : Scenario) (i : World) (c : Comparison) (sign : Bool) : Prop :=
  ∀ s, Candidate x s t → ∃ j, arrow x s j i ∧ (t.table j c ↔ sign = true)

def Adequate (x : Plan) : Prop :=
  ∀ t, (¬ x.live t → ∃ i c, ¬ t.table i c ∧ Forced x t i c true) ∧
    (x.live t → ∀ i c, ¬ x.allows t i c → Forced x t i c false)

variable {x : Plan} {s t : Scenario} {i : World} {c : Comparison}
  {V : Type} {M : Model V Comparison}

theorem family_stable (x : Plan) : Stable (family x) := by
  rintro U N (h | ⟨s,h,hm,hb⟩) σ
  · exact .inl (Transport.stable _ N h σ)
  · exact .inr ⟨s,h,Transport.stable _ N hm σ,
      fun k w a => classical_fragment (hb k) w (σ a)⟩

theorem logic_system (x : Plan) : System (logic x) ∧ DistinguishesPossibility (logic x) := by
  have ht : family x Pool.test :=
    .inl ⟨Pool.four_universal,Pool.four_distinct,fun _ _ _ _ => ⟨id,id⟩⟩
  obtain ⟨hp,hm⟩ := modal_of_test ht
  exact ⟨semantic_system (family_stable x) hp,hm⟩

theorem witness_component (hx : x.Normal) (s : Scenario) : component x s (witness x s) := by
  refine ⟨⟨triangle_universal,fun _ _ e => e,?_⟩,?_⟩
  · exact fun i j h c => ⟨(h c).1,fun hn hk => hn ((h c).2 hk)⟩
  · exact fun h i c => ⟨fun hn ht => hn (h i c ht),fun ht hk => ht (hx s i c hk).2⟩

theorem witness_covers (hx : x.Normal) (s : Scenario) :
    Covers s.table (signs (witness x s)) := by
  rintro (⟨i,c⟩ | ⟨i,c⟩) h
  · exact h
  · exact fun hk => h (hx s i c hk).2

theorem witness_admits (hx : x.Normal) (hs : x.live s) (K : Table)
    (hk : ∀ i c, s.table i c → K i c → x.allows s i c) :
    Admits (instanceOf.{u} (logic x)) s.table K := by
  have hw : family x (witness x s) := .inr ⟨s,hs,witness_component hx s⟩
  apply point_admits hw (witness_covers hx s)
  rintro (⟨i,c⟩ | ⟨i,c⟩) h
  · exact h
  · exact fun hn => hn (hk i c h.2 h.1)

theorem candidate_of_cover (h : component x s M) (hs : x.live s)
    (hg : Covers t.table (signs M)) : Candidate x s t := by
  refine ⟨hs,?_⟩
  intro hk i j e c hi
  have hp := (h.1.2.2 i j e c).1 (hg (.pos i c) hi)
  exact Classical.byContradiction fun hn =>
    (h.2 hk (M.name j) c).mp (hg (.neg j c) hn) hp

theorem forced_pos (h : family x M) (hg : Covers t.table (signs M))
    (k : Forced x t i c true) : signs M (.pos i c) := by
  rcases h with h | ⟨s,hs,hm⟩
  · exact (h.2.2 .A i trivial c).1 (hg (.pos .A c) trivial)
  · obtain ⟨j,e,hj⟩ := k s (candidate_of_cover hm hs hg)
    exact (hm.1.2.2 j i e c).1 (hg (.pos j c) (hj.mpr rfl))

theorem forced_neg (h : family x M) (hg : Covers t.table (signs M))
    (k : Forced x t i c false) : signs M (.neg i c) := by
  rcases h with h | ⟨s,hs,hm⟩
  · exact (h.2.2 .B i trivial c).2 (hg (.neg .B c) id)
  · obtain ⟨j,e,hj⟩ := k s (candidate_of_cover hm hs hg)
    exact (hm.1.2.2 j i e c).2 (hg (.neg j c) (fun ht => Bool.false_ne_true (hj.mp ht)))

/-- The necessity direction permits separate models for separate signs.
Every feasible policy nevertheless has the single displayed witness here. -/
theorem model_plan (hx : x.Normal) (hd : Adequate x) :
    plan (instanceOf.{u} (logic x)) = x := by
  apply (plan_eq_iff hx).mpr
  rintro ⟨t,K⟩
  constructor
  · intro h
    have ht : x.live t := by
      apply Classical.byContradiction
      intro hn
      obtain ⟨i,c,hf,he⟩ := (hd t).1 hn
      obtain ⟨V,M,hm,hg,hk⟩ := separation_iff.mp h (.pos i c) hf
      exact hk (forced_pos hm hg he)
    refine ⟨ht,?_⟩
    intro i c hp hk
    apply Classical.byContradiction
    intro hn
    obtain ⟨V,M,hm,hg,he⟩ := separation_iff.mp h (.neg i c) ⟨hk,hp⟩
    exact he (forced_neg hm hg ((hd t).2 ht i c hn))
  · exact fun h => witness_admits hx h.1 K h.2

end Audit.Arbitrary.Refinement
