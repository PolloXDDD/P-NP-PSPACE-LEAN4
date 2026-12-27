# Modal extensions of arbitrary systems in Lean

[Research note](../Extensions.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)

Each signature includes its hypotheses. The dependency count follows types, definitions, proof terms and generated declarations.

## [Audit/Arbitrary/Extension/Patterns.lean](../../Audit/Arbitrary/Extension/Patterns.lean)

### `Audit.Arbitrary.Extension.fill_eval`

[Proof](../../Audit/Arbitrary/Extension/Patterns.lean#L47) · [Axioms](../axiomas.txt#L2238) · Parameters 5 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.fill_eval {V : Type} {N : Audit.Modal.Model V Audit.Argument.Comparison}
  (a : Audit.Arbitrary.Extension.Pattern) (i : Audit.Modal.World) (w : V) :
  Audit.Modal.eval N w (Audit.Arbitrary.Observation.formula (Audit.Arbitrary.Extension.Pattern.fill i a)) =
    Audit.Modal.eval N (N.name i) a.render
```

**Direct references** [`Arbitrary.Observation.at_any`](Observation.md#auditarbitraryobservationat_any)

### `Audit.Arbitrary.Extension.replace_eval`

[Proof](../../Audit/Arbitrary/Extension/Patterns.lean#L55) · [Axioms](../axiomas.txt#L2239) · Parameters 5 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.replace_eval {V : Type} {N : Audit.Modal.Model V Audit.Argument.Comparison}
  (σ : Audit.Arbitrary.Extension.Assignment) (p : Audit.Arbitrary.Observation.Term) (w : V) :
  Audit.Modal.eval N w (Audit.Arbitrary.Observation.formula (Audit.Arbitrary.Extension.replace σ p)) =
    Audit.Modal.eval N w
      (Audit.Modal.Formula.subst (Audit.Arbitrary.Extension.Pattern.render ∘ σ)
        (Audit.Arbitrary.Observation.formula p))
```

**Direct references** [`Arbitrary.Extension.fill_eval`](Extension.md#auditarbitraryextensionfill_eval)

### `Audit.Arbitrary.Extension.read_eval`

[Proof](../../Audit/Arbitrary/Extension/Patterns.lean#L76) · [Axioms](../axiomas.txt#L2240) · Parameters 4 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.read_eval {V : Type} (M : Audit.Modal.Model V Audit.Argument.Comparison) (w : V)
  (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.extract M) p =
    Audit.Modal.eval M w (Audit.Arbitrary.Observation.formula p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.valid_iff`

[Proof](../../Audit/Arbitrary/Extension/Patterns.lean#L85) · [Axioms](../axiomas.txt#L2241) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.valid_iff (Γ : List Audit.Arbitrary.Observation.Term)
  (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.valid Γ p ↔
    Audit.Modal.Entails (List.map Audit.Arbitrary.Observation.formula Γ)
      (Audit.Arbitrary.Observation.formula p)
```

**Direct references** [`Arbitrary.Extension.read_eval`](Extension.md#auditarbitraryextensionread_eval)

### `Audit.Arbitrary.Extension.direct_formula`

[Proof](../../Audit/Arbitrary/Extension/Patterns.lean#L105) · [Axioms](../axiomas.txt#L2242) · Parameters 3 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.direct_formula.{u} (R : Audit.Existence.Logic)
  (Γ : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R) Γ p ↔
    R (List.map Audit.Arbitrary.Observation.formula Γ) (Audit.Arbitrary.Observation.formula p)
```

**Direct references** [`Arbitrary.Observation.down`](Observation.md#auditarbitraryobservationdown)

### `Audit.Arbitrary.Extension.necessary`

[Proof](../../Audit/Arbitrary/Extension/Patterns.lean#L118) · [Axioms](../axiomas.txt#L2243) · Parameters 2 · Proof parameters 1 · Transitive theorems 12

```lean
Audit.Arbitrary.Extension.necessary.{u} {R : Audit.Existence.Logic} (h : Audit.Modal.System R) :
  Audit.Arbitrary.Extension.Criterion (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Extension.direct_formula`](Extension.md#auditarbitraryextensiondirect_formula) · [`Arbitrary.Extension.replace_eval`](Extension.md#auditarbitraryextensionreplace_eval) · [`Arbitrary.Extension.valid_iff`](Extension.md#auditarbitraryextensionvalid_iff) · [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Extension.Criterion.base`

[Projection](../../Audit/Arbitrary/Extension/Patterns.lean#L114) · [Axioms](../axiomas.txt#L2244) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.Criterion.base {D : Audit.Arbitrary.Observation.Rules}
  (self : Audit.Arbitrary.Extension.Criterion D) (Γ : List Audit.Arbitrary.Observation.Term)
  (p : Audit.Arbitrary.Observation.Term) : Audit.Arbitrary.Extension.valid Γ p → D Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.Criterion.cut`

[Projection](../../Audit/Arbitrary/Extension/Patterns.lean#L115) · [Axioms](../axiomas.txt#L2245) · Parameters 7 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.Criterion.cut {D : Audit.Arbitrary.Observation.Rules}
  (self : Audit.Arbitrary.Extension.Criterion D) (Γ Δ : List Audit.Arbitrary.Observation.Term)
  (p : Audit.Arbitrary.Observation.Term) :
  (∀ (q : Audit.Arbitrary.Observation.Term), q ∈ Δ → D Γ q) → D Δ p → D Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.Criterion.uniform`

[Projection](../../Audit/Arbitrary/Extension/Patterns.lean#L116) · [Axioms](../axiomas.txt#L2246) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.Criterion.uniform {D : Audit.Arbitrary.Observation.Rules}
  (self : Audit.Arbitrary.Extension.Criterion D) : Audit.Arbitrary.Extension.Uniform D
```

No direct references to other indexed theorems.

## [Audit/Arbitrary/Extension/Retraction.lean](../../Audit/Arbitrary/Extension/Retraction.lean)

### `Audit.Arbitrary.Extension.localize_formula`

[Proof](../../Audit/Arbitrary/Extension/Retraction.lean#L23) · [Axioms](../axiomas.txt#L2247) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.localize_formula (i : Audit.Modal.World) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.localize i (Audit.Arbitrary.Observation.formula p) = p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.localize_subst`

[Proof](../../Audit/Arbitrary/Extension/Retraction.lean#L31) · [Axioms](../axiomas.txt#L2248) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.localize_subst (σ : Audit.Argument.Comparison → Audit.Argument.Statement)
  (i : Audit.Modal.World) (p : Audit.Argument.Statement) :
  Audit.Arbitrary.Extension.localize i (Audit.Modal.Formula.subst σ p) =
    Audit.Arbitrary.Extension.replace (Audit.Arbitrary.Extension.simplify ∘ σ)
      (Audit.Arbitrary.Extension.localize i p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.diagonal_box`

[Proof](../../Audit/Arbitrary/Extension/Retraction.lean#L42) · [Axioms](../axiomas.txt#L2249) · Parameters 3 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.diagonal_box (v : Audit.Arbitrary.Extension.Values) (i : Audit.Modal.World)
  (p : Audit.Argument.Statement) :
  Audit.Modal.eval (Audit.Arbitrary.Extension.diagonal v) i (Audit.Modal.Formula.box p) =
    Audit.Modal.eval (Audit.Arbitrary.Extension.diagonal v) i p
```

**Direct references** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Arbitrary.Extension.diagonal_dia`

[Proof](../../Audit/Arbitrary/Extension/Retraction.lean#L48) · [Axioms](../axiomas.txt#L2250) · Parameters 3 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.diagonal_dia (v : Audit.Arbitrary.Extension.Values) (i : Audit.Modal.World)
  (p : Audit.Argument.Statement) :
  Audit.Modal.eval (Audit.Arbitrary.Extension.diagonal v) i (Audit.Modal.Formula.dia p) =
    Audit.Modal.eval (Audit.Arbitrary.Extension.diagonal v) i p
```

**Direct references** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Arbitrary.Extension.localize_eval`

[Proof](../../Audit/Arbitrary/Extension/Retraction.lean#L54) · [Axioms](../axiomas.txt#L2251) · Parameters 3 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.localize_eval (v : Audit.Arbitrary.Extension.Values) (i : Audit.Modal.World)
  (p : Audit.Argument.Statement) :
  Audit.Arbitrary.Extension.read v (Audit.Arbitrary.Extension.localize i p) =
    Audit.Modal.eval (Audit.Arbitrary.Extension.diagonal v) i p
```

**Direct references** [`Arbitrary.Extension.diagonal_box`](Extension.md#auditarbitraryextensiondiagonal_box) · [`Arbitrary.Extension.diagonal_dia`](Extension.md#auditarbitraryextensiondiagonal_dia)

### `Audit.Arbitrary.Extension.localize_base`

[Proof](../../Audit/Arbitrary/Extension/Retraction.lean#L68) · [Axioms](../axiomas.txt#L2252) · Parameters 4 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Extension.localize_base {Γ : List Audit.Argument.Statement} {p : Audit.Argument.Statement}
  (h : Audit.Modal.Entails Γ p) (i : Audit.Modal.World) :
  Audit.Arbitrary.Extension.valid (List.map (Audit.Arbitrary.Extension.localize i) Γ)
    (Audit.Arbitrary.Extension.localize i p)
```

**Direct references** [`Arbitrary.Extension.localize_eval`](Extension.md#auditarbitraryextensionlocalize_eval)

## [Audit/Arbitrary/Extension/ModalLift.lean](../../Audit/Arbitrary/Extension/ModalLift.lean)

### `Audit.Arbitrary.Extension.Criterion.member`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L22) · [Axioms](../axiomas.txt#L2253) · Parameters 5 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.Criterion.member {D : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Criterion D) {xs : List Audit.Arbitrary.Observation.Term}
  {q : Audit.Arbitrary.Observation.Term} (k : q ∈ xs) : D xs q
```

**Direct references** [`Arbitrary.Extension.Criterion.base`](Extension.md#auditarbitraryextensioncriterionbase)

### `Audit.Arbitrary.Extension.names_tarski`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L26) · [Axioms](../axiomas.txt#L2254) · Parameters 2 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.names_tarski {D : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Criterion D) : Audit.Modal.Tarski (Audit.Arbitrary.Extension.atNames D)
```

**Direct references** [`Arbitrary.Extension.Criterion.cut`](Extension.md#auditarbitraryextensioncriterioncut) · [`Arbitrary.Extension.Criterion.member`](Extension.md#auditarbitraryextensioncriterionmember)

### `Audit.Arbitrary.Extension.names_substitution`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L40) · [Axioms](../axiomas.txt#L2255) · Parameters 2 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.names_substitution {D : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Criterion D) :
  Audit.Modal.Substitution (Audit.Arbitrary.Extension.atNames D)
```

**Direct references** [`Arbitrary.Extension.Criterion.uniform`](Extension.md#auditarbitraryextensioncriterionuniform) · [`Arbitrary.Extension.localize_subst`](Extension.md#auditarbitraryextensionlocalize_subst)

### `Audit.Arbitrary.Extension.isolated_stable`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L48) · [Axioms](../axiomas.txt#L2256) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.isolated_stable :
  Audit.Modal.Stable fun {U} => Audit.Arbitrary.Refinement.isolated
```

**Direct references** [`Arbitrary.Refinement.isolated_eval`](Refinement.md#auditarbitraryrefinementisolated_eval)

### `Audit.Arbitrary.Extension.lifted_modal`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L51) · [Axioms](../axiomas.txt#L2257) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.lifted_modal (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.Extension.lift D) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Extension.lift D)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.lift_system`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L66) · [Axioms](../axiomas.txt#L2258) · Parameters 2 · Proof parameters 1 · Transitive theorems 22

```lean
Audit.Arbitrary.Extension.lift_system {D : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Criterion D) : Audit.Modal.System (Audit.Arbitrary.Extension.lift D)
```

**Direct references** [`Arbitrary.Extension.Criterion.base`](Extension.md#auditarbitraryextensioncriterionbase) · [`Arbitrary.Extension.isolated_stable`](Extension.md#auditarbitraryextensionisolated_stable) · [`Arbitrary.Extension.lifted_modal`](Extension.md#auditarbitraryextensionlifted_modal) · [`Arbitrary.Extension.localize_base`](Extension.md#auditarbitraryextensionlocalize_base) · [`Arbitrary.Extension.names_substitution`](Extension.md#auditarbitraryextensionnames_substitution) · [`Arbitrary.Extension.names_tarski`](Extension.md#auditarbitraryextensionnames_tarski) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening) · [`Modal.semantic_subst`](Modal.md#auditmodalsemantic_subst) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Extension.isolated_visible`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L77) · [Axioms](../axiomas.txt#L2259) · Parameters 5 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.isolated_visible {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison}
  (h : Audit.Arbitrary.Refinement.isolated M) (w : W) (a : Audit.Arbitrary.Observation.Term) :
  Audit.Modal.Holds M w (Audit.Arbitrary.Observation.formula a)
```

**Direct references** [`Arbitrary.Observation.at_any`](Observation.md#auditarbitraryobservationat_any) · [`Arbitrary.Refinement.isolated_eval`](Refinement.md#auditarbitraryrefinementisolated_eval)

### `Audit.Arbitrary.Extension.lift_exact`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L83) · [Axioms](../axiomas.txt#L2260) · Parameters 1 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.Extension.lift_exact.{u} (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Extension.lift D)) = D
```

**Direct references** [`Arbitrary.Extension.direct_formula`](Extension.md#auditarbitraryextensiondirect_formula) · [`Arbitrary.Extension.isolated_visible`](Extension.md#auditarbitraryextensionisolated_visible) · [`Arbitrary.Extension.localize_formula`](Extension.md#auditarbitraryextensionlocalize_formula)

### `Audit.Arbitrary.Extension.extension_iff`

[Proof](../../Audit/Arbitrary/Extension/ModalLift.lean#L101) · [Axioms](../axiomas.txt#L2261) · Parameters 1 · Proof parameters 0 · Transitive theorems 38

```lean
Audit.Arbitrary.Extension.extension_iff.{u} (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.Extendible D ↔ Audit.Arbitrary.Extension.Criterion D
```

**Direct references** [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.lifted_modal`](Extension.md#auditarbitraryextensionlifted_modal) · [`Arbitrary.Extension.necessary`](Extension.md#auditarbitraryextensionnecessary)

## [Audit/Arbitrary/Extension/Complete.lean](../../Audit/Arbitrary/Extension/Complete.lean)

### `Audit.Arbitrary.Extension.collection_ext`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L17) · [Axioms](../axiomas.txt#L2262) · Parameters 5 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.collection_ext {C Y : Audit.Arbitrary.Observation.Collection}
  (hc : Audit.Arbitrary.Observation.Presented C) (hy : Audit.Arbitrary.Observation.Presented Y)
  (e : Audit.Arbitrary.Observation.consequence C = Audit.Arbitrary.Observation.consequence Y) : C = Y
```

**Direct references** [`Arbitrary.Observation.satisfies_all`](Observation.md#auditarbitraryobservationsatisfies_all)

### `Audit.Arbitrary.Extension.semantic_cut`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L31) · [Axioms](../axiomas.txt#L2263) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.semantic_cut (C : Audit.Arbitrary.Observation.Collection)
  (Γ Δ : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term)
  (f : ∀ (q : Audit.Arbitrary.Observation.Term), q ∈ Δ → Audit.Arbitrary.Observation.consequence C Γ q)
  (h : Audit.Arbitrary.Observation.consequence C Δ p) : Audit.Arbitrary.Observation.consequence C Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.lift_observations`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L42) · [Axioms](../axiomas.txt#L2264) · Parameters 5 · Proof parameters 3 · Transitive theorems 49

```lean
Audit.Arbitrary.Extension.lift_observations.{v} {D : Audit.Arbitrary.Observation.Rules}
  {C : Audit.Arbitrary.Observation.Collection} (hc : Audit.Arbitrary.Observation.Presented C)
  (h : Audit.Arbitrary.Extension.Criterion D) (e : D = Audit.Arbitrary.Observation.consequence C) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Extension.lift D)) = C
```

**Direct references** [`Arbitrary.Extension.collection_ext`](Extension.md#auditarbitraryextensioncollection_ext) · [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.match_iff`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L47) · [Axioms](../axiomas.txt#L2265) · Parameters 2 · Proof parameters 0 · Transitive theorems 58

```lean
Audit.Arbitrary.Extension.match_iff.{v} (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.CompleteMatch C D ↔
    Audit.Arbitrary.Observation.Presented C ∧
      D = Audit.Arbitrary.Observation.consequence C ∧
        Audit.Arbitrary.Extension.ExtendsBase D ∧ Audit.Arbitrary.Extension.Uniform D
```

**Direct references** [`Arbitrary.Extension.Criterion.base`](Extension.md#auditarbitraryextensioncriterionbase) · [`Arbitrary.Extension.Criterion.uniform`](Extension.md#auditarbitraryextensioncriterionuniform) · [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_observations`](Extension.md#auditarbitraryextensionlift_observations) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.lifted_modal`](Extension.md#auditarbitraryextensionlifted_modal) · [`Arbitrary.Extension.necessary`](Extension.md#auditarbitraryextensionnecessary) · [`Arbitrary.Extension.semantic_cut`](Extension.md#auditarbitraryextensionsemantic_cut) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.unknown_extension_iff`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L59) · [Axioms](../axiomas.txt#L2266) · Parameters 2 · Proof parameters 0 · Transitive theorems 64

```lean
Audit.Arbitrary.Extension.unknown_extension_iff.{u, v} {L : Type u} (S : Audit.Arbitrary.Language L) :
  (∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf R) =
              Audit.Arbitrary.Observation.views S ∧
            Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R) =
                Audit.Arbitrary.Observation.direct S ∧
              ∀ (T K : Audit.Arbitrary.Table),
                Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K ↔ Audit.Arbitrary.Admits S T K) ↔
    Audit.Arbitrary.Observation.direct S =
        Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S) ∧
      Audit.Arbitrary.Extension.ExtendsBase (Audit.Arbitrary.Observation.direct S) ∧
        Audit.Arbitrary.Extension.Uniform (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Extension.match_iff`](Extension.md#auditarbitraryextensionmatch_iff) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies)

### `Audit.Arbitrary.Extension.regular_extension`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L71) · [Axioms](../axiomas.txt#L2267) · Parameters 3 · Proof parameters 1 · Transitive theorems 59

```lean
Audit.Arbitrary.Extension.regular_extension.{u, v} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Extension.CompleteMatch (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S) ↔
    Audit.Arbitrary.Extension.ExtendsBase (Audit.Arbitrary.Observation.direct S) ∧
      Audit.Arbitrary.Extension.Uniform (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Extension.match_iff`](Extension.md#auditarbitraryextensionmatch_iff) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible)

### `Audit.Arbitrary.Extension.modal_retraction`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L78) · [Axioms](../axiomas.txt#L2268) · Parameters 2 · Proof parameters 1 · Transitive theorems 62

```lean
Audit.Arbitrary.Extension.modal_retraction.{u, v} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  have S := Audit.Arbitrary.instanceOf R;
  have R' := Audit.Arbitrary.Extension.lift (Audit.Arbitrary.Observation.direct S);
  Audit.Modal.System R' ∧
    Audit.Modal.DistinguishesPossibility R' ∧
      Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R') =
          Audit.Arbitrary.Observation.direct S ∧
        Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf R') =
            Audit.Arbitrary.Observation.views S ∧
          ∀ (T K : Audit.Arbitrary.Table),
            Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R') T K ↔ Audit.Arbitrary.Admits S T K
```

**Direct references** [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_observations`](Extension.md#auditarbitraryextensionlift_observations) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.lifted_modal`](Extension.md#auditarbitraryextensionlifted_modal) · [`Arbitrary.Extension.necessary`](Extension.md#auditarbitraryextensionnecessary) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.reports_survive`

[Proof](../../Audit/Arbitrary/Extension/Complete.lean#L90) · [Axioms](../axiomas.txt#L2269) · Parameters 8 · Proof parameters 4 · Transitive theorems 35

```lean
Audit.Arbitrary.Extension.reports_survive.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} (ht : Audit.Arbitrary.Opposed T) (hr : Audit.Arbitrary.Admits S T K)
  (h : Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.direct S))
  (hc : Audit.Arbitrary.Extension.Criterion (Audit.Arbitrary.Observation.direct S)) :
  have R := Audit.Arbitrary.Extension.lift (Audit.Arbitrary.Observation.direct S);
  Audit.Modal.System R ∧
    Audit.Modal.DistinguishesPossibility R ∧
      R Audit.Argument.premises Audit.Argument.goal ∧
        R Audit.Argument.premises
            (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
          ¬R Audit.Argument.premises
                (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
            ¬R
                [Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np,
                  Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np]
                (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.lifted_modal`](Extension.md#auditarbitraryextensionlifted_modal) · [`Arbitrary.Observation.Separates.excludes`](Observation.md#auditarbitraryobservationseparatesexcludes) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.disputed_separation`](Observation.md#auditarbitraryobservationdisputed_separation) · [`Arbitrary.Observation.pair_sound`](Observation.md#auditarbitraryobservationpair_sound)

## [Audit/Arbitrary/Extension/FiniteTables.lean](../../Audit/Arbitrary/Extension/FiniteTables.lean)

### `Audit.Arbitrary.Extension.selections_length`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L24) · [Axioms](../axiomas.txt#L2270) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.selections_length {α : Type} (xs : List α) :
  (Audit.Arbitrary.Extension.selections xs).length = 2 ^ xs.length
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.select_predicate`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L29) · [Axioms](../axiomas.txt#L2271) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.select_predicate {α : Type} (xs : List α) (X : α → Prop) :
  ∃ ys, ys ∈ Audit.Arbitrary.Extension.selections xs ∧ ∀ (a : α), a ∈ ys ↔ a ∈ xs ∧ X a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.listed_predicates`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L49) · [Axioms](../axiomas.txt#L2272) · Parameters 3 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.listed_predicates {α : Type} (xs : List α) (h : ∀ (a : α), a ∈ xs) :
  ∃ ys, ys.length = 2 ^ xs.length ∧ ∀ (X : α → Prop), X ∈ ys
```

**Direct references** [`Arbitrary.Extension.select_predicate`](Extension.md#auditarbitraryextensionselect_predicate) · [`Arbitrary.Extension.selections_length`](Extension.md#auditarbitraryextensionselections_length)

### `Audit.Arbitrary.Extension.Listed.predicates`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L56) · [Axioms](../axiomas.txt#L2273) · Parameters 2 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.Listed.predicates {α : Type} (h : Audit.Arbitrary.Extension.Listed α) :
  Audit.Arbitrary.Extension.Listed (α → Prop)
```

**Direct references** [`Arbitrary.Extension.listed_predicates`](Extension.md#auditarbitraryextensionlisted_predicates)

### `Audit.Arbitrary.Extension.Listed.image`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L61) · [Axioms](../axiomas.txt#L2274) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.Listed.image {α β : Type} (h : Audit.Arbitrary.Extension.Listed α) (f : α → β)
  (surj : ∀ (b : β), ∃ a, f a = b) : Audit.Arbitrary.Extension.Listed β
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.Listed.subtype`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L69) · [Axioms](../axiomas.txt#L2275) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.Listed.subtype {α : Type} (h : Audit.Arbitrary.Extension.Listed α)
  (P : α → Prop) : Audit.Arbitrary.Extension.Listed { a // P a }
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.rows_covered`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L77) · [Axioms](../axiomas.txt#L2276) · Parameters 0 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Extension.rows_covered : ∃ xs, xs.length = 4096 ∧ ∀ (X : Audit.Arbitrary.Row), X ∈ xs
```

**Direct references** [`Arbitrary.Extension.listed_predicates`](Extension.md#auditarbitraryextensionlisted_predicates) · [`Arbitrary.literals_complete`](Arbitrary.md#auditarbitraryliterals_complete) · [`Arbitrary.literals_size`](Arbitrary.md#auditarbitraryliterals_size)

### `Audit.Arbitrary.Extension.listed_rows`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L82) · [Axioms](../axiomas.txt#L2277) · Parameters 0 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.Extension.listed_rows : Audit.Arbitrary.Extension.Listed Audit.Arbitrary.Row
```

**Direct references** [`Arbitrary.Extension.rows_covered`](Extension.md#auditarbitraryextensionrows_covered)

### `Audit.Arbitrary.Extension.values_bits`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L90) · [Axioms](../axiomas.txt#L2278) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.values_bits (v : Audit.Arbitrary.Extension.Values) :
  Audit.Arbitrary.Extension.values (Audit.Arbitrary.Extension.bits v) = v
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.dual_dual`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L94) · [Axioms](../axiomas.txt#L2279) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.dual_dual (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Extension.dual (Audit.Arbitrary.Extension.dual X) = X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.duality`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L100) · [Axioms](../axiomas.txt#L2280) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.duality (p : Audit.Arbitrary.Observation.Term) (X : Audit.Arbitrary.Row) :
  (Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.values X) p).neg ↔
    ¬Audit.Arbitrary.Extension.support p (Audit.Arbitrary.Extension.dual X)
```

**Direct references** [`Arbitrary.Extension.dual_dual`](Extension.md#auditarbitraryextensiondual_dual)

### `Audit.Arbitrary.Extension.one_table`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L118) · [Axioms](../axiomas.txt#L2281) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Extension.one_table {p q : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Extension.support p = Audit.Arbitrary.Extension.support q ↔
    ∀ (v : Audit.Arbitrary.Extension.Values),
      Audit.Arbitrary.Extension.read v p = Audit.Arbitrary.Extension.read v q
```

**Direct references** [`Arbitrary.Extension.duality`](Extension.md#auditarbitraryextensionduality) · [`Arbitrary.Extension.values_bits`](Extension.md#auditarbitraryextensionvalues_bits) · [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Arbitrary.Extension.table_valid`

[Proof](../../Audit/Arbitrary/Extension/FiniteTables.lean#L131) · [Axioms](../axiomas.txt#L2282) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.table_valid (Γ : List Audit.Arbitrary.Observation.Term)
  (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.valid Γ p ↔
    ∀ (X : Audit.Arbitrary.Row),
      (∀ (q : Audit.Arbitrary.Observation.Term), q ∈ Γ → Audit.Arbitrary.Extension.support q X) →
        Audit.Arbitrary.Extension.support p X
```

No direct references to other indexed theorems.

## [Audit/Arbitrary/Extension/NormalForms.lean](../../Audit/Arbitrary/Extension/NormalForms.lean)

### `Audit.Arbitrary.Extension.table_space_finite`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L22) · [Axioms](../axiomas.txt#L2283) · Parameters 0 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Extension.table_space_finite :
  Audit.Arbitrary.Extension.Listed Audit.Arbitrary.Extension.TableSpace
```

**Direct references** [`Arbitrary.Extension.Listed.predicates`](Extension.md#auditarbitraryextensionlistedpredicates) · [`Arbitrary.Extension.Listed.subtype`](Extension.md#auditarbitraryextensionlistedsubtype) · [`Arbitrary.Extension.listed_rows`](Extension.md#auditarbitraryextensionlisted_rows)

### `Audit.Arbitrary.Extension.support_mono`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L24) · [Axioms](../axiomas.txt#L2284) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.support_mono (p : Audit.Arbitrary.Observation.Term) (X Y : Audit.Arbitrary.Row)
  (h : Audit.Arbitrary.Extension.Included X Y) :
  (Audit.Arbitrary.Extension.support p X → Audit.Arbitrary.Extension.support p Y) ∧
    ((Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.values X) p).neg →
      (Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.values Y) p).neg)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.constant_row`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L34) · [Axioms](../axiomas.txt#L2285) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.constant_row (p : Audit.Arbitrary.Observation.Term) (b : Prop) :
  ((Audit.Arbitrary.Extension.support p fun x => b) ↔ b) ∧
    ((Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.values fun x => b) p).neg ↔ b)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.proper_support`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L43) · [Axioms](../axiomas.txt#L2286) · Parameters 1 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.proper_support (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.Proper (Audit.Arbitrary.Extension.support p)
```

**Direct references** [`Arbitrary.Extension.constant_row`](Extension.md#auditarbitraryextensionconstant_row) · [`Arbitrary.Extension.support_mono`](Extension.md#auditarbitraryextensionsupport_mono)

### `Audit.Arbitrary.Extension.support_join`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L51) · [Axioms](../axiomas.txt#L2287) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.support_join (p q : Audit.Arbitrary.Observation.Term) (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Extension.support (Audit.Arbitrary.Extension.disjunction p q) X ↔
    Audit.Arbitrary.Extension.support p X ∨ Audit.Arbitrary.Extension.support q X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.literal_table`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L54) · [Axioms](../axiomas.txt#L2288) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.literal_table (a : Audit.Arbitrary.Literal) (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Extension.support (Audit.Arbitrary.Observation.ofLiteral a) X ↔ X a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.monomial`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L57) · [Axioms](../axiomas.txt#L2289) · Parameters 2 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.monomial (xs : List Audit.Arbitrary.Literal) (hne : xs ≠ []) :
  ∃ p,
    ∀ (X : Audit.Arbitrary.Row),
      Audit.Arbitrary.Extension.support p X ↔ ∀ (a : Audit.Arbitrary.Literal), a ∈ xs → X a
```

**Direct references** [`Arbitrary.Extension.literal_table`](Extension.md#auditarbitraryextensionliteral_table)

### `Audit.Arbitrary.Extension.principal`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L71) · [Axioms](../axiomas.txt#L2290) · Parameters 2 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Extension.principal (X : Audit.Arbitrary.Row) (h : X ≠ fun x => False) :
  ∃ p,
    ∀ (Y : Audit.Arbitrary.Row),
      Audit.Arbitrary.Extension.support p Y ↔ Audit.Arbitrary.Extension.Included X Y
```

**Direct references** [`Arbitrary.Extension.monomial`](Extension.md#auditarbitraryextensionmonomial) · [`Arbitrary.mem_listing`](Arbitrary.md#auditarbitrarymem_listing)

### `Audit.Arbitrary.Extension.join_principals`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L84) · [Axioms](../axiomas.txt#L2291) · Parameters 3 · Proof parameters 2 · Transitive theorems 6

```lean
Audit.Arbitrary.Extension.join_principals (xs : List Audit.Arbitrary.Row) (hne : xs ≠ [])
  (h : ∀ (X : Audit.Arbitrary.Row), X ∈ xs → X ≠ fun x => False) :
  ∃ p,
    ∀ (Y : Audit.Arbitrary.Row),
      Audit.Arbitrary.Extension.support p Y ↔ ∃ X, X ∈ xs ∧ Audit.Arbitrary.Extension.Included X Y
```

**Direct references** [`Arbitrary.Extension.principal`](Extension.md#auditarbitraryextensionprincipal) · [`Arbitrary.Extension.support_join`](Extension.md#auditarbitraryextensionsupport_join)

### `Audit.Arbitrary.Extension.exact_tables`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L107) · [Axioms](../axiomas.txt#L2292) · Parameters 1 · Proof parameters 0 · Transitive theorems 16

```lean
Audit.Arbitrary.Extension.exact_tables (f : Audit.Arbitrary.Row → Prop) :
  (∃ p, Audit.Arbitrary.Extension.support p = f) ↔ Audit.Arbitrary.Extension.Proper f
```

**Direct references** [`Arbitrary.Extension.join_principals`](Extension.md#auditarbitraryextensionjoin_principals) · [`Arbitrary.Extension.listed_rows`](Extension.md#auditarbitraryextensionlisted_rows) · [`Arbitrary.Extension.proper_support`](Extension.md#auditarbitraryextensionproper_support) · [`Arbitrary.Extension.select_predicate`](Extension.md#auditarbitraryextensionselect_predicate)

### `Audit.Arbitrary.Extension.representative_spec`

[Proof](../../Audit/Arbitrary/Extension/NormalForms.lean#L134) · [Axioms](../axiomas.txt#L2293) · Parameters 1 · Proof parameters 0 · Transitive theorems 17

```lean
Audit.Arbitrary.Extension.representative_spec (a : Audit.Arbitrary.Extension.TableSpace) :
  Audit.Arbitrary.Extension.signature (Audit.Arbitrary.Extension.representative a) = a
```

**Direct references** [`Arbitrary.Extension.exact_tables`](Extension.md#auditarbitraryextensionexact_tables)

## [Audit/Arbitrary/Extension/FiniteQuotient.lean](../../Audit/Arbitrary/Extension/FiniteQuotient.lean)

### `Audit.Arbitrary.Extension.same_support`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L17) · [Axioms](../axiomas.txt#L2294) · Parameters 2 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.same_support {p q : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Extension.signature p = Audit.Arbitrary.Extension.signature q ↔
    Audit.Arbitrary.Extension.support p = Audit.Arbitrary.Extension.support q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.signature_inside`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L20) · [Axioms](../axiomas.txt#L2295) · Parameters 5 · Proof parameters 2 · Transitive theorems 9

```lean
Audit.Arbitrary.Extension.signature_inside {p q : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Extension.signature p = Audit.Arbitrary.Extension.signature q)
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (i : Audit.Arbitrary.Observation.Position f) :
  Audit.Arbitrary.Extension.signature (f p) = Audit.Arbitrary.Extension.signature (f q)
```

**Direct references** [`Arbitrary.Extension.one_table`](Extension.md#auditarbitraryextensionone_table) · [`Arbitrary.Extension.same_support`](Extension.md#auditarbitraryextensionsame_support)

### `Audit.Arbitrary.Extension.valid_exchange`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L31) · [Axioms](../axiomas.txt#L2296) · Parameters 2 · Proof parameters 0 · Transitive theorems 11

```lean
Audit.Arbitrary.Extension.valid_exchange {p q : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Observation.Interchange Audit.Arbitrary.Extension.valid p q ↔
    Audit.Arbitrary.Extension.signature p = Audit.Arbitrary.Extension.signature q
```

**Direct references** [`Arbitrary.Extension.same_support`](Extension.md#auditarbitraryextensionsame_support) · [`Arbitrary.Extension.signature_inside`](Extension.md#auditarbitraryextensionsignature_inside) · [`Arbitrary.Extension.table_valid`](Extension.md#auditarbitraryextensiontable_valid)

### `Audit.Arbitrary.Extension.extends_alias`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L45) · [Axioms](../axiomas.txt#L2297) · Parameters 7 · Proof parameters 3 · Transitive theorems 14

```lean
Audit.Arbitrary.Extension.extends_alias {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (hd : D = Audit.Arbitrary.Observation.consequence C) (hb : Audit.Arbitrary.Extension.ExtendsBase D)
  (e : Audit.Arbitrary.Extension.signature p = Audit.Arbitrary.Extension.signature q) :
  Audit.Arbitrary.Observation.Alias C D p q
```

**Direct references** [`Arbitrary.Extension.valid_exchange`](Extension.md#auditarbitraryextensionvalid_exchange) · [`Arbitrary.Observation.consequence_alias`](Observation.md#auditarbitraryobservationconsequence_alias)

### `Audit.Arbitrary.Extension.image_signature`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L55) · [Axioms](../axiomas.txt#L2298) · Parameters 5 · Proof parameters 2 · Transitive theorems 33

```lean
Audit.Arbitrary.Extension.image_signature {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hd : D = Audit.Arbitrary.Observation.consequence C)
  (hb : Audit.Arbitrary.Extension.ExtendsBase D) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.fromTable C D (Audit.Arbitrary.Extension.signature p) =
    Audit.Arbitrary.Observation.image C D p
```

**Direct references** [`Arbitrary.Extension.extends_alias`](Extension.md#auditarbitraryextensionextends_alias) · [`Arbitrary.Extension.representative_spec`](Extension.md#auditarbitraryextensionrepresentative_spec) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Extension.table_onto`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L59) · [Axioms](../axiomas.txt#L2299) · Parameters 4 · Proof parameters 2 · Transitive theorems 34

```lean
Audit.Arbitrary.Extension.table_onto {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hd : D = Audit.Arbitrary.Observation.consequence C)
  (hb : Audit.Arbitrary.Extension.ExtendsBase D) :
  Audit.Arbitrary.Observation.Onto (Audit.Arbitrary.Extension.fromTable C D)
```

**Direct references** [`Arbitrary.Extension.image_signature`](Extension.md#auditarbitraryextensionimage_signature)

### `Audit.Arbitrary.Extension.quotient_finite`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L65) · [Axioms](../axiomas.txt#L2300) · Parameters 4 · Proof parameters 2 · Transitive theorems 39

```lean
Audit.Arbitrary.Extension.quotient_finite {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hd : D = Audit.Arbitrary.Observation.consequence C)
  (hb : Audit.Arbitrary.Extension.ExtendsBase D) :
  Audit.Arbitrary.Extension.Listed (Audit.Arbitrary.Observation.Carrier C D)
```

**Direct references** [`Arbitrary.Extension.Listed.image`](Extension.md#auditarbitraryextensionlistedimage) · [`Arbitrary.Extension.table_onto`](Extension.md#auditarbitraryextensiontable_onto) · [`Arbitrary.Extension.table_space_finite`](Extension.md#auditarbitraryextensiontable_space_finite)

### `Audit.Arbitrary.Extension.modal_quotient`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L69) · [Axioms](../axiomas.txt#L2301) · Parameters 2 · Proof parameters 1 · Transitive theorems 89

```lean
Audit.Arbitrary.Extension.modal_quotient.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  have S := Audit.Arbitrary.instanceOf R;
  have U :=
    Audit.Arbitrary.Observation.factor (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S);
  Audit.Arbitrary.Extension.Listed
      (Audit.Arbitrary.Observation.Carrier (Audit.Arbitrary.Observation.views S)
        (Audit.Arbitrary.Observation.direct S)) ∧
    Audit.Arbitrary.Observation.Covered U ∧
      Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S ∧
        Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
          (∀ (T K : Audit.Arbitrary.Table), Audit.Arbitrary.Admits U T K ↔ Audit.Arbitrary.Admits S T K) ∧
            Audit.Arbitrary.Observation.Onto
              (Audit.Arbitrary.Extension.fromTable (Audit.Arbitrary.Observation.views S)
                (Audit.Arbitrary.Observation.direct S))
```

**Direct references** [`Arbitrary.Extension.Criterion.base`](Extension.md#auditarbitraryextensioncriterionbase) · [`Arbitrary.Extension.necessary`](Extension.md#auditarbitraryextensionnecessary) · [`Arbitrary.Extension.quotient_finite`](Extension.md#auditarbitraryextensionquotient_finite) · [`Arbitrary.Extension.table_onto`](Extension.md#auditarbitraryextensiontable_onto) · [`Arbitrary.Observation.factor_covered`](Observation.md#auditarbitraryobservationfactor_covered) · [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_views`](Observation.md#auditarbitraryobservationfactor_views) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.regular_generated`](Observation.md#auditarbitraryobservationregular_generated) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.base_direct`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L82) · [Axioms](../axiomas.txt#L2302) · Parameters 0 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Extension.base_direct.{u} :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf Audit.Modal.Entails) =
    Audit.Arbitrary.Extension.valid
```

**Direct references** [`Arbitrary.Extension.direct_formula`](Extension.md#auditarbitraryextensiondirect_formula) · [`Arbitrary.Extension.valid_iff`](Extension.md#auditarbitraryextensionvalid_iff)

### `Audit.Arbitrary.Extension.base_system`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L86) · [Axioms](../axiomas.txt#L2303) · Parameters 0 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Extension.base_system : Audit.Modal.System Audit.Modal.Entails
```

**Direct references** [`Modal.entailment_system`](Modal.md#auditmodalentailment_system)

### `Audit.Arbitrary.Extension.base_alias`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L89) · [Axioms](../axiomas.txt#L2304) · Parameters 2 · Proof parameters 0 · Transitive theorems 39

```lean
Audit.Arbitrary.Extension.base_alias.{u} {p q : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Observation.Alias
      (Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf Audit.Modal.Entails))
      (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf Audit.Modal.Entails)) p q ↔
    Audit.Arbitrary.Extension.signature p = Audit.Arbitrary.Extension.signature q
```

**Direct references** [`Arbitrary.Extension.base_direct`](Extension.md#auditarbitraryextensionbase_direct) · [`Arbitrary.Extension.base_system`](Extension.md#auditarbitraryextensionbase_system) · [`Arbitrary.Extension.valid_exchange`](Extension.md#auditarbitraryextensionvalid_exchange) · [`Arbitrary.Observation.regular_alias`](Observation.md#auditarbitraryobservationregular_alias) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.base_sharp`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L94) · [Axioms](../axiomas.txt#L2305) · Parameters 0 · Proof parameters 0 · Transitive theorems 102

```lean
Audit.Arbitrary.Extension.base_sharp.{u} :
  have S := Audit.Arbitrary.instanceOf Audit.Modal.Entails;
  have f :=
    Audit.Arbitrary.Extension.fromTable (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S);
  Audit.Arbitrary.Observation.Onto f ∧ ∀ (a b : Audit.Arbitrary.Extension.TableSpace), f a = f b → a = b
```

**Direct references** [`Arbitrary.Extension.base_alias`](Extension.md#auditarbitraryextensionbase_alias) · [`Arbitrary.Extension.base_system`](Extension.md#auditarbitraryextensionbase_system) · [`Arbitrary.Extension.modal_quotient`](Extension.md#auditarbitraryextensionmodal_quotient) · [`Arbitrary.Extension.representative_spec`](Extension.md#auditarbitraryextensionrepresentative_spec) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Extension.base_lower`

[Proof](../../Audit/Arbitrary/Extension/FiniteQuotient.lean#L106) · [Axioms](../axiomas.txt#L2306) · Parameters 6 · Proof parameters 2 · Transitive theorems 30

```lean
Audit.Arbitrary.Extension.base_lower.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Observation.direct S = Audit.Arbitrary.Extension.valid)
  (a b : Audit.Arbitrary.Extension.TableSpace) :
  Audit.Arbitrary.Observation.interpret S (Audit.Arbitrary.Extension.representative a) =
      Audit.Arbitrary.Observation.interpret S (Audit.Arbitrary.Extension.representative b) →
    a = b
```

**Direct references** [`Arbitrary.Extension.representative_spec`](Extension.md#auditarbitraryextensionrepresentative_spec) · [`Arbitrary.Extension.valid_exchange`](Extension.md#auditarbitraryextensionvalid_exchange) · [`Arbitrary.Observation.kernel_alias`](Observation.md#auditarbitraryobservationkernel_alias)

## [Audit/Arbitrary/Extension/Teams.lean](../../Audit/Arbitrary/Extension/Teams.lean)

### `Audit.Arbitrary.Extension.respects_signature`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L23) · [Axioms](../axiomas.txt#L2307) · Parameters 5 · Proof parameters 2 · Transitive theorems 12

```lean
Audit.Arbitrary.Extension.respects_signature {X : Audit.Arbitrary.Observation.Theory}
  (h : Audit.Arbitrary.Observation.satisfies Audit.Arbitrary.Extension.valid X)
  {p q : Audit.Arbitrary.Observation.Term}
  (e : Audit.Arbitrary.Extension.signature p = Audit.Arbitrary.Extension.signature q) : X p ↔ X q
```

**Direct references** [`Arbitrary.Extension.valid_exchange`](Extension.md#auditarbitraryextensionvalid_exchange)

### `Audit.Arbitrary.Extension.finite_basis`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L28) · [Axioms](../axiomas.txt#L2308) · Parameters 2 · Proof parameters 1 · Transitive theorems 31

```lean
Audit.Arbitrary.Extension.finite_basis {X : Audit.Arbitrary.Observation.Theory}
  (h : Audit.Arbitrary.Observation.satisfies Audit.Arbitrary.Extension.valid X) :
  ∃ Γ,
    (∀ (p : Audit.Arbitrary.Observation.Term), p ∈ Γ → X p) ∧
      ∀ (Y : Audit.Arbitrary.Row),
        (∀ (p : Audit.Arbitrary.Observation.Term), p ∈ Γ → Audit.Arbitrary.Extension.support p Y) ↔
          Audit.Arbitrary.Extension.points X Y
```

**Direct references** [`Arbitrary.Extension.representative_spec`](Extension.md#auditarbitraryextensionrepresentative_spec) · [`Arbitrary.Extension.respects_signature`](Extension.md#auditarbitraryextensionrespects_signature) · [`Arbitrary.Extension.same_support`](Extension.md#auditarbitraryextensionsame_support) · [`Arbitrary.Extension.select_predicate`](Extension.md#auditarbitraryextensionselect_predicate) · [`Arbitrary.Extension.table_space_finite`](Extension.md#auditarbitraryextensiontable_space_finite)

### `Audit.Arbitrary.Extension.theory_valid`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L47) · [Axioms](../axiomas.txt#L2309) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.theory_valid (W : Audit.Arbitrary.Extension.Team) :
  Audit.Arbitrary.Observation.satisfies Audit.Arbitrary.Extension.valid (Audit.Arbitrary.Extension.theory W)
```

**Direct references** [`Arbitrary.Extension.table_valid`](Extension.md#auditarbitraryextensiontable_valid)

### `Audit.Arbitrary.Extension.theory_points`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L50) · [Axioms](../axiomas.txt#L2310) · Parameters 2 · Proof parameters 1 · Transitive theorems 32

```lean
Audit.Arbitrary.Extension.theory_points {X : Audit.Arbitrary.Observation.Theory}
  (h : Audit.Arbitrary.Observation.satisfies Audit.Arbitrary.Extension.valid X) :
  Audit.Arbitrary.Extension.theory (Audit.Arbitrary.Extension.points X) = X
```

**Direct references** [`Arbitrary.Extension.finite_basis`](Extension.md#auditarbitraryextensionfinite_basis) · [`Arbitrary.Extension.table_valid`](Extension.md#auditarbitraryextensiontable_valid)

### `Audit.Arbitrary.Extension.represented_iff`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L59) · [Axioms](../axiomas.txt#L2311) · Parameters 1 · Proof parameters 0 · Transitive theorems 34

```lean
Audit.Arbitrary.Extension.represented_iff (X : Audit.Arbitrary.Observation.Theory) :
  (∃ W, Audit.Arbitrary.Extension.theory W = X) ↔
    Audit.Arbitrary.Observation.satisfies Audit.Arbitrary.Extension.valid X
```

**Direct references** [`Arbitrary.Extension.theory_points`](Extension.md#auditarbitraryextensiontheory_points) · [`Arbitrary.Extension.theory_valid`](Extension.md#auditarbitraryextensiontheory_valid)

### `Audit.Arbitrary.Extension.finite_theories`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L62) · [Axioms](../axiomas.txt#L2312) · Parameters 0 · Proof parameters 0 · Transitive theorems 35

```lean
Audit.Arbitrary.Extension.finite_theories :
  Audit.Arbitrary.Extension.Listed
    { X // Audit.Arbitrary.Observation.satisfies Audit.Arbitrary.Extension.valid X }
```

**Direct references** [`Arbitrary.Extension.Listed.image`](Extension.md#auditarbitraryextensionlistedimage) · [`Arbitrary.Extension.Listed.predicates`](Extension.md#auditarbitraryextensionlistedpredicates) · [`Arbitrary.Extension.listed_rows`](Extension.md#auditarbitraryextensionlisted_rows) · [`Arbitrary.Extension.theory_points`](Extension.md#auditarbitraryextensiontheory_points) · [`Arbitrary.Extension.theory_valid`](Extension.md#auditarbitraryextensiontheory_valid)

### `Audit.Arbitrary.Extension.change_read`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L73) · [Axioms](../axiomas.txt#L2313) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.change_read (σ : Audit.Arbitrary.Extension.Assignment) (Y : Audit.Arbitrary.Row)
  (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.values (Audit.Arbitrary.Extension.change σ Y))
      p =
    Audit.Arbitrary.Extension.read (Audit.Arbitrary.Extension.values Y)
      (Audit.Arbitrary.Extension.replace σ p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.change_support`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L80) · [Axioms](../axiomas.txt#L2314) · Parameters 3 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.change_support (σ : Audit.Arbitrary.Extension.Assignment)
  (Y : Audit.Arbitrary.Row) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.support p (Audit.Arbitrary.Extension.change σ Y) ↔
    Audit.Arbitrary.Extension.support (Audit.Arbitrary.Extension.replace σ p) Y
```

**Direct references** [`Arbitrary.Extension.change_read`](Extension.md#auditarbitraryextensionchange_read)

### `Audit.Arbitrary.Extension.push_theory`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L85) · [Axioms](../axiomas.txt#L2315) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.push_theory (σ : Audit.Arbitrary.Extension.Assignment)
  (W : Audit.Arbitrary.Extension.Team) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.theory
      (Audit.Arbitrary.Extension.pushRows (Audit.Arbitrary.Extension.change σ) W) p ↔
    Audit.Arbitrary.Extension.theory W (Audit.Arbitrary.Extension.replace σ p)
```

**Direct references** [`Arbitrary.Extension.change_support`](Extension.md#auditarbitraryextensionchange_support)

### `Audit.Arbitrary.Extension.models_invariant`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L100) · [Axioms](../axiomas.txt#L2316) · Parameters 2 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.models_invariant {D : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Uniform D) :
  Audit.Arbitrary.Extension.Invariant (Audit.Arbitrary.Extension.models D)
```

**Direct references** [`Arbitrary.Extension.push_theory`](Extension.md#auditarbitraryextensionpush_theory)

### `Audit.Arbitrary.Extension.team_criterion`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L108) · [Axioms](../axiomas.txt#L2317) · Parameters 2 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Extension.team_criterion {F : Audit.Arbitrary.Extension.Teams}
  (h : Audit.Arbitrary.Extension.Invariant F) :
  Audit.Arbitrary.Extension.Criterion (Audit.Arbitrary.Extension.entail F)
```

**Direct references** [`Arbitrary.Extension.push_theory`](Extension.md#auditarbitraryextensionpush_theory) · [`Arbitrary.Extension.theory_valid`](Extension.md#auditarbitraryextensiontheory_valid)

### `Audit.Arbitrary.Extension.criterion_models`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L117) · [Axioms](../axiomas.txt#L2318) · Parameters 2 · Proof parameters 1 · Transitive theorems 36

```lean
Audit.Arbitrary.Extension.criterion_models {D : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Criterion D) :
  Audit.Arbitrary.Extension.entail (Audit.Arbitrary.Extension.models D) = D
```

**Direct references** [`Arbitrary.Extension.Criterion.base`](Extension.md#auditarbitraryextensioncriterionbase) · [`Arbitrary.Extension.Criterion.cut`](Extension.md#auditarbitraryextensioncriterioncut) · [`Arbitrary.Extension.Criterion.member`](Extension.md#auditarbitraryextensioncriterionmember) · [`Arbitrary.Extension.theory_points`](Extension.md#auditarbitraryextensiontheory_points)

### `Audit.Arbitrary.Extension.team_extension_iff`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L135) · [Axioms](../axiomas.txt#L2319) · Parameters 1 · Proof parameters 0 · Transitive theorems 78

```lean
Audit.Arbitrary.Extension.team_extension_iff.{u} (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.Extendible D ↔
    ∃ F, Audit.Arbitrary.Extension.Invariant F ∧ Audit.Arbitrary.Extension.entail F = D
```

**Direct references** [`Arbitrary.Extension.Criterion.uniform`](Extension.md#auditarbitraryextensioncriterionuniform) · [`Arbitrary.Extension.criterion_models`](Extension.md#auditarbitraryextensioncriterion_models) · [`Arbitrary.Extension.extension_iff`](Extension.md#auditarbitraryextensionextension_iff) · [`Arbitrary.Extension.models_invariant`](Extension.md#auditarbitraryextensionmodels_invariant) · [`Arbitrary.Extension.team_criterion`](Extension.md#auditarbitraryextensionteam_criterion)

### `Audit.Arbitrary.Extension.finitely_many_visible`

[Proof](../../Audit/Arbitrary/Extension/Teams.lean#L143) · [Axioms](../axiomas.txt#L2320) · Parameters 0 · Proof parameters 0 · Transitive theorems 80

```lean
Audit.Arbitrary.Extension.finitely_many_visible.{u} :
  Audit.Arbitrary.Extension.Listed { D // Audit.Arbitrary.Extension.Extendible D }
```

**Direct references** [`Arbitrary.Extension.Listed.image`](Extension.md#auditarbitraryextensionlistedimage) · [`Arbitrary.Extension.Listed.predicates`](Extension.md#auditarbitraryextensionlistedpredicates) · [`Arbitrary.Extension.Listed.subtype`](Extension.md#auditarbitraryextensionlistedsubtype) · [`Arbitrary.Extension.listed_rows`](Extension.md#auditarbitraryextensionlisted_rows) · [`Arbitrary.Extension.team_extension_iff`](Extension.md#auditarbitraryextensionteam_extension_iff)

## [Audit/Arbitrary/Extension/Least.lean](../../Audit/Arbitrary/Extension/Least.lean)

### `Audit.Arbitrary.Extension.apply_fill`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L22) · [Axioms](../axiomas.txt#L2321) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.apply_fill (τ : Audit.Arbitrary.Extension.Assignment)
  (a : Audit.Arbitrary.Extension.Pattern) (i : Audit.Modal.World) :
  Audit.Arbitrary.Extension.Pattern.fill i (Audit.Arbitrary.Extension.Pattern.applyTo τ a) =
    Audit.Arbitrary.Extension.replace τ (Audit.Arbitrary.Extension.Pattern.fill i a)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.change_compose`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L31) · [Axioms](../axiomas.txt#L2322) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Extension.change_compose (σ τ : Audit.Arbitrary.Extension.Assignment)
  (Y : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Extension.change σ (Audit.Arbitrary.Extension.change τ Y) =
    Audit.Arbitrary.Extension.change (Audit.Arbitrary.Extension.compose σ τ) Y
```

**Direct references** [`Arbitrary.Extension.apply_fill`](Extension.md#auditarbitraryextensionapply_fill) · [`Arbitrary.Extension.change_read`](Extension.md#auditarbitraryextensionchange_read)

### `Audit.Arbitrary.Extension.push_identity`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L39) · [Axioms](../axiomas.txt#L2323) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.push_identity (W : Audit.Arbitrary.Extension.Team) :
  Audit.Arbitrary.Extension.pushRows
      (Audit.Arbitrary.Extension.change Audit.Arbitrary.Extension.Pattern.localClaim) W =
    W
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.push_compose`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L45) · [Axioms](../axiomas.txt#L2324) · Parameters 3 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.push_compose (σ τ : Audit.Arbitrary.Extension.Assignment)
  (W : Audit.Arbitrary.Extension.Team) :
  Audit.Arbitrary.Extension.pushRows (Audit.Arbitrary.Extension.change σ)
      (Audit.Arbitrary.Extension.pushRows (Audit.Arbitrary.Extension.change τ) W) =
    Audit.Arbitrary.Extension.pushRows
      (Audit.Arbitrary.Extension.change (Audit.Arbitrary.Extension.compose σ τ)) W
```

**Direct references** [`Arbitrary.Extension.change_compose`](Extension.md#auditarbitraryextensionchange_compose)

### `Audit.Arbitrary.Extension.robust_invariant`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L63) · [Axioms](../axiomas.txt#L2325) · Parameters 1 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Extension.robust_invariant (P : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.Invariant (Audit.Arbitrary.Extension.robust P)
```

**Direct references** [`Arbitrary.Extension.push_compose`](Extension.md#auditarbitraryextensionpush_compose)

### `Audit.Arbitrary.Extension.robust_iff`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L68) · [Axioms](../axiomas.txt#L2326) · Parameters 2 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Extension.robust_iff (P : Audit.Arbitrary.Observation.Rules)
  (W : Audit.Arbitrary.Extension.Team) :
  Audit.Arbitrary.Extension.robust P W ↔
    ∀ (σ : Audit.Arbitrary.Extension.Assignment) (Γ : List Audit.Arbitrary.Observation.Term)
      (p : Audit.Arbitrary.Observation.Term),
      P Γ p →
        (∀ (q : Audit.Arbitrary.Observation.Term),
            q ∈ Γ → Audit.Arbitrary.Extension.theory W (Audit.Arbitrary.Extension.replace σ q)) →
          Audit.Arbitrary.Extension.theory W (Audit.Arbitrary.Extension.replace σ p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.generated_modal`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L73) · [Axioms](../axiomas.txt#L2327) · Parameters 1 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.Extension.generated_modal (P : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.Criterion (Audit.Arbitrary.Extension.generated P)
```

**Direct references** [`Arbitrary.Extension.robust_invariant`](Extension.md#auditarbitraryextensionrobust_invariant) · [`Arbitrary.Extension.team_criterion`](Extension.md#auditarbitraryextensionteam_criterion)

### `Audit.Arbitrary.Extension.contains_rules`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L76) · [Axioms](../axiomas.txt#L2328) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Extension.contains_rules (P : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.Includes P (Audit.Arbitrary.Extension.generated P)
```

**Direct references** [`Arbitrary.Extension.push_identity`](Extension.md#auditarbitraryextensionpush_identity)

### `Audit.Arbitrary.Extension.generated_least`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L82) · [Axioms](../axiomas.txt#L2329) · Parameters 4 · Proof parameters 2 · Transitive theorems 42

```lean
Audit.Arbitrary.Extension.generated_least {D P : Audit.Arbitrary.Observation.Rules}
  (h : Audit.Arbitrary.Extension.Criterion D) (inc : Audit.Arbitrary.Extension.Includes P D) :
  Audit.Arbitrary.Extension.Includes (Audit.Arbitrary.Extension.generated P) D
```

**Direct references** [`Arbitrary.Extension.Criterion.uniform`](Extension.md#auditarbitraryextensioncriterionuniform) · [`Arbitrary.Extension.criterion_models`](Extension.md#auditarbitraryextensioncriterion_models) · [`Arbitrary.Extension.models_invariant`](Extension.md#auditarbitraryextensionmodels_invariant)

### `Audit.Arbitrary.Extension.generated_iff`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L90) · [Axioms](../axiomas.txt#L2330) · Parameters 3 · Proof parameters 0 · Transitive theorems 86

```lean
Audit.Arbitrary.Extension.generated_iff.{u} (P : Audit.Arbitrary.Observation.Rules)
  (Γ : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Extension.generated P Γ p ↔
    ∀ (D : Audit.Arbitrary.Observation.Rules),
      Audit.Arbitrary.Extension.Extendible D → Audit.Arbitrary.Extension.Includes P D → D Γ p
```

**Direct references** [`Arbitrary.Extension.contains_rules`](Extension.md#auditarbitraryextensioncontains_rules) · [`Arbitrary.Extension.extension_iff`](Extension.md#auditarbitraryextensionextension_iff) · [`Arbitrary.Extension.generated_least`](Extension.md#auditarbitraryextensiongenerated_least) · [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal)

### `Audit.Arbitrary.Extension.counterteam_iff`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L103) · [Axioms](../axiomas.txt#L2331) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.counterteam_iff (P : Audit.Arbitrary.Observation.Rules)
  (Γ : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term) :
  ¬Audit.Arbitrary.Extension.generated P Γ p ↔
    ∃ W, Audit.Arbitrary.Extension.robust P W ∧ Audit.Arbitrary.Extension.Refutes W Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.fits_iff`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L113) · [Axioms](../axiomas.txt#L2332) · Parameters 2 · Proof parameters 0 · Transitive theorems 87

```lean
Audit.Arbitrary.Extension.fits_iff.{u} (P N : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.Fits P N ↔
    ∀ (Γ : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term),
      N Γ p → ∃ W, Audit.Arbitrary.Extension.robust P W ∧ Audit.Arbitrary.Extension.Refutes W Γ p
```

**Direct references** [`Arbitrary.Extension.contains_rules`](Extension.md#auditarbitraryextensioncontains_rules) · [`Arbitrary.Extension.counterteam_iff`](Extension.md#auditarbitraryextensioncounterteam_iff) · [`Arbitrary.Extension.extension_iff`](Extension.md#auditarbitraryextensionextension_iff) · [`Arbitrary.Extension.generated_least`](Extension.md#auditarbitraryextensiongenerated_least) · [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal) · [`Arbitrary.Extension.necessary`](Extension.md#auditarbitraryextensionnecessary)

### `Audit.Arbitrary.Extension.generated_idempotent`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L124) · [Axioms](../axiomas.txt#L2333) · Parameters 1 · Proof parameters 0 · Transitive theorems 52

```lean
Audit.Arbitrary.Extension.generated_idempotent (P : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Extension.generated (Audit.Arbitrary.Extension.generated P) =
    Audit.Arbitrary.Extension.generated P
```

**Direct references** [`Arbitrary.Extension.contains_rules`](Extension.md#auditarbitraryextensioncontains_rules) · [`Arbitrary.Extension.generated_least`](Extension.md#auditarbitraryextensiongenerated_least) · [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal)

### `Audit.Arbitrary.Extension.least_unique`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L129) · [Axioms](../axiomas.txt#L2334) · Parameters 5 · Proof parameters 3 · Transitive theorems 52

```lean
Audit.Arbitrary.Extension.least_unique (P D : Audit.Arbitrary.Observation.Rules)
  (h : Audit.Arbitrary.Extension.Criterion D) (inc : Audit.Arbitrary.Extension.Includes P D)
  (least :
    ∀ (E : Audit.Arbitrary.Observation.Rules),
      Audit.Arbitrary.Extension.Criterion E →
        Audit.Arbitrary.Extension.Includes P E → Audit.Arbitrary.Extension.Includes D E) :
  D = Audit.Arbitrary.Extension.generated P
```

**Direct references** [`Arbitrary.Extension.contains_rules`](Extension.md#auditarbitraryextensioncontains_rules) · [`Arbitrary.Extension.generated_least`](Extension.md#auditarbitraryextensiongenerated_least) · [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal)

### `Audit.Arbitrary.Extension.generated_views`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L135) · [Axioms](../axiomas.txt#L2335) · Parameters 6 · Proof parameters 3 · Transitive theorems 99

```lean
Audit.Arbitrary.Extension.generated_views.{u} {P : Audit.Arbitrary.Observation.Rules}
  {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hp :
    Audit.Arbitrary.Extension.Includes P
      (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)))
  (Y : Audit.Arbitrary.Observation.Theory)
  (hy : Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf R) Y) :
  Audit.Arbitrary.Observation.views
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Extension.lift (Audit.Arbitrary.Extension.generated P))) Y
```

**Direct references** [`Arbitrary.Extension.generated_least`](Extension.md#auditarbitraryextensiongenerated_least) · [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal) · [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.necessary`](Extension.md#auditarbitraryextensionnecessary) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.generated_reading`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L147) · [Axioms](../axiomas.txt#L2336) · Parameters 7 · Proof parameters 3 · Transitive theorems 103

```lean
Audit.Arbitrary.Extension.generated_reading.{u} {P : Audit.Arbitrary.Observation.Rules}
  {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hp :
    Audit.Arbitrary.Extension.Includes P
      (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)))
  {T K : Audit.Arbitrary.Table} (hr : Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K) :
  Audit.Arbitrary.Admits
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Extension.lift (Audit.Arbitrary.Extension.generated P))) T
    K
```

**Direct references** [`Arbitrary.Extension.generated_views`](Extension.md#auditarbitraryextensiongenerated_views) · [`Arbitrary.Observation.projects_rows`](Observation.md#auditarbitraryobservationprojects_rows) · [`Arbitrary.admits_rows`](Arbitrary.md#auditarbitraryadmits_rows)

### `Audit.Arbitrary.Extension.simultaneous`

[Proof](../../Audit/Arbitrary/Extension/Least.lean#L158) · [Axioms](../axiomas.txt#L2337) · Parameters 3 · Proof parameters 0 · Transitive theorems 109

```lean
Audit.Arbitrary.Extension.simultaneous.{u} (P N : Audit.Arbitrary.Observation.Rules)
  (Q : Audit.Arbitrary.Table → Audit.Arbitrary.Table → Prop) :
  (∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Arbitrary.Extension.Includes P
              (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)) ∧
            Audit.Arbitrary.Extension.Avoids
                (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)) N ∧
              ∀ (T K : Audit.Arbitrary.Table),
                Q T K → Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K) ↔
    (∀ (Γ : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term),
        N Γ p → ∃ W, Audit.Arbitrary.Extension.robust P W ∧ Audit.Arbitrary.Extension.Refutes W Γ p) ∧
      ∀ (T K : Audit.Arbitrary.Table),
        Q T K →
          ∃ R,
            Audit.Modal.System R ∧
              Audit.Arbitrary.Extension.Includes P
                  (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)) ∧
                Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K
```

**Direct references** [`Arbitrary.Extension.contains_rules`](Extension.md#auditarbitraryextensioncontains_rules) · [`Arbitrary.Extension.counterteam_iff`](Extension.md#auditarbitraryextensioncounterteam_iff) · [`Arbitrary.Extension.fits_iff`](Extension.md#auditarbitraryextensionfits_iff) · [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal) · [`Arbitrary.Extension.generated_reading`](Extension.md#auditarbitraryextensiongenerated_reading) · [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.lifted_modal`](Extension.md#auditarbitraryextensionlifted_modal)

## [Audit/Arbitrary/Extension/PolicyConstraints.lean](../../Audit/Arbitrary/Extension/PolicyConstraints.lean)

### `Audit.Arbitrary.Extension.of_literal_formula`

[Proof](../../Audit/Arbitrary/Extension/PolicyConstraints.lean#L20) · [Axioms](../axiomas.txt#L2338) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Extension.of_literal_formula (a : Audit.Arbitrary.Literal) :
  Audit.Arbitrary.Observation.formula (Audit.Arbitrary.Observation.ofLiteral a) =
    Audit.Arbitrary.statement a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Extension.policy_iff`

[Proof](../../Audit/Arbitrary/Extension/PolicyConstraints.lean#L23) · [Axioms](../axiomas.txt#L2339) · Parameters 4 · Proof parameters 1 · Transitive theorems 25

```lean
Audit.Arbitrary.Extension.policy_iff.{u} {R : Audit.Existence.Logic} {T K : Audit.Arbitrary.Table}
  (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K ↔
    ∀ (a : Audit.Arbitrary.Literal),
      Audit.Arbitrary.banned T K a →
        ¬Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)
            (Audit.Arbitrary.Extension.baselineList T) (Audit.Arbitrary.Observation.ofLiteral a)
```

**Direct references** [`Arbitrary.Extension.of_literal_formula`](Extension.md#auditarbitraryextensionof_literal_formula) · [`Arbitrary.admits_sequents`](Arbitrary.md#auditarbitraryadmits_sequents) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Extension.required_teams`

[Proof](../../Audit/Arbitrary/Extension/PolicyConstraints.lean#L30) · [Axioms](../axiomas.txt#L2340) · Parameters 3 · Proof parameters 0 · Transitive theorems 63

```lean
Audit.Arbitrary.Extension.required_teams.{u} (P : Audit.Arbitrary.Observation.Rules)
  (T K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Admits
      (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Extension.lift (Audit.Arbitrary.Extension.generated P)))
      T K ↔
    ∀ (a : Audit.Arbitrary.Literal),
      Audit.Arbitrary.banned T K a →
        ∃ W,
          Audit.Arbitrary.Extension.robust P W ∧
            Audit.Arbitrary.Extension.Refutes W (Audit.Arbitrary.Extension.baselineList T)
              (Audit.Arbitrary.Observation.ofLiteral a)
```

**Direct references** [`Arbitrary.Extension.generated_modal`](Extension.md#auditarbitraryextensiongenerated_modal) · [`Arbitrary.Extension.lift_exact`](Extension.md#auditarbitraryextensionlift_exact) · [`Arbitrary.Extension.lift_system`](Extension.md#auditarbitraryextensionlift_system) · [`Arbitrary.Extension.policy_iff`](Extension.md#auditarbitraryextensionpolicy_iff)

### `Audit.Arbitrary.Extension.choose_banned`

[Proof](../../Audit/Arbitrary/Extension/PolicyConstraints.lean#L56) · [Axioms](../axiomas.txt#L2341) · Parameters 4 · Proof parameters 2 · Transitive theorems 26

```lean
Audit.Arbitrary.Extension.choose_banned.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (reject : Audit.Arbitrary.Extension.Requests)
  (he :
    ∀ (T K : Audit.Arbitrary.Table),
      reject T K → ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K) :
  ∃ f,
    ∀ (T K : Audit.Arbitrary.Table),
      reject T K →
        Audit.Arbitrary.banned T K (f T K) ∧
          Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)
            (Audit.Arbitrary.Extension.baselineList T) (Audit.Arbitrary.Observation.ofLiteral (f T K))
```

**Direct references** [`Arbitrary.Extension.policy_iff`](Extension.md#auditarbitraryextensionpolicy_iff)

### `Audit.Arbitrary.Extension.combined_iff`

[Proof](../../Audit/Arbitrary/Extension/PolicyConstraints.lean#L74) · [Axioms](../axiomas.txt#L2342) · Parameters 4 · Proof parameters 0 · Transitive theorems 107

```lean
Audit.Arbitrary.Extension.combined_iff.{u} (P N : Audit.Arbitrary.Observation.Rules)
  (accept reject : Audit.Arbitrary.Extension.Requests) :
  Audit.Arbitrary.Extension.Combined P N accept reject ↔
    Audit.Arbitrary.Extension.Certificate P N accept reject
```

**Direct references** [`Arbitrary.Extension.choose_banned`](Extension.md#auditarbitraryextensionchoose_banned) · [`Arbitrary.Extension.fits_iff`](Extension.md#auditarbitraryextensionfits_iff) · [`Arbitrary.Extension.policy_iff`](Extension.md#auditarbitraryextensionpolicy_iff)
