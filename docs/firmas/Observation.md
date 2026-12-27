# Observations of arbitrary systems in Lean

[Research note](../Observations.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)

Each signature includes its hypotheses. The dependency count follows types, definitions, proof terms and generated declarations.

## [Audit/Arbitrary/Observation/Terms.lean](../../Audit/Arbitrary/Observation/Terms.lean)

### `Audit.Arbitrary.Observation.view_of_closed`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L58) · [Axioms](../axiomas.txt#L2094) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.view_of_closed.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (h : Audit.Arbitrary.Closed S d) :
  Audit.Arbitrary.Observation.views S fun p => d (Audit.Arbitrary.Observation.interpret S p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.direct_sound`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L62) · [Axioms](../axiomas.txt#L2095) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.direct_sound.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Observation.Sound (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.projects_view`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L70) · [Axioms](../axiomas.txt#L2096) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.projects_view.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {X : Audit.Arbitrary.Observation.Theory} (h : Audit.Arbitrary.Observation.views S X) :
  Audit.Arbitrary.Observation.Projects X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.lift_inputs`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L76) · [Axioms](../axiomas.txt#L2097) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.lift_inputs.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {X : Audit.Arbitrary.Observation.Theory} {xs : List L}
  (h : ∀ (a : L), a ∈ xs → Audit.Arbitrary.Observation.seeds S X a) :
  ∃ Δ,
    (∀ (q : Audit.Arbitrary.Observation.Term), q ∈ Δ → X q) ∧
      xs = List.map (Audit.Arbitrary.Observation.interpret S) Δ
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.finite_visible`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L87) · [Axioms](../axiomas.txt#L2098) · Parameters 4 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Observation.finite_visible.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {X : Audit.Arbitrary.Observation.Theory} {p : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Hull S (Audit.Arbitrary.Observation.seeds S X)
      (Audit.Arbitrary.Observation.interpret S p) ↔
    ∃ Δ,
      (∀ (q : Audit.Arbitrary.Observation.Term), q ∈ Δ → X q) ∧
        Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S) Δ p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.Observation.lift_inputs`](Observation.md#auditarbitraryobservationlift_inputs) · [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed) · [`Arbitrary.finite_support`](Arbitrary.md#auditarbitraryfinite_support) · [`Arbitrary.fragment_sound`](Arbitrary.md#auditarbitraryfragment_sound) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Observation.views_admissible`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L105) · [Axioms](../axiomas.txt#L2099) · Parameters 2 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.Observation.views_admissible.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Observation.Admissible (Audit.Arbitrary.Observation.views S)
```

**Direct references** [`Arbitrary.Observation.finite_visible`](Observation.md#auditarbitraryobservationfinite_visible) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Observation.satisfies_all`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L113) · [Axioms](../axiomas.txt#L2100) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.satisfies_all {X : Audit.Arbitrary.Observation.Theory}
  {C : Audit.Arbitrary.Observation.Collection} (h : C X) :
  Audit.Arbitrary.Observation.satisfies (Audit.Arbitrary.Observation.consequence C) X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.regular_direct`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L116) · [Axioms](../axiomas.txt#L2101) · Parameters 3 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.regular_direct.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Observation.direct S =
    Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S)
```

**Direct references** [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

### `Audit.Arbitrary.Observation.interpret_literal`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L127) · [Axioms](../axiomas.txt#L2102) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.interpret_literal.{u} {L : Type u} (S : Audit.Arbitrary.Language L)
  (a : Audit.Arbitrary.Literal) :
  Audit.Arbitrary.Observation.interpret S (Audit.Arbitrary.Observation.ofLiteral a) =
    Audit.Arbitrary.form S a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.projects_rows`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L130) · [Axioms](../axiomas.txt#L2103) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.projects_rows.{u} {L : Type u} (S : Audit.Arbitrary.Language L)
  (Y : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Realizes S Y ↔
    ∃ Z,
      Audit.Arbitrary.Observation.views S Z ∧
        ∀ (a : Audit.Arbitrary.Literal), Z (Audit.Arbitrary.Observation.ofLiteral a) ↔ Y a
```

**Direct references** [`Arbitrary.Observation.interpret_literal`](Observation.md#auditarbitraryobservationinterpret_literal) · [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

### `Audit.Arbitrary.Observation.views_policies`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L138) · [Axioms](../axiomas.txt#L2104) · Parameters 7 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Observation.views_policies.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M}
  (h : Audit.Arbitrary.Observation.views S = Audit.Arbitrary.Observation.views U)
  (T K : Audit.Arbitrary.Table) : Audit.Arbitrary.Admits S T K ↔ Audit.Arbitrary.Admits U T K
```

**Direct references** [`Arbitrary.Observation.projects_rows`](Observation.md#auditarbitraryobservationprojects_rows) · [`Arbitrary.admits_congr`](Arbitrary.md#auditarbitraryadmits_congr)

## [Audit/Arbitrary/Observation/OneMarker.lean](../../Audit/Arbitrary/Observation/OneMarker.lean)

### `Audit.Arbitrary.Observation.marked_term`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L33) · [Axioms](../axiomas.txt#L2105) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.marked_term (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.Observation.marked C D) p = Option.some p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.erase_some`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L43) · [Axioms](../axiomas.txt#L2106) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.erase_some (Γ : List Audit.Arbitrary.Observation.Term) :
  List.filterMap id (List.map Option.some Γ) = Γ
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.no_marker`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L48) · [Axioms](../axiomas.txt#L2107) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.no_marker (Γ : List Audit.Arbitrary.Observation.Term) :
  ¬Option.none ∈ List.map Option.some Γ
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.marked_direct`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L50) · [Axioms](../axiomas.txt#L2108) · Parameters 2 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Observation.marked_direct (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.Observation.marked C D) = D
```

**Direct references** [`Arbitrary.Observation.erase_some`](Observation.md#auditarbitraryobservationerase_some) · [`Arbitrary.Observation.marked_term`](Observation.md#auditarbitraryobservationmarked_term) · [`Arbitrary.Observation.no_marker`](Observation.md#auditarbitraryobservationno_marker)

### `Audit.Arbitrary.Observation.mark_rule`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L57) · [Axioms](../axiomas.txt#L2109) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.mark_rule {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {Γ : List Audit.Arbitrary.Observation.Term}
  {p : Audit.Arbitrary.Observation.Term} (h : Audit.Arbitrary.Observation.consequence C Γ p) :
  (Audit.Arbitrary.Observation.marked C D).derives (Option.none :: List.map Option.some Γ) (Option.some p)
```

**Direct references** [`Arbitrary.Observation.erase_some`](Observation.md#auditarbitraryobservationerase_some)

### `Audit.Arbitrary.Observation.marked_closed`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L70) · [Axioms](../axiomas.txt#L2110) · Parameters 6 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.marked_closed {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {X : Audit.Arbitrary.Observation.Theory}
  (hc : Audit.Arbitrary.Observation.Admissible C) (hd : Audit.Arbitrary.Observation.Sound C D) (hx : C X) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.Observation.marked C D) (Audit.Arbitrary.Observation.extend X)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.marked_views`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L95) · [Axioms](../axiomas.txt#L2111) · Parameters 4 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.marked_views {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hc : Audit.Arbitrary.Observation.Admissible C)
  (hd : Audit.Arbitrary.Observation.Sound C D) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.Observation.marked C D) = C
```

**Direct references** [`Arbitrary.Observation.mark_rule`](Observation.md#auditarbitraryobservationmark_rule) · [`Arbitrary.Observation.marked_closed`](Observation.md#auditarbitraryobservationmarked_closed) · [`Arbitrary.Observation.marked_term`](Observation.md#auditarbitraryobservationmarked_term)

### `Audit.Arbitrary.Observation.marked_nonexplosive`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L120) · [Axioms](../axiomas.txt#L2112) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.marked_nonexplosive (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.NonExplosive (Audit.Arbitrary.Observation.marked C D)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.full_representation`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L125) · [Axioms](../axiomas.txt#L2113) · Parameters 2 · Proof parameters 0 · Transitive theorems 20

```lean
Audit.Arbitrary.Observation.full_representation (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  (∃ S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Observation.views S = C ∧ Audit.Arbitrary.Observation.direct S = D) ↔
    Audit.Arbitrary.Observation.Admissible C ∧ Audit.Arbitrary.Observation.Sound C D
```

**Direct references** [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.marked_direct`](Observation.md#auditarbitraryobservationmarked_direct) · [`Arbitrary.Observation.marked_nonexplosive`](Observation.md#auditarbitraryobservationmarked_nonexplosive) · [`Arbitrary.Observation.marked_views`](Observation.md#auditarbitraryobservationmarked_views) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible)

### `Audit.Arbitrary.Observation.compress`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L134) · [Axioms](../axiomas.txt#L2114) · Parameters 2 · Proof parameters 0 · Transitive theorems 26

```lean
Audit.Arbitrary.Observation.compress.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  ∃ U,
    Audit.Arbitrary.NonExplosive U ∧
      Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
        Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S ∧
          ∀ (T K : Audit.Arbitrary.Table), Audit.Arbitrary.Admits U T K ↔ Audit.Arbitrary.Admits S T K
```

**Direct references** [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.full_representation`](Observation.md#auditarbitraryobservationfull_representation) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies)

## [Audit/Arbitrary/Observation/NoMarker.lean](../../Audit/Arbitrary/Observation/NoMarker.lean)

### `Audit.Arbitrary.Observation.bare_term`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L19) · [Axioms](../axiomas.txt#L2115) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.bare_term (D : Audit.Arbitrary.Observation.Rules)
  (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.Observation.bare D) p = p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.bare_direct`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L27) · [Axioms](../axiomas.txt#L2116) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.bare_direct (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.Observation.bare D) = D
```

**Direct references** [`Arbitrary.Observation.bare_term`](Observation.md#auditarbitraryobservationbare_term)

### `Audit.Arbitrary.Observation.bare_views`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L33) · [Axioms](../axiomas.txt#L2117) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.bare_views (D : Audit.Arbitrary.Observation.Rules)
  (X : Audit.Arbitrary.Observation.Theory) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.Observation.bare D) X ↔
    Audit.Arbitrary.Observation.Projects X ∧ Audit.Arbitrary.Observation.satisfies D X
```

**Direct references** [`Arbitrary.Observation.bare_direct`](Observation.md#auditarbitraryobservationbare_direct) · [`Arbitrary.Observation.bare_term`](Observation.md#auditarbitraryobservationbare_term) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view)

### `Audit.Arbitrary.Observation.bare_complete`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L42) · [Axioms](../axiomas.txt#L2118) · Parameters 2 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Observation.bare_complete {C : Audit.Arbitrary.Observation.Collection}
  (hc : Audit.Arbitrary.Observation.Admissible C) :
  Audit.Arbitrary.Observation.views
      (Audit.Arbitrary.Observation.bare (Audit.Arbitrary.Observation.consequence C)) =
    C
```

**Direct references** [`Arbitrary.Observation.bare_views`](Observation.md#auditarbitraryobservationbare_views) · [`Arbitrary.Observation.satisfies_all`](Observation.md#auditarbitraryobservationsatisfies_all)

### `Audit.Arbitrary.Observation.bare_regular`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L47) · [Axioms](../axiomas.txt#L2119) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.bare_regular {C : Audit.Arbitrary.Observation.Collection}
  (hc : Audit.Arbitrary.Observation.Admissible C) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.Observation.bare (Audit.Arbitrary.Observation.consequence C))
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.regular_representation`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L56) · [Axioms](../axiomas.txt#L2120) · Parameters 2 · Proof parameters 0 · Transitive theorems 19

```lean
Audit.Arbitrary.Observation.regular_representation (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  (∃ U,
      Audit.Arbitrary.Regular U ∧
        Audit.Arbitrary.Observation.views U = C ∧ Audit.Arbitrary.Observation.direct U = D) ↔
    Audit.Arbitrary.Observation.Admissible C ∧ D = Audit.Arbitrary.Observation.consequence C
```

**Direct references** [`Arbitrary.Observation.bare_complete`](Observation.md#auditarbitraryobservationbare_complete) · [`Arbitrary.Observation.bare_direct`](Observation.md#auditarbitraryobservationbare_direct) · [`Arbitrary.Observation.bare_regular`](Observation.md#auditarbitraryobservationbare_regular) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible)

### `Audit.Arbitrary.Observation.visible_failure`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L72) · [Axioms](../axiomas.txt#L2121) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.visible_failure.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)) :
  Audit.Arbitrary.NonExplosive S
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.failure_of_sound`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L76) · [Axioms](../axiomas.txt#L2122) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.failure_of_sound {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hs : Audit.Arbitrary.Observation.Sound C D)
  (h : Audit.Arbitrary.Observation.SemanticFailure C) : Audit.Arbitrary.Observation.VisibleFailure D
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.failure_iff`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L84) · [Axioms](../axiomas.txt#L2123) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.failure_iff (C : Audit.Arbitrary.Observation.Collection) :
  Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.consequence C) ↔
    Audit.Arbitrary.Observation.SemanticFailure C
```

**Direct references** [`Arbitrary.Observation.failure_of_sound`](Observation.md#auditarbitraryobservationfailure_of_sound)

### `Audit.Arbitrary.Observation.regular_compress`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L94) · [Axioms](../axiomas.txt#L2124) · Parameters 4 · Proof parameters 2 · Transitive theorems 26

```lean
Audit.Arbitrary.Observation.regular_compress.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Regular S)
  (hn : Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)) :
  ∃ U,
    Audit.Arbitrary.Regular U ∧
      Audit.Arbitrary.NonExplosive U ∧
        Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
          Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S ∧
            ∀ (T K : Audit.Arbitrary.Table), Audit.Arbitrary.Admits U T K ↔ Audit.Arbitrary.Admits S T K
```

**Direct references** [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.regular_representation`](Observation.md#auditarbitraryobservationregular_representation) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies) · [`Arbitrary.Observation.visible_failure`](Observation.md#auditarbitraryobservationvisible_failure)

### `Audit.Arbitrary.Observation.hidden_needed`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L102) · [Axioms](../axiomas.txt#L2125) · Parameters 5 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.hidden_needed.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p : Audit.Arbitrary.Observation.Term}
  (hc : Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S) [] p)
  (hd : ∀ (q : Audit.Arbitrary.Observation.Term), ¬Audit.Arbitrary.Observation.direct S [] q) :
  ∃ z,
    S.derives [] z ∧ ∀ (q : Audit.Arbitrary.Observation.Term), z ≠ Audit.Arbitrary.Observation.interpret S q
```

**Direct references** [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

### `Audit.Arbitrary.Observation.anchored_admissible`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L121) · [Axioms](../axiomas.txt#L2126) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.anchored_admissible (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.Admissible (Audit.Arbitrary.Observation.anchored p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.empty_projected`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L129) · [Axioms](../axiomas.txt#L2127) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.empty_projected (p : Audit.Arbitrary.Observation.Term) :
  ¬Audit.Arbitrary.Observation.consequence Audit.Arbitrary.Observation.projected [] p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.one_is_sharp`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L135) · [Axioms](../axiomas.txt#L2128) · Parameters 2 · Proof parameters 0 · Transitive theorems 24

```lean
Audit.Arbitrary.Observation.one_is_sharp.{u} {L : Type u} (p : Audit.Arbitrary.Observation.Term) :
  (∃ U,
      Audit.Arbitrary.NonExplosive U ∧
        Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.anchored p ∧
          Audit.Arbitrary.Observation.direct U =
            Audit.Arbitrary.Observation.consequence Audit.Arbitrary.Observation.projected) ∧
    ∀ (S : Audit.Arbitrary.Language L),
      Audit.Arbitrary.Observation.views S = Audit.Arbitrary.Observation.anchored p →
        Audit.Arbitrary.Observation.direct S =
            Audit.Arbitrary.Observation.consequence Audit.Arbitrary.Observation.projected →
          ∃ z,
            S.derives [] z ∧
              ∀ (q : Audit.Arbitrary.Observation.Term), z ≠ Audit.Arbitrary.Observation.interpret S q
```

**Direct references** [`Arbitrary.Observation.anchored_admissible`](Observation.md#auditarbitraryobservationanchored_admissible) · [`Arbitrary.Observation.empty_projected`](Observation.md#auditarbitraryobservationempty_projected) · [`Arbitrary.Observation.full_representation`](Observation.md#auditarbitraryobservationfull_representation) · [`Arbitrary.Observation.hidden_needed`](Observation.md#auditarbitraryobservationhidden_needed)

## [Audit/Arbitrary/Observation/Reports.lean](../../Audit/Arbitrary/Observation/Reports.lean)

### `Audit.Arbitrary.Observation.direct_pair`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L29) · [Axioms](../axiomas.txt#L2129) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.direct_pair.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.direct S) ↔
    S.derives (Audit.Arbitrary.context S) (Audit.Arbitrary.result S) ∧
      S.derives (Audit.Arbitrary.context S) (Audit.Reduction.Unknown.objection S)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.pair_sound`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L33) · [Axioms](../axiomas.txt#L2130) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.pair_sound {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (h : Audit.Arbitrary.Observation.Pair D)
  (hs : Audit.Arbitrary.Observation.Sound C D) :
  Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.consequence C)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.disputed_separation`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L37) · [Axioms](../axiomas.txt#L2131) · Parameters 7 · Proof parameters 3 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.disputed_separation.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} (ht : Audit.Arbitrary.Opposed T) (hr : Audit.Arbitrary.Admits S T K)
  (hp :
    Audit.Arbitrary.Observation.Pair
      (Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S))) :
  Audit.Arbitrary.Observation.Separates (Audit.Arbitrary.Observation.views S)
```

**Direct references** [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed) · [`Arbitrary.Requests.context_holds`](Arbitrary.md#auditarbitraryrequestscontext_holds)

### `Audit.Arbitrary.Observation.Separates.failure`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L49) · [Axioms](../axiomas.txt#L2132) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Separates.failure {C : Audit.Arbitrary.Observation.Collection}
  (h : Audit.Arbitrary.Observation.Separates C) : Audit.Arbitrary.Observation.SemanticFailure C
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Separates.excludes`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L53) · [Axioms](../axiomas.txt#L2133) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Separates.excludes {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (h : Audit.Arbitrary.Observation.Separates C)
  (hs : Audit.Arbitrary.Observation.Sound C D) :
  ¬D Audit.Arbitrary.Observation.dispute Audit.Arbitrary.Observation.blocked ∧
    ¬D [Audit.Arbitrary.Observation.first, Audit.Arbitrary.Observation.protest]
        Audit.Arbitrary.Observation.blocked
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.report_completion`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L64) · [Axioms](../axiomas.txt#L2134) · Parameters 7 · Proof parameters 3 · Transitive theorems 26

```lean
Audit.Arbitrary.Observation.report_completion.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} (ht : Audit.Arbitrary.Opposed T) (hr : Audit.Arbitrary.Admits S T K)
  (hp :
    Audit.Arbitrary.Observation.Pair
      (Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S))) :
  ∃ U,
    Audit.Arbitrary.Regular U ∧
      Audit.Arbitrary.NonExplosive U ∧
        Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
          Audit.Arbitrary.Observation.direct U =
              Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S) ∧
            Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.direct U) ∧
              ¬Audit.Arbitrary.Observation.direct U Audit.Arbitrary.Observation.dispute
                    Audit.Arbitrary.Observation.blocked ∧
                ¬Audit.Arbitrary.Observation.direct U
                      [Audit.Arbitrary.Observation.first, Audit.Arbitrary.Observation.protest]
                      Audit.Arbitrary.Observation.blocked ∧
                  ∀ (T' K' : Audit.Arbitrary.Table),
                    Audit.Arbitrary.Admits U T' K' ↔ Audit.Arbitrary.Admits S T' K'
```

**Direct references** [`Arbitrary.Observation.Separates.excludes`](Observation.md#auditarbitraryobservationseparatesexcludes) · [`Arbitrary.Observation.bare_complete`](Observation.md#auditarbitraryobservationbare_complete) · [`Arbitrary.Observation.bare_direct`](Observation.md#auditarbitraryobservationbare_direct) · [`Arbitrary.Observation.bare_regular`](Observation.md#auditarbitraryobservationbare_regular) · [`Arbitrary.Observation.disputed_separation`](Observation.md#auditarbitraryobservationdisputed_separation) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies)

### `Audit.Arbitrary.Observation.direct_range`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L85) · [Axioms](../axiomas.txt#L2135) · Parameters 4 · Proof parameters 1 · Transitive theorems 26

```lean
Audit.Arbitrary.Observation.direct_range.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Observation.Separates (Audit.Arbitrary.Observation.views S))
  (D : Audit.Arbitrary.Observation.Rules) :
  (∃ U,
      Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
        Audit.Arbitrary.Observation.direct U = D ∧
          ¬Audit.Arbitrary.Observation.direct U
                [Audit.Arbitrary.Observation.first, Audit.Arbitrary.Observation.protest]
                Audit.Arbitrary.Observation.blocked ∧
            Audit.Arbitrary.NonExplosive U ∧
              ∀ (T' K' : Audit.Arbitrary.Table),
                Audit.Arbitrary.Admits U T' K' ↔ Audit.Arbitrary.Admits S T' K') ↔
    Audit.Arbitrary.Observation.Sound (Audit.Arbitrary.Observation.views S) D
```

**Direct references** [`Arbitrary.Observation.Separates.excludes`](Observation.md#auditarbitraryobservationseparatesexcludes) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.marked_direct`](Observation.md#auditarbitraryobservationmarked_direct) · [`Arbitrary.Observation.marked_views`](Observation.md#auditarbitraryobservationmarked_views) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.views_policies`](Observation.md#auditarbitraryobservationviews_policies) · [`Arbitrary.Observation.visible_failure`](Observation.md#auditarbitraryobservationvisible_failure)

### `Audit.Arbitrary.Observation.reports_regular_iff`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L101) · [Axioms](../axiomas.txt#L2136) · Parameters 7 · Proof parameters 3 · Transitive theorems 29

```lean
Audit.Arbitrary.Observation.reports_regular_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} (ht : Audit.Arbitrary.Opposed T) (hr : Audit.Arbitrary.Admits S T K)
  (hp : Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.direct S)) :
  (∃ U,
      Audit.Arbitrary.Regular U ∧
        Audit.Arbitrary.NonExplosive U ∧
          Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
            Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S) ↔
    Audit.Arbitrary.Observation.direct S =
      Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S)
```

**Direct references** [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.pair_sound`](Observation.md#auditarbitraryobservationpair_sound) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.report_completion`](Observation.md#auditarbitraryobservationreport_completion)
