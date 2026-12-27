import Audit.Arbitrary.Observation.Quotient

/-!
# Comparing all covered realizations with the canonical quotient

The comparison map preserves the interface operations. It preserves
and reflects sequents, and induces a bijection on closed designations
and on the readings of each specified table and policy.
-/
namespace Audit.Arbitrary.Observation

universe u v
variable {L : Type u} {M : Type v} {S : Language L} {U : Language M} {f : L → M}

def Commutes (S : Language L) (U : Language M) (f : L → M) : Prop :=
  ∀ p, f (interpret S p) = interpret U p

def Onto (f : L → M) : Prop := ∀ z, ∃ a, f a = z

def Preserves (S : Language L) (U : Language M) (f : L → M) : Prop :=
  (∀ i c, f (S.eqAt i c) = U.eqAt i c) ∧
  (∀ a, f (S.neg a) = U.neg (f a)) ∧
  (∀ a b, f (S.conj a b) = U.conj (f a) (f b))

theorem commutes_iff (hs : Covered S) : Commutes S U f ↔ Preserves S U f := by
  constructor
  · intro h
    refine ⟨fun i c => h (.claim i c),?_,?_⟩
    · intro a
      obtain ⟨p,rfl⟩ := hs a
      rw [h]
      exact h (.neg p)
    · intro a b
      obtain ⟨p,rfl⟩ := hs a
      obtain ⟨q,rfl⟩ := hs b
      rw [h,h]
      exact h (.conj p q)
  · intro h p
    induction p with
    | claim => exact h.1 _ _
    | neg _ ih => rw [interpret,interpret,h.2.1,ih]
    | conj _ _ hi hj => rw [interpret,interpret,h.2.2,hi,hj]

theorem Commutes.onto (h : Commutes S U f) (hu : Covered U) : Onto f := by
  intro z
  obtain ⟨p,rfl⟩ := hu z
  exact ⟨_,h p⟩

theorem Commutes.unique (h : Commutes S U f) (hs : Covered S)
    {g : L → M} (k : Commutes S U g) : g = f := by
  funext a
  obtain ⟨p,rfl⟩ := hs a
  rw [k,h]

theorem Commutes.sequents (h : Commutes S U f) (hs : Covered S)
    (k : direct S = direct U) (Γ : List L) (a : L) :
    S.derives Γ a ↔ U.derives (Γ.map f) (f a) := by
  obtain ⟨p,rfl⟩ := hs a
  obtain ⟨Δ,_,rfl⟩ := lift_inputs (S := S) (X := fun _ => True) (xs := Γ)
    (fun z _ => by obtain ⟨q,hq⟩ := hs z; exact ⟨q,trivial,hq.symm⟩)
  rw [List.map_map,show f ∘ interpret S = interpret U from funext h,h]
  exact iff_of_eq (congrFun (congrFun k Δ) p)

theorem Commutes.closed (h : Commutes S U f) (hs : Covered S)
    (k : views S = views U) (d : L → Prop) :
    Closed S d ↔ ∃ e, Closed U e ∧ d = e ∘ f := by
  constructor
  · intro hd
    obtain ⟨e,he,ha⟩ := k ▸ view_of_closed hd
    refine ⟨e,he,?_⟩
    funext a
    obtain ⟨p,rfl⟩ := hs a
    rw [Function.comp_apply,h]
    exact propext (ha p).symm
  · rintro ⟨e,he,rfl⟩
    have he' : views S (fun p => e (interpret U p)) := k.symm ▸ view_of_closed he
    obtain ⟨d,hd,ha⟩ := he'
    have ed : e ∘ f = d := by
      funext a
      obtain ⟨p,rfl⟩ := hs a
      rw [Function.comp_apply,h]
      exact propext (ha p).symm
    exact ed.symm ▸ hd

theorem Commutes.readings (h : Commutes S U f) (hs : Covered S)
    (k : views S = views U) (T K : Table) (d : L → Prop) :
    Reads S T K d ↔ ∃ e, Reads U T K e ∧ d = e ∘ f := by
  have ha (i c) : f (S.eqAt i c) = U.eqAt i c := h (.claim i c)
  have hn (i c) : f (S.neg (S.eqAt i c)) = U.neg (U.eqAt i c) := h (.neg (.claim i c))
  constructor
  · rintro ⟨hd,hb,hc,hk⟩
    obtain ⟨e,he,rfl⟩ := (h.closed hs k _).mp hd
    refine ⟨e,⟨he,?_⟩,rfl⟩
    simp only [Function.comp_apply,ha,hn] at hb hc hk
    exact ⟨hb,hc,hk⟩
  · rintro ⟨e,⟨he,hb,hc,hk⟩,rfl⟩
    refine ⟨(h.closed hs k _).mpr ⟨e,he,rfl⟩,?_⟩
    simp only [Function.comp_apply,ha,hn]
    exact ⟨hb,hc,hk⟩

theorem Onto.inj (h : Onto f) (a b : M → Prop) (e : a ∘ f = b ∘ f) : a = b := by
  funext z
  obtain ⟨x,rfl⟩ := h z
  exact congrFun e x

theorem comparison_map (hs : Covered S) (hk : ∀ p q, Kernel S p q → Kernel U p q) :
    ∃ g, Commutes S U g := by
  let rep := fun a => Classical.choose (hs a)
  exact ⟨fun a => interpret U (rep a),fun p =>
    hk _ _ (Classical.choose_spec (hs (interpret S p)))⟩

theorem minimal_factor (hs : Covered S) :
    let U := factor (views S) (direct S)
    ∃ g : L → Carrier (views S) (direct S),
      Preserves S U g ∧ Onto g ∧ (∀ t, Preserves S U t → t = g) ∧
      (∀ Γ a, S.derives Γ a ↔ U.derives (Γ.map g) (g a)) ∧
      (∀ d, Closed S d ↔ ∃ e, Closed U e ∧ d = e ∘ g) ∧
      (∀ T K d, Reads S T K d ↔ ∃ e, Reads U T K e ∧ d = e ∘ g) ∧
      (∀ a b : Carrier (views S) (direct S) → Prop, a ∘ g = b ∘ g → a = b) := by
  let U := factor (views S) (direct S)
  obtain ⟨g,h⟩ := comparison_map (U := U) hs (largest_kernel rfl rfl)
  have hv : views S = views U := (factor_views (covered_generated hs)).symm
  have ho := h.onto (factor_covered _ _)
  exact ⟨g,(commutes_iff hs).mp h,ho,fun _ e => h.unique hs ((commutes_iff hs).mpr e),
    h.sequents hs (factor_direct _ _).symm,h.closed hs hv,h.readings hs hv,ho.inj⟩

end Audit.Arbitrary.Observation
