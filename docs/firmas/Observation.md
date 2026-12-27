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

## [Audit/Arbitrary/Observation/Identities.lean](../../Audit/Arbitrary/Observation/Identities.lean)

### `Audit.Arbitrary.Observation.views_respect`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L26) · [Axioms](../axiomas.txt#L2137) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.views_respect.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {X : Audit.Arbitrary.Observation.Theory} (h : Audit.Arbitrary.Observation.views S X) :
  Audit.Arbitrary.Observation.Respects (Audit.Arbitrary.Observation.Kernel S) X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.covered_views`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L33) · [Axioms](../axiomas.txt#L2138) · Parameters 4 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.covered_views.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hs : Audit.Arbitrary.Observation.Covered S) (X : Audit.Arbitrary.Observation.Theory) :
  Audit.Arbitrary.Observation.views S X ↔
    Audit.Arbitrary.Observation.Projects X ∧
      Audit.Arbitrary.Observation.satisfies (Audit.Arbitrary.Observation.direct S) X ∧
        Audit.Arbitrary.Observation.Respects (Audit.Arbitrary.Observation.Kernel S) X
```

**Direct references** [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.lift_inputs`](Observation.md#auditarbitraryobservationlift_inputs) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view) · [`Arbitrary.Observation.views_respect`](Observation.md#auditarbitraryobservationviews_respect)

### `Audit.Arbitrary.Observation.covered_failure`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L53) · [Axioms](../axiomas.txt#L2139) · Parameters 3 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.covered_failure.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hs : Audit.Arbitrary.Observation.Covered S) :
  Audit.Arbitrary.NonExplosive S ↔
    Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Observation.visible_failure`](Observation.md#auditarbitraryobservationvisible_failure)

### `Audit.Arbitrary.Observation.Position.compose`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L67) · [Axioms](../axiomas.txt#L2140) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Position.compose
  {f g : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Position f) (k : Audit.Arbitrary.Observation.Position g) :
  Audit.Arbitrary.Observation.Position fun p => f (g p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Position.equal`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L75) · [Axioms](../axiomas.txt#L2141) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Position.equal.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p q : Audit.Arbitrary.Observation.Term}
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Position f) (k : Audit.Arbitrary.Observation.Kernel S p q) :
  Audit.Arbitrary.Observation.Kernel S (f p) (f q)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.here`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L92) · [Axioms](../axiomas.txt#L2142) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Alias.here {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) : Audit.Arbitrary.Observation.Agree C D p q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.symm`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L94) · [Axioms](../axiomas.txt#L2143) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Alias.symm {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) : Audit.Arbitrary.Observation.Alias C D q p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.trans`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L98) · [Axioms](../axiomas.txt#L2144) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Alias.trans {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q r : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) (k : Audit.Arbitrary.Observation.Alias C D q r) :
  Audit.Arbitrary.Observation.Alias C D p r
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.inside`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L103) · [Axioms](../axiomas.txt#L2145) · Parameters 7 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.Alias.inside {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) (i : Audit.Arbitrary.Observation.Position f) :
  Audit.Arbitrary.Observation.Alias C D (f p) (f q)
```

**Direct references** [`Arbitrary.Observation.Position.compose`](Observation.md#auditarbitraryobservationpositioncompose)

### `Audit.Arbitrary.Observation.Alias.conj`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L106) · [Axioms](../axiomas.txt#L2146) · Parameters 8 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Observation.Alias.conj {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q r s : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) (k : Audit.Arbitrary.Observation.Alias C D r s) :
  Audit.Arbitrary.Observation.Alias C D (p.conj r) (q.conj s)
```

**Direct references** [`Arbitrary.Observation.Alias.inside`](Observation.md#auditarbitraryobservationaliasinside) · [`Arbitrary.Observation.Alias.trans`](Observation.md#auditarbitraryobservationaliastrans)

### `Audit.Arbitrary.Observation.kernel_alias`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L115) · [Axioms](../axiomas.txt#L2147) · Parameters 5 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.kernel_alias.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p q : Audit.Arbitrary.Observation.Term} (h : Audit.Arbitrary.Observation.Kernel S p q) :
  Audit.Arbitrary.Observation.Alias (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S) p q
```

**Direct references** [`Arbitrary.Observation.Position.equal`](Observation.md#auditarbitraryobservationpositionequal) · [`Arbitrary.Observation.views_respect`](Observation.md#auditarbitraryobservationviews_respect)

## [Audit/Arbitrary/Observation/Quotient.lean](../../Audit/Arbitrary/Observation/Quotient.lean)

### `Audit.Arbitrary.Observation.covered_generated`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L18) · [Axioms](../axiomas.txt#L2148) · Parameters 3 · Proof parameters 1 · Transitive theorems 8

```lean
Audit.Arbitrary.Observation.covered_generated.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hs : Audit.Arbitrary.Observation.Covered S) :
  Audit.Arbitrary.Observation.Generated (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.covered_views`](Observation.md#auditarbitraryobservationcovered_views) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.kernel_alias`](Observation.md#auditarbitraryobservationkernel_alias) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view)

### `Audit.Arbitrary.Observation.same_image`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L31) · [Axioms](../axiomas.txt#L2149) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.same_image {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Observation.image C D p = Audit.Arbitrary.Observation.image C D q ↔
    Audit.Arbitrary.Observation.Alias C D p q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.replace_premises`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L36) · [Axioms](../axiomas.txt#L2150) · Parameters 7 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.replace_premises {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {Γ Δ : List Audit.Arbitrary.Observation.Term}
  (e :
    List.map (Audit.Arbitrary.Observation.image C D) Γ = List.map (Audit.Arbitrary.Observation.image C D) Δ)
  (ys : List Audit.Arbitrary.Observation.Term) (p : Audit.Arbitrary.Observation.Term) :
  D (ys ++ Γ) p ↔ D (ys ++ Δ) p
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.factor_interpret`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L59) · [Axioms](../axiomas.txt#L2151) · Parameters 2 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.Observation.factor_interpret (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.Observation.factor C D) =
    Audit.Arbitrary.Observation.image C D
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.factor_covered`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L66) · [Axioms](../axiomas.txt#L2152) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Observation.factor_covered (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.Covered (Audit.Arbitrary.Observation.factor C D)
```

**Direct references** [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret)

### `Audit.Arbitrary.Observation.factor_direct`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L71) · [Axioms](../axiomas.txt#L2153) · Parameters 2 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Observation.factor_direct (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.Observation.factor C D) = D
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret) · [`Arbitrary.Observation.replace_premises`](Observation.md#auditarbitraryobservationreplace_premises) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.factor_kernel`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L80) · [Axioms](../axiomas.txt#L2154) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Observation.factor_kernel (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.Kernel (Audit.Arbitrary.Observation.factor C D) =
    Audit.Arbitrary.Observation.Alias C D
```

**Direct references** [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.factor_views`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L85) · [Axioms](../axiomas.txt#L2155) · Parameters 3 · Proof parameters 1 · Transitive theorems 17

```lean
Audit.Arbitrary.Observation.factor_views {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (h : Audit.Arbitrary.Observation.Generated C D) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.Observation.factor C D) = C
```

**Direct references** [`Arbitrary.Observation.covered_views`](Observation.md#auditarbitraryobservationcovered_views) · [`Arbitrary.Observation.factor_covered`](Observation.md#auditarbitraryobservationfactor_covered) · [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_kernel`](Observation.md#auditarbitraryobservationfactor_kernel)

### `Audit.Arbitrary.Observation.largest_kernel`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L93) · [Axioms](../axiomas.txt#L2156) · Parameters 9 · Proof parameters 3 · Transitive theorems 11

```lean
Audit.Arbitrary.Observation.largest_kernel.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {C : Audit.Arbitrary.Observation.Collection} {D : Audit.Arbitrary.Observation.Rules}
  (hc : Audit.Arbitrary.Observation.views S = C) (hd : Audit.Arbitrary.Observation.direct S = D)
  (p q : Audit.Arbitrary.Observation.Term) (e : Audit.Arbitrary.Observation.Kernel S p q) :
  Audit.Arbitrary.Observation.Kernel (Audit.Arbitrary.Observation.factor C D) p q
```

**Direct references** [`Arbitrary.Observation.factor_kernel`](Observation.md#auditarbitraryobservationfactor_kernel) · [`Arbitrary.Observation.kernel_alias`](Observation.md#auditarbitraryobservationkernel_alias)

### `Audit.Arbitrary.Observation.zero_iff`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L98) · [Axioms](../axiomas.txt#L2157) · Parameters 2 · Proof parameters 0 · Transitive theorems 21

```lean
Audit.Arbitrary.Observation.zero_iff (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  (∃ L U,
      Audit.Arbitrary.Observation.Covered U ∧
        Audit.Arbitrary.Observation.views U = C ∧ Audit.Arbitrary.Observation.direct U = D) ↔
    Audit.Arbitrary.Observation.Generated C D
```

**Direct references** [`Arbitrary.Observation.covered_generated`](Observation.md#auditarbitraryobservationcovered_generated) · [`Arbitrary.Observation.factor_covered`](Observation.md#auditarbitraryobservationfactor_covered) · [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_views`](Observation.md#auditarbitraryobservationfactor_views)

### `Audit.Arbitrary.Observation.zero_nonexplosive_iff`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L106) · [Axioms](../axiomas.txt#L2158) · Parameters 2 · Proof parameters 0 · Transitive theorems 23

```lean
Audit.Arbitrary.Observation.zero_nonexplosive_iff (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  (∃ L U,
      Audit.Arbitrary.Observation.Covered U ∧
        Audit.Arbitrary.NonExplosive U ∧
          Audit.Arbitrary.Observation.views U = C ∧ Audit.Arbitrary.Observation.direct U = D) ↔
    Audit.Arbitrary.Observation.Generated C D ∧ Audit.Arbitrary.Observation.VisibleFailure D
```

**Direct references** [`Arbitrary.Observation.covered_failure`](Observation.md#auditarbitraryobservationcovered_failure) · [`Arbitrary.Observation.covered_generated`](Observation.md#auditarbitraryobservationcovered_generated) · [`Arbitrary.Observation.factor_covered`](Observation.md#auditarbitraryobservationfactor_covered) · [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_views`](Observation.md#auditarbitraryobservationfactor_views) · [`Arbitrary.Observation.visible_failure`](Observation.md#auditarbitraryobservationvisible_failure)

### `Audit.Arbitrary.Observation.minimum_hidden`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L120) · [Axioms](../axiomas.txt#L2159) · Parameters 2 · Proof parameters 0 · Transitive theorems 41

```lean
Audit.Arbitrary.Observation.minimum_hidden.{u, v} {L : Type u} (S : Audit.Arbitrary.Language L) :
  ((Audit.Arbitrary.Observation.Generated (Audit.Arbitrary.Observation.views S)
          (Audit.Arbitrary.Observation.direct S) ∧
        Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)) ∧
      ∃ M U,
        Audit.Arbitrary.Observation.Covered U ∧
          Audit.Arbitrary.NonExplosive U ∧
            Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
              Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S) ∨
    ¬(Audit.Arbitrary.Observation.Generated (Audit.Arbitrary.Observation.views S)
            (Audit.Arbitrary.Observation.direct S) ∧
          Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)) ∧
      (∀ (M : Type v) (U : Audit.Arbitrary.Language M),
          Audit.Arbitrary.NonExplosive U →
            Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S →
              Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S →
                ¬Audit.Arbitrary.Observation.Covered U) ∧
        ∃ U,
          Audit.Arbitrary.NonExplosive U ∧
            Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
              Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S ∧
                ∃ z,
                  (∀ (p : Audit.Arbitrary.Observation.Term),
                      Audit.Arbitrary.Observation.interpret U p ≠ z) ∧
                    ∀ (w : Option Audit.Arbitrary.Observation.Term),
                      w ≠ z → ∃ p, Audit.Arbitrary.Observation.interpret U p = w
```

**Direct references** [`Arbitrary.Observation.covered_failure`](Observation.md#auditarbitraryobservationcovered_failure) · [`Arbitrary.Observation.covered_generated`](Observation.md#auditarbitraryobservationcovered_generated) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.marked_direct`](Observation.md#auditarbitraryobservationmarked_direct) · [`Arbitrary.Observation.marked_nonexplosive`](Observation.md#auditarbitraryobservationmarked_nonexplosive) · [`Arbitrary.Observation.marked_term`](Observation.md#auditarbitraryobservationmarked_term) · [`Arbitrary.Observation.marked_views`](Observation.md#auditarbitraryobservationmarked_views) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible) · [`Arbitrary.Observation.zero_nonexplosive_iff`](Observation.md#auditarbitraryobservationzero_nonexplosive_iff)

## [Audit/Arbitrary/Observation/Reduction.lean](../../Audit/Arbitrary/Observation/Reduction.lean)

### `Audit.Arbitrary.Observation.commutes_iff`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L25) · [Axioms](../axiomas.txt#L2160) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.commutes_iff.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M} {f : L → M} (hs : Audit.Arbitrary.Observation.Covered S) :
  Audit.Arbitrary.Observation.Commutes S U f ↔ Audit.Arbitrary.Observation.Preserves S U f
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Commutes.onto`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L44) · [Axioms](../axiomas.txt#L2161) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Commutes.onto.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M} {f : L → M} (h : Audit.Arbitrary.Observation.Commutes S U f)
  (hu : Audit.Arbitrary.Observation.Covered U) : Audit.Arbitrary.Observation.Onto f
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Commutes.unique`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L49) · [Axioms](../axiomas.txt#L2162) · Parameters 9 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Commutes.unique.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S) {g : L → M}
  (k : Audit.Arbitrary.Observation.Commutes S U g) : g = f
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Commutes.sequents`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L55) · [Axioms](../axiomas.txt#L2163) · Parameters 10 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.Commutes.sequents.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S)
  (k : Audit.Arbitrary.Observation.direct S = Audit.Arbitrary.Observation.direct U) (Γ : List L) (a : L) :
  S.derives Γ a ↔ U.derives (List.map f Γ) (f a)
```

**Direct references** [`Arbitrary.Observation.lift_inputs`](Observation.md#auditarbitraryobservationlift_inputs)

### `Audit.Arbitrary.Observation.Commutes.closed`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L64) · [Axioms](../axiomas.txt#L2164) · Parameters 9 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.Commutes.closed.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S)
  (k : Audit.Arbitrary.Observation.views S = Audit.Arbitrary.Observation.views U) (d : L → Prop) :
  Audit.Arbitrary.Closed S d ↔ ∃ e, Audit.Arbitrary.Closed U e ∧ d = e ∘ f
```

**Direct references** [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

### `Audit.Arbitrary.Observation.Commutes.readings`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L85) · [Axioms](../axiomas.txt#L2165) · Parameters 11 · Proof parameters 3 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.Commutes.readings.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S)
  (k : Audit.Arbitrary.Observation.views S = Audit.Arbitrary.Observation.views U)
  (T K : Audit.Arbitrary.Table) (d : L → Prop) :
  Audit.Arbitrary.Reads S T K d ↔ ∃ e, Audit.Arbitrary.Reads U T K e ∧ d = e ∘ f
```

**Direct references** [`Arbitrary.Observation.Commutes.closed`](Observation.md#auditarbitraryobservationcommutesclosed)

### `Audit.Arbitrary.Observation.Onto.inj`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L101) · [Axioms](../axiomas.txt#L2166) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Onto.inj.{u, v} {L : Type u} {M : Type v} {f : L → M}
  (h : Audit.Arbitrary.Observation.Onto f) (a b : M → Prop) (e : a ∘ f = b ∘ f) : a = b
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.comparison_map`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L106) · [Axioms](../axiomas.txt#L2167) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.comparison_map.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M} (hs : Audit.Arbitrary.Observation.Covered S)
  (hk :
    ∀ (p q : Audit.Arbitrary.Observation.Term),
      Audit.Arbitrary.Observation.Kernel S p q → Audit.Arbitrary.Observation.Kernel U p q) :
  ∃ g, Audit.Arbitrary.Observation.Commutes S U g
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.minimal_factor`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L112) · [Axioms](../axiomas.txt#L2168) · Parameters 3 · Proof parameters 1 · Transitive theorems 31

```lean
Audit.Arbitrary.Observation.minimal_factor.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hs : Audit.Arbitrary.Observation.Covered S) :
  have U :=
    Audit.Arbitrary.Observation.factor (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S);
  ∃ g,
    Audit.Arbitrary.Observation.Preserves S U g ∧
      Audit.Arbitrary.Observation.Onto g ∧
        (∀
            (t :
              L →
                Audit.Arbitrary.Observation.Carrier (Audit.Arbitrary.Observation.views S)
                  (Audit.Arbitrary.Observation.direct S)),
            Audit.Arbitrary.Observation.Preserves S U t → t = g) ∧
          (∀ (Γ : List L) (a : L), S.derives Γ a ↔ U.derives (List.map g Γ) (g a)) ∧
            (∀ (d : L → Prop), Audit.Arbitrary.Closed S d ↔ ∃ e, Audit.Arbitrary.Closed U e ∧ d = e ∘ g) ∧
              (∀ (T K : Audit.Arbitrary.Table) (d : L → Prop),
                  Audit.Arbitrary.Reads S T K d ↔ ∃ e, Audit.Arbitrary.Reads U T K e ∧ d = e ∘ g) ∧
                ∀
                  (a b :
                    Audit.Arbitrary.Observation.Carrier (Audit.Arbitrary.Observation.views S)
                        (Audit.Arbitrary.Observation.direct S) →
                      Prop),
                  a ∘ g = b ∘ g → a = b
```

**Direct references** [`Arbitrary.Observation.Commutes.closed`](Observation.md#auditarbitraryobservationcommutesclosed) · [`Arbitrary.Observation.Commutes.onto`](Observation.md#auditarbitraryobservationcommutesonto) · [`Arbitrary.Observation.Commutes.readings`](Observation.md#auditarbitraryobservationcommutesreadings) · [`Arbitrary.Observation.Commutes.sequents`](Observation.md#auditarbitraryobservationcommutessequents) · [`Arbitrary.Observation.Commutes.unique`](Observation.md#auditarbitraryobservationcommutesunique) · [`Arbitrary.Observation.Onto.inj`](Observation.md#auditarbitraryobservationontoinj) · [`Arbitrary.Observation.commutes_iff`](Observation.md#auditarbitraryobservationcommutes_iff) · [`Arbitrary.Observation.comparison_map`](Observation.md#auditarbitraryobservationcomparison_map) · [`Arbitrary.Observation.covered_generated`](Observation.md#auditarbitraryobservationcovered_generated) · [`Arbitrary.Observation.factor_covered`](Observation.md#auditarbitraryobservationfactor_covered) · [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_views`](Observation.md#auditarbitraryobservationfactor_views) · [`Arbitrary.Observation.largest_kernel`](Observation.md#auditarbitraryobservationlargest_kernel)

## [Audit/Arbitrary/Observation/Replacement.lean](../../Audit/Arbitrary/Observation/Replacement.lean)

### `Audit.Arbitrary.Observation.agreement_of_views`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L16) · [Axioms](../axiomas.txt#L2169) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.agreement_of_views {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : D = Audit.Arbitrary.Observation.consequence C)
  (e : ∀ (X : Audit.Arbitrary.Observation.Theory), C X → (X p ↔ X q)) :
  Audit.Arbitrary.Observation.Agree C D p q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.consequence_alias`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L31) · [Axioms](../axiomas.txt#L2170) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.consequence_alias {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : D = Audit.Arbitrary.Observation.consequence C) :
  Audit.Arbitrary.Observation.Alias C D p q ↔ Audit.Arbitrary.Observation.Interchange D p q
```

**Direct references** [`Arbitrary.Observation.agreement_of_views`](Observation.md#auditarbitraryobservationagreement_of_views)

### `Audit.Arbitrary.Observation.regular_alias`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L44) · [Axioms](../axiomas.txt#L2171) · Parameters 5 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Observation.regular_alias.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p q : Audit.Arbitrary.Observation.Term} (h : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Observation.Alias (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S) p q ↔
    Audit.Arbitrary.Observation.Interchange (Audit.Arbitrary.Observation.direct S) p q
```

**Direct references** [`Arbitrary.Observation.consequence_alias`](Observation.md#auditarbitraryobservationconsequence_alias) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct)

### `Audit.Arbitrary.Observation.regular_generated`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L48) · [Axioms](../axiomas.txt#L2172) · Parameters 3 · Proof parameters 1 · Transitive theorems 14

```lean
Audit.Arbitrary.Observation.regular_generated.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Observation.Generated (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible)

### `Audit.Arbitrary.Observation.regular_image`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L57) · [Axioms](../axiomas.txt#L2173) · Parameters 3 · Proof parameters 1 · Transitive theorems 32

```lean
Audit.Arbitrary.Observation.regular_image.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) :
  have U :=
    Audit.Arbitrary.Observation.factor (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S);
  Audit.Arbitrary.Observation.views U = Audit.Arbitrary.Observation.views S ∧
    Audit.Arbitrary.Observation.direct U = Audit.Arbitrary.Observation.direct S ∧
      ∀ (a b : Audit.Arbitrary.Observation.Term),
        Audit.Arbitrary.Observation.interpret U a = Audit.Arbitrary.Observation.interpret U b ↔
          Audit.Arbitrary.Observation.Interchange (Audit.Arbitrary.Observation.direct S) a b
```

**Direct references** [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret) · [`Arbitrary.Observation.factor_views`](Observation.md#auditarbitraryobservationfactor_views) · [`Arbitrary.Observation.regular_alias`](Observation.md#auditarbitraryobservationregular_alias) · [`Arbitrary.Observation.regular_generated`](Observation.md#auditarbitraryobservationregular_generated) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.merged_covered`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L70) · [Axioms](../axiomas.txt#L2174) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.merged_covered :
  Audit.Arbitrary.Observation.Covered Audit.Arbitrary.Observation.merged
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.quotient_matters`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L73) · [Axioms](../axiomas.txt#L2175) · Parameters 0 · Proof parameters 0 · Transitive theorems 13

```lean
Audit.Arbitrary.Observation.quotient_matters :
  Audit.Arbitrary.NonExplosive Audit.Arbitrary.Observation.merged ∧
    Audit.Arbitrary.Observation.Generated
        (Audit.Arbitrary.Observation.views Audit.Arbitrary.Observation.merged)
        (Audit.Arbitrary.Observation.direct Audit.Arbitrary.Observation.merged) ∧
      Audit.Arbitrary.Observation.views
          (Audit.Arbitrary.Observation.bare
            (Audit.Arbitrary.Observation.direct Audit.Arbitrary.Observation.merged)) ≠
        Audit.Arbitrary.Observation.views Audit.Arbitrary.Observation.merged
```

**Direct references** [`Arbitrary.Observation.bare_views`](Observation.md#auditarbitraryobservationbare_views) · [`Arbitrary.Observation.covered_generated`](Observation.md#auditarbitraryobservationcovered_generated) · [`Arbitrary.Observation.merged_covered`](Observation.md#auditarbitraryobservationmerged_covered) · [`Arbitrary.Observation.views_respect`](Observation.md#auditarbitraryobservationviews_respect)
