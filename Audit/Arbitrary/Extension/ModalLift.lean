import Audit.Arbitrary.Extension.Retraction

/-!
# Extending the entire visible relation to a modal system

The first component reads a sequent in the given calculus at every
name. The second keeps a genuine possibility counterexample and a local
failure of explosion. Its named points designate every visible term.
-/
namespace Audit.Arbitrary.Extension
open Modal Argument Observation Existence Refinement

universe u
variable {D : Rules} {Γ Δ : List Statement} {p : Statement}

def atNames (D : Rules) : Logic := fun Γ p =>
  ∀ i, D (Γ.map (localize i)) (localize i p)

def lift (D : Rules) : Logic := fun Γ p =>
  atNames D Γ p ∧ Consequence isolated Γ p

theorem Criterion.member (h : Criterion D) {xs : List Term} {q : Term}
    (k : q ∈ xs) : D xs q :=
  h.base _ _ (fun _ hd => hd _ k)

theorem names_tarski (h : Criterion D) : Tarski (atNames D) := by
  constructor
  · exact fun _ _ hp _ => h.member (List.mem_map_of_mem hp)
  · intro xs ys a inc k i
    apply h.cut _ _ _ _ (k i)
    intro z hz
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hz
    exact h.member (List.mem_map_of_mem (inc hq))
  · intro xs ys a f k i
    apply h.cut _ _ _ _ (k i)
    intro z hz
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hz
    exact f q hq i

theorem names_substitution (h : Criterion D) : Substitution (atNames D) := by
  intro σ xs a k i
  rw [List.map_map,localize_subst]
  have e : localize i ∘ Formula.subst σ = replace (simplify ∘ σ) ∘ localize i :=
    funext (localize_subst σ i)
  rw [e,← List.map_map]
  exact h.uniform _ _ _ (k i)

theorem isolated_stable : Stable isolated :=
  fun _ h σ => ⟨h.1,fun i c => isolated_eval h (σ c) i⟩

theorem lifted_modal (D : Rules) :
    Paraconsistent (lift D) ∧ DistinguishesPossibility (lift D) := by
  have hm : isolated shore :=
    ⟨fun _ _ => ⟨fun h => h.elim (fun k => by cases k) id,Or.inr⟩,
      fun _ _ => ⟨trivial,trivial⟩⟩
  constructor
  · refine ⟨equality .A .np,.atom .space,fun k => k.2 shore hm none ?_⟩
    intro a ha
    simp only [List.mem_cons,List.not_mem_nil,or_false] at ha
    rcases ha with rfl | rfl <;> exact trivial
  · refine ⟨.atom .space,fun k => k.2 shore hm none ?_⟩
    intro a ha
    obtain rfl := List.mem_singleton.mp ha
    exact ⟨some .A,Or.inl rfl,trivial⟩

theorem lift_system (h : Criterion D) : System (lift D) := by
  have ht := names_tarski h
  have hu := semantic_tarski isolated
  refine ⟨⟨?_,?_,?_⟩,?_,?_,(lifted_modal D).1⟩
  · exact fun _ _ k => ⟨ht.assumption k,hu.assumption k⟩
  · exact fun _ _ _ e k => ⟨ht.weakening e k.1,hu.weakening e k.2⟩
  · exact fun _ _ _ f k => ⟨ht.cut (fun a b => (f a b).1) k.1,
      hu.cut (fun a b => (f a b).2) k.2⟩
  · exact fun σ _ _ k => ⟨names_substitution h σ k.1,semantic_subst isolated_stable σ k.2⟩
  · exact fun _ _ e => ⟨fun i => h.base _ _ (localize_base e i),fun M _ => e M⟩

theorem isolated_visible {W : Type} {M : Model W Comparison} (h : isolated M) (w : W)
    (a : Term) : Holds M w (formula a) := by
  unfold Holds
  rw [at_any a w (M.name .ordinary)]
  exact (isolated_eval h _ .ordinary).1

theorem lift_exact (D : Rules) : direct (instanceOf.{u} (lift D)) = D := by
  have e (i : World) : localize i ∘ formula = id := funext (localize_formula i)
  funext xs a
  apply propext
  rw [direct_formula]
  constructor
  · intro k
    have f := k.1 .ordinary
    rwa [List.map_map,e,List.map_id,localize_formula] at f
  · intro k
    refine ⟨?_,fun _ h w _ => isolated_visible h w a⟩
    intro i
    rwa [List.map_map,e,List.map_id,localize_formula]

/-- An exact extension of all visible sequents, with genuine modality. -/
def Extendible (D : Rules) : Prop :=
  ∃ R : Logic, System R ∧ DistinguishesPossibility R ∧ direct (instanceOf.{u} R) = D

theorem extension_iff (D : Rules) : Extendible.{u} D ↔ Criterion D := by
  constructor
  · rintro ⟨R,hs,_,rfl⟩
    exact necessary hs
  · exact fun h => ⟨_,lift_system h,(lifted_modal D).2,lift_exact _⟩

end Audit.Arbitrary.Extension
