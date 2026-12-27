import Audit.Arbitrary

/-!
# Closed designations for an arbitrary consequence relation

A reading must respect every instance of the given consequence relation and
both projections of conjunction. The relation itself need not admit cut,
weakening, assumptions or projection. The inductive closure below records
what *every designation* must do, without adding rules to the given system.
-/
namespace Audit.Arbitrary

universe u
variable {L : Type u} (S : Language L)

/-- The two closure requirements on a designation, with no interpretation of
the named atoms yet. -/
def Closed (d : L → Prop) : Prop :=
  (∀ p q, d (S.conj p q) → d p ∧ d q) ∧
  (∀ ⦃Γ p⦄, S.derives Γ p → (∀ q ∈ Γ, d q) → d p)

/-- A finite derivation of forced designation from a possibly infinite set
of demands. Its last step may use a sequent of the original language. -/
inductive Hull (G : L → Prop) : L → Prop where
  | seed {p} : G p → Hull G p
  | left {p q} : Hull G (S.conj p q) → Hull G p
  | right {p q} : Hull G (S.conj p q) → Hull G q
  | step {Γ p} : S.derives Γ p → (∀ q ∈ Γ, Hull G q) → Hull G p

/-- Require all of G and exclude all of F. -/
def Compatible (G F : L → Prop) : Prop :=
  ∃ d, Closed S d ∧ (∀ p, G p → d p) ∧ ∀ p, F p → ¬ d p

variable {S} {G H F d : L → Prop} {p : L}

theorem hull_closed (S : Language L) (G : L → Prop) : Closed S (Hull S G) :=
  ⟨fun _ _ h => ⟨.left h, .right h⟩, fun _ _ h => Hull.step h⟩

theorem Closed.contains (hd : Closed S d) (hg : ∀ p, G p → d p)
    (hp : Hull S G p) : d p := by
  induction hp with
  | seed h => exact hg _ h
  | left _ ih => exact (hd.1 _ _ ih).1
  | right _ ih => exact (hd.1 _ _ ih).2
  | step h _ ih => exact hd.2 h ih

theorem hull_iff :
    Hull S G p ↔ ∀ d, Closed S d → (∀ q, G q → d q) → d p :=
  ⟨fun hp _ hd hg => hd.contains hg hp,
   fun h => h _ (hull_closed S G) (fun _ => Hull.seed)⟩

theorem Hull.bind (h : Hull S G p) (k : ∀ q, G q → Hull S H q) : Hull S H p :=
  (hull_closed S H).contains k h

theorem Hull.mono (h : Hull S G p) (k : ∀ q, G q → H q) : Hull S H p :=
  h.bind fun q hq => .seed (k q hq)

theorem hull_idempotent : Hull S (Hull S G) p ↔ Hull S G p :=
  ⟨fun h => h.bind (fun _ => id), Hull.seed⟩

/-- Closed designations are stable under arbitrary intersections, including
the empty intersection. -/
theorem closed_intersection {ι : Sort _} {D : ι → L → Prop} (h : ∀ i, Closed S (D i)) :
    Closed S (fun q => ∀ i, D i q) :=
  ⟨fun p q hp => ⟨fun i => ((h i).1 p q (hp i)).1, fun i => ((h i).1 p q (hp i)).2⟩,
   fun _ _ k hg i => (h i).2 k (fun q hq => hg q hq i)⟩

theorem compatible_iff : Compatible S G F ↔ ∀ q, F q → ¬ Hull S G q := by
  constructor
  · rintro ⟨_,hd,hg,hf⟩ q hq h
    exact hf q hq (hd.contains hg h)
  · exact fun h => ⟨_,hull_closed S G,fun _ => Hull.seed,h⟩

/-- A failure is witnessed by one forbidden formula, even for an infinite
family of exclusions. The forward direction uses classical logic. -/
theorem conflict_iff : ¬ Compatible S G F ↔ ∃ q, F q ∧ Hull S G q := by
  rw [compatible_iff]
  constructor
  · intro h
    exact Classical.byContradiction fun k => h fun q hq hp => k ⟨q,hq,hp⟩
  · exact fun ⟨q,hq,hp⟩ h => h q hq hp

end Audit.Arbitrary
