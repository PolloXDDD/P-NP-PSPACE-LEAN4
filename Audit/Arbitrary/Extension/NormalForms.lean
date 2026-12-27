import Audit.Arbitrary.Extension.FiniteTables

/-!
# Exact range of the support tables

The visible syntax has no truth constants. Its possible positive support
tables are precisely the nonconstant monotone Boolean functions on the
twelve independent signs. Disjunction is expressed by De Morgan duality.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation

def Included (X Y : Row) : Prop := ∀ a, X a → Y a

def Monotone (f : Row → Prop) : Prop := ∀ X Y, Included X Y → f X → f Y

def Proper (f : Row → Prop) : Prop :=
  Monotone f ∧ ¬ f (fun _ => False) ∧ f (fun _ => True)

abbrev TableSpace := {f : Row → Prop // Proper f}

theorem table_space_finite : Listed TableSpace := listed_rows.predicates.subtype Proper

theorem support_mono (p : Term) (X Y : Row) (h : Included X Y) :
    (support p X → support p Y) ∧
    ((read (values X) p).neg → (read (values Y) p).neg) := by
  induction p with
  | claim i c => exact ⟨h (.pos i c),h (.neg i c)⟩
  | neg _ ih => exact ⟨ih.2,ih.1⟩
  | conj _ _ ih ik =>
    exact ⟨fun k => ⟨ih.1 k.1,ik.1 k.2⟩,fun k => k.elim
      (fun a => Or.inl (ih.2 a)) (fun b => Or.inr (ik.2 b))⟩

theorem constant_row (p : Term) (b : Prop) :
    (support p (fun _ => b) ↔ b) ∧ ((read (values (fun _ => b)) p).neg ↔ b) := by
  induction p with
  | claim => exact ⟨Iff.rfl,Iff.rfl⟩
  | neg _ ih => exact ⟨ih.2,ih.1⟩
  | conj _ _ ih ik =>
    exact ⟨⟨fun k => ih.1.mp k.1,fun k => ⟨ih.1.mpr k,ik.1.mpr k⟩⟩,
      ⟨fun k => k.elim ih.2.mp ik.2.mp,fun k => Or.inl (ih.2.mpr k)⟩⟩

theorem proper_support (p : Term) : Proper (support p) :=
  ⟨fun _ _ h => (support_mono p _ _ h).1,(constant_row _ False).1.mp,
    (constant_row _ True).1.mpr trivial⟩

def signature (p : Term) : TableSpace := ⟨support p,proper_support p⟩

def disjunction (p q : Term) : Term := .neg (.conj (.neg p) (.neg q))

theorem support_join (p q : Term) (X : Row) :
    support (disjunction p q) X ↔ support p X ∨ support q X := Iff.rfl

theorem literal_table (a : Literal) (X : Row) :
    support (ofLiteral a) X ↔ X a := by cases a <;> rfl

theorem monomial (xs : List Literal) (hne : xs ≠ []) :
    ∃ p, ∀ X, support p X ↔ ∀ a ∈ xs, X a := by
  induction xs with
  | nil => exact (hne rfl).elim
  | cons a xs ih =>
    by_cases h : xs = []
    · subst xs
      exact ⟨ofLiteral a,fun X => by simpa using literal_table a X⟩
    obtain ⟨q,hq⟩ := ih h
    refine ⟨.conj (ofLiteral a) q,?_⟩
    intro X
    change support (ofLiteral a) X ∧ support q X ↔ _
    rw [literal_table,hq,List.forall_mem_cons]

theorem principal (X : Row) (h : X ≠ fun _ => False) :
    ∃ p, ∀ Y, support p Y ↔ Included X Y := by
  have hn : listing X ≠ [] := by
    intro k
    apply h
    funext a
    exact propext (iff_false_intro fun ha => by
      have e := (mem_listing (X := X) (a := a)).mpr ha
      rw [k] at e
      cases e)
  obtain ⟨p,hp⟩ := monomial _ hn
  exact ⟨p,fun Y => by simp only [hp,mem_listing,Included]⟩

theorem join_principals (xs : List Row) (hne : xs ≠ [])
    (h : ∀ X ∈ xs, X ≠ fun _ => False) :
    ∃ p, ∀ Y, support p Y ↔ ∃ X ∈ xs, Included X Y := by
  induction xs with
  | nil => exact (hne rfl).elim
  | cons X xs ih =>
    obtain ⟨p,hp⟩ := principal X (h X (.head _))
    by_cases e : xs = []
    · subst xs
      exact ⟨p,fun Y => by simpa using hp Y⟩
    obtain ⟨q,hq⟩ := ih e fun _ k => h _ (.tail _ k)
    refine ⟨disjunction p q,?_⟩
    intro Y
    rw [support_join,hp,hq]
    constructor
    · rintro (k | ⟨Z,hz,k⟩)
      · exact ⟨X,.head _,k⟩
      · exact ⟨Z,.tail _ hz,k⟩
    · rintro ⟨Z,hz,k⟩
      rcases List.mem_cons.mp hz with rfl | hz
      · exact .inl k
      · exact .inr ⟨Z,hz,k⟩

theorem exact_tables (f : Row → Prop) : (∃ p, support p = f) ↔ Proper f := by
  constructor
  · rintro ⟨p,rfl⟩
    exact proper_support p
  · intro h
    obtain ⟨xs,hx⟩ := listed_rows
    obtain ⟨ys,_,hy⟩ := select_predicate xs f
    have hm (X) : X ∈ ys ↔ f X := (hy X).trans (and_iff_right (hx X))
    have hn : ys ≠ [] := by
      intro e
      have k := (hm _).mpr h.2.2
      rw [e] at k
      cases k
    have ht : ∀ X ∈ ys, X ≠ fun _ => False := by
      rintro X k rfl
      exact h.2.1 ((hm _).mp k)
    obtain ⟨p,hp⟩ := join_principals ys hn ht
    refine ⟨p,?_⟩
    funext Y
    apply propext
    rw [hp]
    exact ⟨fun ⟨X,k,e⟩ => h.1 _ _ e ((hm _).mp k),
      fun k => ⟨Y,(hm _).mpr k,fun _ => id⟩⟩

noncomputable def representative (a : TableSpace) : Term :=
  Classical.choose ((exact_tables a.val).mpr a.property)

theorem representative_spec (a : TableSpace) : signature (representative a) = a :=
  Subtype.ext (Classical.choose_spec ((exact_tables a.val).mpr a.property))

end Audit.Arbitrary.Extension
