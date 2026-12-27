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
