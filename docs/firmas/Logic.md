# Firmas de Logic

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Logic/Adequacy.lean](../../Audit/Logic/Adequacy.lean)

### `Audit.Modal.adequacy`

[Prueba](../../Audit/Logic/Adequacy.lean#L17) · [Axiomas](../axiomas.txt#L581) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 30

```lean
Audit.Modal.adequacy {α : Type} (Γ : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) :
  Audit.Modal.Derives Γ p ↔ Audit.Modal.Entails Γ p
```

**Citas directas** [`Modal.Filtration.goal_preserved`](Logic.md#auditmodalfiltrationgoal_preserved) · [`Modal.Filtration.premises_preserved`](Logic.md#auditmodalfiltrationpremises_preserved) · [`Modal.local_adequacy`](Logic.md#auditmodallocal_adequacy)

### `Audit.Modal.finite_countermodel`

[Prueba](../../Audit/Logic/Adequacy.lean#L29) · [Axiomas](../axiomas.txt#L582) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 31

```lean
Audit.Modal.finite_countermodel {α : Type} {Γ : List (Audit.Modal.Formula α)} {p : Audit.Modal.Formula α}
  (h : ¬Audit.Modal.Entails Γ p) :
  ∃ T w v,
    Audit.Modal.Models { toFrame := T.diagram.frame, val := v } w Γ ∧
      ¬Audit.Modal.Holds { toFrame := T.diagram.frame, val := v } w p
```

**Citas directas** [`Modal.adequacy`](Logic.md#auditmodaladequacy) · [`Modal.local_adequacy`](Logic.md#auditmodallocal_adequacy)

### `Audit.Modal.no_derivation_of_explosion`

[Prueba](../../Audit/Logic/Adequacy.lean#L41) · [Axiomas](../axiomas.txt#L583) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Modal.no_derivation_of_explosion :
  ¬Audit.Modal.Derives [Audit.Modal.Formula.atom Bool.true, (Audit.Modal.Formula.atom Bool.true).neg]
      (Audit.Modal.Formula.atom Bool.false)
```

**Citas directas** [`Modal.adequacy`](Logic.md#auditmodaladequacy) · [`Modal.non_explosion`](Modal.md#auditmodalnon_explosion)

### `Audit.Modal.no_derivation_modal_explosion`

[Prueba](../../Audit/Logic/Adequacy.lean#L45) · [Axiomas](../axiomas.txt#L584) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 36

```lean
Audit.Modal.no_derivation_modal_explosion :
  ¬Audit.Modal.Derives
      [(Audit.Modal.Formula.atom Bool.true).box, (Audit.Modal.Formula.atom Bool.true).neg.box]
      (Audit.Modal.Formula.atom Bool.false).dia
```

**Citas directas** [`Modal.adequacy`](Logic.md#auditmodaladequacy) · [`Modal.modal_non_explosion`](Modal.md#auditmodalmodal_non_explosion)

### `Audit.Modal.selection_derivable`

[Prueba](../../Audit/Logic/Adequacy.lean#L51) · [Axiomas](../axiomas.txt#L585) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 32

```lean
Audit.Modal.selection_derivable (c : Audit.Argument.Comparison) :
  Audit.Modal.Derives Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.A c)
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.adequacy`](Logic.md#auditmodaladequacy)

### `Audit.Modal.transfer_underivable`

[Prueba](../../Audit/Logic/Adequacy.lean#L54) · [Axiomas](../axiomas.txt#L586) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 39

```lean
Audit.Modal.transfer_underivable (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Derives Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.conclusion_fails`](General.md#auditargumentconclusion_fails) · [`Modal.adequacy`](Logic.md#auditmodaladequacy)

### `Audit.Modal.contradiction_insufficient`

[Prueba](../../Audit/Logic/Adequacy.lean#L57) · [Axiomas](../axiomas.txt#L587) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Modal.contradiction_insufficient (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Derives (Audit.Argument.separation Audit.Modal.World.A c :: Audit.Argument.premises)
      (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.even_with_contradiction`](General.md#auditargumenteven_with_contradiction) · [`Modal.adequacy`](Logic.md#auditmodaladequacy)

### `Audit.Modal.strengthened_underivable`

[Prueba](../../Audit/Logic/Adequacy.lean#L61) · [Axiomas](../axiomas.txt#L588) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 40

```lean
Audit.Modal.strengthened_underivable (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Derives (Audit.Argument.strengthened c)
      (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.strong_failure`](General.md#auditargumentstrong_failure) · [`Modal.adequacy`](Logic.md#auditmodaladequacy)

## [Audit/Logic/Completeness.lean](../../Audit/Logic/Completeness.lean)

### `Audit.Modal.Complete.left`

[Prueba](../../Audit/Logic/Completeness.lean#L13) · [Axiomas](../axiomas.txt#L589) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Complete.left {L : Type} {Γ Δ : List (Audit.Modal.Normal L)} (p : Audit.Modal.Normal L)
  (h : Audit.Modal.Complete Γ Δ) : Audit.Modal.Complete (p :: Γ) Δ
```

**Citas directas** [`Modal.all_cons`](Logic.md#auditmodalall_cons)

### `Audit.Modal.Complete.right`

[Prueba](../../Audit/Logic/Completeness.lean#L46) · [Axiomas](../axiomas.txt#L590) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Complete.right {L : Type} {Γ Δ : List (Audit.Modal.Normal L)} (p : Audit.Modal.Normal L)
  (h : Audit.Modal.Complete Γ Δ) : Audit.Modal.Complete Γ (p :: Δ)
```

**Citas directas** [`Modal.all_cons`](Logic.md#auditmodalall_cons)

### `Audit.Modal.tableaux_complete`

[Prueba](../../Audit/Logic/Completeness.lean#L79) · [Axiomas](../axiomas.txt#L591) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Modal.tableaux_complete {L : Type} (Γ Δ : List (Audit.Modal.Normal L)) : Audit.Modal.Complete Γ Δ
```

**Citas directas** [`Modal.Complete.left`](Logic.md#auditmodalcompleteleft) · [`Modal.Complete.right`](Logic.md#auditmodalcompleteright) · [`Modal.saturated`](Logic.md#auditmodalsaturated)

### `Audit.Modal.designated_norms`

[Prueba](../../Audit/Logic/Completeness.lean#L92) · [Axiomas](../axiomas.txt#L592) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Modal.designated_norms {α W : Type} (D : Audit.Modal.Diagram W) (w : W)
  (v : Audit.Modal.Valuation W α) (prem : List (Audit.Modal.Formula α)) :
  Audit.Modal.All (Audit.Modal.Normal.read (Audit.Modal.readLiteral v))
      (List.map (fun q => Audit.Modal.normalize D q w Bool.true) prem) ↔
    Audit.Modal.Models { toFrame := D.frame, val := v } w prem
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.local_adequacy`

[Prueba](../../Audit/Logic/Completeness.lean#L98) · [Axiomas](../axiomas.txt#L593) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Modal.local_adequacy {α W : Type} (D : Audit.Modal.Diagram W) (w : W)
  (prem : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) :
  Audit.Modal.ProofAt D w prem p ↔
    ∀ (v : Audit.Modal.Valuation W α),
      Audit.Modal.Models { toFrame := D.frame, val := v } w prem →
        Audit.Modal.Holds { toFrame := D.frame, val := v } w p
```

**Citas directas** [`Modal.Closed.sound`](Logic.md#auditmodalclosedsound) · [`Modal.all_cons`](Logic.md#auditmodalall_cons) · [`Modal.all_nil`](Logic.md#auditmodalall_nil) · [`Modal.designated_norms`](Logic.md#auditmodaldesignated_norms) · [`Modal.normalize_positive`](Logic.md#auditmodalnormalize_positive) · [`Modal.read_surjective`](Logic.md#auditmodalread_surjective) · [`Modal.tableaux_complete`](Logic.md#auditmodaltableaux_complete)

## [Audit/Logic/Evaluate.lean](../../Audit/Logic/Evaluate.lean)

### `Audit.Modal.Finite.compute_spec`

[Prueba](../../Audit/Logic/Evaluate.lean#L31) · [Axiomas](../axiomas.txt#L594) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.Finite.compute_spec {L : Type} {r : L → Bool} {v : L → Prop}
  (h : ∀ (l : L), r l = Bool.true ↔ v l) (p : Audit.Modal.Normal L) :
  Audit.Modal.Finite.compute r p = Bool.true ↔ Audit.Modal.Normal.read v p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Finite.evaluate_spec`

[Prueba](../../Audit/Logic/Evaluate.lean#L41) · [Axiomas](../axiomas.txt#L595) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Modal.Finite.evaluate_spec {W α : Type} (D : Audit.Modal.Diagram W)
  {r : Audit.Modal.Literal W α → Bool} {v : Audit.Modal.Valuation W α}
  (h : ∀ (l : Audit.Modal.Literal W α), r l = Bool.true ↔ Audit.Modal.readLiteral v l) (w : W)
  (p : Audit.Modal.Formula α) :
  (Audit.Modal.Finite.evaluate D r w p).value = Audit.Modal.eval { toFrame := D.frame, val := v } w p
```

**Citas directas** [`Modal.Finite.compute_spec`](Logic.md#auditmodalfinitecompute_spec) · [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Modal.normalize_correct`](Logic.md#auditmodalnormalize_correct)

### `Audit.Modal.Finite.raw_spec`

[Prueba](../../Audit/Logic/Evaluate.lean#L55) · [Axiomas](../axiomas.txt#L596) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Finite.raw_spec {W α : Type} (v : Audit.Modal.Finite.Data W α) (l : Audit.Modal.Literal W α) :
  Audit.Modal.Finite.raw v l = Bool.true ↔ Audit.Modal.readLiteral (Audit.Modal.Finite.valuation v) l
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Finite.direct`

[Prueba](../../Audit/Logic/Evaluate.lean#L60) · [Axiomas](../axiomas.txt#L597) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Modal.Finite.direct {W α : Type} (D : Audit.Modal.Diagram W) (v : Audit.Modal.Finite.Data W α) (w : W)
  (p : Audit.Modal.Formula α) :
  (Audit.Modal.Finite.evaluate D (Audit.Modal.Finite.raw v) w p).value =
    Audit.Modal.eval { toFrame := D.frame, val := Audit.Modal.Finite.valuation v } w p
```

**Citas directas** [`Modal.Finite.evaluate_spec`](Logic.md#auditmodalfiniteevaluate_spec) · [`Modal.Finite.raw_spec`](Logic.md#auditmodalfiniteraw_spec)

### `Audit.Modal.Finite.reports_spec`

[Prueba](../../Audit/Logic/Evaluate.lean#L67) · [Axiomas](../axiomas.txt#L598) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 10

```lean
Audit.Modal.Finite.reports_spec {W α : Type} [DecidableEq W] (D : Audit.Modal.Diagram W)
  (hu : Audit.Modal.Universal D.frame) (v : Audit.Modal.Finite.Data W α) (w : W)
  (p : Audit.Modal.Formula α) :
  (Audit.Modal.Finite.evaluate D (Audit.Modal.Finite.reports D v) w p).value =
    Audit.Modal.eval
      (Audit.Modal.Reports.summary { toFrame := D.frame, val := Audit.Modal.Finite.valuation v }) w p
```

**Citas directas** [`Modal.Finite.compute_spec`](Logic.md#auditmodalfinitecompute_spec) · [`Modal.Finite.evaluate_spec`](Logic.md#auditmodalfiniteevaluate_spec) · [`Modal.Finite.raw_spec`](Logic.md#auditmodalfiniteraw_spec) · [`Modal.Reports.expand_spec`](Logic.md#auditmodalreportsexpand_spec)

### `Audit.Modal.Finite.three_universal`

[Prueba](../../Audit/Logic/Evaluate.lean#L77) · [Axiomas](../axiomas.txt#L599) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Finite.three_universal : Audit.Modal.Universal Audit.Modal.Finite.three.frame
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Finite.sample_values`

[Prueba](../../Audit/Logic/Evaluate.lean#L89) · [Axiomas](../axiomas.txt#L600) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Finite.sample_values :
  Audit.Modal.Finite.localValue Audit.Argument.goal = Audit.Modal.Finite.no ∧
    Audit.Modal.Finite.receptionValue Audit.Argument.goal = Audit.Modal.Finite.both ∧
      Audit.Modal.Finite.localValue (Audit.Argument.possible Audit.Argument.Comparison.np) =
          Audit.Modal.Finite.yes ∧
        Audit.Modal.Finite.localValue (Audit.Argument.possibleNeg Audit.Argument.Comparison.np) =
            Audit.Modal.Finite.yes ∧
          Audit.Modal.Finite.localValue
                ((Audit.Modal.Formula.atom Audit.Argument.Comparison.np).conj
                    (Audit.Modal.Formula.atom Audit.Argument.Comparison.np).neg).dia =
              Audit.Modal.Finite.no ∧
            Audit.Modal.Finite.receptionValue
                (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) =
              Audit.Modal.Finite.no
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Logic/Filtration.lean](../../Audit/Logic/Filtration.lean)

### `Audit.Modal.Filtration.edge`

[Prueba](../../Audit/Logic/Filtration.lean#L20) · [Axiomas](../axiomas.txt#L601) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Modal.Filtration.edge {α W : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (x y : Audit.Modal.Filtration.Key Φ.length) :
  (Audit.Modal.Filtration.filtered M Φ).rel x y ↔
    ∃ u, M.rel (Audit.Modal.Filtration.pick M Φ x) u ∧ Audit.Modal.Filtration.project M Φ u = y
```

**Citas directas** [`Modal.Filtration.Table.adjacent`](Logic.md#auditmodalfiltrationtableadjacent)

### `Audit.Modal.Filtration.all_edges`

[Prueba](../../Audit/Logic/Filtration.lean#L28) · [Axiomas](../axiomas.txt#L602) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Modal.Filtration.all_edges {α W : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (x : Audit.Modal.Filtration.Key Φ.length) (P : Audit.Modal.Filtration.Key Φ.length → Prop) :
  (∀ (y : Audit.Modal.Filtration.Key Φ.length), (Audit.Modal.Filtration.filtered M Φ).rel x y → P y) ↔
    ∀ (u : W), M.rel (Audit.Modal.Filtration.pick M Φ x) u → P (Audit.Modal.Filtration.project M Φ u)
```

**Citas directas** [`Modal.Filtration.edge`](Logic.md#auditmodalfiltrationedge)

### `Audit.Modal.Filtration.some_edge`

[Prueba](../../Audit/Logic/Filtration.lean#L37) · [Axiomas](../axiomas.txt#L603) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Modal.Filtration.some_edge {α W : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (x : Audit.Modal.Filtration.Key Φ.length) (P : Audit.Modal.Filtration.Key Φ.length → Prop) :
  (∃ y, (Audit.Modal.Filtration.filtered M Φ).rel x y ∧ P y) ↔
    ∃ u, M.rel (Audit.Modal.Filtration.pick M Φ x) u ∧ P (Audit.Modal.Filtration.project M Φ u)
```

**Citas directas** [`Modal.Filtration.edge`](Logic.md#auditmodalfiltrationedge)

### `Audit.Modal.Filtration.truth`

[Prueba](../../Audit/Logic/Filtration.lean#L46) · [Axiomas](../axiomas.txt#L604) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 12

```lean
Audit.Modal.Filtration.truth {α W : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (p : Audit.Modal.Formula α) (h : Audit.Modal.Filtration.parts p ⊆ Φ) (w : W) :
  Audit.Modal.eval (Audit.Modal.Filtration.filtered M Φ) (Audit.Modal.Filtration.project M Φ w) p =
    Audit.Modal.eval M w p
```

**Citas directas** [`Modal.Filtration.all_edges`](Logic.md#auditmodalfiltrationall_edges) · [`Modal.Filtration.mem_parts`](Logic.md#auditmodalfiltrationmem_parts) · [`Modal.Filtration.selected`](Logic.md#auditmodalfiltrationselected) · [`Modal.Filtration.some_edge`](Logic.md#auditmodalfiltrationsome_edge) · [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Filtration.premises_preserved`

[Prueba](../../Audit/Logic/Filtration.lean#L78) · [Axiomas](../axiomas.txt#L605) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 14

```lean
Audit.Modal.Filtration.premises_preserved {α W : Type} (M : Audit.Modal.Model W α)
  (Γ : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) (w : W) (h : Audit.Modal.Models M w Γ) :
  Audit.Modal.Models (Audit.Modal.Filtration.filtered M (Audit.Modal.Filtration.basis Γ p))
    (Audit.Modal.Filtration.project M (Audit.Modal.Filtration.basis Γ p) w) Γ
```

**Citas directas** [`Modal.Filtration.basis_contains`](Logic.md#auditmodalfiltrationbasis_contains) · [`Modal.Filtration.truth`](Logic.md#auditmodalfiltrationtruth)

### `Audit.Modal.Filtration.goal_preserved`

[Prueba](../../Audit/Logic/Filtration.lean#L86) · [Axiomas](../axiomas.txt#L606) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 14

```lean
Audit.Modal.Filtration.goal_preserved {α W : Type} (M : Audit.Modal.Model W α)
  (Γ : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) (w : W) :
  Audit.Modal.Holds (Audit.Modal.Filtration.filtered M (Audit.Modal.Filtration.basis Γ p))
      (Audit.Modal.Filtration.project M (Audit.Modal.Filtration.basis Γ p) w) p ↔
    Audit.Modal.Holds M w p
```

**Citas directas** [`Modal.Filtration.basis_contains`](Logic.md#auditmodalfiltrationbasis_contains) · [`Modal.Filtration.truth`](Logic.md#auditmodalfiltrationtruth)

## [Audit/Logic/Normal.lean](../../Audit/Logic/Normal.lean)

### `Audit.Modal.Normal.every_spec`

[Prueba](../../Audit/Logic/Normal.lean#L41) · [Axiomas](../axiomas.txt#L607) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Normal.every_spec {W L : Type} (v : L → Prop) (f : W → Audit.Modal.Normal L) (xs : List W) :
  Audit.Modal.Normal.read v (Audit.Modal.Normal.every f xs) ↔
    ∀ (x : W), x ∈ xs → Audit.Modal.Normal.read v (f x)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Normal.any_spec`

[Prueba](../../Audit/Logic/Normal.lean#L47) · [Axiomas](../axiomas.txt#L608) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Normal.any_spec {W L : Type} (v : L → Prop) (f : W → Audit.Modal.Normal L) (xs : List W) :
  Audit.Modal.Normal.read v (Audit.Modal.Normal.any f xs) ↔ ∃ x, x ∈ xs ∧ Audit.Modal.Normal.read v (f x)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.normalize_correct`

[Prueba](../../Audit/Logic/Normal.lean#L84) · [Axiomas](../axiomas.txt#L609) · Parámetros externos 7 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Modal.normalize_correct {α W : Type} (D : Audit.Modal.Diagram W) (v : Audit.Modal.Valuation W α)
  (p : Audit.Modal.Formula α) (w : W) (b : Bool) :
  Audit.Modal.Normal.read (Audit.Modal.readLiteral v) (Audit.Modal.normalize D p w b) ↔
    Audit.Modal.support b (Audit.Modal.eval { toFrame := D.frame, val := v } w p)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.normalize_positive`

[Prueba](../../Audit/Logic/Normal.lean#L95) · [Axiomas](../axiomas.txt#L610) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Modal.normalize_positive {α W : Type} (D : Audit.Modal.Diagram W) (v : Audit.Modal.Valuation W α)
  (p : Audit.Modal.Formula α) (w : W) :
  Audit.Modal.Normal.read (Audit.Modal.readLiteral v) (Audit.Modal.normalize D p w Bool.true) ↔
    Audit.Modal.Holds { toFrame := D.frame, val := v } w p
```

**Citas directas** [`Modal.normalize_correct`](Logic.md#auditmodalnormalize_correct)

### `Audit.Modal.read_surjective`

[Prueba](../../Audit/Logic/Normal.lean#L100) · [Axiomas](../axiomas.txt#L611) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.read_surjective {α W : Type} (r : Audit.Modal.Literal W α → Prop) :
  ∃ v, Audit.Modal.readLiteral v = r
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Logic/Profiles.lean](../../Audit/Logic/Profiles.lean)

### `Audit.Modal.Filtration.mem_parts`

[Prueba](../../Audit/Logic/Profiles.lean#L21) · [Axiomas](../axiomas.txt#L612) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Filtration.mem_parts {α : Type} (p : Audit.Modal.Formula α) : p ∈ Audit.Modal.Filtration.parts p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Filtration.basis_contains`

[Prueba](../../Audit/Logic/Profiles.lean#L25) · [Axiomas](../axiomas.txt#L613) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.Filtration.basis_contains {α : Type} {Γ : List (Audit.Modal.Formula α)}
  {p q : Audit.Modal.Formula α} (h : q ∈ p :: Γ) :
  Audit.Modal.Filtration.parts q ⊆ Audit.Modal.Filtration.basis Γ p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Filtration.profiles_length`

[Prueba](../../Audit/Logic/Profiles.lean#L38) · [Axiomas](../axiomas.txt#L614) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Filtration.profiles_length (n : Nat) : (Audit.Modal.Filtration.profiles n).length = 4 ^ n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Filtration.mem_profiles`

[Prueba](../../Audit/Logic/Profiles.lean#L45) · [Axiomas](../axiomas.txt#L615) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Filtration.mem_profiles (xs : List Audit.Modal.Filtration.Sign) :
  xs ∈ Audit.Modal.Filtration.profiles xs.length
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Filtration.states_length`

[Prueba](../../Audit/Logic/Profiles.lean#L59) · [Axiomas](../axiomas.txt#L616) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.Filtration.states_length (n : Nat) : (Audit.Modal.Filtration.states n).length = 4 ^ n
```

**Citas directas** [`Modal.Filtration.profiles_length`](Logic.md#auditmodalfiltrationprofiles_length)

### `Audit.Modal.Filtration.states_all`

[Prueba](../../Audit/Logic/Profiles.lean#L62) · [Axiomas](../axiomas.txt#L617) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Filtration.states_all {n : Nat} (x : Audit.Modal.Filtration.Key n) :
  x ∈ Audit.Modal.Filtration.states n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Filtration.Table.adjacent`

[Prueba](../../Audit/Logic/Profiles.lean#L72) · [Axiomas](../axiomas.txt#L618) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.Filtration.Table.adjacent {n : Nat} (T : Audit.Modal.Filtration.Table n)
  (x y : Audit.Modal.Filtration.Key n) : T.diagram.frame.rel x y ↔ T.edge x y = Bool.true
```

**Citas directas** [`Modal.Filtration.states_all`](Logic.md#auditmodalfiltrationstates_all)

### `Audit.Modal.Filtration.mark_injective`

[Prueba](../../Audit/Logic/Profiles.lean#L80) · [Axiomas](../axiomas.txt#L619) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Filtration.mark_injective {x y : Audit.Modal.Value}
  (h : Audit.Modal.Filtration.mark x = Audit.Modal.Filtration.mark y) : x = y
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Filtration.agrees`

[Prueba](../../Audit/Logic/Profiles.lean#L94) · [Axiomas](../axiomas.txt#L620) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Modal.Filtration.agrees {α W : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  {w u : W} (he : Audit.Modal.Filtration.project M Φ w = Audit.Modal.Filtration.project M Φ u)
  {p : Audit.Modal.Formula α} (hp : p ∈ Φ) : Audit.Modal.eval M w p = Audit.Modal.eval M u p
```

**Citas directas** [`Modal.Filtration.mark_injective`](Logic.md#auditmodalfiltrationmark_injective)

### `Audit.Modal.Filtration.pick_project`

[Prueba](../../Audit/Logic/Profiles.lean#L104) · [Axiomas](../axiomas.txt#L621) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.Filtration.pick_project {α W : Type} (M : Audit.Modal.Model W α)
  (Φ : List (Audit.Modal.Formula α)) (w : W) :
  Audit.Modal.Filtration.project M Φ
      (Audit.Modal.Filtration.pick M Φ (Audit.Modal.Filtration.project M Φ w)) =
    Audit.Modal.Filtration.project M Φ w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Filtration.selected`

[Prueba](../../Audit/Logic/Profiles.lean#L109) · [Axiomas](../axiomas.txt#L622) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Modal.Filtration.selected {α W : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (w : W) {p : Audit.Modal.Formula α} (hp : p ∈ Φ) :
  Audit.Modal.eval M (Audit.Modal.Filtration.pick M Φ (Audit.Modal.Filtration.project M Φ w)) p =
    Audit.Modal.eval M w p
```

**Citas directas** [`Modal.Filtration.agrees`](Logic.md#auditmodalfiltrationagrees) · [`Modal.Filtration.pick_project`](Logic.md#auditmodalfiltrationpick_project)

## [Audit/Logic/ReportAdequacy.lean](../../Audit/Logic/ReportAdequacy.lean)

### `Audit.Modal.Reports.adequacy`

[Prueba](../../Audit/Logic/ReportAdequacy.lean#L19) · [Axiomas](../axiomas.txt#L623) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 36

```lean
Audit.Modal.Reports.adequacy {α : Type} (Γ : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) :
  Audit.Modal.Reports.Derives Γ p ↔ Audit.Modal.Reports.consequence Γ p
```

**Citas directas** [`Modal.Filtration.basis_contains`](Logic.md#auditmodalfiltrationbasis_contains) · [`Modal.Reports.distinct`](Logic.md#auditmodalreportsdistinct) · [`Modal.Reports.holds_small`](Logic.md#auditmodalreportsholds_small) · [`Modal.Reports.local_adequacy`](Logic.md#auditmodalreportslocal_adequacy) · [`Modal.Reports.small_generated`](Logic.md#auditmodalreportssmall_generated) · [`Modal.Reports.universal`](Logic.md#auditmodalreportsuniversal)

### `Audit.Modal.Reports.calculus_eq`

[Prueba](../../Audit/Logic/ReportAdequacy.lean#L34) · [Axiomas](../axiomas.txt#L624) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 37

```lean
Audit.Modal.Reports.calculus_eq {α : Type} : Audit.Modal.Reports.Derives = Audit.Modal.Reports.consequence
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy)

### `Audit.Modal.Reports.syntactic_witness`

[Prueba](../../Audit/Logic/ReportAdequacy.lean#L39) · [Axiomas](../axiomas.txt#L625) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 483

```lean
Audit.Modal.Reports.syntactic_witness :
  Audit.Modal.System Audit.Modal.Reports.Derives ∧
    Audit.Modal.DistinguishesPossibility Audit.Modal.Reports.Derives ∧
      Audit.Modal.Reports.Derives Audit.Argument.premises Audit.Argument.goal ∧
        Audit.Modal.Reports.Derives Audit.Argument.premises
            (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
          ¬Audit.Modal.Reports.Derives Audit.Argument.premises
                (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
            ¬Audit.Existence.Faithful Audit.Modal.Reports.Derives
```

**Citas directas** [`Modal.Reports.calculus_eq`](Logic.md#auditmodalreportscalculus_eq) · [`Modal.Reports.genuinely_modal`](Modal.md#auditmodalreportsgenuinely_modal) · [`Modal.Reports.is_system`](Modal.md#auditmodalreportsis_system) · [`Reception.article_received`](General.md#auditreceptionarticle_received) · [`Reception.generated`](General.md#auditreceptiongenerated) · [`Reception.no_faithfulness`](General.md#auditreceptionno_faithfulness) · [`Reception.objection_received`](General.md#auditreceptionobjection_received) · [`Reception.premises_received`](General.md#auditreceptionpremises_received) · [`Reception.sources`](General.md#auditreceptionsources)

## [Audit/Logic/ReportFrames.lean](../../Audit/Logic/ReportFrames.lean)

### `Audit.Modal.Reports.points_length`

[Prueba](../../Audit/Logic/ReportFrames.lean#L16) · [Axiomas](../axiomas.txt#L626) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Modal.Reports.points_length (n : Nat) : (Audit.Modal.Reports.points n).length = 4 ^ n + 3
```

**Citas directas** [`Modal.Filtration.states_length`](Logic.md#auditmodalfiltrationstates_length)

### `Audit.Modal.Reports.universal`

[Prueba](../../Audit/Logic/ReportFrames.lean#L22) · [Axiomas](../axiomas.txt#L627) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Modal.Reports.universal (n : Nat) : Audit.Modal.Universal (Audit.Modal.Reports.diagram n).frame
```

**Citas directas** [`Modal.Filtration.states_all`](Logic.md#auditmodalfiltrationstates_all)

### `Audit.Modal.Reports.distinct`

[Prueba](../../Audit/Logic/ReportFrames.lean#L29) · [Axiomas](../axiomas.txt#L628) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.Reports.distinct (n : Nat) : Audit.Modal.Pool.Distinct (Audit.Modal.Reports.diagram n).frame
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Reports.small_generated`

[Prueba](../../Audit/Logic/ReportFrames.lean#L41) · [Axiomas](../axiomas.txt#L629) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Modal.Reports.small_generated {W α : Type} (M : Audit.Modal.Model W α)
  (Φ : List (Audit.Modal.Formula α)) (h : Audit.Modal.Reports.generated M) :
  Audit.Modal.Reports.generated (Audit.Modal.Reports.small M Φ)
```

**Citas directas** [`Modal.Reports.distinct`](Logic.md#auditmodalreportsdistinct) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.Reports.universal`](Logic.md#auditmodalreportsuniversal)

### `Audit.Modal.Reports.all_points`

[Prueba](../../Audit/Logic/ReportFrames.lean#L45) · [Axiomas](../axiomas.txt#L630) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Modal.Reports.all_points {W α : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (hu : Audit.Modal.Universal M.toFrame) (w : Audit.Modal.Reports.Point Φ.length) (P : W → Prop)
  (hp : ∀ (u : W), P (Audit.Modal.Filtration.pick M Φ (Audit.Modal.Filtration.project M Φ u)) ↔ P u) :
  (∀ (t : Audit.Modal.Reports.Point Φ.length),
      (Audit.Modal.Reports.small M Φ).rel w t → P (Audit.Modal.Reports.back M Φ t)) ↔
    ∀ (u : W), M.rel (Audit.Modal.Reports.back M Φ w) u → P u
```

**Citas directas** [`Modal.Reports.universal`](Logic.md#auditmodalreportsuniversal)

### `Audit.Modal.Reports.some_point`

[Prueba](../../Audit/Logic/ReportFrames.lean#L53) · [Axiomas](../axiomas.txt#L631) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Modal.Reports.some_point {W α : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (hu : Audit.Modal.Universal M.toFrame) (w : Audit.Modal.Reports.Point Φ.length) (P : W → Prop)
  (hp : ∀ (u : W), P (Audit.Modal.Filtration.pick M Φ (Audit.Modal.Filtration.project M Φ u)) ↔ P u) :
  (∃ t, (Audit.Modal.Reports.small M Φ).rel w t ∧ P (Audit.Modal.Reports.back M Φ t)) ↔
    ∃ u, M.rel (Audit.Modal.Reports.back M Φ w) u ∧ P u
```

**Citas directas** [`Modal.Reports.universal`](Logic.md#auditmodalreportsuniversal)

### `Audit.Modal.Reports.truth`

[Prueba](../../Audit/Logic/ReportFrames.lean#L61) · [Axiomas](../axiomas.txt#L632) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 11

```lean
Audit.Modal.Reports.truth {W α : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (hu : Audit.Modal.Universal M.toFrame) (p : Audit.Modal.Formula α)
  (hp : Audit.Modal.Filtration.parts p ⊆ Φ) (w : Audit.Modal.Reports.Point Φ.length) :
  Audit.Modal.eval (Audit.Modal.Reports.small M Φ) w p =
    Audit.Modal.eval M (Audit.Modal.Reports.back M Φ w) p
```

**Citas directas** [`Modal.Filtration.mem_parts`](Logic.md#auditmodalfiltrationmem_parts) · [`Modal.Filtration.selected`](Logic.md#auditmodalfiltrationselected) · [`Modal.Reports.all_points`](Logic.md#auditmodalreportsall_points) · [`Modal.Reports.some_point`](Logic.md#auditmodalreportssome_point) · [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Modal.Reports.holds_small`

[Prueba](../../Audit/Logic/ReportFrames.lean#L88) · [Axiomas](../axiomas.txt#L633) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 12

```lean
Audit.Modal.Reports.holds_small {W α : Type} (M : Audit.Modal.Model W α) (Φ : List (Audit.Modal.Formula α))
  (hu : Audit.Modal.Universal M.toFrame) (p : Audit.Modal.Formula α)
  (hp : Audit.Modal.Filtration.parts p ⊆ Φ) (w : W) :
  Audit.Modal.Holds (Audit.Modal.Reports.small M Φ) (Sum.inl (Audit.Modal.Filtration.project M Φ w)) p ↔
    Audit.Modal.Holds M w p
```

**Citas directas** [`Modal.Filtration.mem_parts`](Logic.md#auditmodalfiltrationmem_parts) · [`Modal.Filtration.selected`](Logic.md#auditmodalfiltrationselected) · [`Modal.Reports.truth`](Logic.md#auditmodalreportstruth)

## [Audit/Logic/ReportNormal.lean](../../Audit/Logic/ReportNormal.lean)

### `Audit.Modal.Normal.replace_spec`

[Prueba](../../Audit/Logic/ReportNormal.lean#L20) · [Axiomas](../axiomas.txt#L634) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Modal.Normal.replace_spec {L : Type} {f : L → Audit.Modal.Normal L} {r s : L → Prop}
  (h : ∀ (l : L), Audit.Modal.Normal.read r (f l) ↔ s l) (p : Audit.Modal.Normal L) :
  Audit.Modal.Normal.read r (Audit.Modal.Normal.replace f p) ↔ Audit.Modal.Normal.read s p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Reports.expand_spec`

[Prueba](../../Audit/Logic/ReportNormal.lean#L37) · [Axiomas](../axiomas.txt#L635) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Modal.Reports.expand_spec {W α : Type} [DecidableEq W] (D : Audit.Modal.Diagram W)
  (hu : Audit.Modal.Universal D.frame) (v : Audit.Modal.Valuation W α) (l : Audit.Modal.Literal W α) :
  Audit.Modal.Normal.read (Audit.Modal.readLiteral v) (Audit.Modal.Reports.expand D l) ↔
    Audit.Modal.readLiteral (Audit.Modal.Reports.summary { toFrame := D.frame, val := v }).val l
```

**Citas directas** [`Modal.Reports.at_summary`](Modal.md#auditmodalreportsat_summary) · [`Modal.Reports.other`](Modal.md#auditmodalreportsother)

### `Audit.Modal.Reports.unroll_spec`

[Prueba](../../Audit/Logic/ReportNormal.lean#L58) · [Axiomas](../axiomas.txt#L636) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 9

```lean
Audit.Modal.Reports.unroll_spec {W α : Type} [DecidableEq W] (D : Audit.Modal.Diagram W)
  (hu : Audit.Modal.Universal D.frame) (v : Audit.Modal.Valuation W α) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Normal.read (Audit.Modal.readLiteral v) (Audit.Modal.Reports.unroll D w p) ↔
    Audit.Modal.Holds (Audit.Modal.Reports.summary { toFrame := D.frame, val := v }) w p
```

**Citas directas** [`Modal.Normal.replace_spec`](Logic.md#auditmodalnormalreplace_spec) · [`Modal.Reports.expand_spec`](Logic.md#auditmodalreportsexpand_spec) · [`Modal.normalize_positive`](Logic.md#auditmodalnormalize_positive)

### `Audit.Modal.Reports.local_adequacy`

[Prueba](../../Audit/Logic/ReportNormal.lean#L65) · [Axiomas](../axiomas.txt#L637) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 18

```lean
Audit.Modal.Reports.local_adequacy {W α : Type} [DecidableEq W] (D : Audit.Modal.Diagram W)
  (hu : Audit.Modal.Universal D.frame) (hd : Audit.Modal.Pool.Distinct D.frame) (w : W)
  (Γ : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) :
  Audit.Modal.Reports.ProofAt D w Γ p ↔
    ∀ (v : Audit.Modal.Valuation W α),
      Audit.Modal.Reports.generated { toFrame := D.frame, val := v } →
        Audit.Modal.Models { toFrame := D.frame, val := v } w Γ →
          Audit.Modal.Holds { toFrame := D.frame, val := v } w p
```

**Citas directas** [`Modal.Closed.sound`](Logic.md#auditmodalclosedsound) · [`Modal.Reports.unroll_spec`](Logic.md#auditmodalreportsunroll_spec) · [`Modal.all_cons`](Logic.md#auditmodalall_cons) · [`Modal.all_nil`](Logic.md#auditmodalall_nil) · [`Modal.read_surjective`](Logic.md#auditmodalread_surjective) · [`Modal.tableaux_complete`](Logic.md#auditmodaltableaux_complete)

## [Audit/Logic/Tableau.lean](../../Audit/Logic/Tableau.lean)

### `Audit.Modal.all_cons`

[Prueba](../../Audit/Logic/Tableau.lean#L29) · [Axiomas](../axiomas.txt#L638) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.all_cons {β : Type} {f : β → Prop} {x : β} {xs : List β} :
  Audit.Modal.All f (x :: xs) ↔ f x ∧ Audit.Modal.All f xs
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.all_nil`

[Prueba](../../Audit/Logic/Tableau.lean#L32) · [Axiomas](../axiomas.txt#L639) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Modal.all_nil {β : Type} {f : β → Prop} : Audit.Modal.All f []
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Modal.Closed.sound`

[Prueba](../../Audit/Logic/Tableau.lean#L40) · [Axiomas](../axiomas.txt#L640) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.Closed.sound {L : Type} {G D : List L} {Γ Δ : List (Audit.Modal.Normal L)}
  (h : Audit.Modal.Closed G D Γ Δ) : Audit.Modal.Unsat G D Γ Δ
```

**Citas directas** [`Modal.all_cons`](Logic.md#auditmodalall_cons)

### `Audit.Modal.saturated`

[Prueba](../../Audit/Logic/Tableau.lean#L77) · [Axiomas](../axiomas.txt#L641) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Modal.saturated {L : Type} {G D : List L} (h : Audit.Modal.Unsat G D [] []) :
  Audit.Modal.Closed G D [] []
```

**Citas directas** [`Modal.all_nil`](Logic.md#auditmodalall_nil)
