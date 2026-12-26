# Firmas de Modal

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Modal/Frames.lean](../../Audit/Modal/Frames.lean)

### `Audit.Argument.frame_iff`

[Prueba](../../Audit/Modal/Frames.lean#L17) · [Axiomas](../axiomas.txt#L653) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Argument.frame_iff {W : Type} (F : Audit.Modal.Frame W) (c : Audit.Argument.Comparison) :
  Audit.Argument.ValidOn F Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c) ↔
    F.name Audit.Modal.World.A = F.name Audit.Modal.World.ordinary
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Argument.bivalent_on_distinct`

[Prueba](../../Audit/Modal/Frames.lean#L33) · [Axiomas](../axiomas.txt#L654) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Argument.bivalent_on_distinct {W : Type} {F : Audit.Modal.Frame W}
  (hd : Audit.Modal.Pool.Distinct F) :
  ∃ v,
    Audit.Modal.Bivalent { toFrame := F, val := v } ∧
      (∀ (w : W), Audit.Modal.Models { toFrame := F, val := v } w Audit.Argument.premises) ∧
        ∀ (w : W) (c : Audit.Argument.Comparison),
          ¬Audit.Modal.Holds { toFrame := F, val := v } w
              (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Argument.any_accessibility`

[Prueba](../../Audit/Modal/Frames.lean#L44) · [Axiomas](../axiomas.txt#L655) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Argument.any_accessibility {W : Type} {R : Audit.Modal.Relation Audit.Argument.Comparison}
  {F : Audit.Modal.Frame W} (hd : Audit.Modal.Pool.Distinct F)
  (hs :
    ∀ (v : Audit.Modal.Valuation W Audit.Argument.Comparison),
      Audit.Modal.Bivalent { toFrame := F, val := v } → Audit.Modal.SoundIn R { toFrame := F, val := v })
  (c : Audit.Argument.Comparison) :
  ¬R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.bivalent_on_distinct`](Modal.md#auditargumentbivalent_on_distinct)

## [Audit/Modal/Laws.lean](../../Audit/Modal/Laws.lean)

### `Audit.Modal.universal_equivalence`

[Prueba](../../Audit/Modal/Laws.lean#L18) · [Axiomas](../axiomas.txt#L656) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.universal_equivalence {W : Type} {F : Audit.Modal.Frame W} (h : Audit.Modal.Universal F) :
  Audit.Modal.EquivalenceFrame F
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.box_T`

[Prueba](../../Audit/Modal/Laws.lean#L23) · [Axiomas](../axiomas.txt#L657) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Modal.box_T {α W : Type} {M : Audit.Modal.Model W α} {w : W} {p : Audit.Modal.Formula α}
  (h : Audit.Modal.Reflexive M.toFrame) (hp : Audit.Modal.Holds M w p.box) : Audit.Modal.Holds M w p
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box)

### `Audit.Modal.box_four`

[Prueba](../../Audit/Modal/Laws.lean#L26) · [Axiomas](../axiomas.txt#L658) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Modal.box_four {α W : Type} {M : Audit.Modal.Model W α} {w : W} {p : Audit.Modal.Formula α}
  (h : Audit.Modal.Transitive M.toFrame) (hp : Audit.Modal.Holds M w p.box) :
  Audit.Modal.Holds M w p.box.box
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box)

### `Audit.Modal.dia_five`

[Prueba](../../Audit/Modal/Laws.lean#L31) · [Axiomas](../axiomas.txt#L659) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Modal.dia_five {α W : Type} {M : Audit.Modal.Model W α} {w : W} {p : Audit.Modal.Formula α}
  (h : Audit.Modal.EquivalenceFrame M.toFrame) (hp : Audit.Modal.Holds M w p.dia) :
  Audit.Modal.Holds M w p.dia.box
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.holds_dia`](General.md#auditmodalholds_dia)

### `Audit.Modal.name_to_dia`

[Prueba](../../Audit/Modal/Laws.lean#L37) · [Axiomas](../axiomas.txt#L660) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Modal.name_to_dia {α W : Type} {M : Audit.Modal.Model W α} {w : W} {p : Audit.Modal.Formula α}
  {i : Audit.Modal.World} (h : M.rel w (M.name i))
  (hp : Audit.Modal.Holds M w (Audit.Modal.Formula.atW i p)) : Audit.Modal.Holds M w p.dia
```

**Citas directas** [`Modal.holds_dia`](General.md#auditmodalholds_dia)

### `Audit.Modal.box_to_actual_iff`

[Prueba](../../Audit/Modal/Laws.lean#L45) · [Axiomas](../axiomas.txt#L661) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.box_to_actual_iff {W : Type} (F : Audit.Modal.Frame W) (w : W) :
  (∀ (v : Audit.Modal.Valuation W Unit) (p : Audit.Modal.Formula Unit),
      Audit.Modal.Holds { toFrame := F, val := v } w p.box →
        Audit.Modal.Holds { toFrame := F, val := v } w p) ↔
    F.rel w w
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box)

### `Audit.Modal.possible_to_actual_iff`

[Prueba](../../Audit/Modal/Laws.lean#L53) · [Axiomas](../axiomas.txt#L662) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.possible_to_actual_iff {W : Type} (F : Audit.Modal.Frame W) (w : W) :
  (∀ (v : Audit.Modal.Valuation W Unit) (p : Audit.Modal.Formula Unit),
      Audit.Modal.Holds { toFrame := F, val := v } w p.dia →
        Audit.Modal.Holds { toFrame := F, val := v } w p) ↔
    ∀ (u : W), F.rel w u → u = w
```

**Citas directas** [`Modal.holds_dia`](General.md#auditmodalholds_dia)

### `Audit.Modal.name_to_actual_iff`

[Prueba](../../Audit/Modal/Laws.lean#L63) · [Axiomas](../axiomas.txt#L663) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.name_to_actual_iff {W : Type} (F : Audit.Modal.Frame W) (i : Audit.Modal.World) (w : W) :
  (∀ (v : Audit.Modal.Valuation W Unit) (p : Audit.Modal.Formula Unit),
      Audit.Modal.Holds { toFrame := F, val := v } w (Audit.Modal.Formula.atW i p) →
        Audit.Modal.Holds { toFrame := F, val := v } w p) ↔
    F.name i = w
```

**Citas directas** [`Modal.holds_at`](General.md#auditmodalholds_at)

### `Audit.Modal.classical_fragment`

[Prueba](../../Audit/Modal/Laws.lean#L75) · [Axiomas](../axiomas.txt#L664) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.classical_fragment {α W : Type} {M : Audit.Modal.Model W α} (h : Audit.Modal.Bivalent M) (w : W)
  (p : Audit.Modal.Formula α) : Audit.Modal.Against M w p ↔ ¬Audit.Modal.Holds M w p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.no_glut`

[Prueba](../../Audit/Modal/Laws.lean#L92) · [Axiomas](../axiomas.txt#L665) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.no_glut {α W : Type} {M : Audit.Modal.Model W α} (h : Audit.Modal.Bivalent M) (w : W)
  (p : Audit.Modal.Formula α) : ¬(Audit.Modal.Holds M w p ∧ Audit.Modal.Holds M w p.neg)
```

**Citas directas** [`Modal.classical_fragment`](Modal.md#auditmodalclassical_fragment)

### `Audit.Modal.inconsistency_possible`

[Prueba](../../Audit/Modal/Laws.lean#L100) · [Axiomas](../axiomas.txt#L666) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Modal.inconsistency_possible :
  Audit.Modal.Models Audit.Modal.inconsistent ()
      [Audit.Modal.Formula.atom Bool.true, (Audit.Modal.Formula.atom Bool.true).neg] ∧
    ¬Audit.Modal.Holds Audit.Modal.inconsistent () (Audit.Modal.Formula.atom Bool.false)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Modal.non_explosion`

[Prueba](../../Audit/Modal/Laws.lean#L105) · [Axiomas](../axiomas.txt#L667) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Modal.non_explosion :
  ¬Audit.Modal.Entails [Audit.Modal.Formula.atom Bool.true, (Audit.Modal.Formula.atom Bool.true).neg]
      (Audit.Modal.Formula.atom Bool.false)
```

**Citas directas** [`Modal.inconsistency_possible`](Modal.md#auditmodalinconsistency_possible)

### `Audit.Modal.modal_non_explosion`

[Prueba](../../Audit/Modal/Laws.lean#L109) · [Axiomas](../axiomas.txt#L668) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Modal.modal_non_explosion :
  ¬Audit.Modal.Entails
      [(Audit.Modal.Formula.atom Bool.true).box, (Audit.Modal.Formula.atom Bool.true).neg.box]
      (Audit.Modal.Formula.atom Bool.false).dia
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.holds_dia`](General.md#auditmodalholds_dia) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Modal.material_detachment_fails`

[Prueba](../../Audit/Modal/Laws.lean#L118) · [Axiomas](../axiomas.txt#L669) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Modal.material_detachment_fails :
  ¬Audit.Modal.Entails
      [Audit.Modal.Formula.atom Bool.true,
        Audit.Modal.bicond (Audit.Modal.Formula.atom Bool.true) (Audit.Modal.Formula.atom Bool.false)]
      (Audit.Modal.Formula.atom Bool.false)
```

**Citas directas** [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Modal.inconsistency_possible`](Modal.md#auditmodalinconsistency_possible) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

## [Audit/Modal/Pooling.lean](../../Audit/Modal/Pooling.lean)

### `Audit.Modal.Pool.source_at`

[Prueba](../../Audit/Modal/Pooling.lean#L35) · [Axiomas](../axiomas.txt#L670) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.Pool.source_at {W : Type} {F : Audit.Modal.Frame W} (hd : Audit.Modal.Pool.Distinct F)
  (g : Audit.Modal.Pool.Grouping) (i : Audit.Modal.World) (u : W) :
  Audit.Modal.Pool.Source F g (F.name i) u ↔ ∃ k, u = F.name k ∧ g i = g k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Pool.same_sources`

[Prueba](../../Audit/Modal/Pooling.lean#L44) · [Axiomas](../axiomas.txt#L671) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Modal.Pool.same_sources {W : Type} {F : Audit.Modal.Frame W} {g : Audit.Modal.Pool.Grouping}
  {i j : Audit.Modal.World} (hd : Audit.Modal.Pool.Distinct F) (hg : g i = g j) :
  Audit.Modal.Pool.Source F g (F.name i) = Audit.Modal.Pool.Source F g (F.name j)
```

**Citas directas** [`Modal.Pool.source_at`](Modal.md#auditmodalpoolsource_at)

### `Audit.Modal.Pool.collect_eq`

[Prueba](../../Audit/Modal/Pooling.lean#L50) · [Axiomas](../axiomas.txt#L672) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Modal.Pool.collect_eq {W α : Type} {F : Audit.Modal.Frame W} {g : Audit.Modal.Pool.Grouping}
  {i j : Audit.Modal.World} (hd : Audit.Modal.Pool.Distinct F) (v : Audit.Modal.Valuation W α)
  (hg : g i = g j) (a : α) :
  Audit.Modal.Pool.collect F g v (F.name i) a = Audit.Modal.Pool.collect F g v (F.name j) a
```

**Citas directas** [`Modal.Pool.same_sources`](Modal.md#auditmodalpoolsame_sources)

### `Audit.Modal.Pool.collect_fixed`

[Prueba](../../Audit/Modal/Pooling.lean#L55) · [Axiomas](../axiomas.txt#L673) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Pool.collect_fixed {W α : Type} {g : Audit.Modal.Pool.Grouping} (F : Audit.Modal.Frame W)
  (v : Audit.Modal.Valuation W α)
  (h : ∀ (i j : Audit.Modal.World), g i = g j → ∀ (a : α), v (F.name i) a = v (F.name j) a) :
  v = Audit.Modal.Pool.collect F g v
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Pool.generated_iff`

[Prueba](../../Audit/Modal/Pooling.lean#L67) · [Axiomas](../axiomas.txt#L674) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 5

```lean
Audit.Modal.Pool.generated_iff {W α : Type} {M : Audit.Modal.Model W α} {g : Audit.Modal.Pool.Grouping}
  (hu : Audit.Modal.Universal M.toFrame) (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Modal.Pool.generated g M ↔
    ∀ (i j : Audit.Modal.World), g i = g j → ∀ (a : α), M.val (M.name i) a = M.val (M.name j) a
```

**Citas directas** [`Modal.Pool.collect_eq`](Modal.md#auditmodalpoolcollect_eq) · [`Modal.Pool.collect_fixed`](Modal.md#auditmodalpoolcollect_fixed)

### `Audit.Modal.Pool.same_eval`

[Prueba](../../Audit/Modal/Pooling.lean#L77) · [Axiomas](../axiomas.txt#L675) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 6

```lean
Audit.Modal.Pool.same_eval {W α : Type} {M : Audit.Modal.Model W α} {g : Audit.Modal.Pool.Grouping}
  {i j : Audit.Modal.World} (hM : Audit.Modal.Pool.generated g M) (hg : g i = g j)
  (p : Audit.Modal.Formula α) : Audit.Modal.eval M (M.name i) p = Audit.Modal.eval M (M.name j) p
```

**Citas directas** [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff)

### `Audit.Modal.Pool.stable`

[Prueba](../../Audit/Modal/Pooling.lean#L89) · [Axiomas](../axiomas.txt#L676) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Modal.Pool.stable {α : Type} (g : Audit.Modal.Pool.Grouping) :
  Audit.Modal.Stable fun {U} => Audit.Modal.Pool.generated g
```

**Citas directas** [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval)

### `Audit.Modal.Pool.transfer`

[Prueba](../../Audit/Modal/Pooling.lean#L94) · [Axiomas](../axiomas.txt#L677) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Modal.Pool.transfer {α : Type} {g : Audit.Modal.Pool.Grouping} {i j : Audit.Modal.World}
  (hg : g i = g j) (p : Audit.Modal.Formula α) :
  Audit.Modal.Pool.consequence g [Audit.Modal.Formula.atW i p] (Audit.Modal.Formula.atW j p)
```

**Citas directas** [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval) · [`Modal.holds_at`](General.md#auditmodalholds_at)

### `Audit.Modal.Pool.transfer_in`

[Prueba](../../Audit/Modal/Pooling.lean#L102) · [Axiomas](../axiomas.txt#L678) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 11

```lean
Audit.Modal.Pool.transfer_in {α : Type} {g : Audit.Modal.Pool.Grouping} {i j : Audit.Modal.World}
  {Γ : List (Audit.Modal.Formula α)} {p : Audit.Modal.Formula α} (hg : g i = g j)
  (h : Audit.Modal.Formula.atW i p ∈ Γ) : Audit.Modal.Pool.consequence g Γ (Audit.Modal.Formula.atW j p)
```

**Citas directas** [`Modal.Pool.transfer`](Modal.md#auditmodalpooltransfer) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

## [Audit/Modal/Reports.lean](../../Audit/Modal/Reports.lean)

### `Audit.Modal.Reports.below_refl`

[Prueba](../../Audit/Modal/Reports.lean#L27) · [Axiomas](../axiomas.txt#L679) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Reports.below_refl (x : Audit.Modal.Value) : Audit.Modal.Reports.Below x x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Reports.other`

[Prueba](../../Audit/Modal/Reports.lean#L29) · [Axiomas](../axiomas.txt#L680) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Reports.other {W α : Type} {M : Audit.Modal.Model W α} {u : W}
  (h : u ≠ M.name Audit.Modal.World.ordinary) (a : α) : (Audit.Modal.Reports.summary M).val u a = M.val u a
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Reports.at_summary`

[Prueba](../../Audit/Modal/Reports.lean#L37) · [Axiomas](../axiomas.txt#L681) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Reports.at_summary {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) (a : α) :
  (Audit.Modal.Reports.summary M).val (M.name Audit.Modal.World.ordinary) a =
    { pos := ∃ w, (M.val w a).pos, neg := ∃ w, (M.val w a).neg }
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Reports.generated_iff`

[Prueba](../../Audit/Modal/Reports.lean#L46) · [Axiomas](../axiomas.txt#L682) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Modal.Reports.generated_iff {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Modal.Reports.generated M ↔
    ∀ (w : W) (a : α), Audit.Modal.Reports.Below (M.val w a) (M.val (M.name Audit.Modal.World.ordinary) a)
```

**Citas directas** [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Reports.below_eval`

[Prueba](../../Audit/Modal/Reports.lean#L64) · [Axiomas](../axiomas.txt#L683) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Modal.Reports.below_eval {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) {w v : W} (p : Audit.Modal.Formula α)
  (hv : ∀ (a : α), Audit.Modal.Reports.Below (M.val w a) (M.val v a)) :
  Audit.Modal.Reports.Below (Audit.Modal.eval M w p) (Audit.Modal.eval M v p)
```

**Citas directas** [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl)

### `Audit.Modal.Reports.upwards`

[Prueba](../../Audit/Modal/Reports.lean#L80) · [Axiomas](../axiomas.txt#L684) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Modal.Reports.upwards {W α : Type} {M : Audit.Modal.Model W α} (h : Audit.Modal.Reports.generated M)
  (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Reports.Below (Audit.Modal.eval M w p)
    (Audit.Modal.eval M (M.name Audit.Modal.World.ordinary) p)
```

**Citas directas** [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff)

### `Audit.Modal.Reports.stable`

[Prueba](../../Audit/Modal/Reports.lean#L84) · [Axiomas](../axiomas.txt#L685) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Modal.Reports.stable {α : Type} : Audit.Modal.Stable fun {U} => Audit.Modal.Reports.generated
```

**Citas directas** [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.Reports.upwards`](Modal.md#auditmodalreportsupwards)

### `Audit.Modal.Reports.transfer`

[Prueba](../../Audit/Modal/Reports.lean#L89) · [Axiomas](../axiomas.txt#L686) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Modal.Reports.transfer {α : Type} (i : Audit.Modal.World) (p : Audit.Modal.Formula α) :
  Audit.Modal.Reports.consequence [Audit.Modal.Formula.atW i p]
    (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p)
```

**Citas directas** [`Modal.Reports.upwards`](Modal.md#auditmodalreportsupwards)

### `Audit.Modal.Reports.possible_to_report`

[Prueba](../../Audit/Modal/Reports.lean#L94) · [Axiomas](../axiomas.txt#L687) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Modal.Reports.possible_to_report {α : Type} (p : Audit.Modal.Formula α) :
  Audit.Modal.Reports.consequence [p.dia] (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p)
```

**Citas directas** [`Modal.Reports.upwards`](Modal.md#auditmodalreportsupwards) · [`Modal.holds_dia`](General.md#auditmodalholds_dia)

### `Audit.Modal.Reports.test_generated`

[Prueba](../../Audit/Modal/Reports.lean#L100) · [Axiomas](../axiomas.txt#L688) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Modal.Reports.test_generated {α : Type} : Audit.Modal.Reports.generated Audit.Modal.Pool.test
```

**Citas directas** [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff)

### `Audit.Modal.Reports.is_system`

[Prueba](../../Audit/Modal/Reports.lean#L104) · [Axiomas](../axiomas.txt#L689) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Modal.Reports.is_system {α : Type} (a : α) : Audit.Modal.System Audit.Modal.Reports.consequence
```

**Citas directas** [`Modal.Reports.stable`](Modal.md#auditmodalreportsstable) · [`Modal.Reports.test_generated`](Modal.md#auditmodalreportstest_generated) · [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Modal.Reports.genuinely_modal`

[Prueba](../../Audit/Modal/Reports.lean#L111) · [Axiomas](../axiomas.txt#L690) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Modal.Reports.genuinely_modal {α : Type} (a : α) :
  Audit.Modal.DistinguishesPossibility Audit.Modal.Reports.consequence
```

**Citas directas** [`Modal.Reports.test_generated`](Modal.md#auditmodalreportstest_generated) · [`Modal.holds_dia`](General.md#auditmodalholds_dia) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

## [Audit/Modal/Systems.lean](../../Audit/Modal/Systems.lean)

### `Audit.Modal.semantic_tarski`

[Prueba](../../Audit/Modal/Systems.lean#L47) · [Axiomas](../axiomas.txt#L691) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.semantic_tarski {α : Type} (C : Audit.Modal.Family α) :
  Audit.Modal.Tarski (Audit.Modal.Consequence fun {U} => C)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.semantic_subst`

[Prueba](../../Audit/Modal/Systems.lean#L52) · [Axiomas](../axiomas.txt#L692) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Modal.semantic_subst {α : Type} {C : Audit.Modal.Family α} (h : Audit.Modal.Stable fun {U} => C) :
  Audit.Modal.Substitution (Audit.Modal.Consequence fun {U} => C)
```

**Citas directas** [`Modal.eval_subst`](General.md#auditmodaleval_subst) · [`Modal.models_subst`](General.md#auditmodalmodels_subst)

### `Audit.Modal.semantic_system`

[Prueba](../../Audit/Modal/Systems.lean#L58) · [Axiomas](../axiomas.txt#L693) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Modal.semantic_system {α : Type} {C : Audit.Modal.Family α} (hs : Audit.Modal.Stable fun {U} => C)
  (hn : Audit.Modal.Paraconsistent (Audit.Modal.Consequence fun {U} => C)) :
  Audit.Modal.System (Audit.Modal.Consequence fun {U} => C)
```

**Citas directas** [`Modal.semantic_subst`](Modal.md#auditmodalsemantic_subst) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Modal.system_paraconsistent`

[Prueba](../../Audit/Modal/Systems.lean#L62) · [Axiomas](../axiomas.txt#L694) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.system_paraconsistent {α : Type} {R : Audit.Modal.Relation α} (h : Audit.Modal.System R) :
  Audit.Modal.Paraconsistent R
```

**Citas directas** [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

### `Audit.Modal.entailment_system`

[Prueba](../../Audit/Modal/Systems.lean#L65) · [Axiomas](../axiomas.txt#L695) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Modal.entailment_system {α : Type} (a b : α) (hne : a ≠ b) : Audit.Modal.System Audit.Modal.Entails
```

**Citas directas** [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

## [Audit/Modal/Witness.lean](../../Audit/Modal/Witness.lean)

### `Audit.Modal.Pool.four_universal`

[Prueba](../../Audit/Modal/Witness.lean#L13) · [Axiomas](../axiomas.txt#L696) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Pool.four_universal : Audit.Modal.Universal Audit.Modal.Pool.four
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Pool.four_distinct`

[Prueba](../../Audit/Modal/Witness.lean#L14) · [Axiomas](../axiomas.txt#L697) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Pool.four_distinct : Audit.Modal.Pool.Distinct Audit.Modal.Pool.four
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Pool.test_generated`

[Prueba](../../Audit/Modal/Witness.lean#L21) · [Axiomas](../axiomas.txt#L698) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Modal.Pool.test_generated {α : Type} (g : Audit.Modal.Pool.Grouping) :
  Audit.Modal.Pool.generated g Audit.Modal.Pool.test
```

**Citas directas** [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff)

### `Audit.Modal.Pool.non_explosive`

[Prueba](../../Audit/Modal/Witness.lean#L24) · [Axiomas](../axiomas.txt#L699) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Modal.Pool.non_explosive {α : Type} (g : Audit.Modal.Pool.Grouping) (a : α) :
  Audit.Modal.Paraconsistent (Audit.Modal.Pool.consequence g)
```

**Citas directas** [`Modal.Pool.test_generated`](Modal.md#auditmodalpooltest_generated) · [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Modal.Pool.genuinely_modal`

[Prueba](../../Audit/Modal/Witness.lean#L31) · [Axiomas](../axiomas.txt#L700) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Modal.Pool.genuinely_modal {α : Type} (g : Audit.Modal.Pool.Grouping) (a : α) :
  Audit.Modal.DistinguishesPossibility (Audit.Modal.Pool.consequence g)
```

**Citas directas** [`Modal.Pool.test_generated`](Modal.md#auditmodalpooltest_generated) · [`Modal.holds_dia`](General.md#auditmodalholds_dia) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Modal.Pool.is_system`

[Prueba](../../Audit/Modal/Witness.lean#L38) · [Axiomas](../axiomas.txt#L701) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.Modal.Pool.is_system {α : Type} (g : Audit.Modal.Pool.Grouping) (a : α) :
  Audit.Modal.System (Audit.Modal.Pool.consequence g)
```

**Citas directas** [`Modal.Pool.non_explosive`](Modal.md#auditmodalpoolnon_explosive) · [`Modal.Pool.stable`](Modal.md#auditmodalpoolstable) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Modal.Pool.transfer_iff`

[Prueba](../../Audit/Modal/Witness.lean#L43) · [Axiomas](../axiomas.txt#L702) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Modal.Pool.transfer_iff {α : Type} (g : Audit.Modal.Pool.Grouping) (i j : Audit.Modal.World) (a : α) :
  Audit.Modal.Pool.consequence g [Audit.Modal.Formula.atW i (Audit.Modal.Formula.atom a)]
      (Audit.Modal.Formula.atW j (Audit.Modal.Formula.atom a)) ↔
    g i = g j
```

**Citas directas** [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Pool.transfer`](Modal.md#auditmodalpooltransfer) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)
