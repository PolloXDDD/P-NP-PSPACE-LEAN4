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
