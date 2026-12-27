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

## [Audit/Arbitrary/Refinement/PolicyMap.lean](../../Audit/Arbitrary/Refinement/PolicyMap.lean)

### `Audit.Arbitrary.Refinement.normal`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L33) · [Axioms](../axiomas.txt#L1846) · Parameters 2 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Refinement.normal.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  (Audit.Arbitrary.Refinement.plan S).Normal
```

**Direct references** [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.Refinement.plan_spec`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L36) · [Axioms](../axiomas.txt#L1847) · Parameters 2 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Refinement.plan_spec.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Probes.ask S = (Audit.Arbitrary.Refinement.plan S).accepts
```

**Direct references** [`Arbitrary.Admits.weaken`](Arbitrary.md#auditarbitraryadmitsweaken) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.Refinement.Plan.permits`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L49) · [Axioms](../axiomas.txt#L1848) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Plan.permits (x : Audit.Arbitrary.Refinement.Plan)
  (s : Audit.Arbitrary.Scenario) : x.accepts (s, Audit.Arbitrary.permissive) ↔ x.live s
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Plan.one`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L53) · [Axioms](../axiomas.txt#L1849) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Plan.one {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal)
  (s : Audit.Arbitrary.Scenario) (i : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  s.table i c ∧ x.accepts (s, Audit.Arbitrary.Probes.single i c) ↔ x.allows s i c
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.plan_ext`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L59) · [Axioms](../axiomas.txt#L1850) · Parameters 5 · Proof parameters 3 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.plan_ext {x y : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal) (hy : y.Normal)
  (h : ∀ (q : Audit.Arbitrary.Probes.Query), x.accepts q ↔ y.accepts q) : x = y
```

**Direct references** [`Arbitrary.Refinement.Plan.one`](Refinement.md#auditarbitraryrefinementplanone) · [`Arbitrary.Refinement.Plan.permits`](Refinement.md#auditarbitraryrefinementplanpermits)

### `Audit.Arbitrary.Refinement.plan_eq_iff`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L71) · [Axioms](../axiomas.txt#L1851) · Parameters 4 · Proof parameters 1 · Transitive theorems 14

```lean
Audit.Arbitrary.Refinement.plan_eq_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal) :
  Audit.Arbitrary.Refinement.plan S = x ↔
    ∀ (q : Audit.Arbitrary.Probes.Query), Audit.Arbitrary.Probes.ask S q ↔ x.accepts q
