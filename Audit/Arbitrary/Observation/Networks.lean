import Audit.Arbitrary.Observation.Names
import Audit.Arbitrary.Refinement.Selection

/-!
# All direct transmissions in the presence of a report

The least signed row in a live scenario must respect each direct edge.
A positive report without the first objection also rules out any
nonidentity edge leaving B. These tests are simultaneously sharp when
at least one report is available.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument Existence Refinement Outputs

universe u
variable {x : Plan} {G H J : Prop} {i j : World} {R : Logic}

def Shared (x : Plan) (i j : World) : Prop :=
  ∀ s, x.live s → arrow x s i j

theorem source_shared (hs : System R) (h : Connects R i j) :
    Shared (plan (instanceOf.{u} R)) i j := by
  intro s hl c
  let S := instanceOf.{u} R
  have hd := (least_iff.mpr hl).1
  constructor
  · intro k
    have a := (record_least hl (.pos i c)).mp k
    apply (record_least hl (.pos j c)).mpr
    have r : S.derives [form S (.pos i c)] (form S (.pos j c)) := h (.atom c)
    exact hd.2 r (by simpa using a)
  · intro k
    apply Classical.byContradiction
    intro no
    have a := (record_least hl (.neg i c)).mp no
    have r : S.derives [form S (.neg i c)] (form S (.neg j c)) :=
      (source_negative hs c).mpr h
    exact (record_least hl (.neg j c)).mpr (hd.2 r (by simpa using a)) k

/-- If B transmits to A, the dispute over p makes both signs available
at A. Apply the guarded positive rule to p and its negation together. -/
theorem backward_objection (hs : System R) (hg : R premises goal) (h : Connects R .B .A) :
    R premises (separation .ordinary .np) := by
  let r : Statement := .conj (.atom .np) (.neg (.atom .np))
  have k : R premises (separation .A .np) :=
    hs.consequence.weakening (by simp [premises,barrier]) ((source_negative hs .np).mpr h)
  have a : R premises (.atW .A r) := by
    have e : R [equality .A .np,separation .A .np] (.atW .A r) :=
      hs.extension fun _ _ hm => ⟨hm _ (.head _),hm _ (.tail _ (.head _))⟩
    apply hs.consequence.cut _ e
    simp only [List.mem_cons,List.not_mem_nil,or_false]
    rintro _ (rfl | rfl)
    · exact hs.extension (choose_equality .np)
    · exact k
  have b : R premises (.neg (.atW .B r)) :=
    hs.extension fun _ _ hm => Or.inl (hm _ (.tail _ (.tail _ (.head _))))
  exact cut_one hs ((paper_guard hs).mp hg _ _ a b) fun _ _ hm => (hm _ (.head _)).2

def Permitted (x : Plan) (G H : Prop) : Transport.Arrows := fun i j =>
  Shared x i j ∧ (G → ¬ H → i = .B → j = .B)

theorem network_bound (k : Record.{u} R x G H J) (h : Connects R i j) :
    Permitted x G H i j := by
  refine ⟨k.policy ▸ source_shared k.system h,?_⟩
  rintro hg hn rfl
  cases j with
  | B => rfl
  | ordinary => exact (hn (k.sources.2 h)).elim
  | A => exact (hn (k.negative.mp (backward_objection k.system (k.positive.mpr hg) h))).elim

/-- When no scenario is live, 0 can freely transmit to A and B in the
positive-only case. The single restriction is on transmissions out of B. -/
def oneWay : Transport.Arrows := fun i j => i = .B → j = .B
def oneWayLogic : Logic := Consequence (Transport.models oneWay)

theorem oneWay_fails : ¬ oneWayLogic premises (separation .ordinary .np) := by
  let M : Model World Comparison := ⟨triangle,fun i _ => if i = .B then .both else .yes⟩
  have h : Transport.models oneWay M := by
    refine ⟨triangle_universal,fun _ _ e => e,?_⟩
    intro i j e c
    cases i <;> cases j <;> first
      | exact ⟨fun _ => trivial,fun _ => trivial⟩
      | exact ⟨fun _ => trivial,fun a => a.elim⟩
      | exact (by cases e rfl)
  refine fun k => k M h .ordinary ?_
  intro a ha
  simp only [premises,barrier,List.mem_cons,List.not_mem_nil,or_false] at ha
  rcases ha with rfl | rfl | rfl <;> exact trivial

