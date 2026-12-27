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
