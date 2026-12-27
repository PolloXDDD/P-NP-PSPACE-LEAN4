import Audit.Arbitrary.Observation.Replacement
import Audit.Arbitrary.Refinement.SourceRules

/-!
# Replacing a name in every visible expression

The distinguished occurrence can be moved inside a single modal formula.
All other claims keep their own names. This makes direct transmission
of arbitrary formulas sufficient for replacement at arbitrary depth.
-/
namespace Audit.Arbitrary.Observation
open Modal Argument Existence Refinement

universe u
variable {R : Logic} {i j : World} {V : Type} {M : Model V Comparison}

def formula : Term → Statement
  | .claim k c => equality k c
  | .neg p => .neg (formula p)
  | .conj p q => .conj (formula p) (formula q)

theorem down (R : Logic) (p : Term) :
    (interpret (instanceOf.{u} R) p).down = formula p := by
  induction p with
  | claim => rfl
  | neg _ ih => exact congrArg Formula.neg ih
  | conj a b ih ik =>
    change Formula.conj (interpret (instanceOf.{u} R) a).down
      (interpret (instanceOf.{u} R) b).down = _
    rw [ih,ik]
    rfl

theorem at_any (p : Term) (w v : V) : eval M w (formula p) = eval M v (formula p) := by
  induction p with
  | claim => rfl
  | neg _ ih => exact congrArg Value.flip ih
  | conj a b ih ik => simp only [formula,eval,ih,ik]

/-- Put the varying name outside the expression, leaving every fixed
subterm anchored. Equality includes both positive and negative support. -/
theorem place_name {f : Term → Term} (hf : Position f) (c : Comparison) :
    ∃ r : Statement, ∀ (i : World) {W : Type} (N : Model W Comparison) (w : W),
      eval N w (formula (f (.claim i c))) = eval N (N.name i) r := by
  induction hf with
  | hole => exact ⟨.atom c,fun _ _ _ _ => rfl⟩
  | neg _ ih =>
    obtain ⟨r,h⟩ := ih
    exact ⟨.neg r,fun i _ N w => congrArg Value.flip (h i N w)⟩
  | left _ a ih =>
    obtain ⟨r,h⟩ := ih
    refine ⟨.conj r (formula a),?_⟩
    intro k W N w
    simp only [formula,eval,h k N w,at_any (M := N) a w (N.name k)]
  | right _ a ih =>
    obtain ⟨r,h⟩ := ih
    refine ⟨.conj (formula a) r,?_⟩
    intro k W N w
    simp only [formula,eval,h k N w,at_any (M := N) a w (N.name k)]

theorem position_transfer (hs : System R) (h : Connects R i j)
    {f : Term → Term} (hf : Position f) (c : Comparison) :
    direct (instanceOf.{u} R) [f (.claim i c)] (f (.claim j c)) := by
  obtain ⟨r,k⟩ := place_name hf c
  change R [(interpret (instanceOf.{u} R) (f (.claim i c))).down]
    (interpret (instanceOf.{u} R) (f (.claim j c))).down
  rw [down,down]
  have a : R [formula (f (.claim i c))] (.atW i r) := by
    apply hs.extension
    intro W N w hg
    have ht : Holds N w (formula (f (.claim i c))) := hg _ (.head _)
    unfold Holds at ht
    rw [k i N w] at ht
    exact ht
  have b := hs.consequence.cut (by simpa using a) (h r)
  apply cut_one hs b
  intro W N w hg
  unfold Holds
  rw [k j N w]
  exact hg (.atW j r) (.head _)

/-- One comparison in one direction already tests all visible positions
in that direction. No assumption of a point representation is used. -/
theorem directional_iff (hs : System R) (c : Comparison) :
    (∀ f, Position f → direct (instanceOf.{u} R) [f (.claim i c)] (f (.claim j c))) ↔
      Connects R i j :=
  ⟨fun h => (source_positive hs c).mp (h _ .hole),fun h _ hf => position_transfer hs h hf c⟩

theorem name_alias (hs : System R) (c : Comparison) :
    Alias (views (instanceOf.{u} R)) (direct (instanceOf.{u} R)) (.claim i c) (.claim j c) ↔
    Connects R i j ∧ Connects R j i := by
  rw [regular_alias (instance_regular hs),Interchange]
  constructor
  · intro h
    exact ⟨(source_positive hs c).mp ((h id .hole).1),
      (source_positive hs c).mp ((h id .hole).2)⟩
  · exact fun h _ k => ⟨position_transfer hs h.1 k c,position_transfer hs h.2 k c⟩

