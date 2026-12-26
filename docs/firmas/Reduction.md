# Firmas de Reduction

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Reduction/Barrier.lean](../../Audit/Reduction/Barrier.lean)

### `Audit.Reduction.Barrier.external_iff`

[Prueba](../../Audit/Reduction/Barrier.lean#L15) · [Axiomas](../axiomas.txt#L827) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Barrier.external_iff {I : Type} (z : I) (F : I → Prop) :
  ¬Audit.Reduction.Barrier.Mixed F ↔ Audit.Reduction.Invariant z F
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Barrier.actual_mixed`

[Prueba](../../Audit/Reduction/Barrier.lean#L24) · [Axiomas](../axiomas.txt#L828) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 399

```lean
Audit.Reduction.Barrier.actual_mixed (c : Audit.Argument.Comparison) :
  Audit.Reduction.Barrier.Mixed (Audit.Reduction.EqualAt c)
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reduction.Barrier.coexist_iff`

[Prueba](../../Audit/Reduction/Barrier.lean#L32) · [Axiomas](../axiomas.txt#L829) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Reduction.Barrier.coexist_iff {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w (Audit.Reduction.Barrier.coexist p) ↔
    (∃ v, Audit.Modal.Holds M v p) ∧ ∃ u, Audit.Modal.Against M u p
```

**Citas directas** [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Reduction.dia_as_exists`](Reduction.md#auditreductiondia_as_exists)

### `Audit.Reduction.Barrier.absence_iff`

[Prueba](../../Audit/Reduction/Barrier.lean#L37) · [Axiomas](../axiomas.txt#L830) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.Barrier.absence_iff {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p) ↔
    (∀ (v : W), Audit.Modal.Against M v p) ∨ ∀ (u : W), Audit.Modal.Holds M u p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Barrier.actual`

[Prueba](../../Audit/Reduction/Barrier.lean#L47) · [Axiomas](../axiomas.txt#L831) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 404

```lean
Audit.Reduction.Barrier.actual (c : Audit.Argument.Comparison) (O : Audit.Machine.Oracle) :
  Audit.Modal.Holds Audit.Article.concrete O
      (Audit.Reduction.Barrier.coexist (Audit.Modal.Formula.atom c)) ∧
    ¬Audit.Modal.Holds Audit.Article.concrete O
        (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom c))
```

**Citas directas** [`Article.concrete_bivalent`](General.md#auditarticleconcrete_bivalent) · [`Modal.no_glut`](Modal.md#auditmodalno_glut) · [`OracleWorlds.two_possibilities`](General.md#auditoracleworldstwo_possibilities)

### `Audit.Reduction.Barrier.forced`

[Prueba](../../Audit/Reduction/Barrier.lean#L54) · [Axiomas](../axiomas.txt#L832) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Reduction.Barrier.forced {W : Type} {N : Audit.Modal.Model W Audit.Argument.Comparison}
  (hu : Audit.Modal.Universal N.toFrame) (w : W) (h : Audit.Modal.Models N w Audit.Argument.premises) :
  Audit.Modal.Holds N w
    (Audit.Reduction.Barrier.coexist (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Reduction.Barrier.coexist_iff`](Reduction.md#auditreductionbarriercoexist_iff)

### `Audit.Reduction.Barrier.total_formula`

[Prueba](../../Audit/Reduction/Barrier.lean#L60) · [Axiomas](../axiomas.txt#L833) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.Barrier.total_formula {W α : Type} {M : Audit.Modal.Model W α}
  (h : ∀ (w : W) (a : α), Audit.Reduction.Total M w (Audit.Modal.Formula.atom a)) (w : W)
  (p : Audit.Modal.Formula α) : Audit.Reduction.Total M w p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Barrier.absence_scheme`

[Prueba](../../Audit/Reduction/Barrier.lean#L89) · [Axiomas](../axiomas.txt#L834) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Reduction.Barrier.absence_scheme {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (hb : Audit.Reduction.BoxSupport M) :
  (∀ (w : W) (p : Audit.Modal.Formula α), Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p)) ↔
    ∀ (a : α), Audit.Reduction.Total M (M.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom a)
```

**Citas directas** [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff) · [`Reduction.Barrier.total_formula`](Reduction.md#auditreductionbarriertotal_formula)

### `Audit.Reduction.Barrier.both_directions`

[Prueba](../../Audit/Reduction/Barrier.lean#L108) · [Axiomas](../axiomas.txt#L835) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 7

```lean
Audit.Reduction.Barrier.both_directions {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Reduction.BoxValue M ↔ Audit.Reduction.BoxSupport M ∧ Audit.Modal.Reports.generated M
```

**Citas directas** [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff) · [`Reduction.box_value_iff`](Reduction.md#auditreductionbox_value_iff) · [`Reduction.homogeneous_iff_atoms`](Reduction.md#auditreductionhomogeneous_iff_atoms)

## [Audit/Reduction/Calculi.lean](../../Audit/Reduction/Calculi.lean)

### `Audit.Reduction.Inbox.scheme_spec`

[Prueba](../../Audit/Reduction/Calculi.lean#L14) · [Axiomas](../axiomas.txt#L836) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Reduction.Inbox.scheme_spec {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison}
  (hu : Audit.Modal.Universal M.toFrame) (w : W) :
  Audit.Modal.Models M w Audit.Reduction.Inbox.scheme ↔
    ∀ (u : W) (p : Audit.Modal.Formula Audit.Argument.Comparison),
      Audit.Modal.Holds M u (Audit.Reduction.Barrier.absence p)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff) · [`Reduction.Inbox.common_sign`](Reduction.md#auditreductioninboxcommon_sign)

### `Audit.Reduction.Inbox.adequacy`

[Prueba](../../Audit/Reduction/Calculi.lean#L26) · [Axiomas](../axiomas.txt#L837) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 42

```lean
Audit.Reduction.Inbox.adequacy (Γ : List Audit.Argument.Statement) (p : Audit.Argument.Statement) :
  Audit.Reduction.Inbox.Derives Γ p ↔ Audit.Reduction.Inbox.consequence Γ p
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Reduction.Inbox.scheme_spec`](Reduction.md#auditreductioninboxscheme_spec)

### `Audit.Reduction.Inbox.calculus_eq`

[Prueba](../../Audit/Reduction/Calculi.lean#L39) · [Axiomas](../axiomas.txt#L838) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Reduction.Inbox.calculus_eq : Audit.Reduction.Inbox.Derives = Audit.Reduction.Inbox.consequence
```

**Citas directas** [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Denial.clash_iff`

[Prueba](../../Audit/Reduction/Calculi.lean#L58) · [Axiomas](../axiomas.txt#L839) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Denial.clash_iff {W : Type} (M : Audit.Modal.Model W Audit.Argument.Comparison) (w : W)
  (a : Audit.Argument.Comparison) :
  Audit.Modal.Holds (Audit.Reduction.Dual.mirror M) w (Audit.Reduction.Denial.clash a) ↔
    ¬Audit.Reduction.Total M (M.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom a)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Denial.exception_iff`

[Prueba](../../Audit/Reduction/Calculi.lean#L61) · [Axiomas](../axiomas.txt#L840) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Reduction.Denial.exception_iff {W : Type} (M : Audit.Modal.Model W Audit.Argument.Comparison) (w : W)
  (Γ : List Audit.Argument.Statement) :
  Audit.Modal.Holds (Audit.Reduction.Dual.mirror M) w (Audit.Reduction.Denial.exceptions Γ) ↔
    ¬(Audit.Modal.Models M w Γ ∧
        ∀ (a : Audit.Argument.Comparison),
          Audit.Reduction.Total M (M.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom a))
```

**Citas directas** [`Modal.holds_disj`](General.md#auditmodalholds_disj) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Denial.clash_iff`](Reduction.md#auditreductiondenialclash_iff) · [`Reduction.Dual.designation`](Reduction.md#auditreductiondualdesignation)

### `Audit.Reduction.Denial.adequacy`

[Prueba](../../Audit/Reduction/Calculi.lean#L73) · [Axiomas](../axiomas.txt#L841) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 53

```lean
Audit.Reduction.Denial.adequacy (Γ : List Audit.Argument.Statement) (p : Audit.Argument.Statement) :
  Audit.Reduction.Denial.Derives Γ p ↔ Audit.Reduction.Denial.consequence Γ p
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Barrier.absence_scheme`](Reduction.md#auditreductionbarrierabsence_scheme) · [`Reduction.Denial.exception_iff`](Reduction.md#auditreductiondenialexception_iff) · [`Reduction.Dual.designation`](Reduction.md#auditreductiondualdesignation) · [`Reduction.Dual.generated_iff`](Reduction.md#auditreductiondualgenerated_iff) · [`Reduction.Dual.twice`](Reduction.md#auditreductiondualtwice)

### `Audit.Reduction.Denial.calculus_eq`

[Prueba](../../Audit/Reduction/Calculi.lean#L95) · [Axiomas](../axiomas.txt#L842) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 54

```lean
Audit.Reduction.Denial.calculus_eq : Audit.Reduction.Denial.Derives = Audit.Reduction.Denial.consequence
```

**Citas directas** [`Reduction.Denial.adequacy`](Reduction.md#auditreductiondenialadequacy)

## [Audit/Reduction/Denial.lean](../../Audit/Reduction/Denial.lean)

### `Audit.Reduction.Denial.stable`

[Prueba](../../Audit/Reduction/Denial.lean#L19) · [Axiomas](../axiomas.txt#L843) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.Denial.stable {α : Type} : Audit.Modal.Stable fun {U} => Audit.Reduction.Denial.models
```

**Citas directas** [`Modal.eval_subst`](General.md#auditmodaleval_subst)

### `Audit.Reduction.Denial.example_models`

[Prueba](../../Audit/Reduction/Denial.lean#L32) · [Axiomas](../axiomas.txt#L844) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Reduction.Denial.example_models (b : Bool) :
  Audit.Reduction.Denial.models (Audit.Reduction.oneSided b)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.Barrier.absence_scheme`](Reduction.md#auditreductionbarrierabsence_scheme) · [`Reduction.oneSided_box`](Reduction.md#auditreductiononesided_box) · [`Reduction.oneSided_total`](Reduction.md#auditreductiononesided_total)

### `Audit.Reduction.Denial.without_barrier`

[Prueba](../../Audit/Reduction/Denial.lean#L37) · [Axiomas](../axiomas.txt#L845) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Denial.without_barrier {α : Type} (p : Audit.Modal.Formula α) :
  Audit.Reduction.Denial.consequence [] (Audit.Reduction.Barrier.absence p)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Denial.with_barrier`

[Prueba](../../Audit/Reduction/Denial.lean#L40) · [Axiomas](../axiomas.txt#L846) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Reduction.Denial.with_barrier :
  Audit.Reduction.Denial.consequence Audit.Argument.premises
    (Audit.Reduction.Barrier.coexist (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
```

**Citas directas** [`Reduction.Barrier.forced`](Reduction.md#auditreductionbarrierforced)

### `Audit.Reduction.Denial.no_B_transfer`

[Prueba](../../Audit/Reduction/Denial.lean#L43) · [Axiomas](../axiomas.txt#L847) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Reduction.Denial.no_B_transfer :
  ¬Audit.Reduction.Denial.consequence Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Reduction.Denial.example_models`](Reduction.md#auditreductiondenialexample_models) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

### `Audit.Reduction.Denial.no_A_transfer`

[Prueba](../../Audit/Reduction/Denial.lean#L47) · [Axiomas](../axiomas.txt#L848) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Reduction.Denial.no_A_transfer (c : Audit.Argument.Comparison) :
  ¬Audit.Reduction.Denial.consequence Audit.Argument.premises
      (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Reduction.Denial.example_models`](Reduction.md#auditreductiondenialexample_models) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

### `Audit.Reduction.Denial.not_explosive`

[Prueba](../../Audit/Reduction/Denial.lean#L51) · [Axiomas](../axiomas.txt#L849) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 19

```lean
Audit.Reduction.Denial.not_explosive : Audit.Modal.Paraconsistent Audit.Reduction.Denial.consequence
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Denial.example_models`](Reduction.md#auditreductiondenialexample_models) · [`Reduction.Denial.with_barrier`](Reduction.md#auditreductiondenialwith_barrier) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

### `Audit.Reduction.Denial.system`

[Prueba](../../Audit/Reduction/Denial.lean#L60) · [Axiomas](../axiomas.txt#L850) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 26

```lean
Audit.Reduction.Denial.system : Audit.Modal.System Audit.Reduction.Denial.consequence
```

**Citas directas** [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system) · [`Reduction.Denial.not_explosive`](Reduction.md#auditreductiondenialnot_explosive) · [`Reduction.Denial.stable`](Reduction.md#auditreductiondenialstable)

### `Audit.Reduction.Denial.modality`

[Prueba](../../Audit/Reduction/Denial.lean#L63) · [Axiomas](../axiomas.txt#L851) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Reduction.Denial.modality : Audit.Modal.DistinguishesPossibility Audit.Reduction.Denial.consequence
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Denial.example_models`](Reduction.md#auditreductiondenialexample_models)

### `Audit.Reduction.Denial.not_sound`

[Prueba](../../Audit/Reduction/Denial.lean#L68) · [Axiomas](../axiomas.txt#L852) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 407

```lean
Audit.Reduction.Denial.not_sound :
  ¬Audit.Modal.SoundIn Audit.Reduction.Denial.consequence Audit.Article.concrete
```

**Citas directas** [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Barrier.actual`](Reduction.md#auditreductionbarrieractual) · [`Reduction.Denial.without_barrier`](Reduction.md#auditreductiondenialwithout_barrier)

### `Audit.Reduction.Denial.audit`

[Prueba](../../Audit/Reduction/Denial.lean#L74) · [Axiomas](../axiomas.txt#L853) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 439

```lean
Audit.Reduction.Denial.audit :
  Audit.Modal.System Audit.Reduction.Denial.consequence ∧
    Audit.Modal.DistinguishesPossibility Audit.Reduction.Denial.consequence ∧
      (∀ (p : Audit.Argument.Statement),
          Audit.Reduction.Denial.consequence [] (Audit.Reduction.Barrier.absence p)) ∧
        Audit.Reduction.Denial.consequence Audit.Argument.premises
            (Audit.Reduction.Barrier.coexist (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
          Audit.Reduction.Denial.consequence Audit.Argument.premises
              (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
            ¬Audit.Reduction.Denial.consequence Audit.Argument.premises
                  (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
              ¬Audit.Reduction.Denial.consequence Audit.Argument.premises
                    (Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
                ¬Audit.Reduction.Denial.consequence Audit.Argument.premises Audit.Argument.goal ∧
                  ¬Audit.Modal.SoundIn Audit.Reduction.Denial.consequence Audit.Article.concrete
```

**Citas directas** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening) · [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Reduction.Denial.modality`](Reduction.md#auditreductiondenialmodality) · [`Reduction.Denial.no_A_transfer`](Reduction.md#auditreductiondenialno_a_transfer) · [`Reduction.Denial.no_B_transfer`](Reduction.md#auditreductiondenialno_b_transfer) · [`Reduction.Denial.not_sound`](Reduction.md#auditreductiondenialnot_sound) · [`Reduction.Denial.system`](Reduction.md#auditreductiondenialsystem) · [`Reduction.Denial.with_barrier`](Reduction.md#auditreductiondenialwith_barrier) · [`Reduction.Denial.without_barrier`](Reduction.md#auditreductiondenialwithout_barrier)

## [Audit/Reduction/Derivation.lean](../../Audit/Reduction/Derivation.lean)

### `Audit.Reduction.Inbox.leaves`

[Prueba](../../Audit/Reduction/Derivation.lean#L34) · [Axiomas](../axiomas.txt#L854) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Inbox.leaves :
  Audit.Reduction.Inbox.articleTree.sources = [1, 0] ∧
    Audit.Reduction.Inbox.objectionTree.sources = [2] ∧
      Audit.Reduction.Inbox.articleTree.deliveries = 2 ∧
        Audit.Reduction.Inbox.objectionTree.deliveries = 1 ∧
          Audit.Reduction.Inbox.jointTree.sources = [1, 0, 2] ∧
            Audit.Reduction.Inbox.jointTree.deliveries = 3
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Inbox.explicit_derivation`

[Prueba](../../Audit/Reduction/Derivation.lean#L42) · [Axiomas](../axiomas.txt#L855) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 52

```lean
Audit.Reduction.Inbox.explicit_derivation :
  Audit.Modal.Reports.Derives Audit.Argument.premises Audit.Reduction.Inbox.joint ∧
    Audit.Reduction.Inbox.Derives Audit.Argument.premises Audit.Argument.goal ∧
      Audit.Reduction.Inbox.Derives Audit.Argument.premises
          (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
        Audit.Reduction.Inbox.Derives Audit.Argument.premises Audit.Reduction.Inbox.joint
```

**Citas directas** [`Reduction.Inbox.Tree.reports`](Reduction.md#auditreductioninboxtreereports) · [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau)

### `Audit.Reduction.Inbox.reception_required`

[Prueba](../../Audit/Reduction/Derivation.lean#L49) · [Axiomas](../axiomas.txt#L856) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Reduction.Inbox.reception_required :
  (∀ (d : Audit.Reduction.Inbox.Tree Audit.Argument.premises Audit.Argument.goal), 0 < d.deliveries) ∧
    ∀
      (d :
        Audit.Reduction.Inbox.Tree Audit.Argument.premises
          (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)),
      0 < d.deliveries
```

**Citas directas** [`Argument.coexistence`](General.md#auditargumentcoexistence) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.Inbox.Tree.sound`](Reduction.md#auditreductioninboxtreesound) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

### `Audit.Reduction.Inbox.test_model`

[Prueba](../../Audit/Reduction/Derivation.lean#L67) · [Axiomas](../axiomas.txt#L857) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 55

```lean
Audit.Reduction.Inbox.test_model :
  Audit.Reduction.Inbox.models Audit.Reduction.Inbox.exampleFrame ∧
    Audit.Modal.Models Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.ordinary
        Audit.Argument.premises ∧
      Audit.Modal.Holds Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.ordinary
          Audit.Reduction.Inbox.joint ∧
        Audit.Modal.eval Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.ordinary
              (Audit.Modal.Formula.atom Audit.Argument.Comparison.np) =
            Audit.Modal.Value.both ∧
          Audit.Modal.eval Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.ordinary
                (Audit.Modal.Formula.atom Audit.Argument.Comparison.space) =
              Audit.Modal.Value.yes ∧
            Audit.Modal.eval Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.B
                  (Audit.Modal.Formula.atom Audit.Argument.Comparison.np) =
                Audit.Modal.Value.no ∧
              ¬Audit.Modal.Holds Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.ordinary
                    (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
                ¬Audit.Modal.Holds Audit.Reduction.Inbox.exampleFrame Audit.Modal.World.ordinary
                    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Citas directas** [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models) · [`Reduction.Inbox.example_premises`](Reduction.md#auditreductioninboxexample_premises)

### `Audit.Reduction.Inbox.no_explosion_after_delivery`

[Prueba](../../Audit/Reduction/Derivation.lean#L80) · [Axiomas](../axiomas.txt#L858) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 56

```lean
Audit.Reduction.Inbox.no_explosion_after_delivery :
  ¬Audit.Reduction.Inbox.Derives (Audit.Reduction.Inbox.joint :: Audit.Argument.premises)
        (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
    ¬Audit.Reduction.Inbox.Derives Audit.Argument.premises
          (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
      ¬Nonempty
          (Audit.Reduction.Inbox.Tree Audit.Argument.premises
            (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np))
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models) · [`Reduction.Inbox.example_premises`](Reduction.md#auditreductioninboxexample_premises) · [`Reduction.Inbox.test_model`](Reduction.md#auditreductioninboxtest_model)

### `Audit.Reduction.Inbox.delivery_price`

[Prueba](../../Audit/Reduction/Derivation.lean#L92) · [Axiomas](../axiomas.txt#L859) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 403

```lean
Audit.Reduction.Inbox.delivery_price (c : Audit.Argument.Comparison) :
  (Audit.Modal.ValidIn Audit.Article.concrete [(Audit.Modal.Formula.atom c).dia]
        (Audit.Argument.equality Audit.Modal.World.ordinary c) ↔
      Audit.Article.comparisonAt Audit.Machine.empty c) ∧
    (Audit.Modal.ValidIn Audit.Article.concrete [(Audit.Modal.Formula.atom c).neg.dia]
        (Audit.Argument.separation Audit.Modal.World.ordinary c) ↔
      ¬Audit.Article.comparisonAt Audit.Machine.empty c)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`OracleWorlds.two_possibilities`](General.md#auditoracleworldstwo_possibilities)

### `Audit.Reduction.Inbox.no_concrete_delivery`

[Prueba](../../Audit/Reduction/Derivation.lean#L100) · [Axiomas](../axiomas.txt#L860) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 404

```lean
Audit.Reduction.Inbox.no_concrete_delivery : ¬Audit.Reduction.Inbox.Delivery Audit.Article.concrete
```

**Citas directas** [`Reduction.Inbox.delivery_price`](Reduction.md#auditreductioninboxdelivery_price)

## [Audit/Reduction/Dual.lean](../../Audit/Reduction/Dual.lean)

### `Audit.Reduction.Dual.involution`

[Prueba](../../Audit/Reduction/Dual.lean#L17) · [Axiomas](../axiomas.txt#L861) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.Dual.involution (v : Audit.Modal.Value) :
  Audit.Reduction.Dual.invert (Audit.Reduction.Dual.invert v) = v
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Reduction.Dual.twice`

[Prueba](../../Audit/Reduction/Dual.lean#L20) · [Axiomas](../axiomas.txt#L862) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.Dual.twice {α W : Type} (M : Audit.Modal.Model W α) :
  Audit.Reduction.Dual.mirror (Audit.Reduction.Dual.mirror M) = M
```

**Citas directas** [`Reduction.Dual.involution`](Reduction.md#auditreductiondualinvolution)

### `Audit.Reduction.Dual.eval_swap`

[Prueba](../../Audit/Reduction/Dual.lean#L33) · [Axiomas](../axiomas.txt#L863) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.Dual.eval_swap {α W : Type} (M : Audit.Modal.Model W α) (w : W)
  (p : Audit.Modal.Formula α) :
  Audit.Modal.eval (Audit.Reduction.Dual.mirror M) w (Audit.Reduction.Dual.swap p) =
    Audit.Reduction.Dual.invert (Audit.Modal.eval M w p)
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Reduction.Dual.designation`

[Prueba](../../Audit/Reduction/Dual.lean#L57) · [Axiomas](../axiomas.txt#L864) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.Dual.designation {α W : Type} (M : Audit.Modal.Model W α) (w : W)
  (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds (Audit.Reduction.Dual.mirror M) w (Audit.Reduction.Dual.swap p) ↔
    ¬Audit.Modal.Holds M w p
```

**Citas directas** [`Reduction.Dual.eval_swap`](Reduction.md#auditreductiondualeval_swap)

### `Audit.Reduction.Dual.reverse_order`

[Prueba](../../Audit/Reduction/Dual.lean#L63) · [Axiomas](../axiomas.txt#L865) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Dual.reverse_order (x y : Audit.Modal.Value) :
  Audit.Modal.Reports.Below (Audit.Reduction.Dual.invert x) (Audit.Reduction.Dual.invert y) ↔
    Audit.Modal.Reports.Below y x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Dual.generated_iff`

[Prueba](../../Audit/Reduction/Dual.lean#L72) · [Axiomas](../axiomas.txt#L866) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 6

```lean
Audit.Reduction.Dual.generated_iff {α W : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Modal.Reports.generated (Audit.Reduction.Dual.mirror M) ↔ Audit.Reduction.BoxSupport M
```

**Citas directas** [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Reduction.Dual.reverse_order`](Reduction.md#auditreductiondualreverse_order) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff)

## [Audit/Reduction/Equivalence.lean](../../Audit/Reduction/Equivalence.lean)

### `Audit.Reduction.Equivalence.base_spec`

[Prueba](../../Audit/Reduction/Equivalence.lean#L19) · [Axiomas](../axiomas.txt#L867) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 31

```lean
Audit.Reduction.Equivalence.base_spec {α : Type} (Γ : List (Audit.Modal.Formula α))
  (p q : Audit.Modal.Formula α) :
  Audit.Reduction.Equivalence.Exchange Audit.Modal.Derives Γ p q ↔ Audit.Modal.Equivalent Γ p q
```

**Citas directas** [`Modal.adequacy`](Logic.md#auditmodaladequacy)

### `Audit.Reduction.Equivalence.context_iff`

[Prueba](../../Audit/Reduction/Equivalence.lean#L25) · [Axiomas](../axiomas.txt#L868) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Reduction.Equivalence.context_iff {α : Type} {R : Audit.Modal.Relation α}
  {Γ : List (Audit.Modal.Formula α)} {p q : Audit.Modal.Formula α} (h : Audit.Modal.Tarski R) (hp : R Γ p) :
  Audit.Reduction.Equivalence.Exchange R Γ p q ↔ R Γ q
```

**Citas directas** [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening)

### `Audit.Reduction.Equivalence.article_iff`

[Prueba](../../Audit/Reduction/Equivalence.lean#L37) · [Axiomas](../axiomas.txt#L869) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 9

```lean
Audit.Reduction.Equivalence.article_iff {S : Audit.Modal.Relation Audit.Argument.Comparison}
  (h : Audit.Modal.System S) :
  (∀ (c : Audit.Argument.Comparison),
      Audit.Reduction.Equivalence.Exchange S Audit.Argument.premises
        (Audit.Argument.equality Audit.Modal.World.A c)
        (Audit.Argument.equality Audit.Modal.World.ordinary c)) ↔
    S Audit.Argument.premises Audit.Argument.goal
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Existence.steps_iff`](General.md#auditexistencesteps_iff) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Reduction.Equivalence.context_iff`](Reduction.md#auditreductionequivalencecontext_iff)

### `Audit.Reduction.Equivalence.reports_direction`

[Prueba](../../Audit/Reduction/Equivalence.lean#L44) · [Axiomas](../axiomas.txt#L870) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Reduction.Equivalence.reports_direction (c : Audit.Argument.Comparison) :
  Audit.Modal.Reports.Derives [Audit.Argument.equality Audit.Modal.World.A c]
      (Audit.Argument.equality Audit.Modal.World.ordinary c) ∧
    ¬Audit.Modal.Reports.Derives [Audit.Argument.equality Audit.Modal.World.ordinary c]
        (Audit.Argument.equality Audit.Modal.World.A c)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.Reports.transfer`](Modal.md#auditmodalreportstransfer) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Reduction.Equivalence.context_matters`

[Prueba](../../Audit/Reduction/Equivalence.lean#L56) · [Axiomas](../axiomas.txt#L871) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 496

```lean
Audit.Reduction.Equivalence.context_matters (c : Audit.Argument.Comparison) :
  Audit.Reduction.Equivalence.Exchange Audit.Modal.Reports.Derives Audit.Argument.premises
      (Audit.Argument.equality Audit.Modal.World.A c)
      (Audit.Argument.equality Audit.Modal.World.ordinary c) ∧
    ¬Audit.Reduction.Equivalence.Exchange Audit.Modal.Reports.Derives []
        (Audit.Argument.equality Audit.Modal.World.A c)
        (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Modal.Reports.syntactic_witness`](Logic.md#auditmodalreportssyntactic_witness) · [`Reduction.Equivalence.article_iff`](Reduction.md#auditreductionequivalencearticle_iff) · [`Reduction.Equivalence.reports_direction`](Reduction.md#auditreductionequivalencereports_direction) · [`Reduction.Inbox.Tree.reports`](Reduction.md#auditreductioninboxtreereports)

### `Audit.Reduction.Equivalence.material_value`

[Prueba](../../Audit/Reduction/Equivalence.lean#L67) · [Axiomas](../axiomas.txt#L872) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Equivalence.material_value {α W : Type} (M : Audit.Modal.Model W α) (w : W)
  (p q : Audit.Modal.Formula α) :
  Audit.Modal.eval M w (Audit.Modal.bicond p q) =
    Audit.Reduction.Equivalence.MaterialValue (Audit.Modal.eval M w p) (Audit.Modal.eval M w q)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Equivalence.detachment_iff`

[Prueba](../../Audit/Reduction/Equivalence.lean#L70) · [Axiomas](../axiomas.txt#L873) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Equivalence.detachment_iff (a : Audit.Modal.Value) :
  (∀ (b : Audit.Modal.Value), a.pos → (Audit.Reduction.Equivalence.MaterialValue a b).pos → b.pos) ↔
    ¬(a.pos ∧ a.neg)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Equivalence.detach_if_consistent`

[Prueba](../../Audit/Reduction/Equivalence.lean#L76) · [Axiomas](../axiomas.txt#L874) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 1

```lean
Audit.Reduction.Equivalence.detach_if_consistent {α W : Type} {p q : Audit.Modal.Formula α}
  {M : Audit.Modal.Model W α} {w : W} (hc : Audit.Reduction.Consistent M w p) (hp : Audit.Modal.Holds M w p)
  (he : Audit.Modal.Holds M w (Audit.Modal.bicond p q)) : Audit.Modal.Holds M w q
```

**Citas directas** [`Reduction.Equivalence.detachment_iff`](Reduction.md#auditreductionequivalencedetachment_iff)

### `Audit.Reduction.Equivalence.material_all_iff`

[Prueba](../../Audit/Reduction/Equivalence.lean#L83) · [Axiomas](../axiomas.txt#L875) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Reduction.Equivalence.material_all_iff {α W : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (w : W) (p : Audit.Modal.Formula α) :
  (∀ (u v : W),
      (Audit.Reduction.Equivalence.MaterialValue (Audit.Modal.eval M u p) (Audit.Modal.eval M v p)).pos) ↔
    Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p)
```

**Citas directas** [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff)

### `Audit.Reduction.Equivalence.named_of_absence`

[Prueba](../../Audit/Reduction/Equivalence.lean#L100) · [Axiomas](../axiomas.txt#L876) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Reduction.Equivalence.named_of_absence {α W : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (w : W) (p : Audit.Modal.Formula α)
  (h : Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p)) (i j : Audit.Modal.World) :
  Audit.Modal.Holds M w (Audit.Reduction.Equivalence.named i j p)
```

**Citas directas** [`Reduction.Equivalence.material_all_iff`](Reduction.md#auditreductionequivalencematerial_all_iff)

### `Audit.Reduction.Equivalence.every_named`

[Prueba](../../Audit/Reduction/Equivalence.lean#L104) · [Axiomas](../axiomas.txt#L877) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 59

```lean
Audit.Reduction.Equivalence.every_named (i j : Audit.Modal.World) (p : Audit.Argument.Statement) :
  Audit.Reduction.Denial.Derives [] (Audit.Reduction.Equivalence.named i j p) ∧
    Audit.Reduction.Inbox.Derives [] (Audit.Reduction.Equivalence.named i j p)
```

**Citas directas** [`Reduction.Denial.adequacy`](Reduction.md#auditreductiondenialadequacy) · [`Reduction.Equivalence.named_of_absence`](Reduction.md#auditreductionequivalencenamed_of_absence) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Equivalence.material_without_transfer`

[Prueba](../../Audit/Reduction/Equivalence.lean#L111) · [Axiomas](../axiomas.txt#L878) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 87

```lean
Audit.Reduction.Equivalence.material_without_transfer (c : Audit.Argument.Comparison) :
  Audit.Reduction.Denial.Derives []
      (Audit.Modal.bicond (Audit.Argument.equality Audit.Modal.World.A c)
        (Audit.Argument.equality Audit.Modal.World.ordinary c)) ∧
    Audit.Reduction.Denial.Derives Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.A c) ∧
      ¬Audit.Reduction.Denial.Derives Audit.Argument.premises
            (Audit.Argument.equality Audit.Modal.World.ordinary c) ∧
        ¬Audit.Reduction.Equivalence.Exchange Audit.Reduction.Denial.Derives Audit.Argument.premises
            (Audit.Argument.equality Audit.Modal.World.A c)
            (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Reduction.Denial.adequacy`](Reduction.md#auditreductiondenialadequacy) · [`Reduction.Denial.calculus_eq`](Reduction.md#auditreductiondenialcalculus_eq) · [`Reduction.Denial.no_A_transfer`](Reduction.md#auditreductiondenialno_a_transfer) · [`Reduction.Denial.system`](Reduction.md#auditreductiondenialsystem) · [`Reduction.Equivalence.context_iff`](Reduction.md#auditreductionequivalencecontext_iff) · [`Reduction.Equivalence.every_named`](Reduction.md#auditreductionequivalenceevery_named)

### `Audit.Reduction.Equivalence.exchange_without_material`

[Prueba](../../Audit/Reduction/Equivalence.lean#L126) · [Axiomas](../axiomas.txt#L879) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 46

```lean
Audit.Reduction.Equivalence.exchange_without_material (i j : Audit.Modal.World)
  (c : Audit.Argument.Comparison) :
  Audit.Reduction.Equivalence.Exchange Audit.Reduction.Global.proof [] (Audit.Argument.equality i c)
      (Audit.Argument.equality j c) ∧
    ¬Audit.Reduction.Global.proof []
        (Audit.Modal.bicond (Audit.Argument.equality i c) (Audit.Argument.equality j c))
```

**Citas directas** [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models) · [`Reduction.Global.exchange`](Reduction.md#auditreductionglobalexchange)

### `Audit.Reduction.Equivalence.independent_readings`

[Prueba](../../Audit/Reduction/Equivalence.lean#L137) · [Axiomas](../axiomas.txt#L880) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 106

```lean
Audit.Reduction.Equivalence.independent_readings (c : Audit.Argument.Comparison) :
  have a := Audit.Argument.equality Audit.Modal.World.A c;
  have z := Audit.Argument.equality Audit.Modal.World.ordinary c;
  (∃ S,
      Audit.Modal.System S ∧
        Audit.Modal.DistinguishesPossibility S ∧
          S [] (Audit.Modal.bicond a z) ∧ ¬Audit.Reduction.Equivalence.Exchange S [] a z) ∧
    ∃ S,
      Audit.Modal.System S ∧
        Audit.Modal.DistinguishesPossibility S ∧
          Audit.Reduction.Equivalence.Exchange S [] a z ∧ ¬S [] (Audit.Modal.bicond a z)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Pool.genuinely_modal`](Modal.md#auditmodalpoolgenuinely_modal) · [`Modal.Pool.is_system`](Modal.md#auditmodalpoolis_system) · [`Modal.Pool.transfer`](Modal.md#auditmodalpooltransfer) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Denial.calculus_eq`](Reduction.md#auditreductiondenialcalculus_eq) · [`Reduction.Denial.modality`](Reduction.md#auditreductiondenialmodality) · [`Reduction.Denial.system`](Reduction.md#auditreductiondenialsystem) · [`Reduction.Equivalence.material_without_transfer`](Reduction.md#auditreductionequivalencematerial_without_transfer)

### `Audit.Reduction.Equivalence.return_objection`

[Prueba](../../Audit/Reduction/Equivalence.lean#L162) · [Axiomas](../axiomas.txt#L881) · Parámetros externos 4 · De prueba 3 · Teoremas en el cierre 3

```lean
Audit.Reduction.Equivalence.return_objection {S : Audit.Modal.Relation Audit.Argument.Comparison}
  (h : Audit.Modal.System S)
  (he :
    ∀ (p : Audit.Modal.Formula Audit.Argument.Comparison),
      Audit.Reduction.Equivalence.Exchange S [] (Audit.Modal.Formula.atW Audit.Modal.World.A p)
        (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p))
  (hn :
    S Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)) :
  S Audit.Argument.premises (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np)
```

**Citas directas** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut)

## [Audit/Reduction/Experiment.lean](../../Audit/Reduction/Experiment.lean)

### `Audit.Reduction.Experiment.adequate`

[Prueba](../../Audit/Reduction/Experiment.lean#L29) · [Axiomas](../axiomas.txt#L882) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 77

```lean
Audit.Reduction.Experiment.adequate (m : Audit.Reduction.Experiment.Mode)
  (Γ : List Audit.Argument.Statement) (p : Audit.Argument.Statement) :
  Audit.Reduction.Experiment.calculus m Γ p ↔
    Audit.Modal.Consequence (fun {U} => Audit.Reduction.Experiment.family m) Γ p
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Modal.adequacy`](Logic.md#auditmodaladequacy) · [`Reduction.Denial.adequacy`](Reduction.md#auditreductiondenialadequacy) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Experiment.denials`

[Prueba](../../Audit/Reduction/Experiment.lean#L41) · [Axiomas](../axiomas.txt#L883) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Reduction.Experiment.denials {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison}
  (h : Audit.Reduction.Denial.models M) (m : Audit.Reduction.Experiment.Mode)
  (hm : m = Audit.Reduction.Experiment.Mode.base ∨ m = Audit.Reduction.Experiment.Mode.denial) :
  Audit.Reduction.Experiment.family m M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Experiment.receives`

[Prueba](../../Audit/Reduction/Experiment.lean#L47) · [Axiomas](../axiomas.txt#L884) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.Reduction.Experiment.receives {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison}
  (m : Audit.Reduction.Experiment.Mode)
  (hm :
    m = Audit.Reduction.Experiment.Mode.reports ∨
      m = Audit.Reduction.Experiment.Mode.inbox ∨ m = Audit.Reduction.Experiment.Mode.uniform)
  (h : Audit.Reduction.Experiment.family m M) : Audit.Modal.Reports.generated M
```

**Citas directas** [`Reduction.Barrier.both_directions`](Reduction.md#auditreductionbarrierboth_directions)

### `Audit.Reduction.Experiment.common`

[Prueba](../../Audit/Reduction/Experiment.lean#L54) · [Axiomas](../axiomas.txt#L885) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 13

```lean
Audit.Reduction.Experiment.common (m : Audit.Reduction.Experiment.Mode)
  {v : Audit.Argument.Comparison → Audit.Modal.Value}
  (h : ∀ (a : Audit.Argument.Comparison), (v a).pos ∨ (v a).neg) :
  Audit.Reduction.Experiment.family m (Audit.Reduction.Global.constant v)
```

**Citas directas** [`Reduction.Barrier.both_directions`](Reduction.md#auditreductionbarrierboth_directions) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models) · [`Reduction.Inbox.constant_models`](Reduction.md#auditreductioninboxconstant_models)

### `Audit.Reduction.Experiment.atName_spec`

[Prueba](../../Audit/Reduction/Experiment.lean#L81) · [Axiomas](../axiomas.txt#L886) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Experiment.atName_spec {W : Type} (s : Audit.Reduction.Experiment.Input)
  (i : Audit.Modal.World) (w : W) (N : Audit.Modal.Model W Audit.Argument.Comparison) :
  Audit.Modal.Holds N w (Audit.Reduction.Experiment.atName s i) ↔
    Audit.Modal.Holds N (N.name i) (Audit.Reduction.Experiment.literal s)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Experiment.all_selected`

[Prueba](../../Audit/Reduction/Experiment.lean#L92) · [Axiomas](../axiomas.txt#L887) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Experiment.all_selected :
  (Audit.Reduction.Experiment.selected fun x => Bool.true) = Audit.Argument.premises
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Experiment.selected_iff`

[Prueba](../../Audit/Reduction/Experiment.lean#L94) · [Axiomas](../axiomas.txt#L888) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.Experiment.selected_iff {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison}
  (x : Audit.Reduction.Experiment.Switches) (w : W) :
  Audit.Modal.Models M w (Audit.Reduction.Experiment.selected x) ↔
    ∀ (s : Audit.Reduction.Experiment.Input),
      x s = Bool.true →
        Audit.Modal.Holds M (M.name (Audit.Reduction.Experiment.place s))
          (Audit.Reduction.Experiment.literal s)
```

**Citas directas** [`Reduction.Experiment.atName_spec`](Reduction.md#auditreductionexperimentatname_spec)

### `Audit.Reduction.Experiment.shrink`

[Prueba](../../Audit/Reduction/Experiment.lean#L107) · [Axiomas](../axiomas.txt#L889) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Reduction.Experiment.shrink {W : Type} {M : Audit.Modal.Model W Audit.Argument.Comparison}
  (x : Audit.Reduction.Experiment.Switches) {w : W} (h : Audit.Modal.Models M w Audit.Argument.premises) :
  Audit.Modal.Models M w (Audit.Reduction.Experiment.selected x)
```

**Citas directas** [`Reduction.Experiment.all_selected`](Reduction.md#auditreductionexperimentall_selected) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff)

### `Audit.Reduction.Experiment.omitted`

[Prueba](../../Audit/Reduction/Experiment.lean#L116) · [Axiomas](../axiomas.txt#L890) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 16

```lean
Audit.Reduction.Experiment.omitted (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) (s : Audit.Reduction.Experiment.Input) (h : x s ≠ Bool.true) :
  ∃ N,
    Audit.Reduction.Experiment.family m N ∧
      Audit.Modal.Models N Audit.Modal.World.ordinary (Audit.Reduction.Experiment.selected x) ∧
        ∀ (w : Audit.Modal.World), ¬Audit.Modal.Holds N w (Audit.Reduction.Experiment.literal s)
```

**Citas directas** [`Reduction.Experiment.common`](Reduction.md#auditreductionexperimentcommon) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff)

### `Audit.Reduction.Experiment.isolated_ok`

[Prueba](../../Audit/Reduction/Experiment.lean#L131) · [Axiomas](../axiomas.txt#L891) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Reduction.Experiment.isolated_ok :
  Audit.Modal.Models Audit.Reduction.Experiment.isolated Audit.Modal.World.ordinary Audit.Argument.premises
```

**Citas directas** [`Reduction.Experiment.all_selected`](Reduction.md#auditreductionexperimentall_selected) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff)

### `Audit.Reduction.Experiment.possibility`

[Prueba](../../Audit/Reduction/Experiment.lean#L136) · [Axiomas](../axiomas.txt#L892) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 87

```lean
Audit.Reduction.Experiment.possibility (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) (s : Audit.Reduction.Experiment.Input) :
  Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Modal.Formula.dia (Audit.Reduction.Experiment.literal s)) ↔
    m ≠ Audit.Reduction.Experiment.Mode.base ∧ x s = Bool.true
```

**Citas directas** [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.isolated_ok`](Reduction.md#auditreductionexperimentisolated_ok) · [`Reduction.Experiment.omitted`](Reduction.md#auditreductionexperimentomitted) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink)

### `Audit.Reduction.Experiment.at_zero`

[Prueba](../../Audit/Reduction/Experiment.lean#L164) · [Axiomas](../axiomas.txt#L893) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 93

```lean
Audit.Reduction.Experiment.at_zero (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) (s : Audit.Reduction.Experiment.Input) :
  Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Reduction.Experiment.atName s Audit.Modal.World.ordinary) ↔
    Audit.Reduction.Experiment.incoming m = Bool.true ∧ x s = Bool.true
```

**Citas directas** [`Modal.Reports.upwards`](Modal.md#auditmodalreportsupwards) · [`Reduction.Denial.example_models`](Reduction.md#auditreductiondenialexample_models) · [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.atName_spec`](Reduction.md#auditreductionexperimentatname_spec) · [`Reduction.Experiment.denials`](Reduction.md#auditreductionexperimentdenials) · [`Reduction.Experiment.omitted`](Reduction.md#auditreductionexperimentomitted) · [`Reduction.Experiment.receives`](Reduction.md#auditreductionexperimentreceives) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

### `Audit.Reduction.Experiment.low_model`

[Prueba](../../Audit/Reduction/Experiment.lean#L193) · [Axiomas](../axiomas.txt#L894) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 10

```lean
Audit.Reduction.Experiment.low_model :
  Audit.Reduction.Denial.models Audit.Reduction.Experiment.low ∧
    Audit.Modal.Models Audit.Reduction.Experiment.low Audit.Modal.World.ordinary Audit.Argument.premises
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Reduction.Barrier.absence_scheme`](Reduction.md#auditreductionbarrierabsence_scheme) · [`Reduction.Experiment.all_selected`](Reduction.md#auditreductionexperimentall_selected) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff)

### `Audit.Reduction.Experiment.at_B`

[Prueba](../../Audit/Reduction/Experiment.lean#L210) · [Axiomas](../axiomas.txt#L895) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 91

```lean
Audit.Reduction.Experiment.at_B (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) :
  Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ↔
    m = Audit.Reduction.Experiment.Mode.uniform ∧ x Audit.Reduction.Experiment.Input.p = Bool.true
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.low_model`](Reduction.md#auditreductionexperimentlow_model) · [`Reduction.Experiment.omitted`](Reduction.md#auditreductionexperimentomitted) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.exchange`](Reduction.md#auditreductionglobalexchange) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models) · [`Reduction.Inbox.example_premises`](Reduction.md#auditreductioninboxexample_premises)

### `Audit.Reduction.Experiment.no_neg_q`

[Prueba](../../Audit/Reduction/Experiment.lean#L234) · [Axiomas](../axiomas.txt#L896) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 85

```lean
Audit.Reduction.Experiment.no_neg_q (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) :
  ¬Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Citas directas** [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.all_selected`](Reduction.md#auditreductionexperimentall_selected) · [`Reduction.Experiment.common`](Reduction.md#auditreductionexperimentcommon) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink)

### `Audit.Reduction.Experiment.conjunction`

[Prueba](../../Audit/Reduction/Experiment.lean#L245) · [Axiomas](../axiomas.txt#L897) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 78

```lean
Audit.Reduction.Experiment.conjunction (m : Audit.Reduction.Experiment.Mode)
  (Γ : List Audit.Argument.Statement) (p q : Audit.Argument.Statement) :
  Audit.Reduction.Experiment.calculus m Γ (Audit.Modal.Formula.conj p q) ↔
    Audit.Reduction.Experiment.calculus m Γ p ∧ Audit.Reduction.Experiment.calculus m Γ q
```

**Citas directas** [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate)

### `Audit.Reduction.Experiment.split_model`

[Prueba](../../Audit/Reduction/Experiment.lean#L256) · [Axiomas](../axiomas.txt#L898) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Reduction.Experiment.split_model :
  Audit.Modal.Reports.generated Audit.Reduction.Experiment.splitSigns ∧
    Audit.Modal.Models Audit.Reduction.Experiment.splitSigns Audit.Modal.World.ordinary
        Audit.Argument.premises ∧
      ¬Audit.Modal.Holds Audit.Reduction.Experiment.splitSigns Audit.Modal.World.ordinary
          (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff) · [`Reduction.Experiment.all_selected`](Reduction.md#auditreductionexperimentall_selected) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff)

### `Audit.Reduction.Experiment.uniform_absence`

[Prueba](../../Audit/Reduction/Experiment.lean#L270) · [Axiomas](../axiomas.txt#L899) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 46

```lean
Audit.Reduction.Experiment.uniform_absence (x : Audit.Reduction.Experiment.Switches) :
  Audit.Reduction.Global.proof (Audit.Reduction.Experiment.selected x)
      (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ↔
    x Audit.Reduction.Experiment.Input.p = Bool.true ∨ x Audit.Reduction.Experiment.Input.b = Bool.true
```

**Citas directas** [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Experiment.absence_checked`

[Prueba](../../Audit/Reduction/Experiment.lean#L310) · [Axiomas](../axiomas.txt#L900) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 84

```lean
Audit.Reduction.Experiment.absence_checked (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) :
  Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ↔
    Audit.Reduction.Experiment.noBarrier m x = Bool.true
```

**Citas directas** [`Reduction.Denial.adequacy`](Reduction.md#auditreductiondenialadequacy) · [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink) · [`Reduction.Experiment.split_model`](Reduction.md#auditreductionexperimentsplit_model) · [`Reduction.Experiment.uniform_absence`](Reduction.md#auditreductionexperimentuniform_absence) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Experiment.modality_checked`

[Prueba](../../Audit/Reduction/Experiment.lean#L322) · [Axiomas](../axiomas.txt#L901) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 530

```lean
Audit.Reduction.Experiment.modality_checked (m : Audit.Reduction.Experiment.Mode) :
  Audit.Modal.DistinguishesPossibility (Audit.Reduction.Experiment.calculus m) ↔
    m ≠ Audit.Reduction.Experiment.Mode.uniform
```

**Citas directas** [`Modal.Reports.syntactic_witness`](Logic.md#auditmodalreportssyntactic_witness) · [`Modal.adequacy`](Logic.md#auditmodaladequacy) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Denial.calculus_eq`](Reduction.md#auditreductiondenialcalculus_eq) · [`Reduction.Denial.modality`](Reduction.md#auditreductiondenialmodality) · [`Reduction.Global.modal_cost`](Reduction.md#auditreductionglobalmodal_cost) · [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq) · [`Reduction.Inbox.modality`](Reduction.md#auditreductioninboxmodality)

### `Audit.Reduction.Experiment.extra_checked`

[Prueba](../../Audit/Reduction/Experiment.lean#L335) · [Axiomas](../axiomas.txt#L902) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 86

```lean
Audit.Reduction.Experiment.extra_checked (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) :
  Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Reduction.Sources.extra (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ↔
    Audit.Reduction.Experiment.noBarrier m x = Bool.true
```

**Citas directas** [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff) · [`Reduction.Experiment.absence_checked`](Reduction.md#auditreductionexperimentabsence_checked) · [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink) · [`Reduction.Experiment.split_model`](Reduction.md#auditreductionexperimentsplit_model) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous) · [`Reduction.Sources.additional_sign`](Reduction.md#auditreductionsourcesadditional_sign)

### `Audit.Reduction.Experiment.high_out_model`

[Prueba](../../Audit/Reduction/Experiment.lean#L375) · [Axiomas](../axiomas.txt#L903) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 10

```lean
Audit.Reduction.Experiment.high_out_model :
  Audit.Reduction.Denial.models Audit.Reduction.Experiment.highOut ∧
    Audit.Modal.Models Audit.Reduction.Experiment.highOut Audit.Modal.World.ordinary Audit.Argument.premises
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.Barrier.absence_scheme`](Reduction.md#auditreductionbarrierabsence_scheme) · [`Reduction.Experiment.all_selected`](Reduction.md#auditreductionexperimentall_selected) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff)

### `Audit.Reduction.Experiment.against_A`

[Prueba](../../Audit/Reduction/Experiment.lean#L384) · [Axiomas](../axiomas.txt#L904) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 88

```lean
Audit.Reduction.Experiment.against_A (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) :
  Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np) ↔
    m = Audit.Reduction.Experiment.Mode.uniform ∧ x Audit.Reduction.Experiment.Input.b = Bool.true
```

**Citas directas** [`Reduction.Experiment.adequate`](Reduction.md#auditreductionexperimentadequate) · [`Reduction.Experiment.high_out_model`](Reduction.md#auditreductionexperimenthigh_out_model) · [`Reduction.Experiment.omitted`](Reduction.md#auditreductionexperimentomitted) · [`Reduction.Experiment.selected_iff`](Reduction.md#auditreductionexperimentselected_iff) · [`Reduction.Experiment.shrink`](Reduction.md#auditreductionexperimentshrink) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous) · [`Reduction.Sources.high_model`](Reduction.md#auditreductionsourceshigh_model)

### `Audit.Reduction.Experiment.answer_spec`

[Prueba](../../Audit/Reduction/Experiment.lean#L439) · [Axiomas](../axiomas.txt#L905) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 112

```lean
Audit.Reduction.Experiment.answer_spec (m : Audit.Reduction.Experiment.Mode)
  (x : Audit.Reduction.Experiment.Switches) (t : Audit.Reduction.Experiment.Target) :
  Audit.Reduction.Experiment.answer m x t = Bool.true ↔
    Audit.Reduction.Experiment.calculus m (Audit.Reduction.Experiment.selected x)
      (Audit.Reduction.Experiment.formula t)
```

**Citas directas** [`Reduction.Experiment.absence_checked`](Reduction.md#auditreductionexperimentabsence_checked) · [`Reduction.Experiment.at_zero`](Reduction.md#auditreductionexperimentat_zero) · [`Reduction.Experiment.conjunction`](Reduction.md#auditreductionexperimentconjunction) · [`Reduction.Experiment.extra_checked`](Reduction.md#auditreductionexperimentextra_checked) · [`Reduction.Experiment.possibility`](Reduction.md#auditreductionexperimentpossibility)

## [Audit/Reduction/Identification.lean](../../Audit/Reduction/Identification.lean)

### `Audit.Reduction.Identification.stable`

[Prueba](../../Audit/Reduction/Identification.lean#L37) · [Axiomas](../axiomas.txt#L906) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Reduction.Identification.stable {α : Type} :
  Audit.Modal.Stable fun {U} => Audit.Reduction.Identification.models
```

**Citas directas** [`Modal.eval_subst`](General.md#auditmodaleval_subst) · [`Reduction.Inbox.stable`](Reduction.md#auditreductioninboxstable)

### `Audit.Reduction.Identification.rename_spec`

[Prueba](../../Audit/Reduction/Identification.lean#L45) · [Axiomas](../axiomas.txt#L907) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.Identification.rename_spec {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Reduction.Identification.models M) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval M w (Audit.Reduction.Identification.rename p) = Audit.Modal.eval M w p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Identification.duplicate_distinct`

[Prueba](../../Audit/Reduction/Identification.lean#L69) · [Axiomas](../axiomas.txt#L908) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.Identification.duplicate_distinct {W α : Type} {M : Audit.Modal.Model W α}
  (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Modal.Pool.Distinct (Audit.Reduction.Identification.duplicate M).toFrame
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Identification.duplicate_eval`

[Prueba](../../Audit/Reduction/Identification.lean#L74) · [Axiomas](../axiomas.txt#L909) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Reduction.Identification.duplicate_eval {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (v : Option W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval (Audit.Reduction.Identification.duplicate M) v p =
    Audit.Modal.eval M (Audit.Reduction.Identification.forget M v) (Audit.Reduction.Identification.rename p)
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Reduction.Identification.duplicate_models`

[Prueba](../../Audit/Reduction/Identification.lean#L102) · [Axiomas](../axiomas.txt#L910) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Reduction.Identification.duplicate_models {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Reduction.Inbox.models M) :
  Audit.Reduction.Identification.models (Audit.Reduction.Identification.duplicate M)
```

**Citas directas** [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Reduction.Identification.duplicate_distinct`](Reduction.md#auditreductionidentificationduplicate_distinct) · [`Reduction.Identification.duplicate_eval`](Reduction.md#auditreductionidentificationduplicate_eval)

### `Audit.Reduction.Identification.adequacy`

[Prueba](../../Audit/Reduction/Identification.lean#L114) · [Axiomas](../axiomas.txt#L911) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 47

```lean
Audit.Reduction.Identification.adequacy (Γ : List Audit.Argument.Statement) (p : Audit.Argument.Statement) :
  Audit.Reduction.Identification.Derives Γ p ↔
    Audit.Modal.Consequence (fun {U} => Audit.Reduction.Identification.models) Γ p
```

**Citas directas** [`Reduction.Identification.duplicate_eval`](Reduction.md#auditreductionidentificationduplicate_eval) · [`Reduction.Identification.duplicate_models`](Reduction.md#auditreductionidentificationduplicate_models) · [`Reduction.Identification.rename_spec`](Reduction.md#auditreductionidentificationrename_spec) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Identification.calculus_eq`

[Prueba](../../Audit/Reduction/Identification.lean#L136) · [Axiomas](../axiomas.txt#L912) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 48

```lean
Audit.Reduction.Identification.calculus_eq :
  Audit.Reduction.Identification.Derives =
    Audit.Modal.Consequence fun {U} => Audit.Reduction.Identification.models
```

**Citas directas** [`Reduction.Identification.adequacy`](Reduction.md#auditreductionidentificationadequacy)

### `Audit.Reduction.Identification.example_models`

[Prueba](../../Audit/Reduction/Identification.lean#L139) · [Axiomas](../axiomas.txt#L913) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Reduction.Identification.example_models :
  Audit.Reduction.Identification.models Audit.Reduction.Inbox.exampleFrame
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models)

### `Audit.Reduction.Identification.system`

[Prueba](../../Audit/Reduction/Identification.lean#L147) · [Axiomas](../axiomas.txt#L914) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 68

```lean
Audit.Reduction.Identification.system : Audit.Modal.System Audit.Reduction.Identification.Derives
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system) · [`Reduction.Identification.calculus_eq`](Reduction.md#auditreductionidentificationcalculus_eq) · [`Reduction.Identification.example_models`](Reduction.md#auditreductionidentificationexample_models) · [`Reduction.Identification.stable`](Reduction.md#auditreductionidentificationstable)

### `Audit.Reduction.Identification.modal`

[Prueba](../../Audit/Reduction/Identification.lean#L154) · [Axiomas](../axiomas.txt#L915) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 57

```lean
Audit.Reduction.Identification.modal :
  Audit.Modal.DistinguishesPossibility Audit.Reduction.Identification.Derives
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Identification.adequacy`](Reduction.md#auditreductionidentificationadequacy) · [`Reduction.Identification.example_models`](Reduction.md#auditreductionidentificationexample_models)

### `Audit.Reduction.Identification.extends_inbox`

[Prueba](../../Audit/Reduction/Identification.lean#L159) · [Axiomas](../axiomas.txt#L916) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 48

```lean
Audit.Reduction.Identification.extends_inbox {Γ : List Audit.Argument.Statement}
  {p : Audit.Argument.Statement} (h : Audit.Reduction.Inbox.Derives Γ p) :
  Audit.Reduction.Identification.Derives Γ p
```

**Citas directas** [`Reduction.Identification.adequacy`](Reduction.md#auditreductionidentificationadequacy) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Identification.exchange`

[Prueba](../../Audit/Reduction/Identification.lean#L165) · [Axiomas](../axiomas.txt#L917) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 71

```lean
Audit.Reduction.Identification.exchange (p : Audit.Argument.Statement) :
  Audit.Reduction.Equivalence.Exchange Audit.Reduction.Identification.Derives []
    (Audit.Modal.Formula.atW Audit.Modal.World.A p) (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p)
```

**Citas directas** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Reduction.Identification.system`](Reduction.md#auditreductionidentificationsystem)

### `Audit.Reduction.Identification.objection_at_A`

[Prueba](../../Audit/Reduction/Identification.lean#L171) · [Axiomas](../axiomas.txt#L918) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 83

```lean
Audit.Reduction.Identification.objection_at_A :
  Audit.Reduction.Identification.Derives Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np)
```

**Citas directas** [`Reduction.Equivalence.return_objection`](Reduction.md#auditreductionequivalencereturn_objection) · [`Reduction.Identification.exchange`](Reduction.md#auditreductionidentificationexchange) · [`Reduction.Identification.extends_inbox`](Reduction.md#auditreductionidentificationextends_inbox) · [`Reduction.Identification.system`](Reduction.md#auditreductionidentificationsystem) · [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau)

### `Audit.Reduction.Identification.strict_extension`

[Prueba](../../Audit/Reduction/Identification.lean#L174) · [Axiomas](../axiomas.txt#L919) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 90

```lean
Audit.Reduction.Identification.strict_extension :
  Audit.Reduction.Identification.Derives Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np) ∧
    ¬Audit.Reduction.Inbox.Derives Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np)
```

**Citas directas** [`Reduction.Identification.objection_at_A`](Reduction.md#auditreductionidentificationobjection_at_a) · [`Reduction.Sources.disjunction_only`](Reduction.md#auditreductionsourcesdisjunction_only)

### `Audit.Reduction.Identification.not_explosive`

[Prueba](../../Audit/Reduction/Identification.lean#L178) · [Axiomas](../axiomas.txt#L920) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 68

```lean
Audit.Reduction.Identification.not_explosive :
  ¬Audit.Reduction.Identification.Derives (Audit.Reduction.Inbox.joint :: Audit.Argument.premises)
        (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
    ¬Audit.Reduction.Identification.Derives Audit.Argument.premises
          (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
      ¬Audit.Reduction.Identification.Derives Audit.Argument.premises
          (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Reduction.Identification.adequacy`](Reduction.md#auditreductionidentificationadequacy) · [`Reduction.Identification.example_models`](Reduction.md#auditreductionidentificationexample_models) · [`Reduction.Inbox.test_model`](Reduction.md#auditreductioninboxtest_model)

### `Audit.Reduction.Identification.cost`

[Prueba](../../Audit/Reduction/Identification.lean#L191) · [Axiomas](../axiomas.txt#L921) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 495

```lean
Audit.Reduction.Identification.cost :
  ¬Audit.Modal.SoundIn Audit.Reduction.Identification.Derives Audit.Reception.received ∧
    ¬Audit.Modal.SoundIn Audit.Reduction.Identification.Derives Audit.Article.concrete
```

**Citas directas** [`Reception.premises_received`](General.md#auditreceptionpremises_received) · [`Reception.sources`](General.md#auditreceptionsources) · [`Reduction.Identification.objection_at_A`](Reduction.md#auditreductionidentificationobjection_at_a) · [`Results.all_premises`](General.md#auditresultsall_premises) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reduction.Identification.audit`

[Prueba](../../Audit/Reduction/Identification.lean#L197) · [Axiomas](../axiomas.txt#L922) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 517

```lean
Audit.Reduction.Identification.audit :
  Audit.Modal.System Audit.Reduction.Identification.Derives ∧
    Audit.Modal.DistinguishesPossibility Audit.Reduction.Identification.Derives ∧
      (∀ (p : Audit.Argument.Statement),
          Audit.Reduction.Equivalence.Exchange Audit.Reduction.Identification.Derives []
            (Audit.Modal.Formula.atW Audit.Modal.World.A p)
            (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p)) ∧
        (∀ (p : Audit.Argument.Statement),
            Audit.Reduction.Identification.Derives []
              (Audit.Reduction.Equivalence.named Audit.Modal.World.A Audit.Modal.World.ordinary p)) ∧
          (∀ (p : Audit.Argument.Statement),
              Audit.Reduction.Identification.Derives [] (Audit.Reduction.Barrier.absence p)) ∧
            Audit.Reduction.Identification.Derives Audit.Argument.premises Audit.Argument.goal ∧
              Audit.Reduction.Identification.Derives Audit.Argument.premises
                  (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
                Audit.Reduction.Identification.Derives Audit.Argument.premises
                    (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np) ∧
                  ¬Audit.Reduction.Identification.Derives Audit.Argument.premises
                        (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
                    ¬Audit.Modal.SoundIn Audit.Reduction.Identification.Derives Audit.Reception.received ∧
                      ¬Audit.Modal.SoundIn Audit.Reduction.Identification.Derives Audit.Article.concrete
```

**Citas directas** [`Reduction.Equivalence.every_named`](Reduction.md#auditreductionequivalenceevery_named) · [`Reduction.Identification.cost`](Reduction.md#auditreductionidentificationcost) · [`Reduction.Identification.exchange`](Reduction.md#auditreductionidentificationexchange) · [`Reduction.Identification.extends_inbox`](Reduction.md#auditreductionidentificationextends_inbox) · [`Reduction.Identification.modal`](Reduction.md#auditreductionidentificationmodal) · [`Reduction.Identification.not_explosive`](Reduction.md#auditreductionidentificationnot_explosive) · [`Reduction.Identification.objection_at_A`](Reduction.md#auditreductionidentificationobjection_at_a) · [`Reduction.Identification.system`](Reduction.md#auditreductionidentificationsystem) · [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.without_barrier`](Reduction.md#auditreductioninboxwithout_barrier)

## [Audit/Reduction/Invariant.lean](../../Audit/Reduction/Invariant.lean)

### `Audit.Reduction.Global.homogeneous`

[Prueba](../../Audit/Reduction/Invariant.lean#L31) · [Axiomas](../axiomas.txt#L923) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Reduction.Global.homogeneous {α W : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Reduction.Global.models M) : Audit.Reduction.Homogeneous M
```

**Citas directas** [`Reduction.box_value_iff`](Reduction.md#auditreductionbox_value_iff)

### `Audit.Reduction.Global.dia_value`

[Prueba](../../Audit/Reduction/Invariant.lean#L33) · [Axiomas](../axiomas.txt#L924) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Reduction.Global.dia_value {α W : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Reduction.Global.models M) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval M w p.dia = Audit.Modal.eval M w p
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.box_value`

[Prueba](../../Audit/Reduction/Invariant.lean#L40) · [Axiomas](../axiomas.txt#L925) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Reduction.Global.box_value {α W : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Reduction.Global.models M) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval M w p.box = Audit.Modal.eval M w p
```

**Citas directas** [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.eval_project`

[Prueba](../../Audit/Reduction/Invariant.lean#L45) · [Axiomas](../axiomas.txt#L926) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Reduction.Global.eval_project {α W : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Reduction.Global.models M) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.eval M w (Audit.Reduction.Global.project p) = Audit.Modal.eval M w p
```

**Citas directas** [`Reduction.Global.box_value`](Reduction.md#auditreductionglobalbox_value) · [`Reduction.Global.dia_value`](Reduction.md#auditreductionglobaldia_value) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.constant_models`

[Prueba](../../Audit/Reduction/Invariant.lean#L58) · [Axiomas](../axiomas.txt#L927) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Reduction.Global.constant_models {α : Type} (v : α → Audit.Modal.Value) :
  Audit.Reduction.Global.models (Audit.Reduction.Global.constant v)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.box_value_iff`](Reduction.md#auditreductionbox_value_iff) · [`Reduction.homogeneous_iff_atoms`](Reduction.md#auditreductionhomogeneous_iff_atoms)

### `Audit.Reduction.Global.eval_constant`

[Prueba](../../Audit/Reduction/Invariant.lean#L63) · [Axiomas](../axiomas.txt#L928) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 10

```lean
Audit.Reduction.Global.eval_constant {α W : Type} (M : Audit.Modal.Model W α) (w : W)
  (p : Audit.Modal.Formula α) :
  Audit.Modal.eval (Audit.Reduction.Global.constant (M.val w)) Audit.Modal.World.ordinary p =
    Audit.Modal.eval M w (Audit.Reduction.Global.project p)
```

**Citas directas** [`Reduction.Global.box_value`](Reduction.md#auditreductionglobalbox_value) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models) · [`Reduction.Global.dia_value`](Reduction.md#auditreductionglobaldia_value) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.adequate`

[Prueba](../../Audit/Reduction/Invariant.lean#L76) · [Axiomas](../axiomas.txt#L929) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 42

```lean
Audit.Reduction.Global.adequate {α : Type} (Γ : List (Audit.Modal.Formula α)) (p : Audit.Modal.Formula α) :
  Audit.Reduction.Global.proof Γ p ↔ Audit.Modal.Consequence (fun {U} => Audit.Reduction.Global.models) Γ p
```

**Citas directas** [`Modal.adequacy`](Logic.md#auditmodaladequacy) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models) · [`Reduction.Global.eval_constant`](Reduction.md#auditreductionglobaleval_constant) · [`Reduction.Global.eval_project`](Reduction.md#auditreductionglobaleval_project)

### `Audit.Reduction.Global.proof_eq`

[Prueba](../../Audit/Reduction/Invariant.lean#L98) · [Axiomas](../axiomas.txt#L930) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Reduction.Global.proof_eq {α : Type} :
  Audit.Reduction.Global.proof = Audit.Modal.Consequence fun {U} => Audit.Reduction.Global.models
```

**Citas directas** [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate)

### `Audit.Reduction.Global.stable`

[Prueba](../../Audit/Reduction/Invariant.lean#L101) · [Axiomas](../axiomas.txt#L931) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Reduction.Global.stable {α : Type} : Audit.Modal.Stable fun {U} => Audit.Reduction.Global.models
```

**Citas directas** [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous) · [`Reduction.box_value_iff`](Reduction.md#auditreductionbox_value_iff) · [`Reduction.homogeneous_iff_atoms`](Reduction.md#auditreductionhomogeneous_iff_atoms)

### `Audit.Reduction.Global.no_explosion`

[Prueba](../../Audit/Reduction/Invariant.lean#L107) · [Axiomas](../axiomas.txt#L932) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Reduction.Global.no_explosion :
  ¬Audit.Reduction.Global.proof
      [Audit.Modal.Formula.atom Audit.Argument.Comparison.np,
        (Audit.Modal.Formula.atom Audit.Argument.Comparison.np).neg]
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.space)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models)

### `Audit.Reduction.Global.system`

[Prueba](../../Audit/Reduction/Invariant.lean#L113) · [Axiomas](../axiomas.txt#L933) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 53

```lean
Audit.Reduction.Global.system : Audit.Modal.System Audit.Reduction.Global.proof
```

**Citas directas** [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system) · [`Reduction.Global.no_explosion`](Reduction.md#auditreductionglobalno_explosion) · [`Reduction.Global.proof_eq`](Reduction.md#auditreductionglobalproof_eq) · [`Reduction.Global.stable`](Reduction.md#auditreductionglobalstable)

### `Audit.Reduction.Global.exchange`

[Prueba](../../Audit/Reduction/Invariant.lean#L119) · [Axiomas](../axiomas.txt#L934) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Reduction.Global.exchange {α : Type} (i j : Audit.Modal.World) (p : Audit.Modal.Formula α) :
  Audit.Reduction.Global.proof [Audit.Modal.Formula.atW i p] (Audit.Modal.Formula.atW j p)
```

**Citas directas** [`Modal.holds_at`](General.md#auditmodalholds_at) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.modal_cost`

[Prueba](../../Audit/Reduction/Invariant.lean#L128) · [Axiomas](../axiomas.txt#L935) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Reduction.Global.modal_cost {α : Type} :
  ¬Audit.Modal.DistinguishesPossibility Audit.Reduction.Global.proof
```

**Citas directas** [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.dia_value`](Reduction.md#auditreductionglobaldia_value)

### `Audit.Reduction.Global.transfer_B`

[Prueba](../../Audit/Reduction/Invariant.lean#L137) · [Axiomas](../axiomas.txt#L936) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Reduction.Global.transfer_B (c : Audit.Argument.Comparison) :
  Audit.Reduction.Global.proof [Audit.Argument.separation Audit.Modal.World.B c]
    (Audit.Argument.separation Audit.Modal.World.ordinary c)
```

**Citas directas** [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.positive_result`

[Prueba](../../Audit/Reduction/Invariant.lean#L144) · [Axiomas](../axiomas.txt#L937) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Reduction.Global.positive_result :
  Audit.Reduction.Global.proof Audit.Argument.premises Audit.Argument.goal
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.holds_conj`](General.md#auditmodalholds_conj) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous)

### `Audit.Reduction.Global.negative_result`

[Prueba](../../Audit/Reduction/Invariant.lean#L153) · [Axiomas](../axiomas.txt#L938) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 57

```lean
Audit.Reduction.Global.negative_result :
  Audit.Reduction.Global.proof Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening) · [`Reduction.Global.system`](Reduction.md#auditreductionglobalsystem) · [`Reduction.Global.transfer_B`](Reduction.md#auditreductionglobaltransfer_b)

### `Audit.Reduction.Global.article_nontrivial`

[Prueba](../../Audit/Reduction/Invariant.lean#L158) · [Axiomas](../axiomas.txt#L939) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Reduction.Global.article_nontrivial :
  ¬Audit.Reduction.Global.proof Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Global.adequate`](Reduction.md#auditreductionglobaladequate) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models)

### `Audit.Reduction.Global.not_sound_for_machines`

[Prueba](../../Audit/Reduction/Invariant.lean#L165) · [Axiomas](../axiomas.txt#L940) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 444

```lean
Audit.Reduction.Global.not_sound_for_machines :
  ¬Audit.Modal.SoundIn Audit.Reduction.Global.proof Audit.Article.concrete
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Global.exchange`](Reduction.md#auditreductionglobalexchange) · [`Results.positive_A`](General.md#auditresultspositive_a) · [`Separation.B_separates`](Separation.md#auditseparationb_separates)

### `Audit.Reduction.Global.hypothetical_reduction`

[Prueba](../../Audit/Reduction/Invariant.lean#L170) · [Axiomas](../axiomas.txt#L941) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 463

```lean
Audit.Reduction.Global.hypothetical_reduction :
  Audit.Modal.System Audit.Reduction.Global.proof ∧
    Audit.Reduction.Global.proof Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
      Audit.Reduction.Global.proof Audit.Argument.premises Audit.Argument.goal ∧
        ¬Audit.Reduction.Global.proof Audit.Argument.premises
              (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.space) ∧
          ¬Audit.Modal.DistinguishesPossibility Audit.Reduction.Global.proof ∧
            ¬Audit.Modal.SoundIn Audit.Reduction.Global.proof Audit.Article.concrete
```

**Citas directas** [`Reduction.Global.article_nontrivial`](Reduction.md#auditreductionglobalarticle_nontrivial) · [`Reduction.Global.modal_cost`](Reduction.md#auditreductionglobalmodal_cost) · [`Reduction.Global.negative_result`](Reduction.md#auditreductionglobalnegative_result) · [`Reduction.Global.not_sound_for_machines`](Reduction.md#auditreductionglobalnot_sound_for_machines) · [`Reduction.Global.positive_result`](Reduction.md#auditreductionglobalpositive_result) · [`Reduction.Global.system`](Reduction.md#auditreductionglobalsystem)

## [Audit/Reduction/Main.lean](../../Audit/Reduction/Main.lean)

### `Audit.Reduction.reports_with_sources`

[Prueba](../../Audit/Reduction/Main.lean#L21) · [Axiomas](../axiomas.txt#L942) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 501

```lean
Audit.Reduction.reports_with_sources :
  Audit.Modal.System Audit.Modal.Reports.Derives ∧
    Audit.Modal.DistinguishesPossibility Audit.Modal.Reports.Derives ∧
      Audit.Modal.Reports.Derives Audit.Argument.premises Audit.Argument.goal ∧
        Audit.Modal.Reports.Derives Audit.Argument.premises
            (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
          Audit.Modal.Reports.Derives Audit.Argument.premises Audit.Reduction.Inbox.joint ∧
            ¬Audit.Modal.Reports.Derives Audit.Argument.premises
                  (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
              Audit.Modal.SoundIn Audit.Modal.Reports.Derives Audit.Reception.received ∧
                (∀ (c : Audit.Argument.Comparison),
                    Audit.Reception.received.val Audit.QBF.A c = Audit.Modal.Value.yes ∧
                      Audit.Reception.received.val Audit.Separation.B c = Audit.Modal.Value.no ∧
                        Audit.Reception.received.val Audit.Machine.empty c = Audit.Modal.Value.both) ∧
                  ¬Audit.Modal.SoundIn Audit.Modal.Reports.Derives Audit.Article.concrete
```

**Citas directas** [`Modal.Reports.syntactic_witness`](Logic.md#auditmodalreportssyntactic_witness) · [`Reduction.Inbox.Tree.reports`](Reduction.md#auditreductioninboxtreereports) · [`Reduction.Sources.actual_reports`](Reduction.md#auditreductionsourcesactual_reports) · [`Reduction.Sources.reception_alone`](Reduction.md#auditreductionsourcesreception_alone)

### `Audit.Reduction.explicit_report`

[Prueba](../../Audit/Reduction/Main.lean#L39) · [Axiomas](../axiomas.txt#L943) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 489

```lean
Audit.Reduction.explicit_report :
  Audit.Modal.System Audit.Reduction.Inbox.Derives ∧
    Audit.Modal.DistinguishesPossibility Audit.Reduction.Inbox.Derives ∧
      (∀ (p : Audit.Argument.Statement),
          Audit.Reduction.Inbox.Derives [] (Audit.Reduction.Barrier.absence p)) ∧
        Audit.Reduction.Inbox.Derives Audit.Argument.premises Audit.Argument.goal ∧
          Audit.Reduction.Inbox.Derives Audit.Argument.premises
              (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
            Audit.Reduction.Inbox.Derives Audit.Argument.premises Audit.Reduction.Inbox.joint ∧
              ¬Audit.Reduction.Inbox.Derives Audit.Argument.premises
                    (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
                ¬Audit.Reduction.Inbox.Derives (Audit.Reduction.Inbox.joint :: Audit.Argument.premises)
                      (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
                  ¬Audit.Modal.SoundIn Audit.Reduction.Inbox.Derives Audit.Article.concrete
```

**Citas directas** [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.audit`](Reduction.md#auditreductioninboxaudit) · [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq) · [`Reduction.Inbox.modality`](Reduction.md#auditreductioninboxmodality) · [`Reduction.Inbox.no_explosion_after_delivery`](Reduction.md#auditreductioninboxno_explosion_after_delivery) · [`Reduction.Inbox.system`](Reduction.md#auditreductioninboxsystem) · [`Reduction.Inbox.without_barrier`](Reduction.md#auditreductioninboxwithout_barrier)

### `Audit.Reduction.equivalence_audit`

[Prueba](../../Audit/Reduction/Main.lean#L57) · [Axiomas](../axiomas.txt#L944) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 557

```lean
Audit.Reduction.equivalence_audit :
  (∀ (c : Audit.Argument.Comparison),
      Audit.Reduction.Denial.Derives []
          (Audit.Modal.bicond (Audit.Argument.equality Audit.Modal.World.A c)
            (Audit.Argument.equality Audit.Modal.World.ordinary c)) ∧
        ¬Audit.Reduction.Denial.Derives Audit.Argument.premises
            (Audit.Argument.equality Audit.Modal.World.ordinary c)) ∧
    (∀ (c : Audit.Argument.Comparison),
        Audit.Reduction.Equivalence.Exchange Audit.Modal.Reports.Derives Audit.Argument.premises
            (Audit.Argument.equality Audit.Modal.World.A c)
            (Audit.Argument.equality Audit.Modal.World.ordinary c) ∧
          ¬Audit.Reduction.Equivalence.Exchange Audit.Modal.Reports.Derives []
              (Audit.Argument.equality Audit.Modal.World.A c)
              (Audit.Argument.equality Audit.Modal.World.ordinary c)) ∧
      (∀ (p : Audit.Argument.Statement),
          Audit.Reduction.Equivalence.Exchange Audit.Reduction.Identification.Derives []
            (Audit.Modal.Formula.atW Audit.Modal.World.A p)
            (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p)) ∧
        Audit.Reduction.Identification.Derives Audit.Argument.premises
            (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np) ∧
          ¬Audit.Reduction.Identification.Derives Audit.Argument.premises
                (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
            ¬Audit.Modal.SoundIn Audit.Reduction.Identification.Derives Audit.Article.concrete
```

**Citas directas** [`Reduction.Equivalence.context_matters`](Reduction.md#auditreductionequivalencecontext_matters) · [`Reduction.Equivalence.material_without_transfer`](Reduction.md#auditreductionequivalencematerial_without_transfer) · [`Reduction.Identification.cost`](Reduction.md#auditreductionidentificationcost) · [`Reduction.Identification.exchange`](Reduction.md#auditreductionidentificationexchange) · [`Reduction.Identification.not_explosive`](Reduction.md#auditreductionidentificationnot_explosive) · [`Reduction.Identification.objection_at_A`](Reduction.md#auditreductionidentificationobjection_at_a)

### `Audit.Reduction.main_reduction`

[Prueba](../../Audit/Reduction/Main.lean#L74) · [Axiomas](../axiomas.txt#L945) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 495

```lean
Audit.Reduction.main_reduction :
  Audit.Machine.PWith Audit.QBF.A = Audit.Machine.NPWith Audit.QBF.A ∧
    Audit.Machine.NPWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
      ¬Audit.Machine.PWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
        ¬Audit.Machine.P (Audit.Reduction.U Audit.Separation.B) ∧
          ((Audit.Machine.P ≠ Audit.Machine.NP ↔
                ∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O ≠ Audit.Machine.NPWith O) ↔
              Audit.Machine.P = Audit.Machine.NP) ∧
            ((Audit.Machine.P = Audit.Machine.NP ↔
                  ∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O = Audit.Machine.NPWith O) ↔
                Audit.Machine.P ≠ Audit.Machine.NP) ∧
              (¬∀ (O : Audit.Machine.Oracle),
                    Audit.Machine.PWith O = Audit.Machine.NPWith O ↔ Audit.Machine.P = Audit.Machine.NP) ∧
                Audit.Modal.System Audit.Reduction.Global.proof ∧
                  Audit.Reduction.Global.proof Audit.Argument.premises
                      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
                    Audit.Reduction.Global.proof Audit.Argument.premises Audit.Argument.goal ∧
                      ¬Audit.Reduction.Global.proof Audit.Argument.premises
                            (Audit.Argument.separation Audit.Modal.World.ordinary
                              Audit.Argument.Comparison.space) ∧
                        ¬Audit.Modal.SoundIn Audit.Reduction.Global.proof Audit.Article.concrete
```

**Citas directas** [`Reduction.Global.article_nontrivial`](Reduction.md#auditreductionglobalarticle_nontrivial) · [`Reduction.Global.negative_result`](Reduction.md#auditreductionglobalnegative_result) · [`Reduction.Global.not_sound_for_machines`](Reduction.md#auditreductionglobalnot_sound_for_machines) · [`Reduction.Global.positive_result`](Reduction.md#auditreductionglobalpositive_result) · [`Reduction.Global.system`](Reduction.md#auditreductionglobalsystem) · [`Reduction.np_laws`](Reduction.md#auditreductionnp_laws) · [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p) · [`Reduction.unary_outside_P`](Reduction.md#auditreductionunary_outside_p) · [`Results.A_chain`](General.md#auditresultsa_chain)

### `Audit.Reduction.erasure_tasks`

[Prueba](../../Audit/Reduction/Main.lean#L91) · [Axiomas](../axiomas.txt#L946) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 540

```lean
Audit.Reduction.erasure_tasks :
  (∀ (k : Nat),
      Audit.Machine.NPWith (Audit.Transfer.tail Audit.Separation.B k)
          (Audit.Reduction.U Audit.Separation.B) ∧
        ¬Audit.Machine.PWith (Audit.Transfer.tail Audit.Separation.B k)
            (Audit.Reduction.U Audit.Separation.B)) ∧
    (∀ (k : Nat),
        Audit.Machine.PWith (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.SAT ∧
          Audit.Machine.PWith (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.TQBF) ∧
      ((∃ a,
            Audit.Modal.Holds Audit.Transfer.nearby Audit.Separation.B
              (Audit.Transfer.robust Audit.Transfer.Mode.np (Audit.Reduction.U Audit.Separation.B) a)) ↔
          Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)) ∧
        (Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B) → Audit.Machine.P ≠ Audit.Machine.NP) ∧
          ((∃ a,
                Audit.Modal.Holds Audit.Transfer.nearby Audit.QBF.A
                  (Audit.Transfer.robust Audit.Transfer.Mode.p Audit.QBF.SAT a)) ↔
              Audit.Machine.P = Audit.Machine.NP) ∧
            ((∃ a,
                Audit.Modal.Holds Audit.Transfer.nearby Audit.QBF.A
                  (Audit.Transfer.robust Audit.Transfer.Mode.p Audit.QBF.TQBF a)) ↔
              Audit.Machine.P = Audit.Machine.NP ∧ Audit.Machine.P = Audit.Machine.PSPACE)
```

**Citas directas** [`Reduction.unary_fixed_language`](Reduction.md#auditreductionunary_fixed_language) · [`Reduction.unary_modal_iff`](Reduction.md#auditreductionunary_modal_iff) · [`Reduction.unary_remaining`](Reduction.md#auditreductionunary_remaining) · [`Transfer.modal_A_criteria`](Transfer.md#audittransfermodal_a_criteria) · [`Transfer.tail_solutions`](Transfer.md#audittransfertail_solutions)

### `Audit.Reduction.simulation_audit`

[Prueba](../../Audit/Reduction/Main.lean#L104) · [Axiomas](../axiomas.txt#L947) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 533

```lean
Audit.Reduction.simulation_audit :
  (∃ D q,
      (∀ (O : Audit.Machine.Oracle), Audit.Reduction.CommonFacts D q O) ∧
        ∀ (c : Audit.Argument.Comparison),
          ¬Audit.Reduction.ConsequenceOf (Audit.Reduction.CommonFacts D q) (Audit.Reduction.EqualAt c) ∧
            ¬Audit.Reduction.ConsequenceOf (Audit.Reduction.CommonFacts D q) fun O =>
                ¬Audit.Reduction.EqualAt c O) ∧
    ((∃ D p, Audit.Machine.noOracle D ∧ Audit.Universal.Simulates D p Audit.Machine.empty Audit.QBF.A) ↔
        Audit.Article.ordinaryConclusion) ∧
      ((∃ D p,
          Audit.Machine.noOracle D ∧ Audit.Universal.Simulates D p Audit.Machine.empty Audit.Separation.B) →
        Audit.Machine.P ≠ Audit.Machine.NP)
```

**Citas directas** [`Reduction.common_facts_insufficient`](Reduction.md#auditreductioncommon_facts_insufficient) · [`Reduction.if_B_is_easy`](Reduction.md#auditreductionif_b_is_easy) · [`Reduction.unary_bridge_implies`](Reduction.md#auditreductionunary_bridge_implies) · [`Universal.query_free_iff`](Universal.md#audituniversalquery_free_iff) · [`Universal.simulator_A_iff`](Universal.md#audituniversalsimulator_a_iff)

### `Audit.Reduction.absence_audit`

[Prueba](../../Audit/Reduction/Main.lean#L116) · [Axiomas](../axiomas.txt#L948) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 520

```lean
Audit.Reduction.absence_audit :
  Audit.Modal.System Audit.Reduction.Denial.Derives ∧
    Audit.Modal.DistinguishesPossibility Audit.Reduction.Denial.Derives ∧
      Audit.Modal.System Audit.Reduction.Inbox.Derives ∧
        Audit.Modal.DistinguishesPossibility Audit.Reduction.Inbox.Derives ∧
          (∀ (p : Audit.Argument.Statement),
              Audit.Reduction.Denial.Derives [] (Audit.Reduction.Barrier.absence p) ∧
                Audit.Reduction.Inbox.Derives [] (Audit.Reduction.Barrier.absence p)) ∧
            Audit.Reduction.Denial.Derives Audit.Argument.premises
                (Audit.Reduction.Barrier.coexist (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
              Audit.Reduction.Inbox.Derives Audit.Argument.premises
                  (Audit.Reduction.Barrier.coexist
                    (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
                ¬Audit.Reduction.Denial.Derives Audit.Argument.premises
                      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
                  ¬Audit.Reduction.Denial.Derives Audit.Argument.premises Audit.Argument.goal ∧
                    Audit.Reduction.Inbox.Derives Audit.Argument.premises
                        (Audit.Argument.separation Audit.Modal.World.ordinary
                          Audit.Argument.Comparison.np) ∧
                      Audit.Reduction.Inbox.Derives Audit.Argument.premises Audit.Argument.goal ∧
                        ¬Audit.Reduction.Inbox.Derives Audit.Argument.premises
                              (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
                          ¬Audit.Modal.SoundIn Audit.Reduction.Denial.Derives Audit.Article.concrete ∧
                            ¬Audit.Modal.SoundIn Audit.Reduction.Inbox.Derives Audit.Article.concrete ∧
                              ¬Audit.Reduction.BoxValue Audit.Article.concrete
```

**Citas directas** [`Reduction.Denial.audit`](Reduction.md#auditreductiondenialaudit) · [`Reduction.Denial.calculus_eq`](Reduction.md#auditreductiondenialcalculus_eq) · [`Reduction.Inbox.audit`](Reduction.md#auditreductioninboxaudit) · [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq) · [`Reduction.no_concrete_box_value`](Reduction.md#auditreductionno_concrete_box_value)

### `Audit.Reduction.positive_controls`

[Prueba](../../Audit/Reduction/Main.lean#L135) · [Axiomas](../axiomas.txt#L949) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 354

```lean
Audit.Reduction.positive_controls :
  (∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O ≠ Audit.Exponential.EXPWith O) ∧
    Audit.Machine.P ≠ Audit.Exponential.EXP ∧
      (∀ (O : Audit.Machine.Oracle), Audit.Hierarchy.Separate (fun n => n) Audit.Hierarchy.square O) ∧
        Audit.Hierarchy.Separate (fun n => n) Audit.Hierarchy.square Audit.Machine.empty ∧
          ∀ (O : Audit.Machine.Oracle),
            Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.NPWith O) ∧
              Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.PSPACEWith O)
```

**Citas directas** [`Exponential.time_hierarchy`](Exp.md#auditexponentialtime_hierarchy) · [`Hierarchy.linear_little_square`](Hierarchy.md#audithierarchylinear_little_square) · [`Hierarchy.relativizes`](Hierarchy.md#audithierarchyrelativizes) · [`Hierarchy.square_constructible`](Hierarchy.md#audithierarchysquare_constructible) · [`Reduction.specialize_zero`](Reduction.md#auditreductionspecialize_zero) · [`Reduction.uniform_inclusions`](Reduction.md#auditreductionuniform_inclusions)

## [Audit/Reduction/Maps.lean](../../Audit/Reduction/Maps.lean)

### `Audit.Reduction.Maps.extension_mono`

[Prueba](../../Audit/Reduction/Maps.lean#L22) · [Axiomas](../axiomas.txt#L950) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.Maps.extension_mono {I : Type} (s t : I → Audit.Machine.Class) :
  Audit.Reduction.Maps.Monotone (Audit.Reduction.Maps.extension s t)
```

**Citas directas** [`Machine.included_trans`](General.md#auditmachineincluded_trans)

### `Audit.Reduction.Maps.interpolate`

[Prueba](../../Audit/Reduction/Maps.lean#L25) · [Axiomas](../axiomas.txt#L951) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Reduction.Maps.interpolate {I : Type} {s t : I → Audit.Machine.Class} :
  (∃ f, Audit.Reduction.Maps.Monotone f ∧ ∀ (i : I), f (s i) = t i) ↔
    ∀ (i j : I), Audit.Machine.Included (s i) (s j) → Audit.Machine.Included (t i) (t j)
```

**Citas directas** [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Reduction.Maps.extension_mono`](Reduction.md#auditreductionmapsextension_mono)

### `Audit.Reduction.Maps.endpoints`

[Prueba](../../Audit/Reduction/Maps.lean#L47) · [Axiomas](../axiomas.txt#L952) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Maps.endpoints (S : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  Audit.Article.comparisonAt S c ↔
    Audit.Machine.PWith S = Audit.Transfer.classes (Audit.Transfer.target c) S
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Maps.congruence`

[Prueba](../../Audit/Reduction/Maps.lean#L50) · [Axiomas](../axiomas.txt#L953) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Reduction.Maps.congruence {S T : Audit.Machine.Oracle} {c : Audit.Argument.Comparison}
  {f : Audit.Machine.Class → Audit.Machine.Class} (h : Audit.Reduction.Maps.Acts f S T c) :
  Audit.Article.comparisonAt S c → Audit.Article.comparisonAt T c
```

**Citas directas** [`Reduction.Maps.endpoints`](Reduction.md#auditreductionmapsendpoints)

### `Audit.Reduction.Maps.transport_iff`

[Prueba](../../Audit/Reduction/Maps.lean#L57) · [Axiomas](../axiomas.txt#L954) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 24

```lean
Audit.Reduction.Maps.transport_iff (S T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  Audit.Reduction.Maps.Transport S T c ↔ Audit.Article.comparisonAt S c → Audit.Article.comparisonAt T c
```

**Citas directas** [`Reduction.Maps.congruence`](Reduction.md#auditreductionmapscongruence) · [`Reduction.Maps.interpolate`](Reduction.md#auditreductionmapsinterpolate) · [`Transfer.comparison_inclusion`](Transfer.md#audittransfercomparison_inclusion) · [`Transfer.time_in`](Transfer.md#audittransfertime_in)

### `Audit.Reduction.Maps.mere_function`

[Prueba](../../Audit/Reduction/Maps.lean#L74) · [Axiomas](../axiomas.txt#L955) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 25

```lean
Audit.Reduction.Maps.mere_function (S T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  (∃ f, Audit.Reduction.Maps.Acts f S T c) ↔ Audit.Reduction.Maps.Transport S T c
```

**Citas directas** [`Reduction.Maps.congruence`](Reduction.md#auditreductionmapscongruence) · [`Reduction.Maps.transport_iff`](Reduction.md#auditreductionmapstransport_iff)

### `Audit.Reduction.Maps.preserves_separation`

[Prueba](../../Audit/Reduction/Maps.lean#L78) · [Axiomas](../axiomas.txt#L956) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 25

```lean
Audit.Reduction.Maps.preserves_separation {S T : Audit.Machine.Oracle} {c : Audit.Argument.Comparison}
  (h : Audit.Reduction.Maps.Transport S T c) (ht : ¬Audit.Article.comparisonAt T c) :
  ¬Audit.Article.comparisonAt S c
```

**Citas directas** [`Reduction.Maps.transport_iff`](Reduction.md#auditreductionmapstransport_iff)

### `Audit.Reduction.Maps.roundtrip`

[Prueba](../../Audit/Reduction/Maps.lean#L84) · [Axiomas](../axiomas.txt#L957) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Reduction.Maps.roundtrip {f g : Audit.Machine.Class → Audit.Machine.Class}
  {S T : Audit.Machine.Oracle} {c : Audit.Argument.Comparison} (h : Audit.Reduction.Maps.Acts f S T c)
  (k : Audit.Reduction.Maps.Acts g T S c) :
  (∀ (i : Bool), g (f (Audit.Reduction.Maps.endpoint S c i)) = Audit.Reduction.Maps.endpoint S c i) ∧
    ∀ (i : Bool), f (g (Audit.Reduction.Maps.endpoint T c i)) = Audit.Reduction.Maps.endpoint T c i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Maps.maps_iff_law`

[Prueba](../../Audit/Reduction/Maps.lean#L98) · [Axiomas](../axiomas.txt#L958) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 28

```lean
Audit.Reduction.Maps.maps_iff_law (c : Audit.Argument.Comparison) :
  ((∀ (O : Audit.Machine.Oracle), Audit.Reduction.Maps.Transport Audit.Machine.empty O c) ↔
      Audit.Reduction.EqualityLaw c) ∧
    ((∀ (O : Audit.Machine.Oracle), Audit.Reduction.Maps.Transport O Audit.Machine.empty c) ↔
      Audit.Reduction.SeparationLaw c)
```

**Citas directas** [`Reduction.Maps.transport_iff`](Reduction.md#auditreductionmapstransport_iff) · [`Reduction.all_iff_forward`](Reduction.md#auditreductionall_iff_forward) · [`Reduction.opposite_polarity_neg`](Reduction.md#auditreductionopposite_polarity_neg)

### `Audit.Reduction.Maps.direction`

[Prueba](../../Audit/Reduction/Maps.lean#L107) · [Axiomas](../axiomas.txt#L959) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 408

```lean
Audit.Reduction.Maps.direction (c : Audit.Argument.Comparison) :
  Audit.Reduction.Maps.Transport Audit.Machine.empty Audit.QBF.A c ∧
    Audit.Reduction.Maps.Transport Audit.Separation.B Audit.Machine.empty c ∧
      (Audit.Reduction.Maps.Transport Audit.QBF.A Audit.Machine.empty c ↔
          Audit.Article.comparisonAt Audit.Machine.empty c) ∧
        (Audit.Reduction.Maps.Transport Audit.Machine.empty Audit.Separation.B c ↔
            ¬Audit.Article.comparisonAt Audit.Machine.empty c) ∧
          ¬Audit.Reduction.Maps.Transport Audit.QBF.A Audit.Separation.B c
```

**Citas directas** [`Reduction.Maps.preserves_separation`](Reduction.md#auditreductionmapspreserves_separation) · [`Reduction.Maps.transport_iff`](Reduction.md#auditreductionmapstransport_iff) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reduction.Maps.no_two_way`

[Prueba](../../Audit/Reduction/Maps.lean#L119) · [Axiomas](../axiomas.txt#L960) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 415

```lean
Audit.Reduction.Maps.no_two_way (c : Audit.Argument.Comparison) :
  ¬∀ (O : Audit.Machine.Oracle),
      Audit.Reduction.Maps.Transport Audit.Machine.empty O c ∧
        Audit.Reduction.Maps.Transport O Audit.Machine.empty c
```

**Citas directas** [`Reduction.Maps.maps_iff_law`](Reduction.md#auditreductionmapsmaps_iff_law) · [`Reduction.incompatible_laws`](Reduction.md#auditreductionincompatible_laws)

### `Audit.Reduction.Maps.map_vs_program`

[Prueba](../../Audit/Reduction/Maps.lean#L127) · [Axiomas](../axiomas.txt#L961) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 530

```lean
Audit.Reduction.Maps.map_vs_program :
  Audit.Reduction.Maps.Transport Audit.Separation.B Audit.Machine.empty Audit.Argument.Comparison.np ∧
    (Audit.Reduction.Maps.Transport Audit.Machine.empty Audit.Separation.B Audit.Argument.Comparison.np ↔
        Audit.Machine.P ≠ Audit.Machine.NP) ∧
      (Audit.Reduction.Maps.Transport Audit.QBF.A Audit.Machine.empty Audit.Argument.Comparison.np ↔
          Audit.Machine.P = Audit.Machine.NP) ∧
        ((∃ D q, Audit.Universal.Simulates D q Audit.Machine.empty Audit.Separation.B) →
          Audit.Machine.P ≠ Audit.Machine.NP)
```

**Citas directas** [`Reduction.Maps.direction`](Reduction.md#auditreductionmapsdirection) · [`Reduction.if_B_is_easy`](Reduction.md#auditreductionif_b_is_easy) · [`Reduction.unary_bridge_implies`](Reduction.md#auditreductionunary_bridge_implies) · [`Universal.simulator_iff`](Universal.md#audituniversalsimulator_iff)

## [Audit/Reduction/Method.lean](../../Audit/Reduction/Method.lean)

### `Audit.Reduction.common_facts`

[Prueba](../../Audit/Reduction/Method.lean#L24) · [Axiomas](../axiomas.txt#L962) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 233

```lean
Audit.Reduction.common_facts : ∃ D q, ∀ (O : Audit.Machine.Oracle), Audit.Reduction.CommonFacts D q O
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Reduction.unary_machine`](Reduction.md#auditreductionunary_machine) · [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index) · [`Universal.decode_code`](Universal.md#audituniversaldecode_code) · [`Universal.universal_simulator`](Universal.md#audituniversaluniversal_simulator)

### `Audit.Reduction.at_zero`

[Prueba](../../Audit/Reduction/Method.lean#L33) · [Axiomas](../axiomas.txt#L963) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Reduction.at_zero {H F : Audit.Machine.Oracle → Prop} (h : Audit.Reduction.ConsequenceOf H F)
  (h0 : H Audit.Machine.empty) : F Audit.Machine.empty
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.uniform_inclusions`

[Prueba](../../Audit/Reduction/Method.lean#L36) · [Axiomas](../axiomas.txt#L964) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 158

```lean
Audit.Reduction.uniform_inclusions (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.NPWith O) ∧
    Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.PSPACEWith O)
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np)

### `Audit.Reduction.no_uniform_polarity`

[Prueba](../../Audit/Reduction/Method.lean#L40) · [Axiomas](../axiomas.txt#L965) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 399

```lean
Audit.Reduction.no_uniform_polarity {H : Audit.Machine.Oracle → Prop} (ha : H Audit.QBF.A)
  (hb : H Audit.Separation.B) (c : Audit.Argument.Comparison) :
  ¬Audit.Reduction.ConsequenceOf H (Audit.Reduction.EqualAt c) ∧
    ¬Audit.Reduction.ConsequenceOf H fun O => ¬Audit.Reduction.EqualAt c O
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reduction.common_facts_insufficient`

[Prueba](../../Audit/Reduction/Method.lean#L44) · [Axiomas](../axiomas.txt#L966) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 462

```lean
Audit.Reduction.common_facts_insufficient :
  ∃ D q,
    (∀ (O : Audit.Machine.Oracle), Audit.Reduction.CommonFacts D q O) ∧
      ∀ (c : Audit.Argument.Comparison),
        ¬Audit.Reduction.ConsequenceOf (Audit.Reduction.CommonFacts D q) (Audit.Reduction.EqualAt c) ∧
          ¬Audit.Reduction.ConsequenceOf (Audit.Reduction.CommonFacts D q) fun O =>
              ¬Audit.Reduction.EqualAt c O
```

**Citas directas** [`Reduction.common_facts`](Reduction.md#auditreductioncommon_facts) · [`Reduction.no_uniform_polarity`](Reduction.md#auditreductionno_uniform_polarity)

### `Audit.Reduction.common_facts_distinguishable`

[Prueba](../../Audit/Reduction/Method.lean#L53) · [Axiomas](../axiomas.txt#L967) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 235

```lean
Audit.Reduction.common_facts_distinguishable :
  ∃ D q,
    Audit.Reduction.CommonFacts D q Audit.Machine.empty ∧
      Audit.Reduction.CommonFacts D q Audit.Separation.B ∧
        (Audit.Machine.det [Audit.Machine.Instr.reply] Audit.Machine.empty [] 1).out =
            Option.some Bool.false ∧
          (Audit.Machine.det [Audit.Machine.Instr.reply] Audit.Separation.B [] 1).out =
            Option.some Bool.true
```

**Citas directas** [`Reduction.common_facts`](Reduction.md#auditreductioncommon_facts) · [`Separation.B_nil`](Separation.md#auditseparationb_nil)

### `Audit.Reduction.unary_bridge_implies`

[Prueba](../../Audit/Reduction/Method.lean#L65) · [Axiomas](../axiomas.txt#L968) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.unary_bridge_implies : Audit.Reduction.UnaryBridge → Audit.Machine.P ≠ Audit.Machine.NP
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.unary_zero`

[Prueba](../../Audit/Reduction/Method.lean#L68) · [Axiomas](../axiomas.txt#L969) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.unary_zero : Audit.Reduction.U Audit.Machine.empty = fun x => False
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.unary_zero_in_P`

[Prueba](../../Audit/Reduction/Method.lean#L76) · [Axiomas](../axiomas.txt#L970) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Reduction.unary_zero_in_P : Audit.Machine.P (Audit.Reduction.U Audit.Machine.empty)
```

**Citas directas** [`Compiler.Can.time_decides`](Compiler.md#auditcompilercantime_decides) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Reduction.unary_zero`](Reduction.md#auditreductionunary_zero)

### `Audit.Reduction.unary_change`

[Prueba](../../Audit/Reduction/Method.lean#L81) · [Axiomas](../axiomas.txt#L971) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 91

```lean
Audit.Reduction.unary_change :
  Audit.Reduction.U Audit.Machine.empty ≠ Audit.Reduction.U Audit.Separation.B ∧
    Audit.Machine.P (Audit.Reduction.U Audit.Machine.empty) ∧
      ¬Audit.Machine.PWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
        Audit.Machine.NPWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Reduction.unary_change.zero_unary_false`](Complementos.md#auditreductionunary_changezero_unary_false) · [`Reduction.unary_empty`](Reduction.md#auditreductionunary_empty) · [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p) · [`Reduction.unary_zero_in_P`](Reduction.md#auditreductionunary_zero_in_p) · [`Separation.B_nil`](Separation.md#auditseparationb_nil)

### `Audit.Reduction.if_B_is_easy`

[Prueba](../../Audit/Reduction/Method.lean#L88) · [Axiomas](../axiomas.txt#L972) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 251

```lean
Audit.Reduction.if_B_is_easy :
  Audit.Machine.P (Audit.Machine.language Audit.Separation.B) → Audit.Reduction.UnaryBridge
```

**Citas directas** [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p) · [`Transfer.same_zero_iff`](Transfer.md#audittransfersame_zero_iff)

### `Audit.Reduction.unary_same_program_fails`

[Prueba](../../Audit/Reduction/Method.lean#L96) · [Axiomas](../axiomas.txt#L973) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.Reduction.unary_same_program_fails :
  Audit.Machine.NTime Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) Audit.Reduction.unaryProgram
      Audit.Reduction.unaryClock ∧
    Audit.Machine.NTime Audit.Machine.empty (Audit.Reduction.U Audit.Machine.empty)
        Audit.Reduction.unaryProgram Audit.Reduction.unaryClock ∧
      ¬∃ p,
          Audit.Machine.NTime Audit.Machine.empty (Audit.Reduction.U Audit.Separation.B)
            Audit.Reduction.unaryProgram p
```

**Citas directas** [`Machine.out_unique`](General.md#auditmachineout_unique) · [`Reduction.unary_clock`](Reduction.md#auditreductionunary_clock) · [`Reduction.unary_empty`](Reduction.md#auditreductionunary_empty) · [`Reduction.unary_machine`](Reduction.md#auditreductionunary_machine) · [`Separation.B_nil`](Separation.md#auditseparationb_nil)

## [Audit/Reduction/Polarity.lean](../../Audit/Reduction/Polarity.lean)

### `Audit.Reduction.box_as_all`

[Prueba](../../Audit/Reduction/Polarity.lean#L26) · [Axiomas](../axiomas.txt#L974) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.box_as_all {W α : Type} {M : Audit.Modal.Model W α} (h : Audit.Modal.Universal M.toFrame)
  (w : W) (p : Audit.Modal.Formula α) : Audit.Modal.Holds M w p.box ↔ ∀ (v : W), Audit.Modal.Holds M v p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.dia_as_exists`

[Prueba](../../Audit/Reduction/Polarity.lean#L30) · [Axiomas](../axiomas.txt#L975) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.dia_as_exists {W α : Type} {M : Audit.Modal.Model W α} (h : Audit.Modal.Universal M.toFrame)
  (w : W) (p : Audit.Modal.Formula α) : Audit.Modal.Holds M w p.dia ↔ ∃ v, Audit.Modal.Holds M v p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.box_support_iff`

[Prueba](../../Audit/Reduction/Polarity.lean#L34) · [Axiomas](../axiomas.txt#L976) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Reduction.box_support_iff {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) :
  Audit.Reduction.BoxSupport M ↔
    ∀ (a : α) (v : W), Audit.Modal.Reports.Below (M.val (M.name Audit.Modal.World.ordinary) a) (M.val v a)
```

**Citas directas** [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval)

### `Audit.Reduction.homogeneous_iff_atoms`

[Prueba](../../Audit/Reduction/Polarity.lean#L44) · [Axiomas](../axiomas.txt#L977) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Reduction.homogeneous_iff_atoms {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) :
  Audit.Reduction.Homogeneous M ↔ ∀ (a : α) (u v : W), M.val u a = M.val v a
```

**Citas directas** [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Reduction.box_value_iff`

[Prueba](../../Audit/Reduction/Polarity.lean#L53) · [Axiomas](../axiomas.txt#L978) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Reduction.box_value_iff {W α : Type} {M : Audit.Modal.Model W α}
  (h : Audit.Modal.Universal M.toFrame) : Audit.Reduction.BoxValue M ↔ Audit.Reduction.Homogeneous M
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Reduction.concrete_laws`

[Prueba](../../Audit/Reduction/Polarity.lean#L78) · [Axiomas](../axiomas.txt#L979) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.concrete_laws (c : Audit.Argument.Comparison) :
  ((Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty (Audit.Modal.Formula.atom c) ↔
        Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty (Audit.Modal.Formula.atom c).box) ↔
      Audit.Reduction.EqualityLaw c) ∧
    ((Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty (Audit.Modal.Formula.atom c).neg ↔
        Audit.Modal.Holds Audit.Article.concrete Audit.Machine.empty (Audit.Modal.Formula.atom c).neg.box) ↔
      Audit.Reduction.SeparationLaw c)
```

**Citas directas** [`Article.concrete_universal`](General.md#auditarticleconcrete_universal) · [`Reduction.box_as_all`](Reduction.md#auditreductionbox_as_all)

### `Audit.Reduction.oneSided_box`

[Prueba](../../Audit/Reduction/Polarity.lean#L93) · [Axiomas](../axiomas.txt#L980) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Reduction.oneSided_box (b : Bool) : Audit.Reduction.BoxSupport (Audit.Reduction.oneSided b)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff)

### `Audit.Reduction.oneSided_premises`

[Prueba](../../Audit/Reduction/Polarity.lean#L101) · [Axiomas](../axiomas.txt#L981) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.oneSided_premises (b : Bool) (w : Audit.Modal.World) :
  Audit.Modal.Models (Audit.Reduction.oneSided b) w Audit.Argument.premises
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Reduction.oneSided_total`

[Prueba](../../Audit/Reduction/Polarity.lean#L105) · [Axiomas](../axiomas.txt#L982) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.oneSided_total (b : Bool) (w : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds (Audit.Reduction.oneSided b) w (Audit.Modal.Formula.atom c) ∨
    Audit.Modal.Holds (Audit.Reduction.oneSided b) w (Audit.Modal.Formula.atom c).neg
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.oneSided_not_full`

[Prueba](../../Audit/Reduction/Polarity.lean#L109) · [Axiomas](../axiomas.txt#L983) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Reduction.oneSided_not_full (b : Bool) : ¬Audit.Reduction.BoxValue (Audit.Reduction.oneSided b)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.box_value_iff`](Reduction.md#auditreductionbox_value_iff)

### `Audit.Reduction.object_countermodels`

[Prueba](../../Audit/Reduction/Polarity.lean#L119) · [Axiomas](../axiomas.txt#L984) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Reduction.object_countermodels (c : Audit.Argument.Comparison) :
  (∃ M,
      Audit.Modal.Universal M.toFrame ∧
        Audit.Reduction.BoxSupport M ∧
          Audit.Modal.Models M Audit.Modal.World.ordinary Audit.Argument.premises ∧
            Audit.Modal.Holds M Audit.Modal.World.ordinary
                (Audit.Argument.separation Audit.Modal.World.B c) ∧
              ¬Audit.Modal.Holds M Audit.Modal.World.ordinary
                  (Audit.Argument.separation Audit.Modal.World.ordinary c)) ∧
    ∃ M,
      Audit.Modal.Universal M.toFrame ∧
        Audit.Reduction.BoxSupport M ∧
          Audit.Modal.Models M Audit.Modal.World.ordinary Audit.Argument.premises ∧
            Audit.Modal.Holds M Audit.Modal.World.ordinary (Audit.Argument.equality Audit.Modal.World.A c) ∧
              ¬Audit.Modal.Holds M Audit.Modal.World.ordinary
                  (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.oneSided_box`](Reduction.md#auditreductiononesided_box) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

### `Audit.Reduction.no_concrete_box_support`

[Prueba](../../Audit/Reduction/Polarity.lean#L129) · [Axiomas](../axiomas.txt#L985) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 407

```lean
Audit.Reduction.no_concrete_box_support : ¬Audit.Reduction.BoxSupport Audit.Article.concrete
```

**Citas directas** [`Reduction.concrete_laws`](Reduction.md#auditreductionconcrete_laws) · [`Reduction.incompatible_laws`](Reduction.md#auditreductionincompatible_laws)

### `Audit.Reduction.no_concrete_box_value`

[Prueba](../../Audit/Reduction/Polarity.lean#L135) · [Axiomas](../axiomas.txt#L986) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 408

```lean
Audit.Reduction.no_concrete_box_value : ¬Audit.Reduction.BoxValue Audit.Article.concrete
```

**Citas directas** [`Reduction.no_concrete_box_support`](Reduction.md#auditreductionno_concrete_box_support)

## [Audit/Reduction/PositiveQuery.lean](../../Audit/Reduction/PositiveQuery.lean)

### `Audit.Reduction.unaryTest_spec`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L15) · [Axiomas](../axiomas.txt#L987) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Reduction.unaryTest_spec (x : Audit.Machine.Word) :
  Audit.Reduction.unaryTest x = Bool.true ↔ x = Audit.Separation.ones (List.length x)
```

**Citas directas** [`Reduction.unary_clock`](Reduction.md#auditreductionunary_clock)

### `Audit.Reduction.can_unaryTest`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L18) · [Axiomas](../axiomas.txt#L988) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 121

```lean
Audit.Reduction.can_unaryTest (O : Audit.Machine.Oracle) :
  Audit.Compiler.Can Audit.Compiler.Resource.time O Audit.Reduction.unaryTest
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length)

### `Audit.Reduction.can_nested`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L25) · [Axiomas](../axiomas.txt#L989) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 130

```lean
Audit.Reduction.can_nested {O : Audit.Machine.Oracle} {v : Audit.Machine.Word × Audit.Machine.Word → Bool}
  (hv : Audit.Compiler.Can Audit.Compiler.Resource.time O v) :
  Audit.Compiler.Can Audit.Compiler.Resource.time O (Audit.Reduction.nested v)
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.drop`](Compiler.md#auditcompilercandrop) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.take`](Compiler.md#auditcompilercantake) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Reduction.can_unaryTest`](Reduction.md#auditreductioncan_unarytest)

### `Audit.Reduction.nested_spec`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L30) · [Axiomas](../axiomas.txt#L990) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 15

```lean
Audit.Reduction.nested_spec {R : Audit.Machine.Oracle} {p : Audit.Machine.Poly}
  {v : Audit.Machine.Word × Audit.Machine.Word → Bool}
  (hv : Audit.Transfer.Certificates (Audit.Machine.language R) (fun x => p.eval (List.length x)) v) :
  Audit.Transfer.Certificates (Audit.Reduction.U R) (fun x => List.length x + p.eval (List.length x))
    (Audit.Reduction.nested v)
```

**Citas directas** [`Reduction.unary_spec`](Reduction.md#auditreductionunary_spec)

### `Audit.Reduction.positive_query`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L49) · [Axiomas](../axiomas.txt#L991) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 195

```lean
Audit.Reduction.positive_query {R O : Audit.Machine.Oracle}
  (h : Audit.Machine.NPWith O (Audit.Machine.language R)) : Audit.Machine.NPWith O (Audit.Reduction.U R)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Reduction.can_nested`](Reduction.md#auditreductioncan_nested) · [`Reduction.nested_spec`](Reduction.md#auditreductionnested_spec) · [`Transfer.NP_certificates`](Transfer.md#audittransfernp_certificates) · [`Transfer.certificate_length`](Transfer.md#audittransfercertificate_length)

### `Audit.Reduction.easier_bridge`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L55) · [Axiomas](../axiomas.txt#L992) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 238

```lean
Audit.Reduction.easier_bridge :
  Audit.Machine.NP (Audit.Machine.language Audit.Separation.B) →
    Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B) ∧ Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Reduction.positive_query`](Reduction.md#auditreductionpositive_query) · [`Reduction.unary_remaining`](Reduction.md#auditreductionunary_remaining)

### `Audit.Reduction.collapse_cost`

[Prueba](../../Audit/Reduction/PositiveQuery.lean#L58) · [Axiomas](../axiomas.txt#L993) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 239

```lean
Audit.Reduction.collapse_cost :
  Audit.Machine.P = Audit.Machine.NP →
    ¬Audit.Machine.NP (Audit.Machine.language Audit.Separation.B) ∧
      ¬Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Reduction.easier_bridge`](Reduction.md#auditreductioneasier_bridge) · [`Reduction.unary_remaining`](Reduction.md#auditreductionunary_remaining)

## [Audit/Reduction/Provenance.lean](../../Audit/Reduction/Provenance.lean)

### `Audit.Reduction.Inbox.constant_models`

[Prueba](../../Audit/Reduction/Provenance.lean#L14) · [Axiomas](../axiomas.txt#L994) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 12

```lean
Audit.Reduction.Inbox.constant_models {v : Audit.Argument.Comparison → Audit.Modal.Value}
  (ht : ∀ (a : Audit.Argument.Comparison), (v a).pos ∨ (v a).neg) :
  Audit.Reduction.Inbox.models (Audit.Reduction.Global.constant v)
```

**Citas directas** [`Reduction.Barrier.both_directions`](Reduction.md#auditreductionbarrierboth_directions) · [`Reduction.Global.constant_models`](Reduction.md#auditreductionglobalconstant_models) · [`Reduction.Inbox.common_sign`](Reduction.md#auditreductioninboxcommon_sign)

### `Audit.Reduction.Inbox.omit_models`

[Prueba](../../Audit/Reduction/Provenance.lean#L24) · [Axiomas](../axiomas.txt#L995) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Reduction.Inbox.omit_models (c : Audit.Argument.Comparison) :
  Audit.Reduction.Inbox.models (Audit.Reduction.Inbox.omitPositive c)
```

**Citas directas** [`Reduction.Inbox.constant_models`](Reduction.md#auditreductioninboxconstant_models)

### `Audit.Reduction.Inbox.needs_positive`

[Prueba](../../Audit/Reduction/Provenance.lean#L32) · [Axiomas](../axiomas.txt#L996) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 52

```lean
Audit.Reduction.Inbox.needs_positive {Γ : List Audit.Argument.Statement} (h : Γ ⊆ Audit.Argument.premises)
  (c : Audit.Argument.Comparison)
  (d : Audit.Reduction.Inbox.Derives Γ (Audit.Argument.equality Audit.Modal.World.ordinary c)) :
  Audit.Argument.equality Audit.Modal.World.A c ∈ Γ
```

**Citas directas** [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.omit_models`](Reduction.md#auditreductioninboxomit_models)

### `Audit.Reduction.Inbox.needs_negative`

[Prueba](../../Audit/Reduction/Provenance.lean#L51) · [Axiomas](../axiomas.txt#L997) · Parámetros externos 3 · De prueba 2 · Teoremas en el cierre 51

```lean
Audit.Reduction.Inbox.needs_negative {Γ : List Audit.Argument.Statement} (h : Γ ⊆ Audit.Argument.premises)
  (d :
    Audit.Reduction.Inbox.Derives Γ
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)) :
  Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np ∈ Γ
```

**Citas directas** [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.constant_models`](Reduction.md#auditreductioninboxconstant_models)

### `Audit.Reduction.Inbox.deliver_positive`

[Prueba](../../Audit/Reduction/Provenance.lean#L66) · [Axiomas](../axiomas.txt#L998) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Reduction.Inbox.deliver_positive {Γ : List Audit.Argument.Statement} {c : Audit.Argument.Comparison}
  (h : Audit.Argument.equality Audit.Modal.World.A c ∈ Γ) :
  Nonempty (Audit.Reduction.Inbox.Tree Γ (Audit.Argument.equality Audit.Modal.World.ordinary c))
```

**Citas directas** [`Reduction.Inbox.Tree.from_mem`](Reduction.md#auditreductioninboxtreefrom_mem)

### `Audit.Reduction.Inbox.deliver_negative`

[Prueba](../../Audit/Reduction/Provenance.lean#L71) · [Axiomas](../axiomas.txt#L999) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Reduction.Inbox.deliver_negative {Γ : List Audit.Argument.Statement}
  (h : Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np ∈ Γ) :
  Nonempty
    (Audit.Reduction.Inbox.Tree Γ
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np))
```

**Citas directas** [`Reduction.Inbox.Tree.from_mem`](Reduction.md#auditreductioninboxtreefrom_mem)

### `Audit.Reduction.Inbox.exact_positive`

[Prueba](../../Audit/Reduction/Provenance.lean#L76) · [Axiomas](../axiomas.txt#L1000) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 63

```lean
Audit.Reduction.Inbox.exact_positive {Γ : List Audit.Argument.Statement} (h : Γ ⊆ Audit.Argument.premises)
  (c : Audit.Argument.Comparison) :
  Audit.Reduction.Inbox.Derives Γ (Audit.Argument.equality Audit.Modal.World.ordinary c) ↔
    Audit.Argument.equality Audit.Modal.World.A c ∈ Γ
```

**Citas directas** [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau) · [`Reduction.Inbox.deliver_positive`](Reduction.md#auditreductioninboxdeliver_positive) · [`Reduction.Inbox.needs_positive`](Reduction.md#auditreductioninboxneeds_positive)

### `Audit.Reduction.Inbox.exact_negative`

[Prueba](../../Audit/Reduction/Provenance.lean#L80) · [Axiomas](../axiomas.txt#L1001) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 62

```lean
Audit.Reduction.Inbox.exact_negative {Γ : List Audit.Argument.Statement} (h : Γ ⊆ Audit.Argument.premises) :
  Audit.Reduction.Inbox.Derives Γ
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ↔
    Audit.Argument.separation Audit.Modal.World.B Audit.Argument.Comparison.np ∈ Γ
```

**Citas directas** [`Reduction.Inbox.Tree.tableau`](Reduction.md#auditreductioninboxtreetableau) · [`Reduction.Inbox.deliver_negative`](Reduction.md#auditreductioninboxdeliver_negative) · [`Reduction.Inbox.needs_negative`](Reduction.md#auditreductioninboxneeds_negative)

### `Audit.Reduction.Inbox.and_iff`

[Prueba](../../Audit/Reduction/Provenance.lean#L84) · [Axiomas](../axiomas.txt#L1002) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Reduction.Inbox.and_iff (Γ : List Audit.Argument.Statement) (p q : Audit.Argument.Statement) :
  Audit.Reduction.Inbox.Derives Γ (Audit.Modal.Formula.conj p q) ↔
    Audit.Reduction.Inbox.Derives Γ p ∧ Audit.Reduction.Inbox.Derives Γ q
```

**Citas directas** [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq)

### `Audit.Reduction.Inbox.exact_goal`

[Prueba](../../Audit/Reduction/Provenance.lean#L90) · [Axiomas](../axiomas.txt#L1003) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 66

```lean
Audit.Reduction.Inbox.exact_goal {Γ : List Audit.Argument.Statement} (h : Γ ⊆ Audit.Argument.premises) :
  Audit.Reduction.Inbox.Derives Γ Audit.Argument.goal ↔
    Audit.Argument.equality Audit.Modal.World.A Audit.Argument.Comparison.np ∈ Γ ∧
      Audit.Argument.equality Audit.Modal.World.A Audit.Argument.Comparison.space ∈ Γ
```

**Citas directas** [`Reduction.Inbox.and_iff`](Reduction.md#auditreductioninboxand_iff) · [`Reduction.Inbox.exact_positive`](Reduction.md#auditreductioninboxexact_positive)

### `Audit.Reduction.Inbox.exact_joint`

[Prueba](../../Audit/Reduction/Provenance.lean#L94) · [Axiomas](../axiomas.txt#L1004) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 70

```lean
Audit.Reduction.Inbox.exact_joint {Γ : List Audit.Argument.Statement} (h : Γ ⊆ Audit.Argument.premises) :
  Audit.Reduction.Inbox.Derives Γ Audit.Reduction.Inbox.joint ↔ Audit.Argument.premises ⊆ Γ
```

**Citas directas** [`Reduction.Inbox.and_iff`](Reduction.md#auditreductioninboxand_iff) · [`Reduction.Inbox.exact_goal`](Reduction.md#auditreductioninboxexact_goal) · [`Reduction.Inbox.exact_negative`](Reduction.md#auditreductioninboxexact_negative)

### `Audit.Reduction.Inbox.premise_cost`

[Prueba](../../Audit/Reduction/Provenance.lean#L120) · [Axiomas](../axiomas.txt#L1005) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.Inbox.premise_cost {i : Nat} {p : Audit.Argument.Statement}
  (h : Audit.Argument.premises[i]? = Option.some p) :
  [i] = Audit.Reduction.Inbox.inputs (Audit.Reduction.Global.project p) ∧ Audit.Reduction.Inbox.cost p = 0
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Inbox.provenance`

[Prueba](../../Audit/Reduction/Provenance.lean#L132) · [Axiomas](../axiomas.txt#L1006) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.Inbox.provenance {p : Audit.Argument.Statement}
  (d : Audit.Reduction.Inbox.Tree Audit.Argument.premises p) :
  d.sources = Audit.Reduction.Inbox.inputs (Audit.Reduction.Global.project p) ∧
    Audit.Reduction.Inbox.cost p ≤ d.deliveries
```

**Citas directas** [`Reduction.Inbox.premise_cost`](Reduction.md#auditreductioninboxpremise_cost)

### `Audit.Reduction.Inbox.optimal`

[Prueba](../../Audit/Reduction/Provenance.lean#L144) · [Axiomas](../axiomas.txt#L1007) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.Inbox.optimal :
  (∀ (d : Audit.Reduction.Inbox.Tree Audit.Argument.premises Audit.Argument.goal),
      d.sources = [1, 0] ∧ Audit.Reduction.Inbox.articleTree.deliveries ≤ d.deliveries) ∧
    (∀
        (d :
          Audit.Reduction.Inbox.Tree Audit.Argument.premises
            (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)),
        d.sources = [2] ∧ Audit.Reduction.Inbox.objectionTree.deliveries ≤ d.deliveries) ∧
      ∀ (d : Audit.Reduction.Inbox.Tree Audit.Argument.premises Audit.Reduction.Inbox.joint),
        d.sources = [1, 0, 2] ∧ Audit.Reduction.Inbox.jointTree.deliveries ≤ d.deliveries
```

**Citas directas** [`Reduction.Inbox.provenance`](Reduction.md#auditreductioninboxprovenance)

## [Audit/Reduction/Quantifiers.lean](../../Audit/Reduction/Quantifiers.lean)

### `Audit.Reduction.specialize_zero`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L23) · [Axiomas](../axiomas.txt#L1008) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.specialize_zero {I : Type} {F : I → Prop} (z : I) (h : ∀ (i : I), F i) : F z
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.all_iff_forward`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L25) · [Axiomas](../axiomas.txt#L1009) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.all_iff_forward {I : Type} {z : I} {F : I → Prop} :
  Audit.Reduction.AllIff z F ↔ F z → ∀ (i : I), F i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.reflect_one_iff`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L29) · [Axiomas](../axiomas.txt#L1010) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.reflect_one_iff {I : Type} {z : I} {F : I → Prop} :
  Audit.Reduction.ReflectOne z F ↔ ∀ (i : I), F i → F z
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.invariant_iff`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L32) · [Axiomas](../axiomas.txt#L1011) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.invariant_iff {I : Type} {z : I} {F : I → Prop} :
  Audit.Reduction.Invariant z F ↔ Audit.Reduction.AllIff z F ∧ Audit.Reduction.ReflectOne z F
```

**Citas directas** [`Reduction.all_iff_forward`](Reduction.md#auditreductionall_iff_forward) · [`Reduction.reflect_one_iff`](Reduction.md#auditreductionreflect_one_iff)

### `Audit.Reduction.contra_at`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L39) · [Axiomas](../axiomas.txt#L1012) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Reduction.contra_at {I : Type} {z : I} {F : I → Prop} (h : Audit.Reduction.AllIff z F) (i : I)
  (hi : ¬F i) : ¬F z
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.contra_converse`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L42) · [Axiomas](../axiomas.txt#L1013) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Reduction.contra_converse {I : Type} {z : I} {F : I → Prop}
  (h : Audit.Reduction.AllIff z fun i => ¬F i) (i : I) (hi : F i) : ¬¬F z
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.opposite_polarity`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L46) · [Axiomas](../axiomas.txt#L1014) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.opposite_polarity {I : Type} {z : I} {F : I → Prop} :
  Audit.Reduction.AllIff z F ↔ Audit.Reduction.ReflectOne z fun i => ¬F i
```

**Citas directas** [`Reduction.all_iff_forward`](Reduction.md#auditreductionall_iff_forward) · [`Reduction.contra_at`](Reduction.md#auditreductioncontra_at)

### `Audit.Reduction.opposite_polarity_neg`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L53) · [Axiomas](../axiomas.txt#L1015) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.opposite_polarity_neg {I : Type} {z : I} {F : I → Prop} :
  (Audit.Reduction.AllIff z fun i => ¬F i) ↔ Audit.Reduction.ReflectOne z F
```

**Citas directas** [`Reduction.all_iff_forward`](Reduction.md#auditreductionall_iff_forward) · [`Reduction.contra_converse`](Reduction.md#auditreductioncontra_converse)

### `Audit.Reduction.invariant_both`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L60) · [Axiomas](../axiomas.txt#L1016) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Reduction.invariant_both {I : Type} {z : I} {F : I → Prop} :
  Audit.Reduction.Invariant z F ↔ Audit.Reduction.AllIff z F ∧ Audit.Reduction.AllIff z fun i => ¬F i
```

**Citas directas** [`Reduction.invariant_iff`](Reduction.md#auditreductioninvariant_iff) · [`Reduction.opposite_polarity_neg`](Reduction.md#auditreductionopposite_polarity_neg)

### `Audit.Reduction.quantifier_countermodel`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L66) · [Axiomas](../axiomas.txt#L1017) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.quantifier_countermodel :
  ∃ F,
    (Audit.Reduction.AllIff Bool.false fun i => ¬F i) ∧
      F Bool.false ∧ ¬F Bool.true ∧ ¬Audit.Reduction.ReflectOne Bool.false fun i => ¬F i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.invalid_syllogism`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L73) · [Axiomas](../axiomas.txt#L1018) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.invalid_syllogism :
  ¬∀ (F : Bool → Prop), (Audit.Reduction.AllIff Bool.false fun i => ¬F i) → ¬F Bool.true → ¬F Bool.false
```

**Citas directas** [`Reduction.quantifier_countermodel`](Reduction.md#auditreductionquantifier_countermodel)

### `Audit.Reduction.machine_countermodel`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L83) · [Axiomas](../axiomas.txt#L1019) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.machine_countermodel :
  (Audit.Reduction.AllIff Audit.Machine.empty fun O => ¬Audit.Reduction.RejectsEmptyQuery O) ∧
    ¬Audit.Reduction.RejectsEmptyQuery Audit.Separation.B ∧
      Audit.Reduction.RejectsEmptyQuery Audit.Machine.empty
```

**Citas directas** [`Separation.B_nil`](Separation.md#auditseparationb_nil)

### `Audit.Reduction.B_reduction`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L99) · [Axiomas](../axiomas.txt#L1020) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 199

```lean
Audit.Reduction.B_reduction (c : Audit.Argument.Comparison) :
  Audit.Reduction.EqualityLaw c → ¬Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Reduction.contra_at`](Reduction.md#auditreductioncontra_at) · [`Results.negative_B`](General.md#auditresultsnegative_b)

### `Audit.Reduction.A_reduction`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L104) · [Axiomas](../axiomas.txt#L1021) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 362

```lean
Audit.Reduction.A_reduction (c : Audit.Argument.Comparison) :
  Audit.Reduction.SeparationLaw c → ¬¬Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Reduction.contra_converse`](Reduction.md#auditreductioncontra_converse) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reduction.universal_results_fail`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L108) · [Axiomas](../axiomas.txt#L1022) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 399

```lean
Audit.Reduction.universal_results_fail (c : Audit.Argument.Comparison) :
  (¬∀ (O : Audit.Machine.Oracle), Audit.Article.comparisonAt O c) ∧
    ¬∀ (O : Audit.Machine.Oracle), ¬Audit.Article.comparisonAt O c
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Reduction.equality_law_iff`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L114) · [Axiomas](../axiomas.txt#L1023) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 200

```lean
Audit.Reduction.equality_law_iff (c : Audit.Argument.Comparison) :
  Audit.Reduction.EqualityLaw c ↔ ¬Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Reduction.B_reduction`](Reduction.md#auditreductionb_reduction)

### `Audit.Reduction.separation_law_iff`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L118) · [Axiomas](../axiomas.txt#L1024) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 363

```lean
Audit.Reduction.separation_law_iff (c : Audit.Argument.Comparison) :
  Audit.Reduction.SeparationLaw c ↔ Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Reduction.A_reduction`](Reduction.md#auditreductiona_reduction)

### `Audit.Reduction.absolute_impossible`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L123) · [Axiomas](../axiomas.txt#L1025) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 400

```lean
Audit.Reduction.absolute_impossible (c : Audit.Argument.Comparison) : ¬Audit.Reduction.AbsoluteLaw c
```

**Citas directas** [`Results.no_uniform_transfer`](General.md#auditresultsno_uniform_transfer)

### `Audit.Reduction.incompatible_laws`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L126) · [Axiomas](../axiomas.txt#L1026) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 403

```lean
Audit.Reduction.incompatible_laws (c : Audit.Argument.Comparison) :
  ¬(Audit.Reduction.EqualityLaw c ∧ Audit.Reduction.SeparationLaw c)
```

**Citas directas** [`Reduction.A_reduction`](Reduction.md#auditreductiona_reduction) · [`Reduction.B_reduction`](Reduction.md#auditreductionb_reduction)

### `Audit.Reduction.written_step_iff`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L131) · [Axiomas](../axiomas.txt#L1027) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 402

```lean
Audit.Reduction.written_step_iff (c : Audit.Argument.Comparison) :
  Audit.Reduction.SeparationLaw c →
      ¬Audit.Article.comparisonAt Audit.Separation.B c → ¬Audit.Article.comparisonAt Audit.Machine.empty c ↔
    ¬Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Reduction.separation_law_iff`](Reduction.md#auditreductionseparation_law_iff) · [`Results.negative_B`](General.md#auditresultsnegative_b)

### `Audit.Reduction.np_laws`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L136) · [Axiomas](../axiomas.txt#L1028) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 407

```lean
Audit.Reduction.np_laws :
  ((Audit.Machine.P = Audit.Machine.NP ↔
        ∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O = Audit.Machine.NPWith O) ↔
      Audit.Machine.P ≠ Audit.Machine.NP) ∧
    ((Audit.Machine.P ≠ Audit.Machine.NP ↔
          ∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O ≠ Audit.Machine.NPWith O) ↔
        Audit.Machine.P = Audit.Machine.NP) ∧
      ¬∀ (O : Audit.Machine.Oracle),
          Audit.Machine.PWith O = Audit.Machine.NPWith O ↔ Audit.Machine.P = Audit.Machine.NP
```

**Citas directas** [`Reduction.absolute_impossible`](Reduction.md#auditreductionabsolute_impossible) · [`Reduction.equality_law_iff`](Reduction.md#auditreductionequality_law_iff) · [`Reduction.separation_law_iff`](Reduction.md#auditreductionseparation_law_iff)

### `Audit.Reduction.space_laws`

[Prueba](../../Audit/Reduction/Quantifiers.lean#L142) · [Axiomas](../axiomas.txt#L1029) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 407

```lean
Audit.Reduction.space_laws :
  ((Audit.Machine.P = Audit.Machine.PSPACE ↔
        ∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O = Audit.Machine.PSPACEWith O) ↔
      Audit.Machine.P ≠ Audit.Machine.PSPACE) ∧
    ((Audit.Machine.P ≠ Audit.Machine.PSPACE ↔
          ∀ (O : Audit.Machine.Oracle), Audit.Machine.PWith O ≠ Audit.Machine.PSPACEWith O) ↔
        Audit.Machine.P = Audit.Machine.PSPACE) ∧
      ¬∀ (O : Audit.Machine.Oracle),
          Audit.Machine.PWith O = Audit.Machine.PSPACEWith O ↔ Audit.Machine.P = Audit.Machine.PSPACE
```

**Citas directas** [`Reduction.absolute_impossible`](Reduction.md#auditreductionabsolute_impossible) · [`Reduction.equality_law_iff`](Reduction.md#auditreductionequality_law_iff) · [`Reduction.separation_law_iff`](Reduction.md#auditreductionseparation_law_iff)

## [Audit/Reduction/Reception.lean](../../Audit/Reduction/Reception.lean)

### `Audit.Reduction.Inbox.common_sign`

[Prueba](../../Audit/Reduction/Reception.lean#L14) · [Axiomas](../axiomas.txt#L1030) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Reduction.Inbox.common_sign {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) :
  (∀ (w : W) (p : Audit.Modal.Formula α), Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p)) ↔
    ∀ (a : α), (∀ (v : W), (M.val v a).neg) ∨ ∀ (u : W), (M.val u a).pos
```

**Citas directas** [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff)

### `Audit.Reduction.Inbox.stable`

[Prueba](../../Audit/Reduction/Reception.lean#L52) · [Axiomas](../axiomas.txt#L1031) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Reduction.Inbox.stable {α : Type} : Audit.Modal.Stable fun {U} => Audit.Reduction.Inbox.models
```

**Citas directas** [`Modal.Reports.stable`](Modal.md#auditmodalreportsstable) · [`Modal.eval_subst`](General.md#auditmodaleval_subst)

### `Audit.Reduction.Inbox.example_models`

[Prueba](../../Audit/Reduction/Reception.lean#L64) · [Axiomas](../axiomas.txt#L1032) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Reduction.Inbox.example_models : Audit.Reduction.Inbox.models Audit.Reduction.Inbox.exampleFrame
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Reduction.Inbox.common_sign`](Reduction.md#auditreductioninboxcommon_sign)

### `Audit.Reduction.Inbox.example_premises`

[Prueba](../../Audit/Reduction/Reception.lean#L78) · [Axiomas](../axiomas.txt#L1033) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.Inbox.example_premises (w : Audit.Modal.World) :
  Audit.Modal.Models Audit.Reduction.Inbox.exampleFrame w Audit.Argument.premises
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Reduction.Inbox.system`

[Prueba](../../Audit/Reduction/Reception.lean#L82) · [Axiomas](../axiomas.txt#L1034) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 18

```lean
Audit.Reduction.Inbox.system : Audit.Modal.System Audit.Reduction.Inbox.consequence
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models) · [`Reduction.Inbox.stable`](Reduction.md#auditreductioninboxstable)

### `Audit.Reduction.Inbox.modality`

[Prueba](../../Audit/Reduction/Reception.lean#L88) · [Axiomas](../axiomas.txt#L1035) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Reduction.Inbox.modality : Audit.Modal.DistinguishesPossibility Audit.Reduction.Inbox.consequence
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models)

### `Audit.Reduction.Inbox.without_barrier`

[Prueba](../../Audit/Reduction/Reception.lean#L93) · [Axiomas](../axiomas.txt#L1036) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Inbox.without_barrier {α : Type} (p : Audit.Modal.Formula α) :
  Audit.Reduction.Inbox.consequence [] (Audit.Reduction.Barrier.absence p)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Inbox.receive`

[Prueba](../../Audit/Reduction/Reception.lean#L96) · [Axiomas](../axiomas.txt#L1037) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Reduction.Inbox.receive {α : Type} (i : Audit.Modal.World) (p : Audit.Modal.Formula α) :
  Audit.Reduction.Inbox.consequence [Audit.Modal.Formula.atW i p]
    (Audit.Modal.Formula.atW Audit.Modal.World.ordinary p)
```

**Citas directas** [`Modal.Reports.transfer`](Modal.md#auditmodalreportstransfer)

### `Audit.Reduction.Inbox.no_uniform_forward`

[Prueba](../../Audit/Reduction/Reception.lean#L100) · [Axiomas](../axiomas.txt#L1038) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Reduction.Inbox.no_uniform_forward :
  ¬Audit.Reduction.Inbox.consequence
      [Audit.Argument.equality Audit.Modal.World.ordinary Audit.Argument.Comparison.np]
      (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models)

### `Audit.Reduction.Inbox.audit`

[Prueba](../../Audit/Reduction/Reception.lean#L103) · [Axiomas](../axiomas.txt#L1039) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 443

```lean
Audit.Reduction.Inbox.audit :
  Audit.Modal.System Audit.Reduction.Inbox.consequence ∧
    Audit.Modal.DistinguishesPossibility Audit.Reduction.Inbox.consequence ∧
      (∀ (p : Audit.Argument.Statement),
          Audit.Reduction.Inbox.consequence [] (Audit.Reduction.Barrier.absence p)) ∧
        Audit.Reduction.Inbox.consequence Audit.Argument.premises
            (Audit.Reduction.Barrier.coexist (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
          Audit.Reduction.Inbox.consequence Audit.Argument.premises Audit.Argument.goal ∧
            Audit.Reduction.Inbox.consequence Audit.Argument.premises
                (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
              ¬Audit.Reduction.Inbox.consequence Audit.Argument.premises
                    (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np) ∧
                ¬Audit.Reduction.Inbox.consequence Audit.Argument.premises
                      (Audit.Argument.separation Audit.Modal.World.ordinary
                        Audit.Argument.Comparison.space) ∧
                  ¬Audit.Modal.SoundIn Audit.Reduction.Inbox.consequence Audit.Article.concrete
```

**Citas directas** [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reception.article_received`](General.md#auditreceptionarticle_received) · [`Reception.objection_received`](General.md#auditreceptionobjection_received) · [`Reduction.Barrier.actual`](Reduction.md#auditreductionbarrieractual) · [`Reduction.Barrier.forced`](Reduction.md#auditreductionbarrierforced) · [`Reduction.Inbox.example_models`](Reduction.md#auditreductioninboxexample_models) · [`Reduction.Inbox.example_premises`](Reduction.md#auditreductioninboxexample_premises) · [`Reduction.Inbox.modality`](Reduction.md#auditreductioninboxmodality) · [`Reduction.Inbox.system`](Reduction.md#auditreductioninboxsystem) · [`Reduction.Inbox.without_barrier`](Reduction.md#auditreductioninboxwithout_barrier)

## [Audit/Reduction/Repair.lean](../../Audit/Reduction/Repair.lean)

### `Audit.Reduction.signed_contra`

[Prueba](../../Audit/Reduction/Repair.lean#L20) · [Axiomas](../axiomas.txt#L1040) · Parámetros externos 10 · De prueba 4 · Teoremas en el cierre 0

```lean
Audit.Reduction.signed_contra {W α : Type} {M : Audit.Modal.Model W α} {u z : W} {p : Audit.Modal.Formula α}
  (forward : Audit.Modal.Holds M z p → Audit.Modal.Holds M u p) (source : Audit.Reduction.Consistent M u p)
  (base : Audit.Reduction.Total M z p) (hn : Audit.Modal.Against M u p) : Audit.Modal.Against M z p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.signed_dual`

[Prueba](../../Audit/Reduction/Repair.lean#L25) · [Axiomas](../axiomas.txt#L1041) · Parámetros externos 10 · De prueba 4 · Teoremas en el cierre 0

```lean
Audit.Reduction.signed_dual {W α : Type} {M : Audit.Modal.Model W α} {u z : W} {p : Audit.Modal.Formula α}
  (forward : Audit.Modal.Against M z p → Audit.Modal.Against M u p)
  (source : Audit.Reduction.Consistent M u p) (base : Audit.Reduction.Total M z p)
  (hp : Audit.Modal.Holds M u p) : Audit.Modal.Holds M z p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.repair_from_B`

[Prueba](../../Audit/Reduction/Repair.lean#L30) · [Axiomas](../axiomas.txt#L1042) · Parámetros externos 9 · De prueba 5 · Teoremas en el cierre 1

```lean
Audit.Reduction.repair_from_B {W : Type} {N : Audit.Modal.Model W Audit.Argument.Comparison}
  (c : Audit.Argument.Comparison) (hu : Audit.Modal.Universal N.toFrame)
  (law :
    Audit.Modal.Holds N (N.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom c) →
      Audit.Modal.Holds N (N.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom c).box)
  (hb : Audit.Reduction.Consistent N (N.name Audit.Modal.World.B) (Audit.Modal.Formula.atom c))
  (hz : Audit.Reduction.Total N (N.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom c)) (w : W) :
  Audit.Modal.Holds N w (Audit.Argument.separation Audit.Modal.World.B c) →
    Audit.Modal.Holds N w (Audit.Argument.separation Audit.Modal.World.ordinary c)
```

**Citas directas** [`Reduction.signed_contra`](Reduction.md#auditreductionsigned_contra)

### `Audit.Reduction.repair_from_A`

[Prueba](../../Audit/Reduction/Repair.lean#L38) · [Axiomas](../axiomas.txt#L1043) · Parámetros externos 9 · De prueba 5 · Teoremas en el cierre 1

```lean
Audit.Reduction.repair_from_A {W : Type} {N : Audit.Modal.Model W Audit.Argument.Comparison}
  (c : Audit.Argument.Comparison) (hu : Audit.Modal.Universal N.toFrame)
  (law :
    Audit.Modal.Holds N (N.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom c).neg →
      Audit.Modal.Holds N (N.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom c).neg.box)
  (ha : Audit.Reduction.Consistent N (N.name Audit.Modal.World.A) (Audit.Modal.Formula.atom c))
  (hz : Audit.Reduction.Total N (N.name Audit.Modal.World.ordinary) (Audit.Modal.Formula.atom c)) (w : W) :
  Audit.Modal.Holds N w (Audit.Argument.equality Audit.Modal.World.A c) →
    Audit.Modal.Holds N w (Audit.Argument.equality Audit.Modal.World.ordinary c)
```

**Citas directas** [`Reduction.signed_dual`](Reduction.md#auditreductionsigned_dual)

### `Audit.Reduction.forced_gap`

[Prueba](../../Audit/Reduction/Repair.lean#L49) · [Axiomas](../axiomas.txt#L1044) · Parámetros externos 8 · De prueba 5 · Teoremas en el cierre 3

```lean
Audit.Reduction.forced_gap {W : Type} {N : Audit.Modal.Model W Audit.Argument.Comparison}
  (hu : Audit.Modal.Universal N.toFrame) (law : Audit.Reduction.BoxSupport N)
  (ha :
    Audit.Reduction.Consistent N (N.name Audit.Modal.World.A)
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
  (hb :
    Audit.Reduction.Consistent N (N.name Audit.Modal.World.B)
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
  {w : W} (hp : Audit.Modal.Models N w Audit.Argument.premises) :
  Audit.Modal.eval N (N.name Audit.Modal.World.ordinary)
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.np) =
    Audit.Modal.Value.neither
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.Value.neither_iff`](General.md#auditmodalvalueneither_iff)

### `Audit.Reduction.gap_possible`

[Prueba](../../Audit/Reduction/Repair.lean#L61) · [Axiomas](../axiomas.txt#L1045) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Reduction.gap_possible :
  Audit.Reduction.BoxSupport Audit.Reduction.gapModel ∧
    Audit.Modal.Models Audit.Reduction.gapModel Audit.Modal.World.ordinary Audit.Argument.premises ∧
      Audit.Reduction.Consistent Audit.Reduction.gapModel Audit.Modal.World.A
          (Audit.Modal.Formula.atom Audit.Argument.Comparison.np) ∧
        Audit.Reduction.Consistent Audit.Reduction.gapModel Audit.Modal.World.B
            (Audit.Modal.Formula.atom Audit.Argument.Comparison.np) ∧
          Audit.Modal.eval Audit.Reduction.gapModel Audit.Modal.World.ordinary
              (Audit.Modal.Formula.atom Audit.Argument.Comparison.np) =
            Audit.Modal.Value.neither
```

**Citas directas** [`Argument.free_ground`](General.md#auditargumentfree_ground) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff)

### `Audit.Reduction.designated_laws`

[Prueba](../../Audit/Reduction/Repair.lean#L74) · [Axiomas](../axiomas.txt#L1046) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Reduction.designated_laws (b : Bool) (w : Audit.Modal.World) (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds (Audit.Reduction.oneSided b) w
      (Audit.Reduction.materialLaw (Audit.Modal.Formula.atom c)) ∧
    Audit.Modal.Holds (Audit.Reduction.oneSided b) w
      (Audit.Reduction.materialLaw (Audit.Modal.Formula.atom c).neg)
```

**Citas directas** [`Reduction.oneSided_box`](Reduction.md#auditreductiononesided_box) · [`Reduction.oneSided_total`](Reduction.md#auditreductiononesided_total)

### `Audit.Reduction.material_no_transfer`

[Prueba](../../Audit/Reduction/Repair.lean#L87) · [Axiomas](../axiomas.txt#L1047) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 10

```lean
Audit.Reduction.material_no_transfer (c : Audit.Argument.Comparison) :
  ¬Audit.Modal.Entails
      (Audit.Reduction.materialLaw (Audit.Modal.Formula.atom c) ::
        Audit.Reduction.materialLaw (Audit.Modal.Formula.atom c).neg :: Audit.Argument.premises)
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Reduction.designated_laws`](Reduction.md#auditreductiondesignated_laws) · [`Reduction.oneSided_premises`](Reduction.md#auditreductiononesided_premises)

## [Audit/Reduction/Sources.lean](../../Audit/Reduction/Sources.lean)

### `Audit.Reduction.Sources.existential_iff`

[Prueba](../../Audit/Reduction/Sources.lean#L18) · [Axiomas](../axiomas.txt#L1048) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 11

```lean
Audit.Reduction.Sources.existential_iff {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Reduction.Sources.ExistentialLaw M ↔ Audit.Modal.Reports.generated M
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Inbox.delivery_iff`](Reduction.md#auditreductioninboxdelivery_iff) · [`Reduction.dia_as_exists`](Reduction.md#auditreductiondia_as_exists)

### `Audit.Reduction.Sources.additional_sign`

[Prueba](../../Audit/Reduction/Sources.lean#L33) · [Axiomas](../axiomas.txt#L1049) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Reduction.Sources.additional_sign {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (w : W) (p : Audit.Modal.Formula α) :
  Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p) →
    Audit.Modal.Holds M w (Audit.Reduction.Sources.extra p)
```

**Citas directas** [`Reduction.Barrier.absence_iff`](Reduction.md#auditreductionbarrierabsence_iff)

### `Audit.Reduction.Sources.one_source_both`

[Prueba](../../Audit/Reduction/Sources.lean#L40) · [Axiomas](../axiomas.txt#L1050) · Parámetros externos 9 · De prueba 4 · Teoremas en el cierre 4

```lean
Audit.Reduction.Sources.one_source_both {W α : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (w : W) (p : Audit.Modal.Formula α)
  (ha : Audit.Modal.Holds M (M.name Audit.Modal.World.A) p)
  (hb : Audit.Modal.Against M (M.name Audit.Modal.World.B) p)
  (h : Audit.Modal.Holds M w (Audit.Reduction.Barrier.absence p)) :
  Audit.Modal.eval M (M.name Audit.Modal.World.A) p = Audit.Modal.Value.both ∨
    Audit.Modal.eval M (M.name Audit.Modal.World.B) p = Audit.Modal.Value.both
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Reduction.Sources.additional_sign`](Reduction.md#auditreductionsourcesadditional_sign)

### `Audit.Reduction.Sources.in_inbox`

[Prueba](../../Audit/Reduction/Sources.lean#L48) · [Axiomas](../axiomas.txt#L1051) · Parámetros externos 6 · De prueba 3 · Teoremas en el cierre 5

```lean
Audit.Reduction.Sources.in_inbox {W : Type} {N : Audit.Modal.Model W Audit.Argument.Comparison} {w : W}
  (hn : Audit.Reduction.Inbox.models N) (hm : Audit.Modal.Models N w Audit.Argument.premises)
  (h : ¬Audit.Modal.Holds N w (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)) :
  N.val (N.name Audit.Modal.World.A) Audit.Argument.Comparison.np = Audit.Modal.Value.both
```

**Citas directas** [`Argument.choose_equality`](General.md#auditargumentchoose_equality) · [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Reduction.Sources.additional_sign`](Reduction.md#auditreductionsourcesadditional_sign)

### `Audit.Reduction.Sources.extra_inbox`

[Prueba](../../Audit/Reduction/Sources.lean#L55) · [Axiomas](../axiomas.txt#L1052) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Reduction.Sources.extra_inbox (p : Audit.Argument.Statement) :
  Audit.Reduction.Inbox.Derives [] (Audit.Reduction.Sources.extra p)
```

**Citas directas** [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Sources.additional_sign`](Reduction.md#auditreductionsourcesadditional_sign)

### `Audit.Reduction.Sources.high_model`

[Prueba](../../Audit/Reduction/Sources.lean#L65) · [Axiomas](../axiomas.txt#L1053) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Reduction.Sources.high_model :
  Audit.Reduction.Inbox.models Audit.Reduction.Sources.high ∧
    Audit.Modal.Models Audit.Reduction.Sources.high Audit.Modal.World.ordinary Audit.Argument.premises
```

**Citas directas** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Inbox.common_sign`](Reduction.md#auditreductioninboxcommon_sign)

### `Audit.Reduction.Sources.disjunction_only`

[Prueba](../../Audit/Reduction/Sources.lean#L77) · [Axiomas](../axiomas.txt#L1054) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 59

```lean
Audit.Reduction.Sources.disjunction_only :
  Audit.Reduction.Inbox.Derives Audit.Argument.premises
      (Audit.Reduction.Sources.extra (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
    ¬Audit.Reduction.Inbox.Derives Audit.Argument.premises
          (Audit.Argument.separation Audit.Modal.World.A Audit.Argument.Comparison.np) ∧
      ¬Audit.Reduction.Inbox.Derives Audit.Argument.premises
          (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Citas directas** [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy) · [`Reduction.Inbox.no_explosion_after_delivery`](Reduction.md#auditreductioninboxno_explosion_after_delivery) · [`Reduction.Sources.additional_sign`](Reduction.md#auditreductionsourcesadditional_sign) · [`Reduction.Sources.high_model`](Reduction.md#auditreductionsourceshigh_model)

### `Audit.Reduction.Sources.actual_reports`

[Prueba](../../Audit/Reduction/Sources.lean#L86) · [Axiomas](../axiomas.txt#L1055) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 465

```lean
Audit.Reduction.Sources.actual_reports (c : Audit.Argument.Comparison) (O : Audit.Machine.Oracle) :
  Audit.Reduction.Sources.ExistentialLaw Audit.Reception.received ∧
    Audit.Modal.Holds Audit.Reception.received O Audit.Reduction.Inbox.joint ∧
      Audit.Reception.received.val Audit.Machine.empty c = Audit.Modal.Value.both ∧
        Audit.Reception.received.val Audit.QBF.A c = Audit.Modal.Value.yes ∧
          Audit.Reception.received.val Audit.Separation.B c = Audit.Modal.Value.no ∧
            ¬Audit.Modal.Holds Audit.Reception.received O
                  (Audit.Reduction.Sources.extra (Audit.Modal.Formula.atom c)) ∧
              ¬Audit.Modal.Holds Audit.Reception.received O
                  (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom c))
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Reception.generated`](General.md#auditreceptiongenerated) · [`Reception.premises_received`](General.md#auditreceptionpremises_received) · [`Reception.received_both`](General.md#auditreceptionreceived_both) · [`Reception.sources`](General.md#auditreceptionsources) · [`Reduction.Inbox.Tree.reports`](Reduction.md#auditreductioninboxtreereports) · [`Reduction.Sources.additional_sign`](Reduction.md#auditreductionsourcesadditional_sign) · [`Reduction.Sources.existential_iff`](Reduction.md#auditreductionsourcesexistential_iff)

### `Audit.Reduction.Sources.reception_alone`

[Prueba](../../Audit/Reduction/Sources.lean#L104) · [Axiomas](../axiomas.txt#L1056) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 470

```lean
Audit.Reduction.Sources.reception_alone :
  Audit.Modal.SoundIn Audit.Modal.Reports.Derives Audit.Reception.received ∧
    ¬Audit.Modal.SoundIn Audit.Reduction.Inbox.Derives Audit.Reception.received ∧
      ¬Audit.Modal.Reports.Derives Audit.Argument.premises
            (Audit.Reduction.Sources.extra (Audit.Modal.Formula.atom Audit.Argument.Comparison.np)) ∧
        ¬Audit.Modal.Reports.Derives Audit.Argument.premises
            (Audit.Reduction.Barrier.absence (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reception.generated`](General.md#auditreceptiongenerated) · [`Reception.premises_received`](General.md#auditreceptionpremises_received) · [`Reduction.Sources.actual_reports`](Reduction.md#auditreductionsourcesactual_reports) · [`Reduction.Sources.extra_inbox`](Reduction.md#auditreductionsourcesextra_inbox)

## [Audit/Reduction/Steps.lean](../../Audit/Reduction/Steps.lean)

### `Audit.Reduction.Inbox.delivery_iff`

[Prueba](../../Audit/Reduction/Steps.lean#L19) · [Axiomas](../axiomas.txt#L1057) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 9

```lean
Audit.Reduction.Inbox.delivery_iff {α W : Type} {M : Audit.Modal.Model W α}
  (hu : Audit.Modal.Universal M.toFrame) (hd : Audit.Modal.Pool.Distinct M.toFrame) :
  Audit.Reduction.Inbox.Delivery M ↔ Audit.Modal.Reports.generated M
```

**Citas directas** [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.Reports.possible_to_report`](Modal.md#auditmodalreportspossible_to_report) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Reduction.Inbox.Tree.sound`

[Prueba](../../Audit/Reduction/Steps.lean#L56) · [Axiomas](../axiomas.txt#L1058) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Reduction.Inbox.Tree.sound {α W : Type} {M : Audit.Modal.Model W α} {Γ : List (Audit.Modal.Formula α)}
  {p : Audit.Modal.Formula α} (d : Audit.Reduction.Inbox.Tree Γ p) (hu : Audit.Modal.Universal M.toFrame)
  (hr : 0 < d.deliveries → Audit.Reduction.Inbox.Delivery M) : Audit.Modal.ValidIn M Γ p
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Modal.name_to_dia`](Modal.md#auditmodalname_to_dia)

### `Audit.Reduction.Inbox.Tree.reports`

[Prueba](../../Audit/Reduction/Steps.lean#L70) · [Axiomas](../axiomas.txt#L1059) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 46

```lean
Audit.Reduction.Inbox.Tree.reports {α : Type} {Γ : List (Audit.Modal.Formula α)} {p : Audit.Modal.Formula α}
  (d : Audit.Reduction.Inbox.Tree Γ p) : Audit.Modal.Reports.Derives Γ p
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Reduction.Inbox.Tree.sound`](Reduction.md#auditreductioninboxtreesound) · [`Reduction.Inbox.delivery_iff`](Reduction.md#auditreductioninboxdelivery_iff)

### `Audit.Reduction.Inbox.Tree.tableau`

[Prueba](../../Audit/Reduction/Steps.lean#L75) · [Axiomas](../axiomas.txt#L1060) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 51

```lean
Audit.Reduction.Inbox.Tree.tableau {Δ : List Audit.Argument.Statement} {q : Audit.Argument.Statement}
  (d : Audit.Reduction.Inbox.Tree Δ q) : Audit.Reduction.Inbox.Derives Δ q
```

**Citas directas** [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Reduction.Inbox.Tree.reports`](Reduction.md#auditreductioninboxtreereports) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Reduction.Inbox.Tree.from_mem`

[Prueba](../../Audit/Reduction/Steps.lean#L80) · [Axiomas](../axiomas.txt#L1061) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Reduction.Inbox.Tree.from_mem {α : Type} {Γ : List (Audit.Modal.Formula α)}
  {p : Audit.Modal.Formula α} (h : p ∈ Γ) : Nonempty (Audit.Reduction.Inbox.Tree Γ p)
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Reduction/Unary.lean](../../Audit/Reduction/Unary.lean)

### `Audit.Reduction.unary_spec`

[Prueba](../../Audit/Reduction/Unary.lean#L11) · [Axiomas](../axiomas.txt#L1062) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Reduction.unary_spec (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  Audit.Reduction.U O x ↔ x = Audit.Separation.ones (List.length x) ∧ Audit.Separation.ExistsLength O x
```

**Citas directas** [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Reduction.unary_ones`

[Prueba](../../Audit/Reduction/Unary.lean#L19) · [Axiomas](../axiomas.txt#L1063) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.unary_ones (O : Audit.Machine.Oracle) (n : Nat) :
  Audit.Reduction.U O (Audit.Separation.ones n) ↔ ∃ w, List.length w = n ∧ O w = Bool.true
```

**Citas directas** [`Reduction.unary_spec`](Reduction.md#auditreductionunary_spec) · [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Reduction.unary_empty`

[Prueba](../../Audit/Reduction/Unary.lean#L23) · [Axiomas](../axiomas.txt#L1064) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Reduction.unary_empty (O : Audit.Machine.Oracle) : Audit.Reduction.U O [] ↔ O [] = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.unary_take`

[Prueba](../../Audit/Reduction/Unary.lean#L31) · [Axiomas](../axiomas.txt#L1065) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.unary_take (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word) (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Reduction.unaryProgram O r { pc := 0, x := Bool.true :: x, y := y } 3 =
    { pc := 0, x := x, y := r 1 :: y }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.unary_collect`

[Prueba](../../Audit/Reduction/Unary.lean#L36) · [Axiomas](../axiomas.txt#L1066) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Reduction.unary_collect (O : Audit.Machine.Oracle) (n : Nat) (y : Audit.Machine.Word)
  (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Reduction.unaryProgram O r { pc := 0, x := Audit.Separation.ones n, y := y }
      (3 * n + 1) =
    { pc := 4, x := [], y := List.reverse (Audit.Separation.guesses (Audit.Separation.ones n) r) ++ y }
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add) · [`Reduction.unary_take`](Reduction.md#auditreductionunary_take)

### `Audit.Reduction.unary_restore`

[Prueba](../../Audit/Reduction/Unary.lean#L47) · [Axiomas](../axiomas.txt#L1067) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.unary_restore (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word)
  (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Reduction.unaryProgram O r { pc := 4, x := x, y := y } (2 * List.length y + 1) =
    { pc := 7, x := List.reverse y ++ x, y := [] }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.unary_query`

[Prueba](../../Audit/Reduction/Unary.lean#L56) · [Axiomas](../axiomas.txt#L1068) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Reduction.unary_query (O : Audit.Machine.Oracle) (n : Nat) (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Reduction.unaryProgram O r (Audit.Machine.start (Audit.Separation.ones n))
      (5 * n + 2) =
    { pc := 7, x := Audit.Separation.guesses (Audit.Separation.ones n) r, y := [] }
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add) · [`Reduction.unary_collect`](Reduction.md#auditreductionunary_collect) · [`Reduction.unary_restore`](Reduction.md#auditreductionunary_restore) · [`Separation.guesses_length`](Separation.md#auditseparationguesses_length) · [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Reduction.unary_output`

[Prueba](../../Audit/Reduction/Unary.lean#L64) · [Axiomas](../axiomas.txt#L1069) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Reduction.unary_output (O : Audit.Machine.Oracle) (n : Nat) (r : Audit.Machine.Path) :
  (Audit.Machine.run Audit.Reduction.unaryProgram O r (Audit.Machine.start (Audit.Separation.ones n))
        (5 * n + 3)).out =
    Option.some (O (Audit.Separation.guesses (Audit.Separation.ones n) r))
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Reduction.unary_query`](Reduction.md#auditreductionunary_query)

### `Audit.Reduction.unary_only_query`

[Prueba](../../Audit/Reduction/Unary.lean#L72) · [Axiomas](../axiomas.txt#L1070) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 11

```lean
Audit.Reduction.unary_only_query (O : Audit.Machine.Oracle) (n : Nat) (r : Audit.Machine.Path) (t : Nat) :
  have c :=
    Audit.Machine.run Audit.Reduction.unaryProgram O r (Audit.Machine.start (Audit.Separation.ones n)) t;
  c.out = Option.none ∧
      Audit.Machine.usesOracle (Audit.Machine.fetch Audit.Reduction.unaryProgram c.pc) = Bool.true ↔
    t = 5 * n + 2
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Reduction.unary_output`](Reduction.md#auditreductionunary_output) · [`Reduction.unary_query`](Reduction.md#auditreductionunary_query)

### `Audit.Reduction.reject_nonunary`

[Prueba](../../Audit/Reduction/Unary.lean#L112) · [Axiomas](../axiomas.txt#L1071) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Reduction.reject_nonunary (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word)
  (r : Audit.Machine.Path) (h : x ≠ Audit.Separation.ones (List.length x)) :
  ∃ t,
    t ≤ 3 * List.length x ∧
      (Audit.Machine.run Audit.Reduction.unaryProgram O r { pc := 0, x := x, y := y } t).out =
        Option.some Bool.false
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add) · [`Reduction.unary_take`](Reduction.md#auditreductionunary_take)

### `Audit.Reduction.unary_clock`

[Prueba](../../Audit/Reduction/Unary.lean#L131) · [Axiomas](../axiomas.txt#L1072) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Reduction.unary_clock (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) (r : Audit.Machine.Path) :
  (Audit.Machine.run Audit.Reduction.unaryProgram O r (Audit.Machine.start x)
        (Audit.Reduction.unaryClock.eval (List.length x))).out =
    Option.some
      (if x = Audit.Separation.ones (List.length x) then O (Audit.Separation.guesses x r) else Bool.false)
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Reduction.reject_nonunary`](Reduction.md#auditreductionreject_nonunary) · [`Reduction.unary_output`](Reduction.md#auditreductionunary_output)

### `Audit.Reduction.unary_machine`

[Prueba](../../Audit/Reduction/Unary.lean#L145) · [Axiomas](../axiomas.txt#L1073) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 15

```lean
Audit.Reduction.unary_machine (O : Audit.Machine.Oracle) :
  Audit.Machine.NTime O (Audit.Reduction.U O) Audit.Reduction.unaryProgram Audit.Reduction.unaryClock
```

**Citas directas** [`Reduction.unary_clock`](Reduction.md#auditreductionunary_clock) · [`Reduction.unary_spec`](Reduction.md#auditreductionunary_spec) · [`Separation.guesses_length`](Separation.md#auditseparationguesses_length) · [`Separation.guesses_surj`](Separation.md#auditseparationguesses_surj)

### `Audit.Reduction.unary_in_NP`

[Prueba](../../Audit/Reduction/Unary.lean#L159) · [Axiomas](../axiomas.txt#L1074) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 16

```lean
Audit.Reduction.unary_in_NP (O : Audit.Machine.Oracle) : Audit.Machine.NPWith O (Audit.Reduction.U O)
```

**Citas directas** [`Reduction.unary_machine`](Reduction.md#auditreductionunary_machine)

### `Audit.Reduction.unary_stage`

[Prueba](../../Audit/Reduction/Unary.lean#L162) · [Axiomas](../axiomas.txt#L1075) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 28

```lean
Audit.Reduction.unary_stage (i : Nat) :
  have p := Audit.Separation.enumerate i;
  have n := Audit.Separation.challenge i;
  (Audit.Separation.stage i).limit < n ∧
    p.clock.eval n < 2 ^ n ∧
      ¬((Audit.Machine.det p.program Audit.Separation.B (Audit.Separation.ones n) (p.clock.eval n)).out =
            Option.some Bool.true ↔
          Audit.Reduction.U Audit.Separation.B (Audit.Separation.ones n))
```

**Citas directas** [`Reduction.unary_ones`](Reduction.md#auditreductionunary_ones) · [`Separation.ones_length`](Separation.md#auditseparationones_length) · [`Separation.stage_failure`](Separation.md#auditseparationstage_failure)

### `Audit.Reduction.unary_not_in_P`

[Prueba](../../Audit/Reduction/Unary.lean#L171) · [Axiomas](../axiomas.txt#L1076) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Reduction.unary_not_in_P :
  ¬Audit.Machine.PWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Reduction.unary_stage`](Reduction.md#auditreductionunary_stage) · [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index) · [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Reduction.unary_separation`

[Prueba](../../Audit/Reduction/Unary.lean#L180) · [Axiomas](../axiomas.txt#L1077) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 49

```lean
Audit.Reduction.unary_separation :
  Audit.Machine.NPWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
    ¬Audit.Machine.PWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
      Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.NPWith Audit.Separation.B
```

**Citas directas** [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p)

## [Audit/Reduction/Unknown.lean](../../Audit/Reduction/Unknown.lean)

### `Audit.Reduction.Unknown.from_B`

[Prueba](../../Audit/Reduction/Unknown.lean#L16) · [Axiomas](../axiomas.txt#L1078) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Reduction.Unknown.from_B :
  Audit.Modal.Pool.consequence Audit.Reduction.Unknown.right Audit.Argument.premises
    (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Citas directas** [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval)

### `Audit.Reduction.Unknown.right_iff`

[Prueba](../../Audit/Reduction/Unknown.lean#L22) · [Axiomas](../axiomas.txt#L1079) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 427

```lean
Audit.Reduction.Unknown.right_iff :
  Audit.Existence.Faithful (Audit.Modal.Pool.consequence Audit.Reduction.Unknown.right) ↔
    Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Compiler.ordinary_iff_space`](Compiler.md#auditcompilerordinary_iff_space) · [`Existence.faithful_pool_iff`](General.md#auditexistencefaithful_pool_iff) · [`Reduction.Unknown.from_B`](Reduction.md#auditreductionunknownfrom_b) · [`Results.all_premises`](General.md#auditresultsall_premises) · [`Results.negative_B`](General.md#auditresultsnegative_b)

### `Audit.Reduction.Unknown.modal_iff`

[Prueba](../../Audit/Reduction/Unknown.lean#L37) · [Axiomas](../axiomas.txt#L1080) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 442

```lean
Audit.Reduction.Unknown.modal_iff :
  (∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Existence.Faithful R ∧
            R Audit.Argument.premises
              (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)) ↔
    Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Modal.Pool.genuinely_modal`](Modal.md#auditmodalpoolgenuinely_modal) · [`Modal.Pool.is_system`](Modal.md#auditmodalpoolis_system) · [`Reduction.Unknown.from_B`](Reduction.md#auditreductionunknownfrom_b) · [`Reduction.Unknown.right_iff`](Reduction.md#auditreductionunknownright_iff) · [`Results.all_premises`](General.md#auditresultsall_premises)

### `Audit.Reduction.Unknown.unknown_negative_iff`

[Prueba](../../Audit/Reduction/Unknown.lean#L59) · [Axiomas](../axiomas.txt#L1081) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 451

```lean
Audit.Reduction.Unknown.unknown_negative_iff.{u} :
  Audit.Reduction.Unknown.ExistsNegative ↔ Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Arbitrary.Reading.correct`](Complementos.md#auditarbitraryreadingcorrect) · [`Arbitrary.designated_context`](General.md#auditarbitrarydesignated_context) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.instance_reading`](General.md#auditarbitraryinstance_reading) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive) · [`Reduction.Unknown.modal_iff`](Reduction.md#auditreductionunknownmodal_iff)

### `Audit.Reduction.Unknown.unknown_bare`

[Prueba](../../Audit/Reduction/Unknown.lean#L68) · [Axiomas](../axiomas.txt#L1082) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 483

```lean
Audit.Reduction.Unknown.unknown_bare.{u} :
  ∃ L S,
    Audit.Arbitrary.NonExplosive S ∧
      S.derives (Audit.Arbitrary.context S) (Audit.Arbitrary.result S) ∧
        S.derives (Audit.Arbitrary.context S) (Audit.Reduction.Unknown.objection S)
```

**Citas directas** [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive) · [`Reduction.Inbox.audit`](Reduction.md#auditreductioninboxaudit) · [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq)

### `Audit.Reduction.Unknown.no_pair`

[Prueba](../../Audit/Reduction/Unknown.lean#L78) · [Axiomas](../axiomas.txt#L1083) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 469

```lean
Audit.Reduction.Unknown.no_pair.{u} :
  ¬(Audit.Arbitrary.ExistsFaithful ∧ Audit.Reduction.Unknown.ExistsNegative)
```

**Citas directas** [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff) · [`Reduction.Unknown.unknown_negative_iff`](Reduction.md#auditreductionunknownunknown_negative_iff)

## [Audit/Reduction/Variant.lean](../../Audit/Reduction/Variant.lean)

### `Audit.Reduction.Variant.accepts_spec`

[Prueba](../../Audit/Reduction/Variant.lean#L18) · [Axiomas](../axiomas.txt#L1084) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Reduction.Variant.accepts_spec {R : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {p : Audit.Separation.Plan} (h : Audit.Machine.NTime R L p.program p.clock) (x : Audit.Machine.Word) :
  Audit.Reduction.Variant.accepts R p x = Bool.true ↔ L x
```

**Citas directas** [`Compiler.finite_paths`](Compiler.md#auditcompilerfinite_paths) · [`Separation.words_length`](Separation.md#auditseparationwords_length) · [`Transfer.in_words`](Transfer.md#audittransferin_words)

### `Audit.Reduction.Variant.preserves`

[Prueba](../../Audit/Reduction/Variant.lean#L33) · [Axiomas](../axiomas.txt#L1085) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Reduction.Variant.preserves (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment)
  (p : Audit.Separation.Plan) : Audit.Separation.Agrees s (Audit.Reduction.Variant.separate R s p).table
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Reduction.Variant.defeat_other`

[Prueba](../../Audit/Reduction/Variant.lean#L36) · [Axiomas](../axiomas.txt#L1086) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 12

```lean
Audit.Reduction.Variant.defeat_other {R O : Audit.Machine.Oracle} {s : Audit.Separation.Segment}
  {p : Audit.Separation.Plan} (h : Audit.Separation.Agrees (Audit.Reduction.Variant.separate R s p) O) :
  ¬Audit.Machine.NTime R (Audit.Reduction.U O) p.program p.clock
```

**Citas directas** [`Reduction.Variant.accepts_spec`](Reduction.md#auditreductionvariantaccepts_spec) · [`Reduction.unary_ones`](Reduction.md#auditreductionunary_ones) · [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Reduction.Variant.grows`

[Prueba](../../Audit/Reduction/Variant.lean#L59) · [Axiomas](../axiomas.txt#L1087) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.Reduction.Variant.grows (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) (i : Nat) :
  (Audit.Reduction.Variant.levels R s i).limit < (Audit.Reduction.Variant.levels R s (i + 1)).limit ∧
    Audit.Separation.Agrees (Audit.Reduction.Variant.levels R s i)
      (Audit.Reduction.Variant.levels R s (i + 1)).table
```

**Citas directas** [`Reduction.Variant.preserves`](Reduction.md#auditreductionvariantpreserves) · [`Separation.advances`](Separation.md#auditseparationadvances)

### `Audit.Reduction.Variant.bound`

[Prueba](../../Audit/Reduction/Variant.lean#L66) · [Axiomas](../axiomas.txt#L1088) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.Reduction.Variant.bound (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) (i : Nat) :
  i ≤ (Audit.Reduction.Variant.levels R s i).limit
```

**Citas directas** [`Reduction.Variant.grows`](Reduction.md#auditreductionvariantgrows)

### `Audit.Reduction.Variant.mono`

[Prueba](../../Audit/Reduction/Variant.lean#L71) · [Axiomas](../axiomas.txt#L1089) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 21

```lean
Audit.Reduction.Variant.mono (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) {i j : Nat}
  (h : i ≤ j) :
  (Audit.Reduction.Variant.levels R s i).limit ≤ (Audit.Reduction.Variant.levels R s j).limit ∧
    Audit.Separation.Agrees (Audit.Reduction.Variant.levels R s i)
      (Audit.Reduction.Variant.levels R s j).table
```

**Citas directas** [`Reduction.Variant.grows`](Reduction.md#auditreductionvariantgrows)

### `Audit.Reduction.Variant.agrees`

[Prueba](../../Audit/Reduction/Variant.lean#L83) · [Axiomas](../axiomas.txt#L1090) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 23

```lean
Audit.Reduction.Variant.agrees (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) (i : Nat) :
  Audit.Separation.Agrees (Audit.Reduction.Variant.levels R s i) (Audit.Reduction.Variant.C R s)
```

**Citas directas** [`Reduction.Variant.bound`](Reduction.md#auditreductionvariantbound) · [`Reduction.Variant.mono`](Reduction.md#auditreductionvariantmono)

### `Audit.Reduction.Variant.relative_failure`

[Prueba](../../Audit/Reduction/Variant.lean#L89) · [Axiomas](../axiomas.txt#L1091) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 32

```lean
Audit.Reduction.Variant.relative_failure (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) :
  ¬Audit.Machine.PWith (Audit.Reduction.Variant.C R s) (Audit.Reduction.U (Audit.Reduction.Variant.C R s))
```

**Citas directas** [`Reduction.Variant.agrees`](Reduction.md#auditreductionvariantagrees) · [`Reduction.Variant.preserves`](Reduction.md#auditreductionvariantpreserves) · [`Reduction.unary_ones`](Reduction.md#auditreductionunary_ones) · [`Separation.advance_spec`](Separation.md#auditseparationadvance_spec) · [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index) · [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Reduction.Variant.base_failure`

[Prueba](../../Audit/Reduction/Variant.lean#L105) · [Axiomas](../axiomas.txt#L1092) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 39

```lean
Audit.Reduction.Variant.base_failure (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) :
  ¬Audit.Machine.NPWith R (Audit.Reduction.U (Audit.Reduction.Variant.C R s))
```

**Citas directas** [`Reduction.Variant.agrees`](Reduction.md#auditreductionvariantagrees) · [`Reduction.Variant.defeat_other`](Reduction.md#auditreductionvariantdefeat_other) · [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index)

### `Audit.Reduction.Variant.relative_separation`

[Prueba](../../Audit/Reduction/Variant.lean#L115) · [Axiomas](../axiomas.txt#L1093) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 46

```lean
Audit.Reduction.Variant.relative_separation (R : Audit.Machine.Oracle) (s : Audit.Separation.Segment) :
  Audit.Machine.PWith (Audit.Reduction.Variant.C R s) ≠ Audit.Machine.NPWith (Audit.Reduction.Variant.C R s)
```

**Citas directas** [`Reduction.Variant.relative_failure`](Reduction.md#auditreductionvariantrelative_failure) · [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np)

### `Audit.Reduction.Variant.dense_failure`

[Prueba](../../Audit/Reduction/Variant.lean#L121) · [Axiomas](../axiomas.txt#L1094) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 55

```lean
Audit.Reduction.Variant.dense_failure (R T : Audit.Machine.Oracle) :
  Audit.Transfer.Near T fun O =>
    Audit.Machine.NPWith O (Audit.Reduction.U O) ∧
      ¬Audit.Machine.PWith O (Audit.Reduction.U O) ∧
        Audit.Machine.PWith O ≠ Audit.Machine.NPWith O ∧ ¬Audit.Machine.NPWith R (Audit.Reduction.U O)
```

**Citas directas** [`Reduction.Variant.agrees`](Reduction.md#auditreductionvariantagrees) · [`Reduction.Variant.base_failure`](Reduction.md#auditreductionvariantbase_failure) · [`Reduction.Variant.relative_failure`](Reduction.md#auditreductionvariantrelative_failure) · [`Reduction.Variant.relative_separation`](Reduction.md#auditreductionvariantrelative_separation) · [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np)

### `Audit.Reduction.Variant.no_general_transfer`

[Prueba](../../Audit/Reduction/Variant.lean#L128) · [Axiomas](../axiomas.txt#L1095) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 56

```lean
Audit.Reduction.Variant.no_general_transfer :
  ¬∀ (O : Audit.Machine.Oracle),
      Audit.Machine.NPWith O (Audit.Reduction.U O) →
        ¬Audit.Machine.PWith O (Audit.Reduction.U O) → Audit.Machine.NP (Audit.Reduction.U O)
```

**Citas directas** [`Reduction.Variant.dense_failure`](Reduction.md#auditreductionvariantdense_failure)

### `Audit.Reduction.Variant.alternative`

[Prueba](../../Audit/Reduction/Variant.lean#L135) · [Axiomas](../axiomas.txt#L1096) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 406

```lean
Audit.Reduction.Variant.alternative :
  ∃ O,
    O [] = Audit.Separation.B [] ∧
      Audit.Machine.NPWith O (Audit.Reduction.U O) ∧
        ¬Audit.Machine.PWith O (Audit.Reduction.U O) ∧
          ¬Audit.Machine.NP (Audit.Reduction.U O) ∧ ¬Audit.Machine.PSPACE (Audit.Reduction.U O)
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Reduction.Variant.dense_failure`](Reduction.md#auditreductionvariantdense_failure) · [`Results.A_chain`](General.md#auditresultsa_chain)

## [Audit/Reduction/Witness.lean](../../Audit/Reduction/Witness.lean)

### `Audit.Reduction.negative_down`

[Prueba](../../Audit/Reduction/Witness.lean#L11) · [Axiomas](../axiomas.txt#L1097) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Reduction.negative_down {m : Audit.Transfer.Mode} {O : Audit.Machine.Oracle}
  {L : Audit.Machine.Language} (h : ¬Audit.Transfer.classes m O L) :
  ¬Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness)

### `Audit.Reduction.unary_outside_P`

[Prueba](../../Audit/Reduction/Witness.lean#L17) · [Axiomas](../axiomas.txt#L1098) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Reduction.unary_outside_P : ¬Audit.Machine.P (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Reduction.negative_down`](Reduction.md#auditreductionnegative_down) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p)

### `Audit.Reduction.unary_bridge_iff`

[Prueba](../../Audit/Reduction/Witness.lean#L20) · [Axiomas](../axiomas.txt#L1099) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 46

```lean
Audit.Reduction.unary_bridge_iff :
  Audit.Reduction.UnaryBridge ↔ Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Reduction.unary_outside_P`](Reduction.md#auditreductionunary_outside_p)

### `Audit.Reduction.unary_remaining`

[Prueba](../../Audit/Reduction/Witness.lean#L23) · [Axiomas](../axiomas.txt#L1100) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 48

```lean
Audit.Reduction.unary_remaining :
  Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B) → Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Reduction.unary_bridge_iff`](Reduction.md#auditreductionunary_bridge_iff) · [`Reduction.unary_bridge_implies`](Reduction.md#auditreductionunary_bridge_implies)

### `Audit.Reduction.unary_fixed_language`

[Prueba](../../Audit/Reduction/Witness.lean#L28) · [Axiomas](../axiomas.txt#L1101) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 253

```lean
Audit.Reduction.unary_fixed_language (k : Nat) :
  Audit.Machine.NPWith (Audit.Transfer.tail Audit.Separation.B k) (Audit.Reduction.U Audit.Separation.B) ∧
    ¬Audit.Machine.PWith (Audit.Transfer.tail Audit.Separation.B k) (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p) · [`Transfer.tail_classes`](Transfer.md#audittransfertail_classes)

### `Audit.Reduction.unary_uniform_iff`

[Prueba](../../Audit/Reduction/Witness.lean#L33) · [Axiomas](../axiomas.txt#L1102) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 31

```lean
Audit.Reduction.unary_uniform_iff :
  (∃ a,
      Audit.Transfer.Often fun k =>
        Audit.Transfer.Solves Audit.Transfer.Mode.np (Audit.Transfer.tail Audit.Separation.B k)
          (Audit.Reduction.U Audit.Separation.B) a) ↔
    Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches) · [`Transfer.uniform_iff`](Transfer.md#audittransferuniform_iff)

### `Audit.Reduction.unary_finite_iff`

[Prueba](../../Audit/Reduction/Witness.lean#L37) · [Axiomas](../axiomas.txt#L1103) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Reduction.unary_finite_iff :
  Audit.Transfer.FiniteCandidates Audit.Transfer.Mode.np (Audit.Transfer.tail Audit.Separation.B)
      (Audit.Reduction.U Audit.Separation.B) ↔
    Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Transfer.finite_candidates_iff`](Transfer.md#audittransferfinite_candidates_iff) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches)

### `Audit.Reduction.unary_modal_iff`

[Prueba](../../Audit/Reduction/Witness.lean#L40) · [Axiomas](../axiomas.txt#L1104) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Reduction.unary_modal_iff :
  (∃ a,
      Audit.Modal.Holds Audit.Transfer.nearby Audit.Separation.B
        (Audit.Transfer.robust Audit.Transfer.Mode.np (Audit.Reduction.U Audit.Separation.B) a)) ↔
    Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)
```

**Citas directas** [`Transfer.modal_erasure_iff`](Transfer.md#audittransfermodal_erasure_iff)

### `Audit.Reduction.unary_modal_reduction`

[Prueba](../../Audit/Reduction/Witness.lean#L44) · [Axiomas](../axiomas.txt#L1105) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 71

```lean
Audit.Reduction.unary_modal_reduction {a : Audit.Separation.Plan}
  (ha :
    Audit.Modal.Holds Audit.Transfer.nearby Audit.Separation.B
      (Audit.Transfer.robust Audit.Transfer.Mode.np (Audit.Reduction.U Audit.Separation.B) a)) :
  Audit.Machine.noOracle (Audit.Transfer.erase a).program ∧
    Audit.Machine.NTime Audit.Machine.empty (Audit.Reduction.U Audit.Separation.B)
        (Audit.Transfer.erase a).program (Audit.Transfer.erase a).clock ∧
      Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.unary_remaining`](Reduction.md#auditreductionunary_remaining) · [`Transfer.erase_pure`](Transfer.md#audittransfererase_pure) · [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.modal_erasure`](Transfer.md#audittransfermodal_erasure) · [`Transfer.plan_support`](Transfer.md#audittransferplan_support)

### `Audit.Reduction.original_not_robust`

[Prueba](../../Audit/Reduction/Witness.lean#L51) · [Axiomas](../axiomas.txt#L1106) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 45

```lean
Audit.Reduction.original_not_robust (p : Audit.Machine.Poly) :
  ¬Audit.Modal.Holds Audit.Transfer.nearby Audit.Separation.B
      (Audit.Transfer.robust Audit.Transfer.Mode.np (Audit.Reduction.U Audit.Separation.B)
        { program := Audit.Reduction.unaryProgram, clock := p })
```

**Citas directas** [`Reduction.unary_same_program_fails`](Reduction.md#auditreductionunary_same_program_fails) · [`Transfer.robust_spec`](Transfer.md#audittransferrobust_spec)

### `Audit.Reduction.fixed_vs_replaced`

[Prueba](../../Audit/Reduction/Witness.lean#L56) · [Axiomas](../axiomas.txt#L1107) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 103

```lean
Audit.Reduction.fixed_vs_replaced :
  Audit.Machine.NPWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
    ¬Audit.Machine.PWith Audit.Separation.B (Audit.Reduction.U Audit.Separation.B) ∧
      ¬Audit.Machine.P (Audit.Reduction.U Audit.Separation.B) ∧
        (Audit.Reduction.UnaryBridge ↔ Audit.Machine.NP (Audit.Reduction.U Audit.Separation.B)) ∧
          Audit.Machine.P (Audit.Reduction.U Audit.Machine.empty) ∧
            Audit.Reduction.U Audit.Machine.empty ≠ Audit.Reduction.U Audit.Separation.B
```

**Citas directas** [`Reduction.unary_bridge_iff`](Reduction.md#auditreductionunary_bridge_iff) · [`Reduction.unary_change`](Reduction.md#auditreductionunary_change) · [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_not_in_P`](Reduction.md#auditreductionunary_not_in_p) · [`Reduction.unary_outside_P`](Reduction.md#auditreductionunary_outside_p) · [`Reduction.unary_zero_in_P`](Reduction.md#auditreductionunary_zero_in_p)
