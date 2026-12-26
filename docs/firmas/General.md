# Firmas de General

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Arbitrary.lean](../../Audit/Arbitrary.lean)

### `Audit.Arbitrary.designated_context`

[Prueba](../../Audit/Arbitrary.lean#L41) · [Axiomas](../axiomas.txt#L1) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 401

```lean
Audit.Arbitrary.designated_context.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (h : Audit.Arbitrary.Reading S d) (q : L) : q ∈ Audit.Arbitrary.context S → d q
```

**Citas directas** [`Arbitrary.Reading.equality`](Complementos.md#auditarbitraryreadingequality) · [`Arbitrary.Reading.objection`](Complementos.md#auditarbitraryreadingobjection) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Arbitrary.sound_result`

[Prueba](../../Audit/Arbitrary.lean#L49) · [Axiomas](../axiomas.txt#L2) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 404

```lean
Audit.Arbitrary.sound_result.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop}
  (h : Audit.Arbitrary.Reading S d)
  (proof : S.derives (Audit.Arbitrary.context S) (Audit.Arbitrary.result S)) :
  Audit.Article.ordinaryConclusion
```

**Citas directas** [`Arbitrary.Reading.correct`](Complementos.md#auditarbitraryreadingcorrect) · [`Arbitrary.Reading.equality`](Complementos.md#auditarbitraryreadingequality) · [`Arbitrary.Reading.project`](Complementos.md#auditarbitraryreadingproject) · [`Arbitrary.designated_context`](General.md#auditarbitrarydesignated_context)

### `Audit.Arbitrary.instance_nonexplosive`

[Prueba](../../Audit/Arbitrary.lean#L69) · [Axiomas](../axiomas.txt#L3) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Arbitrary.instance_nonexplosive.{u} {R : Audit.Existence.Logic} (h : Audit.Modal.Paraconsistent R) :
  Audit.Arbitrary.NonExplosive (Audit.Arbitrary.instanceOf R)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Arbitrary.unknown_exists`

[Prueba](../../Audit/Arbitrary.lean#L74) · [Axiomas](../axiomas.txt#L4) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 37

```lean
Audit.Arbitrary.unknown_exists.{u} : Audit.Arbitrary.ExistsBare
```

**Citas directas** [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Existence.some_system`](General.md#auditexistencesome_system)

### `Audit.Arbitrary.instance_reading`

[Prueba](../../Audit/Arbitrary.lean#L78) · [Axiomas](../axiomas.txt#L5) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Arbitrary.instance_reading.{u} {R : Audit.Existence.Logic} (h : Audit.Existence.Faithful R) :
  Audit.Arbitrary.Reading (Audit.Arbitrary.instanceOf R) fun p =>
    Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty p.down
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Arbitrary.unknown_iff`

[Prueba](../../Audit/Arbitrary.lean#L90) · [Axiomas](../axiomas.txt#L6) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 462

```lean
Audit.Arbitrary.unknown_iff.{u} : Audit.Arbitrary.ExistsFaithful ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.instance_reading`](General.md#auditarbitraryinstance_reading) · [`Arbitrary.sound_result`](General.md#auditarbitrarysound_result) · [`Existence.minimal_faithful_iff`](General.md#auditexistenceminimal_faithful_iff)

### `Audit.Arbitrary.unknown_iff_tqbf`

[Prueba](../../Audit/Arbitrary.lean#L98) · [Axiomas](../axiomas.txt#L7) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 475

```lean
Audit.Arbitrary.unknown_iff_tqbf.{u} : Audit.Arbitrary.ExistsFaithful ↔ Audit.Machine.P Audit.QBF.TQBF
```

**Citas directas** [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf)

## [Audit/Argument.lean](../../Audit/Argument.lean)

### `Audit.Argument.triangle_universal`

[Prueba](../../Audit/Argument.lean#L34) · [Axiomas](../axiomas.txt#L8) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Argument.triangle_universal : Audit.Modal.Universal Audit.Argument.triangle
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Argument.three_distinct`

[Prueba](../../Audit/Argument.lean#L35) · [Axiomas](../axiomas.txt#L9) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Argument.three_distinct :
  Audit.Argument.triangle.name Audit.Modal.World.ordinary ≠
      Audit.Argument.triangle.name Audit.Modal.World.A ∧
    Audit.Argument.triangle.name Audit.Modal.World.ordinary ≠
        Audit.Argument.triangle.name Audit.Modal.World.B ∧
      Audit.Argument.triangle.name Audit.Modal.World.A ≠ Audit.Argument.triangle.name Audit.Modal.World.B
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Argument.choose_A`

[Prueba](../../Audit/Argument.lean#L47) · [Axiomas](../axiomas.txt#L10) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Argument.choose_A :
  Audit.Modal.Entails Audit.Argument.barrier
    (Audit.Argument.equality Audit.Modal.World.A Audit.Argument.Comparison.np)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Argument.choose_B`

[Prueba](../../Audit/Argument.lean#L48) · [Axiomas](../axiomas.txt#L11) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Argument.choose_B :
  Audit.Modal.Entails Audit.Argument.barrier
    (Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Argument.choose_equality`

[Prueba](../../Audit/Argument.lean#L50) · [Axiomas](../axiomas.txt#L12) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Argument.choose_equality (c : Audit.Argument.Comparison) :
  Audit.Modal.Entails Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.A c)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Argument.free_ground`

[Prueba](../../Audit/Argument.lean#L55) · [Axiomas](../axiomas.txt#L13) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Argument.free_ground (g : Audit.Argument.Comparison → Audit.Modal.Value) (a : Audit.Modal.Value)
  (ha : a.pos) (w : Audit.Modal.World) :
  Audit.Modal.Models (Audit.Argument.exampleModel g a) w Audit.Argument.premises
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Argument.counter_bivalent`

[Prueba](../../Audit/Argument.lean#L62) · [Axiomas](../axiomas.txt#L14) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Argument.counter_bivalent : Audit.Modal.Bivalent Audit.Argument.classicalCounter
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Argument.coexistence`

[Prueba](../../Audit/Argument.lean#L66) · [Axiomas](../axiomas.txt#L15) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Argument.coexistence :
  (∀ (w : Audit.Modal.World),
      Audit.Modal.Models Audit.Argument.classicalCounter w Audit.Argument.premises) ∧
    ∀ (w : Audit.Modal.World) (p : Audit.Argument.Statement),
      ¬(Audit.Modal.Holds Audit.Argument.classicalCounter w p ∧
          Audit.Modal.Holds Audit.Argument.classicalCounter w (Audit.Modal.Formula.neg p))
```

**Citas directas** [`Argument.counter_bivalent`](General.md#auditargumentcounter_bivalent) · [`Argument.free_ground`](General.md#auditargumentfree_ground) · [`Modal.no_glut`](Modal.md#auditmodalno_glut)

### `Audit.Argument.possibilities`

[Prueba](../../Audit/Argument.lean#L72) · [Axiomas](../axiomas.txt#L16) · Parámetros externos 6 · De prueba 3 · Teoremas en el cierre 3

```lean
Audit.Argument.possibilities {W : Type} (M : Audit.Modal.Model W Audit.Argument.Comparison) (w : W)
  (hA : M.rel (M.name Audit.Modal.World.ordinary) (M.name Audit.Modal.World.A))
  (hB : M.rel (M.name Audit.Modal.World.ordinary) (M.name Audit.Modal.World.B))
  (h : Audit.Modal.Models M w Audit.Argument.premises) :
  Audit.Modal.Holds M w (Audit.Argument.possible Audit.Argument.Comparison.np) ∧
    Audit.Modal.Holds M w (Audit.Argument.possibleNeg Audit.Argument.Comparison.np) ∧
      Audit.Modal.Holds M w (Audit.Argument.possible Audit.Argument.Comparison.space)
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.holds_at`](General.md#auditmodalholds_at) · [`Modal.holds_dia`](General.md#auditmodalholds_dia)

### `Audit.Argument.first_step_fails`

[Prueba](../../Audit/Argument.lean#L82) · [Axiomas](../axiomas.txt#L17) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Argument.first_step_fails :
  ¬Audit.Modal.Entails Audit.Argument.barrier
      (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Argument.coexistence`](General.md#auditargumentcoexistence) · [`Modal.models_cons`](General.md#auditmodalmodels_cons)

### `Audit.Argument.conclusion_fails`

[Prueba](../../Audit/Argument.lean#L85) · [Axiomas](../axiomas.txt#L18) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Argument.conclusion_fails (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Entails Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.coexistence`](General.md#auditargumentcoexistence)

### `Audit.Argument.joint_conclusion_fails`

[Prueba](../../Audit/Argument.lean#L88) · [Axiomas](../axiomas.txt#L19) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Argument.joint_conclusion_fails : ¬Audit.Modal.Entails Audit.Argument.premises Audit.Argument.goal
```

**Citas directas** [`Argument.conclusion_fails`](General.md#auditargumentconclusion_fails) · [`Modal.holds_conj`](General.md#auditmodalholds_conj)

### `Audit.Argument.equivalence_fails`

[Prueba](../../Audit/Argument.lean#L91) · [Axiomas](../axiomas.txt#L20) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Argument.equivalence_fails (c : Audit.Argument.Comparison) :
  ¬Audit.Argument.transfer Audit.Modal.World.A c
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Argument.conclusion_fails`](General.md#auditargumentconclusion_fails) · [`Modal.models_cons`](General.md#auditmodalmodels_cons)

### `Audit.Argument.material_equivalence_fails`

[Prueba](../../Audit/Argument.lean#L95) · [Axiomas](../axiomas.txt#L21) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Argument.material_equivalence_fails (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Entails Audit.Argument.premises
      (Audit.Modal.bicond (Audit.Argument.equality Audit.Modal.World.A c)
        (Audit.Argument.equality Audit.Modal.World.ordinary c))
```

**Citas directas** [`Argument.coexistence`](General.md#auditargumentcoexistence) · [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Modal.holds_disj`](General.md#auditmodalholds_disj)

### `Audit.Argument.even_with_contradiction`

[Prueba](../../Audit/Argument.lean#L101) · [Axiomas](../axiomas.txt#L22) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Argument.even_with_contradiction (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Entails (Audit.Argument.separation Audit.Modal.World.A c :: Audit.Argument.premises)
      (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.free_ground`](General.md#auditargumentfree_ground) · [`Modal.models_cons`](General.md#auditmodalmodels_cons)

### `Audit.Argument.no_negative_transfer`

[Prueba](../../Audit/Argument.lean#L106) · [Axiomas](../axiomas.txt#L23) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Argument.no_negative_transfer (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Entails Audit.Argument.premises (Audit.Argument.separation Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.free_ground`](General.md#auditargumentfree_ground)

### `Audit.Argument.strong_counter`

[Prueba](../../Audit/Argument.lean#L115) · [Axiomas](../axiomas.txt#L24) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Argument.strong_counter (c : Audit.Argument.Comparison) :
  ∃ M,
    Audit.Modal.Universal M.toFrame ∧
      M.name = id ∧
        (∀ (w : Audit.Modal.World), Audit.Modal.Models M w (Audit.Argument.strengthened c)) ∧
          ∀ (w : Audit.Modal.World),
            ¬Audit.Modal.Holds M w (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.free_ground`](General.md#auditargumentfree_ground) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Modal.holds_dia`](General.md#auditmodalholds_dia) · [`Modal.models_cons`](General.md#auditmodalmodels_cons)

### `Audit.Argument.strong_failure`

[Prueba](../../Audit/Argument.lean#L128) · [Axiomas](../axiomas.txt#L25) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Argument.strong_failure (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Entails (Audit.Argument.strengthened c)
      (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.strong_counter`](General.md#auditargumentstrong_counter)

## [Audit/Article.lean](../../Audit/Article.lean)

### `Audit.Article.concrete_bivalent`

[Prueba](../../Audit/Article.lean#L27) · [Axiomas](../axiomas.txt#L26) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.concrete_bivalent : Audit.Modal.Bivalent Audit.Article.concrete
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.concrete_universal`

[Prueba](../../Audit/Article.lean#L28) · [Axiomas](../axiomas.txt#L27) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.concrete_universal : Audit.Modal.Universal Audit.Article.concrete.toFrame
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.equality_spec`

[Prueba](../../Audit/Article.lean#L32) · [Axiomas](../axiomas.txt#L28) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.equality_spec {O : Audit.Machine.Oracle} (w : Audit.Modal.World)
  (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Argument.equality w c) ↔
    Audit.Article.comparisonAt (Audit.Article.oracle w) c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.separation_spec`

[Prueba](../../Audit/Article.lean#L35) · [Axiomas](../axiomas.txt#L29) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.separation_spec {O : Audit.Machine.Oracle} (w : Audit.Modal.World)
  (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Argument.separation w c) ↔
    ¬Audit.Article.comparisonAt (Audit.Article.oracle w) c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.possible_spec`

[Prueba](../../Audit/Article.lean#L38) · [Axiomas](../axiomas.txt#L30) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.possible_spec {O : Audit.Machine.Oracle} (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Argument.possible c) ↔
    ∃ U, Audit.Article.comparisonAt U c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.possibleNeg_spec`

[Prueba](../../Audit/Article.lean#L42) · [Axiomas](../axiomas.txt#L31) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.possibleNeg_spec {O : Audit.Machine.Oracle} (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Argument.possibleNeg c) ↔
    ∃ U, ¬Audit.Article.comparisonAt U c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.necessary_spec`

[Prueba](../../Audit/Article.lean#L46) · [Axiomas](../axiomas.txt#L32) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.necessary_spec {O : Audit.Machine.Oracle} (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).box ↔
    ∀ (U : Audit.Machine.Oracle), Audit.Article.comparisonAt U c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.distinct_oracles`

[Prueba](../../Audit/Article.lean#L50) · [Axiomas](../axiomas.txt#L33) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Article.distinct_oracles : Audit.QBF.A ≠ Audit.Separation.B
```

**Citas directas** [`QBF.nil_not_tqbf`](General.md#auditqbfnil_not_tqbf) · [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`Separation.B_nil`](Separation.md#auditseparationb_nil)

### `Audit.Article.B_nonempty`

[Prueba](../../Audit/Article.lean#L57) · [Axiomas](../axiomas.txt#L34) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Article.B_nonempty : Audit.Separation.B ≠ Audit.Machine.empty
```

**Citas directas** [`Separation.B_nil`](Separation.md#auditseparationb_nil)

### `Audit.Article.named_distinct`

[Prueba](../../Audit/Article.lean#L60) · [Axiomas](../axiomas.txt#L35) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 11

```lean
Audit.Article.named_distinct (i j : Audit.Modal.World)
  (h : Audit.Article.oracle i = Audit.Article.oracle j) : i = j
```

**Citas directas** [`Article.B_nonempty`](General.md#auditarticleb_nonempty) · [`Article.distinct_oracles`](General.md#auditarticledistinct_oracles) · [`QBF.A_nonempty`](General.md#auditqbfa_nonempty)

### `Audit.Article.concrete_B`

[Prueba](../../Audit/Article.lean#L65) · [Axiomas](../axiomas.txt#L36) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Article.concrete_B {O : Audit.Machine.Oracle} :
  Audit.Modal.Holds Audit.Article.concrete O
    (Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Citas directas** [`Article.separation_spec`](General.md#auditarticleseparation_spec) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Article.no_B_equality`

[Prueba](../../Audit/Article.lean#L68) · [Axiomas](../axiomas.txt#L37) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Article.no_B_equality {O : Audit.Machine.Oracle} :
  ¬Audit.Modal.Holds Audit.Article.concrete O
      (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Citas directas** [`Article.equality_spec`](General.md#auditarticleequality_spec) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Article.barrier_spec`

[Prueba](../../Audit/Article.lean#L86) · [Axiomas](../axiomas.txt#L38) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Article.barrier_spec {O : Audit.Machine.Oracle} :
  Audit.Modal.Models Audit.Article.concrete O Audit.Argument.barrier ↔ Audit.Article.barrierClaim
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.premises_spec`

[Prueba](../../Audit/Article.lean#L90) · [Axiomas](../axiomas.txt#L39) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 49

```lean
Audit.Article.premises_spec {O : Audit.Machine.Oracle} :
  Audit.Modal.Models Audit.Article.concrete O Audit.Argument.premises ↔ Audit.Article.collapseAtA
```

**Citas directas** [`Article.barrier_spec`](General.md#auditarticlebarrier_spec) · [`Article.equality_spec`](General.md#auditarticleequality_spec) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Article.conclusion_spec`

[Prueba](../../Audit/Article.lean#L94) · [Axiomas](../axiomas.txt#L40) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Article.conclusion_spec {O : Audit.Machine.Oracle} :
  Audit.Modal.Holds Audit.Article.concrete O
      (Audit.Modal.Formula.conj
        (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
        (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.space)) ↔
    Audit.Article.ordinaryConclusion
```

**Citas directas** [`Article.equality_spec`](General.md#auditarticleequality_spec) · [`Modal.holds_conj`](General.md#auditmodalholds_conj)

### `Audit.Article.conclusion_chain`

[Prueba](../../Audit/Article.lean#L100) · [Axiomas](../axiomas.txt#L41) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Article.conclusion_chain :
  Audit.Article.ordinaryConclusion ↔
    Audit.Machine.P = Audit.Machine.NP ∧ Audit.Machine.NP = Audit.Machine.PSPACE
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Article.independent_results`

[Prueba](../../Audit/Article.lean#L105) · [Axiomas](../axiomas.txt#L42) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 81

```lean
Audit.Article.independent_results :
  Audit.Machine.PWith Audit.QBF.A Audit.QBF.SAT ∧
    Audit.Machine.PWith Audit.QBF.A Audit.QBF.TQBF ∧
      Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.NPWith Audit.Separation.B ∧
        Audit.QBF.A ≠ Audit.Separation.B ∧
          ¬Audit.Machine.SameAcceptance Audit.QBF.A ∧ ¬Audit.Machine.SameBehavior Audit.QBF.A
```

**Citas directas** [`Article.distinct_oracles`](General.md#auditarticledistinct_oracles) · [`QBF.acceptance_changes`](General.md#auditqbfacceptance_changes) · [`QBF.behavior_changes`](General.md#auditqbfbehavior_changes) · [`QBF.sat_in_P_A`](General.md#auditqbfsat_in_p_a) · [`QBF.tqbf_in_P_A`](General.md#auditqbftqbf_in_p_a) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Article.B_transfer_price`

[Prueba](../../Audit/Article.lean#L112) · [Axiomas](../axiomas.txt#L43) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Article.B_transfer_price :
  (Audit.Article.comparisonAt Audit.Separation.B Audit.Argument.Comparison.np ↔
      Audit.Article.comparisonAt Audit.Machine.empty Audit.Argument.Comparison.np) ↔
    Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Article.simulation_needs_decider`

[Prueba](../../Audit/Article.lean#L119) · [Axiomas](../axiomas.txt#L44) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Article.simulation_needs_decider {O : Audit.Machine.Oracle}
  (h : Audit.Machine.Included (Audit.Machine.PWith O) Audit.Machine.P) :
  Audit.Machine.P (Audit.Machine.language O)
```

**Citas directas** [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p)

### `Audit.Article.diagonal_not_decidable`

[Prueba](../../Audit/Article.lean#L131) · [Axiomas](../axiomas.txt#L45) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Article.diagonal_not_decidable :
  ¬Audit.Article.DecidableByProgram (Audit.Machine.language Audit.Article.diagonal)
```

**Citas directas** [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index)

### `Audit.Article.no_uniform_removal`

[Prueba](../../Audit/Article.lean#L143) · [Axiomas](../axiomas.txt#L46) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Article.no_uniform_removal :
  ¬∀ (O : Audit.Machine.Oracle), Audit.Machine.Included (Audit.Machine.PWith O) Audit.Machine.PSPACE
```

**Citas directas** [`Article.diagonal_not_decidable`](General.md#auditarticlediagonal_not_decidable) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p)

## [Audit/Classes.lean](../../Audit/Classes.lean)

### `Audit.Machine.Poly.covers`

[Prueba](../../Audit/Classes.lean#L15) · [Axiomas](../axiomas.txt#L47) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.Poly.covers (p : Audit.Machine.Poly) (n : Nat) : n + p.eval n ≤ p.inflate.eval n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.included_antisymm`

[Prueba](../../Audit/Classes.lean#L54) · [Axiomas](../axiomas.txt#L48) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Machine.included_antisymm {C D : Audit.Machine.Class} (h : Audit.Machine.Included C D)
  (k : Audit.Machine.Included D C) : C = D
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.included_trans`

[Prueba](../../Audit/Classes.lean#L57) · [Axiomas](../axiomas.txt#L49) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Machine.included_trans {C D E : Audit.Machine.Class} (h : Audit.Machine.Included C D)
  (k : Audit.Machine.Included D E) : Audit.Machine.Included C E
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.P_subset_NP`

[Prueba](../../Audit/Classes.lean#L60) · [Axiomas](../axiomas.txt#L50) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Machine.P_subset_NP (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.NPWith O)
```

**Citas directas** [`Machine.run_withoutCoins`](General.md#auditmachinerun_withoutcoins)

### `Audit.Machine.accepts_at_halt`

[Prueba](../../Audit/Classes.lean#L75) · [Axiomas](../axiomas.txt#L51) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Machine.accepts_at_halt {M : Audit.Machine.Program} {O : Audit.Machine.Oracle}
  {x : Audit.Machine.Word} {t : Nat} (h : Audit.Machine.Halts (Audit.Machine.det M O x t)) :
  Audit.Machine.Accepts M O x ↔ (Audit.Machine.det M O x t).out = Option.some Bool.true
```

**Citas directas** [`Machine.out_unique`](General.md#auditmachineout_unique)

### `Audit.Machine.time_to_space`

[Prueba](../../Audit/Classes.lean#L85) · [Axiomas](../axiomas.txt#L52) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 10

```lean
Audit.Machine.time_to_space {M : Audit.Machine.Program} {O : Audit.Machine.Oracle}
  {L : Audit.Machine.Language} {p : Audit.Machine.Poly} (h : Audit.Machine.DTime O L M p) :
  Audit.Machine.DSpace O L M p.inflate
```

**Citas directas** [`Machine.Poly.covers`](General.md#auditmachinepolycovers) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt) · [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Machine.P_subset_PSPACE`

[Prueba](../../Audit/Classes.lean#L105) · [Axiomas](../axiomas.txt#L53) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 11

```lean
Audit.Machine.P_subset_PSPACE (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.PSPACEWith O)
```

**Citas directas** [`Machine.time_to_space`](General.md#auditmachinetime_to_space)

### `Audit.Machine.P_lift`

[Prueba](../../Audit/Classes.lean#L109) · [Axiomas](../axiomas.txt#L54) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Machine.P_lift (O : Audit.Machine.Oracle) {L : Audit.Machine.Language} (h : Audit.Machine.P L) :
  ∃ M p, Audit.Machine.noOracle M ∧ Audit.Machine.DTime O L M p
```

**Citas directas** [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries) · [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure)

### `Audit.Machine.NP_lift`

[Prueba](../../Audit/Classes.lean#L115) · [Axiomas](../axiomas.txt#L55) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Machine.NP_lift (O : Audit.Machine.Oracle) {L : Audit.Machine.Language} (h : Audit.Machine.NP L) :
  ∃ M p, Audit.Machine.noOracle M ∧ Audit.Machine.NTime O L M p
```

**Citas directas** [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries) · [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure)

### `Audit.Machine.PSPACE_lift`

[Prueba](../../Audit/Classes.lean#L121) · [Axiomas](../axiomas.txt#L56) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Machine.PSPACE_lift (O : Audit.Machine.Oracle) {L : Audit.Machine.Language}
  (h : Audit.Machine.PSPACE L) : ∃ M p, Audit.Machine.noOracle M ∧ Audit.Machine.DSpace O L M p
```

**Citas directas** [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries) · [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure)

### `Audit.Machine.ordinary_P`

[Prueba](../../Audit/Classes.lean#L127) · [Axiomas](../axiomas.txt#L57) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Machine.ordinary_P (L : Audit.Machine.Language) :
  Audit.Machine.P L ↔ ∃ M p, Audit.Machine.noOracle M ∧ Audit.Machine.DTime Audit.Machine.empty L M p
```

**Citas directas** [`Machine.P_lift`](General.md#auditmachinep_lift)

### `Audit.Machine.ordinary_NP`

[Prueba](../../Audit/Classes.lean#L134) · [Axiomas](../axiomas.txt#L58) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Machine.ordinary_NP (L : Audit.Machine.Language) :
  Audit.Machine.NP L ↔ ∃ M p, Audit.Machine.noOracle M ∧ Audit.Machine.NTime Audit.Machine.empty L M p
```

**Citas directas** [`Machine.NP_lift`](General.md#auditmachinenp_lift)

### `Audit.Machine.ordinary_PSPACE`

[Prueba](../../Audit/Classes.lean#L141) · [Axiomas](../axiomas.txt#L59) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Machine.ordinary_PSPACE (L : Audit.Machine.Language) :
  Audit.Machine.PSPACE L ↔ ∃ M p, Audit.Machine.noOracle M ∧ Audit.Machine.DSpace Audit.Machine.empty L M p
```

**Citas directas** [`Machine.PSPACE_lift`](General.md#auditmachinepspace_lift)

### `Audit.Machine.oracle_in_P`

[Prueba](../../Audit/Classes.lean#L148) · [Axiomas](../axiomas.txt#L60) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Machine.oracle_in_P (O : Audit.Machine.Oracle) : Audit.Machine.PWith O (Audit.Machine.language O)
```

**Citas directas** [`Machine.reply_spec`](General.md#auditmachinereply_spec)

## [Audit/Examples.lean](../../Audit/Examples.lean)

### `Audit.Examples.designated_contradiction`

[Prueba](../../Audit/Examples.lean#L8) · [Axiomas](../axiomas.txt#L283) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Examples.designated_contradiction :
  Audit.Modal.Models Audit.Modal.inconsistent ()
      [Audit.Modal.Formula.atom Bool.true, (Audit.Modal.Formula.atom Bool.true).neg] ∧
    ¬Audit.Modal.Holds Audit.Modal.inconsistent () (Audit.Modal.Formula.atom Bool.false)
```

**Citas directas** [`Modal.inconsistency_possible`](Modal.md#auditmodalinconsistency_possible)

### `Audit.Examples.absent_supports`

[Prueba](../../Audit/Examples.lean#L12) · [Axiomas](../axiomas.txt#L284) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Examples.absent_supports :
  ∃ M,
    ¬Audit.Modal.Holds M () (Audit.Modal.Formula.atom Bool.true) ∧
      ¬Audit.Modal.Holds M () (Audit.Modal.Formula.atom Bool.true).neg
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Examples.possibilities_without_actuality`

[Prueba](../../Audit/Examples.lean#L16) · [Axiomas](../axiomas.txt#L285) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Examples.possibilities_without_actuality (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Argument.classicalCounter Audit.Modal.World.ordinary
      (Audit.Modal.Formula.atom c).dia ∧
    Audit.Modal.Holds Audit.Argument.classicalCounter Audit.Modal.World.ordinary
        (Audit.Modal.Formula.atom c).neg.dia ∧
      ¬Audit.Modal.Holds Audit.Argument.classicalCounter Audit.Modal.World.ordinary
          (Audit.Modal.Formula.atom c)
```

**Citas directas** [`Modal.holds_dia`](General.md#auditmodalholds_dia)

### `Audit.Examples.sample_bits`

[Prueba](../../Audit/Examples.lean#L24) · [Axiomas](../axiomas.txt#L286) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Examples.sample_bits :
  Audit.Examples.sample = [Bool.false, Bool.true, Bool.false, Bool.false, Bool.true] ∧
    Audit.QBF.expand Audit.Examples.sample =
      [Bool.false, Bool.false, Bool.true, Bool.false, Bool.false, Bool.true]
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Examples.concrete_difference`

[Prueba](../../Audit/Examples.lean#L27) · [Axiomas](../axiomas.txt#L287) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.Examples.concrete_difference :
  (Audit.Machine.det Audit.QBF.satProgram Audit.QBF.A Audit.Examples.sample 30).out =
      Option.some Bool.true ∧
    (Audit.Machine.det Audit.QBF.satProgram Audit.Machine.empty Audit.Examples.sample 30).out =
      Option.some Bool.false
```

**Citas directas** [`QBF.exists_yes`](General.md#auditqbfexists_yes) · [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.program_output`](General.md#auditqbfprogram_output)

### `Audit.Examples.negative_sat`

[Prueba](../../Audit/Examples.lean#L34) · [Axiomas](../axiomas.txt#L288) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Examples.negative_sat :
  ¬Audit.QBF.SAT (Audit.QBF.encodeSAT 1 ((Audit.QBF.Matrix.var 0).conj (Audit.QBF.Matrix.var 0).neg))
```

**Citas directas** [`QBF.sat_spec`](General.md#auditqbfsat_spec)

### `Audit.Examples.empty_word_rejected`

[Prueba](../../Audit/Examples.lean#L39) · [Axiomas](../axiomas.txt#L289) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Examples.empty_word_rejected : ¬Audit.QBF.SAT [] ∧ ¬Audit.QBF.TQBF []
```

**Citas directas** [`QBF.nil_not_tqbf`](General.md#auditqbfnil_not_tqbf) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf)

### `Audit.Examples.free_variable_rejected`

[Prueba](../../Audit/Examples.lean#L42) · [Axiomas](../axiomas.txt#L290) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Examples.free_variable_rejected :
  ¬Audit.QBF.SAT (Audit.QBF.encodeSAT 0 (Audit.QBF.Matrix.var 0)) ∧
    ¬Audit.QBF.TQBF (Audit.QBF.encodeQBF [] (Audit.QBF.Matrix.var 0))
```

**Citas directas** [`QBF.sat_spec`](General.md#auditqbfsat_spec) · [`QBF.tqbf_spec`](General.md#auditqbftqbf_spec)

### `Audit.Examples.quantifier_order`

[Prueba](../../Audit/Examples.lean#L49) · [Axiomas](../axiomas.txt#L291) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Examples.quantifier_order :
  Audit.QBF.TQBF (Audit.QBF.encodeQBF [Audit.QBF.Quant.all, Audit.QBF.Quant.ex] Audit.Examples.sameBit) ∧
    ¬Audit.QBF.TQBF (Audit.QBF.encodeQBF [Audit.QBF.Quant.ex, Audit.QBF.Quant.all] Audit.Examples.sameBit)
```

**Citas directas** [`Hardness.scope_equal`](Hardness.md#audithardnessscope_equal) · [`QBF.tqbf_spec`](General.md#auditqbftqbf_spec)

## [Audit/Executable.lean](../../Audit/Executable.lean)

### `Audit.Executable.treeCheck_eq_A`

[Prueba](../../Audit/Executable.lean#L14) · [Axiomas](../axiomas.txt#L292) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 24

```lean
Audit.Executable.treeCheck_eq_A : Audit.QBF.treeCheck = Audit.QBF.A
```

**Citas directas** [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.treeCheck_spec`](QBF.md#auditqbftreecheck_spec)

### `Audit.Executable.runSAT_eq`

[Prueba](../../Audit/Executable.lean#L21) · [Axiomas](../axiomas.txt#L293) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 15

```lean
Audit.Executable.runSAT_eq (w : Audit.Machine.Word) :
  Audit.Executable.runSAT w = Option.some (Audit.QBF.treeCheck (Audit.QBF.expand w))
```

**Citas directas** [`QBF.program_output`](General.md#auditqbfprogram_output)

### `Audit.Executable.runSAT_spec`

[Prueba](../../Audit/Executable.lean#L24) · [Axiomas](../axiomas.txt#L294) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Executable.runSAT_spec (w : Audit.Machine.Word) :
  Audit.Executable.runSAT w = Option.some Bool.true ↔ Audit.QBF.SAT w
```

**Citas directas** [`Executable.runSAT_eq`](General.md#auditexecutablerunsat_eq) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf) · [`QBF.treeCheck_spec`](QBF.md#auditqbftreecheck_spec)

### `Audit.Executable.visit_spec`

[Prueba](../../Audit/Executable.lean#L36) · [Axiomas](../axiomas.txt#L295) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Executable.visit_spec (leaf : Audit.Machine.Word → Bool) (qs v : Audit.Machine.Word) :
  Audit.Executable.visit leaf qs v = (Audit.Compiler.Tree.value leaf qs v, 2 ^ List.length qs)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Executable.measured_spec`

[Prueba](../../Audit/Executable.lean#L47) · [Axiomas](../axiomas.txt#L296) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Executable.measured_spec (w : Audit.Machine.Word) :
  Audit.Executable.measured w =
    (Audit.QBF.treeCheck w,
      if Audit.QBF.validPrefix w = Bool.true then 2 ^ (Audit.QBF.quantPart w).length else 0)
```

**Citas directas** [`Executable.visit_spec`](General.md#auditexecutablevisit_spec)

### `Audit.Executable.measured_correct`

[Prueba](../../Audit/Executable.lean#L52) · [Axiomas](../axiomas.txt#L297) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 30

```lean
Audit.Executable.measured_correct (w : Audit.Machine.Word) :
  (Audit.Executable.measured (Audit.QBF.expand w)).fst = Bool.true ↔ Audit.QBF.SAT w
```

**Citas directas** [`Executable.measured_spec`](General.md#auditexecutablemeasured_spec) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf) · [`QBF.treeCheck_spec`](QBF.md#auditqbftreecheck_spec)

### `Audit.Executable.exact_leaves`

[Prueba](../../Audit/Executable.lean#L57) · [Axiomas](../axiomas.txt#L298) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Executable.exact_leaves (n : Nat) (p : Audit.QBF.Matrix) :
  (Audit.Executable.measured (Audit.QBF.expand (Audit.QBF.encodeSAT n p))).snd = 2 ^ n
```

**Citas directas** [`Executable.measured_spec`](General.md#auditexecutablemeasured_spec) · [`QBF.expand_unary`](General.md#auditqbfexpand_unary) · [`QBF.prefix_valid`](QBF.md#auditqbfprefix_valid)

### `Audit.Executable.family_size`

[Prueba](../../Audit/Executable.lean#L66) · [Axiomas](../axiomas.txt#L299) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Executable.family_size (n : Nat) : List.length (Audit.Executable.family n) = n + 5
```

**Citas directas** [`Cook.unary_length`](Cook.md#auditcookunary_length)

### `Audit.Executable.family_yes`

[Prueba](../../Audit/Executable.lean#L71) · [Axiomas](../axiomas.txt#L300) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Executable.family_yes (n : Nat) : Audit.QBF.SAT (Audit.Executable.family n)
```

**Citas directas** [`QBF.sat_spec`](General.md#auditqbfsat_spec)

### `Audit.Executable.shift_clock`

[Prueba](../../Audit/Executable.lean#L75) · [Axiomas](../axiomas.txt#L301) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Executable.shift_clock (p : Audit.Machine.Poly) (n : Nat) :
  p.eval (n + 5) ≤ { coeff := p.coeff * 6 ^ p.degree, degree := p.degree }.eval n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Executable.exhaustive_cost`

[Prueba](../../Audit/Executable.lean#L83) · [Axiomas](../axiomas.txt#L302) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Executable.exhaustive_cost (p : Audit.Machine.Poly) (k : Nat) :
  ∃ x,
    k < List.length x ∧
      Audit.QBF.SAT x ∧ p.eval (List.length x) < (Audit.Executable.measured (Audit.QBF.expand x)).snd
```

**Citas directas** [`Executable.exact_leaves`](General.md#auditexecutableexact_leaves) · [`Executable.family_size`](General.md#auditexecutablefamily_size) · [`Executable.family_yes`](General.md#auditexecutablefamily_yes) · [`Executable.shift_clock`](General.md#auditexecutableshift_clock) · [`Separation.fresh_length`](Separation.md#auditseparationfresh_length)

### `Audit.Executable.no_leaf_clock`

[Prueba](../../Audit/Executable.lean#L91) · [Axiomas](../axiomas.txt#L303) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 18

```lean
Audit.Executable.no_leaf_clock :
  ¬∃ p,
      ∀ (x : Audit.Machine.Word),
        (Audit.Executable.measured (Audit.QBF.expand x)).snd ≤ p.eval (List.length x)
```

**Citas directas** [`Executable.exhaustive_cost`](General.md#auditexecutableexhaustive_cost)

## [Audit/Existence.lean](../../Audit/Existence.lean)

### `Audit.Existence.steps_iff`

[Prueba](../../Audit/Existence.lean#L30) · [Axiomas](../axiomas.txt#L304) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Existence.steps_iff {R : Audit.Existence.Logic} (h : Audit.Modal.System R) :
  Audit.Existence.DerivesArticle R ↔
    ∀ (c : Audit.Argument.Comparison),
      R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.holds_conj`](General.md#auditmodalholds_conj)

### `Audit.Existence.combined_derivation`

[Prueba](../../Audit/Existence.lean#L55) · [Axiomas](../axiomas.txt#L305) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 30

```lean
Audit.Existence.combined_derivation {g : Audit.Modal.Pool.Grouping}
  (hg : g Audit.Modal.World.A = g Audit.Modal.World.ordinary) :
  Audit.Existence.DerivesArticle (Audit.Modal.Pool.consequence g)
```

**Citas directas** [`Existence.steps_iff`](General.md#auditexistencesteps_iff) · [`Modal.Pool.is_system`](Modal.md#auditmodalpoolis_system) · [`Modal.Pool.transfer_in`](Modal.md#auditmodalpooltransfer_in)

### `Audit.Existence.positive_witness`

[Prueba](../../Audit/Existence.lean#L64) · [Axiomas](../axiomas.txt#L306) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 33

```lean
Audit.Existence.positive_witness :
  ∃ R,
    Audit.Modal.System R ∧
      Audit.Modal.DistinguishesPossibility R ∧
        Audit.Existence.DerivesArticle R ∧
          (∀ (i j : Audit.Modal.World), Audit.Existence.Connects R i j) ∧
            R Audit.Argument.premises
              (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Existence.combined_derivation`](General.md#auditexistencecombined_derivation) · [`Modal.Pool.genuinely_modal`](Modal.md#auditmodalpoolgenuinely_modal) · [`Modal.Pool.is_system`](Modal.md#auditmodalpoolis_system) · [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval) · [`Modal.Pool.transfer`](Modal.md#auditmodalpooltransfer)

### `Audit.Existence.some_system`

[Prueba](../../Audit/Existence.lean#L75) · [Axiomas](../axiomas.txt#L307) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Existence.some_system : Audit.Existence.SomeSystem
```

**Citas directas** [`Existence.positive_witness`](General.md#auditexistencepositive_witness) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

### `Audit.Existence.negative_witness`

[Prueba](../../Audit/Existence.lean#L81) · [Axiomas](../axiomas.txt#L308) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 417

```lean
Audit.Existence.negative_witness :
  ∃ R,
    Audit.Modal.System R ∧
      Audit.Modal.DistinguishesPossibility R ∧
        Audit.Existence.Faithful R ∧ ¬Audit.Existence.DerivesArticle R
```

**Citas directas** [`Argument.joint_conclusion_fails`](General.md#auditargumentjoint_conclusion_fails) · [`Modal.entailment_system`](Modal.md#auditmodalentailment_system) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`OracleWorlds.two_possibilities`](General.md#auditoracleworldstwo_possibilities) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Existence.all_sources_unsound`

[Prueba](../../Audit/Existence.lean#L90) · [Axiomas](../axiomas.txt#L309) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 408

```lean
Audit.Existence.all_sources_unsound :
  ¬Audit.Existence.Faithful (Audit.Modal.Pool.consequence Audit.Modal.Pool.all)
```

**Citas directas** [`Modal.Pool.transfer`](Modal.md#auditmodalpooltransfer) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Results.positive_A`](General.md#auditresultspositive_a) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Existence.no_faithful_all_names`

[Prueba](../../Audit/Existence.lean#L96) · [Axiomas](../axiomas.txt#L310) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 399

```lean
Audit.Existence.no_faithful_all_names :
  ¬∃ R, Audit.Existence.Faithful R ∧ ∀ (i j : Audit.Modal.World), Audit.Existence.Connects R i j
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Results.positive_A`](General.md#auditresultspositive_a) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Existence.sound_derivation`

[Prueba](../../Audit/Existence.lean#L103) · [Axiomas](../axiomas.txt#L311) · Parámetros externos 3 · De prueba 2 · Teoremas en el cierre 405

```lean
Audit.Existence.sound_derivation {R : Audit.Existence.Logic} (hs : Audit.Existence.Faithful R)
  (hd : Audit.Existence.DerivesArticle R) : Audit.Article.ordinaryConclusion
```

**Citas directas** [`Article.conclusion_spec`](General.md#auditarticleconclusion_spec) · [`Results.all_premises`](General.md#auditresultsall_premises)

### `Audit.Existence.faithful_pool_iff`

[Prueba](../../Audit/Existence.lean#L107) · [Axiomas](../axiomas.txt#L312) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 25

```lean
Audit.Existence.faithful_pool_iff (g : Audit.Modal.Pool.Grouping) :
  Audit.Existence.Faithful (Audit.Modal.Pool.consequence g) ↔
    ∀ (i j : Audit.Modal.World),
      g i = g j →
        ∀ (c : Audit.Argument.Comparison),
          Audit.Article.comparisonAt (Audit.Article.oracle i) c ↔
            Audit.Article.comparisonAt (Audit.Article.oracle j) c
```

**Citas directas** [`Article.concrete_universal`](General.md#auditarticleconcrete_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Pool.transfer`](Modal.md#auditmodalpooltransfer) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`OracleWorlds.distinct`](General.md#auditoracleworldsdistinct)

### `Audit.Existence.left_iff`

[Prueba](../../Audit/Existence.lean#L125) · [Axiomas](../axiomas.txt#L313) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 446

```lean
Audit.Existence.left_iff :
  Audit.Existence.Faithful (Audit.Modal.Pool.consequence Audit.Modal.Pool.left) ↔
    Audit.Article.ordinaryConclusion
```

**Citas directas** [`Existence.combined_derivation`](General.md#auditexistencecombined_derivation) · [`Existence.faithful_pool_iff`](General.md#auditexistencefaithful_pool_iff) · [`Existence.sound_derivation`](General.md#auditexistencesound_derivation) · [`Results.fixed_bridge_iff`](General.md#auditresultsfixed_bridge_iff)

### `Audit.Existence.faithful_existence_iff`

[Prueba](../../Audit/Existence.lean#L141) · [Axiomas](../axiomas.txt#L314) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 449

```lean
Audit.Existence.faithful_existence_iff :
  Audit.Existence.SomeFaithfulSystem ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`Existence.combined_derivation`](General.md#auditexistencecombined_derivation) · [`Existence.left_iff`](General.md#auditexistenceleft_iff) · [`Existence.sound_derivation`](General.md#auditexistencesound_derivation) · [`Modal.Pool.genuinely_modal`](Modal.md#auditmodalpoolgenuinely_modal) · [`Modal.Pool.is_system`](Modal.md#auditmodalpoolis_system)

### `Audit.Existence.minimal_faithful_iff`

[Prueba](../../Audit/Existence.lean#L149) · [Axiomas](../axiomas.txt#L315) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 451

```lean
Audit.Existence.minimal_faithful_iff :
  (∃ R, Audit.Modal.Paraconsistent R ∧ Audit.Existence.Faithful R ∧ Audit.Existence.DerivesArticle R) ↔
    Audit.Article.ordinaryConclusion
```

**Citas directas** [`Existence.faithful_existence_iff`](General.md#auditexistencefaithful_existence_iff) · [`Existence.sound_derivation`](General.md#auditexistencesound_derivation) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

### `Audit.Existence.faithful_iff_tqbf`

[Prueba](../../Audit/Existence.lean#L158) · [Axiomas](../axiomas.txt#L316) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 462

```lean
Audit.Existence.faithful_iff_tqbf : Audit.Existence.SomeFaithfulSystem ↔ Audit.Machine.P Audit.QBF.TQBF
```

**Citas directas** [`Existence.faithful_existence_iff`](General.md#auditexistencefaithful_existence_iff) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf)

## [Audit/Machine.lean](../../Audit/Machine.lean)

### `Audit.Machine.run_add`

[Prueba](../../Audit/Machine.lean#L84) · [Axiomas](../axiomas.txt#L642) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.run_add (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t s : Nat) :
  Audit.Machine.run M O r c (t + s) =
    Audit.Machine.run M O (Audit.Machine.drop t r) (Audit.Machine.run M O r c t) s
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.run_succ`

[Prueba](../../Audit/Machine.lean#L95) · [Axiomas](../axiomas.txt#L643) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Machine.run_succ (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.run M O r c (t + 1) = Audit.Machine.step M O (r t) (Audit.Machine.run M O r c t)
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add)

### `Audit.Machine.run_stopped`

[Prueba](../../Audit/Machine.lean#L99) · [Axiomas](../axiomas.txt#L644) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Machine.run_stopped (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t : Nat) {b : Bool} (h : c.out = Option.some b) :
  Audit.Machine.run M O r c t = c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.run_stable`

[Prueba](../../Audit/Machine.lean#L104) · [Axiomas](../axiomas.txt#L645) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Machine.run_stable (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t s : Nat) {b : Bool} (h : (Audit.Machine.run M O r c t).out = Option.some b)
  (ht : t ≤ s) : Audit.Machine.run M O r c s = Audit.Machine.run M O r c t
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add) · [`Machine.run_stopped`](General.md#auditmachinerun_stopped)

### `Audit.Machine.out_unique`

[Prueba](../../Audit/Machine.lean#L109) · [Axiomas](../axiomas.txt#L646) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Machine.out_unique (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t s : Nat) {a b : Bool}
  (ha : (Audit.Machine.run M O r c t).out = Option.some a)
  (hb : (Audit.Machine.run M O r c s).out = Option.some b) : a = b
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable)

### `Audit.Machine.space_execute`

[Prueba](../../Audit/Machine.lean#L115) · [Axiomas](../axiomas.txt#L647) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.space_execute (O : Audit.Machine.Oracle) (c : Audit.Machine.Config) (b : Bool)
  (i : Audit.Machine.Instr) :
  Audit.Machine.space (Audit.Machine.execute O b c i) ≤ Audit.Machine.space c + 1
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.space_step`

[Prueba](../../Audit/Machine.lean#L121) · [Axiomas](../axiomas.txt#L648) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Machine.space_step (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (c : Audit.Machine.Config)
  (b : Bool) : Audit.Machine.space (Audit.Machine.step M O b c) ≤ Audit.Machine.space c + 1
```

**Citas directas** [`Machine.space_execute`](General.md#auditmachinespace_execute)

### `Audit.Machine.space_run`

[Prueba](../../Audit/Machine.lean#L127) · [Axiomas](../axiomas.txt#L649) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Machine.space_run (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.space (Audit.Machine.run M O r c t) ≤ Audit.Machine.space c + t
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Machine.space_step`](General.md#auditmachinespace_step)

### `Audit.Machine.query_length`

[Prueba](../../Audit/Machine.lean#L134) · [Axiomas](../axiomas.txt#L650) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Machine.query_length (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (t : Nat)
  (x : Audit.Machine.Word) : List.length (Audit.Machine.det M O x t).x ≤ List.length x + t
```

**Citas directas** [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Machine.reply_spec`

[Prueba](../../Audit/Machine.lean#L140) · [Axiomas](../axiomas.txt#L651) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.reply_spec (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  Audit.Machine.det [Audit.Machine.Instr.reply] O x 1 =
    { pc := 0, x := x, y := [], out := Option.some (O x) }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.different_runs`

[Prueba](../../Audit/Machine.lean#L143) · [Axiomas](../axiomas.txt#L652) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Machine.different_runs (O O' : Audit.Machine.Oracle) (x : Audit.Machine.Word) (h : O x ≠ O' x) :
  (Audit.Machine.det [Audit.Machine.Instr.reply] O x 1).out ≠
    (Audit.Machine.det [Audit.Machine.Instr.reply] O' x 1).out
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Modal.lean](../../Audit/Modal.lean)

### `Audit.Modal.Value.ext`

[Prueba](../../Audit/Modal.lean#L32) · [Axiomas](../axiomas.txt#L703) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Modal.Value.ext {x y : Audit.Modal.Value} (hp : x.pos ↔ y.pos) (hn : x.neg ↔ y.neg) : x = y
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Value.double_flip`

[Prueba](../../Audit/Modal.lean#L37) · [Axiomas](../axiomas.txt#L704) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Value.double_flip (x : Audit.Modal.Value) : x.flip.flip = x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Value.both_iff`

[Prueba](../../Audit/Modal.lean#L39) · [Axiomas](../axiomas.txt#L705) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.Value.both_iff (x : Audit.Modal.Value) : x = Audit.Modal.Value.both ↔ x.pos ∧ x.neg
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Value.neither_iff`

[Prueba](../../Audit/Modal.lean#L43) · [Axiomas](../axiomas.txt#L706) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.Value.neither_iff (x : Audit.Modal.Value) : x = Audit.Modal.Value.neither ↔ ¬x.pos ∧ ¬x.neg
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.models_nil`

[Prueba](../../Audit/Modal.lean#L100) · [Axiomas](../axiomas.txt#L707) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.models_nil {α W : Type} (M : Audit.Modal.Model W α) (w : W) : Audit.Modal.Models M w []
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.models_cons`

[Prueba](../../Audit/Modal.lean#L102) · [Axiomas](../axiomas.txt#L708) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.models_cons {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α)
  (Γ : List (Audit.Modal.Formula α)) :
  Audit.Modal.Models M w (p :: Γ) ↔ Audit.Modal.Holds M w p ∧ Audit.Modal.Models M w Γ
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_neg`

[Prueba](../../Audit/Modal.lean#L111) · [Axiomas](../axiomas.txt#L709) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.holds_neg {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w p.neg ↔ Audit.Modal.Against M w p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_conj`

[Prueba](../../Audit/Modal.lean#L112) · [Axiomas](../axiomas.txt#L710) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.holds_conj {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p q : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w (p.conj q) ↔ Audit.Modal.Holds M w p ∧ Audit.Modal.Holds M w q
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_disj`

[Prueba](../../Audit/Modal.lean#L113) · [Axiomas](../axiomas.txt#L711) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.holds_disj {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p q : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w (p.disj q) ↔ Audit.Modal.Holds M w p ∨ Audit.Modal.Holds M w q
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_at`

[Prueba](../../Audit/Modal.lean#L114) · [Axiomas](../axiomas.txt#L712) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.holds_at {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α)
  (i : Audit.Modal.World) :
  Audit.Modal.Holds M w (Audit.Modal.Formula.atW i p) ↔ Audit.Modal.Holds M (M.name i) p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_box`

[Prueba](../../Audit/Modal.lean#L115) · [Axiomas](../axiomas.txt#L713) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.holds_box {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w p.box ↔ ∀ (u : W), M.rel w u → Audit.Modal.Holds M u p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_dia`

[Prueba](../../Audit/Modal.lean#L116) · [Axiomas](../axiomas.txt#L714) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.holds_dia {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w p.dia ↔ ∃ u, M.rel w u ∧ Audit.Modal.Holds M u p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.holds_both`

[Prueba](../../Audit/Modal.lean#L118) · [Axiomas](../axiomas.txt#L715) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Modal.holds_both {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w p ∧ Audit.Modal.Holds M w p.neg ↔ Audit.Modal.eval M w p = Audit.Modal.Value.both
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff)

### `Audit.Modal.box_duality`

[Prueba](../../Audit/Modal.lean#L121) · [Axiomas](../axiomas.txt#L716) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.box_duality {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval M w p.box.neg = Audit.Modal.eval M w p.neg.dia
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.dia_duality`

[Prueba](../../Audit/Modal.lean#L122) · [Axiomas](../axiomas.txt#L717) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.dia_duality {α W : Type} (M : Audit.Modal.Model W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval M w p.dia.neg = Audit.Modal.eval M w p.neg.box
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.eval_subst`

[Prueba](../../Audit/Modal.lean#L137) · [Axiomas](../axiomas.txt#L718) · Parámetros externos 7 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.eval_subst {α β W : Type} (w : W) (p : Audit.Modal.Formula α) (N : Audit.Modal.Model W β)
  (σ : α → Audit.Modal.Formula β) :
  Audit.Modal.eval N w (Audit.Modal.Formula.subst σ p) = Audit.Modal.eval (Audit.Modal.revalue N σ) w p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.models_subst`

[Prueba](../../Audit/Modal.lean#L145) · [Axiomas](../axiomas.txt#L719) · Parámetros externos 7 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.models_subst {α β W : Type} (w : W) (N : Audit.Modal.Model W β) (σ : α → Audit.Modal.Formula β)
  (Γ : List (Audit.Modal.Formula α)) :
  Audit.Modal.Models N w (List.map (Audit.Modal.Formula.subst σ) Γ) ↔
    Audit.Modal.Models (Audit.Modal.revalue N σ) w Γ
```

**Citas directas** [`Modal.eval_subst`](General.md#auditmodaleval_subst)

## [Audit/Operational.lean](../../Audit/Operational.lean)

### `Audit.Operational.embedding`

[Prueba](../../Audit/Operational.lean#L25) · [Axiomas](../axiomas.txt#L720) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Operational.embedding (O : Audit.Machine.Oracle) (p : Audit.Argument.Statement) :
  Audit.Modal.eval Audit.Operational.real O (Audit.Modal.Formula.subst Audit.Operational.embed p) =
    Audit.Modal.eval Audit.Article.concrete O p
```

**Citas directas** [`Modal.eval_subst`](General.md#auditmodaleval_subst)

### `Audit.Operational.diagnostic_spec`

[Prueba](../../Audit/Operational.lean#L36) · [Axiomas](../axiomas.txt#L721) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 16

```lean
Audit.Operational.diagnostic_spec (O : Audit.Machine.Oracle) :
  Audit.Modal.Holds Audit.Operational.real O Audit.Operational.diagnostic ↔
    O (Audit.QBF.expand Audit.Operational.sample) = Bool.true ∧ O [] = Bool.false
```

**Citas directas** [`Machine.reply_spec`](General.md#auditmachinereply_spec) · [`QBF.program_output`](General.md#auditqbfprogram_output)

### `Audit.Operational.diagnostic_yes`

[Prueba](../../Audit/Operational.lean#L43) · [Axiomas](../axiomas.txt#L722) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 28

```lean
Audit.Operational.diagnostic_yes :
  Audit.Modal.Holds Audit.Operational.real Audit.QBF.A Audit.Operational.diagnostic
```

**Citas directas** [`Operational.diagnostic_spec`](General.md#auditoperationaldiagnostic_spec) · [`QBF.nil_not_tqbf`](General.md#auditqbfnil_not_tqbf) · [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf) · [`QBF.yes_instance`](General.md#auditqbfyes_instance)

### `Audit.Operational.diagnostic_empty`

[Prueba](../../Audit/Operational.lean#L50) · [Axiomas](../axiomas.txt#L723) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Operational.diagnostic_empty :
  ¬Audit.Modal.Holds Audit.Operational.real Audit.Machine.empty Audit.Operational.diagnostic
```

**Citas directas** [`Operational.diagnostic_spec`](General.md#auditoperationaldiagnostic_spec)

### `Audit.Operational.diagnostic_B`

[Prueba](../../Audit/Operational.lean#L53) · [Axiomas](../axiomas.txt#L724) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 18

```lean
Audit.Operational.diagnostic_B :
  ¬Audit.Modal.Holds Audit.Operational.real Audit.Separation.B Audit.Operational.diagnostic
```

**Citas directas** [`Operational.diagnostic_spec`](General.md#auditoperationaldiagnostic_spec) · [`Separation.B_nil`](Separation.md#auditseparationb_nil)

### `Audit.Operational.reported_answer`

[Prueba](../../Audit/Operational.lean#L58) · [Axiomas](../axiomas.txt#L725) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 30

```lean
Audit.Operational.reported_answer :
  have p :=
    Audit.Modal.Formula.atom
      (Audit.Operational.Observable.output Audit.QBF.satProgram Audit.Operational.sample 30 Bool.true);
  have N := Audit.Modal.Reports.summary Audit.Operational.real;
  Audit.Modal.Holds N Audit.Machine.empty p ∧
    Audit.Modal.Holds N Audit.Machine.empty p.neg ∧
      (Audit.Machine.det Audit.QBF.satProgram Audit.Machine.empty Audit.Operational.sample 30).out =
        Option.some Bool.false
```

**Citas directas** [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Operational.diagnostic_yes`](General.md#auditoperationaldiagnostic_yes) · [`QBF.program_output`](General.md#auditqbfprogram_output)

### `Audit.Operational.diagnostic_premises`

[Prueba](../../Audit/Operational.lean#L75) · [Axiomas](../axiomas.txt#L726) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Operational.diagnostic_premises (w : Audit.Machine.Oracle) :
  Audit.Modal.Models Audit.Operational.real w
    (List.map (Audit.Modal.Formula.subst Audit.Operational.replace) Audit.Operational.extendedPremises)
```

**Citas directas** [`Modal.classical_fragment`](Modal.md#auditmodalclassical_fragment) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Operational.diagnostic_B`](General.md#auditoperationaldiagnostic_b) · [`Operational.diagnostic_yes`](General.md#auditoperationaldiagnostic_yes)

### `Audit.Operational.substitution_obstruction`

[Prueba](../../Audit/Operational.lean#L85) · [Axiomas](../axiomas.txt#L727) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 36

```lean
Audit.Operational.substitution_obstruction {S : Audit.Modal.Relation Audit.Operational.Observable}
  (hs : Audit.Modal.Substitution S) (hf : Audit.Modal.SoundIn S Audit.Operational.real)
  (c : Audit.Argument.Comparison) :
  ¬S Audit.Operational.extendedPremises
      (Audit.Modal.Formula.subst Audit.Operational.embed
        (Audit.Argument.equality Audit.Modal.World.ordinary c))
```

**Citas directas** [`Operational.diagnostic_empty`](General.md#auditoperationaldiagnostic_empty) · [`Operational.diagnostic_premises`](General.md#auditoperationaldiagnostic_premises)

### `Audit.Operational.no_structural_extension`

[Prueba](../../Audit/Operational.lean#L95) · [Axiomas](../axiomas.txt#L728) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 42

```lean
Audit.Operational.no_structural_extension :
  ¬∃ R, Audit.Modal.System R ∧ Audit.Existence.DerivesArticle R ∧ Audit.Operational.ExtendsToMachines R
```

**Citas directas** [`Existence.steps_iff`](General.md#auditexistencesteps_iff) · [`Operational.substitution_obstruction`](General.md#auditoperationalsubstitution_obstruction)

### `Audit.Operational.single_step_price`

[Prueba](../../Audit/Operational.lean#L103) · [Axiomas](../axiomas.txt#L729) · Parámetros externos 5 · De prueba 3 · Teoremas en el cierre 401

```lean
Audit.Operational.single_step_price {R : Audit.Existence.Logic} (hs : Audit.Modal.Substitution R)
  (hf : Audit.Existence.Faithful R) (c : Audit.Argument.Comparison)
  (hd : R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)) :
  Audit.Article.ordinaryConclusion
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

## [Audit/OracleWorlds.lean](../../Audit/OracleWorlds.lean)

### `Audit.OracleWorlds.distinct`

[Prueba](../../Audit/OracleWorlds.lean#L12) · [Axiomas](../axiomas.txt#L730) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.OracleWorlds.distinct : Audit.Modal.Pool.Distinct Audit.Article.concrete.toFrame
```

**Citas directas** [`Article.named_distinct`](General.md#auditarticlenamed_distinct)

### `Audit.OracleWorlds.consistent_premises`

[Prueba](../../Audit/OracleWorlds.lean#L14) · [Axiomas](../axiomas.txt#L731) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 406

```lean
Audit.OracleWorlds.consistent_premises :
  (∀ (O : Audit.Machine.Oracle), Audit.Modal.Models Audit.Article.concrete O Audit.Argument.premises) ∧
    ∀ (O : Audit.Machine.Oracle) (p : Audit.Argument.Statement),
      ¬(Audit.Modal.Holds Audit.Article.concrete O p ∧
          Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.neg p))
```

**Citas directas** [`Article.concrete_bivalent`](General.md#auditarticleconcrete_bivalent) · [`Modal.no_glut`](Modal.md#auditmodalno_glut) · [`Results.all_premises`](General.md#auditresultsall_premises)

### `Audit.OracleWorlds.two_possibilities`

[Prueba](../../Audit/OracleWorlds.lean#L19) · [Axiomas](../axiomas.txt#L732) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 400

```lean
Audit.OracleWorlds.two_possibilities (c : Audit.Argument.Comparison) (O : Audit.Machine.Oracle) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).dia ∧
    Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).neg.dia
```

**Citas directas** [`Modal.holds_dia`](General.md#auditmodalholds_dia) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.OracleWorlds.neither_necessary`

[Prueba](../../Audit/OracleWorlds.lean#L23) · [Axiomas](../axiomas.txt#L733) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 399

```lean
Audit.OracleWorlds.neither_necessary (c : Audit.Argument.Comparison) (O : Audit.Machine.Oracle) :
  ¬Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).box ∧
    ¬Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).neg.box
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.OracleWorlds.not_a_possible_contradiction`

[Prueba](../../Audit/OracleWorlds.lean#L27) · [Axiomas](../axiomas.txt#L734) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.OracleWorlds.not_a_possible_contradiction (p : Audit.Argument.Statement) (O : Audit.Machine.Oracle) :
  ¬Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.conj p (Audit.Modal.Formula.neg p)).dia
```

**Citas directas** [`Article.concrete_bivalent`](General.md#auditarticleconcrete_bivalent) · [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Modal.holds_dia`](General.md#auditmodalholds_dia) · [`Modal.no_glut`](Modal.md#auditmodalno_glut)

### `Audit.OracleWorlds.modal_profile`

[Prueba](../../Audit/OracleWorlds.lean#L35) · [Axiomas](../axiomas.txt#L735) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 408

```lean
Audit.OracleWorlds.modal_profile (c : Audit.Argument.Comparison) (O : Audit.Machine.Oracle) :
  Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).dia.box ∧
    Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).neg.dia.box ∧
      ¬Audit.Modal.Holds Audit.Article.concrete O
            ((Audit.Modal.Formula.atom c).conj (Audit.Modal.Formula.atom c).neg).dia ∧
        ¬Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).box ∧
          ¬Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).neg.box
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box) · [`OracleWorlds.neither_necessary`](General.md#auditoracleworldsneither_necessary) · [`OracleWorlds.not_a_possible_contradiction`](General.md#auditoracleworldsnot_a_possible_contradiction) · [`OracleWorlds.two_possibilities`](General.md#auditoracleworldstwo_possibilities)

### `Audit.OracleWorlds.no_oracle_invariance`

[Prueba](../../Audit/OracleWorlds.lean#L44) · [Axiomas](../axiomas.txt#L736) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 399

```lean
Audit.OracleWorlds.no_oracle_invariance (c : Audit.Argument.Comparison) (O : Audit.Machine.Oracle) :
  ¬∀ (U : Audit.Machine.Oracle),
      Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c) ↔
        Audit.Modal.Holds Audit.Article.concrete U (Audit.Modal.Formula.atom c)
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.OracleWorlds.modal_step_iff`

[Prueba](../../Audit/OracleWorlds.lean#L48) · [Axiomas](../axiomas.txt#L737) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 401

```lean
Audit.OracleWorlds.modal_step_iff (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty (Audit.Modal.Formula.atom c).dia →
      Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty (Audit.Modal.Formula.atom c) ↔
    Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`OracleWorlds.two_possibilities`](General.md#auditoracleworldstwo_possibilities)

### `Audit.OracleWorlds.combined_generated`

[Prueba](../../Audit/OracleWorlds.lean#L58) · [Axiomas](../axiomas.txt#L738) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 14

```lean
Audit.OracleWorlds.combined_generated :
  Audit.Modal.Pool.generated Audit.Modal.Pool.all Audit.OracleWorlds.combined
```

**Citas directas** [`Article.concrete_universal`](General.md#auditarticleconcrete_universal) · [`OracleWorlds.distinct`](General.md#auditoracleworldsdistinct)

### `Audit.OracleWorlds.combined_both`

[Prueba](../../Audit/OracleWorlds.lean#L61) · [Axiomas](../axiomas.txt#L739) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 401

```lean
Audit.OracleWorlds.combined_both (i : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  Audit.Modal.eval Audit.OracleWorlds.combined (Audit.Article.oracle i) (Audit.Modal.Formula.atom c) =
    Audit.Modal.Value.both
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.OracleWorlds.designation_is_not_a_decider`

[Prueba](../../Audit/OracleWorlds.lean#L67) · [Axiomas](../axiomas.txt#L740) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 405

```lean
Audit.OracleWorlds.designation_is_not_a_decider :
  (∀ (O : Audit.Machine.Oracle),
      Audit.Modal.Models Audit.OracleWorlds.combined O Audit.Argument.premises ∧
        Audit.Modal.Holds Audit.OracleWorlds.combined O
            (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
          Audit.Modal.Holds Audit.OracleWorlds.combined O
            (Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np)) ∧
    Audit.Machine.NPWith Audit.Separation.B (Audit.Separation.ExistsLength Audit.Separation.B) ∧
      ¬Audit.Machine.PWith Audit.Separation.B (Audit.Separation.ExistsLength Audit.Separation.B)
```

**Citas directas** [`Modal.holds_both`](General.md#auditmodalholds_both) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`OracleWorlds.combined_both`](General.md#auditoracleworldscombined_both) · [`Separation.witness_in_NP`](Separation.md#auditseparationwitness_in_np) · [`Separation.witness_not_in_P`](Separation.md#auditseparationwitness_not_in_p)

## [Audit/Positive.lean](../../Audit/Positive.lean)

### `Audit.Positive.positive_necessity`

[Prueba](../../Audit/Positive.lean#L30) · [Axiomas](../axiomas.txt#L741) · Parámetros externos 8 · De prueba 4 · Teoremas en el cierre 1

```lean
Audit.Positive.positive_necessity {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison} {w : W}
  {R : Audit.Existence.Logic} (hd : Audit.Existence.DerivesArticle R) (hs : Audit.Modal.SoundIn R M)
  (hm : Audit.Modal.Models M w Audit.Argument.premises) (hr : Audit.Positive.Reflects M) :
  Audit.Article.ordinaryConclusion
```

**Citas directas** [`Modal.holds_conj`](General.md#auditmodalholds_conj)

### `Audit.Positive.contested_premises`

[Prueba](../../Audit/Positive.lean#L41) · [Axiomas](../axiomas.txt#L742) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 363

```lean
Audit.Positive.contested_premises (w : Audit.Machine.Oracle) :
  Audit.Modal.Models Audit.Positive.contested w Audit.Argument.premises
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Positive.contested_both`

[Prueba](../../Audit/Positive.lean#L45) · [Axiomas](../axiomas.txt#L743) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 361

```lean
Audit.Positive.contested_both (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Positive.contested Audit.QBF.A (Audit.Modal.Formula.atom c) ∧
    Audit.Modal.Holds Audit.Positive.contested Audit.QBF.A (Audit.Modal.Formula.atom c).neg
```

**Citas directas** [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Positive.contested_reflects`

[Prueba](../../Audit/Positive.lean#L49) · [Axiomas](../axiomas.txt#L744) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Positive.contested_reflects : Audit.Positive.Reflects Audit.Positive.contested
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Positive.glut_to_positive`

[Prueba](../../Audit/Positive.lean#L51) · [Axiomas](../axiomas.txt#L745) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Positive.glut_to_positive : Audit.Positive.GlutWitness → Audit.Positive.PositiveWitness
```

**Citas directas** [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

### `Audit.Positive.glut_iff`

[Prueba](../../Audit/Positive.lean#L59) · [Axiomas](../axiomas.txt#L746) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 454

```lean
Audit.Positive.glut_iff : Audit.Positive.GlutWitness ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`Article.concrete_universal`](General.md#auditarticleconcrete_universal) · [`Existence.combined_derivation`](General.md#auditexistencecombined_derivation) · [`Existence.faithful_pool_iff`](General.md#auditexistencefaithful_pool_iff) · [`Existence.left_iff`](General.md#auditexistenceleft_iff) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Pool.genuinely_modal`](Modal.md#auditmodalpoolgenuinely_modal) · [`Modal.Pool.is_system`](Modal.md#auditmodalpoolis_system) · [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`OracleWorlds.distinct`](General.md#auditoracleworldsdistinct) · [`Positive.contested_both`](General.md#auditpositivecontested_both) · [`Positive.contested_premises`](General.md#auditpositivecontested_premises) · [`Positive.glut_to_positive`](General.md#auditpositiveglut_to_positive) · [`Positive.positive_necessity`](General.md#auditpositivepositive_necessity)

### `Audit.Positive.positive_iff`

[Prueba](../../Audit/Positive.lean#L73) · [Axiomas](../axiomas.txt#L747) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 455

```lean
Audit.Positive.positive_iff : Audit.Positive.PositiveWitness ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`Positive.glut_iff`](General.md#auditpositiveglut_iff) · [`Positive.glut_to_positive`](General.md#auditpositiveglut_to_positive) · [`Positive.positive_necessity`](General.md#auditpositivepositive_necessity)

### `Audit.Positive.combined_fails_positive`

[Prueba](../../Audit/Positive.lean#L80) · [Axiomas](../axiomas.txt#L748) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 402

```lean
Audit.Positive.combined_fails_positive : ¬Audit.Positive.Reflects Audit.OracleWorlds.combined
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`OracleWorlds.combined_both`](General.md#auditoracleworldscombined_both) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

## [Audit/QBF.lean](../../Audit/QBF.lean)

### `Audit.QBF.oracle_spec`

[Prueba](../../Audit/QBF.lean#L76) · [Axiomas](../axiomas.txt#L795) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.oracle_spec (w : Audit.Machine.Word) : Audit.QBF.A w = Bool.true ↔ Audit.QBF.TQBF w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.nil_not_tqbf`

[Prueba](../../Audit/QBF.lean#L80) · [Axiomas](../axiomas.txt#L796) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.nil_not_tqbf : ¬Audit.QBF.TQBF []
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.oracle_language`

[Prueba](../../Audit/QBF.lean#L85) · [Axiomas](../axiomas.txt#L797) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.QBF.oracle_language : Audit.Machine.language Audit.QBF.A = Audit.QBF.TQBF
```

**Citas directas** [`QBF.oracle_spec`](General.md#auditqbforacle_spec)

### `Audit.QBF.unary_unique`

[Prueba](../../Audit/QBF.lean#L88) · [Axiomas](../axiomas.txt#L798) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.QBF.unary_unique {n k : Nat} {u v : Audit.Machine.Word}
  (h : Audit.QBF.unary n u = Audit.QBF.unary k v) : n = k ∧ u = v
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.write_unique`

[Prueba](../../Audit/QBF.lean#L99) · [Axiomas](../axiomas.txt#L799) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.QBF.write_unique {p f : Audit.QBF.Matrix} {u v : Audit.Machine.Word}
  (h : Audit.QBF.write p u = Audit.QBF.write f v) : p = f ∧ u = v
```

**Citas directas** [`QBF.unary_unique`](General.md#auditqbfunary_unique)

### `Audit.QBF.put_unique`

[Prueba](../../Audit/QBF.lean#L116) · [Axiomas](../axiomas.txt#L800) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.QBF.put_unique {qs rs : List Audit.QBF.Quant} {u v : Audit.Machine.Word}
  (h : Audit.QBF.put qs u = Audit.QBF.put rs v) : qs = rs ∧ u = v
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.sat_spec`

[Prueba](../../Audit/QBF.lean#L132) · [Axiomas](../axiomas.txt#L801) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.QBF.sat_spec (n : Nat) (m : Audit.QBF.Matrix) :
  Audit.QBF.SAT (Audit.QBF.encodeSAT n m) ↔ Audit.QBF.wellScoped n m ∧ Audit.QBF.Satisfiable n m
```

**Citas directas** [`QBF.unary_unique`](General.md#auditqbfunary_unique) · [`QBF.write_unique`](General.md#auditqbfwrite_unique)

### `Audit.QBF.tqbf_spec`

[Prueba](../../Audit/QBF.lean#L141) · [Axiomas](../axiomas.txt#L802) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.QBF.tqbf_spec (qs : List Audit.QBF.Quant) (m : Audit.QBF.Matrix) :
  Audit.QBF.TQBF (Audit.QBF.encodeQBF qs m) ↔
    Audit.QBF.wellScoped qs.length m ∧ Audit.QBF.quantified m qs []
```

**Citas directas** [`QBF.put_unique`](General.md#auditqbfput_unique) · [`QBF.write_unique`](General.md#auditqbfwrite_unique)

### `Audit.QBF.exists_prefix`

[Prueba](../../Audit/QBF.lean#L150) · [Axiomas](../axiomas.txt#L803) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.exists_prefix (n : Nat) (m : Audit.QBF.Matrix) (v : Audit.Machine.Word) :
  Audit.QBF.quantified m (List.replicate n Audit.QBF.Quant.ex) v ↔
    ∃ u, List.length u = n ∧ Audit.QBF.eval (v ++ u) m = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.existential_closure`

[Prueba](../../Audit/QBF.lean#L165) · [Axiomas](../axiomas.txt#L804) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.QBF.existential_closure (n : Nat) (m : Audit.QBF.Matrix) :
  Audit.QBF.quantified m (List.replicate n Audit.QBF.Quant.ex) [] ↔ Audit.QBF.Satisfiable n m
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.expand_unary`

[Prueba](../../Audit/QBF.lean#L176) · [Axiomas](../axiomas.txt#L805) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.expand_unary (n : Nat) (w : Audit.Machine.Word) :
  Audit.QBF.expand (Audit.QBF.unary n w) = Audit.QBF.put (List.replicate n Audit.QBF.Quant.ex) w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.expand_length`

[Prueba](../../Audit/QBF.lean#L182) · [Axiomas](../axiomas.txt#L806) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.expand_length (w : Audit.Machine.Word) : List.length (Audit.QBF.expand w) ≤ 2 * List.length w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.expand_reflects`

[Prueba](../../Audit/QBF.lean#L189) · [Axiomas](../axiomas.txt#L807) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.QBF.expand_reflects {w u : Audit.Machine.Word} {qs : List Audit.QBF.Quant}
  (h : Audit.QBF.expand w = Audit.QBF.put qs u) :
  ∃ n, qs = List.replicate n Audit.QBF.Quant.ex ∧ w = Audit.QBF.unary n u
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.sat_iff_tqbf`

[Prueba](../../Audit/QBF.lean#L207) · [Axiomas](../axiomas.txt#L808) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.QBF.sat_iff_tqbf (w : Audit.Machine.Word) : Audit.QBF.SAT w ↔ Audit.QBF.TQBF (Audit.QBF.expand w)
```

**Citas directas** [`QBF.existential_closure`](General.md#auditqbfexistential_closure) · [`QBF.expand_reflects`](General.md#auditqbfexpand_reflects) · [`QBF.expand_unary`](General.md#auditqbfexpand_unary)

## [Audit/Query.lean](../../Audit/Query.lean)

### `Audit.QBF.query_code`

[Prueba](../../Audit/Query.lean#L12) · [Axiomas](../axiomas.txt#L809) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.query_code :
  Audit.QBF.satProgram =
    [Audit.Machine.Instr.popX 3 1 2, Audit.Machine.Instr.pushY Bool.false 0,
      Audit.Machine.Instr.pushX Bool.true 3, Audit.Machine.Instr.popY 6 4 4,
      Audit.Machine.Instr.pushX Bool.false 5, Audit.Machine.Instr.pushX Bool.false 3,
      Audit.Machine.Instr.reply]
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.fetched`

[Prueba](../../Audit/Query.lean#L16) · [Axiomas](../axiomas.txt#L810) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.fetched (pc : Nat) :
  Audit.Machine.fetch Audit.QBF.satProgram pc ∈ Audit.QBF.satProgram ∨
    Audit.Machine.fetch Audit.QBF.satProgram pc = Audit.Machine.Instr.jump pc
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.instruction_cases`

[Prueba](../../Audit/Query.lean#L23) · [Axiomas](../axiomas.txt#L811) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.QBF.instruction_cases (O : Audit.Machine.Oracle) (c : Audit.Machine.Config)
  (h : c.out = Option.none) :
  have i := Audit.Machine.fetch Audit.QBF.satProgram c.pc;
  Audit.Machine.usesOracle i = Bool.true ∧ i = Audit.Machine.Instr.reply ∨
    Audit.Machine.usesOracle i = Bool.false ∧ (Audit.Machine.execute O Bool.false c i).out = Option.none
```

**Citas directas** [`QBF.fetched`](General.md#auditqbffetched) · [`QBF.query_code`](General.md#auditqbfquery_code)

### `Audit.QBF.query_stops`

[Prueba](../../Audit/Query.lean#L42) · [Axiomas](../axiomas.txt#L812) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.QBF.query_stops {O : Audit.Machine.Oracle} {x : Audit.Machine.Word} {i : Nat}
  (h : Audit.QBF.Asks O x i) :
  Audit.Machine.det Audit.QBF.satProgram O x (i + 1) =
    have __src := Audit.Machine.det Audit.QBF.satProgram O x i;
    { pc := __src.pc, x := __src.x, y := __src.y,
      out := Option.some (O (Audit.Machine.det Audit.QBF.satProgram O x i).x) }
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`QBF.instruction_cases`](General.md#auditqbfinstruction_cases)

### `Audit.QBF.query_before_halt`

[Prueba](../../Audit/Query.lean#L58) · [Axiomas](../axiomas.txt#L813) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.QBF.query_before_halt {O : Audit.Machine.Oracle} {x : Audit.Machine.Word} {t : Nat}
  (h : Audit.Machine.Halts (Audit.Machine.det Audit.QBF.satProgram O x t)) :
  ∃ i, i < t ∧ Audit.QBF.Asks O x i
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`QBF.instruction_cases`](General.md#auditqbfinstruction_cases)

### `Audit.QBF.no_second_query`

[Prueba](../../Audit/Query.lean#L78) · [Axiomas](../axiomas.txt#L814) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.QBF.no_second_query {O : Audit.Machine.Oracle} {x : Audit.Machine.Word} {i j : Nat}
  (h : Audit.QBF.Asks O x i) (hl : i < j) : ¬Audit.QBF.Asks O x j
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`QBF.query_stops`](General.md#auditqbfquery_stops)

### `Audit.QBF.exactly_one_query`

[Prueba](../../Audit/Query.lean#L87) · [Axiomas](../axiomas.txt#L815) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.QBF.exactly_one_query (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  ∃ i,
    i < Audit.QBF.budget.eval (List.length x) ∧
      Audit.QBF.Asks O x i ∧
        (Audit.Machine.det Audit.QBF.satProgram O x i).x = Audit.QBF.expand x ∧
          ∀ (j : Nat), Audit.QBF.Asks O x j → j = i
```

**Citas directas** [`Machine.det_endQuery`](General.md#auditmachinedet_endquery) · [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`QBF.no_second_query`](General.md#auditqbfno_second_query) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`QBF.query_before_halt`](General.md#auditqbfquery_before_halt) · [`QBF.query_stops`](General.md#auditqbfquery_stops) · [`QBF.transducer_run`](General.md#auditqbftransducer_run)

## [Audit/Reception.lean](../../Audit/Reception.lean)

### `Audit.Reception.generated`

[Prueba](../../Audit/Reception.lean#L14) · [Axiomas](../axiomas.txt#L816) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 14

```lean
Audit.Reception.generated : Audit.Modal.Reports.generated Audit.Reception.received
```

**Citas directas** [`Article.concrete_universal`](General.md#auditarticleconcrete_universal) · [`OracleWorlds.distinct`](General.md#auditoracleworldsdistinct)

### `Audit.Reception.keeps_sources`

[Prueba](../../Audit/Reception.lean#L17) · [Axiomas](../axiomas.txt#L817) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 11

```lean
Audit.Reception.keeps_sources (c : Audit.Argument.Comparison) :
  Audit.Reception.received.val Audit.QBF.A c = Audit.Article.concrete.val Audit.QBF.A c ∧
    Audit.Reception.received.val Audit.Separation.B c = Audit.Article.concrete.val Audit.Separation.B c
```

**Citas directas** [`Article.B_nonempty`](General.md#auditarticleb_nonempty) · [`Modal.Reports.other`](Modal.md#auditmodalreportsother) · [`QBF.A_nonempty`](General.md#auditqbfa_nonempty)

### `Audit.Reception.received_both`

[Prueba](../../Audit/Reception.lean#L21) · [Axiomas](../axiomas.txt#L818) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 403

```lean
Audit.Reception.received_both (c : Audit.Argument.Comparison) :
  Audit.Reception.received.val Audit.Machine.empty c = Audit.Modal.Value.both
```

**Citas directas** [`Article.concrete_universal`](General.md#auditarticleconcrete_universal) · [`Modal.Reports.at_summary`](Modal.md#auditmodalreportsat_summary) · [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reception.sources`

[Prueba](../../Audit/Reception.lean#L28) · [Axiomas](../axiomas.txt#L819) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 406

```lean
Audit.Reception.sources (c : Audit.Argument.Comparison) :
  (Audit.Reception.received.val Audit.QBF.A c).pos ∧
    ¬(Audit.Reception.received.val Audit.QBF.A c).neg ∧
      ¬(Audit.Reception.received.val Audit.Separation.B c).pos ∧
        (Audit.Reception.received.val Audit.Separation.B c).neg
```

**Citas directas** [`Reception.keeps_sources`](General.md#auditreceptionkeeps_sources) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reception.premises_received`

[Prueba](../../Audit/Reception.lean#L34) · [Axiomas](../axiomas.txt#L820) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 409

```lean
Audit.Reception.premises_received (w : Audit.Machine.Oracle) :
  Audit.Modal.Models Audit.Reception.received w Audit.Argument.premises
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reception.sources`](General.md#auditreceptionsources)

### `Audit.Reception.article_received`

[Prueba](../../Audit/Reception.lean#L38) · [Axiomas](../axiomas.txt#L821) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 24

```lean
Audit.Reception.article_received : Audit.Existence.DerivesArticle Audit.Modal.Reports.consequence
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Existence.steps_iff`](General.md#auditexistencesteps_iff) · [`Modal.Reports.is_system`](Modal.md#auditmodalreportsis_system) · [`Modal.Reports.upwards`](Modal.md#auditmodalreportsupwards)

### `Audit.Reception.objection_received`

[Prueba](../../Audit/Reception.lean#L43) · [Axiomas](../axiomas.txt#L822) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Reception.objection_received :
  Audit.Modal.Reports.consequence Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Modal.Reports.upwards`](Modal.md#auditmodalreportsupwards)

### `Audit.Reception.neither_source_replaced`

[Prueba](../../Audit/Reception.lean#L47) · [Axiomas](../axiomas.txt#L823) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 418

```lean
Audit.Reception.neither_source_replaced :
  ¬Audit.Existence.Connects Audit.Modal.Reports.consequence Audit.Modal.World.A Audit.Modal.World.B ∧
    ¬Audit.Existence.Connects Audit.Modal.Reports.consequence Audit.Modal.World.B Audit.Modal.World.A ∧
      ¬Audit.Existence.Connects Audit.Modal.Reports.consequence Audit.Modal.World.ordinary
            Audit.Modal.World.A ∧
        ¬Audit.Existence.Connects Audit.Modal.Reports.consequence Audit.Modal.World.ordinary
            Audit.Modal.World.B
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reception.generated`](General.md#auditreceptiongenerated) · [`Reception.received_both`](General.md#auditreceptionreceived_both) · [`Reception.sources`](General.md#auditreceptionsources)

### `Audit.Reception.no_faithfulness`

[Prueba](../../Audit/Reception.lean#L62) · [Axiomas](../axiomas.txt#L824) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 429

```lean
Audit.Reception.no_faithfulness : ¬Audit.Existence.Faithful Audit.Modal.Reports.consequence
```

**Citas directas** [`Existence.sound_derivation`](General.md#auditexistencesound_derivation) · [`Reception.article_received`](General.md#auditreceptionarticle_received) · [`Reception.objection_received`](General.md#auditreceptionobjection_received) · [`Results.all_premises`](General.md#auditresultsall_premises)

### `Audit.Reception.positive_price`

[Prueba](../../Audit/Reception.lean#L66) · [Axiomas](../axiomas.txt#L825) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 439

```lean
Audit.Reception.positive_price :
  Audit.Positive.Reflects Audit.Reception.received ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`Positive.positive_necessity`](General.md#auditpositivepositive_necessity) · [`Reception.article_received`](General.md#auditreceptionarticle_received) · [`Reception.generated`](General.md#auditreceptiongenerated) · [`Reception.premises_received`](General.md#auditreceptionpremises_received) · [`Reception.sources`](General.md#auditreceptionsources) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reception.directed_witness`

[Prueba](../../Audit/Reception.lean#L81) · [Axiomas](../axiomas.txt#L826) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 452

```lean
Audit.Reception.directed_witness :
  ∃ R,
    Audit.Modal.System R ∧
      Audit.Modal.DistinguishesPossibility R ∧
        Audit.Existence.DerivesArticle R ∧
          R Audit.Argument.premises
              (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
            ¬Audit.Existence.Connects R Audit.Modal.World.A Audit.Modal.World.B ∧
              ¬Audit.Existence.Connects R Audit.Modal.World.B Audit.Modal.World.A ∧
                Audit.Modal.SoundIn R Audit.Reception.received ∧ ¬Audit.Existence.Faithful R
```

**Citas directas** [`Modal.Reports.genuinely_modal`](Modal.md#auditmodalreportsgenuinely_modal) · [`Modal.Reports.is_system`](Modal.md#auditmodalreportsis_system) · [`Reception.article_received`](General.md#auditreceptionarticle_received) · [`Reception.generated`](General.md#auditreceptiongenerated) · [`Reception.neither_source_replaced`](General.md#auditreceptionneither_source_replaced) · [`Reception.no_faithfulness`](General.md#auditreceptionno_faithfulness) · [`Reception.objection_received`](General.md#auditreceptionobjection_received)

## [Audit/Reduction.lean](../../Audit/Reduction.lean)

### `Audit.Machine.execute_endQuery`

[Prueba](../../Audit/Reduction.lean#L31) · [Axiomas](../axiomas.txt#L1108) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.execute_endQuery (O : Audit.Machine.Oracle) (b : Bool) (pc : Nat) (x y : Audit.Machine.Word)
  (i : Audit.Machine.Instr) :
  Audit.Machine.execute O b { pc := pc, x := x, y := y } (Audit.Machine.endQuery i) =
    Audit.Machine.answerAtEnd O (Audit.Machine.execute Audit.Machine.empty b { pc := pc, x := x, y := y } i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.step_endQuery`

[Prueba](../../Audit/Reduction.lean#L36) · [Axiomas](../axiomas.txt#L1109) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Machine.step_endQuery (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (b : Bool)
  (c : Audit.Machine.Config) :
  Audit.Machine.step (List.map Audit.Machine.endQuery M) O b (Audit.Machine.answerAtEnd O c) =
    Audit.Machine.answerAtEnd O (Audit.Machine.step M Audit.Machine.empty b c)
```

**Citas directas** [`Machine.execute_endQuery`](General.md#auditmachineexecute_endquery) · [`Machine.fetch_map`](General.md#auditmachinefetch_map)

### `Audit.Machine.run_endQuery`

[Prueba](../../Audit/Reduction.lean#L45) · [Axiomas](../axiomas.txt#L1110) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Machine.run_endQuery (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (c : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.run (List.map Audit.Machine.endQuery M) O r (Audit.Machine.answerAtEnd O c) t =
    Audit.Machine.answerAtEnd O (Audit.Machine.run M Audit.Machine.empty r c t)
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Machine.step_endQuery`](General.md#auditmachinestep_endquery)

### `Audit.Machine.det_endQuery`

[Prueba](../../Audit/Reduction.lean#L52) · [Axiomas](../axiomas.txt#L1111) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Machine.det_endQuery (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (t : Nat) :
  Audit.Machine.det (List.map Audit.Machine.endQuery M) O x t =
    Audit.Machine.answerAtEnd O (Audit.Machine.det M Audit.Machine.empty x t)
```

**Citas directas** [`Machine.run_endQuery`](General.md#auditmachinerun_endquery)

### `Audit.Machine.transducer_query`

[Prueba](../../Audit/Reduction.lean#L56) · [Axiomas](../axiomas.txt#L1112) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Machine.transducer_query {M : Audit.Machine.Program} {p : Audit.Machine.Poly}
  {f : Audit.Machine.Word → Audit.Machine.Word} (h : Audit.Machine.Transduces M p f)
  (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  (Audit.Machine.det (List.map Audit.Machine.endQuery M) O x (p.eval (List.length x))).out =
    Option.some (O (f x))
```

**Citas directas** [`Machine.det_endQuery`](General.md#auditmachinedet_endquery)

### `Audit.Machine.reduction_in_P`

[Prueba](../../Audit/Reduction.lean#L63) · [Axiomas](../axiomas.txt#L1113) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Machine.reduction_in_P {O : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  (h : Audit.Machine.Reduces L (Audit.Machine.language O)) : Audit.Machine.PWith O L
```

**Citas directas** [`Machine.transducer_query`](General.md#auditmachinetransducer_query)

### `Audit.Machine.hard_lower`

[Prueba](../../Audit/Reduction.lean#L72) · [Axiomas](../axiomas.txt#L1114) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 9

```lean
Audit.Machine.hard_lower {C : Audit.Machine.Class} {O : Audit.Machine.Oracle}
  (h : Audit.Machine.HardFor C (Audit.Machine.language O)) :
  Audit.Machine.Included C (Audit.Machine.PWith O)
```

**Citas directas** [`Machine.reduction_in_P`](General.md#auditmachinereduction_in_p)

### `Audit.Machine.complete_lower`

[Prueba](../../Audit/Reduction.lean#L77) · [Axiomas](../axiomas.txt#L1115) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 10

```lean
Audit.Machine.complete_lower {O : Audit.Machine.Oracle}
  (h : Audit.Machine.CompleteFor Audit.Machine.PSPACE (Audit.Machine.language O)) :
  Audit.Machine.Included Audit.Machine.PSPACE (Audit.Machine.PWith O)
```

**Citas directas** [`Machine.hard_lower`](General.md#auditmachinehard_lower)

## [Audit/Results.lean](../../Audit/Results.lean)

### `Audit.Results.tqbf_hard`

[Prueba](../../Audit/Results.lean#L13) · [Axiomas](../axiomas.txt#L1116) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 253

```lean
Audit.Results.tqbf_hard : Audit.Machine.HardFor Audit.Machine.PSPACE Audit.QBF.TQBF
```

**Citas directas** [`Compiler.Can.reduces`](Compiler.md#auditcompilercanreduces) · [`Hardness.build_reduce`](Hardness.md#audithardnessbuild_reduce) · [`Hardness.reduce_correct`](Hardness.md#audithardnessreduce_correct)

### `Audit.Results.tqbf_complete`

[Prueba](../../Audit/Results.lean#L17) · [Axiomas](../axiomas.txt#L1117) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 310

```lean
Audit.Results.tqbf_complete : Audit.Machine.CompleteFor Audit.Machine.PSPACE Audit.QBF.TQBF
```

**Citas directas** [`QBF.tqbf_in_PSPACE`](QBF.md#auditqbftqbf_in_pspace) · [`Results.tqbf_hard`](General.md#auditresultstqbf_hard)

### `Audit.Results.A_complete`

[Prueba](../../Audit/Results.lean#L19) · [Axiomas](../axiomas.txt#L1118) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 313

```lean
Audit.Results.A_complete :
  Audit.Machine.CompleteFor Audit.Machine.PSPACE (Audit.Machine.language Audit.QBF.A)
```

**Citas directas** [`QBF.oracle_language`](General.md#auditqbforacle_language) · [`Results.tqbf_complete`](General.md#auditresultstqbf_complete)

### `Audit.Results.hardness_direction`

[Prueba](../../Audit/Results.lean#L23) · [Axiomas](../axiomas.txt#L1119) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 322

```lean
Audit.Results.hardness_direction :
  Audit.Machine.Included Audit.Machine.PSPACE (Audit.Machine.PWith Audit.QBF.A)
```

**Citas directas** [`Machine.complete_lower`](General.md#auditmachinecomplete_lower) · [`Results.A_complete`](General.md#auditresultsa_complete)

### `Audit.Results.A_collapse`

[Prueba](../../Audit/Results.lean#L26) · [Axiomas](../axiomas.txt#L1120) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 359

```lean
Audit.Results.A_collapse :
  Audit.Machine.PWith Audit.QBF.A = Audit.Machine.NPWith Audit.QBF.A ∧
    Audit.Machine.PWith Audit.QBF.A = Audit.Machine.PSPACEWith Audit.QBF.A
```

**Citas directas** [`Compiler.complete_collapse`](Compiler.md#auditcompilercomplete_collapse) · [`Results.A_complete`](General.md#auditresultsa_complete)

### `Audit.Results.A_chain`

[Prueba](../../Audit/Results.lean#L29) · [Axiomas](../axiomas.txt#L1121) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 361

```lean
Audit.Results.A_chain :
  Audit.Machine.PWith Audit.QBF.A = Audit.Machine.NPWith Audit.QBF.A ∧
    Audit.Machine.NPWith Audit.QBF.A = Audit.Machine.PSPACEWith Audit.QBF.A ∧
      Audit.Machine.PSPACEWith Audit.QBF.A = Audit.Machine.PSPACE
```

**Citas directas** [`QBF.space_oracle_closed`](QBF.md#auditqbfspace_oracle_closed) · [`Results.A_collapse`](General.md#auditresultsa_collapse)

### `Audit.Results.relativized_barrier`

[Prueba](../../Audit/Results.lean#L32) · [Axiomas](../axiomas.txt#L1122) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 396

```lean
Audit.Results.relativized_barrier :
  Audit.Machine.PWith Audit.QBF.A = Audit.Machine.NPWith Audit.QBF.A ∧
    Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.NPWith Audit.Separation.B
```

**Citas directas** [`Results.A_collapse`](General.md#auditresultsa_collapse) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Results.B_space_separates`

[Prueba](../../Audit/Results.lean#L35) · [Axiomas](../axiomas.txt#L1123) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 196

```lean
Audit.Results.B_space_separates :
  Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.PSPACEWith Audit.Separation.B
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Results.all_premises`

[Prueba](../../Audit/Results.lean#L39) · [Axiomas](../axiomas.txt#L1124) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 402

```lean
Audit.Results.all_premises (O : Audit.Machine.Oracle) :
  Audit.Modal.Models Audit.Article.concrete O Audit.Argument.premises
```

**Citas directas** [`Article.premises_spec`](General.md#auditarticlepremises_spec) · [`Results.A_collapse`](General.md#auditresultsa_collapse)

### `Audit.Results.canonical_barrier`

[Prueba](../../Audit/Results.lean#L41) · [Axiomas](../axiomas.txt#L1125) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 402

```lean
Audit.Results.canonical_barrier (O : Audit.Machine.Oracle) :
  Audit.Modal.Models Audit.Article.concrete O Audit.Argument.barrier
```

**Citas directas** [`Article.barrier_spec`](General.md#auditarticlebarrier_spec) · [`Results.relativized_barrier`](General.md#auditresultsrelativized_barrier)

### `Audit.Results.positive_A`

[Prueba](../../Audit/Results.lean#L43) · [Axiomas](../axiomas.txt#L1126) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 360

```lean
Audit.Results.positive_A (c : Audit.Argument.Comparison) : Audit.Article.comparisonAt Audit.QBF.A c
```

**Citas directas** [`Results.A_collapse`](General.md#auditresultsa_collapse)

### `Audit.Results.negative_B`

[Prueba](../../Audit/Results.lean#L48) · [Axiomas](../axiomas.txt#L1127) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 197

```lean
Audit.Results.negative_B (c : Audit.Argument.Comparison) : ¬Audit.Article.comparisonAt Audit.Separation.B c
```

**Citas directas** [`Results.B_space_separates`](General.md#auditresultsb_space_separates) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Results.no_uniform_transfer`

[Prueba](../../Audit/Results.lean#L55) · [Axiomas](../axiomas.txt#L1128) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 399

```lean
Audit.Results.no_uniform_transfer (c : Audit.Argument.Comparison) : ¬Audit.Article.uniformTransfer c
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Results.fixed_bridge_iff`

[Prueba](../../Audit/Results.lean#L60) · [Axiomas](../axiomas.txt#L1129) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 361

```lean
Audit.Results.fixed_bridge_iff (c : Audit.Argument.Comparison) :
  Audit.Article.concreteTransfer c ↔ Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Results.np_bridge_iff`

[Prueba](../../Audit/Results.lean#L64) · [Axiomas](../axiomas.txt#L1130) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 362

```lean
Audit.Results.np_bridge_iff :
  Audit.Article.concreteTransfer Audit.Argument.Comparison.np ↔ Audit.Machine.P = Audit.Machine.NP
```

**Citas directas** [`Results.fixed_bridge_iff`](General.md#auditresultsfixed_bridge_iff)

### `Audit.Results.space_bridge_iff`

[Prueba](../../Audit/Results.lean#L66) · [Axiomas](../axiomas.txt#L1131) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 362

```lean
Audit.Results.space_bridge_iff :
  Audit.Article.concreteTransfer Audit.Argument.Comparison.space ↔ Audit.Machine.P = Audit.Machine.PSPACE
```

**Citas directas** [`Results.fixed_bridge_iff`](General.md#auditresultsfixed_bridge_iff)

### `Audit.Results.simulation_iff`

[Prueba](../../Audit/Results.lean#L74) · [Axiomas](../axiomas.txt#L1132) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 139

```lean
Audit.Results.simulation_iff {O : Audit.Machine.Oracle} :
  Audit.Results.PolynomialSimulation O ↔ Audit.Machine.P (Audit.Machine.language O)
```

**Citas directas** [`Compiler.substitute_time`](Compiler.md#auditcompilersubstitute_time) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Machine.ordinary_P`](General.md#auditmachineordinary_p)

### `Audit.Results.ordinary_iff_tqbf`

[Prueba](../../Audit/Results.lean#L82) · [Axiomas](../axiomas.txt#L1133) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 371

```lean
Audit.Results.ordinary_iff_tqbf : Audit.Article.ordinaryConclusion ↔ Audit.Machine.P Audit.QBF.TQBF
```

**Citas directas** [`Compiler.oracle_time_eq`](Compiler.md#auditcompileroracle_time_eq) · [`Compiler.ordinary_iff_space`](Compiler.md#auditcompilerordinary_iff_space) · [`QBF.oracle_language`](General.md#auditqbforacle_language) · [`QBF.space_oracle_closed`](QBF.md#auditqbfspace_oracle_closed) · [`QBF.tqbf_in_PSPACE`](QBF.md#auditqbftqbf_in_pspace) · [`Results.A_collapse`](General.md#auditresultsa_collapse)

### `Audit.Results.simulation_A_iff`

[Prueba](../../Audit/Results.lean#L92) · [Axiomas](../axiomas.txt#L1134) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 376

```lean
Audit.Results.simulation_A_iff :
  Audit.Results.PolynomialSimulation Audit.QBF.A ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`QBF.oracle_language`](General.md#auditqbforacle_language) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Results.simulation_iff`](General.md#auditresultssimulation_iff)

### `Audit.Results.concrete_goals_iff`

[Prueba](../../Audit/Results.lean#L95) · [Axiomas](../axiomas.txt#L1135) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 375

```lean
Audit.Results.concrete_goals_iff (O : Audit.Machine.Oracle) :
  Audit.Modal.Holds Audit.Article.concrete O
      (Audit.Modal.Formula.conj
        (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
        (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.space)) ↔
    Audit.Machine.P Audit.QBF.TQBF
```

**Citas directas** [`Article.conclusion_spec`](General.md#auditarticleconclusion_spec) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf)

## [Audit/SAT.lean](../../Audit/SAT.lean)

### `Audit.QBF.drain`

[Prueba](../../Audit/SAT.lean#L23) · [Axiomas](../axiomas.txt#L1136) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.drain (y u : Audit.Machine.Word) :
  Audit.Machine.run Audit.QBF.transducer Audit.Machine.empty Audit.Machine.zeros { pc := 3, x := u, y := y }
      (3 * List.length y + 2) =
    { pc := 6, x := Audit.QBF.pairs y u, y := [], out := Option.some Bool.false }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.scan`

[Prueba](../../Audit/SAT.lean#L32) · [Axiomas](../axiomas.txt#L1137) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.QBF.scan (w y : Audit.Machine.Word) :
  ∃ t,
    t ≤ 5 * List.length w + 3 * List.length y + 3 ∧
      Audit.Machine.run Audit.QBF.transducer Audit.Machine.empty Audit.Machine.zeros
          { pc := 0, x := w, y := y } t =
        { pc := 6, x := Audit.QBF.pairs y (Audit.QBF.expand w), y := [], out := Option.some Bool.false }
```

**Citas directas** [`QBF.drain`](General.md#auditqbfdrain)

### `Audit.QBF.transducer_run`

[Prueba](../../Audit/SAT.lean#L48) · [Axiomas](../axiomas.txt#L1138) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.QBF.transducer_run (w : Audit.Machine.Word) :
  Audit.Machine.det Audit.QBF.transducer Audit.Machine.empty w (Audit.QBF.budget.eval (List.length w)) =
    { pc := 6, x := Audit.QBF.expand w, y := [], out := Option.some Bool.false }
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`QBF.scan`](General.md#auditqbfscan)

### `Audit.QBF.transducer_correct`

[Prueba](../../Audit/SAT.lean#L58) · [Axiomas](../axiomas.txt#L1139) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.QBF.transducer_correct :
  Audit.Machine.Transduces Audit.QBF.transducer Audit.QBF.budget Audit.QBF.expand
```

**Citas directas** [`QBF.transducer_run`](General.md#auditqbftransducer_run)

### `Audit.QBF.transducer_pure`

[Prueba](../../Audit/SAT.lean#L63) · [Axiomas](../axiomas.txt#L1140) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.transducer_pure : Audit.Machine.noOracle Audit.QBF.transducer
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.sat_reduces_tqbf`

[Prueba](../../Audit/SAT.lean#L68) · [Axiomas](../axiomas.txt#L1141) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.QBF.sat_reduces_tqbf : Audit.Machine.Reduces Audit.QBF.SAT Audit.QBF.TQBF
```

**Citas directas** [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf) · [`QBF.transducer_correct`](General.md#auditqbftransducer_correct) · [`QBF.transducer_pure`](General.md#auditqbftransducer_pure)

### `Audit.QBF.program_output`

[Prueba](../../Audit/SAT.lean#L73) · [Axiomas](../axiomas.txt#L1142) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 14

```lean
Audit.QBF.program_output (O : Audit.Machine.Oracle) (w : Audit.Machine.Word) :
  (Audit.Machine.det Audit.QBF.satProgram O w (Audit.QBF.budget.eval (List.length w))).out =
    Option.some (O (Audit.QBF.expand w))
```

**Citas directas** [`Machine.transducer_query`](General.md#auditmachinetransducer_query) · [`QBF.transducer_correct`](General.md#auditqbftransducer_correct)

### `Audit.QBF.sat_with_tqbf`

[Prueba](../../Audit/SAT.lean#L77) · [Axiomas](../axiomas.txt#L1143) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.QBF.sat_with_tqbf :
  Audit.Machine.DTime Audit.QBF.A Audit.QBF.SAT Audit.QBF.satProgram Audit.QBF.budget
```

**Citas directas** [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf)

### `Audit.QBF.sat_in_P_A`

[Prueba](../../Audit/SAT.lean#L82) · [Axiomas](../axiomas.txt#L1144) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 22

```lean
Audit.QBF.sat_in_P_A : Audit.Machine.PWith Audit.QBF.A Audit.QBF.SAT
```

**Citas directas** [`QBF.sat_with_tqbf`](General.md#auditqbfsat_with_tqbf)

### `Audit.QBF.tqbf_in_P_A`

[Prueba](../../Audit/SAT.lean#L84) · [Axiomas](../axiomas.txt#L1145) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.QBF.tqbf_in_P_A : Audit.Machine.PWith Audit.QBF.A Audit.QBF.TQBF
```

**Citas directas** [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`QBF.oracle_language`](General.md#auditqbforacle_language)

### `Audit.QBF.exists_yes`

[Prueba](../../Audit/SAT.lean#L89) · [Axiomas](../axiomas.txt#L1146) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.QBF.exists_yes : Audit.QBF.TQBF (Audit.QBF.encodeQBF [Audit.QBF.Quant.ex] (Audit.QBF.Matrix.var 0))
```

**Citas directas** [`QBF.tqbf_spec`](General.md#auditqbftqbf_spec)

### `Audit.QBF.forall_no`

[Prueba](../../Audit/SAT.lean#L92) · [Axiomas](../axiomas.txt#L1147) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.QBF.forall_no : ¬Audit.QBF.TQBF (Audit.QBF.encodeQBF [Audit.QBF.Quant.all] (Audit.QBF.Matrix.var 0))
```

**Citas directas** [`QBF.tqbf_spec`](General.md#auditqbftqbf_spec)

### `Audit.QBF.A_nonempty`

[Prueba](../../Audit/SAT.lean#L97) · [Axiomas](../axiomas.txt#L1148) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.QBF.A_nonempty : Audit.QBF.A ≠ Audit.Machine.empty
```

**Citas directas** [`QBF.exists_yes`](General.md#auditqbfexists_yes) · [`QBF.oracle_spec`](General.md#auditqbforacle_spec)

### `Audit.QBF.behavior_changes`

[Prueba](../../Audit/SAT.lean#L103) · [Axiomas](../axiomas.txt#L1149) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.QBF.behavior_changes : ¬Audit.Machine.SameBehavior Audit.QBF.A
```

**Citas directas** [`Machine.sameBehavior_iff`](General.md#auditmachinesamebehavior_iff) · [`QBF.A_nonempty`](General.md#auditqbfa_nonempty)

### `Audit.QBF.acceptance_changes`

[Prueba](../../Audit/SAT.lean#L106) · [Axiomas](../axiomas.txt#L1150) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.QBF.acceptance_changes : ¬Audit.Machine.SameAcceptance Audit.QBF.A
```

**Citas directas** [`Machine.sameAcceptance_iff`](General.md#auditmachinesameacceptance_iff) · [`QBF.A_nonempty`](General.md#auditqbfa_nonempty)

### `Audit.QBF.yes_instance`

[Prueba](../../Audit/SAT.lean#L109) · [Axiomas](../axiomas.txt#L1151) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.QBF.yes_instance : Audit.QBF.SAT (Audit.QBF.encodeSAT 1 (Audit.QBF.Matrix.var 0))
```

**Citas directas** [`QBF.sat_spec`](General.md#auditqbfsat_spec)

### `Audit.QBF.same_program_fails`

[Prueba](../../Audit/SAT.lean#L114) · [Axiomas](../axiomas.txt#L1152) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.QBF.same_program_fails :
  ¬∃ p, Audit.Machine.DTime Audit.Machine.empty Audit.QBF.SAT Audit.QBF.satProgram p
```

**Citas directas** [`Machine.out_unique`](General.md#auditmachineout_unique) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`QBF.yes_instance`](General.md#auditqbfyes_instance)

## [Audit/Simulation.lean](../../Audit/Simulation.lean)

### `Audit.Machine.withoutQueries_pure`

[Prueba](../../Audit/Simulation.lean#L22) · [Axiomas](../axiomas.txt#L1201) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.withoutQueries_pure (M : Audit.Machine.Program) :
  Audit.Machine.noOracle (List.map Audit.Machine.withoutQueries M)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.fetch_map`

[Prueba](../../Audit/Simulation.lean#L27) · [Axiomas](../axiomas.txt#L1202) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Machine.fetch_map (M : Audit.Machine.Program) (f : Audit.Machine.Instr → Audit.Machine.Instr)
  (pc : Nat) (hj : ∀ (k : Nat), f (Audit.Machine.Instr.jump k) = Audit.Machine.Instr.jump k) :
  Audit.Machine.fetch (List.map f M) pc = f (Audit.Machine.fetch M pc)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.step_map`

[Prueba](../../Audit/Simulation.lean#L34) · [Axiomas](../axiomas.txt#L1203) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Machine.step_map (M : Audit.Machine.Program) (f : Audit.Machine.Instr → Audit.Machine.Instr)
  (O O' : Audit.Machine.Oracle) (b b' : Bool)
  (hj : ∀ (k : Nat), f (Audit.Machine.Instr.jump k) = Audit.Machine.Instr.jump k)
  (he :
    ∀ (c : Audit.Machine.Config) (i : Audit.Machine.Instr),
      Audit.Machine.execute O b c (f i) = Audit.Machine.execute O' b' c i)
  (c : Audit.Machine.Config) : Audit.Machine.step (List.map f M) O b c = Audit.Machine.step M O' b' c
```

**Citas directas** [`Machine.fetch_map`](General.md#auditmachinefetch_map)

### `Audit.Machine.run_withoutQueries`

[Prueba](../../Audit/Simulation.lean#L41) · [Axiomas](../axiomas.txt#L1204) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Machine.run_withoutQueries (M : Audit.Machine.Program) (O : Audit.Machine.Oracle)
  (r : Audit.Machine.Path) (c : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.run (List.map Audit.Machine.withoutQueries M) O r c t =
    Audit.Machine.run M Audit.Machine.empty r c t
```

**Citas directas** [`Machine.step_map`](General.md#auditmachinestep_map)

### `Audit.Machine.run_withoutCoins`

[Prueba](../../Audit/Simulation.lean#L49) · [Axiomas](../axiomas.txt#L1205) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Machine.run_withoutCoins (M : Audit.Machine.Program) (O : Audit.Machine.Oracle)
  (r : Audit.Machine.Path) (c : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.run (List.map Audit.Machine.withoutCoins M) O r c t =
    Audit.Machine.run M O Audit.Machine.zeros c t
```

**Citas directas** [`Machine.step_map`](General.md#auditmachinestep_map)

### `Audit.Machine.pure_fixed`

[Prueba](../../Audit/Simulation.lean#L58) · [Axiomas](../axiomas.txt#L1206) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Machine.pure_fixed {M : Audit.Machine.Program} (h : Audit.Machine.noOracle M) :
  List.map Audit.Machine.withoutQueries M = M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.pure_invariant`

[Prueba](../../Audit/Simulation.lean#L64) · [Axiomas](../axiomas.txt#L1207) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Machine.pure_invariant {M : Audit.Machine.Program} (h : Audit.Machine.noOracle M)
  (O : Audit.Machine.Oracle) (r : Audit.Machine.Path) (c : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.run M O r c t = Audit.Machine.run M Audit.Machine.empty r c t
```

**Citas directas** [`Machine.pure_fixed`](General.md#auditmachinepure_fixed) · [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries)

### `Audit.Machine.sameBehavior_iff`

[Prueba](../../Audit/Simulation.lean#L74) · [Axiomas](../axiomas.txt#L1208) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.sameBehavior_iff (O : Audit.Machine.Oracle) :
  Audit.Machine.SameBehavior O ↔ O = Audit.Machine.empty
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.sameAcceptance_iff`

[Prueba](../../Audit/Simulation.lean#L88) · [Axiomas](../axiomas.txt#L1209) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Machine.sameAcceptance_iff (O : Audit.Machine.Oracle) :
  Audit.Machine.SameAcceptance O ↔ O = Audit.Machine.empty
```

**Citas directas** [`Machine.out_unique`](General.md#auditmachineout_unique)

## [Audit/Verdict.lean](../../Audit/Verdict.lean)

### `Audit.Verdict.modal_audit`

[Prueba](../../Audit/Verdict.lean#L24) · [Axiomas](../axiomas.txt#L1499) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 535

```lean
Audit.Verdict.modal_audit :
  ¬Audit.Modal.Derives Audit.Argument.premises Audit.Argument.goal ∧
    Audit.Modal.Reports.Derives Audit.Argument.premises Audit.Argument.goal ∧
      Audit.Modal.Reports.Derives Audit.Argument.premises
          (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
        ¬Audit.Modal.Reports.Derives Audit.Argument.premises
              (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
          Audit.Modal.Paraconsistent Audit.Modal.Reports.Derives ∧
            ¬Audit.Existence.Faithful Audit.Modal.Reports.Derives ∧
              Audit.Arbitrary.ExistsBare ∧
                (Audit.Arbitrary.ExistsFaithful ↔
                  Audit.Machine.P = Audit.Machine.NP ∧ Audit.Machine.P = Audit.Machine.PSPACE)
```

**Citas directas** [`Arbitrary.unknown_exists`](General.md#auditarbitraryunknown_exists) · [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff) · [`Argument.joint_conclusion_fails`](General.md#auditargumentjoint_conclusion_fails) · [`Modal.Reports.syntactic_witness`](Logic.md#auditmodalreportssyntactic_witness) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive) · [`Modal.adequacy`](Logic.md#auditmodaladequacy)

### `Audit.Verdict.consistent_premises`

[Prueba](../../Audit/Verdict.lean#L39) · [Axiomas](../axiomas.txt#L1500) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 412

```lean
Audit.Verdict.consistent_premises :
  (∀ (O : Audit.Machine.Oracle), Audit.Modal.Models Audit.Article.concrete O Audit.Argument.premises) ∧
    (∀ (O : Audit.Machine.Oracle) (p : Audit.Argument.Statement),
        ¬(Audit.Modal.Holds Audit.Article.concrete O p ∧
            Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.neg p))) ∧
      ∀ (O : Audit.Machine.Oracle) (c : Audit.Argument.Comparison),
        Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).dia ∧
          Audit.Modal.Holds Audit.Article.concrete O (Audit.Modal.Formula.atom c).neg.dia
```

**Citas directas** [`OracleWorlds.consistent_premises`](General.md#auditoracleworldsconsistent_premises) · [`OracleWorlds.two_possibilities`](General.md#auditoracleworldstwo_possibilities) · [`Results.all_premises`](General.md#auditresultsall_premises)

### `Audit.Verdict.existential_audit`

[Prueba](../../Audit/Verdict.lean#L48) · [Axiomas](../axiomas.txt#L1501) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 483

```lean
Audit.Verdict.existential_audit :
  Audit.Existence.SomeSystem ∧
    (∃ R,
        Audit.Modal.System R ∧
          Audit.Modal.DistinguishesPossibility R ∧
            Audit.Existence.Faithful R ∧ ¬Audit.Existence.DerivesArticle R) ∧
      (Audit.Existence.SomeFaithfulSystem ↔ Audit.Article.ordinaryConclusion) ∧
        (Audit.Positive.GlutWitness ↔ Audit.Article.ordinaryConclusion) ∧
          (Audit.Positive.PositiveWitness ↔ Audit.Machine.P Audit.QBF.TQBF)
```

**Citas directas** [`Existence.faithful_existence_iff`](General.md#auditexistencefaithful_existence_iff) · [`Existence.negative_witness`](General.md#auditexistencenegative_witness) · [`Existence.some_system`](General.md#auditexistencesome_system) · [`Positive.glut_iff`](General.md#auditpositiveglut_iff) · [`Positive.positive_iff`](General.md#auditpositivepositive_iff) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf)

### `Audit.Verdict.designation_is_not_a_decider`

[Prueba](../../Audit/Verdict.lean#L59) · [Axiomas](../axiomas.txt#L1502) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 406

```lean
Audit.Verdict.designation_is_not_a_decider :
  (∀ (O : Audit.Machine.Oracle),
      Audit.Modal.Models Audit.OracleWorlds.combined O Audit.Argument.premises ∧
        Audit.Modal.Holds Audit.OracleWorlds.combined O
            (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
          Audit.Modal.Holds Audit.OracleWorlds.combined O
            (Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np)) ∧
    Audit.Machine.NPWith Audit.Separation.B (Audit.Separation.ExistsLength Audit.Separation.B) ∧
      ¬Audit.Machine.PWith Audit.Separation.B (Audit.Separation.ExistsLength Audit.Separation.B)
```

**Citas directas** [`OracleWorlds.designation_is_not_a_decider`](General.md#auditoracleworldsdesignation_is_not_a_decider)

### `Audit.Verdict.inference`

[Prueba](../../Audit/Verdict.lean#L67) · [Axiomas](../axiomas.txt#L1503) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 443

```lean
Audit.Verdict.inference (c : Audit.Argument.Comparison) :
  Audit.Modal.Derives Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.A c) ∧
    ¬Audit.Modal.Derives Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c) ∧
      ¬Audit.Modal.Entails Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c) ∧
        ¬Audit.Argument.transfer Audit.Modal.World.A c ∧ ¬Audit.Article.uniformTransfer c
```

**Citas directas** [`Argument.conclusion_fails`](General.md#auditargumentconclusion_fails) · [`Argument.equivalence_fails`](General.md#auditargumentequivalence_fails) · [`Modal.selection_derivable`](Logic.md#auditmodalselection_derivable) · [`Modal.transfer_underivable`](Logic.md#auditmodaltransfer_underivable) · [`Results.no_uniform_transfer`](General.md#auditresultsno_uniform_transfer)

### `Audit.Verdict.modal_respects_classical`

[Prueba](../../Audit/Verdict.lean#L81) · [Axiomas](../axiomas.txt#L1504) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Verdict.modal_respects_classical : Audit.Verdict.RespectsClassical Audit.Modal.Entails
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Verdict.bivalent_obstruction`

[Prueba](../../Audit/Verdict.lean#L84) · [Axiomas](../axiomas.txt#L1505) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Verdict.bivalent_obstruction {R : Audit.Existence.Logic} (h : Audit.Verdict.RespectsClassical R)
  (c : Audit.Argument.Comparison) :
  ¬R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.coexistence`](General.md#auditargumentcoexistence) · [`Argument.counter_bivalent`](General.md#auditargumentcounter_bivalent) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Verdict.implementation_iff_sat`

[Prueba](../../Audit/Verdict.lean#L95) · [Axiomas](../axiomas.txt#L1506) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 27

```lean
Audit.Verdict.implementation_iff_sat :
  Audit.Verdict.OrdinarySATImplementation ↔ Audit.Machine.P Audit.QBF.SAT
```

**Citas directas** [`Machine.ordinary_P`](General.md#auditmachineordinary_p) · [`QBF.sat_with_tqbf`](General.md#auditqbfsat_with_tqbf)

### `Audit.Verdict.implementation_iff_np`

[Prueba](../../Audit/Verdict.lean#L111) · [Axiomas](../axiomas.txt#L1507) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 366

```lean
Audit.Verdict.implementation_iff_np :
  Audit.Verdict.OrdinarySATImplementation ↔ Audit.Machine.P = Audit.Machine.NP
```

**Citas directas** [`Cook.ordinary_iff_sat`](Cook.md#auditcookordinary_iff_sat) · [`Verdict.implementation_iff_sat`](General.md#auditverdictimplementation_iff_sat)

### `Audit.Verdict.oracle_algorithm`

[Prueba](../../Audit/Verdict.lean#L116) · [Axiomas](../axiomas.txt#L1508) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 377

```lean
Audit.Verdict.oracle_algorithm :
  Audit.Machine.DTime Audit.QBF.A Audit.QBF.SAT Audit.QBF.satProgram Audit.QBF.budget ∧
    (¬∃ p, Audit.Machine.DTime Audit.Machine.empty Audit.QBF.SAT Audit.QBF.satProgram p) ∧
      ¬Audit.Machine.SameBehavior Audit.QBF.A ∧
        ¬Audit.Machine.SameAcceptance Audit.QBF.A ∧
          (Audit.Verdict.OrdinarySATImplementation ↔ Audit.Machine.P = Audit.Machine.NP)
```

**Citas directas** [`QBF.acceptance_changes`](General.md#auditqbfacceptance_changes) · [`QBF.behavior_changes`](General.md#auditqbfbehavior_changes) · [`QBF.same_program_fails`](General.md#auditqbfsame_program_fails) · [`QBF.sat_with_tqbf`](General.md#auditqbfsat_with_tqbf) · [`Verdict.implementation_iff_np`](General.md#auditverdictimplementation_iff_np)

### `Audit.Verdict.class_invariance_iff`

[Prueba](../../Audit/Verdict.lean#L123) · [Axiomas](../axiomas.txt#L1509) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 361

```lean
Audit.Verdict.class_invariance_iff :
  Audit.Machine.PWith Audit.QBF.A = Audit.Machine.P ∧
      Audit.Machine.NPWith Audit.QBF.A = Audit.Machine.NP ∧
        Audit.Machine.PSPACEWith Audit.QBF.A = Audit.Machine.PSPACE ↔
    Audit.Article.ordinaryConclusion
```

**Citas directas** [`QBF.space_oracle_closed`](QBF.md#auditqbfspace_oracle_closed) · [`Results.A_collapse`](General.md#auditresultsa_collapse)

### `Audit.Verdict.open_obligations`

[Prueba](../../Audit/Verdict.lean#L134) · [Axiomas](../axiomas.txt#L1510) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 436

```lean
Audit.Verdict.open_obligations :
  (Audit.Article.concreteTransfer Audit.Argument.Comparison.np ↔ Audit.Machine.P = Audit.Machine.NP) ∧
    (Audit.Article.concreteTransfer Audit.Argument.Comparison.space ↔
        Audit.Machine.P = Audit.Machine.PSPACE) ∧
      (Audit.Machine.P = Audit.Machine.NP ↔ Audit.Machine.P Audit.QBF.SAT) ∧
        (Audit.Article.ordinaryConclusion ↔ Audit.Machine.P Audit.QBF.TQBF) ∧
          (Audit.Results.PolynomialSimulation Audit.QBF.A ↔ Audit.Article.ordinaryConclusion)
```

**Citas directas** [`Cook.ordinary_iff_sat`](Cook.md#auditcookordinary_iff_sat) · [`Results.np_bridge_iff`](General.md#auditresultsnp_bridge_iff) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Results.simulation_A_iff`](General.md#auditresultssimulation_a_iff) · [`Results.space_bridge_iff`](General.md#auditresultsspace_bridge_iff)

### `Audit.Verdict.relativized_results`

[Prueba](../../Audit/Verdict.lean#L144) · [Axiomas](../axiomas.txt#L1511) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 456

```lean
Audit.Verdict.relativized_results :
  Audit.Machine.CompleteFor Audit.Machine.NP Audit.QBF.SAT ∧
    Audit.Machine.CompleteFor Audit.Machine.PSPACE Audit.QBF.TQBF ∧
      Audit.Machine.PWith Audit.QBF.A = Audit.Machine.NPWith Audit.QBF.A ∧
        Audit.Machine.NPWith Audit.QBF.A = Audit.Machine.PSPACEWith Audit.QBF.A ∧
          Audit.Machine.PSPACEWith Audit.QBF.A = Audit.Machine.PSPACE ∧
            Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.NPWith Audit.Separation.B ∧
              Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.PSPACEWith Audit.Separation.B ∧
                Audit.QBF.A ≠ Audit.Separation.B
```

**Citas directas** [`Article.distinct_oracles`](General.md#auditarticledistinct_oracles) · [`Cook.sat_complete`](Cook.md#auditcooksat_complete) · [`Results.A_chain`](General.md#auditresultsa_chain) · [`Results.B_space_separates`](General.md#auditresultsb_space_separates) · [`Results.tqbf_complete`](General.md#auditresultstqbf_complete) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)
