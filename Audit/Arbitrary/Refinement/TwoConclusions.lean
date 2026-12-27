import Audit.Arbitrary.Refinement.ModalJoint

/-!
# The two displayed conclusions and their two object-language negations

The original context supplies both assertions at A, but only one objection
at B. These results are about sequents, before choosing any reading.
-/
namespace Audit.Arbitrary.Refinement
open Modal Argument Existence

variable {R : Logic} {Γ : List Statement} {p q z : Statement}

theorem cut_one (hs : System R) (hp : R Γ p) (k : Entails [p] z) : R Γ z :=
  hs.consequence.cut (by simpa using hp) (hs.extension k)

/-- Substitute freely after deriving the three new premises in any context. -/
theorem instantiate (hs : System R) (h : R premises z)
    (ha : R Γ (.atW .A p)) (hb : R Γ (.neg (.atW .B p))) (hq : R Γ (.atW .A q)) :
    R Γ (z.subst (fun c => match c with | .np => p | .space => q)) := by
  apply hs.consequence.cut _ (hs.substitution _ h)
  intro a ha'
  simp only [premises,barrier,List.map_cons,List.map_nil,List.mem_cons,List.not_mem_nil,
    or_false] at ha'
  rcases ha' with rfl | rfl | rfl
  · exact hq
  · exact ha
  · exact hb

def Guarded (R : Logic) (f : Statement → Statement) : Prop :=
  ∀ (Γ : List Statement) (p : Statement),
    R Γ (.atW .A p) → R Γ (.neg (.atW .B p)) → R Γ (f p)

def assertAtZero (p : Statement) : Statement := .atW .ordinary p
def objectAtZero (p : Statement) : Statement := .neg (assertAtZero p)

/-- A proof of either displayed equality gives the same guarded schema. -/
theorem positive_schema (hs : System R) {c : Comparison}
    (h : R premises (equality .ordinary c)) : Guarded R assertAtZero := by
  intro Δ a ha hb
  cases c <;> exact instantiate hs h ha hb ha

theorem paper_guard (hs : System R) : R premises goal ↔ Guarded R assertAtZero := by
  constructor
  · intro h
    exact positive_schema hs ((steps_iff hs).mp h .np)
  · intro k
    let pair : Statement := .conj (.atom .np) (.atom .space)
    have ha : R premises (.atW .A pair) := hs.extension fun _ _ hm =>
      ⟨hm _ (.tail _ (.head _)),hm _ (.head _)⟩
    have hb : R premises (.neg (.atW .B pair)) := hs.extension fun _ _ hm =>
      Or.inl (hm _ (.tail _ (.tail _ (.head _))))
    exact cut_one hs (k _ _ ha hb) fun _ _ hm => hm (assertAtZero pair) (.head _)

/-- This strengthens the conjunction projection in `Existence.steps_iff`.
No ordinary equality is assumed or interpreted here. -/
theorem each_iff_goal (hs : System R) (c : Comparison) :
    R premises (equality .ordinary c) ↔ R premises goal :=
  ⟨fun h => (paper_guard hs).mpr (positive_schema hs h),
    fun h => (steps_iff hs).mp h c⟩

theorem objection_guard (hs : System R) :
    R premises (separation .ordinary .np) ↔ Guarded R objectAtZero := by
  constructor
  · exact fun h _ _ ha hb => instantiate hs h ha hb ha
  · exact fun h => h _ _ (hs.extension (choose_equality .np))
      (hs.consequence.assumption (.tail _ (.tail _ (.head _))))

/-- The second objection has a different status. It is equivalent to
deriving every named formula wherever the first comparison is disputed. -/
def NamedTriviality (R : Logic) : Prop :=
  ∀ i : World, ∀ r : Statement, Guarded R (fun _ => .atW i r)

theorem second_objection_iff (hs : System R) :
    R premises (separation .ordinary .space) ↔ NamedTriviality R := by
  constructor
  · intro h i r Δ a ha hb
    let test : Statement := .disj a (.neg (.atW i r))
    have ht : R Δ (.atW .A test) := cut_one hs ha fun _ _ hm => Or.inl (hm _ (.head _))
    have hn : R Δ (objectAtZero test) := instantiate hs h ha hb ht
    exact cut_one hs hn fun _ _ hm => (hm _ (.head _)).2
  · intro h
    have hn := h .ordinary (.neg (.atom .space)) premises (.atom .np)
      (hs.extension (choose_equality .np)) (hs.consequence.assumption (.tail _ (.tail _ (.head _))))
    exact cut_one hs hn fun _ _ hm => hm (.atW .ordinary (.neg (.atom .space))) (.head _)