theorem equality_in_factor (hs : System R) (c : Comparison) :
    let S := instanceOf.{u} R
    let U := factor (views S) (direct S)
    U.eqAt i c = U.eqAt j c ↔ Connects R i j ∧ Connects R j i :=
  same_image.trans (name_alias hs c)

theorem choose_vs_identify (hs : System R) (c : Comparison) :
    Alias (views (instanceOf.{u} R)) (direct (instanceOf.{u} R))
      (.claim .A c) (.claim .ordinary c) ↔
      R selectedA goal ∧ R [equality .ordinary c] (equality .A c) := by
  rw [name_alias hs,selection_goal hs,source_positive hs]

open Reduction Transport

theorem source_of_exact {r : Arrows} (hs : System R)
    (he : Transport.Exact (instanceOf.{u} R) r) (hr : Preordered r) :
    Connects R i j ↔ r i j := by
  rw [← source_positive hs .np]
  have k := literal_path (instance_regular hs) he [.pos i .np] (.pos j .np)
  change R [equality i .np] (equality j .np) ↔
    ∃ a, Reach r a j ∧ Literal.pos a .np ∈ [Literal.pos i .np] at k
  rw [k]
  constructor
  · rintro ⟨a,h,e⟩
    simp only [List.mem_singleton,Literal.pos.injEq,and_true] at e
    subst a
    clear k
    induction h with
    | refl => exact hr.1 _
    | next _ step ih => exact hr.2 ih step
  · exact fun h => ⟨i,.next .refl h,.head _⟩

theorem inbox_sources (i j : World) : Connects Inbox.Derives i j ↔ incoming i j :=
  source_of_exact inbox_system inbox_exact.{0} ⟨fun _ => .inl rfl,trans_incoming⟩

theorem identified_sources (i j : World) :
    Connects Identification.Derives i j ↔ identified i j :=
  source_of_exact Identification.system identified_exact.{0}
    ⟨fun _ => .inl (.inl rfl),trans_identified⟩

def Exchange (R : Logic) (i j : World) (c : Comparison) : Prop :=
  Alias (views (instanceOf.{0} R)) (direct (instanceOf.{0} R)) (.claim i c) (.claim j c)

/-- Both calculi let the author select A. Only the second permits
substitution of the two named assertions in every visible expression. -/
theorem two_calculi (c : Comparison) :
    Inbox.Derives selectedA goal ∧ Identification.Derives selectedA goal ∧
    ¬ Exchange Inbox.Derives .A .ordinary c ∧
      Exchange Identification.Derives .A .ordinary c := by
  rw [selection_goal inbox_system,selection_goal Identification.system,
    Exchange,Exchange,name_alias inbox_system,name_alias Identification.system]
  simp [inbox_sources,identified_sources,incoming,identified]

theorem exchanged_reading {T K : Table} (h : Exchange R i j .np)
    (hs : System R) (hr : Admits (instanceOf.{u} R) T K) (c : Comparison) :
    (T i c ↔ T j c) ∧
      (Admits (instanceOf.{u} R) T (Probes.single i c) ↔
        Admits (instanceOf.{u} R) T (Probes.single j c)) := by
  obtain ⟨a,b⟩ := (name_alias hs .np).mp h
  have k := (name_alias.{u} hs c).mpr ⟨a,b⟩
  have e (d : ULift.{u} Statement → Prop) (hd : Closed (instanceOf R) d) :
      (d ⟨equality i c⟩ ↔ d ⟨equality j c⟩) ∧
      (d ⟨separation i c⟩ ↔ d ⟨separation j c⟩) :=
    ⟨k.here.1 _ (view_of_closed hd),(k _ (.neg .hole)).1 _ (view_of_closed hd)⟩
  obtain ⟨d,hd⟩ := hr
  have t := (hd.2.1 i c).symm.trans (((e d hd.1).1).trans (hd.2.1 j c))
  refine ⟨t,?_⟩
  constructor
  · rintro ⟨f,hf⟩
    refine ⟨f,hf.1,hf.2.1,hf.2.2.1,?_⟩
    rintro _ _ ⟨rfl,rfl⟩ hn ht
    exact hf.2.2.2 i _ ⟨rfl,rfl⟩ ((e f hf.1).2.mpr hn) (t.mpr ht)
  · rintro ⟨f,hf⟩
    refine ⟨f,hf.1,hf.2.1,hf.2.2.1,?_⟩
    rintro _ _ ⟨rfl,rfl⟩ hn ht
    exact hf.2.2.2 j _ ⟨rfl,rfl⟩ ((e f hf.1).2.mp hn) (t.mp ht)

end Audit.Arbitrary.Observation