def Maximum (x : Plan) (G H J : Prop) : Prop :=
  ∃ R, Record.{u} R x G H J ∧ ∀ i j, Permitted x G H i j → Connects R i j

theorem maximum_idle (hx : x.Normal) (hl : Inactive x) (hg : G)
    (he : Extra x G H J) : Maximum.{u} x G H J := by
  by_cases hj : J
  · obtain ⟨hs,hm⟩ := island_system
    obtain ⟨g,h,b⟩ := second_objection_forces hs island_second
    exact ⟨_,⟨hs,hm,inactive_eq (normal _) (inactive_of_source @b) hx hl,
      iff_of_true g hg,iff_of_true h (he hj).2.1,iff_of_true island_second hj⟩,
      fun _ _ _ => island_source _ _⟩
  by_cases hh : H
  · obtain ⟨hs,hm,g,h,b,j⟩ := agreement_answers
    exact ⟨_,⟨hs,hm,inactive_eq (normal _) (inactive_of_source @b) hx hl,
      iff_of_true g hg,iff_of_true h hh,iff_of_false j hj⟩,
      fun _ _ _ => unrestricted_source trivial⟩
  · obtain ⟨hs,hm,_⟩ := Transport.realize.{u} oneWay
    have nj : ¬ oneWayLogic premises (separation .ordinary .space) :=
      fun k => oneWay_fails (second_objection_forces hs k).2.1
    have hb : oneWayLogic premises (equality .B .np) :=
      hs.consequence.weakening (by simp [premises,barrier,equality])
        ((source_positive (i := .A) hs _).mpr (unrestricted_source (fun _ => rfl)))
    have g : oneWayLogic premises goal := from_A hs (unrestricted_source (fun h => by cases h))
    exact ⟨_,⟨hs,hm,inactive_eq (normal _) (inactive_of_source @hb) hx hl,
      iff_of_true g hg,iff_of_false oneWay_fails hh,iff_of_false nj hj⟩,
      fun _ _ k => unrestricted_source (k.2 hg hh)⟩

theorem maximum_reports (h : FourSigns.{u} x G G H J) (ho : G ∨ H) :
    Maximum.{u} x G H J := by
  obtain ⟨_,ha,he⟩ := (four_signs_iff _ _ _ _ _).mp h
  obtain ⟨hx,hd⟩ := (modal_joint_iff _ _ _).mp ha
  by_cases hl : Inactive x
  · exact maximum_idle hx.1.1 hl
      (ho.elim id fun hn => Classical.byContradiction fun ng => hl _ (hd.2.1 hn ng)) he
  · exact ⟨_,(live_choice hx hd he hl ho).1,fun _ _ k => shared_source k.1⟩

def Network (x : Plan) (G H J : Prop) (r : Transport.Arrows) : Prop :=
  ∃ R, Record.{u} R x G H J ∧ Connects R = r

theorem network_of_maximum (h : Maximum.{u} x G H J) {r : Transport.Arrows}
    (hr : Preordered r) (hk : ∀ i j, r i j → Permitted x G H i j) :
    Network.{u} x G H J r := by
  obtain ⟨R,k,inc⟩ := h
  refine ⟨_,k.trimmed r,?_⟩
  funext i j
  exact propext ((trim_source hr).trans ⟨And.right,fun t => ⟨inc _ _ (hk _ _ t),t⟩⟩)

theorem network_reports (ho : G ∨ H) (r : Transport.Arrows) :
    Network.{u} x G H J r ↔ FourSigns.{u} x G G H J ∧ Preordered r ∧
      ∀ i j, r i j → Permitted x G H i j := by
  constructor
  · rintro ⟨R,k,rfl⟩
    exact ⟨k.exactSigns,source_preorder k.system,fun _ _ => network_bound k⟩
  · exact fun k => network_of_maximum (maximum_reports k.1 ho) k.2.1 k.2.2

end Audit.Arbitrary.Observation