```

**Direct references** [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_ext`](Refinement.md#auditarbitraryrefinementplan_ext) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec)

### `Audit.Arbitrary.Refinement.record_least`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L80) · [Axioms](../axiomas.txt#L1852) · Parameters 5 · Proof parameters 1 · Transitive theorems 8

```lean
Audit.Arbitrary.Refinement.record_least.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {s : Audit.Arbitrary.Scenario} (hs : (Audit.Arbitrary.Refinement.plan S).live s)
  (a : Audit.Arbitrary.Literal) :
  (Audit.Arbitrary.Refinement.plan S).record s id a ↔
    Audit.Arbitrary.least S s.table (Audit.Arbitrary.form S a)
```

**Direct references** [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff)

### `Audit.Arbitrary.Refinement.forced`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L98) · [Axioms](../axiomas.txt#L1853) · Parameters 10 · Proof parameters 4 · Transitive theorems 10

```lean
Audit.Arbitrary.Refinement.forced.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {t : Audit.Arbitrary.Scenario} {i : Audit.Modal.World} {c : Audit.Argument.Comparison} {d : L → Prop}
  (hd : Audit.Arbitrary.Closed S d) (ht : (Audit.Arbitrary.Refinement.plan S).live t)
  (hg : ∀ (a : Audit.Arbitrary.Literal), Audit.Arbitrary.baseline t.table a → d (Audit.Arbitrary.form S a))
  (miss : ¬d (Audit.Arbitrary.form S (Audit.Arbitrary.Literal.neg i c))) :
  (Audit.Arbitrary.Refinement.plan S).allows t i c
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.Refinement.record_least`](Refinement.md#auditarbitraryrefinementrecord_least) · [`Arbitrary.required_eq`](Arbitrary.md#auditarbitraryrequired_eq)

### `Audit.Arbitrary.Refinement.identity_maps`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L116) · [Axioms](../axiomas.txt#L1854) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.identity_maps.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Refinement.Maps S Audit.Arbitrary.onlyId
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.all_maps`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L120) · [Axioms](../axiomas.txt#L1855) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.all_maps.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Reindexes S) : Audit.Arbitrary.Refinement.Maps S Audit.Arbitrary.allMaps
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.change_record`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L122) · [Axioms](../axiomas.txt#L1856) · Parameters 8 · Proof parameters 3 · Transitive theorems 9

```lean
Audit.Arbitrary.Refinement.change_record.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {s : Audit.Arbitrary.Scenario} {σ : Audit.Argument.Comparison → Audit.Argument.Comparison}
  {D : Audit.Arbitrary.Renamings} (hm : Audit.Arbitrary.Refinement.Maps S D) (hσ : D σ)
  (hs : (Audit.Arbitrary.Refinement.plan S).live s) :
  Audit.Arbitrary.Realizes S ((Audit.Arbitrary.Refinement.plan S).record s σ)
```

**Direct references** [`Arbitrary.Refinement.record_least`](Refinement.md#auditarbitraryrefinementrecord_least) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff)

### `Audit.Arbitrary.Refinement.coherent`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L151) · [Axioms](../axiomas.txt#L1857) · Parameters 4 · Proof parameters 1 · Transitive theorems 12

```lean
Audit.Arbitrary.Refinement.coherent.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {D : Audit.Arbitrary.Renamings} (hm : Audit.Arbitrary.Refinement.Maps S D) :
  Audit.Arbitrary.Refinement.Coherent D (Audit.Arbitrary.Refinement.plan S)
```

**Direct references** [`Arbitrary.Refinement.change_record`](Refinement.md#auditarbitraryrefinementchange_record) · [`Arbitrary.Refinement.forced`](Refinement.md#auditarbitraryrefinementforced)

### `Audit.Arbitrary.Refinement.plain_plan`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L160) · [Axioms](../axiomas.txt#L1858) · Parameters 2 · Proof parameters 0 · Transitive theorems 15

```lean
Audit.Arbitrary.Refinement.plain_plan.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Refinement.Plain (Audit.Arbitrary.Refinement.plan S)
```

**Direct references** [`Arbitrary.Refinement.coherent`](Refinement.md#auditarbitraryrefinementcoherent) · [`Arbitrary.Refinement.identity_maps`](Refinement.md#auditarbitraryrefinementidentity_maps) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal)

### `Audit.Arbitrary.Refinement.atomic_plan`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L163) · [Axioms](../axiomas.txt#L1859) · Parameters 3 · Proof parameters 1 · Transitive theorems 17

```lean
Audit.Arbitrary.Refinement.atomic_plan.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Reindexes S) : Audit.Arbitrary.Refinement.Atomic (Audit.Arbitrary.Refinement.plan S)
```

**Direct references** [`Arbitrary.Refinement.all_maps`](Refinement.md#auditarbitraryrefinementall_maps) · [`Arbitrary.Refinement.coherent`](Refinement.md#auditarbitraryrefinementcoherent) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.endpoints_of_reindex`](Arbitrary.md#auditarbitraryendpoints_of_reindex)

### `Audit.Arbitrary.Refinement.cover_iff`

[Proof](../../Audit/Arbitrary/Refinement/PolicyMap.lean#L166) · [Axioms](../axiomas.txt#L1860) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.cover_iff {x : Audit.Arbitrary.Refinement.Plan} {s t : Audit.Arbitrary.Scenario}
  {σ : Audit.Argument.Comparison → Audit.Argument.Comparison} (hx : x.Normal) :
  Audit.Arbitrary.Covers t.table (x.record s σ) ↔
    (∀ (c : Audit.Argument.Comparison), t.ordinary c → s.ordinary (σ c)) ∧
      ∀ (c : Audit.Argument.Comparison), x.allows s Audit.Modal.World.ordinary (σ c) → t.ordinary c
```

No direct references to other indexed theorems.

## [Audit/Arbitrary/Refinement/Realizers.lean](../../Audit/Arbitrary/Refinement/Realizers.lean)

### `Audit.Arbitrary.Refinement.plain_shape`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L31) · [Axioms](../axiomas.txt#L1861) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.plain_shape {x : Audit.Arbitrary.Refinement.Plan}
  (h : Audit.Arbitrary.Refinement.Plain x) : Audit.Arbitrary.Refinement.Shape Audit.Arbitrary.onlyId x
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.atomic_shape`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L34) · [Axioms](../axiomas.txt#L1862) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.atomic_shape {x : Audit.Arbitrary.Refinement.Plan}
  (h : Audit.Arbitrary.Refinement.Atomic x) : Audit.Arbitrary.Refinement.Shape Audit.Arbitrary.allMaps x
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.plain_guard`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L37) · [Axioms](../axiomas.txt#L1863) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.plain_guard (x : Audit.Arbitrary.Refinement.Plan) (G H : Prop) :
  Audit.Arbitrary.Refinement.Guard Audit.Arbitrary.onlyId x G H
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.demanded`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L41) · [Axioms](../axiomas.txt#L1864) · Parameters 7 · Proof parameters 2 · Transitive theorems 14

```lean
Audit.Arbitrary.Refinement.demanded.{u} {D : Audit.Arbitrary.Renamings} {G H : Prop} {L : Type u}
  {S : Audit.Arbitrary.Language L} (hm : Audit.Arbitrary.Refinement.Maps S D)
  (hd : Audit.Arbitrary.Requests.Demands S G H) :
  Audit.Arbitrary.Refinement.Demanded D (Audit.Arbitrary.Refinement.plan S) G H
```

**Direct references** [`Arbitrary.Refinement.change_record`](Refinement.md#auditarbitraryrefinementchange_record) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Refinement.modal_rows`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L72) · [Axioms](../axiomas.txt#L1865) · Parameters 5 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.modal_rows (D : Audit.Arbitrary.Renamings) (x : Audit.Arbitrary.Refinement.Plan)
  (G H extra : Prop) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows D x G H extra)) ∧
    Audit.Modal.DistinguishesPossibility
      (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows D x G H extra))
```

**Direct references** [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

### `Audit.Arbitrary.Refinement.rows_substitution`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L80) · [Axioms](../axiomas.txt#L1866) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.rows_substitution (x : Audit.Arbitrary.Refinement.Plan) (G H extra : Prop) :
  Audit.Arbitrary.AtomSubstitution
    (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows Audit.Arbitrary.allMaps x G H extra))
```

**Direct references** [`Modal.eval_subst`](General.md#auditmodaleval_subst) · [`Modal.models_subst`](General.md#auditmodalmodels_subst)

### `Audit.Arbitrary.Refinement.rows_demand`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L107) · [Axioms](../axiomas.txt#L1867) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.rows_demand.{u} {D : Audit.Arbitrary.Renamings}
  {x : Audit.Arbitrary.Refinement.Plan} {G H extra : Prop}
  (hd : Audit.Arbitrary.Refinement.Demanded D x G H) :
  Audit.Arbitrary.Requests.Demands
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows D x G H extra)))
    G H
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.rows_outputs`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L126) · [Axioms](../axiomas.txt#L1868) · Parameters 6 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.rows_outputs.{u} {D : Audit.Arbitrary.Renamings}
  {x : Audit.Arbitrary.Refinement.Plan} {G H : Prop} (hi : D id)
  (hd : Audit.Arbitrary.Refinement.Demanded D x G H) :
  Audit.Arbitrary.Requests.Outputs
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows D x G H True)))
    G H
```

**Direct references** [`Arbitrary.Refinement.rows_demand`](Refinement.md#auditarbitraryrefinementrows_demand) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Arbitrary.Refinement.rows_live`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L144) · [Axioms](../axiomas.txt#L1869) · Parameters 8 · Proof parameters 2 · Transitive theorems 27

```lean
Audit.Arbitrary.Refinement.rows_live.{u} {D : Audit.Arbitrary.Renamings}
  {x : Audit.Arbitrary.Refinement.Plan} {G H extra : Prop} {t : Audit.Arbitrary.Scenario}
  (hx : Audit.Arbitrary.Refinement.Shape D x)
  (ha :
    Audit.Arbitrary.Admits
      (Audit.Arbitrary.instanceOf
        (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows D x G H extra)))
      t.table Audit.Arbitrary.permissive) :
  x.live t
```

**Direct references** [`Arbitrary.Outputs.separator_banned`](Arbitrary.md#auditarbitraryoutputsseparator_banned) · [`Arbitrary.Refinement.cover_iff`](Refinement.md#auditarbitraryrefinementcover_iff) · [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits)

### `Audit.Arbitrary.Refinement.rows_safe`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L179) · [Axioms](../axiomas.txt#L1870) · Parameters 15 · Proof parameters 6 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.rows_safe {D : Audit.Arbitrary.Renamings} {x : Audit.Arbitrary.Refinement.Plan}
  {G H extra : Prop} {t : Audit.Arbitrary.Scenario} {X : Audit.Arbitrary.Row}
  (hx : Audit.Arbitrary.Refinement.Shape D x) (he : extra → Audit.Arbitrary.Refinement.Guard D x G H)
  (ht : x.live t) (hX : Audit.Arbitrary.Refinement.rows D x G H extra X)
  (hg : Audit.Arbitrary.Covers t.table X) (i : Audit.Modal.World) (c : Audit.Argument.Comparison)
  (hn : ¬X (Audit.Arbitrary.Literal.neg i c)) : x.allows t i c
```

**Direct references** [`Arbitrary.scenario_ext`](Arbitrary.md#auditarbitraryscenario_ext)

### `Audit.Arbitrary.Refinement.rows_plan`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L201) · [Axioms](../axiomas.txt#L1871) · Parameters 8 · Proof parameters 3 · Transitive theorems 40

```lean
Audit.Arbitrary.Refinement.rows_plan.{u} {D : Audit.Arbitrary.Renamings}
  {x : Audit.Arbitrary.Refinement.Plan} {G H extra : Prop} (hi : D id)
  (hx : Audit.Arbitrary.Refinement.Shape D x) (he : extra → Audit.Arbitrary.Refinement.Guard D x G H) :
  Audit.Arbitrary.Refinement.plan
      (Audit.Arbitrary.instanceOf
        (Audit.Arbitrary.canonical (Audit.Arbitrary.Refinement.rows D x G H extra))) =
    x
```

**Direct references** [`Arbitrary.Refinement.cover_iff`](Refinement.md#auditarbitraryrefinementcover_iff) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.rows_live`](Refinement.md#auditarbitraryrefinementrows_live) · [`Arbitrary.Refinement.rows_safe`](Refinement.md#auditarbitraryrefinementrows_safe) · [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.Refinement.safe_of_regular`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L224) · [Axioms](../axiomas.txt#L1872) · Parameters 7 · Proof parameters 3 · Transitive theorems 11

```lean
Audit.Arbitrary.Refinement.safe_of_regular.{u} {G H : Prop} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Reindexes S) (hs : Audit.Arbitrary.Regular S)
  (ho : Audit.Arbitrary.Requests.Outputs S G H) :
  Audit.Arbitrary.Refinement.SafeUpper (Audit.Arbitrary.Refinement.plan S) G H
```

**Direct references** [`Arbitrary.Refinement.forced`](Refinement.md#auditarbitraryrefinementforced)

### `Audit.Arbitrary.Refinement.plain_exact`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L257) · [Axioms](../axiomas.txt#L1873) · Parameters 3 · Proof parameters 0 · Transitive theorems 62

```lean
Audit.Arbitrary.Refinement.plain_exact.{u} (x : Audit.Arbitrary.Refinement.Plan) (G H : Prop) :
  (∃ L S, Audit.Arbitrary.NonExplosive S ∧ Audit.Arbitrary.Refinement.Exact S x G H) ↔
    Audit.Arbitrary.Refinement.Plain x ∧ Audit.Arbitrary.Refinement.Demanded Audit.Arbitrary.onlyId x G H
```

**Direct references** [`Arbitrary.Refinement.demanded`](Refinement.md#auditarbitraryrefinementdemanded) · [`Arbitrary.Refinement.identity_maps`](Refinement.md#auditarbitraryrefinementidentity_maps) · [`Arbitrary.Refinement.modal_rows`](Refinement.md#auditarbitraryrefinementmodal_rows) · [`Arbitrary.Refinement.plain_guard`](Refinement.md#auditarbitraryrefinementplain_guard) · [`Arbitrary.Refinement.plain_plan`](Refinement.md#auditarbitraryrefinementplain_plan) · [`Arbitrary.Refinement.plain_shape`](Refinement.md#auditarbitraryrefinementplain_shape) · [`Arbitrary.Refinement.rows_outputs`](Refinement.md#auditarbitraryrefinementrows_outputs) · [`Arbitrary.Refinement.rows_plan`](Refinement.md#auditarbitraryrefinementrows_plan) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive)

### `Audit.Arbitrary.Refinement.atomic_regular_exact`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L267) · [Axioms](../axiomas.txt#L1874) · Parameters 3 · Proof parameters 0 · Transitive theorems 70

```lean
Audit.Arbitrary.Refinement.atomic_regular_exact.{u} (x : Audit.Arbitrary.Refinement.Plan) (G H : Prop) :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧
          Audit.Arbitrary.Regular S ∧ Audit.Arbitrary.Refinement.Exact S x G H) ↔
    Audit.Arbitrary.Refinement.Atomic x ∧
      Audit.Arbitrary.Refinement.Demanded Audit.Arbitrary.allMaps x G H ∧
        Audit.Arbitrary.Refinement.SafeUpper x G H
```

**Direct references** [`Arbitrary.Refinement.all_maps`](Refinement.md#auditarbitraryrefinementall_maps) · [`Arbitrary.Refinement.atomic_plan`](Refinement.md#auditarbitraryrefinementatomic_plan) · [`Arbitrary.Refinement.atomic_shape`](Refinement.md#auditarbitraryrefinementatomic_shape) · [`Arbitrary.Refinement.demanded`](Refinement.md#auditarbitraryrefinementdemanded) · [`Arbitrary.Refinement.modal_rows`](Refinement.md#auditarbitraryrefinementmodal_rows) · [`Arbitrary.Refinement.rows_outputs`](Refinement.md#auditarbitraryrefinementrows_outputs) · [`Arbitrary.Refinement.rows_plan`](Refinement.md#auditarbitraryrefinementrows_plan) · [`Arbitrary.Refinement.rows_substitution`](Refinement.md#auditarbitraryrefinementrows_substitution) · [`Arbitrary.Refinement.safe_of_regular`](Refinement.md#auditarbitraryrefinementsafe_of_regular) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands) · [`Arbitrary.canonical_regular`](Arbitrary.md#auditarbitrarycanonical_regular) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes)

### `Audit.Arbitrary.Refinement.quiet_plain`

[Proof](../../Audit/Arbitrary/Refinement/Realizers.lean#L280) · [Axioms](../axiomas.txt#L1875) · Parameters 2 · Proof parameters 1 · Transitive theorems 52

```lean
Audit.Arbitrary.Refinement.quiet_plain.{u} {x : Audit.Arbitrary.Refinement.Plan}
  (hx : Audit.Arbitrary.Refinement.Plain x) : Audit.Arbitrary.Probes.quietRegular x.accepts
```

**Direct references** [`Arbitrary.Refinement.modal_rows`](Refinement.md#auditarbitraryrefinementmodal_rows) · [`Arbitrary.Refinement.plain_guard`](Refinement.md#auditarbitraryrefinementplain_guard) · [`Arbitrary.Refinement.plain_shape`](Refinement.md#auditarbitraryrefinementplain_shape) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.Refinement.rows_outputs`](Refinement.md#auditarbitraryrefinementrows_outputs) · [`Arbitrary.Refinement.rows_plan`](Refinement.md#auditarbitraryrefinementrows_plan) · [`Arbitrary.canonical_regular`](Arbitrary.md#auditarbitrarycanonical_regular)

## [Audit/Arbitrary/Refinement/Regularity.lean](../../Audit/Arbitrary/Refinement/Regularity.lean)

### `Audit.Arbitrary.Refinement.restrict_letters`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L26) · [Axioms](../axiomas.txt#L1876) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.restrict_letters {R : Audit.Existence.Logic}
  (h : Audit.Arbitrary.AtomSubstitution R) (G H : Prop) :
  Audit.Arbitrary.AtomSubstitution (Audit.Arbitrary.Refinement.restrict R G H)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.restrict_nonexplosive`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L34) · [Axioms](../axiomas.txt#L1877) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.restrict_nonexplosive {R : Audit.Existence.Logic}
  (h : Audit.Modal.Paraconsistent R) (G H : Prop) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.Refinement.restrict R G H)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.restrict_closed`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L39) · [Axioms](../axiomas.txt#L1878) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.restrict_closed.{u} {R : Audit.Existence.Logic} {G H : Prop}
  (ht : Audit.Modal.Tarski R) (d : ULift Audit.Argument.Statement → Prop) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.restrict R G H)) d ↔
    Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d
```

**Direct references** [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.restrict_admits`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L57) · [Axioms](../axiomas.txt#L1879) · Parameters 6 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.restrict_admits.{u} {R : Audit.Existence.Logic} {G H : Prop}
  (ht : Audit.Modal.Tarski R) (T K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.restrict R G H)) T K ↔
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K
```

**Direct references** [`Arbitrary.Refinement.restrict_closed`](Refinement.md#auditarbitraryrefinementrestrict_closed)

### `Audit.Arbitrary.Refinement.restrict_plan`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L63) · [Axioms](../axiomas.txt#L1880) · Parameters 4 · Proof parameters 1 · Transitive theorems 18

```lean
Audit.Arbitrary.Refinement.restrict_plan.{u} {R : Audit.Existence.Logic} (ht : Audit.Modal.Tarski R)
  (G H : Prop) :
  Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.restrict R G H)) =
    Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.Refinement.restrict_admits`](Refinement.md#auditarbitraryrefinementrestrict_admits)

### `Audit.Arbitrary.Refinement.restrict_outputs`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L68) · [Axioms](../axiomas.txt#L1881) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.restrict_outputs.{u} {R : Audit.Existence.Logic} {G H : Prop}
  (hd : Audit.Arbitrary.Requests.Demands (Audit.Arbitrary.instanceOf R) G H) :
  Audit.Arbitrary.Requests.Outputs (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.restrict R G H))
    G H
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.atomic_exact`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L73) · [Axioms](../axiomas.txt#L1882) · Parameters 3 · Proof parameters 0 · Transitive theorems 73

```lean
Audit.Arbitrary.Refinement.atomic_exact.{u} (x : Audit.Arbitrary.Refinement.Plan) (G H : Prop) :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧ Audit.Arbitrary.Refinement.Exact S x G H) ↔
    Audit.Arbitrary.Refinement.Atomic x ∧ Audit.Arbitrary.Refinement.Demanded Audit.Arbitrary.allMaps x G H
```

**Direct references** [`Arbitrary.Refinement.all_maps`](Refinement.md#auditarbitraryrefinementall_maps) · [`Arbitrary.Refinement.atomic_plan`](Refinement.md#auditarbitraryrefinementatomic_plan) · [`Arbitrary.Refinement.atomic_shape`](Refinement.md#auditarbitraryrefinementatomic_shape) · [`Arbitrary.Refinement.demanded`](Refinement.md#auditarbitraryrefinementdemanded) · [`Arbitrary.Refinement.modal_rows`](Refinement.md#auditarbitraryrefinementmodal_rows) · [`Arbitrary.Refinement.restrict_letters`](Refinement.md#auditarbitraryrefinementrestrict_letters) · [`Arbitrary.Refinement.restrict_nonexplosive`](Refinement.md#auditarbitraryrefinementrestrict_nonexplosive) · [`Arbitrary.Refinement.restrict_outputs`](Refinement.md#auditarbitraryrefinementrestrict_outputs) · [`Arbitrary.Refinement.restrict_plan`](Refinement.md#auditarbitraryrefinementrestrict_plan) · [`Arbitrary.Refinement.rows_demand`](Refinement.md#auditarbitraryrefinementrows_demand) · [`Arbitrary.Refinement.rows_plan`](Refinement.md#auditarbitraryrefinementrows_plan) · [`Arbitrary.Refinement.rows_substitution`](Refinement.md#auditarbitraryrefinementrows_substitution) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Refinement.answers_iff`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L88) · [Axioms](../axiomas.txt#L1883) · Parameters 1 · Proof parameters 0 · Transitive theorems 61

```lean
Audit.Arbitrary.Refinement.answers_iff.{u} (a : Audit.Arbitrary.Probes.Answer) :
  Audit.Arbitrary.Probes.arbitrary a ↔ ∃ x, Audit.Arbitrary.Refinement.Plain x ∧ a = x.accepts
```

**Direct references** [`Arbitrary.Probes.quiet_arbitrary`](Refinement.md#auditarbitraryprobesquiet_arbitrary) · [`Arbitrary.Refinement.plain_plan`](Refinement.md#auditarbitraryrefinementplain_plan) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.Refinement.quiet_plain`](Refinement.md#auditarbitraryrefinementquiet_plain)

### `Audit.Arbitrary.Refinement.quiet_iff`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L96) · [Axioms](../axiomas.txt#L1884) · Parameters 1 · Proof parameters 0 · Transitive theorems 62

```lean
Audit.Arbitrary.Refinement.quiet_iff.{u} (a : Audit.Arbitrary.Probes.Answer) :
  Audit.Arbitrary.Probes.quietRegular a ↔ Audit.Arbitrary.Probes.arbitrary a
```

**Direct references** [`Arbitrary.Probes.quiet_arbitrary`](Refinement.md#auditarbitraryprobesquiet_arbitrary) · [`Arbitrary.Refinement.answers_iff`](Refinement.md#auditarbitraryrefinementanswers_iff) · [`Arbitrary.Refinement.quiet_plain`](Refinement.md#auditarbitraryrefinementquiet_plain)

### `Audit.Arbitrary.Refinement.upperOnly_atomic`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L108) · [Axioms](../axiomas.txt#L1885) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.upperOnly_atomic :
  Audit.Arbitrary.Refinement.Atomic Audit.Arbitrary.Refinement.upperOnly
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.regularity_gap`

[Proof](../../Audit/Arbitrary/Refinement/Regularity.lean#L114) · [Axioms](../axiomas.txt#L1886) · Parameters 0 · Proof parameters 0 · Transitive theorems 80

```lean
Audit.Arbitrary.Refinement.regularity_gap.{u} :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧
          Audit.Arbitrary.Refinement.Exact S Audit.Arbitrary.Refinement.upperOnly True False) ∧
    ¬∃ L S,
        Audit.Arbitrary.NonExplosive S ∧
          Audit.Arbitrary.Reindexes S ∧
            Audit.Arbitrary.Regular S ∧
              Audit.Arbitrary.Refinement.Exact S Audit.Arbitrary.Refinement.upperOnly True False
```

**Direct references** [`Arbitrary.Refinement.atomic_exact`](Refinement.md#auditarbitraryrefinementatomic_exact) · [`Arbitrary.Refinement.atomic_regular_exact`](Refinement.md#auditarbitraryrefinementatomic_regular_exact) · [`Arbitrary.Refinement.upperOnly_atomic`](Refinement.md#auditarbitraryrefinementupperonly_atomic)

## [Audit/Arbitrary/Refinement/Codes.lean](../../Audit/Arbitrary/Refinement/Codes.lean)

### `Audit.Arbitrary.Refinement.Code.normal`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L50) · [Axioms](../axiomas.txt#L1887) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Code.normal (b : Audit.Arbitrary.Refinement.Code) : b.decode.Normal
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.truthBit_spec`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L67) · [Axioms](../axiomas.txt#L1888) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.truthBit_spec (p : Prop) : Audit.Arbitrary.Refinement.truthBit p = Bool.true ↔ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.truthBit_bool`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L71) · [Axioms](../axiomas.txt#L1889) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.truthBit_bool (b : Bool) :
  Audit.Arbitrary.Refinement.truthBit (b = Bool.true) = b
```

**Direct references** [`Arbitrary.Refinement.truthBit_spec`](Refinement.md#auditarbitraryrefinementtruthbit_spec)

### `Audit.Arbitrary.Refinement.encode_decode`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L83) · [Axioms](../axiomas.txt#L1890) · Parameters 1 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.encode_decode (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.encode b.decode = b
```

**Direct references** [`Arbitrary.Refinement.truthBit_bool`](Refinement.md#auditarbitraryrefinementtruthbit_bool)

### `Audit.Arbitrary.Refinement.decode_encode`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L92) · [Axioms](../axiomas.txt#L1891) · Parameters 2 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.decode_encode {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal) :
  (Audit.Arbitrary.Refinement.encode x).decode = x
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal)

### `Audit.Arbitrary.Refinement.code_ext`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L109) · [Axioms](../axiomas.txt#L1892) · Parameters 3 · Proof parameters 1 · Transitive theorems 7

```lean
Audit.Arbitrary.Refinement.code_ext {a b : Audit.Arbitrary.Refinement.Code}
  (h : ∀ (q : Audit.Arbitrary.Probes.Query), a.decode.accepts q ↔ b.decode.accepts q) : a = b
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.encode_decode`](Refinement.md#auditarbitraryrefinementencode_decode) · [`Arbitrary.Refinement.plan_ext`](Refinement.md#auditarbitraryrefinementplan_ext)

### `Audit.Arbitrary.Refinement.encodable`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L114) · [Axioms](../axiomas.txt#L1893) · Parameters 2 · Proof parameters 0 · Transitive theorems 20

```lean
Audit.Arbitrary.Refinement.encodable.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  ∃ b,
    Audit.Arbitrary.Probes.ask S = b.decode.accepts ∧
      ∀ (c : Audit.Arbitrary.Refinement.Code), Audit.Arbitrary.Probes.ask S = c.decode.accepts → c = b
```

**Direct references** [`Arbitrary.Refinement.code_ext`](Refinement.md#auditarbitraryrefinementcode_ext) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec)

### `Audit.Arbitrary.Refinement.mem_options₂`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L137) · [Axioms](../axiomas.txt#L1894) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.mem_options₂ (z : Option Audit.Arbitrary.Refinement.Two) :
  z ∈ Audit.Arbitrary.Refinement.options₂
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.mem_options₃`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L142) · [Axioms](../axiomas.txt#L1895) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.mem_options₃ (z : Option Audit.Arbitrary.Refinement.Three) :
  z ∈ Audit.Arbitrary.Refinement.options₃
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.mem_options₄`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L147) · [Axioms](../axiomas.txt#L1896) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.mem_options₄ (z : Option Audit.Arbitrary.Refinement.Four) :
  z ∈ Audit.Arbitrary.Refinement.options₄
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.complete`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L152) · [Axioms](../axiomas.txt#L1897) · Parameters 1 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.complete (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.codes
```

**Direct references** [`Arbitrary.Refinement.mem_options₂`](Refinement.md#auditarbitraryrefinementmem_options₂) · [`Arbitrary.Refinement.mem_options₃`](Refinement.md#auditarbitraryrefinementmem_options₃) · [`Arbitrary.Refinement.mem_options₄`](Refinement.md#auditarbitraryrefinementmem_options₄)

### `Audit.Arbitrary.Refinement.code_nodup`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L157) · [Axioms](../axiomas.txt#L1898) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.code_nodup : Audit.Arbitrary.Refinement.codes.Nodup
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.code_count`

[Proof](../../Audit/Arbitrary/Refinement/Codes.lean#L183) · [Axioms](../axiomas.txt#L1899) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.code_count : Audit.Arbitrary.Refinement.codes.length = 765
```

No direct references to other indexed theorems.

## [Audit/Arbitrary/Refinement/Filters.lean](../../Audit/Arbitrary/Refinement/Filters.lean)

### `Audit.Arbitrary.Refinement.imp_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L17) · [Axioms](../axiomas.txt#L1900) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.imp_spec (x y : Bool) :
  Audit.Arbitrary.Refinement.imp x y = Bool.true ↔ x = Bool.true → y = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.scenarios`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L27) · [Axioms](../axiomas.txt#L1901) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.scenarios (f : Audit.Arbitrary.Scenario → Bool) :
  Audit.Arbitrary.Refinement.everyScenario f = Bool.true ↔ ∀ (s : Audit.Arbitrary.Scenario), f s = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.letters`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L32) · [Axioms](../axiomas.txt#L1902) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.letters (f : Audit.Argument.Comparison → Bool) :
  Audit.Arbitrary.Refinement.everyLetter f = Bool.true ↔ ∀ (c : Audit.Argument.Comparison), f c = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.names`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L36) · [Axioms](../axiomas.txt#L1903) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.names (f : Audit.Modal.World → Bool) :
  Audit.Arbitrary.Refinement.everyName f = Bool.true ↔ ∀ (i : Audit.Modal.World), f i = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.maps`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L51) · [Axioms](../axiomas.txt#L1904) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.maps (all : Bool)
  (f : (Audit.Argument.Comparison → Audit.Argument.Comparison) → Bool) :
  Audit.Arbitrary.Refinement.everyMap all f = Bool.true ↔
    ∀ (σ : Audit.Argument.Comparison → Audit.Argument.Comparison),
      Audit.Arbitrary.Refinement.allowedMaps all σ → f σ = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.entry_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L68) · [Axioms](../axiomas.txt#L1905) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.entry_spec (s : Audit.Arbitrary.Scenario) (c : Audit.Argument.Comparison) :
  Audit.Arbitrary.Refinement.entry s c = Bool.true ↔ s.ordinary c
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.coverage_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L78) · [Axioms](../axiomas.txt#L1906) · Parameters 4 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.coverage_spec (b : Audit.Arbitrary.Refinement.Code)
  (s t : Audit.Arbitrary.Scenario) (σ : Audit.Argument.Comparison → Audit.Argument.Comparison) :
  Audit.Arbitrary.Refinement.coverage b s t σ = Bool.true ↔
    Audit.Arbitrary.Covers t.table (b.decode.record s σ)
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.cover_iff`](Refinement.md#auditarbitraryrefinementcover_iff)

### `Audit.Arbitrary.Refinement.coherent_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L89) · [Axioms](../axiomas.txt#L1907) · Parameters 2 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Refinement.coherent_spec (all : Bool) (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.coherentCheck all b = Bool.true ↔
    Audit.Arbitrary.Refinement.Coherent (Audit.Arbitrary.Refinement.allowedMaps all) b.decode
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.plain_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L100) · [Axioms](../axiomas.txt#L1908) · Parameters 1 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.Refinement.plain_spec (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.plainCheck b = Bool.true ↔ Audit.Arbitrary.Refinement.Plain b.decode
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.coherent_spec`](Refinement.md#auditarbitraryrefinementcoherent_spec)

### `Audit.Arbitrary.Refinement.atomic_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L104) · [Axioms](../axiomas.txt#L1909) · Parameters 1 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.Refinement.atomic_spec (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.atomicCheck b = Bool.true ↔ Audit.Arbitrary.Refinement.Atomic b.decode
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.coherent_spec`](Refinement.md#auditarbitraryrefinementcoherent_spec) · [`Arbitrary.Refinement.imp_spec`](Refinement.md#auditarbitraryrefinementimp_spec)

### `Audit.Arbitrary.Refinement.demand_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L114) · [Axioms](../axiomas.txt#L1910) · Parameters 4 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.demand_spec (all : Bool) (b : Audit.Arbitrary.Refinement.Code) (g h : Bool) :
  Audit.Arbitrary.Refinement.demandCheck all b g h = Bool.true ↔
    Audit.Arbitrary.Refinement.Demanded (Audit.Arbitrary.Refinement.allowedMaps all) b.decode
      (g = Bool.true) (h = Bool.true)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.guard_spec`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L122) · [Axioms](../axiomas.txt#L1911) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.guard_spec (b : Audit.Arbitrary.Refinement.Code) (g h : Bool) :
  Audit.Arbitrary.Refinement.guardCheck b g h = Bool.true ↔
    Audit.Arbitrary.Refinement.SafeUpper b.decode (g = Bool.true) (h = Bool.true)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.in_plain`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L129) · [Axioms](../axiomas.txt#L1912) · Parameters 1 · Proof parameters 0 · Transitive theorems 15

```lean
Audit.Arbitrary.Refinement.in_plain (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.plainCodes ↔ Audit.Arbitrary.Refinement.Plain b.decode
```

**Direct references** [`Arbitrary.Refinement.complete`](Refinement.md#auditarbitraryrefinementcomplete) · [`Arbitrary.Refinement.plain_spec`](Refinement.md#auditarbitraryrefinementplain_spec)

### `Audit.Arbitrary.Refinement.in_atomic`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L132) · [Axioms](../axiomas.txt#L1913) · Parameters 1 · Proof parameters 0 · Transitive theorems 15

```lean
Audit.Arbitrary.Refinement.in_atomic (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.atomicCodes ↔ Audit.Arbitrary.Refinement.Atomic b.decode
```

**Direct references** [`Arbitrary.Refinement.atomic_spec`](Refinement.md#auditarbitraryrefinementatomic_spec) · [`Arbitrary.Refinement.complete`](Refinement.md#auditarbitraryrefinementcomplete)

### `Audit.Arbitrary.Refinement.plain_answers`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L135) · [Axioms](../axiomas.txt#L1914) · Parameters 1 · Proof parameters 0 · Transitive theorems 77

```lean
Audit.Arbitrary.Refinement.plain_answers.{u} (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.plainCodes ↔ Audit.Arbitrary.Probes.arbitrary b.decode.accepts
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.answers_iff`](Refinement.md#auditarbitraryrefinementanswers_iff) · [`Arbitrary.Refinement.in_plain`](Refinement.md#auditarbitraryrefinementin_plain) · [`Arbitrary.Refinement.plan_ext`](Refinement.md#auditarbitraryrefinementplan_ext)

### `Audit.Arbitrary.Refinement.plain_complete`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L143) · [Axioms](../axiomas.txt#L1915) · Parameters 1 · Proof parameters 0 · Transitive theorems 84

```lean
Audit.Arbitrary.Refinement.plain_complete.{u} (a : Audit.Arbitrary.Probes.Answer) :
  Audit.Arbitrary.Probes.arbitrary a ↔ ∃ b, b ∈ Audit.Arbitrary.Refinement.plainCodes ∧ a = b.decode.accepts
```

**Direct references** [`Arbitrary.Refinement.encodable`](Refinement.md#auditarbitraryrefinementencodable) · [`Arbitrary.Refinement.plain_answers`](Refinement.md#auditarbitraryrefinementplain_answers)

### `Audit.Arbitrary.Refinement.plain_joint`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L156) · [Axioms](../axiomas.txt#L1916) · Parameters 3 · Proof parameters 0 · Transitive theorems 79

```lean
Audit.Arbitrary.Refinement.plain_joint.{u} (g h : Bool) (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.plainJoint g h ↔
    ∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Refinement.Exact S b.decode (g = Bool.true) (h = Bool.true)
```

**Direct references** [`Arbitrary.Refinement.demand_spec`](Refinement.md#auditarbitraryrefinementdemand_spec) · [`Arbitrary.Refinement.in_plain`](Refinement.md#auditarbitraryrefinementin_plain) · [`Arbitrary.Refinement.plain_exact`](Refinement.md#auditarbitraryrefinementplain_exact)

### `Audit.Arbitrary.Refinement.atomic_joint`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L162) · [Axioms](../axiomas.txt#L1917) · Parameters 3 · Proof parameters 0 · Transitive theorems 90

```lean
Audit.Arbitrary.Refinement.atomic_joint.{u} (g h : Bool) (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.atomicJoint g h ↔
    ∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧
          Audit.Arbitrary.Refinement.Exact S b.decode (g = Bool.true) (h = Bool.true)
```

**Direct references** [`Arbitrary.Refinement.atomic_exact`](Refinement.md#auditarbitraryrefinementatomic_exact) · [`Arbitrary.Refinement.demand_spec`](Refinement.md#auditarbitraryrefinementdemand_spec) · [`Arbitrary.Refinement.in_atomic`](Refinement.md#auditarbitraryrefinementin_atomic)

### `Audit.Arbitrary.Refinement.regular_joint`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L168) · [Axioms](../axiomas.txt#L1918) · Parameters 3 · Proof parameters 0 · Transitive theorems 88

```lean
Audit.Arbitrary.Refinement.regular_joint.{u} (g h : Bool) (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.regularJoint g h ↔
    ∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧
          Audit.Arbitrary.Regular S ∧
            Audit.Arbitrary.Refinement.Exact S b.decode (g = Bool.true) (h = Bool.true)
```

**Direct references** [`Arbitrary.Refinement.atomic_regular_exact`](Refinement.md#auditarbitraryrefinementatomic_regular_exact) · [`Arbitrary.Refinement.demand_spec`](Refinement.md#auditarbitraryrefinementdemand_spec) · [`Arbitrary.Refinement.guard_spec`](Refinement.md#auditarbitraryrefinementguard_spec) · [`Arbitrary.Refinement.in_atomic`](Refinement.md#auditarbitraryrefinementin_atomic)

### `Audit.Arbitrary.Refinement.unique_codes`

[Proof](../../Audit/Arbitrary/Refinement/Filters.lean#L175) · [Axioms](../axiomas.txt#L1919) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.unique_codes (g h : Bool) :
  Audit.Arbitrary.Refinement.plainCodes.Nodup ∧
    Audit.Arbitrary.Refinement.atomicCodes.Nodup ∧
      (Audit.Arbitrary.Refinement.plainJoint g h).Nodup ∧
        (Audit.Arbitrary.Refinement.atomicJoint g h).Nodup ∧
          (Audit.Arbitrary.Refinement.regularJoint g h).Nodup
```

**Direct references** [`Arbitrary.Refinement.code_nodup`](Refinement.md#auditarbitraryrefinementcode_nodup)

## [Audit/Arbitrary/Refinement/Counts.lean](../../Audit/Arbitrary/Refinement/Counts.lean)

### `Audit.Arbitrary.Refinement.policy_counts`

[Proof](../../Audit/Arbitrary/Refinement/Counts.lean#L14) · [Axioms](../axiomas.txt#L1920) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.policy_counts :
  Audit.Arbitrary.Refinement.plainCodes.length = 479 ∧ Audit.Arbitrary.Refinement.atomicCodes.length = 34
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.policy_by_output`

[Proof](../../Audit/Arbitrary/Refinement/Counts.lean#L17) · [Axioms](../axiomas.txt#L1921) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.policy_by_output :
  Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.plainJoint = [479, 17, 128, 9] ∧
    Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.atomicJoint = [34, 5, 12, 3] ∧
      Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.regularJoint = [34, 3, 12, 3]
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.joint_counts`

[Proof](../../Audit/Arbitrary/Refinement/Counts.lean#L22) · [Axioms](../axiomas.txt#L1922) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.joint_counts :
  (Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.plainJoint).sum = 633 ∧
    (Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.atomicJoint).sum = 54 ∧
      (Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.regularJoint).sum = 52
```

**Direct references** [`Arbitrary.Refinement.policy_by_output`](Refinement.md#auditarbitraryrefinementpolicy_by_output)

## [Audit/Arbitrary/Refinement/Questions.lean](../../Audit/Arbitrary/Refinement/Questions.lean)

### `Audit.Arbitrary.Refinement.answer_spec`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L25) · [Axioms](../axiomas.txt#L1923) · Parameters 2 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.answer_spec (q : Audit.Arbitrary.Refinement.Question)
  (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.answer q b = Bool.true ↔
    b.decode.accepts (Audit.Arbitrary.Refinement.asQuery q)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.pack_entry`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L50) · [Axioms](../axiomas.txt#L1924) · Parameters 4 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.pack_entry (q : Audit.Arbitrary.Probes.Query) (i : Audit.Modal.World)
  (c : Audit.Argument.Comparison) (ht : q.fst.table i c) :
  (Audit.Arbitrary.Refinement.asQuery (Audit.Arbitrary.Refinement.pack q)).snd i c ↔ q.snd i c
```

**Direct references** [`Arbitrary.Refinement.truthBit_spec`](Refinement.md#auditarbitraryrefinementtruthbit_spec)

### `Audit.Arbitrary.Refinement.pack_spec`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L56) · [Axioms](../axiomas.txt#L1925) · Parameters 2 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.pack_spec (q : Audit.Arbitrary.Probes.Query)
  (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.answer (Audit.Arbitrary.Refinement.pack q) b = Bool.true ↔ b.decode.accepts q
```

**Direct references** [`Arbitrary.Refinement.answer_spec`](Refinement.md#auditarbitraryrefinementanswer_spec) · [`Arbitrary.Refinement.pack_entry`](Refinement.md#auditarbitraryrefinementpack_entry)

### `Audit.Arbitrary.Refinement.mem_masks`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L64) · [Axioms](../axiomas.txt#L1926) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.mem_masks (m : Audit.Arbitrary.Refinement.Four) :
  m ∈ Audit.Arbitrary.Refinement.masks
```

**Direct references** [`Arbitrary.Refinement.mem_options₄`](Refinement.md#auditarbitraryrefinementmem_options₄)

### `Audit.Arbitrary.Refinement.mem_questions`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L70) · [Axioms](../axiomas.txt#L1927) · Parameters 1 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.mem_questions (q : Audit.Arbitrary.Refinement.Question) :
  q ∈ Audit.Arbitrary.Refinement.questions
```

**Direct references** [`Arbitrary.Refinement.mem_masks`](Refinement.md#auditarbitraryrefinementmem_masks)

### `Audit.Arbitrary.Refinement.sizes`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L77) · [Axioms](../axiomas.txt#L1928) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.sizes (q : Audit.Arbitrary.Refinement.Question)
  (xs : List Audit.Arbitrary.Refinement.Code) :
  (Audit.Arbitrary.Refinement.yes q xs).length + (Audit.Arbitrary.Refinement.no q xs).length = xs.length
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Identifies.restrict`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L93) · [Axioms](../axiomas.txt#L1929) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Identifies.restrict {n : Nat} {C D : Audit.Arbitrary.Probes.Answer → Prop}
  (h : Audit.Arbitrary.Refinement.Identifies n C) (sub : ∀ (a : Audit.Arbitrary.Probes.Answer), D a → C a) :
  Audit.Arbitrary.Refinement.Identifies n D
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.within_yes`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L103) · [Axioms](../axiomas.txt#L1930) · Parameters 4 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Refinement.within_yes {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} (h : Audit.Arbitrary.Refinement.Within xs C)
  (q : Audit.Arbitrary.Probes.Query) :
  Audit.Arbitrary.Refinement.Within (Audit.Arbitrary.Refinement.yes (Audit.Arbitrary.Refinement.pack q) xs)
    fun a => C a ∧ a q
```

**Direct references** [`Arbitrary.Refinement.pack_spec`](Refinement.md#auditarbitraryrefinementpack_spec)

### `Audit.Arbitrary.Refinement.within_no`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L109) · [Axioms](../axiomas.txt#L1931) · Parameters 4 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Refinement.within_no {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} (h : Audit.Arbitrary.Refinement.Within xs C)
  (q : Audit.Arbitrary.Probes.Query) :
  Audit.Arbitrary.Refinement.Within (Audit.Arbitrary.Refinement.no (Audit.Arbitrary.Refinement.pack q) xs)
    fun a => C a ∧ ¬a q
```

**Direct references** [`Arbitrary.Refinement.pack_spec`](Refinement.md#auditarbitraryrefinementpack_spec)

### `Audit.Arbitrary.Refinement.leaf_bound`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L115) · [Axioms](../axiomas.txt#L1932) · Parameters 5 · Proof parameters 3 · Transitive theorems 8

```lean
Audit.Arbitrary.Refinement.leaf_bound {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop}
  (unique : ∀ (a b : Audit.Arbitrary.Probes.Answer), C a → C b → a = b) (hd : xs.Nodup)
  (hw : Audit.Arbitrary.Refinement.Within xs C) : xs.length ≤ 1
```

**Direct references** [`Arbitrary.Refinement.code_ext`](Refinement.md#auditarbitraryrefinementcode_ext)

### `Audit.Arbitrary.Refinement.capacity`

[Proof](../../Audit/Arbitrary/Refinement/Questions.lean#L126) · [Axioms](../axiomas.txt#L1933) · Parameters 6 · Proof parameters 3 · Transitive theorems 17

```lean
Audit.Arbitrary.Refinement.capacity {n : Nat} {C : Audit.Arbitrary.Probes.Answer → Prop}
  (h : Audit.Arbitrary.Refinement.Identifies n C) (xs : List Audit.Arbitrary.Refinement.Code)
  (hd : xs.Nodup) (hw : Audit.Arbitrary.Refinement.Within xs C) : xs.length ≤ 2 ^ n
```

**Direct references** [`Arbitrary.Refinement.leaf_bound`](Refinement.md#auditarbitraryrefinementleaf_bound) · [`Arbitrary.Refinement.sizes`](Refinement.md#auditarbitraryrefinementsizes) · [`Arbitrary.Refinement.within_no`](Refinement.md#auditarbitraryrefinementwithin_no) · [`Arbitrary.Refinement.within_yes`](Refinement.md#auditarbitraryrefinementwithin_yes)

## [Audit/Arbitrary/Refinement/Lower.lean](../../Audit/Arbitrary/Refinement/Lower.lean)

### `Audit.Arbitrary.Refinement.obstructed_spec`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L21) · [Axioms](../axiomas.txt#L1934) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.obstructed_spec {xs : List Audit.Arbitrary.Refinement.Code} {limit : Nat} :
  Audit.Arbitrary.Refinement.obstructed xs limit = Bool.true ↔
    ∀ (q : Audit.Arbitrary.Refinement.Question),
      limit < (Audit.Arbitrary.Refinement.yes q xs).length ∨
        limit < (Audit.Arbitrary.Refinement.no q xs).length
```

**Direct references** [`Arbitrary.Refinement.sizes`](Refinement.md#auditarbitraryrefinementsizes)

### `Audit.Arbitrary.Refinement.first_split`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L27) · [Axioms](../axiomas.txt#L1935) · Parameters 7 · Proof parameters 4 · Transitive theorems 22

```lean
Audit.Arbitrary.Refinement.first_split {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} {n : Nat} (hd : xs.Nodup)
  (hw : Audit.Arbitrary.Refinement.Within xs C) (many : 1 < xs.length)
  (h : Audit.Arbitrary.Refinement.obstructed xs (2 ^ n) = Bool.true) :
  ¬Audit.Arbitrary.Refinement.Identifies (n + 1) C
```

**Direct references** [`Arbitrary.Refinement.capacity`](Refinement.md#auditarbitraryrefinementcapacity) · [`Arbitrary.Refinement.leaf_bound`](Refinement.md#auditarbitraryrefinementleaf_bound) · [`Arbitrary.Refinement.obstructed_spec`](Refinement.md#auditarbitraryrefinementobstructed_spec) · [`Arbitrary.Refinement.within_no`](Refinement.md#auditarbitraryrefinementwithin_no) · [`Arbitrary.Refinement.within_yes`](Refinement.md#auditarbitraryrefinementwithin_yes)

### `Audit.Arbitrary.Refinement.Identifies.pad`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L38) · [Axioms](../axiomas.txt#L1936) · Parameters 5 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.Identifies.pad {C : Audit.Arbitrary.Probes.Answer → Prop} {n m : Nat}
  (h : Audit.Arbitrary.Refinement.Identifies n C) (k : n ≤ m) : Audit.Arbitrary.Refinement.Identifies m C
```

**Direct references** [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict)

### `Audit.Arbitrary.Refinement.sharp_first`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L48) · [Axioms](../axiomas.txt#L1937) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.sharp_first :
  Audit.Arbitrary.Refinement.obstructed Audit.Arbitrary.Refinement.plainCodes 258 = Bool.true ∧
    (Audit.Arbitrary.Refinement.yes
          (Audit.Arbitrary.Scenario.npOnly, Bool.false, Bool.false, Bool.true, Bool.false)
          Audit.Arbitrary.Refinement.plainCodes).length =
      259
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.unbalanced`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L51) · [Axioms](../axiomas.txt#L1938) · Parameters 0 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.Refinement.unbalanced :
  Audit.Arbitrary.Refinement.obstructed Audit.Arbitrary.Refinement.plainCodes 256 = Bool.true
```

**Direct references** [`Arbitrary.Refinement.obstructed_spec`](Refinement.md#auditarbitraryrefinementobstructed_spec) · [`Arbitrary.Refinement.sharp_first`](Refinement.md#auditarbitraryrefinementsharp_first)

### `Audit.Arbitrary.Refinement.nine_impossible`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L57) · [Axioms](../axiomas.txt#L1939) · Parameters 0 · Proof parameters 0 · Transitive theorems 100

```lean
Audit.Arbitrary.Refinement.nine_impossible.{u} :
  ¬Audit.Arbitrary.Refinement.Identifies 9 Audit.Arbitrary.Probes.quietRegular
```

**Direct references** [`Arbitrary.Refinement.first_split`](Refinement.md#auditarbitraryrefinementfirst_split) · [`Arbitrary.Refinement.plain_answers`](Refinement.md#auditarbitraryrefinementplain_answers) · [`Arbitrary.Refinement.policy_counts`](Refinement.md#auditarbitraryrefinementpolicy_counts) · [`Arbitrary.Refinement.quiet_iff`](Refinement.md#auditarbitraryrefinementquiet_iff) · [`Arbitrary.Refinement.unbalanced`](Refinement.md#auditarbitraryrefinementunbalanced) · [`Arbitrary.Refinement.unique_codes`](Refinement.md#auditarbitraryrefinementunique_codes)

### `Audit.Arbitrary.Refinement.adaptive_lower`

[Proof](../../Audit/Arbitrary/Refinement/Lower.lean#L63) · [Axioms](../axiomas.txt#L1940) · Parameters 2 · Proof parameters 1 · Transitive theorems 103

```lean
Audit.Arbitrary.Refinement.adaptive_lower.{u} {n : Nat}
  (h : Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Probes.quietRegular) : 10 ≤ n
```

**Direct references** [`Arbitrary.Refinement.Identifies.pad`](Refinement.md#auditarbitraryrefinementidentifiespad) · [`Arbitrary.Refinement.nine_impossible`](Refinement.md#auditarbitraryrefinementnine_impossible)

## [Audit/Arbitrary/Refinement/Search.lean](../../Audit/Arbitrary/Refinement/Search.lean)

### `Audit.Arbitrary.Refinement.singleton_tree`

[Proof](../../Audit/Arbitrary/Refinement/Search.lean#L48) · [Axioms](../axiomas.txt#L1941) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.singleton_tree (n : Nat) {xs : List Audit.Arbitrary.Refinement.Code}
  (h : xs.length ≤ 1) : Audit.Arbitrary.Refinement.Identifies n (Audit.Arbitrary.Refinement.ResponseIn xs)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.succeeds_sound`

[Proof](../../Audit/Arbitrary/Refinement/Search.lean#L57) · [Axioms](../axiomas.txt#L1942) · Parameters 4 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.succeeds_sound (pool : List Audit.Arbitrary.Refinement.Question) (n : Nat)
  (xs : List Audit.Arbitrary.Refinement.Code)
  (h : Audit.Arbitrary.Refinement.succeeds pool n xs = Bool.true) :
  Audit.Arbitrary.Refinement.Identifies n (Audit.Arbitrary.Refinement.ResponseIn xs)
```

**Direct references** [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict) · [`Arbitrary.Refinement.answer_spec`](Refinement.md#auditarbitraryrefinementanswer_spec) · [`Arbitrary.Refinement.singleton_tree`](Refinement.md#auditarbitraryrefinementsingleton_tree)

### `Audit.Arbitrary.Refinement.first_choice`

[Proof](../../Audit/Arbitrary/Refinement/Search.lean#L78) · [Axioms](../axiomas.txt#L1943) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.first_choice :
  Audit.Arbitrary.Refinement.choose Audit.Arbitrary.Refinement.basic Audit.Arbitrary.Refinement.plainCodes =
    (Audit.Arbitrary.Scenario.npOnly, Audit.Arbitrary.Refinement.firstOrdinary)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.greedy_ten`

[Proof](../../Audit/Arbitrary/Refinement/Search.lean#L83) · [Axioms](../axiomas.txt#L1944) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.greedy_ten :
  Audit.Arbitrary.Refinement.succeeds Audit.Arbitrary.Refinement.basic 10
      Audit.Arbitrary.Refinement.plainCodes =
    Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.ten_suffice`

[Proof](../../Audit/Arbitrary/Refinement/Search.lean#L85) · [Axioms](../axiomas.txt#L1945) · Parameters 0 · Proof parameters 0 · Transitive theorems 90

```lean
Audit.Arbitrary.Refinement.ten_suffice.{u} :
  Audit.Arbitrary.Refinement.Identifies 10 Audit.Arbitrary.Probes.arbitrary
```

**Direct references** [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict) · [`Arbitrary.Refinement.greedy_ten`](Refinement.md#auditarbitraryrefinementgreedy_ten) · [`Arbitrary.Refinement.plain_complete`](Refinement.md#auditarbitraryrefinementplain_complete) · [`Arbitrary.Refinement.succeeds_sound`](Refinement.md#auditarbitraryrefinementsucceeds_sound)

### `Audit.Arbitrary.Refinement.adaptive_iff`

[Proof](../../Audit/Arbitrary/Refinement/Search.lean#L89) · [Axioms](../axiomas.txt#L1946) · Parameters 1 · Proof parameters 0 · Transitive theorems 111

```lean
Audit.Arbitrary.Refinement.adaptive_iff.{u} (n : Nat) :
  (Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Probes.arbitrary ↔ 10 ≤ n) ∧
    (Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Probes.quietRegular ↔ 10 ≤ n)
```

**Direct references** [`Arbitrary.Probes.quiet_arbitrary`](Refinement.md#auditarbitraryprobesquiet_arbitrary) · [`Arbitrary.Refinement.Identifies.pad`](Refinement.md#auditarbitraryrefinementidentifiespad) · [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict) · [`Arbitrary.Refinement.adaptive_lower`](Refinement.md#auditarbitraryrefinementadaptive_lower) · [`Arbitrary.Refinement.ten_suffice`](Refinement.md#auditarbitraryrefinementten_suffice)

## [Audit/Arbitrary/Refinement/Panel.lean](../../Audit/Arbitrary/Refinement/Panel.lean)

### `Audit.Arbitrary.Refinement.fixed_upper`

[Proof](../../Audit/Arbitrary/Refinement/Panel.lean#L20) · [Axioms](../axiomas.txt#L1947) · Parameters 5 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.fixed_upper {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} {qs : List Audit.Arbitrary.Refinement.Question}
  (h : Audit.Arbitrary.Refinement.Separates xs qs = Bool.true)
  (sub : ∀ (a : Audit.Arbitrary.Probes.Answer), C a → Audit.Arbitrary.Refinement.ResponseIn xs a) :
  Audit.Arbitrary.Probes.Determines C (List.map Audit.Arbitrary.Refinement.asQuery qs)
```

**Direct references** [`Arbitrary.Refinement.answer_spec`](Refinement.md#auditarbitraryrefinementanswer_spec)

### `Audit.Arbitrary.Refinement.only_hit`

[Proof](../../Audit/Arbitrary/Refinement/Panel.lean#L45) · [Axioms](../axiomas.txt#L1948) · Parameters 6 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.only_hit {xs : List Audit.Arbitrary.Refinement.Code}
  {ws : List Audit.Arbitrary.Refinement.Pair} (hc : Audit.Arbitrary.Refinement.Packing xs ws = Bool.true)
  {q : Audit.Arbitrary.Probes.Query} {w : Audit.Arbitrary.Refinement.Pair}
  (h : w ∈ Audit.Arbitrary.Refinement.hits ws (Audit.Arbitrary.Refinement.pack q)) :
  Audit.Arbitrary.Refinement.assigned ws q = w
```

**Direct references** [`Arbitrary.Refinement.mem_questions`](Refinement.md#auditarbitraryrefinementmem_questions)

### `Audit.Arbitrary.Refinement.fixed_lower`

[Proof](../../Audit/Arbitrary/Refinement/Panel.lean#L56) · [Axioms](../axiomas.txt#L1949) · Parameters 8 · Proof parameters 4 · Transitive theorems 17

```lean
Audit.Arbitrary.Refinement.fixed_lower {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} {ws : List Audit.Arbitrary.Refinement.Pair}
  (hc : Audit.Arbitrary.Refinement.Packing xs ws = Bool.true) (hd : ws.Nodup)
  (hw : Audit.Arbitrary.Refinement.Within xs C) {qs : List Audit.Arbitrary.Probes.Query}
  (h : Audit.Arbitrary.Probes.Determines C qs) : ws.length ≤ qs.length
```

**Direct references** [`Arbitrary.Refinement.code_ext`](Refinement.md#auditarbitraryrefinementcode_ext) · [`Arbitrary.Refinement.only_hit`](Refinement.md#auditarbitraryrefinementonly_hit) · [`Arbitrary.Refinement.pack_spec`](Refinement.md#auditarbitraryrefinementpack_spec)

### `Audit.Arbitrary.Refinement.adaptive_upper`

[Proof](../../Audit/Arbitrary/Refinement/Panel.lean#L78) · [Axioms](../axiomas.txt#L1950) · Parameters 6 · Proof parameters 2 · Transitive theorems 6

```lean
Audit.Arbitrary.Refinement.adaptive_upper {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} {pool : List Audit.Arbitrary.Refinement.Question} {n : Nat}
  (h : Audit.Arbitrary.Refinement.succeeds pool n xs = Bool.true)
  (sub : ∀ (a : Audit.Arbitrary.Probes.Answer), C a → Audit.Arbitrary.Refinement.ResponseIn xs a) :
  Audit.Arbitrary.Refinement.Identifies n C
```

**Direct references** [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict) · [`Arbitrary.Refinement.succeeds_sound`](Refinement.md#auditarbitraryrefinementsucceeds_sound)

### `Audit.Arbitrary.Refinement.adaptive_size`

[Proof](../../Audit/Arbitrary/Refinement/Panel.lean#L82) · [Axioms](../axiomas.txt#L1951) · Parameters 6 · Proof parameters 3 · Transitive theorems 18

```lean
Audit.Arbitrary.Refinement.adaptive_size {xs : List Audit.Arbitrary.Refinement.Code}
  {C : Audit.Arbitrary.Probes.Answer → Prop} {n : Nat} (hd : xs.Nodup)
  (hw : Audit.Arbitrary.Refinement.Within xs C) (h : Audit.Arbitrary.Refinement.Identifies n C) :
  xs.length ≤ 2 ^ n
```

**Direct references** [`Arbitrary.Refinement.capacity`](Refinement.md#auditarbitraryrefinementcapacity)

## [Audit/Arbitrary/Refinement/Letters.lean](../../Audit/Arbitrary/Refinement/Letters.lean)

### `Audit.Arbitrary.Refinement.letter_sub`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L22) · [Axioms](../axiomas.txt#L1952) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.letter_sub.{u} {a : Audit.Arbitrary.Probes.Answer}
  (h : Audit.Arbitrary.Refinement.letterQuiet a) : Audit.Arbitrary.Refinement.letterClass a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.letter_codes`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L26) · [Axioms](../axiomas.txt#L1953) · Parameters 2 · Proof parameters 1 · Transitive theorems 38

```lean
Audit.Arbitrary.Refinement.letter_codes.{u} (a : Audit.Arbitrary.Probes.Answer) :
  Audit.Arbitrary.Refinement.letterClass a →
    Audit.Arbitrary.Refinement.ResponseIn Audit.Arbitrary.Refinement.atomicCodes a
```

**Direct references** [`Arbitrary.Refinement.atomic_plan`](Refinement.md#auditarbitraryrefinementatomic_plan) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.in_atomic`](Refinement.md#auditarbitraryrefinementin_atomic) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec)

### `Audit.Arbitrary.Refinement.letter_all`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L34) · [Axioms](../axiomas.txt#L1954) · Parameters 0 · Proof parameters 0 · Transitive theorems 86

```lean
Audit.Arbitrary.Refinement.letter_all.{u} :
  Audit.Arbitrary.Refinement.Within Audit.Arbitrary.Refinement.atomicCodes
    Audit.Arbitrary.Refinement.letterQuiet
```

**Direct references** [`Arbitrary.Refinement.atomic_regular_exact`](Refinement.md#auditarbitraryrefinementatomic_regular_exact) · [`Arbitrary.Refinement.in_atomic`](Refinement.md#auditarbitraryrefinementin_atomic) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec)

### `Audit.Arbitrary.Refinement.letter_quiet_iff`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L41) · [Axioms](../axiomas.txt#L1955) · Parameters 1 · Proof parameters 0 · Transitive theorems 91

```lean
Audit.Arbitrary.Refinement.letter_quiet_iff.{u} (a : Audit.Arbitrary.Probes.Answer) :
  Audit.Arbitrary.Refinement.letterQuiet a ↔ Audit.Arbitrary.Refinement.letterClass a
```

**Direct references** [`Arbitrary.Refinement.letter_all`](Refinement.md#auditarbitraryrefinementletter_all) · [`Arbitrary.Refinement.letter_codes`](Refinement.md#auditarbitraryrefinementletter_codes) · [`Arbitrary.Refinement.letter_sub`](Refinement.md#auditarbitraryrefinementletter_sub)

### `Audit.Arbitrary.Refinement.letter_certificate`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L71) · [Axioms](../axiomas.txt#L1956) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.letter_certificate :
  Audit.Arbitrary.Refinement.Separates Audit.Arbitrary.Refinement.atomicCodes
        Audit.Arbitrary.Refinement.nine =
      Bool.true ∧
    Audit.Arbitrary.Refinement.Packing Audit.Arbitrary.Refinement.atomicCodes
          Audit.Arbitrary.Refinement.ninePairs =
        Bool.true ∧
      Audit.Arbitrary.Refinement.ninePairs.Nodup ∧
        Audit.Arbitrary.Refinement.succeeds Audit.Arbitrary.Refinement.basic 6
            Audit.Arbitrary.Refinement.atomicCodes =
          Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.letter_fixed`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L75) · [Axioms](../axiomas.txt#L1957) · Parameters 0 · Proof parameters 0 · Transitive theorems 102

```lean
Audit.Arbitrary.Refinement.letter_fixed.{u} :
  Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Refinement.letterClass
      (List.map Audit.Arbitrary.Refinement.asQuery Audit.Arbitrary.Refinement.nine) ∧
    (List.map Audit.Arbitrary.Refinement.asQuery Audit.Arbitrary.Refinement.nine).length = 9 ∧
      ∀ (qs : List Audit.Arbitrary.Probes.Query),
        Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Refinement.letterQuiet qs → 9 ≤ qs.length
```

**Direct references** [`Arbitrary.Refinement.fixed_lower`](Refinement.md#auditarbitraryrefinementfixed_lower) · [`Arbitrary.Refinement.fixed_upper`](Refinement.md#auditarbitraryrefinementfixed_upper) · [`Arbitrary.Refinement.letter_all`](Refinement.md#auditarbitraryrefinementletter_all) · [`Arbitrary.Refinement.letter_certificate`](Refinement.md#auditarbitraryrefinementletter_certificate) · [`Arbitrary.Refinement.letter_codes`](Refinement.md#auditarbitraryrefinementletter_codes)

### `Audit.Arbitrary.Refinement.letter_adaptive`

[Proof](../../Audit/Arbitrary/Refinement/Letters.lean#L81) · [Axioms](../axiomas.txt#L1958) · Parameters 1 · Proof parameters 0 · Transitive theorems 112

```lean
Audit.Arbitrary.Refinement.letter_adaptive.{u} (n : Nat) :
  (Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Refinement.letterClass ↔ 6 ≤ n) ∧
    (Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Refinement.letterQuiet ↔ 6 ≤ n)
```

**Direct references** [`Arbitrary.Refinement.Identifies.pad`](Refinement.md#auditarbitraryrefinementidentifiespad) · [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict) · [`Arbitrary.Refinement.adaptive_size`](Refinement.md#auditarbitraryrefinementadaptive_size) · [`Arbitrary.Refinement.adaptive_upper`](Refinement.md#auditarbitraryrefinementadaptive_upper) · [`Arbitrary.Refinement.letter_all`](Refinement.md#auditarbitraryrefinementletter_all) · [`Arbitrary.Refinement.letter_certificate`](Refinement.md#auditarbitraryrefinementletter_certificate) · [`Arbitrary.Refinement.letter_codes`](Refinement.md#auditarbitraryrefinementletter_codes) · [`Arbitrary.Refinement.letter_sub`](Refinement.md#auditarbitraryrefinementletter_sub) · [`Arbitrary.Refinement.policy_counts`](Refinement.md#auditarbitraryrefinementpolicy_counts) · [`Arbitrary.Refinement.unique_codes`](Refinement.md#auditarbitraryrefinementunique_codes)

## [Audit/Arbitrary/Refinement/ModalLimits.lean](../../Audit/Arbitrary/Refinement/ModalLimits.lean)

### `Audit.Arbitrary.Refinement.omission`

[Proof](../../Audit/Arbitrary/Refinement/ModalLimits.lean#L33) · [Axioms](../axiomas.txt#L1959) · Parameters 5 · Proof parameters 1 · Transitive theorems 9

```lean
Audit.Arbitrary.Refinement.omission.{u} {R : Audit.Existence.Logic} {s : Audit.Arbitrary.Scenario}
  {i : Audit.Modal.World} {c : Audit.Argument.Comparison}
  (hs : (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)).live s) :
  (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)).allows s i c ↔
    ¬Audit.Arbitrary.Interpolation.no (Audit.Arbitrary.least (Audit.Arbitrary.instanceOf R) s.table) i
        (Audit.Modal.Formula.atom c)
```

**Direct references** [`Arbitrary.Refinement.record_least`](Refinement.md#auditarbitraryrefinementrecord_least)

### `Audit.Arbitrary.Refinement.interpolates`

[Proof](../../Audit/Arbitrary/Refinement/ModalLimits.lean#L40) · [Axioms](../axiomas.txt#L1960) · Parameters 2 · Proof parameters 1 · Transitive theorems 17

```lean
Audit.Arbitrary.Refinement.interpolates.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Refinement.Interpolates (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Admits.weaken`](Arbitrary.md#auditarbitraryadmitsweaken) · [`Arbitrary.interpolate`](Arbitrary.md#auditarbitraryinterpolate)

### `Audit.Arbitrary.Refinement.splits`

[Proof](../../Audit/Arbitrary/Refinement/ModalLimits.lean#L49) · [Axioms](../axiomas.txt#L1961) · Parameters 2 · Proof parameters 1 · Transitive theorems 24

```lean
Audit.Arbitrary.Refinement.splits.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Refinement.Splits (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Interpolation.against_clash`](Arbitrary.md#auditarbitraryinterpolationagainst_clash) · [`Arbitrary.Interpolation.clash_iff`](Arbitrary.md#auditarbitraryinterpolationclash_iff) · [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Interpolation.split`](Arbitrary.md#auditarbitraryinterpolationsplit) · [`Arbitrary.Refinement.forced`](Refinement.md#auditarbitraryrefinementforced) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.omission`](Refinement.md#auditarbitraryrefinementomission) · [`Arbitrary.Refinement.record_least`](Refinement.md#auditarbitraryrefinementrecord_least) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff)

### `Audit.Arbitrary.Refinement.joins`

[Proof](../../Audit/Arbitrary/Refinement/ModalLimits.lean#L92) · [Axioms](../axiomas.txt#L1962) · Parameters 2 · Proof parameters 1 · Transitive theorems 20

```lean
Audit.Arbitrary.Refinement.joins.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Refinement.Joins (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one) · [`Arbitrary.Interpolation.use_two`](Arbitrary.md#auditarbitraryinterpolationuse_two) · [`Arbitrary.Refinement.forced`](Refinement.md#auditarbitraryrefinementforced) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.omission`](Refinement.md#auditarbitraryrefinementomission) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff)

### `Audit.Arbitrary.Refinement.modal_necessary`

[Proof](../../Audit/Arbitrary/Refinement/ModalLimits.lean#L126) · [Axioms](../axiomas.txt#L1963) · Parameters 2 · Proof parameters 1 · Transitive theorems 41

```lean
Audit.Arbitrary.Refinement.modal_necessary.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Refinement.ModalPlan (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Refinement.atomic_plan`](Refinement.md#auditarbitraryrefinementatomic_plan) · [`Arbitrary.Refinement.interpolates`](Refinement.md#auditarbitraryrefinementinterpolates) · [`Arbitrary.Refinement.joins`](Refinement.md#auditarbitraryrefinementjoins) · [`Arbitrary.Refinement.splits`](Refinement.md#auditarbitraryrefinementsplits) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes)

## [Audit/Arbitrary/Refinement/ModalModels.lean](../../Audit/Arbitrary/Refinement/ModalModels.lean)

### `Audit.Arbitrary.Refinement.family_stable`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L49) · [Axioms](../axiomas.txt#L1964) · Parameters 1 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.family_stable (x : Audit.Arbitrary.Refinement.Plan) :
  Audit.Modal.Stable fun {U} => Audit.Arbitrary.Refinement.family x
```

**Direct references** [`Arbitrary.Transport.stable`](Arbitrary.md#auditarbitrarytransportstable) · [`Modal.classical_fragment`](Modal.md#auditmodalclassical_fragment)

### `Audit.Arbitrary.Refinement.logic_system`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L55) · [Axioms](../axiomas.txt#L1965) · Parameters 1 · Proof parameters 0 · Transitive theorems 16

```lean
Audit.Arbitrary.Refinement.logic_system (x : Audit.Arbitrary.Refinement.Plan) :
  Audit.Modal.System (Audit.Arbitrary.Refinement.logic x) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Refinement.logic x)
```

**Direct references** [`Arbitrary.Refinement.family_stable`](Refinement.md#auditarbitraryrefinementfamily_stable) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Arbitrary.Refinement.witness_component`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L61) · [Axioms](../axiomas.txt#L1966) · Parameters 3 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.witness_component {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal)
  (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Refinement.component x s (Audit.Arbitrary.Refinement.witness x s)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Refinement.witness_covers`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L66) · [Axioms](../axiomas.txt#L1967) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.witness_covers {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal)
  (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Covers s.table (Audit.Arbitrary.signs (Audit.Arbitrary.Refinement.witness x s))
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.witness_admits`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L72) · [Axioms](../axiomas.txt#L1968) · Parameters 6 · Proof parameters 3 · Transitive theorems 27

```lean
Audit.Arbitrary.Refinement.witness_admits.{u} {x : Audit.Arbitrary.Refinement.Plan}
  {s : Audit.Arbitrary.Scenario} (hx : x.Normal) (hs : x.live s) (K : Audit.Arbitrary.Table)
  (hk : ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), s.table i c → K i c → x.allows s i c) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.logic x)) s.table K
```

**Direct references** [`Arbitrary.Refinement.witness_component`](Refinement.md#auditarbitraryrefinementwitness_component) · [`Arbitrary.Refinement.witness_covers`](Refinement.md#auditarbitraryrefinementwitness_covers) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits)

### `Audit.Arbitrary.Refinement.candidate_of_cover`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L81) · [Axioms](../axiomas.txt#L1969) · Parameters 8 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.candidate_of_cover {x : Audit.Arbitrary.Refinement.Plan}
  {s t : Audit.Arbitrary.Scenario} {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (h : Audit.Arbitrary.Refinement.component x s M) (hs : x.live s)
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.signs M)) :
  Audit.Arbitrary.Refinement.Candidate x s t
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.forced_pos`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L89) · [Axioms](../axiomas.txt#L1970) · Parameters 9 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.forced_pos {x : Audit.Arbitrary.Refinement.Plan} {t : Audit.Arbitrary.Scenario}
  {i : Audit.Modal.World} {c : Audit.Argument.Comparison} {V : Type}
  {M : Audit.Modal.Model V Audit.Argument.Comparison} (h : Audit.Arbitrary.Refinement.family x M)
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.signs M))
  (k : Audit.Arbitrary.Refinement.Forced x t i c Bool.true) :
  Audit.Arbitrary.signs M (Audit.Arbitrary.Literal.pos i c)
```

**Direct references** [`Arbitrary.Refinement.candidate_of_cover`](Refinement.md#auditarbitraryrefinementcandidate_of_cover)

### `Audit.Arbitrary.Refinement.forced_neg`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L96) · [Axioms](../axiomas.txt#L1971) · Parameters 9 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.forced_neg {x : Audit.Arbitrary.Refinement.Plan} {t : Audit.Arbitrary.Scenario}
  {i : Audit.Modal.World} {c : Audit.Argument.Comparison} {V : Type}
  {M : Audit.Modal.Model V Audit.Argument.Comparison} (h : Audit.Arbitrary.Refinement.family x M)
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.signs M))
  (k : Audit.Arbitrary.Refinement.Forced x t i c Bool.false) :
  Audit.Arbitrary.signs M (Audit.Arbitrary.Literal.neg i c)
```

**Direct references** [`Arbitrary.Refinement.candidate_of_cover`](Refinement.md#auditarbitraryrefinementcandidate_of_cover)

### `Audit.Arbitrary.Refinement.model_plan`

[Proof](../../Audit/Arbitrary/Refinement/ModalModels.lean#L105) · [Axioms](../axiomas.txt#L1972) · Parameters 3 · Proof parameters 2 · Transitive theorems 41

```lean
Audit.Arbitrary.Refinement.model_plan.{u} {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal)
  (hd : Audit.Arbitrary.Refinement.Adequate x) :
  Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.logic x)) = x
```

**Direct references** [`Arbitrary.Refinement.forced_neg`](Refinement.md#auditarbitraryrefinementforced_neg) · [`Arbitrary.Refinement.forced_pos`](Refinement.md#auditarbitraryrefinementforced_pos) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.witness_admits`](Refinement.md#auditarbitraryrefinementwitness_admits) · [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

## [Audit/Arbitrary/Refinement/ModalClassification.lean](../../Audit/Arbitrary/Refinement/ModalClassification.lean)

### `Audit.Arbitrary.Refinement.some_name`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L19) · [Axioms](../axiomas.txt#L1973) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.some_name (f : Audit.Modal.World → Bool) :
  Audit.Arbitrary.Refinement.someName f = Bool.true ↔ ∃ i, f i = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.some_letter`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L33) · [Axioms](../axiomas.txt#L1974) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.some_letter (f : Audit.Argument.Comparison → Bool) :
  Audit.Arbitrary.Refinement.someLetter f = Bool.true ↔ ∃ c, f c = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.minus`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L45) · [Axioms](../axiomas.txt#L1975) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.minus (a : Bool) : (!a) = Bool.true ↔ ¬a = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.matches_bit`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L47) · [Axioms](../axiomas.txt#L1976) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.matches_bit (a b : Bool) : (a == b) = Bool.true ↔ (a = Bool.true ↔ b = Bool.true)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.table_bit`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L55) · [Axioms](../axiomas.txt#L1977) · Parameters 3 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.table_bit (s : Audit.Arbitrary.Scenario) (i : Audit.Modal.World)
  (c : Audit.Argument.Comparison) : Audit.Arbitrary.Refinement.tableBit s i c = Bool.true ↔ s.table i c
```

**Direct references** [`Arbitrary.Refinement.entry_spec`](Refinement.md#auditarbitraryrefinemententry_spec)

### `Audit.Arbitrary.Refinement.clean_spec`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L84) · [Axioms](../axiomas.txt#L1978) · Parameters 2 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.clean_spec (b : Audit.Arbitrary.Refinement.Code) (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Refinement.cleanBit b s = Bool.true ↔ Audit.Arbitrary.Refinement.Clean b.decode s
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.edge_spec`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L88) · [Axioms](../axiomas.txt#L1979) · Parameters 4 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.edge_spec (b : Audit.Arbitrary.Refinement.Code) (s : Audit.Arbitrary.Scenario)
  (i j : Audit.Modal.World) :
  Audit.Arbitrary.Refinement.edgeBit b s i j = Bool.true ↔ Audit.Arbitrary.Refinement.arrow b.decode s i j
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.candidate_spec`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L93) · [Axioms](../axiomas.txt#L1980) · Parameters 3 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Refinement.candidate_spec (b : Audit.Arbitrary.Refinement.Code)
  (s t : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Refinement.candidateBit b s t = Bool.true ↔
    Audit.Arbitrary.Refinement.Candidate b.decode s t
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.forced_spec`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L98) · [Axioms](../axiomas.txt#L1981) · Parameters 5 · Proof parameters 0 · Transitive theorems 11

```lean
Audit.Arbitrary.Refinement.forced_spec (b : Audit.Arbitrary.Refinement.Code) (t : Audit.Arbitrary.Scenario)
  (i : Audit.Modal.World) (c : Audit.Argument.Comparison) (p : Bool) :
  Audit.Arbitrary.Refinement.forcedBit b t i c p = Bool.true ↔
    Audit.Arbitrary.Refinement.Forced b.decode t i c p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.adequate_spec`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L104) · [Axioms](../axiomas.txt#L1982) · Parameters 1 · Proof parameters 0 · Transitive theorems 14

```lean
Audit.Arbitrary.Refinement.adequate_spec (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.adequateCheck b = Bool.true ↔ Audit.Arbitrary.Refinement.Adequate b.decode
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.in_modal`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L118) · [Axioms](../axiomas.txt#L1983) · Parameters 1 · Proof parameters 0 · Transitive theorems 17

```lean
Audit.Arbitrary.Refinement.in_modal (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.modalCodes ↔ Audit.Arbitrary.Refinement.ModalPlan b.decode
```

**Direct references** [`Arbitrary.Refinement.in_atomic`](Refinement.md#auditarbitraryrefinementin_atomic)

### `Audit.Arbitrary.Refinement.modal_certificate`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L125) · [Axioms](../axiomas.txt#L1984) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.modal_certificate :
  Audit.Arbitrary.Refinement.modalCodes.length = 23 ∧
    Audit.Arbitrary.Refinement.modalCodes.all Audit.Arbitrary.Refinement.adequateCheck = Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.modal_adequate`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L128) · [Axioms](../axiomas.txt#L1985) · Parameters 2 · Proof parameters 1 · Transitive theorems 30

```lean
Audit.Arbitrary.Refinement.modal_adequate {x : Audit.Arbitrary.Refinement.Plan}
  (h : Audit.Arbitrary.Refinement.ModalPlan x) : Audit.Arbitrary.Refinement.Adequate x
```

**Direct references** [`Arbitrary.Refinement.adequate_spec`](Refinement.md#auditarbitraryrefinementadequate_spec) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.in_modal`](Refinement.md#auditarbitraryrefinementin_modal) · [`Arbitrary.Refinement.modal_certificate`](Refinement.md#auditarbitraryrefinementmodal_certificate)

### `Audit.Arbitrary.Refinement.modal_exact`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L134) · [Axioms](../axiomas.txt#L1986) · Parameters 1 · Proof parameters 0 · Transitive theorems 120

```lean
Audit.Arbitrary.Refinement.modal_exact.{u} (x : Audit.Arbitrary.Refinement.Plan) :
  (∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R) = x) ↔
    Audit.Arbitrary.Refinement.ModalPlan x
```

**Direct references** [`Arbitrary.Refinement.logic_system`](Refinement.md#auditarbitraryrefinementlogic_system) · [`Arbitrary.Refinement.modal_adequate`](Refinement.md#auditarbitraryrefinementmodal_adequate) · [`Arbitrary.Refinement.modal_necessary`](Refinement.md#auditarbitraryrefinementmodal_necessary) · [`Arbitrary.Refinement.model_plan`](Refinement.md#auditarbitraryrefinementmodel_plan)

### `Audit.Arbitrary.Refinement.modal_membership`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L143) · [Axioms](../axiomas.txt#L1987) · Parameters 1 · Proof parameters 0 · Transitive theorems 121

```lean
Audit.Arbitrary.Refinement.modal_membership.{u} (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.modalCodes ↔
    ∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Arbitrary.Probes.ask (Audit.Arbitrary.instanceOf R) = b.decode.accepts
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.in_modal`](Refinement.md#auditarbitraryrefinementin_modal) · [`Arbitrary.Refinement.modal_exact`](Refinement.md#auditarbitraryrefinementmodal_exact) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff)

### `Audit.Arbitrary.Refinement.modal_distinct`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L151) · [Axioms](../axiomas.txt#L1988) · Parameters 0 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.modal_distinct : Audit.Arbitrary.Refinement.modalCodes.Nodup
```

**Direct references** [`Arbitrary.Refinement.unique_codes`](Refinement.md#auditarbitraryrefinementunique_codes)

### `Audit.Arbitrary.Refinement.independent`

[Proof](../../Audit/Arbitrary/Refinement/ModalClassification.lean#L156) · [Axioms](../axiomas.txt#L1989) · Parameters 0 · Proof parameters 0 · Transitive theorems 11

```lean
Audit.Arbitrary.Refinement.independent :
  (∃ b,
      Audit.Arbitrary.Refinement.Atomic b.decode ∧
        ¬Audit.Arbitrary.Refinement.Interpolates b.decode ∧
          Audit.Arbitrary.Refinement.Splits b.decode ∧ Audit.Arbitrary.Refinement.Joins b.decode) ∧
    (∃ b,
        Audit.Arbitrary.Refinement.Atomic b.decode ∧
          Audit.Arbitrary.Refinement.Interpolates b.decode ∧
            ¬Audit.Arbitrary.Refinement.Splits b.decode ∧ Audit.Arbitrary.Refinement.Joins b.decode) ∧
      ∃ b,
        Audit.Arbitrary.Refinement.Atomic b.decode ∧
          Audit.Arbitrary.Refinement.Interpolates b.decode ∧
            Audit.Arbitrary.Refinement.Splits b.decode ∧ ¬Audit.Arbitrary.Refinement.Joins b.decode
```

**Direct references** [`Arbitrary.Refinement.atomic_spec`](Refinement.md#auditarbitraryrefinementatomic_spec)

## [Audit/Arbitrary/Refinement/ModalJoint.lean](../../Audit/Arbitrary/Refinement/ModalJoint.lean)

### `Audit.Arbitrary.Refinement.clean_iff`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L25) · [Axioms](../axiomas.txt#L1990) · Parameters 3 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.Refinement.clean_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Admits S s.table Audit.Arbitrary.strict ↔
    (Audit.Arbitrary.Refinement.plan S).live s ∧
      Audit.Arbitrary.Refinement.Clean (Audit.Arbitrary.Refinement.plan S) s
```

**Direct references** [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec)

### `Audit.Arbitrary.Refinement.modal_bounds`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L32) · [Axioms](../axiomas.txt#L1991) · Parameters 5 · Proof parameters 2 · Transitive theorems 45

```lean
Audit.Arbitrary.Refinement.modal_bounds.{u} {G H : Prop} {R : Audit.Existence.Logic}
  (hs : Audit.Modal.System R) (ho : Audit.Arbitrary.Requests.Outputs (Audit.Arbitrary.instanceOf R) G H) :
  Audit.Arbitrary.Refinement.Bounds (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)) G H
```

**Direct references** [`Arbitrary.Outputs.lower_of_negative_only`](Arbitrary.md#auditarbitraryoutputslower_of_negative_only) · [`Arbitrary.Outputs.no_false_source`](Arbitrary.md#auditarbitraryoutputsno_false_source) · [`Arbitrary.Outputs.upper_of_positive_only`](Arbitrary.md#auditarbitraryoutputsupper_of_positive_only) · [`Arbitrary.Refinement.all_maps`](Refinement.md#auditarbitraryrefinementall_maps) · [`Arbitrary.Refinement.clean_iff`](Refinement.md#auditarbitraryrefinementclean_iff) · [`Arbitrary.Refinement.demanded`](Refinement.md#auditarbitraryrefinementdemanded) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes)

### `Audit.Arbitrary.Refinement.output_arrows`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L43) · [Axioms](../axiomas.txt#L1992) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.output_arrows {x : Audit.Arbitrary.Refinement.Plan} {G H : Prop}
  (h : Audit.Arbitrary.Refinement.Bounds x G H) (s : Audit.Arbitrary.Scenario) (hs : x.live s) :
  (G → Audit.Arbitrary.Refinement.arrow x s Audit.Modal.World.A Audit.Modal.World.ordinary) ∧
    (H → Audit.Arbitrary.Refinement.arrow x s Audit.Modal.World.B Audit.Modal.World.ordinary)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.model_demands`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L56) · [Axioms](../axiomas.txt#L1993) · Parameters 4 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.model_demands.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H : Prop}
  (h : Audit.Arbitrary.Refinement.Bounds x G H) :
  Audit.Arbitrary.Requests.Demands (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.logic x)) G H
```

**Direct references** [`Arbitrary.Refinement.output_arrows`](Refinement.md#auditarbitraryrefinementoutput_arrows)

### `Audit.Arbitrary.Refinement.silence_plan`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L71) · [Axioms](../axiomas.txt#L1994) · Parameters 2 · Proof parameters 1 · Transitive theorems 46

```lean
Audit.Arbitrary.Refinement.silence_plan.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.silence R)) =
    Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Arbitrary.Outputs.silence_iff`](Arbitrary.md#auditarbitraryoutputssilence_iff) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Refinement.no_reading_case`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L76) · [Axioms](../axiomas.txt#L1995) · Parameters 8 · Proof parameters 5 · Transitive theorems 44

```lean
Audit.Arbitrary.Refinement.no_reading_case.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H : Prop}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x) (h : Audit.Arbitrary.Refinement.Bounds x G H) (hg : G)
  (hn : ¬H) (hu : ¬x.live Audit.Arbitrary.Scenario.both) : Audit.Arbitrary.Refinement.ModalExact x G H
```

**Direct references** [`Arbitrary.Outputs.broadcast_block`](Arbitrary.md#auditarbitraryoutputsbroadcast_block) · [`Arbitrary.Outputs.broadcast_negative_fails`](Arbitrary.md#auditarbitraryoutputsbroadcast_negative_fails) · [`Arbitrary.Outputs.broadcast_positive`](Arbitrary.md#auditarbitraryoutputsbroadcast_positive) · [`Arbitrary.Outputs.no_false_source`](Arbitrary.md#auditarbitraryoutputsno_false_source) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize)

### `Audit.Arbitrary.Refinement.modal_joint_iff`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L86) · [Axioms](../axiomas.txt#L1996) · Parameters 3 · Proof parameters 0 · Transitive theorems 163

```lean
Audit.Arbitrary.Refinement.modal_joint_iff.{u} (x : Audit.Arbitrary.Refinement.Plan) (G H : Prop) :
  Audit.Arbitrary.Refinement.ModalExact x G H ↔
    Audit.Arbitrary.Refinement.ModalPlan x ∧ Audit.Arbitrary.Refinement.Bounds x G H
```

**Direct references** [`Arbitrary.Outputs.lower_iff`](Arbitrary.md#auditarbitraryoutputslower_iff) · [`Arbitrary.Outputs.silence_modal`](Arbitrary.md#auditarbitraryoutputssilence_modal) · [`Arbitrary.Outputs.silence_outputs`](Arbitrary.md#auditarbitraryoutputssilence_outputs) · [`Arbitrary.Outputs.silence_system`](Arbitrary.md#auditarbitraryoutputssilence_system) · [`Arbitrary.Outputs.upper_iff`](Arbitrary.md#auditarbitraryoutputsupper_iff) · [`Arbitrary.Refinement.clean_iff`](Refinement.md#auditarbitraryrefinementclean_iff) · [`Arbitrary.Refinement.logic_system`](Refinement.md#auditarbitraryrefinementlogic_system) · [`Arbitrary.Refinement.modal_adequate`](Refinement.md#auditarbitraryrefinementmodal_adequate) · [`Arbitrary.Refinement.modal_bounds`](Refinement.md#auditarbitraryrefinementmodal_bounds) · [`Arbitrary.Refinement.modal_necessary`](Refinement.md#auditarbitraryrefinementmodal_necessary) · [`Arbitrary.Refinement.model_demands`](Refinement.md#auditarbitraryrefinementmodel_demands) · [`Arbitrary.Refinement.model_plan`](Refinement.md#auditarbitraryrefinementmodel_plan) · [`Arbitrary.Refinement.no_reading_case`](Refinement.md#auditarbitraryrefinementno_reading_case) · [`Arbitrary.Refinement.silence_plan`](Refinement.md#auditarbitraryrefinementsilence_plan)

### `Audit.Arbitrary.Refinement.modal_joint`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L120) · [Axioms](../axiomas.txt#L1997) · Parameters 3 · Proof parameters 0 · Transitive theorems 165

```lean
Audit.Arbitrary.Refinement.modal_joint.{u} (g h : Bool) (b : Audit.Arbitrary.Refinement.Code) :
  b ∈ Audit.Arbitrary.Refinement.modalJoint g h ↔
    Audit.Arbitrary.Refinement.ModalExact b.decode (g = Bool.true) (h = Bool.true)
```

**Direct references** [`Arbitrary.Refinement.in_modal`](Refinement.md#auditarbitraryrefinementin_modal) · [`Arbitrary.Refinement.modal_joint_iff`](Refinement.md#auditarbitraryrefinementmodal_joint_iff)

### `Audit.Arbitrary.Refinement.modal_unique`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L126) · [Axioms](../axiomas.txt#L1998) · Parameters 2 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.modal_unique (g h : Bool) : (Audit.Arbitrary.Refinement.modalJoint g h).Nodup
```

**Direct references** [`Arbitrary.Refinement.modal_distinct`](Refinement.md#auditarbitraryrefinementmodal_distinct)

### `Audit.Arbitrary.Refinement.modal_by_output`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L131) · [Axioms](../axiomas.txt#L1999) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.modal_by_output :
  Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.modalJoint = [23, 2, 7, 3]
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.modal_joint_count`

[Proof](../../Audit/Arbitrary/Refinement/ModalJoint.lean#L133) · [Axioms](../axiomas.txt#L2000) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.modal_joint_count :
  (Audit.Arbitrary.Refinement.breakdown Audit.Arbitrary.Refinement.modalJoint).sum = 35
```

**Direct references** [`Arbitrary.Refinement.modal_by_output`](Refinement.md#auditarbitraryrefinementmodal_by_output)

## [Audit/Arbitrary/Refinement/Projection.lean](../../Audit/Arbitrary/Refinement/Projection.lean)

### `Audit.Arbitrary.Refinement.coarse_get`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L22) · [Axioms](../axiomas.txt#L2001) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.coarse_get (b : Audit.Arbitrary.Refinement.Code) (s : Audit.Arbitrary.Scenario) :
  (Audit.Arbitrary.Refinement.coarse b).get s = Audit.Arbitrary.Refinement.coarseStatus b s
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.coarse_live`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L25) · [Axioms](../axiomas.txt#L2002) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.coarse_live (b : Audit.Arbitrary.Refinement.Code)
  (s : Audit.Arbitrary.Scenario) : (Audit.Arbitrary.Refinement.coarse b).W s ↔ b.decode.live s
```

**Direct references** [`Arbitrary.Refinement.coarse_get`](Refinement.md#auditarbitraryrefinementcoarse_get)

### `Audit.Arbitrary.Refinement.coarse_clean`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L30) · [Axioms](../axiomas.txt#L2003) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Refinement.coarse_clean (b : Audit.Arbitrary.Refinement.Code)
  (s : Audit.Arbitrary.Scenario) :
  (Audit.Arbitrary.Refinement.coarse b).C s ↔ b.decode.live s ∧ Audit.Arbitrary.Refinement.Clean b.decode s
```

**Direct references** [`Arbitrary.Refinement.clean_spec`](Refinement.md#auditarbitraryrefinementclean_spec) · [`Arbitrary.Refinement.coarse_get`](Refinement.md#auditarbitraryrefinementcoarse_get)

### `Audit.Arbitrary.Refinement.coarse_spectra`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L38) · [Axioms](../axiomas.txt#L2004) · Parameters 4 · Proof parameters 1 · Transitive theorems 20

```lean
Audit.Arbitrary.Refinement.coarse_spectra.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {b : Audit.Arbitrary.Refinement.Code} (h : Audit.Arbitrary.Refinement.plan S = b.decode) :
  Audit.Arbitrary.HasSpectra S (Audit.Arbitrary.Refinement.coarse b).W
    (Audit.Arbitrary.Refinement.coarse b).C
```

**Direct references** [`Arbitrary.Refinement.clean_iff`](Refinement.md#auditarbitraryrefinementclean_iff) · [`Arbitrary.Refinement.coarse_clean`](Refinement.md#auditarbitraryrefinementcoarse_clean) · [`Arbitrary.Refinement.coarse_live`](Refinement.md#auditarbitraryrefinementcoarse_live)

### `Audit.Arbitrary.Refinement.coarse_unique`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L47) · [Axioms](../axiomas.txt#L2005) · Parameters 6 · Proof parameters 2 · Transitive theorems 23

```lean
Audit.Arbitrary.Refinement.coarse_unique.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {b : Audit.Arbitrary.Refinement.Code} {p : Audit.Arbitrary.JointPatterns.Profile}
  (h : Audit.Arbitrary.Refinement.plan S = b.decode)
  (k : Audit.Arbitrary.HasSpectra S p.readings.W p.readings.C) :
  Audit.Arbitrary.Refinement.coarse b = p.readings
```

**Direct references** [`Arbitrary.Patterns.pattern_ext`](Arbitrary.md#auditarbitrarypatternspattern_ext) · [`Arbitrary.Refinement.coarse_spectra`](Refinement.md#auditarbitraryrefinementcoarse_spectra)

### `Audit.Arbitrary.Refinement.forget_plain`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L53) · [Axioms](../axiomas.txt#L2006) · Parameters 1 · Proof parameters 0 · Transitive theorems 110

```lean
Audit.Arbitrary.Refinement.forget_plain (p : Audit.Arbitrary.JointPatterns.Profile) :
  p ∈ Audit.Arbitrary.JointPatterns.arbitrary ↔
    ∃ b,
      b ∈ Audit.Arbitrary.Refinement.plainJoint p.positive p.negative ∧
        Audit.Arbitrary.Refinement.coarse b = p.readings
```

**Direct references** [`Arbitrary.JointPatterns.arbitrary_spec`](Arbitrary.md#auditarbitraryjointpatternsarbitrary_spec) · [`Arbitrary.Refinement.coarse_spectra`](Refinement.md#auditarbitraryrefinementcoarse_spectra) · [`Arbitrary.Refinement.coarse_unique`](Refinement.md#auditarbitraryrefinementcoarse_unique) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plain_joint`](Refinement.md#auditarbitraryrefinementplain_joint)

### `Audit.Arbitrary.Refinement.forget_letters`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L65) · [Axioms](../axiomas.txt#L2007) · Parameters 1 · Proof parameters 0 · Transitive theorems 124

```lean
Audit.Arbitrary.Refinement.forget_letters (p : Audit.Arbitrary.JointPatterns.Profile) :
  p ∈ Audit.Arbitrary.JointPatterns.reindex ↔
    ∃ b,
      b ∈ Audit.Arbitrary.Refinement.atomicJoint p.positive p.negative ∧
        Audit.Arbitrary.Refinement.coarse b = p.readings
```

**Direct references** [`Arbitrary.JointPatterns.reindex_spec`](Arbitrary.md#auditarbitraryjointpatternsreindex_spec) · [`Arbitrary.Refinement.atomic_joint`](Refinement.md#auditarbitraryrefinementatomic_joint) · [`Arbitrary.Refinement.coarse_spectra`](Refinement.md#auditarbitraryrefinementcoarse_spectra) · [`Arbitrary.Refinement.coarse_unique`](Refinement.md#auditarbitraryrefinementcoarse_unique) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal)

### `Audit.Arbitrary.Refinement.forget_modal`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L77) · [Axioms](../axiomas.txt#L2008) · Parameters 1 · Proof parameters 0 · Transitive theorems 222

```lean
Audit.Arbitrary.Refinement.forget_modal (p : Audit.Arbitrary.JointPatterns.Profile) :
  p ∈ Audit.Arbitrary.JointPatterns.modal ↔
    ∃ b,
      b ∈ Audit.Arbitrary.Refinement.modalJoint p.positive p.negative ∧
        Audit.Arbitrary.Refinement.coarse b = p.readings
```

**Direct references** [`Arbitrary.JointPatterns.modal_spec`](Arbitrary.md#auditarbitraryjointpatternsmodal_spec) · [`Arbitrary.Refinement.coarse_spectra`](Refinement.md#auditarbitraryrefinementcoarse_spectra) · [`Arbitrary.Refinement.coarse_unique`](Refinement.md#auditarbitraryrefinementcoarse_unique) · [`Arbitrary.Refinement.decode_encode`](Refinement.md#auditarbitraryrefinementdecode_encode) · [`Arbitrary.Refinement.modal_joint`](Refinement.md#auditarbitraryrefinementmodal_joint) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal)

### `Audit.Arbitrary.Refinement.regular_preimages`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L92) · [Axioms](../axiomas.txt#L2009) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.regular_preimages :
  (Audit.Arbitrary.JointPatterns.reindex.all fun p =>
      (Audit.Arbitrary.Refinement.regularJoint p.positive p.negative).any fun b =>
        Audit.Arbitrary.Refinement.coarse b == p.readings) =
    Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.forget_regular`

[Proof](../../Audit/Arbitrary/Refinement/Projection.lean#L97) · [Axioms](../axiomas.txt#L2010) · Parameters 1 · Proof parameters 0 · Transitive theorems 126

```lean
Audit.Arbitrary.Refinement.forget_regular (p : Audit.Arbitrary.JointPatterns.Profile) :
  p ∈ Audit.Arbitrary.JointPatterns.reindex ↔
    ∃ b,
      b ∈ Audit.Arbitrary.Refinement.regularJoint p.positive p.negative ∧
        Audit.Arbitrary.Refinement.coarse b = p.readings
```

**Direct references** [`Arbitrary.Refinement.forget_letters`](Refinement.md#auditarbitraryrefinementforget_letters) · [`Arbitrary.Refinement.regular_preimages`](Refinement.md#auditarbitraryrefinementregular_preimages)

## [Audit/Arbitrary/Refinement/ModalTests.lean](../../Audit/Arbitrary/Refinement/ModalTests.lean)

### `Audit.Arbitrary.Refinement.modal_sub`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L22) · [Axioms](../axiomas.txt#L2011) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.modal_sub.{u} {a : Audit.Arbitrary.Probes.Answer}
  (h : Audit.Arbitrary.Refinement.modalQuiet a) : Audit.Arbitrary.Refinement.modalClass a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.modal_codes`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L26) · [Axioms](../axiomas.txt#L2012) · Parameters 2 · Proof parameters 1 · Transitive theorems 126

```lean
Audit.Arbitrary.Refinement.modal_codes.{u} (a : Audit.Arbitrary.Probes.Answer)
  (h : Audit.Arbitrary.Refinement.modalClass a) :
  Audit.Arbitrary.Refinement.ResponseIn Audit.Arbitrary.Refinement.modalCodes a
```

**Direct references** [`Arbitrary.Refinement.encodable`](Refinement.md#auditarbitraryrefinementencodable) · [`Arbitrary.Refinement.modal_membership`](Refinement.md#auditarbitraryrefinementmodal_membership)

### `Audit.Arbitrary.Refinement.modal_all`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L31) · [Axioms](../axiomas.txt#L2013) · Parameters 0 · Proof parameters 0 · Transitive theorems 137

```lean
Audit.Arbitrary.Refinement.modal_all.{u} :
  Audit.Arbitrary.Refinement.Within Audit.Arbitrary.Refinement.modalCodes
    Audit.Arbitrary.Refinement.modalQuiet
```

**Direct references** [`Arbitrary.Outputs.silence_modal`](Arbitrary.md#auditarbitraryoutputssilence_modal) · [`Arbitrary.Outputs.silence_outputs`](Arbitrary.md#auditarbitraryoutputssilence_outputs) · [`Arbitrary.Outputs.silence_system`](Arbitrary.md#auditarbitraryoutputssilence_system) · [`Arbitrary.Refinement.modal_membership`](Refinement.md#auditarbitraryrefinementmodal_membership) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.Refinement.silence_plan`](Refinement.md#auditarbitraryrefinementsilence_plan)

### `Audit.Arbitrary.Refinement.modal_quiet_iff`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L37) · [Axioms](../axiomas.txt#L2014) · Parameters 1 · Proof parameters 0 · Transitive theorems 144

```lean
Audit.Arbitrary.Refinement.modal_quiet_iff.{u} (a : Audit.Arbitrary.Probes.Answer) :
  Audit.Arbitrary.Refinement.modalQuiet a ↔ Audit.Arbitrary.Refinement.modalClass a
```

**Direct references** [`Arbitrary.Refinement.modal_all`](Refinement.md#auditarbitraryrefinementmodal_all) · [`Arbitrary.Refinement.modal_codes`](Refinement.md#auditarbitraryrefinementmodal_codes) · [`Arbitrary.Refinement.modal_sub`](Refinement.md#auditarbitraryrefinementmodal_sub)

### `Audit.Arbitrary.Refinement.modal_test_certificate`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L62) · [Axioms](../axiomas.txt#L2015) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.modal_test_certificate :
  Audit.Arbitrary.Refinement.Packing Audit.Arbitrary.Refinement.modalCodes
        Audit.Arbitrary.Refinement.modalPairs =
      Bool.true ∧
    Audit.Arbitrary.Refinement.modalPairs.Nodup ∧
      Audit.Arbitrary.Refinement.succeeds Audit.Arbitrary.Refinement.basic 5
          Audit.Arbitrary.Refinement.modalCodes =
        Bool.true
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.modal_fixed`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L66) · [Axioms](../axiomas.txt#L2016) · Parameters 0 · Proof parameters 0 · Transitive theorems 175

```lean
Audit.Arbitrary.Refinement.modal_fixed.{u} :
  Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Refinement.modalClass
      (List.map Audit.Arbitrary.Refinement.asQuery Audit.Arbitrary.Refinement.nine) ∧
    (List.map Audit.Arbitrary.Refinement.asQuery Audit.Arbitrary.Refinement.nine).length = 9 ∧
      ∀ (qs : List Audit.Arbitrary.Probes.Query),
        Audit.Arbitrary.Probes.Determines Audit.Arbitrary.Refinement.modalQuiet qs → 9 ≤ qs.length
```

**Direct references** [`Arbitrary.Refinement.fixed_lower`](Refinement.md#auditarbitraryrefinementfixed_lower) · [`Arbitrary.Refinement.letter_fixed`](Refinement.md#auditarbitraryrefinementletter_fixed) · [`Arbitrary.Refinement.modal_all`](Refinement.md#auditarbitraryrefinementmodal_all) · [`Arbitrary.Refinement.modal_test_certificate`](Refinement.md#auditarbitraryrefinementmodal_test_certificate) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

### `Audit.Arbitrary.Refinement.modal_adaptive`

[Proof](../../Audit/Arbitrary/Refinement/ModalTests.lean#L76) · [Axioms](../axiomas.txt#L2017) · Parameters 1 · Proof parameters 0 · Transitive theorems 162

```lean
Audit.Arbitrary.Refinement.modal_adaptive.{u} (n : Nat) :
  (Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Refinement.modalClass ↔ 5 ≤ n) ∧
    (Audit.Arbitrary.Refinement.Identifies n Audit.Arbitrary.Refinement.modalQuiet ↔ 5 ≤ n)
```

**Direct references** [`Arbitrary.Refinement.Identifies.pad`](Refinement.md#auditarbitraryrefinementidentifiespad) · [`Arbitrary.Refinement.Identifies.restrict`](Refinement.md#auditarbitraryrefinementidentifiesrestrict) · [`Arbitrary.Refinement.adaptive_size`](Refinement.md#auditarbitraryrefinementadaptive_size) · [`Arbitrary.Refinement.adaptive_upper`](Refinement.md#auditarbitraryrefinementadaptive_upper) · [`Arbitrary.Refinement.modal_all`](Refinement.md#auditarbitraryrefinementmodal_all) · [`Arbitrary.Refinement.modal_certificate`](Refinement.md#auditarbitraryrefinementmodal_certificate) · [`Arbitrary.Refinement.modal_codes`](Refinement.md#auditarbitraryrefinementmodal_codes) · [`Arbitrary.Refinement.modal_distinct`](Refinement.md#auditarbitraryrefinementmodal_distinct) · [`Arbitrary.Refinement.modal_sub`](Refinement.md#auditarbitraryrefinementmodal_sub) · [`Arbitrary.Refinement.modal_test_certificate`](Refinement.md#auditarbitraryrefinementmodal_test_certificate)

## [Audit/Arbitrary/Refinement/TwoConclusions.lean](../../Audit/Arbitrary/Refinement/TwoConclusions.lean)

### `Audit.Arbitrary.Refinement.cut_one`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L14) · [Axioms](../axiomas.txt#L2018) · Parameters 7 · Proof parameters 3 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.cut_one {R : Audit.Existence.Logic} {Γ : List Audit.Argument.Statement}
  {p z : Audit.Argument.Statement} (hs : Audit.Modal.System R) (hp : R Γ p)
  (k : Audit.Modal.Entails [p] z) : R Γ z
```

**Direct references** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Refinement.instantiate`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L18) · [Axioms](../axiomas.txt#L2019) · Parameters 10 · Proof parameters 5 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.instantiate {R : Audit.Existence.Logic} {Γ : List Audit.Argument.Statement}
  {p q z : Audit.Argument.Statement} (hs : Audit.Modal.System R) (h : R Audit.Argument.premises z)
  (ha : R Γ (Audit.Modal.Formula.atW Audit.Modal.World.A p))
  (hb : R Γ (Audit.Modal.Formula.atW Audit.Modal.World.B p).neg)
  (hq : R Γ (Audit.Modal.Formula.atW Audit.Modal.World.A q)) :
  R Γ
    (Audit.Modal.Formula.subst
      (fun c =>
        match c with
        | Audit.Argument.Comparison.np => p
        | Audit.Argument.Comparison.space => q)
      z)
```

**Direct references** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Refinement.positive_schema`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L38) · [Axioms](../axiomas.txt#L2020) · Parameters 4 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.positive_schema {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  {c : Audit.Argument.Comparison}
  (h : R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)) :
  Audit.Arbitrary.Refinement.Guarded R Audit.Arbitrary.Refinement.assertAtZero
```

**Direct references** [`Arbitrary.Refinement.instantiate`](Refinement.md#auditarbitraryrefinementinstantiate)

### `Audit.Arbitrary.Refinement.paper_guard`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L43) · [Axioms](../axiomas.txt#L2021) · Parameters 2 · Proof parameters 1 · Transitive theorems 9

```lean
Audit.Arbitrary.Refinement.paper_guard {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  R Audit.Argument.premises Audit.Argument.goal ↔
    Audit.Arbitrary.Refinement.Guarded R Audit.Arbitrary.Refinement.assertAtZero
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Arbitrary.Refinement.positive_schema`](Refinement.md#auditarbitraryrefinementpositive_schema) · [`Existence.steps_iff`](General.md#auditexistencesteps_iff) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension)

### `Audit.Arbitrary.Refinement.each_iff_goal`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L57) · [Axioms](../axiomas.txt#L2022) · Parameters 3 · Proof parameters 1 · Transitive theorems 10

```lean
Audit.Arbitrary.Refinement.each_iff_goal {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (c : Audit.Argument.Comparison) :
  R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c) ↔
    R Audit.Argument.premises Audit.Argument.goal
```

**Direct references** [`Arbitrary.Refinement.paper_guard`](Refinement.md#auditarbitraryrefinementpaper_guard) · [`Arbitrary.Refinement.positive_schema`](Refinement.md#auditarbitraryrefinementpositive_schema) · [`Existence.steps_iff`](General.md#auditexistencesteps_iff)

### `Audit.Arbitrary.Refinement.objection_guard`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L62) · [Axioms](../axiomas.txt#L2023) · Parameters 2 · Proof parameters 1 · Transitive theorems 7

```lean
Audit.Arbitrary.Refinement.objection_guard {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ↔
    Audit.Arbitrary.Refinement.Guarded R Audit.Arbitrary.Refinement.objectAtZero
```

**Direct references** [`Arbitrary.Refinement.instantiate`](Refinement.md#auditarbitraryrefinementinstantiate) · [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption)

### `Audit.Arbitrary.Refinement.second_objection_iff`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L74) · [Axioms](../axiomas.txt#L2024) · Parameters 2 · Proof parameters 1 · Transitive theorems 8

```lean
Audit.Arbitrary.Refinement.second_objection_iff {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space) ↔
    Audit.Arbitrary.Refinement.NamedTriviality R
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Arbitrary.Refinement.instantiate`](Refinement.md#auditarbitraryrefinementinstantiate) · [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption)

### `Audit.Arbitrary.Refinement.second_objection_forces`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L87) · [Axioms](../axiomas.txt#L2025) · Parameters 3 · Proof parameters 2 · Transitive theorems 14

```lean
Audit.Arbitrary.Refinement.second_objection_forces {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (h :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)) :
  R Audit.Argument.premises Audit.Argument.goal ∧
    R Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
      R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Arbitrary.Refinement.objection_guard`](Refinement.md#auditarbitraryrefinementobjection_guard) · [`Arbitrary.Refinement.paper_guard`](Refinement.md#auditarbitraryrefinementpaper_guard) · [`Arbitrary.Refinement.second_objection_iff`](Refinement.md#auditarbitraryrefinementsecond_objection_iff) · [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption)

### `Audit.Arbitrary.Refinement.first_assertion_test`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L98) · [Axioms](../axiomas.txt#L2026) · Parameters 2 · Proof parameters 1 · Transitive theorems 14

```lean
Audit.Arbitrary.Refinement.first_assertion_test {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  R Audit.Argument.barrier
      (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ↔
    R Audit.Argument.premises Audit.Argument.goal
```

**Direct references** [`Arbitrary.Refinement.each_iff_goal`](Refinement.md#auditarbitraryrefinementeach_iff_goal) · [`Arbitrary.Refinement.paper_guard`](Refinement.md#auditarbitraryrefinementpaper_guard) · [`Argument.choose_A`](General.md#auditargumentchoose_a) · [`Argument.choose_B`](General.md#auditargumentchoose_b) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.first_objection_test`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L105) · [Axioms](../axiomas.txt#L2027) · Parameters 2 · Proof parameters 1 · Transitive theorems 11

```lean
Audit.Arbitrary.Refinement.first_objection_test {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  R Audit.Argument.barrier
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ↔
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Refinement.objection_guard`](Refinement.md#auditarbitraryrefinementobjection_guard) · [`Argument.choose_A`](General.md#auditargumentchoose_a) · [`Argument.choose_B`](General.md#auditargumentchoose_b) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.fresh_test`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L113) · [Axioms](../axiomas.txt#L2028) · Parameters 3 · Proof parameters 1 · Transitive theorems 12

```lean
Audit.Arbitrary.Refinement.fresh_test {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (i : Audit.Modal.World) :
  R Audit.Argument.barrier (Audit.Argument.equality i Audit.Argument.Comparison.space) ↔
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Arbitrary.Refinement.second_objection_iff`](Refinement.md#auditarbitraryrefinementsecond_objection_iff) · [`Argument.choose_A`](General.md#auditargumentchoose_a) · [`Argument.choose_B`](General.md#auditargumentchoose_b) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.universal_test`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L127) · [Axioms](../axiomas.txt#L2029) · Parameters 3 · Proof parameters 2 · Transitive theorems 13

```lean
Audit.Arbitrary.Refinement.universal_test {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (see :
    ∀ (r : Audit.Argument.Statement),
      R [Audit.Modal.Formula.atW Audit.Modal.World.ordinary (Audit.Modal.Formula.box r)] r) :
  R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space) ↔
    ∀ (r : Audit.Modal.Formula Audit.Argument.Comparison), R Audit.Argument.barrier r
```

**Direct references** [`Arbitrary.Refinement.fresh_test`](Refinement.md#auditarbitraryrefinementfresh_test) · [`Arbitrary.Refinement.second_objection_iff`](Refinement.md#auditarbitraryrefinementsecond_objection_iff) · [`Argument.choose_A`](General.md#auditargumentchoose_a) · [`Argument.choose_B`](General.md#auditargumentchoose_b) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Refinement.universal_sees`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L135) · [Axioms](../axiomas.txt#L2030) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.universal_sees {C : Audit.Modal.Family Audit.Argument.Comparison}
  (hu :
    ∀ {V : Type} (M : Audit.Modal.Model V Audit.Argument.Comparison), C M → Audit.Modal.Universal M.toFrame)
  (r : Audit.Argument.Statement) :
  Audit.Modal.Consequence (fun {U} => C)
    [Audit.Modal.Formula.atW Audit.Modal.World.ordinary (Audit.Modal.Formula.box r)] r
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.excludes_opposed`

[Proof](../../Audit/Arbitrary/Refinement/TwoConclusions.lean#L141) · [Axioms](../axiomas.txt#L2031) · Parameters 6 · Proof parameters 3 · Transitive theorems 16

```lean
Audit.Arbitrary.Refinement.excludes_opposed.{u_1} {R : Audit.Existence.Logic} {T K : Audit.Arbitrary.Table}
  (hs : Audit.Modal.System R) (ht : Audit.Arbitrary.Opposed T)
  (h :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)) :
  ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K
```

**Direct references** [`Arbitrary.Refinement.second_objection_forces`](Refinement.md#auditarbitraryrefinementsecond_objection_forces) · [`Arbitrary.Requests.context_holds`](Arbitrary.md#auditarbitraryrequestscontext_holds)

## [Audit/Arbitrary/Refinement/NamedTriviality.lean](../../Audit/Arbitrary/Refinement/NamedTriviality.lean)

### `Audit.Arbitrary.Refinement.isolated_eval`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L19) · [Axioms](../axiomas.txt#L2032) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.isolated_eval {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (h : Audit.Arbitrary.Refinement.isolated M) (p : Audit.Argument.Statement) (i : Audit.Modal.World) :
  Audit.Modal.Holds M (M.name i) p ∧ Audit.Modal.Against M (M.name i) p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.islands_stable`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L43) · [Axioms](../axiomas.txt#L2033) · Parameters 0 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.islands_stable : Audit.Modal.Stable fun {U} => Audit.Arbitrary.Refinement.islands
```

**Direct references** [`Arbitrary.Refinement.isolated_eval`](Refinement.md#auditarbitraryrefinementisolated_eval) · [`Arbitrary.Transport.stable`](Arbitrary.md#auditarbitrarytransportstable) · [`Modal.classical_fragment`](Modal.md#auditmodalclassical_fragment)

### `Audit.Arbitrary.Refinement.shore_model`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L52) · [Axioms](../axiomas.txt#L2034) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.shore_model : Audit.Arbitrary.Refinement.islands Audit.Arbitrary.Refinement.shore
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.shore_context`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L56) · [Axioms](../axiomas.txt#L2035) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.shore_context :
  Audit.Modal.Models Audit.Arbitrary.Refinement.shore Option.none Audit.Argument.premises
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.island_system`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L61) · [Axioms](../axiomas.txt#L2036) · Parameters 0 · Proof parameters 0 · Transitive theorems 12

```lean
Audit.Arbitrary.Refinement.island_system :
  Audit.Modal.System Audit.Arbitrary.Refinement.islandLogic ∧
    Audit.Modal.DistinguishesPossibility Audit.Arbitrary.Refinement.islandLogic
```

**Direct references** [`Arbitrary.Refinement.islands_stable`](Refinement.md#auditarbitraryrefinementislands_stable) · [`Arbitrary.Refinement.shore_model`](Refinement.md#auditarbitraryrefinementshore_model) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Arbitrary.Refinement.island_second`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L73) · [Axioms](../axiomas.txt#L2037) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.island_second :
  Audit.Arbitrary.Refinement.islandLogic Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.island_not_local`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L79) · [Axioms](../axiomas.txt#L2038) · Parameters 0 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.island_not_local :
  ¬Audit.Arbitrary.Refinement.islandLogic Audit.Argument.premises
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.space)
```

**Direct references** [`Arbitrary.Refinement.shore_context`](Refinement.md#auditarbitraryrefinementshore_context) · [`Arbitrary.Refinement.shore_model`](Refinement.md#auditarbitraryrefinementshore_model)

### `Audit.Arbitrary.Refinement.island_not_theorem`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L84) · [Axioms](../axiomas.txt#L2039) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.island_not_theorem :
  ¬Audit.Arbitrary.Refinement.islandLogic []
      (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Refinement.agreement_answers`

[Proof](../../Audit/Arbitrary/Refinement/NamedTriviality.lean#L94) · [Axioms](../axiomas.txt#L2040) · Parameters 0 · Proof parameters 0 · Transitive theorems 23

```lean
Audit.Arbitrary.Refinement.agreement_answers :
  Audit.Modal.System Audit.Arbitrary.Refinement.agreement ∧
    Audit.Modal.DistinguishesPossibility Audit.Arbitrary.Refinement.agreement ∧
      Audit.Arbitrary.Refinement.agreement Audit.Argument.premises Audit.Argument.goal ∧
        Audit.Arbitrary.Refinement.agreement Audit.Argument.premises
            (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
          Audit.Arbitrary.Refinement.agreement Audit.Argument.premises
              (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
            ¬Audit.Arbitrary.Refinement.agreement Audit.Argument.premises
                (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Direct references** [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

## [Audit/Arbitrary/Refinement/FourSigns.lean](../../Audit/Arbitrary/Refinement/FourSigns.lean)

### `Audit.Arbitrary.Refinement.inactive_eq`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L17) · [Axioms](../axiomas.txt#L2041) · Parameters 6 · Proof parameters 4 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.inactive_eq {x : Audit.Arbitrary.Refinement.Plan} (hx : x.Normal)
  (he : Audit.Arbitrary.Refinement.Inactive x) {y : Audit.Arbitrary.Refinement.Plan} (hy : y.Normal)
  (hf : Audit.Arbitrary.Refinement.Inactive y) : x = y
```

**Direct references** [`Arbitrary.Refinement.plan_ext`](Refinement.md#auditarbitraryrefinementplan_ext)

### `Audit.Arbitrary.Refinement.inactive_of_source`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L22) · [Axioms](../axiomas.txt#L2042) · Parameters 2 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.inactive_of_source.{u} {R : Audit.Existence.Logic}
  (h :
    R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)) :
  Audit.Arbitrary.Refinement.Inactive (Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R))
```

**Direct references** [`Arbitrary.Outputs.no_false_source`](Arbitrary.md#auditarbitraryoutputsno_false_source)

### `Audit.Arbitrary.Refinement.extra_of_second`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L36) · [Axioms](../axiomas.txt#L2043) · Parameters 9 · Proof parameters 5 · Transitive theorems 19

```lean
Audit.Arbitrary.Refinement.extra_of_second.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {P H : Prop} (hs : Audit.Modal.System R)
  (he : Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R) = x)
  (hp : R Audit.Argument.premises Audit.Argument.goal ↔ P)
  (hh :
    R Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ↔
      H)
  (hj :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)) :
  P ∧ H ∧ Audit.Arbitrary.Refinement.Inactive x
```

**Direct references** [`Arbitrary.Refinement.inactive_of_source`](Refinement.md#auditarbitraryrefinementinactive_of_source) · [`Arbitrary.Refinement.second_objection_forces`](Refinement.md#auditarbitraryrefinementsecond_objection_forces)

### `Audit.Arbitrary.Refinement.both_empty`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L42) · [Axioms](../axiomas.txt#L2044) · Parameters 10 · Proof parameters 5 · Transitive theorems 63

```lean
Audit.Arbitrary.Refinement.both_empty.{u} {x : Audit.Arbitrary.Refinement.Plan} {P Q H J : Prop}
  (hx : x.Normal) (he : Audit.Arbitrary.Refinement.Inactive x) (hp : P) (hq : Q) (hh : H) :
  Audit.Arbitrary.Refinement.FourSigns x P Q H J
```

**Direct references** [`Arbitrary.Refinement.agreement_answers`](Refinement.md#auditarbitraryrefinementagreement_answers) · [`Arbitrary.Refinement.each_iff_goal`](Refinement.md#auditarbitraryrefinementeach_iff_goal) · [`Arbitrary.Refinement.inactive_eq`](Refinement.md#auditarbitraryrefinementinactive_eq) · [`Arbitrary.Refinement.inactive_of_source`](Refinement.md#auditarbitraryrefinementinactive_of_source) · [`Arbitrary.Refinement.island_second`](Refinement.md#auditarbitraryrefinementisland_second) · [`Arbitrary.Refinement.island_system`](Refinement.md#auditarbitraryrefinementisland_system) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.second_objection_forces`](Refinement.md#auditarbitraryrefinementsecond_objection_forces)

### `Audit.Arbitrary.Refinement.four_signs_iff`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L56) · [Axioms](../axiomas.txt#L2045) · Parameters 5 · Proof parameters 0 · Transitive theorems 65

```lean
Audit.Arbitrary.Refinement.four_signs_iff.{u} (x : Audit.Arbitrary.Refinement.Plan) (P Q H J : Prop) :
  Audit.Arbitrary.Refinement.FourSigns x P Q H J ↔
    (P ↔ Q) ∧ Audit.Arbitrary.Refinement.ModalExact x P H ∧ Audit.Arbitrary.Refinement.Extra x P H J
```

**Direct references** [`Arbitrary.Refinement.both_empty`](Refinement.md#auditarbitraryrefinementboth_empty) · [`Arbitrary.Refinement.each_iff_goal`](Refinement.md#auditarbitraryrefinementeach_iff_goal) · [`Arbitrary.Refinement.extra_of_second`](Refinement.md#auditarbitraryrefinementextra_of_second) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal)

### `Audit.Arbitrary.Refinement.empty_iff`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L72) · [Axioms](../axiomas.txt#L2046) · Parameters 1 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.Refinement.empty_iff (b : Audit.Arbitrary.Refinement.Code) :
  Audit.Arbitrary.Refinement.Inactive b.decode ↔ b = Audit.Arbitrary.Refinement.emptyCode
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.code_ext`](Refinement.md#auditarbitraryrefinementcode_ext) · [`Arbitrary.Refinement.inactive_eq`](Refinement.md#auditarbitraryrefinementinactive_eq)

### `Audit.Arbitrary.Refinement.signed_spec`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L89) · [Axioms](../axiomas.txt#L2047) · Parameters 5 · Proof parameters 0 · Transitive theorems 191

```lean
Audit.Arbitrary.Refinement.signed_spec.{u} (b : Audit.Arbitrary.Refinement.Code) (p q h j : Bool) :
  b ∈ Audit.Arbitrary.Refinement.signedCodes p q h j ↔
    Audit.Arbitrary.Refinement.FourSigns b.decode (p = Bool.true) (q = Bool.true) (h = Bool.true)
      (j = Bool.true)
```

**Direct references** [`Arbitrary.Refinement.Code.normal`](Refinement.md#auditarbitraryrefinementcodenormal) · [`Arbitrary.Refinement.agreement_answers`](Refinement.md#auditarbitraryrefinementagreement_answers) · [`Arbitrary.Refinement.empty_iff`](Refinement.md#auditarbitraryrefinementempty_iff) · [`Arbitrary.Refinement.four_signs_iff`](Refinement.md#auditarbitraryrefinementfour_signs_iff) · [`Arbitrary.Refinement.inactive_eq`](Refinement.md#auditarbitraryrefinementinactive_eq) · [`Arbitrary.Refinement.inactive_of_source`](Refinement.md#auditarbitraryrefinementinactive_of_source) · [`Arbitrary.Refinement.modal_joint`](Refinement.md#auditarbitraryrefinementmodal_joint) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal)

### `Audit.Arbitrary.Refinement.signed_unique`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L101) · [Axioms](../axiomas.txt#L2048) · Parameters 4 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.signed_unique (p q h j : Bool) :
  (Audit.Arbitrary.Refinement.signedCodes p q h j).Nodup
```

**Direct references** [`Arbitrary.Refinement.modal_unique`](Refinement.md#auditarbitraryrefinementmodal_unique)

### `Audit.Arbitrary.Refinement.signed_count`

[Proof](../../Audit/Arbitrary/Refinement/FourSigns.lean#L112) · [Axioms](../axiomas.txt#L2049) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.signed_count :
  (Audit.Arbitrary.Refinement.signBreakdown Bool.false).sum +
      (Audit.Arbitrary.Refinement.signBreakdown Bool.true).sum =
    36
```

**Direct references** [`Arbitrary.Refinement.modal_by_output`](Refinement.md#auditarbitraryrefinementmodal_by_output)

## [Audit/Arbitrary/Refinement/SourceRules.lean](../../Audit/Arbitrary/Refinement/SourceRules.lean)

### `Audit.Arbitrary.Refinement.source_preorder`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L21) · [Axioms](../axiomas.txt#L2050) · Parameters 2 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.source_preorder {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  Audit.Arbitrary.Refinement.Preordered (Audit.Existence.Connects R)
```

**Direct references** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Refinement.source_positive`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L27) · [Axioms](../axiomas.txt#L2051) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.source_positive {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  (hs : Audit.Modal.System R) (c : Audit.Argument.Comparison) :
  R [Audit.Argument.equality i c] (Audit.Argument.equality j c) ↔ Audit.Existence.Connects R i j
```

**Direct references** [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution)

### `Audit.Arbitrary.Refinement.source_negative`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L31) · [Axioms](../axiomas.txt#L2052) · Parameters 5 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.source_negative {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  (hs : Audit.Modal.System R) (c : Audit.Argument.Comparison) :
  R [Audit.Argument.separation i c] (Audit.Argument.separation j c) ↔ Audit.Existence.Connects R i j
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Refinement.from_A`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L47) · [Axioms](../axiomas.txt#L2053) · Parameters 3 · Proof parameters 2 · Transitive theorems 15

```lean
Audit.Arbitrary.Refinement.from_A {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (h : Audit.Existence.Connects R Audit.Modal.World.A Audit.Modal.World.ordinary) :
  R Audit.Argument.premises Audit.Argument.goal
```

**Direct references** [`Arbitrary.Refinement.first_assertion_test`](Refinement.md#auditarbitraryrefinementfirst_assertion_test) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.from_B`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L51) · [Axioms](../axiomas.txt#L2054) · Parameters 3 · Proof parameters 2 · Transitive theorems 14

```lean
Audit.Arbitrary.Refinement.from_B {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (h : Audit.Existence.Connects R Audit.Modal.World.B Audit.Modal.World.ordinary) :
  R Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Refinement.first_objection_test`](Refinement.md#auditarbitraryrefinementfirst_objection_test) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.article_disputed`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L65) · [Axioms](../axiomas.txt#L2055) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.article_disputed : Audit.Arbitrary.Refinement.Disputed Audit.Argument.premises
```

**Direct references** [`Argument.choose_equality`](General.md#auditargumentchoose_equality)

### `Audit.Arbitrary.Refinement.barrier_disputed`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L68) · [Axioms](../axiomas.txt#L2056) · Parameters 0 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.barrier_disputed : Audit.Arbitrary.Refinement.Disputed Audit.Argument.barrier
```

**Direct references** [`Argument.choose_A`](General.md#auditargumentchoose_a) · [`Argument.choose_B`](General.md#auditargumentchoose_b)

### `Audit.Arbitrary.Refinement.table_disputed`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L70) · [Axioms](../axiomas.txt#L2057) · Parameters 2 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.table_disputed {T : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Refinement.Varies T) :
  Audit.Arbitrary.Refinement.Disputed
    (List.map Audit.Arbitrary.statement (Audit.Arbitrary.listing (Audit.Arbitrary.baseline T)))
```

**Direct references** [`Arbitrary.models_baseline`](Arbitrary.md#auditarbitrarymodels_baseline)

### `Audit.Arbitrary.Refinement.unopposed_stable`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L79) · [Axioms](../axiomas.txt#L2058) · Parameters 1 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.unopposed_stable (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Modal.Stable fun {U} => Audit.Arbitrary.Refinement.unopposed r
```

**Direct references** [`Arbitrary.Transport.stable`](Arbitrary.md#auditarbitrarytransportstable) · [`Modal.eval_subst`](General.md#auditmodaleval_subst)

### `Audit.Arbitrary.Refinement.cone_model`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L92) · [Axioms](../axiomas.txt#L2059) · Parameters 3 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.cone_model {r : Audit.Arbitrary.Transport.Arrows}
  (hr : Audit.Arbitrary.Refinement.Preordered r) (a : Audit.Modal.World) :
  Audit.Arbitrary.Refinement.unopposed r (Audit.Arbitrary.Refinement.cone r a)
```

**Direct references** [`Arbitrary.Outputs.consistent_eval`](Arbitrary.md#auditarbitraryoutputsconsistent_eval) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval)

### `Audit.Arbitrary.Refinement.transport_formula`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L99) · [Axioms](../axiomas.txt#L2060) · Parameters 7 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Refinement.transport_formula {i j : Audit.Modal.World} {V : Type}
  {M : Audit.Modal.Model V Audit.Argument.Comparison} (hu : Audit.Modal.Universal M.toFrame)
  (h :
    ∀ (c : Audit.Argument.Comparison), Audit.Modal.Reports.Below (M.val (M.name i) c) (M.val (M.name j) c))
  (p : Audit.Argument.Statement) :
  Audit.Modal.ValidIn M [Audit.Modal.Formula.atW i p] (Audit.Modal.Formula.atW j p)
```

**Direct references** [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval)

### `Audit.Arbitrary.Refinement.trim_system`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L107) · [Axioms](../axiomas.txt#L2061) · Parameters 3 · Proof parameters 1 · Transitive theorems 15

```lean
Audit.Arbitrary.Refinement.trim_system {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (r : Audit.Arbitrary.Transport.Arrows) : Audit.Modal.System (Audit.Arbitrary.Refinement.trim R r)
```

**Direct references** [`Arbitrary.Refinement.unopposed_stable`](Refinement.md#auditarbitraryrefinementunopposed_stable) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening) · [`Modal.semantic_subst`](Modal.md#auditmodalsemantic_subst) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Refinement.trim_modal`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L118) · [Axioms](../axiomas.txt#L2062) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.trim_modal {R : Audit.Existence.Logic}
  (hm : Audit.Modal.DistinguishesPossibility R) (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Refinement.trim R r)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.trim_source`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L123) · [Axioms](../axiomas.txt#L2063) · Parameters 5 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Refinement.trim_source {R : Audit.Existence.Logic} {i j : Audit.Modal.World}
  {r : Audit.Arbitrary.Transport.Arrows} (hr : Audit.Arbitrary.Refinement.Preordered r) :
  Audit.Existence.Connects (Audit.Arbitrary.Refinement.trim R r) i j ↔
    Audit.Existence.Connects R i j ∧ r i j
```

**Direct references** [`Arbitrary.Refinement.cone_model`](Refinement.md#auditarbitraryrefinementcone_model) · [`Arbitrary.Refinement.transport_formula`](Refinement.md#auditarbitraryrefinementtransport_formula)

### `Audit.Arbitrary.Refinement.trim_disputed`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L132) · [Axioms](../axiomas.txt#L2064) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.trim_disputed {R : Audit.Existence.Logic} {Γ : List Audit.Argument.Statement}
  (h : Audit.Arbitrary.Refinement.Disputed Γ) (r : Audit.Arbitrary.Transport.Arrows)
  (p : Audit.Argument.Statement) : Audit.Arbitrary.Refinement.trim R r Γ p ↔ R Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.trim_admits`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L137) · [Axioms](../axiomas.txt#L2065) · Parameters 6 · Proof parameters 2 · Transitive theorems 38

```lean
Audit.Arbitrary.Refinement.trim_admits.{u} {R : Audit.Existence.Logic} {T K : Audit.Arbitrary.Table}
  (hs : Audit.Modal.System R) (r : Audit.Arbitrary.Transport.Arrows)
  (hv : Audit.Arbitrary.Refinement.Varies T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.trim R r)) T K ↔
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K
```

**Direct references** [`Arbitrary.Refinement.table_disputed`](Refinement.md#auditarbitraryrefinementtable_disputed) · [`Arbitrary.Refinement.trim_disputed`](Refinement.md#auditarbitraryrefinementtrim_disputed) · [`Arbitrary.Refinement.trim_system`](Refinement.md#auditarbitraryrefinementtrim_system) · [`Arbitrary.admits_sequents`](Arbitrary.md#auditarbitraryadmits_sequents) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Refinement.trim_plan`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L143) · [Axioms](../axiomas.txt#L2066) · Parameters 3 · Proof parameters 1 · Transitive theorems 50

```lean
Audit.Arbitrary.Refinement.trim_plan.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Refinement.trim R r)) =
    Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.plan_eq_iff`](Refinement.md#auditarbitraryrefinementplan_eq_iff) · [`Arbitrary.Refinement.plan_spec`](Refinement.md#auditarbitraryrefinementplan_spec) · [`Arbitrary.Refinement.trim_admits`](Refinement.md#auditarbitraryrefinementtrim_admits) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Refinement.selection_iff`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L151) · [Axioms](../axiomas.txt#L2067) · Parameters 3 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.selection_iff {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (c : Audit.Argument.Comparison) :
  R Audit.Arbitrary.Refinement.selectedA (Audit.Argument.equality Audit.Modal.World.ordinary c) ↔
    Audit.Existence.Connects R Audit.Modal.World.A Audit.Modal.World.ordinary
```

**Direct references** [`Arbitrary.Refinement.source_positive`](Refinement.md#auditarbitraryrefinementsource_positive) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Arbitrary.Refinement.selection_goal`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L162) · [Axioms](../axiomas.txt#L2068) · Parameters 2 · Proof parameters 1 · Transitive theorems 8

```lean
Audit.Arbitrary.Refinement.selection_goal {R : Audit.Existence.Logic} (hs : Audit.Modal.System R) :
  R Audit.Arbitrary.Refinement.selectedA Audit.Argument.goal ↔
    Audit.Existence.Connects R Audit.Modal.World.A Audit.Modal.World.ordinary
```

**Direct references** [`Arbitrary.Refinement.cut_one`](Refinement.md#auditarbitraryrefinementcut_one) · [`Arbitrary.Refinement.selection_iff`](Refinement.md#auditarbitraryrefinementselection_iff) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

### `Audit.Arbitrary.Refinement.source_realization`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L184) · [Axioms](../axiomas.txt#L2069) · Parameters 4 · Proof parameters 2 · Transitive theorems 46

```lean
Audit.Arbitrary.Refinement.source_realization.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hm : Audit.Modal.DistinguishesPossibility R) (r : Audit.Arbitrary.Transport.Arrows) :
  (∃ S,
      Audit.Modal.System S ∧
        Audit.Modal.DistinguishesPossibility S ∧
          (∀ (Γ : List (Audit.Modal.Formula Audit.Argument.Comparison))
              (p : Audit.Modal.Formula Audit.Argument.Comparison), S Γ p → R Γ p) ∧
            Audit.Arbitrary.Refinement.SameDisputes S R ∧
              Audit.Arbitrary.Refinement.SameReadings S R ∧ Audit.Existence.Connects S = r) ↔
    Audit.Arbitrary.Refinement.Preordered r ∧
      ∀ (i j : Audit.Modal.World), r i j → Audit.Existence.Connects R i j
```

**Direct references** [`Arbitrary.Refinement.source_preorder`](Refinement.md#auditarbitraryrefinementsource_preorder) · [`Arbitrary.Refinement.trim_admits`](Refinement.md#auditarbitraryrefinementtrim_admits) · [`Arbitrary.Refinement.trim_disputed`](Refinement.md#auditarbitraryrefinementtrim_disputed) · [`Arbitrary.Refinement.trim_modal`](Refinement.md#auditarbitraryrefinementtrim_modal) · [`Arbitrary.Refinement.trim_source`](Refinement.md#auditarbitraryrefinementtrim_source) · [`Arbitrary.Refinement.trim_system`](Refinement.md#auditarbitraryrefinementtrim_system)

### `Audit.Arbitrary.Refinement.remove_all_sources`

[Proof](../../Audit/Arbitrary/Refinement/SourceRules.lean#L200) · [Axioms](../axiomas.txt#L2070) · Parameters 3 · Proof parameters 2 · Transitive theorems 56

```lean
Audit.Arbitrary.Refinement.remove_all_sources.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hm : Audit.Modal.DistinguishesPossibility R) :
  ∃ S,
    Audit.Modal.System S ∧
      Audit.Modal.DistinguishesPossibility S ∧
        Audit.Arbitrary.Refinement.SameDisputes S R ∧
          Audit.Arbitrary.Refinement.SameReadings S R ∧
            Audit.Existence.Connects S = Eq ∧
              (∀ (p : Audit.Modal.Formula Audit.Argument.Comparison),
                  S Audit.Argument.premises p ↔ R Audit.Argument.premises p) ∧
                (∀ (p : Audit.Modal.Formula Audit.Argument.Comparison),
                    S Audit.Argument.barrier p ↔ R Audit.Argument.barrier p) ∧
                  (∀ (c : Audit.Argument.Comparison),
                      ¬S Audit.Arbitrary.Refinement.selectedA
                          (Audit.Argument.equality Audit.Modal.World.ordinary c)) ∧
                    ¬S [Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np]
                        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Refinement.article_disputed`](Refinement.md#auditarbitraryrefinementarticle_disputed) · [`Arbitrary.Refinement.barrier_disputed`](Refinement.md#auditarbitraryrefinementbarrier_disputed) · [`Arbitrary.Refinement.selection_iff`](Refinement.md#auditarbitraryrefinementselection_iff) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative) · [`Arbitrary.Refinement.source_preorder`](Refinement.md#auditarbitraryrefinementsource_preorder) · [`Arbitrary.Refinement.source_realization`](Refinement.md#auditarbitraryrefinementsource_realization)

## [Audit/Arbitrary/Refinement/Selection.lean](../../Audit/Arbitrary/Refinement/Selection.lean)

### `Audit.Arbitrary.Refinement.Record.exactSigns`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L24) · [Axioms](../axiomas.txt#L2071) · Parameters 6 · Proof parameters 1 · Transitive theorems 17

```lean
Audit.Arbitrary.Refinement.Record.exactSigns.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop} (h : Audit.Arbitrary.Refinement.Record R x G H J) :
  Audit.Arbitrary.Refinement.FourSigns x G G H J
```

**Direct references** [`Arbitrary.Refinement.Record.modal`](Refinement.md#auditarbitraryrefinementrecordmodal) · [`Arbitrary.Refinement.Record.negative`](Refinement.md#auditarbitraryrefinementrecordnegative) · [`Arbitrary.Refinement.Record.policy`](Refinement.md#auditarbitraryrefinementrecordpolicy) · [`Arbitrary.Refinement.Record.positive`](Refinement.md#auditarbitraryrefinementrecordpositive) · [`Arbitrary.Refinement.Record.second`](Refinement.md#auditarbitraryrefinementrecordsecond) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.each_iff_goal`](Refinement.md#auditarbitraryrefinementeach_iff_goal)

### `Audit.Arbitrary.Refinement.record_iff`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L28) · [Axioms](../axiomas.txt#L2072) · Parameters 4 · Proof parameters 0 · Transitive theorems 18

```lean
Audit.Arbitrary.Refinement.record_iff.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop} :
  Audit.Arbitrary.Refinement.FourSigns x G G H J ↔ ∃ R, Audit.Arbitrary.Refinement.Record R x G H J
```

**Direct references** [`Arbitrary.Refinement.Record.exactSigns`](Refinement.md#auditarbitraryrefinementrecordexactsigns) · [`Arbitrary.Refinement.each_iff_goal`](Refinement.md#auditarbitraryrefinementeach_iff_goal)

### `Audit.Arbitrary.Refinement.Record.trimmed`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L33) · [Axioms](../axiomas.txt#L2073) · Parameters 7 · Proof parameters 1 · Transitive theorems 60

```lean
Audit.Arbitrary.Refinement.Record.trimmed.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop} (h : Audit.Arbitrary.Refinement.Record R x G H J)
  (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Arbitrary.Refinement.Record (Audit.Arbitrary.Refinement.trim R r) x G H J
```

**Direct references** [`Arbitrary.Refinement.Record.modal`](Refinement.md#auditarbitraryrefinementrecordmodal) · [`Arbitrary.Refinement.Record.negative`](Refinement.md#auditarbitraryrefinementrecordnegative) · [`Arbitrary.Refinement.Record.policy`](Refinement.md#auditarbitraryrefinementrecordpolicy) · [`Arbitrary.Refinement.Record.positive`](Refinement.md#auditarbitraryrefinementrecordpositive) · [`Arbitrary.Refinement.Record.second`](Refinement.md#auditarbitraryrefinementrecordsecond) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.article_disputed`](Refinement.md#auditarbitraryrefinementarticle_disputed) · [`Arbitrary.Refinement.trim_disputed`](Refinement.md#auditarbitraryrefinementtrim_disputed) · [`Arbitrary.Refinement.trim_modal`](Refinement.md#auditarbitraryrefinementtrim_modal) · [`Arbitrary.Refinement.trim_plan`](Refinement.md#auditarbitraryrefinementtrim_plan) · [`Arbitrary.Refinement.trim_system`](Refinement.md#auditarbitraryrefinementtrim_system)

### `Audit.Arbitrary.Refinement.Record.sources`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L40) · [Axioms](../axiomas.txt#L2074) · Parameters 6 · Proof parameters 1 · Transitive theorems 25

```lean
Audit.Arbitrary.Refinement.Record.sources.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop} (h : Audit.Arbitrary.Refinement.Record R x G H J) :
  (Audit.Existence.Connects R Audit.Modal.World.A Audit.Modal.World.ordinary → G) ∧
    (Audit.Existence.Connects R Audit.Modal.World.B Audit.Modal.World.ordinary → H)
```

**Direct references** [`Arbitrary.Refinement.Record.negative`](Refinement.md#auditarbitraryrefinementrecordnegative) · [`Arbitrary.Refinement.Record.positive`](Refinement.md#auditarbitraryrefinementrecordpositive) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.from_A`](Refinement.md#auditarbitraryrefinementfrom_a) · [`Arbitrary.Refinement.from_B`](Refinement.md#auditarbitraryrefinementfrom_b)

### `Audit.Arbitrary.Refinement.shared_source`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L45) · [Axioms](../axiomas.txt#L2075) · Parameters 4 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.shared_source {x : Audit.Arbitrary.Refinement.Plan} {i j : Audit.Modal.World}
  (h : ∀ (s : Audit.Arbitrary.Scenario), x.live s → Audit.Arbitrary.Refinement.arrow x s i j) :
  Audit.Existence.Connects (Audit.Arbitrary.Refinement.logic x) i j
```

**Direct references** [`Arbitrary.Refinement.transport_formula`](Refinement.md#auditarbitraryrefinementtransport_formula)

### `Audit.Arbitrary.Refinement.island_source`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L50) · [Axioms](../axiomas.txt#L2076) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Refinement.island_source (i j : Audit.Modal.World) :
  Audit.Existence.Connects Audit.Arbitrary.Refinement.islandLogic i j
```

**Direct references** [`Arbitrary.Refinement.isolated_eval`](Refinement.md#auditarbitraryrefinementisolated_eval) · [`Arbitrary.Refinement.transport_formula`](Refinement.md#auditarbitraryrefinementtransport_formula)

### `Audit.Arbitrary.Refinement.unrestricted_source`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L55) · [Axioms](../axiomas.txt#L2077) · Parameters 4 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Refinement.unrestricted_source {i j : Audit.Modal.World}
  {r : Audit.Arbitrary.Transport.Arrows} (h : r i j) :
  Audit.Existence.Connects (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Transport.models r) i j
```

**Direct references** [`Arbitrary.Refinement.transport_formula`](Refinement.md#auditarbitraryrefinementtransport_formula)

### `Audit.Arbitrary.Refinement.live_choice`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L62) · [Axioms](../axiomas.txt#L2078) · Parameters 9 · Proof parameters 5 · Transitive theorems 136

```lean
Audit.Arbitrary.Refinement.live_choice.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x) (h : Audit.Arbitrary.Refinement.Bounds x G H)
  (he : Audit.Arbitrary.Refinement.Extra x G H J) (hl : ¬Audit.Arbitrary.Refinement.Inactive x)
  (ho : G ∨ H) :
  Audit.Arbitrary.Refinement.Record (Audit.Arbitrary.Refinement.logic x) x G H J ∧
    (G →
        Audit.Existence.Connects (Audit.Arbitrary.Refinement.logic x) Audit.Modal.World.A
          Audit.Modal.World.ordinary) ∧
      (H →
        Audit.Existence.Connects (Audit.Arbitrary.Refinement.logic x) Audit.Modal.World.B
          Audit.Modal.World.ordinary)
```

**Direct references** [`Arbitrary.Outputs.lower_iff`](Arbitrary.md#auditarbitraryoutputslower_iff) · [`Arbitrary.Outputs.upper_iff`](Arbitrary.md#auditarbitraryoutputsupper_iff) · [`Arbitrary.Refinement.clean_iff`](Refinement.md#auditarbitraryrefinementclean_iff) · [`Arbitrary.Refinement.from_A`](Refinement.md#auditarbitraryrefinementfrom_a) · [`Arbitrary.Refinement.from_B`](Refinement.md#auditarbitraryrefinementfrom_b) · [`Arbitrary.Refinement.inactive_of_source`](Refinement.md#auditarbitraryrefinementinactive_of_source) · [`Arbitrary.Refinement.logic_system`](Refinement.md#auditarbitraryrefinementlogic_system) · [`Arbitrary.Refinement.modal_adequate`](Refinement.md#auditarbitraryrefinementmodal_adequate) · [`Arbitrary.Refinement.model_plan`](Refinement.md#auditarbitraryrefinementmodel_plan) · [`Arbitrary.Refinement.output_arrows`](Refinement.md#auditarbitraryrefinementoutput_arrows) · [`Arbitrary.Refinement.second_objection_forces`](Refinement.md#auditarbitraryrefinementsecond_objection_forces) · [`Arbitrary.Refinement.shared_source`](Refinement.md#auditarbitraryrefinementshared_source)

### `Audit.Arbitrary.Refinement.selectable_live`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L93) · [Axioms](../axiomas.txt#L2079) · Parameters 9 · Proof parameters 5 · Transitive theorems 137

```lean
Audit.Arbitrary.Refinement.selectable_live.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (hx : Audit.Arbitrary.Refinement.ModalPlan x) (h : Audit.Arbitrary.Refinement.Bounds x G H)
  (he : Audit.Arbitrary.Refinement.Extra x G H J) (hl : ¬Audit.Arbitrary.Refinement.Inactive x)
  (ho : G ∨ H) : Audit.Arbitrary.Refinement.Selectable x G H J
```

**Direct references** [`Arbitrary.Refinement.live_choice`](Refinement.md#auditarbitraryrefinementlive_choice)

### `Audit.Arbitrary.Refinement.selectable_inactive`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L97) · [Axioms](../axiomas.txt#L2080) · Parameters 8 · Proof parameters 4 · Transitive theorems 68

```lean
Audit.Arbitrary.Refinement.selectable_inactive.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (hx : x.Normal) (hl : Audit.Arbitrary.Refinement.Inactive x) (hg : G)
  (he : Audit.Arbitrary.Refinement.Extra x G H J) : Audit.Arbitrary.Refinement.Selectable x G H J
```

**Direct references** [`Arbitrary.Outputs.broadcast_block`](Arbitrary.md#auditarbitraryoutputsbroadcast_block) · [`Arbitrary.Outputs.broadcast_negative_fails`](Arbitrary.md#auditarbitraryoutputsbroadcast_negative_fails) · [`Arbitrary.Outputs.broadcast_positive`](Arbitrary.md#auditarbitraryoutputsbroadcast_positive) · [`Arbitrary.Refinement.agreement_answers`](Refinement.md#auditarbitraryrefinementagreement_answers) · [`Arbitrary.Refinement.inactive_eq`](Refinement.md#auditarbitraryrefinementinactive_eq) · [`Arbitrary.Refinement.inactive_of_source`](Refinement.md#auditarbitraryrefinementinactive_of_source) · [`Arbitrary.Refinement.island_second`](Refinement.md#auditarbitraryrefinementisland_second) · [`Arbitrary.Refinement.island_source`](Refinement.md#auditarbitraryrefinementisland_source) · [`Arbitrary.Refinement.island_system`](Refinement.md#auditarbitraryrefinementisland_system) · [`Arbitrary.Refinement.normal`](Refinement.md#auditarbitraryrefinementnormal) · [`Arbitrary.Refinement.second_objection_forces`](Refinement.md#auditarbitraryrefinementsecond_objection_forces) · [`Arbitrary.Refinement.unrestricted_source`](Refinement.md#auditarbitraryrefinementunrestricted_source) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize)

### `Audit.Arbitrary.Refinement.selectable_iff`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L117) · [Axioms](../axiomas.txt#L2081) · Parameters 4 · Proof parameters 0 · Transitive theorems 207

```lean
Audit.Arbitrary.Refinement.selectable_iff.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop} :
  Audit.Arbitrary.Refinement.Selectable x G H J ↔ Audit.Arbitrary.Refinement.FourSigns x G G H J
```

**Direct references** [`Arbitrary.Refinement.Record.exactSigns`](Refinement.md#auditarbitraryrefinementrecordexactsigns) · [`Arbitrary.Refinement.four_signs_iff`](Refinement.md#auditarbitraryrefinementfour_signs_iff) · [`Arbitrary.Refinement.modal_joint_iff`](Refinement.md#auditarbitraryrefinementmodal_joint_iff) · [`Arbitrary.Refinement.record_iff`](Refinement.md#auditarbitraryrefinementrecord_iff) · [`Arbitrary.Refinement.selectable_inactive`](Refinement.md#auditarbitraryrefinementselectable_inactive) · [`Arbitrary.Refinement.selectable_live`](Refinement.md#auditarbitraryrefinementselectable_live)

### `Audit.Arbitrary.Refinement.toZero_preorder`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L133) · [Axioms](../axiomas.txt#L2082) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.toZero_preorder (A B : Prop) :
  Audit.Arbitrary.Refinement.Preordered (Audit.Arbitrary.Refinement.toZero A B)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.selects_toZero`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L147) · [Axioms](../axiomas.txt#L2083) · Parameters 5 · Proof parameters 2 · Transitive theorems 10

```lean
Audit.Arbitrary.Refinement.selects_toZero {R : Audit.Existence.Logic} {A B : Prop}
  (hs : Audit.Modal.System R) (he : Audit.Existence.Connects R = Audit.Arbitrary.Refinement.toZero A B) :
  Audit.Arbitrary.Refinement.Selects R A B
```

**Direct references** [`Arbitrary.Refinement.selection_goal`](Refinement.md#auditarbitraryrefinementselection_goal) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative)

### `Audit.Arbitrary.Refinement.independent_selection`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L154) · [Axioms](../axiomas.txt#L2084) · Parameters 5 · Proof parameters 1 · Transitive theorems 225

```lean
Audit.Arbitrary.Refinement.independent_selection.{u} {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (h : Audit.Arbitrary.Refinement.FourSigns x G G H J) :
  ∃ R,
    Audit.Arbitrary.Refinement.Record R x G H J ∧
      ∀ (A B : Prop),
        (A → G) →
          (B → H) →
            ∃ S,
              Audit.Arbitrary.Refinement.Record S x G H J ∧
                Audit.Arbitrary.Refinement.SameDisputes S R ∧
                  Audit.Arbitrary.Refinement.SameReadings S R ∧
                    Audit.Existence.Connects S = Audit.Arbitrary.Refinement.toZero A B ∧
                      Audit.Arbitrary.Refinement.Selects S A B
```

**Direct references** [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.Record.trimmed`](Refinement.md#auditarbitraryrefinementrecordtrimmed) · [`Arbitrary.Refinement.selectable_iff`](Refinement.md#auditarbitraryrefinementselectable_iff) · [`Arbitrary.Refinement.selects_toZero`](Refinement.md#auditarbitraryrefinementselects_tozero) · [`Arbitrary.Refinement.source_preorder`](Refinement.md#auditarbitraryrefinementsource_preorder) · [`Arbitrary.Refinement.toZero_preorder`](Refinement.md#auditarbitraryrefinementtozero_preorder) · [`Arbitrary.Refinement.trim_admits`](Refinement.md#auditarbitraryrefinementtrim_admits) · [`Arbitrary.Refinement.trim_disputed`](Refinement.md#auditarbitraryrefinementtrim_disputed) · [`Arbitrary.Refinement.trim_source`](Refinement.md#auditarbitraryrefinementtrim_source) · [`Arbitrary.Refinement.trim_system`](Refinement.md#auditarbitraryrefinementtrim_system)

### `Audit.Arbitrary.Refinement.source_profiles`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L176) · [Axioms](../axiomas.txt#L2085) · Parameters 6 · Proof parameters 0 · Transitive theorems 227

```lean
Audit.Arbitrary.Refinement.source_profiles.{u} (x : Audit.Arbitrary.Refinement.Plan) (G H J A B : Prop) :
  Audit.Arbitrary.Refinement.SourceProfile x G H J A B ↔
    Audit.Arbitrary.Refinement.FourSigns x G G H J ∧ (A → G) ∧ (B → H)
```

**Direct references** [`Arbitrary.Refinement.Record.exactSigns`](Refinement.md#auditarbitraryrefinementrecordexactsigns) · [`Arbitrary.Refinement.Record.sources`](Refinement.md#auditarbitraryrefinementrecordsources) · [`Arbitrary.Refinement.Record.system`](Refinement.md#auditarbitraryrefinementrecordsystem) · [`Arbitrary.Refinement.independent_selection`](Refinement.md#auditarbitraryrefinementindependent_selection) · [`Arbitrary.Refinement.selection_goal`](Refinement.md#auditarbitraryrefinementselection_goal) · [`Arbitrary.Refinement.source_negative`](Refinement.md#auditarbitraryrefinementsource_negative)

### `Audit.Arbitrary.Refinement.source_spec`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L190) · [Axioms](../axiomas.txt#L2086) · Parameters 6 · Proof parameters 0 · Transitive theorems 235

```lean
Audit.Arbitrary.Refinement.source_spec.{u} (c : Audit.Arbitrary.Refinement.Code) (g h j a b : Bool) :
  c ∈ Audit.Arbitrary.Refinement.sourceCodes g h j a b ↔
    Audit.Arbitrary.Refinement.SourceProfile c.decode (g = Bool.true) (h = Bool.true) (j = Bool.true)
      (a = Bool.true) (b = Bool.true)
```

**Direct references** [`Arbitrary.Refinement.signed_spec`](Refinement.md#auditarbitraryrefinementsigned_spec) · [`Arbitrary.Refinement.source_profiles`](Refinement.md#auditarbitraryrefinementsource_profiles)

### `Audit.Arbitrary.Refinement.source_unique`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L201) · [Axioms](../axiomas.txt#L2087) · Parameters 5 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Refinement.source_unique (g h j a b : Bool) :
  (Audit.Arbitrary.Refinement.sourceCodes g h j a b).Nodup
```

**Direct references** [`Arbitrary.Refinement.signed_unique`](Refinement.md#auditarbitraryrefinementsigned_unique)

### `Audit.Arbitrary.Refinement.source_count`

[Proof](../../Audit/Arbitrary/Refinement/Selection.lean#L211) · [Axioms](../axiomas.txt#L2088) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Refinement.source_count :
  Audit.Arbitrary.Refinement.sourceBreakdown Bool.false = [23, 4, 14, 12] ∧
    Audit.Arbitrary.Refinement.sourceBreakdown Bool.true = [0, 0, 0, 4] ∧
      (Audit.Arbitrary.Refinement.sourceBreakdown Bool.false).sum +
          (Audit.Arbitrary.Refinement.sourceBreakdown Bool.true).sum =
        57
```

**Direct references** [`Arbitrary.Refinement.modal_by_output`](Refinement.md#auditarbitraryrefinementmodal_by_output)

### `Audit.Arbitrary.Refinement.Record.system`

[Projection](../../Audit/Arbitrary/Refinement/Selection.lean#L17) · [Axioms](../axiomas.txt#L2089) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Record.system.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (self : Audit.Arbitrary.Refinement.Record R x G H J) : Audit.Modal.System R
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Record.modal`

[Projection](../../Audit/Arbitrary/Refinement/Selection.lean#L18) · [Axioms](../axiomas.txt#L2090) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Record.modal.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (self : Audit.Arbitrary.Refinement.Record R x G H J) : Audit.Modal.DistinguishesPossibility R
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Record.policy`

[Projection](../../Audit/Arbitrary/Refinement/Selection.lean#L19) · [Axioms](../axiomas.txt#L2091) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Record.policy.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (self : Audit.Arbitrary.Refinement.Record R x G H J) :
  Audit.Arbitrary.Refinement.plan (Audit.Arbitrary.instanceOf R) = x
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Record.positive`

[Projection](../../Audit/Arbitrary/Refinement/Selection.lean#L20) · [Axioms](../axiomas.txt#L2092) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Record.positive.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (self : Audit.Arbitrary.Refinement.Record R x G H J) : R Audit.Argument.premises Audit.Argument.goal ↔ G
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Record.negative`

[Projection](../../Audit/Arbitrary/Refinement/Selection.lean#L21) · [Axioms](../axiomas.txt#L2093) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Record.negative.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (self : Audit.Arbitrary.Refinement.Record R x G H J) :
  R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ↔
    H
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Refinement.Record.second`

[Projection](../../Audit/Arbitrary/Refinement/Selection.lean#L22) · [Axioms](../axiomas.txt#L2094) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Refinement.Record.second.{u} {R : Audit.Existence.Logic}
  {x : Audit.Arbitrary.Refinement.Plan} {G H J : Prop}
  (self : Audit.Arbitrary.Refinement.Record R x G H J) :
  R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space) ↔
    J
```

No direct references to other indexed theorems.
