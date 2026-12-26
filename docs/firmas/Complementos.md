# Firmas de Complementos

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

Lean registra estas declaraciones como teoremas con ubicación propia. Una proyección recupera un campo ya incluido en una estructura. Su tipo indica qué instancia hace falta. El lema local se declara dentro de otra prueba.

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Arbitrary.lean](../../Audit/Arbitrary.lean)

### `Audit.Arbitrary.Reading.equality`

[Proyección](../../Audit/Arbitrary.lean#L33) · [Axiomas](../axiomas.txt#L1512) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Arbitrary.Reading.equality.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (self : Audit.Arbitrary.Reading S d) (i : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  d (S.eqAt i c) ↔ Audit.Article.comparisonAt (Audit.Article.oracle i) c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Arbitrary.Reading.objection`

[Proyección](../../Audit/Arbitrary.lean#L34) · [Axiomas](../axiomas.txt#L1513) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Arbitrary.Reading.objection.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (self : Audit.Arbitrary.Reading S d) (i : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  ¬Audit.Article.comparisonAt (Audit.Article.oracle i) c → d (S.neg (S.eqAt i c))
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Arbitrary.Reading.project`

[Proyección](../../Audit/Arbitrary.lean#L35) · [Axiomas](../axiomas.txt#L1514) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Arbitrary.Reading.project.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (self : Audit.Arbitrary.Reading S d) (p q : L) : d (S.conj p q) → d p ∧ d q
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Arbitrary.Reading.correct`

[Proyección](../../Audit/Arbitrary.lean#L36) · [Axiomas](../axiomas.txt#L1515) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Arbitrary.Reading.correct.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (self : Audit.Arbitrary.Reading S d) ⦃Γ : List L⦄ ⦃p : L⦄ : S.derives Γ p → (∀ (q : L), q ∈ Γ → d q) → d p
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Compiler/Bounds.lean](../../Audit/Compiler/Bounds.lean)

### `Audit.Compiler.Bound.mono`

[Proyección](../../Audit/Compiler/Bounds.lean#L41) · [Axiomas](../axiomas.txt#L1516) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.Bound.mono (self : Audit.Compiler.Bound) {i j : Nat} : i ≤ j → self.val i ≤ self.val j
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.Bound.poly`

[Proyección](../../Audit/Compiler/Bounds.lean#L42) · [Axiomas](../axiomas.txt#L1517) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.Bound.poly (self : Audit.Compiler.Bound) : ∃ p, ∀ (n : Nat), self.val n ≤ p.eval n
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Modal/Systems.lean](../../Audit/Modal/Systems.lean)

### `Audit.Modal.Tarski.assumption`

[Proyección](../../Audit/Modal/Systems.lean#L22) · [Axiomas](../axiomas.txt#L1518) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Modal.Tarski.assumption {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.Tarski R)
  ⦃Γ : List (Audit.Modal.Formula α)⦄ ⦃p : Audit.Modal.Formula α⦄ : p ∈ Γ → R Γ p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Tarski.weakening`

[Proyección](../../Audit/Modal/Systems.lean#L23) · [Axiomas](../axiomas.txt#L1519) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Modal.Tarski.weakening {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.Tarski R)
  ⦃Γ Δ : List (Audit.Modal.Formula α)⦄ ⦃p : Audit.Modal.Formula α⦄ : Γ ⊆ Δ → R Γ p → R Δ p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Tarski.cut`

[Proyección](../../Audit/Modal/Systems.lean#L24) · [Axiomas](../axiomas.txt#L1520) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Modal.Tarski.cut {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.Tarski R)
  ⦃Γ Δ : List (Audit.Modal.Formula α)⦄ ⦃p : Audit.Modal.Formula α⦄ :
  (∀ (q : Audit.Modal.Formula α), q ∈ Δ → R Γ q) → R Δ p → R Γ p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.System.consequence`

[Proyección](../../Audit/Modal/Systems.lean#L28) · [Axiomas](../axiomas.txt#L1521) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.System.consequence {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.System R) :
  Audit.Modal.Tarski R
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.System.substitution`

[Proyección](../../Audit/Modal/Systems.lean#L29) · [Axiomas](../axiomas.txt#L1522) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.System.substitution {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.System R) :
  Audit.Modal.Substitution R
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.System.extension`

[Proyección](../../Audit/Modal/Systems.lean#L30) · [Axiomas](../axiomas.txt#L1523) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Modal.System.extension {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.System R)
  ⦃Γ : List (Audit.Modal.Formula α)⦄ ⦃p : Audit.Modal.Formula α⦄ : Audit.Modal.Entails Γ p → R Γ p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.System.nonexplosive`

[Proyección](../../Audit/Modal/Systems.lean#L31) · [Axiomas](../axiomas.txt#L1524) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.System.nonexplosive {α : Type} {R : Audit.Modal.Relation α} (self : Audit.Modal.System R) :
  Audit.Modal.Paraconsistent R
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Reduction/Method.lean](../../Audit/Reduction/Method.lean)

### `Audit.Reduction.CommonFacts.representation`

[Proyección](../../Audit/Reduction/Method.lean#L16) · [Axiomas](../axiomas.txt#L1525) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.representation {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) (M : Audit.Machine.Program) :
  Audit.Universal.decode (Audit.Universal.code M) = M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.CommonFacts.enumeration`

[Proyección](../../Audit/Reduction/Method.lean#L17) · [Axiomas](../axiomas.txt#L1526) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.enumeration {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) (p : Audit.Separation.Plan) :
  Audit.Separation.enumerate (Audit.Separation.index p) = p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.CommonFacts.query`

[Proyección](../../Audit/Reduction/Method.lean#L18) · [Axiomas](../axiomas.txt#L1527) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.query {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) (w : Audit.Machine.Word) :
  (Audit.Machine.det [Audit.Machine.Instr.reply] O w 1).out = Option.some (O w)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.CommonFacts.simulation`

[Proyección](../../Audit/Reduction/Method.lean#L19) · [Axiomas](../axiomas.txt#L1528) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.simulation {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) : Audit.Universal.Simulates D q O O
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.CommonFacts.lower`

[Proyección](../../Audit/Reduction/Method.lean#L20) · [Axiomas](../axiomas.txt#L1529) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.lower {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.NPWith O)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.CommonFacts.upper`

[Proyección](../../Audit/Reduction/Method.lean#L21) · [Axiomas](../axiomas.txt#L1530) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.upper {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) :
  Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.PSPACEWith O)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.CommonFacts.guess`

[Proyección](../../Audit/Reduction/Method.lean#L22) · [Axiomas](../axiomas.txt#L1531) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.CommonFacts.guess {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (self : Audit.Reduction.CommonFacts D q O) :
  Audit.Machine.NTime O (Audit.Reduction.U O) Audit.Reduction.unaryProgram Audit.Reduction.unaryClock
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.unary_change.zero_unary_false`

[Resultado local](../../Audit/Reduction/Method.lean#L86) · [Axiomas](../axiomas.txt#L1532) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.unary_change.zero_unary_false : ¬Audit.Reduction.U Audit.Machine.empty []
```

**Citas directas** [`Reduction.unary_zero`](Reduction.md#auditreductionunary_zero)
