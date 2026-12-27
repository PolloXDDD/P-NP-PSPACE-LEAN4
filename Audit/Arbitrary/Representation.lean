import Audit.Arbitrary.Interface

/-!
# A representation theorem for arbitrary systems

The possible patterns of named signs are exactly the Moore families on the
twelve observations. Every such family has a paraconsistent modal realization
extending base entailment. Full substitution is a separate condition.
-/
namespace Audit.Arbitrary
open Modal Argument Existence

universe u v
variable {W : Type} {L : Type u} {R : Logic}

def statement : Literal → Statement
  | .pos i c => equality i c
  | .neg i c => separation i c

theorem form_down (R : Logic) (a : Literal) :
    (form (instanceOf.{u} R) a).down = statement a := by cases a <;> rfl

def signs (M : Model W Comparison) : Row :=
  row (fun i c => (M.val (M.name i) c).pos) (fun i c => (M.val (M.name i) c).neg)

theorem signs_iff (M : Model W Comparison) (w : W) (a : Literal) :
    Holds M w (statement a) ↔ signs M a := by cases a <;> exact Iff.rfl

theorem closed_point {M : Model W Comparison} (h : SoundIn R M) (w : W) :
    Closed (instanceOf.{u} R) (fun p => Holds M w p.down) := by
  refine ⟨fun _ _ hp => hp,?_⟩
  intro Γ p hp hg
  apply h hp w
  intro q hq
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  exact hg r hr

theorem realizes_point {M : Model W Comparison} (h : SoundIn R M) :
    Realizes (instanceOf.{u} R) (signs M) := by
  refine ⟨_,closed_point h (M.name .ordinary),?_⟩
  intro a
  rw [form_down,signs_iff]

/-- Put a row at the named worlds. An additional point lets possibility
differ from actuality even when all named places carry both signs. -/
def display (X : Row) : Model (Option World) Comparison :=
  ⟨Pool.four,fun w c => match w with
    | none => .no
    | some i => ⟨X (.pos i c),X (.neg i c)⟩⟩

theorem signs_display (X : Row) : signs (display X) = X := by
  funext a
  cases a <;> rfl

def namedModels (C : Row → Prop) : Family Comparison := fun M => C (signs M)

def canonical (C : Row → Prop) : Logic := Consequence (namedModels C)

variable {C : Row → Prop} {X : Row}

theorem canonical_extends (C : Row → Prop) ⦃Γ p⦄ (h : Entails Γ p) : canonical C Γ p :=
  fun M _ => h M

theorem canonical_regular (C : Row → Prop) : Regular (instanceOf.{u} (canonical C)) :=
  instance_regular_of (semantic_tarski _) (canonical_extends C)

theorem Moore.top (hc : Moore C) : C (fun _ => True) := by
  simpa using hc (fun _ => False) (fun _ h => h.elim)

theorem modal_of_test {D : Family Comparison} (ht : D Pool.test) :
    Paraconsistent (Consequence D) ∧ DistinguishesPossibility (Consequence D) := by
  constructor
  · refine ⟨.atom .np,.box (.atom .np),fun h => ?_⟩
    have hm : Models Pool.test (some .A) [.atom Comparison.np,.neg (.atom .np)] :=
      (models_cons ..).mpr ⟨trivial,(models_cons ..).mpr ⟨trivial,models_nil _ _⟩⟩
    exact (holds_box ..).mp (h Pool.test ht _ hm) none trivial
  · refine ⟨.atom .np,fun h => ?_⟩
    exact h Pool.test ht none ((models_cons ..).mpr ⟨⟨some .A,trivial,trivial⟩,models_nil _ _⟩)

theorem canonical_modal (hc : Moore C) :
    Paraconsistent (canonical C) ∧ DistinguishesPossibility (canonical C) := by
  apply modal_of_test
  change C (signs (display (fun _ => True)))
  rw [signs_display]
  exact hc.top

/-- The signed sequents of the representing logic are ordinary implications
between members of the input rows. -/
theorem canonical_literal (C : Row → Prop) (Γ : List Literal) (a : Literal) :
    canonical C (Γ.map statement) (statement a) ↔
      ∀ Y, C Y → (∀ b ∈ Γ, Y b) → Y a := by
  constructor
  · intro h Y hy hg
    have hm : namedModels C (display Y) := by
      change C (signs (display Y))
      rwa [signs_display]
    have hs : Models (display Y) none (Γ.map statement) := by
      intro p hp
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hp
      rw [signs_iff,signs_display]
      exact hg b hb
    have t := (signs_iff ..).mp (h (display Y) hm none hs)
    rwa [signs_display] at t
  · intro h V M hm w hg
    apply (signs_iff ..).mpr
    apply h _ hm
    exact fun b hb => (signs_iff M w b).mp (hg _ (List.mem_map_of_mem hb))

theorem canonical_iff (hc : Moore C) :
    Realizes (instanceOf.{u} (canonical C)) X ↔ C X := by
  constructor
  · intro h
    have eq : X = fun a => ∀ Y, (C Y ∧ ∀ b, X b → Y b) → Y a := by
      funext a
      apply propext
      refine ⟨fun hx _ hy => hy.2 _ hx,?_⟩
      intro k
      apply (listing_test (canonical_regular C) X).mp h a
      change canonical C (((listing X).map (form (instanceOf.{u} (canonical C)))).map ULift.down)
        (form (instanceOf.{u} (canonical C)) a).down
      rw [List.map_map,show ULift.down ∘ form (instanceOf.{u} (canonical C)) = statement
        from funext (form_down _),form_down,canonical_literal]
      exact fun Y hy hY => k Y ⟨hy,fun b hb => hY b (mem_listing.mpr hb)⟩
    rw [eq]
    exact hc _ (fun _ hy => hy.1)
  · intro hx
    have hd : namedModels C (display X) := by
      change C (signs (display X))
      rwa [signs_display]
    have hs : SoundIn (canonical C) (display X) := fun _ _ h => h _ hd
    rw [← signs_display X]
    exact realizes_point hs

/-- Exact characterization, including the boundary case where the full
row is the only one available. -/
theorem representation_iff (C : Row → Prop) :
    Moore C ↔ ∃ R : Logic, Tarski R ∧ (∀ ⦃Γ p⦄, Entails Γ p → R Γ p) ∧
      Paraconsistent R ∧ DistinguishesPossibility R ∧
      ∀ X, Realizes (instanceOf.{u} R) X ↔ C X := by
  constructor
  · intro hc
    exact ⟨canonical C,semantic_tarski _,canonical_extends C,(canonical_modal hc).1,
      (canonical_modal hc).2,fun _ => canonical_iff hc⟩
  · rintro ⟨R,_,_,_,_,h⟩
    rw [← show Realizes (instanceOf.{u} R) = C from funext fun X => propext (h X)]
    exact realizes_moore _

/-- One logic works at every table and every policy, possibly in a different
universe from the source. No original proof relation is presumed regular. -/
theorem eliminate_hidden (S : Language L) :
    ∃ R : Logic, Tarski R ∧ (∀ ⦃Γ p⦄, Entails Γ p → R Γ p) ∧
      Paraconsistent R ∧ DistinguishesPossibility R ∧
      (∀ X, Realizes (instanceOf.{v} R) X ↔ Realizes S X) ∧
      ∀ T K, Admits (instanceOf.{v} R) T K ↔ Admits S T K := by
  obtain ⟨R,ht,he,hp,hm,h⟩ := (representation_iff.{v} _).mp (realizes_moore S)
  exact ⟨R,ht,he,hp,hm,h,admits_congr h⟩

end Audit.Arbitrary