theorem second_objection_forces (hs : System R)
    (h : R premises (separation .ordinary .space)) :
    R premises goal ∧ R premises (separation .ordinary .np) ∧ R premises (equality .B .np) := by
  have k := (second_objection_iff hs).mp h
  refine ⟨(paper_guard hs).mpr ?_,(objection_guard hs).mpr ?_,?_⟩
  · exact fun Δ a ha hb => k .ordinary a Δ a ha hb
  · exact fun Δ a ha hb => cut_one hs (k .ordinary (.neg a) Δ a ha hb)
      fun _ _ hm => hm (.atW .ordinary (.neg a)) (.head _)
  · exact k .B (.atom .np) _ _ (hs.extension (choose_equality .np))
      (hs.consequence.assumption (.tail _ (.tail _ (.head _))))

theorem first_assertion_test (hs : System R) :
    R barrier (equality .ordinary .np) ↔ R premises goal := by
  refine ⟨fun h => (each_iff_goal hs .np).mp (hs.consequence.weakening ?_ h),
    fun h => (paper_guard hs).mp h barrier (.atom .np)
      (hs.extension choose_A) (hs.extension choose_B)⟩
  exact fun _ he => .tail _ he

theorem first_objection_test (hs : System R) :
    R barrier (separation .ordinary .np) ↔ R premises (separation .ordinary .np) :=
  ⟨fun h => hs.consequence.weakening (fun _ he => .tail _ he) h,
    fun h => (objection_guard hs).mp h barrier (.atom .np)
      (hs.extension choose_A) (hs.extension choose_B)⟩

/-- The unrelated letter tests triviality without a third premise.
An instance at just one name would suffice by uniform substitution. -/
theorem fresh_test (hs : System R) (i : World) :
    R barrier (equality i .space) ↔ R premises (separation .ordinary .space) := by
  refine ⟨?_,fun h => (second_objection_iff hs).mp h i (.atom .space) barrier
    (.atom .np) (hs.extension choose_A) (hs.extension choose_B)⟩
  intro h
  let σ : Comparison → Statement
    | .np => .atom .np
    | .space => separation .ordinary .space
  have k : R premises (.atW i (separation .ordinary .space)) :=
    hs.consequence.weakening (Γ := barrier) (fun _ he => .tail _ he) (hs.substitution σ h)
  exact cut_one hs k fun _ _ hm => hm (.atW i (separation .ordinary .space)) (.head _)

/-- If the ordinary name can see the current point, named triviality also
gives every unprefixed formula. This additional rule is explicit. -/
theorem universal_test (hs : System R)
    (see : ∀ r : Statement, R [.atW .ordinary (.box r)] r) :
    R premises (separation .ordinary .space) ↔ ∀ r, R barrier r := by
  refine ⟨fun h r => ?_,fun h => (fresh_test hs .ordinary).mp (h _)⟩
  have k := (second_objection_iff hs).mp h .ordinary (.box r) barrier
    (.atom .np) (hs.extension choose_A) (hs.extension choose_B)
  exact hs.consequence.cut (by simpa using k) (see r)

theorem universal_sees {C : Family Comparison}
    (hu : ∀ {V : Type} (M : Model V Comparison), C M → Universal M.toFrame)
    (r : Statement) : Consequence C [.atW .ordinary (.box r)] r :=
  fun M h w hm => hm _ (.head _) w (hu M h _ w)

/-- No opposed table at any policy can accommodate the second objection. -/
theorem excludes_opposed {T K : Table} (hs : System R) (ht : Opposed T)
    (h : R premises (separation .ordinary .space)) :
    ¬ Admits (instanceOf R) T K := by
  rintro ⟨d,hd⟩
  have k : (instanceOf R).derives (context (instanceOf R)) ((instanceOf R).eqAt .B .np) :=
    (second_objection_forces hs h).2.2
  exact (ht .np).2 ((hd.2.1 .B .np).mp (hd.1.2 k (Requests.context_holds ht hd)))

end Audit.Arbitrary.Refinement
