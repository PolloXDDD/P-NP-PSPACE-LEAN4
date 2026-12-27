# Observations of arbitrary systems in Lean

[Research note](../Observations.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)

Each signature includes its hypotheses. The dependency count follows types, definitions, proof terms and generated declarations.

## [Audit/Arbitrary/Observation/Terms.lean](../../Audit/Arbitrary/Observation/Terms.lean)

### `Audit.Arbitrary.Observation.view_of_closed`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L58) · [Axioms](../axiomas.txt#L2095) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.view_of_closed.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (h : Audit.Arbitrary.Closed S d) :
  Audit.Arbitrary.Observation.views S fun p => d (Audit.Arbitrary.Observation.interpret S p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.direct_sound`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L62) · [Axioms](../axiomas.txt#L2096) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.direct_sound.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Observation.Sound (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.projects_view`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L70) · [Axioms](../axiomas.txt#L2097) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.projects_view.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {X : Audit.Arbitrary.Observation.Theory} (h : Audit.Arbitrary.Observation.views S X) :
  Audit.Arbitrary.Observation.Projects X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.lift_inputs`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L76) · [Axioms](../axiomas.txt#L2098) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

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

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L87) · [Axioms](../axiomas.txt#L2099) · Parameters 4 · Proof parameters 0 · Transitive theorems 8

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

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L105) · [Axioms](../axiomas.txt#L2100) · Parameters 2 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.Observation.views_admissible.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Observation.Admissible (Audit.Arbitrary.Observation.views S)
```

**Direct references** [`Arbitrary.Observation.finite_visible`](Observation.md#auditarbitraryobservationfinite_visible) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Observation.satisfies_all`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L113) · [Axioms](../axiomas.txt#L2101) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.satisfies_all {X : Audit.Arbitrary.Observation.Theory}
  {C : Audit.Arbitrary.Observation.Collection} (h : C X) :
  Audit.Arbitrary.Observation.satisfies (Audit.Arbitrary.Observation.consequence C) X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.regular_direct`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L116) · [Axioms](../axiomas.txt#L2102) · Parameters 3 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.regular_direct.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Observation.direct S =
    Audit.Arbitrary.Observation.consequence (Audit.Arbitrary.Observation.views S)
```

**Direct references** [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

### `Audit.Arbitrary.Observation.interpret_literal`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L127) · [Axioms](../axiomas.txt#L2103) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.interpret_literal.{u} {L : Type u} (S : Audit.Arbitrary.Language L)
  (a : Audit.Arbitrary.Literal) :
  Audit.Arbitrary.Observation.interpret S (Audit.Arbitrary.Observation.ofLiteral a) =
    Audit.Arbitrary.form S a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.projects_rows`

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L130) · [Axioms](../axiomas.txt#L2104) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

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

[Proof](../../Audit/Arbitrary/Observation/Terms.lean#L138) · [Axioms](../axiomas.txt#L2105) · Parameters 7 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Observation.views_policies.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M}
  (h : Audit.Arbitrary.Observation.views S = Audit.Arbitrary.Observation.views U)
  (T K : Audit.Arbitrary.Table) : Audit.Arbitrary.Admits S T K ↔ Audit.Arbitrary.Admits U T K
```

**Direct references** [`Arbitrary.Observation.projects_rows`](Observation.md#auditarbitraryobservationprojects_rows) · [`Arbitrary.admits_congr`](Arbitrary.md#auditarbitraryadmits_congr)

## [Audit/Arbitrary/Observation/OneMarker.lean](../../Audit/Arbitrary/Observation/OneMarker.lean)

### `Audit.Arbitrary.Observation.marked_term`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L33) · [Axioms](../axiomas.txt#L2106) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.marked_term (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.Observation.marked C D) p = Option.some p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.erase_some`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L43) · [Axioms](../axiomas.txt#L2107) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.erase_some (Γ : List Audit.Arbitrary.Observation.Term) :
  List.filterMap id (List.map Option.some Γ) = Γ
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.no_marker`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L48) · [Axioms](../axiomas.txt#L2108) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.no_marker (Γ : List Audit.Arbitrary.Observation.Term) :
  ¬Option.none ∈ List.map Option.some Γ
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.marked_direct`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L50) · [Axioms](../axiomas.txt#L2109) · Parameters 2 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Observation.marked_direct (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.Observation.marked C D) = D
```

**Direct references** [`Arbitrary.Observation.erase_some`](Observation.md#auditarbitraryobservationerase_some) · [`Arbitrary.Observation.marked_term`](Observation.md#auditarbitraryobservationmarked_term) · [`Arbitrary.Observation.no_marker`](Observation.md#auditarbitraryobservationno_marker)

### `Audit.Arbitrary.Observation.mark_rule`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L57) · [Axioms](../axiomas.txt#L2110) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.mark_rule {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {Γ : List Audit.Arbitrary.Observation.Term}
  {p : Audit.Arbitrary.Observation.Term} (h : Audit.Arbitrary.Observation.consequence C Γ p) :
  (Audit.Arbitrary.Observation.marked C D).derives (Option.none :: List.map Option.some Γ) (Option.some p)
```

**Direct references** [`Arbitrary.Observation.erase_some`](Observation.md#auditarbitraryobservationerase_some)

### `Audit.Arbitrary.Observation.marked_closed`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L70) · [Axioms](../axiomas.txt#L2111) · Parameters 6 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.marked_closed {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {X : Audit.Arbitrary.Observation.Theory}
  (hc : Audit.Arbitrary.Observation.Admissible C) (hd : Audit.Arbitrary.Observation.Sound C D) (hx : C X) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.Observation.marked C D) (Audit.Arbitrary.Observation.extend X)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.marked_views`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L95) · [Axioms](../axiomas.txt#L2112) · Parameters 4 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.marked_views {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hc : Audit.Arbitrary.Observation.Admissible C)
  (hd : Audit.Arbitrary.Observation.Sound C D) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.Observation.marked C D) = C
```

**Direct references** [`Arbitrary.Observation.mark_rule`](Observation.md#auditarbitraryobservationmark_rule) · [`Arbitrary.Observation.marked_closed`](Observation.md#auditarbitraryobservationmarked_closed) · [`Arbitrary.Observation.marked_term`](Observation.md#auditarbitraryobservationmarked_term)

### `Audit.Arbitrary.Observation.marked_nonexplosive`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L120) · [Axioms](../axiomas.txt#L2113) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.marked_nonexplosive (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.NonExplosive (Audit.Arbitrary.Observation.marked C D)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.full_representation`

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L125) · [Axioms](../axiomas.txt#L2114) · Parameters 2 · Proof parameters 0 · Transitive theorems 20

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

[Proof](../../Audit/Arbitrary/Observation/OneMarker.lean#L134) · [Axioms](../axiomas.txt#L2115) · Parameters 2 · Proof parameters 0 · Transitive theorems 26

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

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L19) · [Axioms](../axiomas.txt#L2116) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.bare_term (D : Audit.Arbitrary.Observation.Rules)
  (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.Observation.bare D) p = p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.bare_direct`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L27) · [Axioms](../axiomas.txt#L2117) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.bare_direct (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.Observation.bare D) = D
```

**Direct references** [`Arbitrary.Observation.bare_term`](Observation.md#auditarbitraryobservationbare_term)

### `Audit.Arbitrary.Observation.bare_views`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L33) · [Axioms](../axiomas.txt#L2118) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.bare_views (D : Audit.Arbitrary.Observation.Rules)
  (X : Audit.Arbitrary.Observation.Theory) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.Observation.bare D) X ↔
    Audit.Arbitrary.Observation.Projects X ∧ Audit.Arbitrary.Observation.satisfies D X
```

**Direct references** [`Arbitrary.Observation.bare_direct`](Observation.md#auditarbitraryobservationbare_direct) · [`Arbitrary.Observation.bare_term`](Observation.md#auditarbitraryobservationbare_term) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view)

### `Audit.Arbitrary.Observation.bare_complete`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L42) · [Axioms](../axiomas.txt#L2119) · Parameters 2 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Observation.bare_complete {C : Audit.Arbitrary.Observation.Collection}
  (hc : Audit.Arbitrary.Observation.Admissible C) :
  Audit.Arbitrary.Observation.views
      (Audit.Arbitrary.Observation.bare (Audit.Arbitrary.Observation.consequence C)) =
    C
```

**Direct references** [`Arbitrary.Observation.bare_views`](Observation.md#auditarbitraryobservationbare_views) · [`Arbitrary.Observation.satisfies_all`](Observation.md#auditarbitraryobservationsatisfies_all)

### `Audit.Arbitrary.Observation.bare_regular`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L47) · [Axioms](../axiomas.txt#L2120) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.bare_regular {C : Audit.Arbitrary.Observation.Collection}
  (hc : Audit.Arbitrary.Observation.Admissible C) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.Observation.bare (Audit.Arbitrary.Observation.consequence C))
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.regular_representation`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L56) · [Axioms](../axiomas.txt#L2121) · Parameters 2 · Proof parameters 0 · Transitive theorems 19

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

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L72) · [Axioms](../axiomas.txt#L2122) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.visible_failure.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)) :
  Audit.Arbitrary.NonExplosive S
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.failure_of_sound`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L76) · [Axioms](../axiomas.txt#L2123) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.failure_of_sound {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (hs : Audit.Arbitrary.Observation.Sound C D)
  (h : Audit.Arbitrary.Observation.SemanticFailure C) : Audit.Arbitrary.Observation.VisibleFailure D
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.failure_iff`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L84) · [Axioms](../axiomas.txt#L2124) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.failure_iff (C : Audit.Arbitrary.Observation.Collection) :
  Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.consequence C) ↔
    Audit.Arbitrary.Observation.SemanticFailure C
```

**Direct references** [`Arbitrary.Observation.failure_of_sound`](Observation.md#auditarbitraryobservationfailure_of_sound)

### `Audit.Arbitrary.Observation.regular_compress`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L94) · [Axioms](../axiomas.txt#L2125) · Parameters 4 · Proof parameters 2 · Transitive theorems 26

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

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L102) · [Axioms](../axiomas.txt#L2126) · Parameters 5 · Proof parameters 2 · Transitive theorems 1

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

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L121) · [Axioms](../axiomas.txt#L2127) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.anchored_admissible (p : Audit.Arbitrary.Observation.Term) :
  Audit.Arbitrary.Observation.Admissible (Audit.Arbitrary.Observation.anchored p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.empty_projected`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L129) · [Axioms](../axiomas.txt#L2128) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.empty_projected (p : Audit.Arbitrary.Observation.Term) :
  ¬Audit.Arbitrary.Observation.consequence Audit.Arbitrary.Observation.projected [] p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.one_is_sharp`

[Proof](../../Audit/Arbitrary/Observation/NoMarker.lean#L135) · [Axioms](../axiomas.txt#L2129) · Parameters 2 · Proof parameters 0 · Transitive theorems 24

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

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L29) · [Axioms](../axiomas.txt#L2130) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.direct_pair.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.direct S) ↔
    S.derives (Audit.Arbitrary.context S) (Audit.Arbitrary.result S) ∧
      S.derives (Audit.Arbitrary.context S) (Audit.Reduction.Unknown.objection S)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.pair_sound`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L33) · [Axioms](../axiomas.txt#L2131) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.pair_sound {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (h : Audit.Arbitrary.Observation.Pair D)
  (hs : Audit.Arbitrary.Observation.Sound C D) :
  Audit.Arbitrary.Observation.Pair (Audit.Arbitrary.Observation.consequence C)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.disputed_separation`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L37) · [Axioms](../axiomas.txt#L2132) · Parameters 7 · Proof parameters 3 · Transitive theorems 2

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

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L49) · [Axioms](../axiomas.txt#L2133) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Separates.failure {C : Audit.Arbitrary.Observation.Collection}
  (h : Audit.Arbitrary.Observation.Separates C) : Audit.Arbitrary.Observation.SemanticFailure C
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Separates.excludes`

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L53) · [Axioms](../axiomas.txt#L2134) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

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

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L64) · [Axioms](../axiomas.txt#L2135) · Parameters 7 · Proof parameters 3 · Transitive theorems 26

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

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L85) · [Axioms](../axiomas.txt#L2136) · Parameters 4 · Proof parameters 1 · Transitive theorems 26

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

[Proof](../../Audit/Arbitrary/Observation/Reports.lean#L101) · [Axioms](../axiomas.txt#L2137) · Parameters 7 · Proof parameters 3 · Transitive theorems 29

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

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L26) · [Axioms](../axiomas.txt#L2138) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.views_respect.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {X : Audit.Arbitrary.Observation.Theory} (h : Audit.Arbitrary.Observation.views S X) :
  Audit.Arbitrary.Observation.Respects (Audit.Arbitrary.Observation.Kernel S) X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.covered_views`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L33) · [Axioms](../axiomas.txt#L2139) · Parameters 4 · Proof parameters 1 · Transitive theorems 4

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

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L53) · [Axioms](../axiomas.txt#L2140) · Parameters 3 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.covered_failure.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hs : Audit.Arbitrary.Observation.Covered S) :
  Audit.Arbitrary.NonExplosive S ↔
    Audit.Arbitrary.Observation.VisibleFailure (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Observation.visible_failure`](Observation.md#auditarbitraryobservationvisible_failure)

### `Audit.Arbitrary.Observation.Position.compose`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L67) · [Axioms](../axiomas.txt#L2141) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Position.compose
  {f g : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Position f) (k : Audit.Arbitrary.Observation.Position g) :
  Audit.Arbitrary.Observation.Position fun p => f (g p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Position.equal`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L75) · [Axioms](../axiomas.txt#L2142) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Position.equal.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p q : Audit.Arbitrary.Observation.Term}
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Position f) (k : Audit.Arbitrary.Observation.Kernel S p q) :
  Audit.Arbitrary.Observation.Kernel S (f p) (f q)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.here`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L92) · [Axioms](../axiomas.txt#L2143) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Alias.here {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) : Audit.Arbitrary.Observation.Agree C D p q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.symm`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L94) · [Axioms](../axiomas.txt#L2144) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Alias.symm {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) : Audit.Arbitrary.Observation.Alias C D q p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.trans`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L98) · [Axioms](../axiomas.txt#L2145) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Alias.trans {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q r : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) (k : Audit.Arbitrary.Observation.Alias C D q r) :
  Audit.Arbitrary.Observation.Alias C D p r
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Alias.inside`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L103) · [Axioms](../axiomas.txt#L2146) · Parameters 7 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.Alias.inside {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) (i : Audit.Arbitrary.Observation.Position f) :
  Audit.Arbitrary.Observation.Alias C D (f p) (f q)
```

**Direct references** [`Arbitrary.Observation.Position.compose`](Observation.md#auditarbitraryobservationpositioncompose)

### `Audit.Arbitrary.Observation.Alias.conj`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L106) · [Axioms](../axiomas.txt#L2147) · Parameters 8 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Observation.Alias.conj {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q r s : Audit.Arbitrary.Observation.Term}
  (h : Audit.Arbitrary.Observation.Alias C D p q) (k : Audit.Arbitrary.Observation.Alias C D r s) :
  Audit.Arbitrary.Observation.Alias C D (p.conj r) (q.conj s)
```

**Direct references** [`Arbitrary.Observation.Alias.inside`](Observation.md#auditarbitraryobservationaliasinside) · [`Arbitrary.Observation.Alias.trans`](Observation.md#auditarbitraryobservationaliastrans)

### `Audit.Arbitrary.Observation.kernel_alias`

[Proof](../../Audit/Arbitrary/Observation/Identities.lean#L115) · [Axioms](../axiomas.txt#L2148) · Parameters 5 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.kernel_alias.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p q : Audit.Arbitrary.Observation.Term} (h : Audit.Arbitrary.Observation.Kernel S p q) :
  Audit.Arbitrary.Observation.Alias (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S) p q
```

**Direct references** [`Arbitrary.Observation.Position.equal`](Observation.md#auditarbitraryobservationpositionequal) · [`Arbitrary.Observation.views_respect`](Observation.md#auditarbitraryobservationviews_respect)

## [Audit/Arbitrary/Observation/Quotient.lean](../../Audit/Arbitrary/Observation/Quotient.lean)

### `Audit.Arbitrary.Observation.covered_generated`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L18) · [Axioms](../axiomas.txt#L2149) · Parameters 3 · Proof parameters 1 · Transitive theorems 8

```lean
Audit.Arbitrary.Observation.covered_generated.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hs : Audit.Arbitrary.Observation.Covered S) :
  Audit.Arbitrary.Observation.Generated (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.covered_views`](Observation.md#auditarbitraryobservationcovered_views) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.kernel_alias`](Observation.md#auditarbitraryobservationkernel_alias) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view)

### `Audit.Arbitrary.Observation.same_image`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L31) · [Axioms](../axiomas.txt#L2150) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.same_image {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term} :
  Audit.Arbitrary.Observation.image C D p = Audit.Arbitrary.Observation.image C D q ↔
    Audit.Arbitrary.Observation.Alias C D p q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.replace_premises`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L36) · [Axioms](../axiomas.txt#L2151) · Parameters 7 · Proof parameters 1 · Transitive theorems 4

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

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L59) · [Axioms](../axiomas.txt#L2152) · Parameters 2 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.Observation.factor_interpret (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.Observation.factor C D) =
    Audit.Arbitrary.Observation.image C D
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.factor_covered`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L66) · [Axioms](../axiomas.txt#L2153) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Observation.factor_covered (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.Covered (Audit.Arbitrary.Observation.factor C D)
```

**Direct references** [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret)

### `Audit.Arbitrary.Observation.factor_direct`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L71) · [Axioms](../axiomas.txt#L2154) · Parameters 2 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Observation.factor_direct (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.Observation.factor C D) = D
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret) · [`Arbitrary.Observation.replace_premises`](Observation.md#auditarbitraryobservationreplace_premises) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.factor_kernel`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L80) · [Axioms](../axiomas.txt#L2155) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Observation.factor_kernel (C : Audit.Arbitrary.Observation.Collection)
  (D : Audit.Arbitrary.Observation.Rules) :
  Audit.Arbitrary.Observation.Kernel (Audit.Arbitrary.Observation.factor C D) =
    Audit.Arbitrary.Observation.Alias C D
```

**Direct references** [`Arbitrary.Observation.factor_interpret`](Observation.md#auditarbitraryobservationfactor_interpret) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.factor_views`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L85) · [Axioms](../axiomas.txt#L2156) · Parameters 3 · Proof parameters 1 · Transitive theorems 17

```lean
Audit.Arbitrary.Observation.factor_views {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} (h : Audit.Arbitrary.Observation.Generated C D) :
  Audit.Arbitrary.Observation.views (Audit.Arbitrary.Observation.factor C D) = C
```

**Direct references** [`Arbitrary.Observation.covered_views`](Observation.md#auditarbitraryobservationcovered_views) · [`Arbitrary.Observation.factor_covered`](Observation.md#auditarbitraryobservationfactor_covered) · [`Arbitrary.Observation.factor_direct`](Observation.md#auditarbitraryobservationfactor_direct) · [`Arbitrary.Observation.factor_kernel`](Observation.md#auditarbitraryobservationfactor_kernel)

### `Audit.Arbitrary.Observation.largest_kernel`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L93) · [Axioms](../axiomas.txt#L2157) · Parameters 9 · Proof parameters 3 · Transitive theorems 11

```lean
Audit.Arbitrary.Observation.largest_kernel.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {C : Audit.Arbitrary.Observation.Collection} {D : Audit.Arbitrary.Observation.Rules}
  (hc : Audit.Arbitrary.Observation.views S = C) (hd : Audit.Arbitrary.Observation.direct S = D)
  (p q : Audit.Arbitrary.Observation.Term) (e : Audit.Arbitrary.Observation.Kernel S p q) :
  Audit.Arbitrary.Observation.Kernel (Audit.Arbitrary.Observation.factor C D) p q
```

**Direct references** [`Arbitrary.Observation.factor_kernel`](Observation.md#auditarbitraryobservationfactor_kernel) · [`Arbitrary.Observation.kernel_alias`](Observation.md#auditarbitraryobservationkernel_alias)

### `Audit.Arbitrary.Observation.zero_iff`

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L98) · [Axioms](../axiomas.txt#L2158) · Parameters 2 · Proof parameters 0 · Transitive theorems 21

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

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L106) · [Axioms](../axiomas.txt#L2159) · Parameters 2 · Proof parameters 0 · Transitive theorems 23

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

[Proof](../../Audit/Arbitrary/Observation/Quotient.lean#L120) · [Axioms](../axiomas.txt#L2160) · Parameters 2 · Proof parameters 0 · Transitive theorems 41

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

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L25) · [Axioms](../axiomas.txt#L2161) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.commutes_iff.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M} {f : L → M} (hs : Audit.Arbitrary.Observation.Covered S) :
  Audit.Arbitrary.Observation.Commutes S U f ↔ Audit.Arbitrary.Observation.Preserves S U f
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Commutes.onto`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L44) · [Axioms](../axiomas.txt#L2162) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Commutes.onto.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {U : Audit.Arbitrary.Language M} {f : L → M} (h : Audit.Arbitrary.Observation.Commutes S U f)
  (hu : Audit.Arbitrary.Observation.Covered U) : Audit.Arbitrary.Observation.Onto f
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Commutes.unique`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L49) · [Axioms](../axiomas.txt#L2163) · Parameters 9 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Commutes.unique.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S) {g : L → M}
  (k : Audit.Arbitrary.Observation.Commutes S U g) : g = f
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.Commutes.sequents`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L55) · [Axioms](../axiomas.txt#L2164) · Parameters 10 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.Commutes.sequents.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S)
  (k : Audit.Arbitrary.Observation.direct S = Audit.Arbitrary.Observation.direct U) (Γ : List L) (a : L) :
  S.derives Γ a ↔ U.derives (List.map f Γ) (f a)
```

**Direct references** [`Arbitrary.Observation.lift_inputs`](Observation.md#auditarbitraryobservationlift_inputs)

### `Audit.Arbitrary.Observation.Commutes.closed`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L64) · [Axioms](../axiomas.txt#L2165) · Parameters 9 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.Commutes.closed.{u, v} {L : Type u} {M : Type v}
  {S : Audit.Arbitrary.Language L} {U : Audit.Arbitrary.Language M} {f : L → M}
  (h : Audit.Arbitrary.Observation.Commutes S U f) (hs : Audit.Arbitrary.Observation.Covered S)
  (k : Audit.Arbitrary.Observation.views S = Audit.Arbitrary.Observation.views U) (d : L → Prop) :
  Audit.Arbitrary.Closed S d ↔ ∃ e, Audit.Arbitrary.Closed U e ∧ d = e ∘ f
```

**Direct references** [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

### `Audit.Arbitrary.Observation.Commutes.readings`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L85) · [Axioms](../axiomas.txt#L2166) · Parameters 11 · Proof parameters 3 · Transitive theorems 2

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

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L101) · [Axioms](../axiomas.txt#L2167) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Onto.inj.{u, v} {L : Type u} {M : Type v} {f : L → M}
  (h : Audit.Arbitrary.Observation.Onto f) (a b : M → Prop) (e : a ∘ f = b ∘ f) : a = b
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.comparison_map`

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L106) · [Axioms](../axiomas.txt#L2168) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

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

[Proof](../../Audit/Arbitrary/Observation/Reduction.lean#L112) · [Axioms](../axiomas.txt#L2169) · Parameters 3 · Proof parameters 1 · Transitive theorems 31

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

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L16) · [Axioms](../axiomas.txt#L2170) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.agreement_of_views {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : D = Audit.Arbitrary.Observation.consequence C)
  (e : ∀ (X : Audit.Arbitrary.Observation.Theory), C X → (X p ↔ X q)) :
  Audit.Arbitrary.Observation.Agree C D p q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.consequence_alias`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L31) · [Axioms](../axiomas.txt#L2171) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.consequence_alias {C : Audit.Arbitrary.Observation.Collection}
  {D : Audit.Arbitrary.Observation.Rules} {p q : Audit.Arbitrary.Observation.Term}
  (h : D = Audit.Arbitrary.Observation.consequence C) :
  Audit.Arbitrary.Observation.Alias C D p q ↔ Audit.Arbitrary.Observation.Interchange D p q
```

**Direct references** [`Arbitrary.Observation.agreement_of_views`](Observation.md#auditarbitraryobservationagreement_of_views)

### `Audit.Arbitrary.Observation.regular_alias`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L44) · [Axioms](../axiomas.txt#L2172) · Parameters 5 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Observation.regular_alias.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {p q : Audit.Arbitrary.Observation.Term} (h : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Observation.Alias (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S) p q ↔
    Audit.Arbitrary.Observation.Interchange (Audit.Arbitrary.Observation.direct S) p q
```

**Direct references** [`Arbitrary.Observation.consequence_alias`](Observation.md#auditarbitraryobservationconsequence_alias) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct)

### `Audit.Arbitrary.Observation.regular_generated`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L48) · [Axioms](../axiomas.txt#L2173) · Parameters 3 · Proof parameters 1 · Transitive theorems 14

```lean
Audit.Arbitrary.Observation.regular_generated.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) :
  Audit.Arbitrary.Observation.Generated (Audit.Arbitrary.Observation.views S)
    (Audit.Arbitrary.Observation.direct S)
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.direct_sound`](Observation.md#auditarbitraryobservationdirect_sound) · [`Arbitrary.Observation.projects_view`](Observation.md#auditarbitraryobservationprojects_view) · [`Arbitrary.Observation.regular_direct`](Observation.md#auditarbitraryobservationregular_direct) · [`Arbitrary.Observation.views_admissible`](Observation.md#auditarbitraryobservationviews_admissible)

### `Audit.Arbitrary.Observation.regular_image`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L57) · [Axioms](../axiomas.txt#L2174) · Parameters 3 · Proof parameters 1 · Transitive theorems 32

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

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L70) · [Axioms](../axiomas.txt#L2175) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.merged_covered :
  Audit.Arbitrary.Observation.Covered Audit.Arbitrary.Observation.merged
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.quotient_matters`

[Proof](../../Audit/Arbitrary/Observation/Replacement.lean#L73) · [Axioms](../axiomas.txt#L2176) · Parameters 0 · Proof parameters 0 · Transitive theorems 13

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

## [Audit/Arbitrary/Observation/Names.lean](../../Audit/Arbitrary/Observation/Names.lean)

### `Audit.Arbitrary.Observation.down`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L22) · [Axioms](../axiomas.txt#L2177) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.down.{u} (R : Audit.Existence.Logic) (p : Audit.Arbitrary.Observation.Term) :
  (Audit.Arbitrary.Observation.interpret (Audit.Arbitrary.instanceOf R) p).down =
    Audit.Arbitrary.Observation.formula p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.at_any`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L33) · [Axioms](../axiomas.txt#L2178) · Parameters 5 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.at_any {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (p : Audit.Arbitrary.Observation.Term) (w v : V) :
  Audit.Modal.eval M w (Audit.Arbitrary.Observation.formula p) =
    Audit.Modal.eval M v (Audit.Arbitrary.Observation.formula p)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.place_name`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L41) · [Axioms](../axiomas.txt#L2179) · Parameters 3 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.place_name
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (hf : Audit.Arbitrary.Observation.Position f) (c : Audit.Argument.Comparison) :
  ∃ r,
    ∀ (i : Audit.Modal.World) {W : Type} (N : Audit.Modal.Model W Audit.Argument.Comparison) (w : W),
      Audit.Modal.eval N w
          (Audit.Arbitrary.Observation.formula (f (Audit.Arbitrary.Observation.Term.claim i c))) =
        Audit.Modal.eval N (N.name i) r
```

**Direct references** [`Arbitrary.Observation.at_any`](Observation.md#auditarbitraryobservationat_any)

### `Audit.Arbitrary.Observation.position_transfer`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L60) · [Axioms](../axiomas.txt#L2180) · Parameters 8 · Proof parameters 3 · Transitive theorems 7

```lean
Audit.Arbitrary.Observation.position_transfer.{u} {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  (hs : Audit.Modal.System R) (h : Audit.Existence.Connects R i j)
  {f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term}
  (hf : Audit.Arbitrary.Observation.Position f) (c : Audit.Argument.Comparison) :
  Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)
    [f (Audit.Arbitrary.Observation.Term.claim i c)] (f (Audit.Arbitrary.Observation.Term.claim j c))
```

**Direct references** [`Arbitrary.Observation.down`](Observation.md#auditarbitraryobservationdown) · [`Arbitrary.Observation.place_name`](Observation.md#auditarbitraryobservationplace_name) · [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Observation.directional_iff`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L83) · [Axioms](../axiomas.txt#L2181) · Parameters 5 · Proof parameters 1 · Transitive theorems 10

```lean
Audit.Arbitrary.Observation.directional_iff.{u} {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  (hs : Audit.Modal.System R) (c : Audit.Argument.Comparison) :
  (∀ (f : Audit.Arbitrary.Observation.Term → Audit.Arbitrary.Observation.Term),
      Audit.Arbitrary.Observation.Position f →
        Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R)
          [f (Audit.Arbitrary.Observation.Term.claim i c)]
          (f (Audit.Arbitrary.Observation.Term.claim j c))) ↔
    Audit.Existence.Connects R i j
```

**Direct references** [`Arbitrary.Observation.position_transfer`](Observation.md#auditarbitraryobservationposition_transfer) · [`Arbitrary.Refinement.source_positive`](Refinement.md#auditarbitraryrefinementsource_positive)

### `Audit.Arbitrary.Observation.name_alias`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L88) · [Axioms](../axiomas.txt#L2182) · Parameters 5 · Proof parameters 1 · Transitive theorems 20

```lean
Audit.Arbitrary.Observation.name_alias.{u} {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  (hs : Audit.Modal.System R) (c : Audit.Argument.Comparison) :
  Audit.Arbitrary.Observation.Alias (Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf R))
      (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R))
      (Audit.Arbitrary.Observation.Term.claim i c) (Audit.Arbitrary.Observation.Term.claim j c) ↔
    Audit.Existence.Connects R i j ∧ Audit.Existence.Connects R j i
```

**Direct references** [`Arbitrary.Observation.position_transfer`](Observation.md#auditarbitraryobservationposition_transfer) · [`Arbitrary.Observation.regular_alias`](Observation.md#auditarbitraryobservationregular_alias) · [`Arbitrary.Refinement.source_positive`](Refinement.md#auditarbitraryrefinementsource_positive) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Observation.equality_in_factor`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L98) · [Axioms](../axiomas.txt#L2183) · Parameters 5 · Proof parameters 1 · Transitive theorems 27

```lean
Audit.Arbitrary.Observation.equality_in_factor.{u} {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  (hs : Audit.Modal.System R) (c : Audit.Argument.Comparison) :
  have S := Audit.Arbitrary.instanceOf R;
  have U :=
    Audit.Arbitrary.Observation.factor (Audit.Arbitrary.Observation.views S)
      (Audit.Arbitrary.Observation.direct S);
  U.eqAt i c = U.eqAt j c ↔ Audit.Existence.Connects R i j ∧ Audit.Existence.Connects R j i
```

**Direct references** [`Arbitrary.Observation.name_alias`](Observation.md#auditarbitraryobservationname_alias) · [`Arbitrary.Observation.same_image`](Observation.md#auditarbitraryobservationsame_image)

### `Audit.Arbitrary.Observation.choose_vs_identify`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L104) · [Axioms](../axiomas.txt#L2184) · Parameters 3 · Proof parameters 1 · Transitive theorems 24

```lean
Audit.Arbitrary.Observation.choose_vs_identify.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (c : Audit.Argument.Comparison) :
  Audit.Arbitrary.Observation.Alias (Audit.Arbitrary.Observation.views (Audit.Arbitrary.instanceOf R))
      (Audit.Arbitrary.Observation.direct (Audit.Arbitrary.instanceOf R))
      (Audit.Arbitrary.Observation.Term.claim Audit.Modal.World.A c)
      (Audit.Arbitrary.Observation.Term.claim Audit.Modal.World.ordinary c) ↔
    R Audit.Arbitrary.Refinement.selectedA Audit.Argument.goal ∧
      R [Audit.Argument.equality Audit.Modal.World.ordinary c]
        (Audit.Argument.equality Audit.Modal.World.A c)
```

**Direct references** [`Arbitrary.Observation.name_alias`](Observation.md#auditarbitraryobservationname_alias) · [`Arbitrary.Refinement.selection_goal`](Refinement.md#auditarbitraryrefinementselection_goal) · [`Arbitrary.Refinement.source_positive`](Refinement.md#auditarbitraryrefinementsource_positive)

### `Audit.Arbitrary.Observation.source_of_exact`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L112) · [Axioms](../axiomas.txt#L2185) · Parameters 7 · Proof parameters 3 · Transitive theorems 18

```lean
Audit.Arbitrary.Observation.source_of_exact.{u} {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  {r : Audit.Arbitrary.Transport.Arrows} (hs : Audit.Modal.System R)
  (he : Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf R) r)
  (hr : Audit.Arbitrary.Refinement.Preordered r) : Audit.Existence.Connects R i j ↔ r i j
```

**Direct references** [`Arbitrary.Refinement.source_positive`](Refinement.md#auditarbitraryrefinementsource_positive) · [`Arbitrary.Transport.literal_path`](Arbitrary.md#auditarbitrarytransportliteral_path) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Observation.inbox_sources`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L130) · [Axioms](../axiomas.txt#L2186) · Parameters 2 · Proof parameters 0 · Transitive theorems 88

```lean
Audit.Arbitrary.Observation.inbox_sources (i j : Audit.Modal.World) :
  Audit.Existence.Connects Audit.Reduction.Inbox.Derives i j ↔ Audit.Arbitrary.Transport.incoming i j
```

**Direct references** [`Arbitrary.Observation.source_of_exact`](Observation.md#auditarbitraryobservationsource_of_exact) · [`Arbitrary.Transport.inbox_exact`](Arbitrary.md#auditarbitrarytransportinbox_exact) · [`Arbitrary.Transport.inbox_system`](Arbitrary.md#auditarbitrarytransportinbox_system) · [`Arbitrary.Transport.trans_incoming`](Arbitrary.md#auditarbitrarytransporttrans_incoming)

### `Audit.Arbitrary.Observation.identified_sources`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L133) · [Axioms](../axiomas.txt#L2187) · Parameters 2 · Proof parameters 0 · Transitive theorems 100

```lean
Audit.Arbitrary.Observation.identified_sources (i j : Audit.Modal.World) :
  Audit.Existence.Connects Audit.Reduction.Identification.Derives i j ↔
    Audit.Arbitrary.Transport.identified i j
```

**Direct references** [`Arbitrary.Observation.source_of_exact`](Observation.md#auditarbitraryobservationsource_of_exact) · [`Arbitrary.Transport.identified_exact`](Arbitrary.md#auditarbitrarytransportidentified_exact) · [`Arbitrary.Transport.trans_identified`](Arbitrary.md#auditarbitrarytransporttrans_identified) · [`Reduction.Identification.system`](Reduction.md#auditreductionidentificationsystem)

### `Audit.Arbitrary.Observation.two_calculi`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L143) · [Axioms](../axiomas.txt#L2188) · Parameters 1 · Proof parameters 0 · Transitive theorems 122

```lean
Audit.Arbitrary.Observation.two_calculi (c : Audit.Argument.Comparison) :
  Audit.Reduction.Inbox.Derives Audit.Arbitrary.Refinement.selectedA Audit.Argument.goal ∧
    Audit.Reduction.Identification.Derives Audit.Arbitrary.Refinement.selectedA Audit.Argument.goal ∧
      ¬Audit.Arbitrary.Observation.Exchange Audit.Reduction.Inbox.Derives Audit.Modal.World.A
            Audit.Modal.World.ordinary c ∧
        Audit.Arbitrary.Observation.Exchange Audit.Reduction.Identification.Derives Audit.Modal.World.A
          Audit.Modal.World.ordinary c
```

**Direct references** [`Arbitrary.Observation.name_alias`](Observation.md#auditarbitraryobservationname_alias) · [`Arbitrary.Refinement.selection_goal`](Refinement.md#auditarbitraryrefinementselection_goal) · [`Arbitrary.Transport.inbox_system`](Arbitrary.md#auditarbitrarytransportinbox_system) · [`Reduction.Identification.system`](Reduction.md#auditreductionidentificationsystem)

### `Audit.Arbitrary.Observation.exchanged_reading`

[Proof](../../Audit/Arbitrary/Observation/Names.lean#L151) · [Axioms](../axiomas.txt#L2189) · Parameters 9 · Proof parameters 3 · Transitive theorems 22

```lean
Audit.Arbitrary.Observation.exchanged_reading.{u} {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  {T K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Observation.Exchange R i j Audit.Argument.Comparison.np) (hs : Audit.Modal.System R)
  (hr : Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K) (c : Audit.Argument.Comparison) :
  (T i c ↔ T j c) ∧
    (Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T (Audit.Arbitrary.Probes.single i c) ↔
      Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T (Audit.Arbitrary.Probes.single j c))
```

**Direct references** [`Arbitrary.Observation.Alias.here`](Observation.md#auditarbitraryobservationaliashere) · [`Arbitrary.Observation.name_alias`](Observation.md#auditarbitraryobservationname_alias) · [`Arbitrary.Observation.view_of_closed`](Observation.md#auditarbitraryobservationview_of_closed)

## [Audit/Arbitrary/Observation/Networks.lean](../../Audit/Arbitrary/Observation/Networks.lean)

### `Audit.Arbitrary.Observation.source_shared`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L21) · [Axioms](../axiomas.txt#L2190) · Parameters 5 · Proof parameters 2 · Transitive theorems 15

```lean
Audit.Arbitrary.Observation.source_shared.{u} {i j : Audit.Modal.World} {R : Audit.Existence.Logic}
  (hs : Audit.Modal.System R) (h : Audit.Existence.Connects R i j) :
  Audit.Arbitrary.Observation.Shared (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)) i j
```

**Direct references** [`Arbitrary.Refinement.record_least`](Refinement.md#auditarbitraryrefinementrecord_least) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff)

### `Audit.Arbitrary.Observation.backward_objection`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L42) · [Axioms](../axiomas.txt#L2191) · Parameters 4 · Proof parameters 3 · Transitive theorems 13

```lean
Audit.Arbitrary.Observation.backward_objection {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hg : R Audit.Argument.premises Audit.Argument.goal)
  (h : Audit.Existence.Connects R Audit.Modal.World.B Audit.Modal.World.A) :
  R Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Arbitrary.Refinement.paper_guard`](Refinement.md#auditarbitraryrefinementpaper_guard) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative) · [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Observation.network_bound`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L62) · [Axioms](../axiomas.txt#L2192) · Parameters 9 · Proof parameters 2 · Transitive theorems 38

```lean
Audit.Arbitrary.Observation.network_bound.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  {i j : Audit.Modal.World} {R : Audit.Existence.Logic} (k : Audit.Arbitrary.Refinement.Record R x G H J)
  (h : Audit.Existence.Connects R i j) : Audit.Arbitrary.Observation.Permitted x G H i j
```

**Direct references** [`Arbitrary.Observation.backward_objection`](Observation.md#auditarbitraryobservationbackward_objection) · [`Arbitrary.Observation.source_shared`](Observation.md#auditarbitraryobservationsource_shared) · [`Arbitrary.Refinement.Record.negative`](Refinement.md#auditarbitraryrefinementrecordnegative) · [`Arbitrary.Refinement.Record.policy`](Refinement.md#auditarbitraryrefinementrecordpolicy) · [`Arbitrary.Refinement.Record.positive`](Refinement.md#auditarbitraryrefinementrecordpositive) · [`Arbitrary.Refinement.Record.sources`](Refinement.md#auditarbitraryrefinementrecordsources) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem)

### `Audit.Arbitrary.Observation.oneWay_fails`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L76) · [Axioms](../axiomas.txt#L2193) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.oneWay_fails :
  ¬Audit.Arbitrary.Observation.oneWayLogic Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Observation.maximum_idle`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L93) · [Axioms](../axiomas.txt#L2194) · Parameters 8 · Proof parameters 4 · Transitive theorems 73

```lean
Audit.Arbitrary.Observation.maximum_idle.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (hx : x.Normal) (hl : Audit.Arbitrary.Refinement.Inactive x) (hg : G)
  (he : Audit.Arbitrary.Refinement.Extra x G H J) : Audit.Arbitrary.Observation.Maximum x G H J
```

**Direct references** [`Arbitrary.Observation.oneWay_fails`](Observation.md#auditarbitraryobservationoneway_fails) · [`Arbitrary.Refinement.agreement_answers`](Refinement.md#auditarbitraryrefinementagreement_answers) · [`Arbitrary.Refinement.from_A`](Refinement.md#auditarbitraryrefinementfrom_a) · [`Arbitrary.Refinement.inactive_eq`](Refinement.md#auditarbitraryrefinementinactive_eq) · [`Arbitrary.Refinement.inactive_of_source`](Refinement.md#auditarbitraryrefinementinactive_of_source) · [`Arbitrary.Refinement.island_second`](Refinement.md#auditarbitraryrefinementisland_second) · [`Arbitrary.Refinement.island_source`](Refinement.md#auditarbitraryrefinementisland_source) · [`Arbitrary.Refinement.island_system`](Refinement.md#auditarbitraryrefinementisland_system) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.second_objection_forces`](Refinement.md#auditarbitraryrefinementsecond_objection_forces) · [`Arbitrary.Refinement.source_positive`](Refinement.md#auditarbitraryrefinementsource_positive) · [`Arbitrary.Refinement.unrestricted_source`](Refinement.md#auditarbitraryrefinementunrestricted_source) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Observation.maximum_reports`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L117) · [Axioms](../axiomas.txt#L2195) · Parameters 6 · Proof parameters 2 · Transitive theorems 200

```lean
Audit.Arbitrary.Observation.maximum_reports.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (h : Audit.Arbitrary.Refinement.FourSigns x G G H J) (ho : G ∨ H) :
  Audit.Arbitrary.Observation.Maximum x G H J
```

**Direct references** [`Arbitrary.Observation.maximum_idle`](Observation.md#auditarbitraryobservationmaximum_idle) · [`Arbitrary.Refinement.four_signs_iff`](Refinement.md#auditarbitraryrefinementfour_signs_iff) · [`Arbitrary.Refinement.live_choice`](Refinement.md#auditarbitraryrefinementlive_choice) · [`Arbitrary.Refinement.modal_joint_iff`](Refinement.md#auditarbitraryrefinementmodal_joint_iff) · [`Arbitrary.Refinement.shared_source`](Refinement.md#auditarbitraryrefinementshared_source)

### `Audit.Arbitrary.Observation.network_of_maximum`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L129) · [Axioms](../axiomas.txt#L2196) · Parameters 8 · Proof parameters 3 · Transitive theorems 66

```lean
Audit.Arbitrary.Observation.network_of_maximum.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (h : Audit.Arbitrary.Observation.Maximum x G H J) {r : Audit.Arbitrary.Transport.Arrows}
  (hr : Audit.Arbitrary.Refinement.Preordered r)
  (hk : ∀ (i j : Audit.Modal.World), r i j → Audit.Arbitrary.Observation.Permitted x G H i j) :
  Audit.Arbitrary.Observation.Network x G H J r
```

**Direct references** [`Arbitrary.Refinement.Record.trimmed`](Refinement.md#auditarbitraryrefinementrecordtrimmed) · [`Arbitrary.Refinement.trim_source`](Refinement.md#auditarbitraryrefinementtrim_source)

### `Audit.Arbitrary.Observation.network_reports`

[Proof](../../Audit/Arbitrary/Observation/Networks.lean#L137) · [Axioms](../axiomas.txt#L2197) · Parameters 6 · Proof parameters 1 · Transitive theorems 225

```lean
Audit.Arbitrary.Observation.network_reports.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (ho : G ∨ H) (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Arbitrary.Observation.Network x G H J r ↔
    Audit.Arbitrary.Refinement.FourSigns x G G H J ∧
      Audit.Arbitrary.Refinement.Preordered r ∧
        ∀ (i j : Audit.Modal.World), r i j → Audit.Arbitrary.Observation.Permitted x G H i j
```

**Direct references** [`Arbitrary.Observation.maximum_reports`](Observation.md#auditarbitraryobservationmaximum_reports) · [`Arbitrary.Observation.network_bound`](Observation.md#auditarbitraryobservationnetwork_bound) · [`Arbitrary.Observation.network_of_maximum`](Observation.md#auditarbitraryobservationnetwork_of_maximum) · [`Arbitrary.Refinement.Record.exactSigns`](Refinement.md#auditarbitraryrefinementrecordexactsigns) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.source_preorder`](Refinement.md#auditarbitraryrefinementsource_preorder)

## [Audit/Arbitrary/Observation/Backward.lean](../../Audit/Arbitrary/Observation/Backward.lean)

### `Audit.Arbitrary.Observation.check_signs`

[Proof](../../Audit/Arbitrary/Observation/Backward.lean#L26) · [Axioms](../axiomas.txt#L2198) · Parameters 8 · Proof parameters 5 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.check_signs.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  {d : Audit.Arbitrary.Interpolation.Designation}
  (hd : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (ha : d { down := Audit.Argument.equality Audit.Modal.World.A Audit.Argument.Comparison.np })
  (hb : d { down := Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np })
  (hn : d { down := Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np })
  (b : Bool) :
  Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A (Audit.Arbitrary.Observation.checkTerm b) ∧
    Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B (Audit.Arbitrary.Observation.checkTerm b) ∧
      (b = Bool.true →
          Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.ordinary
            (Audit.Arbitrary.Observation.checkTerm b)) ∧
        (b = Bool.false →
            Audit.Arbitrary.Interpolation.no d Audit.Modal.World.ordinary
              (Audit.Arbitrary.Observation.checkTerm b)) ∧
          (b = Bool.true →
            Audit.Arbitrary.Interpolation.no d Audit.Modal.World.ordinary
                (Audit.Arbitrary.Observation.checkTerm b) →
              d
                {
                  down :=
                    Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np })
```

**Direct references** [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one) · [`Arbitrary.Interpolation.use_two`](Arbitrary.md#auditarbitraryinterpolationuse_two)

### `Audit.Arbitrary.Observation.backward_clear`

[Proof](../../Audit/Arbitrary/Observation/Backward.lean#L43) · [Axioms](../axiomas.txt#L2199) · Parameters 4 · Proof parameters 3 · Transitive theorems 27

```lean
Audit.Arbitrary.Observation.backward_clear.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (h : Audit.Existence.Connects R Audit.Modal.World.B Audit.Modal.World.A)
  (nh :
    ¬R Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)) :
  Audit.Arbitrary.Observation.ClearZero (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Observation.check_signs`](Observation.md#auditarbitraryobservationcheck_signs) · [`Arbitrary.Refinement.forced`](Refinement.md#auditarbitraryrefinementforced) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Observation.network_limit`

[Proof](../../Audit/Arbitrary/Observation/Backward.lean#L77) · [Axioms](../axiomas.txt#L2200) · Parameters 9 · Proof parameters 2 · Transitive theorems 50

```lean
Audit.Arbitrary.Observation.network_limit.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  {i j : Audit.Modal.World} {R : Audit.Existence.Logic} (k : Audit.Arbitrary.Refinement.Record R x G H J)
  (h : Audit.Existence.Connects R i j) : Audit.Arbitrary.Observation.Limit x G H i j
```

**Direct references** [`Arbitrary.Observation.backward_clear`](Observation.md#auditarbitraryobservationbackward_clear) · [`Arbitrary.Observation.network_bound`](Observation.md#auditarbitraryobservationnetwork_bound) · [`Arbitrary.Refinement.Record.negative`](Refinement.md#auditarbitraryrefinementrecordnegative) · [`Arbitrary.Refinement.Record.policy`](Refinement.md#auditarbitraryrefinementrecordpolicy) · [`Arbitrary.Refinement.Record.sources`](Refinement.md#auditarbitraryrefinementrecordsources) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem)

## [Audit/Arbitrary/Observation/SilentNetworks.lean](../../Audit/Arbitrary/Observation/SilentNetworks.lean)

### `Audit.Arbitrary.Observation.gap_model`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L24) · [Axioms](../axiomas.txt#L2201) · Parameters 1 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Observation.gap_model (x : Audit.Arbitrary.Refinement.Plan) :
  Audit.Arbitrary.Observation.gapFamily x Audit.Arbitrary.Outputs.silentModel
```

**Direct references** [`Arbitrary.Outputs.silent_quiet`](Arbitrary.md#auditarbitraryoutputssilent_quiet) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Observation.gap_structural`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L30) · [Axioms](../axiomas.txt#L2202) · Parameters 1 · Proof parameters 0 · Transitive theorems 17

```lean
Audit.Arbitrary.Observation.gap_structural (x : Audit.Arbitrary.Refinement.Plan) :
  Audit.Modal.System (Audit.Arbitrary.Observation.gapSystem x) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Observation.gapSystem x)
```

**Direct references** [`Arbitrary.Outputs.quiet_stable`](Arbitrary.md#auditarbitraryoutputsquiet_stable) · [`Arbitrary.Refinement.family_stable`](Refinement.md#auditarbitraryrefinementfamily_stable) · [`Arbitrary.Transport.stable`](Arbitrary.md#auditarbitrarytransportstable) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Arbitrary.Observation.gap_plan`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L39) · [Axioms](../axiomas.txt#L2203) · Parameters 2 · Proof parameters 1 · Transitive theorems 96

```lean
Audit.Arbitrary.Observation.gap_plan.{u} {x : Audit.Arbitrary.Refinement.Plan}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x) :
  Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Observation.gapSystem x)) = x
```

**Direct references** [`Arbitrary.Observation.gap_structural`](Observation.md#auditarbitraryobservationgap_structural) · [`Arbitrary.Outputs.quiet_never_covers`](Arbitrary.md#auditarbitraryoutputsquiet_never_covers) · [`Arbitrary.Refinement.logic_system`](Refinement.md#auditarbitraryrefinementlogic_system) · [`Arbitrary.Refinement.modal_adequate`](Refinement.md#auditarbitraryrefinementmodal_adequate) · [`Arbitrary.Refinement.model_plan`](Refinement.md#auditarbitraryrefinementmodel_plan) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.admits_sequents`](Arbitrary.md#auditarbitraryadmits_sequents) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular) · [`Arbitrary.models_baseline`](Arbitrary.md#auditarbitrarymodels_baseline) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Observation.no_edge_outward`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L54) · [Axioms](../axiomas.txt#L2204) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.no_edge_outward {x : Audit.Arbitrary.Refinement.Plan} {i j : Audit.Modal.World}
  (ne : ¬Audit.Arbitrary.Observation.Limit x False False Audit.Modal.World.B Audit.Modal.World.A)
  (k : Audit.Arbitrary.Observation.Limit x False False i j) : Audit.Arbitrary.Transport.outward i j
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.gap_optimal`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L72) · [Axioms](../axiomas.txt#L2205) · Parameters 3 · Proof parameters 2 · Transitive theorems 104

```lean
Audit.Arbitrary.Observation.gap_optimal.{u} {x : Audit.Arbitrary.Refinement.Plan}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x)
  (ne : ¬Audit.Arbitrary.Observation.Limit x False False Audit.Modal.World.B Audit.Modal.World.A) :
  Audit.Arbitrary.Observation.Optimal x False False False
```

**Direct references** [`Arbitrary.Observation.gap_model`](Observation.md#auditarbitraryobservationgap_model) · [`Arbitrary.Observation.gap_plan`](Observation.md#auditarbitraryobservationgap_plan) · [`Arbitrary.Observation.gap_structural`](Observation.md#auditarbitraryobservationgap_structural) · [`Arbitrary.Observation.no_edge_outward`](Observation.md#auditarbitraryobservationno_edge_outward) · [`Arbitrary.Refinement.shared_source`](Refinement.md#auditarbitraryrefinementshared_source) · [`Arbitrary.Refinement.transport_formula`](Refinement.md#auditarbitraryrefinementtransport_formula) · [`Argument.free_ground`](General.md#auditargumentfree_ground)

### `Audit.Arbitrary.Observation.outward_preorder`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L90) · [Axioms](../axiomas.txt#L2206) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.outward_preorder (x : Audit.Arbitrary.Refinement.Plan) :
  Audit.Arbitrary.Refinement.Preordered (Audit.Arbitrary.Observation.outwardPart x)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.limit_outward`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L96) · [Axioms](../axiomas.txt#L2207) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.limit_outward {x : Audit.Arbitrary.Refinement.Plan} {i j : Audit.Modal.World}
  (h : Audit.Arbitrary.Observation.Limit x False False i j) : Audit.Arbitrary.Observation.outwardPart x i j
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.outward_live`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L104) · [Axioms](../axiomas.txt#L2208) · Parameters 6 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.outward_live {x : Audit.Arbitrary.Refinement.Plan}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x)
  (ba : Audit.Arbitrary.Observation.Limit x False False Audit.Modal.World.B Audit.Modal.World.A)
  {s : Audit.Arbitrary.Scenario} {K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Transport.Test (Audit.Arbitrary.Observation.outwardPart x) s.table K) : x.live s
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.outward_policy`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L137) · [Axioms](../axiomas.txt#L2209) · Parameters 5 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Observation.outward_policy {x : Audit.Arbitrary.Refinement.Plan}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x)
  (ba : Audit.Arbitrary.Observation.Limit x False False Audit.Modal.World.B Audit.Modal.World.A)
  (s : Audit.Arbitrary.Scenario) (K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Transport.Test (Audit.Arbitrary.Observation.outwardPart x) s.table K ↔ x.accepts (s, K)
```

**Direct references** [`Arbitrary.Observation.limit_outward`](Observation.md#auditarbitraryobservationlimit_outward) · [`Arbitrary.Observation.outward_live`](Observation.md#auditarbitraryobservationoutward_live)

### `Audit.Arbitrary.Observation.low_model`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L156) · [Axioms](../axiomas.txt#L2210) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.low_model (x : Audit.Arbitrary.Refinement.Plan) :
  Audit.Arbitrary.Transport.models (Audit.Arbitrary.Observation.outwardPart x)
    Audit.Arbitrary.Observation.lowPoint
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Observation.low_context`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L165) · [Axioms](../axiomas.txt#L2211) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.low_context :
  Audit.Modal.Models Audit.Arbitrary.Observation.lowPoint Audit.Modal.World.ordinary Audit.Argument.premises
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.outward_optimal`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L170) · [Axioms](../axiomas.txt#L2212) · Parameters 3 · Proof parameters 2 · Transitive theorems 49

```lean
Audit.Arbitrary.Observation.outward_optimal.{u} {x : Audit.Arbitrary.Refinement.Plan}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x)
  (ba : Audit.Arbitrary.Observation.Limit x False False Audit.Modal.World.B Audit.Modal.World.A) :
  Audit.Arbitrary.Observation.Optimal x False False False
```

**Direct references** [`Arbitrary.Observation.limit_outward`](Observation.md#auditarbitraryobservationlimit_outward) · [`Arbitrary.Observation.low_context`](Observation.md#auditarbitraryobservationlow_context) · [`Arbitrary.Observation.low_model`](Observation.md#auditarbitraryobservationlow_model) · [`Arbitrary.Observation.outward_policy`](Observation.md#auditarbitraryobservationoutward_policy) · [`Arbitrary.Observation.outward_preorder`](Observation.md#auditarbitraryobservationoutward_preorder) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.unrestricted_source`](Refinement.md#auditarbitraryrefinementunrestricted_source) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff)

### `Audit.Arbitrary.Observation.optimal_exists`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L181) · [Axioms](../axiomas.txt#L2213) · Parameters 5 · Proof parameters 1 · Transitive theorems 216

```lean
Audit.Arbitrary.Observation.optimal_exists.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (h : Audit.Arbitrary.Refinement.FourSigns x G G H J) : Audit.Arbitrary.Observation.Optimal x G H J
```

**Direct references** [`Arbitrary.Observation.gap_optimal`](Observation.md#auditarbitraryobservationgap_optimal) · [`Arbitrary.Observation.maximum_reports`](Observation.md#auditarbitraryobservationmaximum_reports) · [`Arbitrary.Observation.outward_optimal`](Observation.md#auditarbitraryobservationoutward_optimal) · [`Arbitrary.Refinement.four_signs_iff`](Refinement.md#auditarbitraryrefinementfour_signs_iff) · [`Arbitrary.Refinement.modal_joint_iff`](Refinement.md#auditarbitraryrefinementmodal_joint_iff)

### `Audit.Arbitrary.Observation.maximum_network`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L197) · [Axioms](../axiomas.txt#L2214) · Parameters 5 · Proof parameters 1 · Transitive theorems 229

```lean
Audit.Arbitrary.Observation.maximum_network.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (h : Audit.Arbitrary.Refinement.FourSigns x G G H J) :
  Audit.Arbitrary.Observation.Network x G H J (Audit.Arbitrary.Observation.Limit x G H) ∧
    Audit.Arbitrary.Refinement.Preordered (Audit.Arbitrary.Observation.Limit x G H)
```

**Direct references** [`Arbitrary.Observation.network_limit`](Observation.md#auditarbitraryobservationnetwork_limit) · [`Arbitrary.Observation.optimal_exists`](Observation.md#auditarbitraryobservationoptimal_exists) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.source_preorder`](Refinement.md#auditarbitraryrefinementsource_preorder)

### `Audit.Arbitrary.Observation.network_iff`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L207) · [Axioms](../axiomas.txt#L2215) · Parameters 5 · Proof parameters 0 · Transitive theorems 243

```lean
Audit.Arbitrary.Observation.network_iff.{u} (x : Audit.Arbitrary.Refinement.Plan) (G H J : Prop)
  (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Arbitrary.Observation.Network x G H J r ↔
    Audit.Arbitrary.Refinement.FourSigns x G G H J ∧
      Audit.Arbitrary.Refinement.Preordered r ∧
        ∀ (i j : Audit.Modal.World), r i j → Audit.Arbitrary.Observation.Limit x G H i j
```

**Direct references** [`Arbitrary.Observation.network_limit`](Observation.md#auditarbitraryobservationnetwork_limit) · [`Arbitrary.Observation.optimal_exists`](Observation.md#auditarbitraryobservationoptimal_exists) · [`Arbitrary.Refinement.Record.exactSigns`](Refinement.md#auditarbitraryrefinementrecordexactsigns) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.Record.trimmed`](Refinement.md#auditarbitraryrefinementrecordtrimmed) · [`Arbitrary.Refinement.source_preorder`](Refinement.md#auditarbitraryrefinementsource_preorder) · [`Arbitrary.Refinement.trim_source`](Refinement.md#auditarbitraryrefinementtrim_source)

### `Audit.Arbitrary.Observation.common_theory`

[Proof](../../Audit/Arbitrary/Observation/SilentNetworks.lean#L220) · [Axioms](../axiomas.txt#L2216) · Parameters 5 · Proof parameters 1 · Transitive theorems 245

```lean
Audit.Arbitrary.Observation.common_theory.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (h : Audit.Arbitrary.Refinement.FourSigns x G G H J) :
  ∃ R,
    Audit.Arbitrary.Refinement.Record R x G H J ∧
      Audit.Existence.Connects R = Audit.Arbitrary.Observation.Limit x G H ∧
        ∀ (r : Audit.Arbitrary.Transport.Arrows),
          Audit.Arbitrary.Observation.Network x G H J r →
            ∃ S,
              Audit.Arbitrary.Refinement.Record S x G H J ∧
                Audit.Existence.Connects S = r ∧
                  Audit.Arbitrary.Refinement.SameDisputes S R ∧ Audit.Arbitrary.Refinement.SameReadings S R
```

**Direct references** [`Arbitrary.Observation.maximum_network`](Observation.md#auditarbitraryobservationmaximum_network) · [`Arbitrary.Observation.network_iff`](Observation.md#auditarbitraryobservationnetwork_iff) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.Record.trimmed`](Refinement.md#auditarbitraryrefinementrecordtrimmed) · [`Arbitrary.Refinement.trim_admits`](Refinement.md#auditarbitraryrefinementtrim_admits) · [`Arbitrary.Refinement.trim_disputed`](Refinement.md#auditarbitraryrefinementtrim_disputed) · [`Arbitrary.Refinement.trim_source`](Refinement.md#auditarbitraryrefinementtrim_source)

## [Audit/Arbitrary/Observation/FiniteNetworks.lean](../../Audit/Arbitrary/Observation/FiniteNetworks.lean)

### `Audit.Arbitrary.Observation.Links.unique`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L35) · [Axioms](../axiomas.txt#L2217) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.Links.unique {a b : Audit.Arbitrary.Observation.Links} (e : a.edges = b.edges) :
  a = b
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.edges_code`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L46) · [Axioms](../axiomas.txt#L2218) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.edges_code (r : Audit.Modal.World → Audit.Modal.World → Bool)
  (h : ∀ (i : Audit.Modal.World), r i i = Bool.true) :
  (Audit.Arbitrary.Observation.relationCode r).edges = fun i j => r i j = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.represent_edges`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L51) · [Axioms](../axiomas.txt#L2219) · Parameters 2 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.represent_edges {r : Audit.Arbitrary.Transport.Arrows}
  (h : Audit.Arbitrary.Refinement.Preordered r) : ∃ k, k.edges = r
```

**Direct references** [`Arbitrary.Observation.edges_code`](Observation.md#auditarbitraryobservationedges_code)

### `Audit.Arbitrary.Observation.all_combinations`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L65) · [Axioms](../axiomas.txt#L2220) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.all_combinations (k : Audit.Arbitrary.Observation.Links) :
  k ∈ Audit.Arbitrary.Observation.combinations
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.preorders_spec`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L77) · [Axioms](../axiomas.txt#L2221) · Parameters 1 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Observation.preorders_spec (k : Audit.Arbitrary.Observation.Links) :
  k ∈ Audit.Arbitrary.Observation.preorders ↔ Audit.Arbitrary.Refinement.Preordered k.edges
```

**Direct references** [`Arbitrary.Observation.all_combinations`](Observation.md#auditarbitraryobservationall_combinations)

### `Audit.Arbitrary.Observation.preorder_census`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L82) · [Axioms](../axiomas.txt#L2222) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.preorder_census :
  Audit.Arbitrary.Observation.combinations.length = 64 ∧
    Audit.Arbitrary.Observation.preorders.length = 29 ∧ Audit.Arbitrary.Observation.preorders.Nodup
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.clear_bit`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L89) · [Axioms](../axiomas.txt#L2223) · Parameters 1 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Observation.clear_bit (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Observation.clearBit b = Bool.true ↔ Audit.Arbitrary.Observation.ClearZero b.decode
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.limit_bit`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L100) · [Axioms](../axiomas.txt#L2224) · Parameters 5 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Observation.limit_bit (b : Audit.Arbitrary.Refinement.Code) (g h : Bool)
  (i j : Audit.Modal.World) :
  Audit.Arbitrary.Observation.limitBit b g h i j = Bool.true ↔
    Audit.Arbitrary.Observation.Limit b.decode (g = Bool.true) (h = Bool.true) i j
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.permitted_spec`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L109) · [Axioms](../axiomas.txt#L2225) · Parameters 4 · Proof parameters 0 · Transitive theorems 12

```lean
Audit.Arbitrary.Observation.permitted_spec (b : Audit.Arbitrary.Refinement.Code) (g h : Bool)
  (k : Audit.Arbitrary.Observation.Links) :
  k ∈ Audit.Arbitrary.Observation.permittedCodes b g h ↔
    Audit.Arbitrary.Refinement.Preordered k.edges ∧
      ∀ (i j : Audit.Modal.World),
        k.edges i j → Audit.Arbitrary.Observation.Limit b.decode (g = Bool.true) (h = Bool.true) i j
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.networks_unique`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L115) · [Axioms](../axiomas.txt#L2226) · Parameters 3 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.networks_unique (b : Audit.Arbitrary.Refinement.Code) (g h : Bool) :
  (Audit.Arbitrary.Observation.permittedCodes b g h).Nodup
```

**Direct references** [`Arbitrary.Observation.preorder_census`](Observation.md#auditarbitraryobservationpreorder_census)

### `Audit.Arbitrary.Observation.network_spec`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L118) · [Axioms](../axiomas.txt#L2227) · Parameters 5 · Proof parameters 0 · Transitive theorems 256

```lean
Audit.Arbitrary.Observation.network_spec.{u} (b : Audit.Arbitrary.Refinement.Code) (g h j : Bool)
  (k : Audit.Arbitrary.Observation.Links) :
  b ∈ Audit.Arbitrary.Refinement.signedCodes g g h j ∧
      k ∈ Audit.Arbitrary.Observation.permittedCodes b g h ↔
    Audit.Arbitrary.Observation.Network b.decode (g = Bool.true) (h = Bool.true) (j = Bool.true) k.edges
```

**Direct references** [`Arbitrary.Observation.network_iff`](Observation.md#auditarbitraryobservationnetwork_iff) · [`Arbitrary.Observation.permitted_spec`](Observation.md#auditarbitraryobservationpermitted_spec) · [`Arbitrary.Refinement.signed_spec`](Refinement.md#auditarbitraryrefinementsigned_spec)

### `Audit.Arbitrary.Observation.network_covered`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L125) · [Axioms](../axiomas.txt#L2228) · Parameters 6 · Proof parameters 1 · Transitive theorems 259

```lean
Audit.Arbitrary.Observation.network_covered.{u} {x : Audit.Arbitrary.Refinement.Plan}
  {r : Audit.Arbitrary.Transport.Arrows} {g h j : Bool}
  (a : Audit.Arbitrary.Observation.Network x (g = Bool.true) (h = Bool.true) (j = Bool.true) r) :
  ∃ b k,
    (b ∈ Audit.Arbitrary.Refinement.signedCodes g g h j ∧
        k ∈ Audit.Arbitrary.Observation.permittedCodes b g h) ∧
      b.decode = x ∧ k.edges = r
```

**Direct references** [`Arbitrary.Observation.network_iff`](Observation.md#auditarbitraryobservationnetwork_iff) · [`Arbitrary.Observation.network_spec`](Observation.md#auditarbitraryobservationnetwork_spec) · [`Arbitrary.Observation.represent_edges`](Observation.md#auditarbitraryobservationrepresent_edges) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.four_signs_iff`](Refinement.md#auditarbitraryrefinementfour_signs_iff) · [`Arbitrary.Refinement.modal_joint_iff`](Refinement.md#auditarbitraryrefinementmodal_joint_iff)

### `Audit.Arbitrary.Observation.network_census`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L146) · [Axioms](../axiomas.txt#L2229) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.network_census :
  Audit.Arbitrary.Observation.networkBreakdown = [51, 16, 31, 45, 29]
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.network_count`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L148) · [Axioms](../axiomas.txt#L2230) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Observation.network_count : Audit.Arbitrary.Observation.networkBreakdown.sum = 172
```

**Direct references** [`Arbitrary.Observation.network_census`](Observation.md#auditarbitraryobservationnetwork_census)

### `Audit.Arbitrary.Observation.attributes_iff`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L156) · [Axioms](../axiomas.txt#L2231) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.attributes_iff (g h j : Bool) :
  (g, h, j) ∈ Audit.Arbitrary.Observation.attributes ↔ j = Bool.true → g = Bool.true ∧ h = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.profiles_iff`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L167) · [Axioms](../axiomas.txt#L2232) · Parameters 5 · Proof parameters 0 · Transitive theorems 258

```lean
Audit.Arbitrary.Observation.profiles_iff.{u} (b : Audit.Arbitrary.Refinement.Code)
  (k : Audit.Arbitrary.Observation.Links) (g h j : Bool) :
  ((g, h, j), b, k) ∈ Audit.Arbitrary.Observation.profiles ↔
    Audit.Arbitrary.Observation.Network b.decode (g = Bool.true) (h = Bool.true) (j = Bool.true) k.edges
```

**Direct references** [`Arbitrary.Observation.attributes_iff`](Observation.md#auditarbitraryobservationattributes_iff) · [`Arbitrary.Observation.network_iff`](Observation.md#auditarbitraryobservationnetwork_iff) · [`Arbitrary.Observation.network_spec`](Observation.md#auditarbitraryobservationnetwork_spec) · [`Arbitrary.Refinement.four_signs_iff`](Refinement.md#auditarbitraryrefinementfour_signs_iff)

### `Audit.Arbitrary.Observation.unique_encoding`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L179) · [Axioms](../axiomas.txt#L2233) · Parameters 6 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Observation.unique_encoding {b c : Audit.Arbitrary.Refinement.Code}
  {k l : Audit.Arbitrary.Observation.Links} (hb : b.decode = c.decode) (hk : k.edges = l.edges) :
  b = c ∧ k = l
```

**Direct references** [`Arbitrary.Observation.Links.unique`](Observation.md#auditarbitraryobservationlinksunique) · [`Arbitrary.Refinement.encode_decode`](Refinement.md#auditarbitraryrefinementencode_decode)

### `Audit.Arbitrary.Observation.swap_bits`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L187) · [Axioms](../axiomas.txt#L2234) · Parameters 9 · Proof parameters 2 · Transitive theorems 22

```lean
Audit.Arbitrary.Observation.swap_bits.{u} {R : Audit.Existence.Logic} {g h j : Bool}
  {b : Audit.Arbitrary.Refinement.Code} {k : Audit.Arbitrary.Observation.Links}
  (hR : Audit.Arbitrary.Refinement.Record R b.decode (g = Bool.true) (h = Bool.true) (j = Bool.true))
  (e : Audit.Existence.Connects R = k.edges) (c : Audit.Argument.Comparison) :
  (Audit.Arbitrary.Observation.swapsA ((g, h, j), b, k) = Bool.true ↔
      Audit.Arbitrary.Observation.Exchange R Audit.Modal.World.A Audit.Modal.World.ordinary c) ∧
    (Audit.Arbitrary.Observation.swapsB ((g, h, j), b, k) = Bool.true ↔
      Audit.Arbitrary.Observation.Exchange R Audit.Modal.World.B Audit.Modal.World.ordinary c)
```

**Direct references** [`Arbitrary.Observation.name_alias`](Observation.md#auditarbitraryobservationname_alias) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem)

### `Audit.Arbitrary.Observation.live_profile`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L201) · [Axioms](../axiomas.txt#L2235) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.live_profile (a : Audit.Arbitrary.Observation.Profile) :
  Audit.Arbitrary.Observation.liveProfile a = Bool.true ↔ ∃ s, a.snd.fst.decode.live s
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Observation.incompatible_exchanges`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L220) · [Axioms](../axiomas.txt#L2236) · Parameters 8 · Proof parameters 5 · Transitive theorems 23

```lean
Audit.Arbitrary.Observation.incompatible_exchanges.{u} {R : Audit.Existence.Logic}
  {T K : Audit.Arbitrary.Table} (hs : Audit.Modal.System R) (ht : Audit.Arbitrary.Opposed T)
  (hr : Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K)
  (ha :
    Audit.Arbitrary.Observation.Exchange R Audit.Modal.World.A Audit.Modal.World.ordinary
      Audit.Argument.Comparison.np)
  (hb :
    Audit.Arbitrary.Observation.Exchange R Audit.Modal.World.B Audit.Modal.World.ordinary
      Audit.Argument.Comparison.np) :
  False
```

**Direct references** [`Arbitrary.Observation.exchanged_reading`](Observation.md#auditarbitraryobservationexchanged_reading)

### `Audit.Arbitrary.Observation.exact_export`

[Proof](../../Audit/Arbitrary/Observation/FiniteNetworks.lean#L228) · [Axioms](../axiomas.txt#L2237) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Observation.exact_export :
  Audit.Arbitrary.Observation.profiles.Nodup ∧
    Audit.Arbitrary.Observation.exchangeCounts = [172, 13, 11, 2] ∧
      Audit.Arbitrary.Observation.liveCounts = [90, 3, 3, 0]
```

No direct references to other indexed theorems.
