import Audit.Transfer.Accessible

/-!
Informe bilateral de proximidad. Las observaciones finitas, los
testigos fijos y las afirmaciones existenciales tienen comportamientos
distintos bajo el mismo operador de recopilación.
-/
namespace Audit.Transfer
open Machine Modal Article Argument Separation QBF Results

inductive Claim where
  | answer (w : Word)
  | check (m : Mode) (L : Language) (a : Plan) (w : Word)
  | plan (m : Mode) (L : Language) (a : Plan)
  | member (m : Mode) (L : Language)
  | equality (c : Comparison)

def fact (T : Oracle) : Claim → Prop
  | .answer w => T w = true
  | .check m L a w => Checks m T L a w
  | .plan m L a => Solves m T L a
  | .member m L => classes m T L
  | .equality c => comparisonAt T c

noncomputable def nearby : Model Oracle Claim :=
  ⟨⟨FiniteChange,oracle⟩,fun T a =>
    ⟨Near T (fun U => fact U a),Near T (fun U => ¬ fact U a)⟩⟩

theorem nearby_frame : EquivalenceFrame nearby.toFrame :=
  ⟨FiniteChange.refl,fun _ _ _ h k => FiniteChange.trans h k,fun _ _ h => FiniteChange.symm h⟩

theorem observed_value (T : Oracle) (a : Claim) (k : Nat)
    (h : ∀ U, Agree T U k → (fact T a ↔ fact U a)) :
    nearby.val T a = .classical (fact T a) := by
  apply Value.ext
  · constructor
    · intro hn
      obtain ⟨U,hu,he⟩ := hn k
      exact (h _ hu).mpr he
    · intro ht
      exact Near.of_center (F := fun U => fact U a) ht
  · constructor
    · intro hn ht
      obtain ⟨U,hu,he⟩ := hn k
      exact he ((h _ hu).mp ht)
    · intro ht
      exact Near.of_center (F := fun U => ¬ fact U a) ht

theorem answer_value (T : Oracle) (w : Word) :
    nearby.val T (.answer w) = .classical (T w = true) := by
  apply observed_value T (.answer w) (w.length+1)
  intro U h
  rw [fact,fact,h w (Nat.lt_succ_self _)]

theorem check_value (T : Oracle) (m : Mode) (L : Language) (a : Plan) (w : Word) :
    nearby.val T (.check m L a w) = .classical (Checks m T L a w) :=
  observed_value T _ (radius a w) (fun _ h => local_check h)

theorem plan_support (T : Oracle) (m : Mode) (L : Language) (a : Plan) :
    Holds nearby T (.atom (.plan m L a)) ↔ Solves m T L a := solves_near

theorem member_value (T : Oracle) (m : Mode) (L : Language) :
    nearby.val T (.member m L) = ⟨True,¬ classes m empty L⟩ :=
  Value.ext (iff_true_intro (near_membership T m L)) (near_nonmembership T m L)

theorem equality_value (T : Oracle) (c : Comparison) :
    nearby.val T (.equality c) = .both := (Value.both_iff _).mpr (near_both T c)

theorem nearby_nonexplosion : Paraconsistent (ValidIn nearby) := by
  refine ⟨.atom (.equality .np),.atom (.answer []),fun h => ?_⟩
  obtain ⟨hp,hn⟩ := (Value.both_iff _).mp (equality_value empty .np)
  have hb := h empty ((models_cons ..).mpr ⟨hp,(models_cons ..).mpr ⟨hn,models_nil _ _⟩⟩)
  change (nearby.val empty (.answer [])).pos at hb
  rw [answer_value] at hb
  exact Bool.false_ne_true hb

theorem nearby_genuinely_modal : DistinguishesPossibility (ValidIn nearby) := by
  refine ⟨.atom (.answer []),fun h => ?_⟩
  let T := cut B 1
  have hp : Holds nearby T (.atom (.answer [])) := by
    change (nearby.val T (.answer [])).pos
    rw [answer_value]
    exact B_nil
  have hb := h empty ((models_cons ..).mpr ⟨⟨T,(cut_finite B 1).symm,hp⟩,models_nil _ _⟩)
  change (nearby.val empty (.answer [])).pos at hb
  rw [answer_value] at hb
  exact Bool.false_ne_true hb

/-- Una afirmación de necesidad con el programa bajo la caja. -/
def robust (m : Mode) (L : Language) (a : Plan) : Formula Claim :=
  .box (.atom (.plan m L a))

theorem robust_spec (T : Oracle) (m : Mode) (L : Language) (a : Plan) :
    Holds nearby T (robust m L a) ↔ ∀ U, Solves m U L a := by
  rw [robust,holds_box]
  apply Iff.trans _ (robust_plan (T := T))
  exact ⟨fun h U hu => (plan_support ..).mp (h U hu),
    fun h U hu => (plan_support ..).mpr (h U hu)⟩

/-- Regla correcta en el modelo de informes. La conclusión designa el
programa compilado sin consultas, en el propio mundo ordinario. -/
theorem modal_erasure (m : Mode) (L : Language) (a : Plan) :
    ValidIn nearby [robust m L a] (.atW .ordinary (.atom (.plan m L (erase a)))) := by
  intro T hm
  apply (plan_support empty m L (erase a)).mpr
  exact (erase_correct ..).mpr ((robust_spec T m L a).mp (hm _ (.head _)) empty)

theorem modal_erasure_iff (T : Oracle) (m : Mode) (L : Language) :
    (∃ a, Holds nearby T (robust m L a)) ↔ classes m empty L := by
  constructor
  · rintro ⟨a,ha⟩
    exact (membership ..).mpr ⟨a,(robust_spec ..).mp ha empty⟩
  · intro h
    obtain ⟨a,_,ha⟩ := pure_witness h
    exact ⟨a,(robust_spec ..).mpr ha⟩

theorem pointwise_is_weaker (T : Oracle) (m : Mode) :
    Holds nearby T (.box (.atom (.member m (language diagonal)))) ∧
    ¬ ∃ a, Holds nearby T (robust m (language diagonal) a) := by
  refine ⟨fun U _ => near_membership U m _,?_⟩
  exact fun h => diagonal_outside m ((modal_erasure_iff ..).mp h)

end Audit.Transfer
