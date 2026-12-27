# Arbitrary systems in Lean

[Research note](../Arbitrary.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)

Each entry gives the elaborated type. Direct references come from the proof term. The transitive count also follows types, definitions and auxiliary declarations.

## [Audit/Arbitrary/Certification.lean](../../Audit/Arbitrary/Certification.lean)

### `Audit.Arbitrary.reads_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L49) · [Axioms](../axiomas.txt#L1533) · Parameters 5 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.reads_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {T K : Audit.Arbitrary.Table}
  {d : L → Prop} :
  Audit.Arbitrary.Reads S T K d ↔
    Audit.Arbitrary.Closed S d ∧
      (∀ (p : L), Audit.Arbitrary.required S T p → d p) ∧
        ∀ (p : L), Audit.Arbitrary.forbidden S T K p → ¬d p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.admits_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L69) · [Axioms](../axiomas.txt#L1534) · Parameters 4 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.admits_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    Audit.Arbitrary.Compatible S (Audit.Arbitrary.required S T) (Audit.Arbitrary.forbidden S T K)
```

**Direct references** [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff)

### `Audit.Arbitrary.Reads.contains`

[Proof](../../Audit/Arbitrary/Certification.lean#L73) · [Axioms](../axiomas.txt#L1535) · Parameters 8 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Reads.contains.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} {d : L → Prop} (h : Audit.Arbitrary.Reads S T K d) {p : L}
  (hp : Audit.Arbitrary.least S T p) : d p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff)

### `Audit.Arbitrary.least_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L76) · [Axioms](../axiomas.txt#L1536) · Parameters 4 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.least_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Reads S T K (Audit.Arbitrary.least S T) ↔ Audit.Arbitrary.Admits S T K
```

**Direct references** [`Arbitrary.admits_iff`](Arbitrary.md#auditarbitraryadmits_iff) · [`Arbitrary.compatible_iff`](Arbitrary.md#auditarbitrarycompatible_iff) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed) · [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff)

### `Audit.Arbitrary.Admits.weaken`

[Proof](../../Audit/Arbitrary/Certification.lean#L83) · [Axioms](../axiomas.txt#L1537) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Admits.weaken.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K J : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Admits S T K)
  (sub : ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), J i c → K i c) :
  Audit.Arbitrary.Admits S T J
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.certification_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L90) · [Axioms](../axiomas.txt#L1538) · Parameters 4 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.certification_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    (∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison),
        Audit.Arbitrary.least S T (S.eqAt i c) → T i c) ∧
      ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), K i c → Audit.Arbitrary.safe S T i c
```

**Direct references** [`Arbitrary.admits_iff`](Arbitrary.md#auditarbitraryadmits_iff) · [`Arbitrary.compatible_iff`](Arbitrary.md#auditarbitrarycompatible_iff) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff)

### `Audit.Arbitrary.greatest_policy`

[Proof](../../Audit/Arbitrary/Certification.lean#L105) · [Axioms](../axiomas.txt#L1539) · Parameters 4 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.greatest_policy.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    Audit.Arbitrary.Admits S T Audit.Arbitrary.permissive ∧
      ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), K i c → Audit.Arbitrary.safe S T i c
```

**Direct references** [`Arbitrary.certification_iff`](Arbitrary.md#auditarbitrarycertification_iff)

### `Audit.Arbitrary.joint_certification`

[Proof](../../Audit/Arbitrary/Certification.lean#L111) · [Axioms](../axiomas.txt#L1540) · Parameters 5 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.joint_certification.{u, v} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T : Audit.Arbitrary.Table} {ι : Type v} (policies : ι → Audit.Arbitrary.Table) :
  (Audit.Arbitrary.Admits S T fun i c => ∃ j, policies j i c) ↔
    Audit.Arbitrary.Admits S T Audit.Arbitrary.permissive ∧
      ∀ (j : ι), Audit.Arbitrary.Admits S T (policies j)
```

**Direct references** [`Arbitrary.Admits.weaken`](Arbitrary.md#auditarbitraryadmitsweaken) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.finite_test`

[Proof](../../Audit/Arbitrary/Certification.lean#L122) · [Axioms](../axiomas.txt#L1541) · Parameters 4 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.finite_test.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    ∀ (rs : List (Audit.Arbitrary.Sequent L)),
      Audit.Arbitrary.Available S rs → Audit.Arbitrary.Admits (Audit.Arbitrary.fragment S rs) T K
```

**Direct references** [`Arbitrary.admits_iff`](Arbitrary.md#auditarbitraryadmits_iff) · [`Arbitrary.compactness`](Arbitrary.md#auditarbitrarycompactness)

### `Audit.Arbitrary.permissive_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L134) · [Axioms](../axiomas.txt#L1542) · Parameters 3 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.permissive_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop} :
  Audit.Arbitrary.Reads S Audit.Arbitrary.actual Audit.Arbitrary.permissive d ↔ Audit.Arbitrary.Reading S d
```

**Direct references** [`Arbitrary.Reading.correct`](Complementos.md#auditarbitraryreadingcorrect) · [`Arbitrary.Reading.equality`](Complementos.md#auditarbitraryreadingequality) · [`Arbitrary.Reading.objection`](Complementos.md#auditarbitraryreadingobjection) · [`Arbitrary.Reading.project`](Complementos.md#auditarbitraryreadingproject)

### `Audit.Arbitrary.strict_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L138) · [Axioms](../axiomas.txt#L1543) · Parameters 3 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.strict_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop} :
  Audit.Arbitrary.Reads S Audit.Arbitrary.actual Audit.Arbitrary.strict d ↔
    Audit.Arbitrary.Reading S d ∧ Audit.Reduction.Unknown.Certifies S d
```

**Direct references** [`Arbitrary.Reading.correct`](Complementos.md#auditarbitraryreadingcorrect) · [`Arbitrary.Reading.equality`](Complementos.md#auditarbitraryreadingequality) · [`Arbitrary.Reading.objection`](Complementos.md#auditarbitraryreadingobjection) · [`Arbitrary.Reading.project`](Complementos.md#auditarbitraryreadingproject)

### `Audit.Arbitrary.positive_hull_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L144) · [Axioms](../axiomas.txt#L1544) · Parameters 0 · Proof parameters 0 · Transitive theorems 471

```lean
Audit.Arbitrary.positive_hull_iff.{u} :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        S.derives (Audit.Arbitrary.context S) (Audit.Arbitrary.result S) ∧
          ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison),
            Audit.Arbitrary.least S Audit.Arbitrary.actual (S.eqAt i c) → Audit.Arbitrary.actual i c) ↔
    Audit.Article.ordinaryConclusion
```

**Direct references** [`Arbitrary.certification_iff`](Arbitrary.md#auditarbitrarycertification_iff) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff) · [`Arbitrary.permissive_iff`](Arbitrary.md#auditarbitrarypermissive_iff) · [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff)

### `Audit.Arbitrary.negative_hull_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L159) · [Axioms](../axiomas.txt#L1545) · Parameters 0 · Proof parameters 0 · Transitive theorems 461

```lean
Audit.Arbitrary.negative_hull_iff.{u} :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        S.derives (Audit.Arbitrary.context S) (Audit.Reduction.Unknown.objection S) ∧
          (∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison),
              Audit.Arbitrary.least S Audit.Arbitrary.actual (S.eqAt i c) → Audit.Arbitrary.actual i c) ∧
            ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison),
              Audit.Arbitrary.safe S Audit.Arbitrary.actual i c) ↔
    Audit.Machine.P ≠ Audit.Machine.NP
```

**Direct references** [`Arbitrary.certification_iff`](Arbitrary.md#auditarbitrarycertification_iff) · [`Arbitrary.least_iff`](Arbitrary.md#auditarbitraryleast_iff) · [`Arbitrary.strict_iff`](Arbitrary.md#auditarbitrarystrict_iff) · [`Reduction.Unknown.unknown_negative_iff`](Reduction.md#auditreductionunknownunknown_negative_iff)

## [Audit/Arbitrary/Closure.lean](../../Audit/Arbitrary/Closure.lean)

### `Audit.Arbitrary.hull_closed`

[Proof](../../Audit/Arbitrary/Closure.lean#L36) · [Axioms](../axiomas.txt#L1546) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.hull_closed.{u} {L : Type u} (S : Audit.Arbitrary.Language L) (G : L → Prop) :
  Audit.Arbitrary.Closed S (Audit.Arbitrary.Hull S G)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Closed.contains`

[Proof](../../Audit/Arbitrary/Closure.lean#L39) · [Axioms](../axiomas.txt#L1547) · Parameters 8 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Closed.contains.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G d : L → Prop} {p : L}
  (hd : Audit.Arbitrary.Closed S d) (hg : ∀ (p : L), G p → d p) (hp : Audit.Arbitrary.Hull S G p) : d p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.hull_iff`

[Proof](../../Audit/Arbitrary/Closure.lean#L47) · [Axioms](../axiomas.txt#L1548) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.hull_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L} :
  Audit.Arbitrary.Hull S G p ↔ ∀ (d : L → Prop), Audit.Arbitrary.Closed S d → (∀ (q : L), G q → d q) → d p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Hull.bind`

[Proof](../../Audit/Arbitrary/Closure.lean#L52) · [Axioms](../axiomas.txt#L1549) · Parameters 7 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Hull.bind.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G H : L → Prop} {p : L}
  (h : Audit.Arbitrary.Hull S G p) (k : ∀ (q : L), G q → Audit.Arbitrary.Hull S H q) :
  Audit.Arbitrary.Hull S H p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Hull.mono`

[Proof](../../Audit/Arbitrary/Closure.lean#L55) · [Axioms](../axiomas.txt#L1550) · Parameters 7 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Hull.mono.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G H : L → Prop} {p : L}
  (h : Audit.Arbitrary.Hull S G p) (k : ∀ (q : L), G q → H q) : Audit.Arbitrary.Hull S H p
```

**Direct references** [`Arbitrary.Hull.bind`](Arbitrary.md#auditarbitraryhullbind)

### `Audit.Arbitrary.hull_idempotent`

[Proof](../../Audit/Arbitrary/Closure.lean#L58) · [Axioms](../axiomas.txt#L1551) · Parameters 4 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.hull_idempotent.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L} :
  Audit.Arbitrary.Hull S (Audit.Arbitrary.Hull S G) p ↔ Audit.Arbitrary.Hull S G p
```

**Direct references** [`Arbitrary.Hull.bind`](Arbitrary.md#auditarbitraryhullbind)

### `Audit.Arbitrary.closed_intersection`

[Proof](../../Audit/Arbitrary/Closure.lean#L63) · [Axioms](../axiomas.txt#L1552) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.closed_intersection.{u, u_1} {L : Type u} {S : Audit.Arbitrary.Language L} {ι : Sort u_1}
  {D : ι → L → Prop} (h : ∀ (i : ι), Audit.Arbitrary.Closed S (D i)) :
  Audit.Arbitrary.Closed S fun q => ∀ (i : ι), D i q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.compatible_iff`

[Proof](../../Audit/Arbitrary/Closure.lean#L68) · [Axioms](../axiomas.txt#L1553) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.compatible_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  Audit.Arbitrary.Compatible S G F ↔ ∀ (q : L), F q → ¬Audit.Arbitrary.Hull S G q
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.conflict_iff`

[Proof](../../Audit/Arbitrary/Closure.lean#L76) · [Axioms](../axiomas.txt#L1554) · Parameters 4 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.conflict_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  ¬Audit.Arbitrary.Compatible S G F ↔ ∃ q, F q ∧ Audit.Arbitrary.Hull S G q
```

**Direct references** [`Arbitrary.compatible_iff`](Arbitrary.md#auditarbitrarycompatible_iff)

## [Audit/Arbitrary/Compactness.lean](../../Audit/Arbitrary/Compactness.lean)

### `Audit.Arbitrary.fragment_mono`

[Proof](../../Audit/Arbitrary/Compactness.lean#L28) · [Axioms](../axiomas.txt#L1555) · Parameters 10 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.fragment_mono.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {p : L} {xs ys : List L}
  {rs ss : List (Audit.Arbitrary.Sequent L)}
  (h : Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) p) (hx : xs ⊆ ys)
  (hr : rs ⊆ ss) : Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S ss) (fun x => x ∈ ys) p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.fragment_sound`

[Proof](../../Audit/Arbitrary/Compactness.lean#L36) · [Axioms](../axiomas.txt#L1556) · Parameters 9 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.fragment_sound.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L}
  {xs : List L} {rs : List (Audit.Arbitrary.Sequent L)}
  (h : Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) p)
  (hx : ∀ (x : L), x ∈ xs → G x) (hr : Audit.Arbitrary.Available S rs) : Audit.Arbitrary.Hull S G p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.gather_supports`

[Proof](../../Audit/Arbitrary/Compactness.lean#L46) · [Axioms](../axiomas.txt#L1557) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.gather_supports.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop}
  (Γ : List L)
  (ih :
    ∀ (q : L),
      q ∈ Γ →
        ∃ xs rs,
          (∀ (x : L), x ∈ xs → G x) ∧
            Audit.Arbitrary.Available S rs ∧
              Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) q) :
  ∃ xs rs,
    (∀ (x : L), x ∈ xs → G x) ∧
      Audit.Arbitrary.Available S rs ∧
        ∀ (q : L), q ∈ Γ → Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) q
```

**Direct references** [`Arbitrary.fragment_mono`](Arbitrary.md#auditarbitraryfragment_mono)

### `Audit.Arbitrary.finite_support`

[Proof](../../Audit/Arbitrary/Compactness.lean#L65) · [Axioms](../axiomas.txt#L1558) · Parameters 5 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.finite_support.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L}
  (h : Audit.Arbitrary.Hull S G p) :
  ∃ xs rs,
    (∀ (x : L), x ∈ xs → G x) ∧
      Audit.Arbitrary.Available S rs ∧
        Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) p
```

**Direct references** [`Arbitrary.fragment_mono`](Arbitrary.md#auditarbitraryfragment_mono) · [`Arbitrary.gather_supports`](Arbitrary.md#auditarbitrarygather_supports)

### `Audit.Arbitrary.compactness`

[Proof](../../Audit/Arbitrary/Compactness.lean#L88) · [Axioms](../axiomas.txt#L1559) · Parameters 4 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.compactness.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  Audit.Arbitrary.Compatible S G F ↔
    ∀ (xs : List L) (rs : List (Audit.Arbitrary.Sequent L)) (q : L),
      (∀ (x : L), x ∈ xs → G x) →
        Audit.Arbitrary.Available S rs →
          F q → Audit.Arbitrary.Compatible (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) fun x => x = q
```

**Direct references** [`Arbitrary.finite_support`](Arbitrary.md#auditarbitraryfinite_support) · [`Arbitrary.fragment_sound`](Arbitrary.md#auditarbitraryfragment_sound)

### `Audit.Arbitrary.finite_obstruction`

[Proof](../../Audit/Arbitrary/Compactness.lean#L100) · [Axioms](../axiomas.txt#L1560) · Parameters 4 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.finite_obstruction.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  ¬Audit.Arbitrary.Compatible S G F ↔
    ∃ xs rs q,
      (∀ (x : L), x ∈ xs → G x) ∧
        Audit.Arbitrary.Available S rs ∧
          F q ∧ Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) q
```

**Direct references** [`Arbitrary.conflict_iff`](Arbitrary.md#auditarbitraryconflict_iff) · [`Arbitrary.finite_support`](Arbitrary.md#auditarbitraryfinite_support) · [`Arbitrary.fragment_sound`](Arbitrary.md#auditarbitraryfragment_sound)

## [Audit/Arbitrary/Interface.lean](../../Audit/Arbitrary/Interface.lean)

### `Audit.Arbitrary.visible_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L46) · [Axioms](../axiomas.txt#L1561) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.visible_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {X : Audit.Arbitrary.Row}
  {a : Audit.Arbitrary.Literal} :
  Audit.Arbitrary.visible S X a ↔
    ∀ (Y : Audit.Arbitrary.Row),
      Audit.Arbitrary.Realizes S Y → (∀ (b : Audit.Arbitrary.Literal), X b → Y b) → Y a
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.realizes_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L58) · [Axioms](../axiomas.txt#L1562) · Parameters 3 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.realizes_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {X : Audit.Arbitrary.Row} :
  Audit.Arbitrary.Realizes S X ↔ ∀ (a : Audit.Arbitrary.Literal), Audit.Arbitrary.visible S X a → X a
```

**Direct references** [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.realizes_moore`

[Proof](../../Audit/Arbitrary/Interface.lean#L64) · [Axioms](../axiomas.txt#L1563) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.realizes_moore.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Moore (Audit.Arbitrary.Realizes S)
```

**Direct references** [`Arbitrary.realizes_iff`](Arbitrary.md#auditarbitraryrealizes_iff) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.admits_rows`

[Proof](../../Audit/Arbitrary/Interface.lean#L69) · [Axioms](../axiomas.txt#L1564) · Parameters 4 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.admits_rows.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    ∃ N,
      Audit.Arbitrary.Realizes S (Audit.Arbitrary.row T N) ∧
        (∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), ¬T i c → N i c) ∧
          ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), K i c → N i c → ¬T i c
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.admits_congr`

[Proof](../../Audit/Arbitrary/Interface.lean#L83) · [Axioms](../axiomas.txt#L1565) · Parameters 7 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.admits_congr.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {R : Audit.Arbitrary.Language M}
  (h : ∀ (X : Audit.Arbitrary.Row), Audit.Arbitrary.Realizes S X ↔ Audit.Arbitrary.Realizes R X)
  (T K : Audit.Arbitrary.Table) : Audit.Arbitrary.Admits S T K ↔ Audit.Arbitrary.Admits R T K
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.regular_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L92) · [Axioms](../axiomas.txt#L1566) · Parameters 2 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.regular_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} :
  Audit.Arbitrary.Regular S ↔
    ∀ (Γ : List L) (p : L), S.derives Γ p ↔ Audit.Arbitrary.Hull S (fun x => x ∈ Γ) p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.instance_regular_of`

[Proof](../../Audit/Arbitrary/Interface.lean#L102) · [Axioms](../axiomas.txt#L1567) · Parameters 3 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.instance_regular_of.{u} {R : Audit.Existence.Logic} (ht : Audit.Modal.Tarski R)
  (he :
    ∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
      ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.holds_conj`](General.md#auditmodalholds_conj)

### `Audit.Arbitrary.instance_regular`

[Proof](../../Audit/Arbitrary/Interface.lean#L123) · [Axioms](../axiomas.txt#L1568) · Parameters 2 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.instance_regular.{u} {R : Audit.Existence.Logic} (h : Audit.Modal.System R) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Arbitrary.instance_regular_of`](Arbitrary.md#auditarbitraryinstance_regular_of) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension)

### `Audit.Arbitrary.literal_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L129) · [Axioms](../axiomas.txt#L1569) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.literal_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) (Γ : List Audit.Arbitrary.Literal) (a : Audit.Arbitrary.Literal) :
  S.derives (List.map (Audit.Arbitrary.form S) Γ) (Audit.Arbitrary.form S a) ↔
    ∀ (X : Audit.Arbitrary.Row),
      Audit.Arbitrary.Realizes S X → (∀ (b : Audit.Arbitrary.Literal), b ∈ Γ → X b) → X a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.literals_complete`

[Proof](../../Audit/Arbitrary/Interface.lean#L151) · [Axioms](../axiomas.txt#L1570) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.literals_complete (a : Audit.Arbitrary.Literal) : a ∈ Audit.Arbitrary.literals
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.literals_size`

[Proof](../../Audit/Arbitrary/Interface.lean#L155) · [Axioms](../axiomas.txt#L1571) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.literals_size : Audit.Arbitrary.literals.Nodup ∧ Audit.Arbitrary.literals.length = 12
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.mem_listing`

[Proof](../../Audit/Arbitrary/Interface.lean#L162) · [Axioms](../axiomas.txt#L1572) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.mem_listing {X : Audit.Arbitrary.Row} {a : Audit.Arbitrary.Literal} :
  a ∈ Audit.Arbitrary.listing X ↔ X a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.listing_test`

[Proof](../../Audit/Arbitrary/Interface.lean#L165) · [Axioms](../axiomas.txt#L1573) · Parameters 4 · Proof parameters 1 · Transitive theorems 7

```lean
Audit.Arbitrary.listing_test.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Realizes S X ↔
    ∀ (b : Audit.Arbitrary.Literal),
      S.derives (List.map (Audit.Arbitrary.form S) (Audit.Arbitrary.listing X)) (Audit.Arbitrary.form S b) →
        X b
```

**Direct references** [`Arbitrary.literal_iff`](Arbitrary.md#auditarbitraryliteral_iff)

### `Audit.Arbitrary.literal_equivalence`

[Proof](../../Audit/Arbitrary/Interface.lean#L169) · [Axioms](../axiomas.txt#L1574) · Parameters 6 · Proof parameters 2 · Transitive theorems 8

```lean
Audit.Arbitrary.literal_equivalence.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {R : Audit.Arbitrary.Language M} (hs : Audit.Arbitrary.Regular S) (hr : Audit.Arbitrary.Regular R) :
  (∀ (X : Audit.Arbitrary.Row), Audit.Arbitrary.Realizes S X ↔ Audit.Arbitrary.Realizes R X) ↔
    ∀ (Γ : List Audit.Arbitrary.Literal) (a : Audit.Arbitrary.Literal),
      S.derives (List.map (Audit.Arbitrary.form S) Γ) (Audit.Arbitrary.form S a) ↔
        R.derives (List.map (Audit.Arbitrary.form R) Γ) (Audit.Arbitrary.form R a)
```

**Direct references** [`Arbitrary.listing_test`](Arbitrary.md#auditarbitrarylisting_test) · [`Arbitrary.literal_iff`](Arbitrary.md#auditarbitraryliteral_iff)

## [Audit/Arbitrary/Representation.lean](../../Audit/Arbitrary/Representation.lean)

### `Audit.Arbitrary.form_down`

[Proof](../../Audit/Arbitrary/Representation.lean#L20) · [Axioms](../axiomas.txt#L1575) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.form_down.{u} (R : Audit.Existence.Logic) (a : Audit.Arbitrary.Literal) :
  (Audit.Arbitrary.form (Audit.Arbitrary.instanceOf R) a).down = Audit.Arbitrary.statement a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.signs_iff`

[Proof](../../Audit/Arbitrary/Representation.lean#L26) · [Axioms](../axiomas.txt#L1576) · Parameters 4 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.signs_iff {W : Type} (M : Audit.Modal.Model W Audit.Argument.Comparison) (w : W)
  (a : Audit.Arbitrary.Literal) :
  Audit.Modal.Holds M w (Audit.Arbitrary.statement a) ↔ Audit.Arbitrary.signs M a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.closed_point`

[Proof](../../Audit/Arbitrary/Representation.lean#L29) · [Axioms](../axiomas.txt#L1577) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.closed_point.{u} {W : Type} {R : Audit.Existence.Logic}
  {M : Audit.Modal.Model W Audit.Argument.Comparison} (h : Audit.Modal.SoundIn R M) (w : W) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) fun p => Audit.Modal.Holds M w p.down
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.realizes_point`

[Proof](../../Audit/Arbitrary/Representation.lean#L38) · [Axioms](../axiomas.txt#L1578) · Parameters 4 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.realizes_point.{u} {W : Type} {R : Audit.Existence.Logic}
  {M : Audit.Modal.Model W Audit.Argument.Comparison} (h : Audit.Modal.SoundIn R M) :
  Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf R) (Audit.Arbitrary.signs M)
```

**Direct references** [`Arbitrary.closed_point`](Arbitrary.md#auditarbitraryclosed_point) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.signs_iff`](Arbitrary.md#auditarbitrarysigns_iff)

### `Audit.Arbitrary.signs_display`

[Proof](../../Audit/Arbitrary/Representation.lean#L51) · [Axioms](../axiomas.txt#L1579) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.signs_display (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.signs (Audit.Arbitrary.display X) = X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.canonical_extends`

[Proof](../../Audit/Arbitrary/Representation.lean#L61) · [Axioms](../axiomas.txt#L1580) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.canonical_extends (C : Audit.Arbitrary.Row → Prop)
  ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
  ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄ (h : Audit.Modal.Entails Γ p) :
  Audit.Arbitrary.canonical C Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.canonical_regular`

[Proof](../../Audit/Arbitrary/Representation.lean#L64) · [Axioms](../axiomas.txt#L1581) · Parameters 1 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.canonical_regular.{u} (C : Audit.Arbitrary.Row → Prop) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical C))
```

**Direct references** [`Arbitrary.canonical_extends`](Arbitrary.md#auditarbitrarycanonical_extends) · [`Arbitrary.instance_regular_of`](Arbitrary.md#auditarbitraryinstance_regular_of) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Moore.top`

[Proof](../../Audit/Arbitrary/Representation.lean#L67) · [Axioms](../axiomas.txt#L1582) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Moore.top {C : Audit.Arbitrary.Row → Prop} (hc : Audit.Arbitrary.Moore C) : C fun x => True
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.canonical_modal`

[Proof](../../Audit/Arbitrary/Representation.lean#L70) · [Axioms](../axiomas.txt#L1583) · Parameters 2 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.canonical_modal {C : Audit.Arbitrary.Row → Prop} (hc : Audit.Arbitrary.Moore C) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.canonical C) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.canonical C)
```

**Direct references** [`Arbitrary.Moore.top`](Arbitrary.md#auditarbitrarymooretop) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display) · [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Arbitrary.canonical_literal`

[Proof](../../Audit/Arbitrary/Representation.lean#L86) · [Axioms](../axiomas.txt#L1584) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.canonical_literal (C : Audit.Arbitrary.Row → Prop) (Γ : List Audit.Arbitrary.Literal)
  (a : Audit.Arbitrary.Literal) :
  Audit.Arbitrary.canonical C (List.map Audit.Arbitrary.statement Γ) (Audit.Arbitrary.statement a) ↔
    ∀ (Y : Audit.Arbitrary.Row), C Y → (∀ (b : Audit.Arbitrary.Literal), b ∈ Γ → Y b) → Y a
```

**Direct references** [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display) · [`Arbitrary.signs_iff`](Arbitrary.md#auditarbitrarysigns_iff)

### `Audit.Arbitrary.canonical_iff`

[Proof](../../Audit/Arbitrary/Representation.lean#L106) · [Axioms](../axiomas.txt#L1585) · Parameters 3 · Proof parameters 1 · Transitive theorems 21

```lean
Audit.Arbitrary.canonical_iff.{u} {C : Audit.Arbitrary.Row → Prop} {X : Audit.Arbitrary.Row}
  (hc : Audit.Arbitrary.Moore C) :
  Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical C)) X ↔ C X
```

**Direct references** [`Arbitrary.canonical_literal`](Arbitrary.md#auditarbitrarycanonical_literal) · [`Arbitrary.canonical_regular`](Arbitrary.md#auditarbitrarycanonical_regular) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.listing_test`](Arbitrary.md#auditarbitrarylisting_test) · [`Arbitrary.mem_listing`](Arbitrary.md#auditarbitrarymem_listing) · [`Arbitrary.realizes_point`](Arbitrary.md#auditarbitraryrealizes_point) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

### `Audit.Arbitrary.representation_iff`

[Proof](../../Audit/Arbitrary/Representation.lean#L133) · [Axioms](../axiomas.txt#L1586) · Parameters 1 · Proof parameters 0 · Transitive theorems 28

```lean
Audit.Arbitrary.representation_iff.{u} (C : Audit.Arbitrary.Row → Prop) :
  Audit.Arbitrary.Moore C ↔
    ∃ R,
      Audit.Modal.Tarski R ∧
        (∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
            ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p) ∧
          Audit.Modal.Paraconsistent R ∧
            Audit.Modal.DistinguishesPossibility R ∧
              ∀ (X : Audit.Arbitrary.Row), Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf R) X ↔ C X
```

**Direct references** [`Arbitrary.canonical_extends`](Arbitrary.md#auditarbitrarycanonical_extends) · [`Arbitrary.canonical_iff`](Arbitrary.md#auditarbitrarycanonical_iff) · [`Arbitrary.canonical_modal`](Arbitrary.md#auditarbitrarycanonical_modal) · [`Arbitrary.realizes_moore`](Arbitrary.md#auditarbitraryrealizes_moore) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.eliminate_hidden`

[Proof](../../Audit/Arbitrary/Representation.lean#L147) · [Axioms](../axiomas.txt#L1587) · Parameters 2 · Proof parameters 0 · Transitive theorems 31

```lean
Audit.Arbitrary.eliminate_hidden.{u, v} {L : Type u} (S : Audit.Arbitrary.Language L) :
  ∃ R,
    Audit.Modal.Tarski R ∧
      (∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
          ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p) ∧
        Audit.Modal.Paraconsistent R ∧
          Audit.Modal.DistinguishesPossibility R ∧
            (∀ (X : Audit.Arbitrary.Row),
                Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf R) X ↔ Audit.Arbitrary.Realizes S X) ∧
              ∀ (T K : Audit.Arbitrary.Table),
                Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K ↔ Audit.Arbitrary.Admits S T K
```

**Direct references** [`Arbitrary.admits_congr`](Arbitrary.md#auditarbitraryadmits_congr) · [`Arbitrary.realizes_moore`](Arbitrary.md#auditarbitraryrealizes_moore) · [`Arbitrary.representation_iff`](Arbitrary.md#auditarbitraryrepresentation_iff)
