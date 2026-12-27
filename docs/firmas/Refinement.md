# Individual certification policies in Lean

[Research note](../Certification.md) · [Theorem index](../Indice.md) · [Dependencies](../Dependencias.md)

The signatures include all hypotheses. The transitive count follows types and proof terms through local definitions and generated declarations.

## [Audit/Arbitrary/Refinement/Probes.lean](../../Audit/Arbitrary/Refinement/Probes.lean)

### `Audit.Arbitrary.Probes.key_iff`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L44) · [Axioms](../axiomas.txt#L1830) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Probes.key_iff (s : Audit.Arbitrary.Scenario)
  (k : Option (Audit.Modal.World × Audit.Argument.Comparison)) :
  (s, k) ∈ Audit.Arbitrary.Probes.keys ↔
    match k with
    | Option.none => True
    | Option.some (i, c) => s.table i c
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Probes.single_unique`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L54) · [Axioms](../axiomas.txt#L1831) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Probes.single_unique {i j : Audit.Modal.World} {a b : Audit.Argument.Comparison}
  (h : Audit.Arbitrary.Probes.single i a = Audit.Arbitrary.Probes.single j b) : i = j ∧ a = b
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Probes.distinct_from_empty`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L58) · [Axioms](../axiomas.txt#L1832) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Probes.distinct_from_empty (i : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  Audit.Arbitrary.Probes.single i c ≠ Audit.Arbitrary.permissive
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Probes.query_injective`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L61) · [Axioms](../axiomas.txt#L1833) · Parameters 3 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Probes.query_injective {x y : Audit.Arbitrary.Probes.Key}
  (h : Audit.Arbitrary.Probes.query x = Audit.Arbitrary.Probes.query y) : x = y
```

**Direct references** [`Arbitrary.Probes.distinct_from_empty`](Refinement.md#auditarbitraryprobesdistinct_from_empty) · [`Arbitrary.Probes.single_unique`](Refinement.md#auditarbitraryprobessingle_unique)

### `Audit.Arbitrary.Probes.size`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L71) · [Axioms](../axiomas.txt#L1834) · Parameters 0 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Probes.size : Audit.Arbitrary.Probes.suite.Nodup ∧ Audit.Arbitrary.Probes.suite.length = 12
```

**Direct references** [`Arbitrary.Probes.query_injective`](Refinement.md#auditarbitraryprobesquery_injective)

### `Audit.Arbitrary.Probes.normalized`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L77) · [Axioms](../axiomas.txt#L1835) · Parameters 2 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Probes.normalized {q : Audit.Arbitrary.Probes.Query}
  (h : q ∈ Audit.Arbitrary.Probes.suite) : Audit.Arbitrary.Probes.normalize q = q
```

**Direct references** [`Arbitrary.Probes.key_iff`](Refinement.md#auditarbitraryprobeskey_iff)

### `Audit.Arbitrary.Probes.normalize_iff`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L95) · [Axioms](../axiomas.txt#L1836) · Parameters 3 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Probes.normalize_iff.{u} {L : Type u} (S : Audit.Arbitrary.Language L)
  (q : Audit.Arbitrary.Probes.Query) :
  Audit.Arbitrary.Probes.ask S (Audit.Arbitrary.Probes.normalize q) ↔ Audit.Arbitrary.Probes.ask S q
```

**Direct references** [`Arbitrary.Admits.weaken`](Arbitrary.md#auditarbitraryadmitsweaken) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.Probes.inclusion`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L104) · [Axioms](../axiomas.txt#L1837) · Parameters 7 · Proof parameters 2 · Transitive theorems 10

```lean
Audit.Arbitrary.Probes.inclusion.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {R : Audit.Arbitrary.Language M}
  (h :
    ∀ (q : Audit.Arbitrary.Probes.Query),
      q ∈ Audit.Arbitrary.Probes.suite → Audit.Arbitrary.Probes.ask S q → Audit.Arbitrary.Probes.ask R q)
  (q : Audit.Arbitrary.Probes.Query) : Audit.Arbitrary.Probes.ask S q → Audit.Arbitrary.Probes.ask R q
```

**Direct references** [`Arbitrary.Admits.weaken`](Arbitrary.md#auditarbitraryadmitsweaken) · [`Arbitrary.Probes.key_iff`](Refinement.md#auditarbitraryprobeskey_iff) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.Probes.quiet_arbitrary`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L131) · [Axioms](../axiomas.txt#L1838) · Parameters 2 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Probes.quiet_arbitrary.{u} {a : Audit.Arbitrary.Probes.Answer}
  (h : Audit.Arbitrary.Probes.quietRegular a) : Audit.Arbitrary.Probes.arbitrary a
```

**Direct references** [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive)

### `Audit.Arbitrary.Probes.sufficient`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L135) · [Axioms](../axiomas.txt#L1839) · Parameters 2 · Proof parameters 1 · Transitive theorems 12

```lean
Audit.Arbitrary.Probes.sufficient.{u} {qs : List Audit.Arbitrary.Probes.Query}
  (cover : Audit.Arbitrary.Probes.suite ⊆ List.map Audit.Arbitrary.Probes.normalize qs) :
  Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Probes.arbitrary qs
```

**Direct references** [`Arbitrary.Probes.inclusion`](Refinement.md#auditarbitraryprobesinclusion) · [`Arbitrary.Probes.normalize_iff`](Refinement.md#auditarbitraryprobesnormalize_iff)

### `Audit.Arbitrary.Probes.isolated_spec`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L153) · [Axioms](../axiomas.txt#L1840) · Parameters 3 · Proof parameters 0 · Transitive theorems 33

```lean
Audit.Arbitrary.Probes.isolated_spec.{u} (s : Audit.Arbitrary.Scenario) (active : Prop)
  (allowed : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Probes.ask
      (Audit.Arbitrary.instanceOf
        (Audit.Arbitrary.canonical (Audit.Arbitrary.Probes.isolated s active allowed))) =
    Audit.Arbitrary.Probes.interval s active allowed
```

**Direct references** [`Arbitrary.Outputs.quiet_never_covers`](Arbitrary.md#auditarbitraryoutputsquiet_never_covers) · [`Arbitrary.Outputs.silent_quiet`](Arbitrary.md#auditarbitraryoutputssilent_quiet) · [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits) · [`Arbitrary.scenario_ext`](Arbitrary.md#auditarbitraryscenario_ext) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Probes.interval_realized`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L185) · [Axioms](../axiomas.txt#L1841) · Parameters 3 · Proof parameters 0 · Transitive theorems 41

```lean
Audit.Arbitrary.Probes.interval_realized.{u} (s : Audit.Arbitrary.Scenario) (active : Prop)
  (allowed : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Probes.quietRegular (Audit.Arbitrary.Probes.interval s active allowed)
```

**Direct references** [`Arbitrary.Probes.isolated_spec`](Refinement.md#auditarbitraryprobesisolated_spec) · [`Arbitrary.canonical_regular`](Arbitrary.md#auditarbitrarycanonical_regular) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display) · [`Argument.free_ground`](General.md#auditargumentfree_ground)

### `Audit.Arbitrary.Probes.neighbors`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L201) · [Axioms](../axiomas.txt#L1842) · Parameters 2 · Proof parameters 1 · Transitive theorems 43

```lean
Audit.Arbitrary.Probes.neighbors.{u} (k : Audit.Arbitrary.Probes.Query)
  (hk : k ∈ Audit.Arbitrary.Probes.suite) :
  ∃ a b,
    Audit.Arbitrary.Probes.quietRegular a ∧
      Audit.Arbitrary.Probes.quietRegular b ∧
        a k ∧
          ¬b k ∧ ∀ (q : Audit.Arbitrary.Probes.Query), Audit.Arbitrary.Probes.normalize q ≠ k → (a q ↔ b q)
```

**Direct references** [`Arbitrary.Probes.interval_realized`](Refinement.md#auditarbitraryprobesinterval_realized) · [`Arbitrary.Probes.key_iff`](Refinement.md#auditarbitraryprobeskey_iff)

### `Audit.Arbitrary.Probes.necessary`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L235) · [Axioms](../axiomas.txt#L1843) · Parameters 2 · Proof parameters 1 · Transitive theorems 44

```lean
Audit.Arbitrary.Probes.necessary.{u} {qs : List Audit.Arbitrary.Probes.Query}
  (h : Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Probes.quietRegular qs) :
  Audit.Arbitrary.Probes.suite ⊆ List.map Audit.Arbitrary.Probes.normalize qs
```

**Direct references** [`Arbitrary.Probes.neighbors`](Refinement.md#auditarbitraryprobesneighbors)

### `Audit.Arbitrary.Probes.optimal_iff`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L245) · [Axioms](../axiomas.txt#L1844) · Parameters 1 · Proof parameters 0 · Transitive theorems 54

```lean
Audit.Arbitrary.Probes.optimal_iff.{u} (qs : List Audit.Arbitrary.Probes.Query) :
  (Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Probes.arbitrary qs ↔
      Audit.Arbitrary.Probes.suite ⊆ List.map Audit.Arbitrary.Probes.normalize qs) ∧
    (Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Probes.quietRegular qs ↔
      Audit.Arbitrary.Probes.suite ⊆ List.map Audit.Arbitrary.Probes.normalize qs)
```

**Direct references** [`Arbitrary.Probes.necessary`](Refinement.md#auditarbitraryprobesnecessary) · [`Arbitrary.Probes.quiet_arbitrary`](Refinement.md#auditarbitraryprobesquiet_arbitrary) · [`Arbitrary.Probes.sufficient`](Refinement.md#auditarbitraryprobessufficient)

### `Audit.Arbitrary.Probes.optimal`

[Proof](../../Audit/Arbitrary/Refinement/Probes.lean#L254) · [Axioms](../axiomas.txt#L1845) · Parameters 0 · Proof parameters 0 · Transitive theorems 57

```lean
Audit.Arbitrary.Probes.optimal.{u} :
  Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Probes.arbitrary Audit.Arbitrary.Probes.suite ∧
    Audit.Arbitrary.Probes.suite.length = 12 ∧
      ∀ (qs : List Audit.Arbitrary.Probes.Query),
        Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Probes.quietRegular qs → 12 ≤ qs.length
```

**Direct references** [`Arbitrary.Probes.necessary`](Refinement.md#auditarbitraryprobesnecessary) · [`Arbitrary.Probes.normalized`](Refinement.md#auditarbitraryprobesnormalized) · [`Arbitrary.Probes.size`](Refinement.md#auditarbitraryprobessize) · [`Arbitrary.Probes.sufficient`](Refinement.md#auditarbitraryprobessufficient)
