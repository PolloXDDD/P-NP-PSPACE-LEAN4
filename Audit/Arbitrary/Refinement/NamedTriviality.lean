import Audit.Arbitrary.Refinement.TwoConclusions

/-!
# Named triviality and local nonexplosion

One component has isolated, fully inconsistent named points. Another
component is bivalent with agreement at the names. Together they separate
derivability under the article's hypotheses from validity without them.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence

def connected : Transport.Arrows := fun _ _ => True

def isolated : Family Comparison := fun M =>
  (∀ i v, M.rel (M.name i) v ↔ v = M.name i) ∧
  ∀ i c, (M.val (M.name i) c).pos ∧ (M.val (M.name i) c).neg

theorem isolated_eval {V : Type} {M : Model V Comparison} (h : isolated M)
    (p : Statement) (i : World) : Holds M (M.name i) p ∧ Against M (M.name i) p := by
  induction p generalizing i with
  | atom c => exact h.2 i c
  | neg _ ih => exact ⟨(ih i).2,(ih i).1⟩
  | atW j _ ih => exact ih j
  | conj _ _ ih ik => exact ⟨⟨(ih i).1,(ik i).1⟩,Or.inl (ih i).2⟩
  | disj _ _ ih ik => exact ⟨Or.inl (ih i).1,⟨(ih i).2,(ik i).2⟩⟩
  | box _ ih =>
    refine ⟨?_,M.name i,(h.1 i _).mpr rfl,(ih i).2⟩
    intro v hv
    rw [(h.1 i v).mp hv]
    exact (ih i).1
  | dia _ ih =>
    refine ⟨⟨M.name i,(h.1 i _).mpr rfl,(ih i).1⟩,?_⟩
    intro v hv
    rw [(h.1 i v).mp hv]
    exact (ih i).2

def islands : Family Comparison := fun M =>
  isolated M ∨ (Transport.models connected M ∧ Bivalent M)

def islandLogic : Logic := Consequence islands

theorem islands_stable : Stable islands := by
  rintro V M (h | ⟨hm,hb⟩) σ
  · exact .inl ⟨h.1,fun i c => isolated_eval h (σ c) i⟩
  · exact .inr ⟨Transport.stable _ M hm σ,fun w c => classical_fragment hb w (σ c)⟩

def shore : Model (Option World) Comparison :=
  ⟨⟨fun u v => u = none ∨ v = u,some⟩,
    fun w _ => match w with | none => .neither | some _ => .both⟩

theorem shore_model : islands shore :=
  .inl ⟨fun _ _ => ⟨fun h => h.elim (fun k => by cases k) id,Or.inr⟩,
    fun _ _ => ⟨trivial,trivial⟩⟩

theorem shore_context : Models shore none premises := by
  intro p h
  simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl <;> exact trivial

theorem island_system : System islandLogic ∧ DistinguishesPossibility islandLogic := by
  have he : Paraconsistent islandLogic := by
    refine ⟨equality .A .np,.atom .space,fun k => k shore shore_model none ?_⟩
    intro p hp
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl | rfl <;> exact trivial
  refine ⟨semantic_system islands_stable he,.atom .space,fun k => k shore shore_model none ?_⟩
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact ⟨some .A,Or.inl rfl,trivial⟩

theorem island_second : islandLogic premises (separation .ordinary .space) := by
  rintro V M (hm | ⟨hm,hb⟩) w hg
  · exact (hm.2 .ordinary .space).2
  · have hp := (hm.2.2 .A .B trivial .np).1 (hg _ (.tail _ (.head _)))
    exact ((hb (M.name .B) .np).mp (hg _ (.tail _ (.tail _ (.head _)))) hp).elim

theorem island_not_local : ¬ islandLogic premises (.atom .space) :=
  fun k => k shore shore_model none shore_context

def blank : Model World Comparison := ⟨triangle,fun _ _ => .no⟩

theorem island_not_theorem : ¬ islandLogic [] (equality .ordinary .np) := by
  have h : islands blank := Or.inr
    ⟨⟨triangle_universal,fun _ _ e => e,fun _ _ _ _ => ⟨id,id⟩⟩,fun _ _ =>
      ⟨fun _ k => k.elim,fun _ => trivial⟩⟩
  exact fun k => k blank h .ordinary (fun _ he => nomatch he)

/-- All three names can agree on signs without making the response to
the second comparison negative. -/
def agreement : Logic := Consequence (Transport.models connected)

theorem agreement_answers :
    System agreement ∧ DistinguishesPossibility agreement ∧ agreement premises goal ∧
    agreement premises (separation .ordinary .np) ∧ agreement premises (equality .B .np) ∧
    ¬ agreement premises (separation .ordinary .space) := by
  obtain ⟨hs,hm,_⟩ := Transport.realize.{0} connected
  refine ⟨hs,hm,?_,?_,?_,?_⟩
  · exact fun _ h _ hg => ⟨(h.2.2 .A .ordinary trivial .np).1 (hg _ (.tail _ (.head _))),
      (h.2.2 .A .ordinary trivial .space).1 (hg _ (.head _))⟩
  · exact fun _ h _ hg =>
      (h.2.2 .B .ordinary trivial .np).2 (hg _ (.tail _ (.tail _ (.head _))))
  · exact fun _ h _ hg => (h.2.2 .A .B trivial .np).1 (hg _ (.tail _ (.head _)))
  · let M : Model World Comparison := ⟨triangle,fun _ c =>
      match c with | .np => .both | .space => .yes⟩
    have h : Transport.models connected M :=
      ⟨triangle_universal,fun _ _ e => e,fun _ _ _ _ => ⟨id,id⟩⟩
    refine fun k => k M h .ordinary ?_
    intro p hp
    simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl | rfl | rfl <;> exact trivial

end Audit.Arbitrary.Refinement
