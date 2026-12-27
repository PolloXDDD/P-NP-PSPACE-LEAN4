# Arbitrary systems in Lean

[Research note](../Arbitrary.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)

Each entry gives the elaborated type. Direct references come from the proof term. The transitive count also follows types, definitions and auxiliary declarations.

## [Audit/Arbitrary/Atomic.lean](../../Audit/Arbitrary/Atomic.lean)

### `Audit.Arbitrary.Matches.table`

[Proof](../../Audit/Arbitrary/Atomic.lean#L34) · [Axioms](../axiomas.txt#L1533) · Parameters 6 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Matches.table {s t : Audit.Arbitrary.Scenario}
  {σ : Audit.Argument.Comparison → Audit.Argument.Comparison} (h : Audit.Arbitrary.Matches s t σ)
  (i : Audit.Modal.World) (c : Audit.Argument.Comparison) : t.table i c ↔ s.table i (σ c)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.sample_covers`

[Proof](../../Audit/Arbitrary/Atomic.lean#L41) · [Axioms](../axiomas.txt#L1534) · Parameters 4 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.sample_covers {s t : Audit.Arbitrary.Scenario}
  {σ : Audit.Argument.Comparison → Audit.Argument.Comparison} {b : Prop} :
  Audit.Arbitrary.Covers t.table (Audit.Arbitrary.sample s σ b) ↔ Audit.Arbitrary.Matches s t σ
```

**Direct references** [`Arbitrary.Matches.table`](Arbitrary.md#auditarbitrarymatchestable)

### `Audit.Arbitrary.collection_admits`

[Proof](../../Audit/Arbitrary/Atomic.lean#L53) · [Axioms](../axiomas.txt#L1535) · Parameters 5 · Proof parameters 0 · Transitive theorems 27

```lean
Audit.Arbitrary.collection_admits.{u} (D : Audit.Arbitrary.Renamings) (W C : Audit.Arbitrary.Spectrum)
  (t : Audit.Arbitrary.Scenario) (k : Prop) :
  (Audit.Arbitrary.Admits
      (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.collection D W C))) t.table
      fun x x_1 => k) ↔
    ∃ s σ, D σ ∧ W s ∧ (k → C s) ∧ Audit.Arbitrary.Matches s t σ
```

**Direct references** [`Arbitrary.Matches.table`](Arbitrary.md#auditarbitrarymatchestable) · [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits) · [`Arbitrary.sample_covers`](Arbitrary.md#auditarbitrarysample_covers)

### `Audit.Arbitrary.collection_spectra`

[Proof](../../Audit/Arbitrary/Atomic.lean#L77) · [Axioms](../axiomas.txt#L1536) · Parameters 7 · Proof parameters 4 · Transitive theorems 28

```lean
Audit.Arbitrary.collection_spectra.{u} {W C : Audit.Arbitrary.Spectrum} {D : Audit.Arbitrary.Renamings}
  (hd : D id) (hw : Audit.Arbitrary.Respects D W) (hc : Audit.Arbitrary.Respects D C)
  (hn : Audit.Arbitrary.Nested W C) :
  Audit.Arbitrary.HasSpectra
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.collection D W C))) W C
```

**Direct references** [`Arbitrary.collection_admits`](Arbitrary.md#auditarbitrarycollection_admits)

### `Audit.Arbitrary.collection_modal`

[Proof](../../Audit/Arbitrary/Atomic.lean#L92) · [Axioms](../axiomas.txt#L1537) · Parameters 3 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.collection_modal (D : Audit.Arbitrary.Renamings) (W C : Audit.Arbitrary.Spectrum) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.canonical (Audit.Arbitrary.collection D W C)) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.canonical (Audit.Arbitrary.collection D W C))
```

**Direct references** [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

### `Audit.Arbitrary.respects_id`

[Proof](../../Audit/Arbitrary/Atomic.lean#L103) · [Axioms](../axiomas.txt#L1538) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.respects_id (U : Audit.Arbitrary.Spectrum) :
  Audit.Arbitrary.Respects Audit.Arbitrary.onlyId U
```

**Direct references** [`Arbitrary.scenario_ext`](Arbitrary.md#auditarbitraryscenario_ext)

### `Audit.Arbitrary.respects_all`

[Proof](../../Audit/Arbitrary/Atomic.lean#L107) · [Axioms](../axiomas.txt#L1539) · Parameters 2 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.respects_all {U : Audit.Arbitrary.Spectrum} (hu : Audit.Arbitrary.Endpoints U) :
  Audit.Arbitrary.Respects Audit.Arbitrary.allMaps U
```

**Direct references** [`Arbitrary.scenario_ext`](Arbitrary.md#auditarbitraryscenario_ext)

### `Audit.Arbitrary.collection_substitution`

[Proof](../../Audit/Arbitrary/Atomic.lean#L125) · [Axioms](../axiomas.txt#L1540) · Parameters 2 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.collection_substitution (W C : Audit.Arbitrary.Spectrum) :
  Audit.Arbitrary.AtomSubstitution
    (Audit.Arbitrary.canonical (Audit.Arbitrary.collection Audit.Arbitrary.allMaps W C))
```

**Direct references** [`Modal.eval_subst`](General.md#auditmodaleval_subst) · [`Modal.models_subst`](General.md#auditmodalmodels_subst)

### `Audit.Arbitrary.unrestricted_iff`

[Proof](../../Audit/Arbitrary/Atomic.lean#L151) · [Axioms](../axiomas.txt#L1541) · Parameters 2 · Proof parameters 0 · Transitive theorems 41

```lean
Audit.Arbitrary.unrestricted_iff.{u} (W C : Audit.Arbitrary.Spectrum) :
  (∃ L S, Audit.Arbitrary.NonExplosive S ∧ Audit.Arbitrary.HasSpectra S W C) ↔ Audit.Arbitrary.Nested W C
```

**Direct references** [`Arbitrary.HasSpectra.nested`](Arbitrary.md#auditarbitraryhasspectranested) · [`Arbitrary.collection_modal`](Arbitrary.md#auditarbitrarycollection_modal) · [`Arbitrary.collection_spectra`](Arbitrary.md#auditarbitrarycollection_spectra) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.respects_id`](Arbitrary.md#auditarbitraryrespects_id)

### `Audit.Arbitrary.atomic_iff`

[Proof](../../Audit/Arbitrary/Atomic.lean#L162) · [Axioms](../axiomas.txt#L1542) · Parameters 2 · Proof parameters 0 · Transitive theorems 48

```lean
Audit.Arbitrary.atomic_iff.{u} (W C : Audit.Arbitrary.Spectrum) :
  (∃ L S, Audit.Arbitrary.NonExplosive S ∧ Audit.Arbitrary.Reindexes S ∧ Audit.Arbitrary.HasSpectra S W C) ↔
    Audit.Arbitrary.AtomicConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.atomic`](Arbitrary.md#auditarbitraryhasspectraatomic) · [`Arbitrary.collection_modal`](Arbitrary.md#auditarbitrarycollection_modal) · [`Arbitrary.collection_spectra`](Arbitrary.md#auditarbitrarycollection_spectra) · [`Arbitrary.collection_substitution`](Arbitrary.md#auditarbitrarycollection_substitution) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes) · [`Arbitrary.respects_all`](Arbitrary.md#auditarbitraryrespects_all)

## [Audit/Arbitrary/Calculi.lean](../../Audit/Arbitrary/Calculi.lean)

### `Audit.Arbitrary.Transport.trans_incoming`

[Proof](../../Audit/Arbitrary/Calculi.lean#L23) · [Axioms](../axiomas.txt#L1543) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.trans_incoming :
  Audit.Arbitrary.Transport.Trans Audit.Arbitrary.Transport.incoming
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.trans_outward`

[Proof](../../Audit/Arbitrary/Calculi.lean#L28) · [Axioms](../axiomas.txt#L1544) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.trans_outward : Audit.Arbitrary.Transport.Trans Audit.Arbitrary.Transport.outward
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.trans_identified`

[Proof](../../Audit/Arbitrary/Calculi.lean#L33) · [Axioms](../axiomas.txt#L1545) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.trans_identified :
  Audit.Arbitrary.Transport.Trans Audit.Arbitrary.Transport.identified
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.fill_common`

[Proof](../../Audit/Arbitrary/Calculi.lean#L39) · [Axioms](../axiomas.txt#L1546) · Parameters 4 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Transport.fill_common (X : Audit.Arbitrary.Row) (b : Bool) (w : Audit.Modal.World)
  (p : Audit.Modal.Formula Audit.Argument.Comparison) :
  Audit.Modal.Holds (Audit.Arbitrary.Transport.fill X b) w (Audit.Reduction.Barrier.absence p)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.Inbox.common_sign`](Reduction.md#auditreductioninboxcommon_sign)

### `Audit.Arbitrary.Transport.named_incoming`

[Proof](../../Audit/Arbitrary/Calculi.lean#L47) · [Axioms](../axiomas.txt#L1547) · Parameters 3 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.Transport.named_incoming {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (h : Audit.Modal.Reports.generated M) :
  Audit.Arbitrary.Transport.Flows Audit.Arbitrary.Transport.incoming (Audit.Arbitrary.signs M)
```

**Direct references** [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff)

### `Audit.Arbitrary.Transport.fill_reports`

[Proof](../../Audit/Arbitrary/Calculi.lean#L52) · [Axioms](../axiomas.txt#L1548) · Parameters 3 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Transport.fill_reports {X : Audit.Arbitrary.Row}
  (h : Audit.Arbitrary.Transport.Flows Audit.Arbitrary.Transport.incoming X) (b : Bool) :
  Audit.Modal.Reports.generated (Audit.Arbitrary.Transport.fill X b)
```

**Direct references** [`Arbitrary.Transport.fill_flows`](Arbitrary.md#auditarbitrarytransportfill_flows) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff)

### `Audit.Arbitrary.Transport.fill_inbox`

[Proof](../../Audit/Arbitrary/Calculi.lean#L56) · [Axioms](../axiomas.txt#L1549) · Parameters 3 · Proof parameters 1 · Transitive theorems 9

```lean
Audit.Arbitrary.Transport.fill_inbox {X : Audit.Arbitrary.Row}
  (h : Audit.Arbitrary.Transport.Flows Audit.Arbitrary.Transport.incoming X) (b : Bool) :
  Audit.Reduction.Inbox.models (Audit.Arbitrary.Transport.fill X b)
```

**Direct references** [`Arbitrary.Transport.fill_common`](Arbitrary.md#auditarbitrarytransportfill_common) · [`Arbitrary.Transport.fill_reports`](Arbitrary.md#auditarbitrarytransportfill_reports)

### `Audit.Arbitrary.Transport.reports_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L59) · [Axioms](../axiomas.txt#L1550) · Parameters 0 · Proof parameters 0 · Transitive theorems 47

```lean
Audit.Arbitrary.Transport.reports_exact.{u} :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf Audit.Modal.Reports.Derives)
    Audit.Arbitrary.Transport.incoming
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.fill_reports`](Arbitrary.md#auditarbitrarytransportfill_reports) · [`Arbitrary.Transport.named_incoming`](Arbitrary.md#auditarbitrarytransportnamed_incoming) · [`Modal.Reports.calculus_eq`](Logic.md#auditmodalreportscalculus_eq)

### `Audit.Arbitrary.Transport.inbox_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L63) · [Axioms](../axiomas.txt#L1551) · Parameters 0 · Proof parameters 0 · Transitive theorems 55

```lean
Audit.Arbitrary.Transport.inbox_exact.{u} :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf Audit.Reduction.Inbox.Derives)
    Audit.Arbitrary.Transport.incoming
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.fill_inbox`](Arbitrary.md#auditarbitrarytransportfill_inbox) · [`Arbitrary.Transport.named_incoming`](Arbitrary.md#auditarbitrarytransportnamed_incoming) · [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq)

### `Audit.Arbitrary.Transport.denial_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L67) · [Axioms](../axiomas.txt#L1552) · Parameters 0 · Proof parameters 0 · Transitive theorems 64

```lean
Audit.Arbitrary.Transport.denial_exact.{u} :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf Audit.Reduction.Denial.Derives)
    Audit.Arbitrary.Transport.outward
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.fill_common`](Arbitrary.md#auditarbitrarytransportfill_common) · [`Arbitrary.Transport.fill_flows`](Arbitrary.md#auditarbitrarytransportfill_flows) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Reduction.Denial.calculus_eq`](Reduction.md#auditreductiondenialcalculus_eq) · [`Reduction.box_support_iff`](Reduction.md#auditreductionbox_support_iff)

### `Audit.Arbitrary.Transport.identified_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L79) · [Axioms](../axiomas.txt#L1553) · Parameters 0 · Proof parameters 0 · Transitive theorems 61

```lean
Audit.Arbitrary.Transport.identified_exact.{u} :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf Audit.Reduction.Identification.Derives)
    Audit.Arbitrary.Transport.identified
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.fill_flows`](Arbitrary.md#auditarbitrarytransportfill_flows) · [`Arbitrary.Transport.fill_inbox`](Arbitrary.md#auditarbitrarytransportfill_inbox) · [`Arbitrary.Transport.named_incoming`](Arbitrary.md#auditarbitrarytransportnamed_incoming) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval) · [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Reduction.Identification.calculus_eq`](Reduction.md#auditreductionidentificationcalculus_eq)

### `Audit.Arbitrary.Transport.global_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L99) · [Axioms](../axiomas.txt#L1554) · Parameters 0 · Proof parameters 0 · Transitive theorems 50

```lean
Audit.Arbitrary.Transport.global_exact.{u} :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf Audit.Reduction.Global.proof)
    Audit.Arbitrary.Transport.everywhere
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.fill_flows`](Arbitrary.md#auditarbitrarytransportfill_flows) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Reduction.Global.homogeneous`](Reduction.md#auditreductionglobalhomogeneous) · [`Reduction.Global.proof_eq`](Reduction.md#auditreductionglobalproof_eq) · [`Reduction.box_value_iff`](Reduction.md#auditreductionbox_value_iff) · [`Reduction.homogeneous_iff_atoms`](Reduction.md#auditreductionhomogeneous_iff_atoms)

### `Audit.Arbitrary.Transport.pool_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L118) · [Axioms](../axiomas.txt#L1555) · Parameters 1 · Proof parameters 0 · Transitive theorems 14

```lean
Audit.Arbitrary.Transport.pool_exact.{u} (g : Audit.Modal.Pool.Grouping) :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf (Audit.Modal.Pool.consequence g))
    (Audit.Arbitrary.Transport.grouped g)
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.fill_flows`](Arbitrary.md#auditarbitrarytransportfill_flows) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff) · [`Modal.Reports.below_refl`](Modal.md#auditmodalreportsbelow_refl) · [`Modal.Value.ext`](General.md#auditmodalvalueext)

### `Audit.Arbitrary.Transport.base_exact`

[Proof](../../Audit/Arbitrary/Calculi.lean#L133) · [Axioms](../axiomas.txt#L1556) · Parameters 0 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Transport.base_exact.{u} :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf Audit.Modal.Entails) Eq
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models)

### `Audit.Arbitrary.Transport.inbox_rows`

[Proof](../../Audit/Arbitrary/Calculi.lean#L144) · [Axioms](../axiomas.txt#L1557) · Parameters 1 · Proof parameters 0 · Transitive theorems 58

```lean
Audit.Arbitrary.Transport.inbox_rows.{u} (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf Audit.Reduction.Inbox.Derives) X ↔
    Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf Audit.Modal.Reports.Derives) X
```

**Direct references** [`Arbitrary.Transport.inbox_exact`](Arbitrary.md#auditarbitrarytransportinbox_exact) · [`Arbitrary.Transport.reports_exact`](Arbitrary.md#auditarbitrarytransportreports_exact)

### `Audit.Arbitrary.Transport.inbox_system`

[Proof](../../Audit/Arbitrary/Calculi.lean#L148) · [Axioms](../axiomas.txt#L1558) · Parameters 0 · Proof parameters 0 · Transitive theorems 56

```lean
Audit.Arbitrary.Transport.inbox_system : Audit.Modal.System Audit.Reduction.Inbox.Derives
```

**Direct references** [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq) · [`Reduction.Inbox.system`](Reduction.md#auditreductioninboxsystem)

### `Audit.Arbitrary.Transport.literal_conservativity`

[Proof](../../Audit/Arbitrary/Calculi.lean#L154) · [Axioms](../axiomas.txt#L1559) · Parameters 2 · Proof parameters 0 · Transitive theorems 92

```lean
Audit.Arbitrary.Transport.literal_conservativity (Γ : List Audit.Arbitrary.Literal)
  (a : Audit.Arbitrary.Literal) :
  Audit.Reduction.Inbox.Derives (List.map Audit.Arbitrary.statement Γ) (Audit.Arbitrary.statement a) ↔
    Audit.Modal.Reports.Derives (List.map Audit.Arbitrary.statement Γ) (Audit.Arbitrary.statement a)
```

**Direct references** [`Arbitrary.Transport.inbox_rows`](Arbitrary.md#auditarbitrarytransportinbox_rows) · [`Arbitrary.Transport.inbox_system`](Arbitrary.md#auditarbitrarytransportinbox_system) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular) · [`Arbitrary.literal_equivalence`](Arbitrary.md#auditarbitraryliteral_equivalence) · [`Modal.Reports.calculus_eq`](Logic.md#auditmodalreportscalculus_eq) · [`Modal.Reports.is_system`](Modal.md#auditmodalreportsis_system)

### `Audit.Arbitrary.Transport.disjunction_separates`

[Proof](../../Audit/Arbitrary/Calculi.lean#L169) · [Axioms](../axiomas.txt#L1560) · Parameters 1 · Proof parameters 0 · Transitive theorems 46

```lean
Audit.Arbitrary.Transport.disjunction_separates (c : Audit.Argument.Comparison) :
  Audit.Reduction.Inbox.Derives [] (Audit.Reduction.Sources.extra (Audit.Modal.Formula.atom c)) ∧
    ¬Audit.Modal.Reports.Derives [] (Audit.Reduction.Sources.extra (Audit.Modal.Formula.atom c))
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.adequacy`](Logic.md#auditmodalreportsadequacy) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Reduction.Sources.extra_inbox`](Reduction.md#auditreductionsourcesextra_inbox)

## [Audit/Arbitrary/Catalog.lean](../../Audit/Arbitrary/Catalog.lean)

### `Audit.Arbitrary.Outputs.catalog_modal`

[Proof](../../Audit/Arbitrary/Catalog.lean#L35) · [Axioms](../axiomas.txt#L1561) · Parameters 5 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.Outputs.catalog_modal (D : Audit.Arbitrary.Renamings) (W C : Audit.Arbitrary.Spectrum)
  (P N : Prop) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N)) ∧
    Audit.Modal.DistinguishesPossibility
      (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N))
```

**Direct references** [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

### `Audit.Arbitrary.Outputs.catalog_substitution`

[Proof](../../Audit/Arbitrary/Catalog.lean#L43) · [Axioms](../axiomas.txt#L1562) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Outputs.catalog_substitution (W C : Audit.Arbitrary.Spectrum) (P N : Prop) :
  Audit.Arbitrary.AtomSubstitution
    (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog Audit.Arbitrary.allMaps W C P N))
```

**Direct references** [`Modal.eval_subst`](General.md#auditmodaleval_subst) · [`Modal.models_subst`](General.md#auditmodalmodels_subst)

### `Audit.Arbitrary.Outputs.catalog_forces`

[Proof](../../Audit/Arbitrary/Catalog.lean#L70) · [Axioms](../axiomas.txt#L1563) · Parameters 8 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.catalog_forces {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {D : Audit.Arbitrary.Renamings} {X : Audit.Arbitrary.Row} (hl : Audit.Arbitrary.Outputs.Limits W C P N)
  (hx : Audit.Arbitrary.Outputs.catalog D W C P N X) :
  (P → ∀ (c : Audit.Argument.Comparison), X (Audit.Arbitrary.Literal.pos Audit.Modal.World.ordinary c)) ∧
    (N → X (Audit.Arbitrary.Literal.neg Audit.Modal.World.ordinary Audit.Argument.Comparison.np))
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.catalog_outputs`

[Proof](../../Audit/Arbitrary/Catalog.lean#L79) · [Axioms](../axiomas.txt#L1564) · Parameters 7 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Outputs.catalog_outputs.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {D : Audit.Arbitrary.Renamings} (hd : D id) (hl : Audit.Arbitrary.Outputs.Limits W C P N) :
  Audit.Arbitrary.Requests.Outputs
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N))) P N
```

**Direct references** [`Arbitrary.Outputs.catalog_forces`](Arbitrary.md#auditarbitraryoutputscatalog_forces) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Arbitrary.Outputs.separator_banned`

[Proof](../../Audit/Arbitrary/Catalog.lean#L112) · [Axioms](../axiomas.txt#L1565) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.separator_banned (t : Audit.Arbitrary.Scenario) (K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.banned t.table K (Audit.Arbitrary.Outputs.separator t)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.control_covers`

[Proof](../../Audit/Arbitrary/Catalog.lean#L115) · [Axioms](../axiomas.txt#L1566) · Parameters 7 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.control_covers {P N : Prop} {t : Audit.Arbitrary.Scenario}
  {σ : Audit.Argument.Comparison → Audit.Argument.Comparison}
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.Outputs.control P N σ)) (i : Audit.Modal.World)
  (c : Audit.Argument.Comparison) : Audit.Arbitrary.Outputs.control P N σ (Audit.Arbitrary.Literal.pos i c)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.locate_entry`

[Proof](../../Audit/Arbitrary/Catalog.lean#L121) · [Axioms](../axiomas.txt#L1567) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.locate_entry {N : Prop} {s t : Audit.Arbitrary.Scenario}
  {σ : Audit.Argument.Comparison → Audit.Argument.Comparison} {cert : Prop}
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.Outputs.entry s σ cert N))
  (he : ¬Audit.Arbitrary.Outputs.entry s σ cert N (Audit.Arbitrary.Outputs.separator t)) :
  s = t ∨ s = Audit.Arbitrary.Scenario.npOnly ∧ σ ≠ id
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.catalog_weak`

[Proof](../../Audit/Arbitrary/Catalog.lean#L146) · [Axioms](../axiomas.txt#L1568) · Parameters 8 · Proof parameters 2 · Transitive theorems 28

```lean
Audit.Arbitrary.Outputs.catalog_weak.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {t : Audit.Arbitrary.Scenario} {D : Audit.Arbitrary.Renamings}
  (hw :
    ∀ (f : Audit.Argument.Comparison → Audit.Argument.Comparison),
      D f → f ≠ id → Audit.Arbitrary.Endpoints W)
  (h :
    Audit.Arbitrary.Admits
      (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N)))
      t.table Audit.Arbitrary.permissive) :
  W t
```

**Direct references** [`Arbitrary.Outputs.control_covers`](Arbitrary.md#auditarbitraryoutputscontrol_covers) · [`Arbitrary.Outputs.locate_entry`](Arbitrary.md#auditarbitraryoutputslocate_entry) · [`Arbitrary.Outputs.separator_banned`](Arbitrary.md#auditarbitraryoutputsseparator_banned) · [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits)

### `Audit.Arbitrary.Outputs.catalog_strict`

[Proof](../../Audit/Arbitrary/Catalog.lean#L160) · [Axioms](../axiomas.txt#L1569) · Parameters 9 · Proof parameters 3 · Transitive theorems 25

```lean
Audit.Arbitrary.Outputs.catalog_strict.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {t : Audit.Arbitrary.Scenario} {D : Audit.Arbitrary.Renamings}
  (hl : Audit.Arbitrary.Outputs.Limits W C P N) (hc : Audit.Arbitrary.Respects D C)
  (h :
    Audit.Arbitrary.Admits
      (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N)))
      t.table Audit.Arbitrary.strict) :
  C t
```

**Direct references** [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits)

### `Audit.Arbitrary.Outputs.catalog_admits`

[Proof](../../Audit/Arbitrary/Catalog.lean#L177) · [Axioms](../axiomas.txt#L1570) · Parameters 11 · Proof parameters 4 · Transitive theorems 25

```lean
Audit.Arbitrary.Outputs.catalog_admits.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {s : Audit.Arbitrary.Scenario} {D : Audit.Arbitrary.Renamings} (hd : D id)
  (hl : Audit.Arbitrary.Outputs.Limits W C P N) (hs : W s) {b : Prop} (hc : b → C s) :
  Audit.Arbitrary.Admits
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N)))
    s.table fun x x_1 => b
```

**Direct references** [`Arbitrary.canonical_admits`](Arbitrary.md#auditarbitrarycanonical_admits)

### `Audit.Arbitrary.Outputs.catalog_fits`

[Proof](../../Audit/Arbitrary/Catalog.lean#L197) · [Axioms](../axiomas.txt#L1571) · Parameters 10 · Proof parameters 5 · Transitive theorems 35

```lean
Audit.Arbitrary.Outputs.catalog_fits.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {D : Audit.Arbitrary.Renamings} (hd : D id) (hl : Audit.Arbitrary.Outputs.Limits W C P N)
  (hn : Audit.Arbitrary.Nested W C)
  (hw :
    ∀ (f : Audit.Argument.Comparison → Audit.Argument.Comparison),
      D f → f ≠ id → Audit.Arbitrary.Endpoints W)
  (hc : Audit.Arbitrary.Respects D C) :
  Audit.Arbitrary.Outputs.Fits
    (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical (Audit.Arbitrary.Outputs.catalog D W C P N))) W C
    P N
```

**Direct references** [`Arbitrary.Outputs.catalog_admits`](Arbitrary.md#auditarbitraryoutputscatalog_admits) · [`Arbitrary.Outputs.catalog_outputs`](Arbitrary.md#auditarbitraryoutputscatalog_outputs) · [`Arbitrary.Outputs.catalog_strict`](Arbitrary.md#auditarbitraryoutputscatalog_strict) · [`Arbitrary.Outputs.catalog_weak`](Arbitrary.md#auditarbitraryoutputscatalog_weak)

### `Audit.Arbitrary.Outputs.exact_arbitrary_iff`

[Proof](../../Audit/Arbitrary/Catalog.lean#L210) · [Axioms](../axiomas.txt#L1572) · Parameters 4 · Proof parameters 0 · Transitive theorems 51

```lean
Audit.Arbitrary.Outputs.exact_arbitrary_iff.{u} (W C : Audit.Arbitrary.Spectrum) (P N : Prop) :
  Audit.Arbitrary.Outputs.ArbitraryFits W C P N ↔
    Audit.Arbitrary.Nested W C ∧ Audit.Arbitrary.Outputs.Limits W C P N
```

**Direct references** [`Arbitrary.HasSpectra.nested`](Arbitrary.md#auditarbitraryhasspectranested) · [`Arbitrary.Outputs.catalog_fits`](Arbitrary.md#auditarbitraryoutputscatalog_fits) · [`Arbitrary.Outputs.catalog_modal`](Arbitrary.md#auditarbitraryoutputscatalog_modal) · [`Arbitrary.Outputs.limits`](Arbitrary.md#auditarbitraryoutputslimits) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.respects_id`](Arbitrary.md#auditarbitraryrespects_id)

### `Audit.Arbitrary.Outputs.exact_atomic_iff`

[Proof](../../Audit/Arbitrary/Catalog.lean#L218) · [Axioms](../axiomas.txt#L1573) · Parameters 4 · Proof parameters 0 · Transitive theorems 58

```lean
Audit.Arbitrary.Outputs.exact_atomic_iff.{u} (W C : Audit.Arbitrary.Spectrum) (P N : Prop) :
  Audit.Arbitrary.Outputs.AtomicFits W C P N ↔
    Audit.Arbitrary.AtomicConditions W C ∧ Audit.Arbitrary.Outputs.Limits W C P N
```

**Direct references** [`Arbitrary.HasSpectra.atomic`](Arbitrary.md#auditarbitraryhasspectraatomic) · [`Arbitrary.Outputs.catalog_fits`](Arbitrary.md#auditarbitraryoutputscatalog_fits) · [`Arbitrary.Outputs.catalog_modal`](Arbitrary.md#auditarbitraryoutputscatalog_modal) · [`Arbitrary.Outputs.catalog_substitution`](Arbitrary.md#auditarbitraryoutputscatalog_substitution) · [`Arbitrary.Outputs.limits`](Arbitrary.md#auditarbitraryoutputslimits) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes) · [`Arbitrary.respects_all`](Arbitrary.md#auditarbitraryrespects_all)

## [Audit/Arbitrary/Certification.lean](../../Audit/Arbitrary/Certification.lean)

### `Audit.Arbitrary.reads_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L49) · [Axioms](../axiomas.txt#L1574) · Parameters 5 · Proof parameters 0 · Transitive theorems 0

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

[Proof](../../Audit/Arbitrary/Certification.lean#L69) · [Axioms](../axiomas.txt#L1575) · Parameters 4 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.admits_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    Audit.Arbitrary.Compatible S (Audit.Arbitrary.required S T) (Audit.Arbitrary.forbidden S T K)
```

**Direct references** [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff)

### `Audit.Arbitrary.Reads.contains`

[Proof](../../Audit/Arbitrary/Certification.lean#L73) · [Axioms](../axiomas.txt#L1576) · Parameters 8 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Reads.contains.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} {d : L → Prop} (h : Audit.Arbitrary.Reads S T K d) {p : L}
  (hp : Audit.Arbitrary.least S T p) : d p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff)

### `Audit.Arbitrary.least_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L76) · [Axioms](../axiomas.txt#L1577) · Parameters 4 · Proof parameters 0 · Transitive theorems 5

```lean
Audit.Arbitrary.least_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Reads S T K (Audit.Arbitrary.least S T) ↔ Audit.Arbitrary.Admits S T K
```

**Direct references** [`Arbitrary.admits_iff`](Arbitrary.md#auditarbitraryadmits_iff) · [`Arbitrary.compatible_iff`](Arbitrary.md#auditarbitrarycompatible_iff) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed) · [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff)

### `Audit.Arbitrary.Admits.weaken`

[Proof](../../Audit/Arbitrary/Certification.lean#L83) · [Axioms](../axiomas.txt#L1578) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Admits.weaken.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K J : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Admits S T K)
  (sub : ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), J i c → K i c) :
  Audit.Arbitrary.Admits S T J
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.certification_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L90) · [Axioms](../axiomas.txt#L1579) · Parameters 4 · Proof parameters 0 · Transitive theorems 6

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

[Proof](../../Audit/Arbitrary/Certification.lean#L105) · [Axioms](../axiomas.txt#L1580) · Parameters 4 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.greatest_policy.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    Audit.Arbitrary.Admits S T Audit.Arbitrary.permissive ∧
      ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), K i c → Audit.Arbitrary.safe S T i c
```

**Direct references** [`Arbitrary.certification_iff`](Arbitrary.md#auditarbitrarycertification_iff)

### `Audit.Arbitrary.joint_certification`

[Proof](../../Audit/Arbitrary/Certification.lean#L111) · [Axioms](../axiomas.txt#L1581) · Parameters 5 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.joint_certification.{u, v} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T : Audit.Arbitrary.Table} {ι : Type v} (policies : ι → Audit.Arbitrary.Table) :
  (Audit.Arbitrary.Admits S T fun i c => ∃ j, policies j i c) ↔
    Audit.Arbitrary.Admits S T Audit.Arbitrary.permissive ∧
      ∀ (j : ι), Audit.Arbitrary.Admits S T (policies j)
```

**Direct references** [`Arbitrary.Admits.weaken`](Arbitrary.md#auditarbitraryadmitsweaken) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.finite_test`

[Proof](../../Audit/Arbitrary/Certification.lean#L122) · [Axioms](../axiomas.txt#L1582) · Parameters 4 · Proof parameters 0 · Transitive theorems 10

```lean
Audit.Arbitrary.finite_test.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    ∀ (rs : List (Audit.Arbitrary.Sequent L)),
      Audit.Arbitrary.Available S rs → Audit.Arbitrary.Admits (Audit.Arbitrary.fragment S rs) T K
```

**Direct references** [`Arbitrary.admits_iff`](Arbitrary.md#auditarbitraryadmits_iff) · [`Arbitrary.compactness`](Arbitrary.md#auditarbitrarycompactness)

### `Audit.Arbitrary.permissive_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L134) · [Axioms](../axiomas.txt#L1583) · Parameters 3 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.permissive_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop} :
  Audit.Arbitrary.Reads S Audit.Arbitrary.actual Audit.Arbitrary.permissive d ↔ Audit.Arbitrary.Reading S d
```

**Direct references** [`Arbitrary.Reading.correct`](Complementos.md#auditarbitraryreadingcorrect) · [`Arbitrary.Reading.equality`](Complementos.md#auditarbitraryreadingequality) · [`Arbitrary.Reading.objection`](Complementos.md#auditarbitraryreadingobjection) · [`Arbitrary.Reading.project`](Complementos.md#auditarbitraryreadingproject)

### `Audit.Arbitrary.strict_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L138) · [Axioms](../axiomas.txt#L1584) · Parameters 3 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.strict_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {d : L → Prop} :
  Audit.Arbitrary.Reads S Audit.Arbitrary.actual Audit.Arbitrary.strict d ↔
    Audit.Arbitrary.Reading S d ∧ Audit.Reduction.Unknown.Certifies S d
```

**Direct references** [`Arbitrary.Reading.correct`](Complementos.md#auditarbitraryreadingcorrect) · [`Arbitrary.Reading.equality`](Complementos.md#auditarbitraryreadingequality) · [`Arbitrary.Reading.objection`](Complementos.md#auditarbitraryreadingobjection) · [`Arbitrary.Reading.project`](Complementos.md#auditarbitraryreadingproject)

### `Audit.Arbitrary.positive_hull_iff`

[Proof](../../Audit/Arbitrary/Certification.lean#L144) · [Axioms](../axiomas.txt#L1585) · Parameters 0 · Proof parameters 0 · Transitive theorems 471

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

[Proof](../../Audit/Arbitrary/Certification.lean#L159) · [Axioms](../axiomas.txt#L1586) · Parameters 0 · Proof parameters 0 · Transitive theorems 461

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

[Proof](../../Audit/Arbitrary/Closure.lean#L36) · [Axioms](../axiomas.txt#L1587) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.hull_closed.{u} {L : Type u} (S : Audit.Arbitrary.Language L) (G : L → Prop) :
  Audit.Arbitrary.Closed S (Audit.Arbitrary.Hull S G)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Closed.contains`

[Proof](../../Audit/Arbitrary/Closure.lean#L39) · [Axioms](../axiomas.txt#L1588) · Parameters 8 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Closed.contains.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G d : L → Prop} {p : L}
  (hd : Audit.Arbitrary.Closed S d) (hg : ∀ (p : L), G p → d p) (hp : Audit.Arbitrary.Hull S G p) : d p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.hull_iff`

[Proof](../../Audit/Arbitrary/Closure.lean#L47) · [Axioms](../axiomas.txt#L1589) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.hull_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L} :
  Audit.Arbitrary.Hull S G p ↔ ∀ (d : L → Prop), Audit.Arbitrary.Closed S d → (∀ (q : L), G q → d q) → d p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Hull.bind`

[Proof](../../Audit/Arbitrary/Closure.lean#L52) · [Axioms](../axiomas.txt#L1590) · Parameters 7 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Hull.bind.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G H : L → Prop} {p : L}
  (h : Audit.Arbitrary.Hull S G p) (k : ∀ (q : L), G q → Audit.Arbitrary.Hull S H q) :
  Audit.Arbitrary.Hull S H p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.Hull.mono`

[Proof](../../Audit/Arbitrary/Closure.lean#L55) · [Axioms](../axiomas.txt#L1591) · Parameters 7 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Hull.mono.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G H : L → Prop} {p : L}
  (h : Audit.Arbitrary.Hull S G p) (k : ∀ (q : L), G q → H q) : Audit.Arbitrary.Hull S H p
```

**Direct references** [`Arbitrary.Hull.bind`](Arbitrary.md#auditarbitraryhullbind)

### `Audit.Arbitrary.hull_idempotent`

[Proof](../../Audit/Arbitrary/Closure.lean#L58) · [Axioms](../axiomas.txt#L1592) · Parameters 4 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.hull_idempotent.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L} :
  Audit.Arbitrary.Hull S (Audit.Arbitrary.Hull S G) p ↔ Audit.Arbitrary.Hull S G p
```

**Direct references** [`Arbitrary.Hull.bind`](Arbitrary.md#auditarbitraryhullbind)

### `Audit.Arbitrary.closed_intersection`

[Proof](../../Audit/Arbitrary/Closure.lean#L63) · [Axioms](../axiomas.txt#L1593) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.closed_intersection.{u, u_1} {L : Type u} {S : Audit.Arbitrary.Language L} {ι : Sort u_1}
  {D : ι → L → Prop} (h : ∀ (i : ι), Audit.Arbitrary.Closed S (D i)) :
  Audit.Arbitrary.Closed S fun q => ∀ (i : ι), D i q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.compatible_iff`

[Proof](../../Audit/Arbitrary/Closure.lean#L68) · [Axioms](../axiomas.txt#L1594) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.compatible_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  Audit.Arbitrary.Compatible S G F ↔ ∀ (q : L), F q → ¬Audit.Arbitrary.Hull S G q
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.conflict_iff`

[Proof](../../Audit/Arbitrary/Closure.lean#L76) · [Axioms](../axiomas.txt#L1595) · Parameters 4 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.conflict_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  ¬Audit.Arbitrary.Compatible S G F ↔ ∃ q, F q ∧ Audit.Arbitrary.Hull S G q
```

**Direct references** [`Arbitrary.compatible_iff`](Arbitrary.md#auditarbitrarycompatible_iff)

## [Audit/Arbitrary/Compactness.lean](../../Audit/Arbitrary/Compactness.lean)

### `Audit.Arbitrary.fragment_mono`

[Proof](../../Audit/Arbitrary/Compactness.lean#L28) · [Axioms](../axiomas.txt#L1596) · Parameters 10 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.fragment_mono.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {p : L} {xs ys : List L}
  {rs ss : List (Audit.Arbitrary.Sequent L)}
  (h : Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) p) (hx : xs ⊆ ys)
  (hr : rs ⊆ ss) : Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S ss) (fun x => x ∈ ys) p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.fragment_sound`

[Proof](../../Audit/Arbitrary/Compactness.lean#L36) · [Axioms](../axiomas.txt#L1597) · Parameters 9 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.fragment_sound.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G : L → Prop} {p : L}
  {xs : List L} {rs : List (Audit.Arbitrary.Sequent L)}
  (h : Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) p)
  (hx : ∀ (x : L), x ∈ xs → G x) (hr : Audit.Arbitrary.Available S rs) : Audit.Arbitrary.Hull S G p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.gather_supports`

[Proof](../../Audit/Arbitrary/Compactness.lean#L46) · [Axioms](../axiomas.txt#L1598) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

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

[Proof](../../Audit/Arbitrary/Compactness.lean#L65) · [Axioms](../axiomas.txt#L1599) · Parameters 5 · Proof parameters 1 · Transitive theorems 2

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

[Proof](../../Audit/Arbitrary/Compactness.lean#L88) · [Axioms](../axiomas.txt#L1600) · Parameters 4 · Proof parameters 0 · Transitive theorems 7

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

[Proof](../../Audit/Arbitrary/Compactness.lean#L100) · [Axioms](../axiomas.txt#L1601) · Parameters 4 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.finite_obstruction.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {G F : L → Prop} :
  ¬Audit.Arbitrary.Compatible S G F ↔
    ∃ xs rs q,
      (∀ (x : L), x ∈ xs → G x) ∧
        Audit.Arbitrary.Available S rs ∧
          F q ∧ Audit.Arbitrary.Hull (Audit.Arbitrary.fragment S rs) (fun x => x ∈ xs) q
```

**Direct references** [`Arbitrary.conflict_iff`](Arbitrary.md#auditarbitraryconflict_iff) · [`Arbitrary.finite_support`](Arbitrary.md#auditarbitraryfinite_support) · [`Arbitrary.fragment_sound`](Arbitrary.md#auditarbitraryfragment_sound)

## [Audit/Arbitrary/Disjunction.lean](../../Audit/Arbitrary/Disjunction.lean)

### `Audit.Arbitrary.reads_signs`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L18) · [Axioms](../axiomas.txt#L1602) · Parameters 5 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.reads_signs.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {T K : Audit.Arbitrary.Table}
  {d : L → Prop} :
  Audit.Arbitrary.Reads S T K d ↔
    Audit.Arbitrary.Closed S d ∧
      (Audit.Arbitrary.Covers T fun a => d (Audit.Arbitrary.form S a)) ∧
        ∀ (a : Audit.Arbitrary.Literal), Audit.Arbitrary.banned T K a → ¬d (Audit.Arbitrary.form S a)
```

**Direct references** [`Arbitrary.forbidden_eq`](Arbitrary.md#auditarbitraryforbidden_eq) · [`Arbitrary.reads_iff`](Arbitrary.md#auditarbitraryreads_iff) · [`Arbitrary.required_eq`](Arbitrary.md#auditarbitraryrequired_eq)

### `Audit.Arbitrary.Reads.replace`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L32) · [Axioms](../axiomas.txt#L1603) · Parameters 9 · Proof parameters 3 · Transitive theorems 4

```lean
Audit.Arbitrary.Reads.replace.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} {d e : L → Prop} (h : Audit.Arbitrary.Reads S T K d)
  (he : Audit.Arbitrary.Closed S e)
  (hrow : ∀ (a : Audit.Arbitrary.Literal), e (Audit.Arbitrary.form S a) ↔ d (Audit.Arbitrary.form S a)) :
  Audit.Arbitrary.Reads S T K e
```

**Direct references** [`Arbitrary.reads_signs`](Arbitrary.md#auditarbitraryreads_signs)

### `Audit.Arbitrary.two_models`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L42) · [Axioms](../axiomas.txt#L1604) · Parameters 7 · Proof parameters 2 · Transitive theorems 10

```lean
Audit.Arbitrary.two_models.{u} {T K : Audit.Arbitrary.Table}
  {D : Audit.Modal.Family Audit.Argument.Comparison} {r : Audit.Arbitrary.Transport.Arrows}
  (hc : Audit.Arbitrary.Transport.Captures (fun {U} => D) r) {d : ULift Audit.Argument.Statement → Prop}
  (hd : Audit.Arbitrary.Reads (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => D)) T K d) :
  ∃ M N,
    D M ∧
      D N ∧
        (Audit.Arbitrary.Reads (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => D)) T K
            fun p =>
            Audit.Arbitrary.atPoint M Audit.Modal.World.ordinary p ∧
              Audit.Arbitrary.atPoint N Audit.Modal.World.ordinary p) ∧
          ∀ (a : Audit.Arbitrary.Literal),
            Audit.Arbitrary.signs M a ∧ Audit.Arbitrary.signs N a ↔
              d (Audit.Arbitrary.form (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => D)) a)
```

**Direct references** [`Arbitrary.Reads.replace`](Arbitrary.md#auditarbitraryreadsreplace) · [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.closed_point`](Arbitrary.md#auditarbitraryclosed_point) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down)

### `Audit.Arbitrary.Disjunction.return_to_A`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L84) · [Axioms](../axiomas.txt#L1605) · Parameters 9 · Proof parameters 4 · Transitive theorems 45

```lean
Audit.Arbitrary.Disjunction.return_to_A.{u} {T K : Audit.Arbitrary.Table}
  {U : Audit.Argument.Comparison → Prop} {e : ULift Audit.Argument.Statement → Prop}
  (h : Audit.Arbitrary.Opposed T)
  (hd : Audit.Arbitrary.Reads Audit.Arbitrary.Disjunction.SystemLanguage T K e)
  (hr : Audit.Arbitrary.Disjunction.Resolves U e) (c : Audit.Argument.Comparison) (hc : U c) :
  e { down := Audit.Argument.separation Audit.Modal.World.A c }
```

**Direct references** [`Reduction.Sources.extra_inbox`](Reduction.md#auditreductionsourcesextra_inbox)

### `Audit.Arbitrary.Disjunction.resolves_iff`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L89) · [Axioms](../axiomas.txt#L1606) · Parameters 4 · Proof parameters 1 · Transitive theorems 65

```lean
Audit.Arbitrary.Disjunction.resolves_iff.{u} {T K : Audit.Arbitrary.Table}
  {U : Audit.Argument.Comparison → Prop} (h : Audit.Arbitrary.Opposed T) :
  (∃ d,
      Audit.Arbitrary.Reads Audit.Arbitrary.Disjunction.SystemLanguage T K d ∧
        Audit.Arbitrary.Disjunction.Resolves U d) ↔
    (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary ∧
        ∀ (c : Audit.Argument.Comparison), U c → ¬K Audit.Modal.World.A c
```

**Direct references** [`Arbitrary.Disjunction.return_to_A`](Arbitrary.md#auditarbitrarydisjunctionreturn_to_a) · [`Arbitrary.Transport.inbox_exact`](Arbitrary.md#auditarbitrarytransportinbox_exact) · [`Arbitrary.Transport.row_iff`](Arbitrary.md#auditarbitrarytransportrow_iff) · [`Arbitrary.inbox_policy`](Arbitrary.md#auditarbitraryinbox_policy)

### `Audit.Arbitrary.Disjunction.doubleSource_model`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L121) · [Axioms](../axiomas.txt#L1607) · Parameters 0 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.Disjunction.doubleSource_model :
  Audit.Reduction.Inbox.models Audit.Arbitrary.Disjunction.doubleSource
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.generated_iff`](Modal.md#auditmodalreportsgenerated_iff) · [`Reduction.Inbox.common_sign`](Reduction.md#auditreductioninboxcommon_sign)

### `Audit.Arbitrary.Disjunction.single_of_policy`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L128) · [Axioms](../axiomas.txt#L1608) · Parameters 6 · Proof parameters 4 · Transitive theorems 46

```lean
Audit.Arbitrary.Disjunction.single_of_policy.{u} {T K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Opposed T) (ho : ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c)
  (hk : Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary)
  (ha : Audit.Arbitrary.OpenAt K Audit.Modal.World.A) : Audit.Arbitrary.Disjunction.Single T K
```

**Direct references** [`Arbitrary.Disjunction.doubleSource_model`](Arbitrary.md#auditarbitrarydisjunctiondoublesource_model) · [`Arbitrary.closed_point`](Arbitrary.md#auditarbitraryclosed_point) · [`Reduction.Inbox.adequacy`](Reduction.md#auditreductioninboxadequacy)

### `Audit.Arbitrary.Disjunction.single_prime`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L146) · [Axioms](../axiomas.txt#L1609) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Disjunction.single_prime.{u} {T K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Disjunction.Single T K) :
  ∃ d,
    Audit.Arbitrary.Reads Audit.Arbitrary.Disjunction.SystemLanguage T K d ∧
      Audit.Arbitrary.Disjunction.Prime d
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Disjunction.prime_policy`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L150) · [Axioms](../axiomas.txt#L1610) · Parameters 4 · Proof parameters 2 · Transitive theorems 66

```lean
Audit.Arbitrary.Disjunction.prime_policy.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T)
  (hp :
    ∃ d,
      Audit.Arbitrary.Reads Audit.Arbitrary.Disjunction.SystemLanguage T K d ∧
        Audit.Arbitrary.Disjunction.Prime d) :
  (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
    Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary ∧ Audit.Arbitrary.OpenAt K Audit.Modal.World.A
```

**Direct references** [`Arbitrary.Disjunction.resolves_iff`](Arbitrary.md#auditarbitrarydisjunctionresolves_iff)

### `Audit.Arbitrary.Disjunction.single_iff`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L158) · [Axioms](../axiomas.txt#L1611) · Parameters 3 · Proof parameters 1 · Transitive theorems 80

```lean
Audit.Arbitrary.Disjunction.single_iff.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Disjunction.Single T K ↔
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Identification.Derives) T K
```

**Direct references** [`Arbitrary.Disjunction.prime_policy`](Arbitrary.md#auditarbitrarydisjunctionprime_policy) · [`Arbitrary.Disjunction.single_of_policy`](Arbitrary.md#auditarbitrarydisjunctionsingle_of_policy) · [`Arbitrary.Disjunction.single_prime`](Arbitrary.md#auditarbitrarydisjunctionsingle_prime) · [`Arbitrary.identification_policy`](Arbitrary.md#auditarbitraryidentification_policy)

### `Audit.Arbitrary.Disjunction.prime_iff`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L163) · [Axioms](../axiomas.txt#L1612) · Parameters 3 · Proof parameters 1 · Transitive theorems 81

```lean
Audit.Arbitrary.Disjunction.prime_iff.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  (∃ d,
      Audit.Arbitrary.Reads Audit.Arbitrary.Disjunction.SystemLanguage T K d ∧
        Audit.Arbitrary.Disjunction.Prime d) ↔
    Audit.Arbitrary.Disjunction.Single T K
```

**Direct references** [`Arbitrary.Disjunction.prime_policy`](Arbitrary.md#auditarbitrarydisjunctionprime_policy) · [`Arbitrary.Disjunction.single_iff`](Arbitrary.md#auditarbitrarydisjunctionsingle_iff) · [`Arbitrary.Disjunction.single_prime`](Arbitrary.md#auditarbitrarydisjunctionsingle_prime) · [`Arbitrary.identification_policy`](Arbitrary.md#auditarbitraryidentification_policy)

### `Audit.Arbitrary.Disjunction.exactly_two_iff`

[Proof](../../Audit/Arbitrary/Disjunction.lean#L171) · [Axioms](../axiomas.txt#L1613) · Parameters 3 · Proof parameters 1 · Transitive theorems 87

```lean
Audit.Arbitrary.Disjunction.exactly_two_iff.{u} {T K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Opposed T) :
  (∃ M N,
        Audit.Reduction.Inbox.models M ∧
          Audit.Reduction.Inbox.models N ∧
            Audit.Arbitrary.Reads Audit.Arbitrary.Disjunction.SystemLanguage T K fun p =>
              Audit.Arbitrary.atPoint M Audit.Modal.World.ordinary p ∧
                Audit.Arbitrary.atPoint N Audit.Modal.World.ordinary p) ∧
      ¬Audit.Arbitrary.Disjunction.Single T K ↔
    (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary ∧ ¬Audit.Arbitrary.OpenAt K Audit.Modal.World.A
```

**Direct references** [`Arbitrary.Disjunction.single_iff`](Arbitrary.md#auditarbitrarydisjunctionsingle_iff) · [`Arbitrary.Transport.fill_inbox`](Arbitrary.md#auditarbitrarytransportfill_inbox) · [`Arbitrary.Transport.named_incoming`](Arbitrary.md#auditarbitrarytransportnamed_incoming) · [`Arbitrary.identification_policy`](Arbitrary.md#auditarbitraryidentification_policy) · [`Arbitrary.inbox_policy`](Arbitrary.md#auditarbitraryinbox_policy) · [`Arbitrary.two_models`](Arbitrary.md#auditarbitrarytwo_models) · [`Reduction.Inbox.calculus_eq`](Reduction.md#auditreductioninboxcalculus_eq)

## [Audit/Arbitrary/Interface.lean](../../Audit/Arbitrary/Interface.lean)

### `Audit.Arbitrary.visible_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L46) · [Axioms](../axiomas.txt#L1614) · Parameters 4 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.visible_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {X : Audit.Arbitrary.Row}
  {a : Audit.Arbitrary.Literal} :
  Audit.Arbitrary.visible S X a ↔
    ∀ (Y : Audit.Arbitrary.Row),
      Audit.Arbitrary.Realizes S Y → (∀ (b : Audit.Arbitrary.Literal), X b → Y b) → Y a
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.realizes_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L58) · [Axioms](../axiomas.txt#L1615) · Parameters 3 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.realizes_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {X : Audit.Arbitrary.Row} :
  Audit.Arbitrary.Realizes S X ↔ ∀ (a : Audit.Arbitrary.Literal), Audit.Arbitrary.visible S X a → X a
```

**Direct references** [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.realizes_moore`

[Proof](../../Audit/Arbitrary/Interface.lean#L64) · [Axioms](../axiomas.txt#L1616) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.realizes_moore.{u} {L : Type u} (S : Audit.Arbitrary.Language L) :
  Audit.Arbitrary.Moore (Audit.Arbitrary.Realizes S)
```

**Direct references** [`Arbitrary.realizes_iff`](Arbitrary.md#auditarbitraryrealizes_iff) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.admits_rows`

[Proof](../../Audit/Arbitrary/Interface.lean#L69) · [Axioms](../axiomas.txt#L1617) · Parameters 4 · Proof parameters 0 · Transitive theorems 0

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

[Proof](../../Audit/Arbitrary/Interface.lean#L83) · [Axioms](../axiomas.txt#L1618) · Parameters 7 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.admits_congr.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {R : Audit.Arbitrary.Language M}
  (h : ∀ (X : Audit.Arbitrary.Row), Audit.Arbitrary.Realizes S X ↔ Audit.Arbitrary.Realizes R X)
  (T K : Audit.Arbitrary.Table) : Audit.Arbitrary.Admits S T K ↔ Audit.Arbitrary.Admits R T K
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.regular_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L92) · [Axioms](../axiomas.txt#L1619) · Parameters 2 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.regular_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L} :
  Audit.Arbitrary.Regular S ↔
    ∀ (Γ : List L) (p : L), S.derives Γ p ↔ Audit.Arbitrary.Hull S (fun x => x ∈ Γ) p
```

**Direct references** [`Arbitrary.Closed.contains`](Arbitrary.md#auditarbitraryclosedcontains) · [`Arbitrary.hull_closed`](Arbitrary.md#auditarbitraryhull_closed)

### `Audit.Arbitrary.instance_regular_of`

[Proof](../../Audit/Arbitrary/Interface.lean#L102) · [Axioms](../axiomas.txt#L1620) · Parameters 3 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.instance_regular_of.{u} {R : Audit.Existence.Logic} (ht : Audit.Modal.Tarski R)
  (he :
    ∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
      ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.holds_conj`](General.md#auditmodalholds_conj)

### `Audit.Arbitrary.instance_regular`

[Proof](../../Audit/Arbitrary/Interface.lean#L123) · [Axioms](../axiomas.txt#L1621) · Parameters 2 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.instance_regular.{u} {R : Audit.Existence.Logic} (h : Audit.Modal.System R) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Arbitrary.instance_regular_of`](Arbitrary.md#auditarbitraryinstance_regular_of) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension)

### `Audit.Arbitrary.literal_iff`

[Proof](../../Audit/Arbitrary/Interface.lean#L129) · [Axioms](../axiomas.txt#L1622) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.literal_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) (Γ : List Audit.Arbitrary.Literal) (a : Audit.Arbitrary.Literal) :
  S.derives (List.map (Audit.Arbitrary.form S) Γ) (Audit.Arbitrary.form S a) ↔
    ∀ (X : Audit.Arbitrary.Row),
      Audit.Arbitrary.Realizes S X → (∀ (b : Audit.Arbitrary.Literal), b ∈ Γ → X b) → X a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.literals_complete`

[Proof](../../Audit/Arbitrary/Interface.lean#L151) · [Axioms](../axiomas.txt#L1623) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.literals_complete (a : Audit.Arbitrary.Literal) : a ∈ Audit.Arbitrary.literals
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.literals_size`

[Proof](../../Audit/Arbitrary/Interface.lean#L155) · [Axioms](../axiomas.txt#L1624) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.literals_size : Audit.Arbitrary.literals.Nodup ∧ Audit.Arbitrary.literals.length = 12
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.mem_listing`

[Proof](../../Audit/Arbitrary/Interface.lean#L162) · [Axioms](../axiomas.txt#L1625) · Parameters 2 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.mem_listing {X : Audit.Arbitrary.Row} {a : Audit.Arbitrary.Literal} :
  a ∈ Audit.Arbitrary.listing X ↔ X a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.listing_test`

[Proof](../../Audit/Arbitrary/Interface.lean#L165) · [Axioms](../axiomas.txt#L1626) · Parameters 4 · Proof parameters 1 · Transitive theorems 7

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

[Proof](../../Audit/Arbitrary/Interface.lean#L169) · [Axioms](../axiomas.txt#L1627) · Parameters 6 · Proof parameters 2 · Transitive theorems 8

```lean
Audit.Arbitrary.literal_equivalence.{u, v} {L : Type u} {M : Type v} {S : Audit.Arbitrary.Language L}
  {R : Audit.Arbitrary.Language M} (hs : Audit.Arbitrary.Regular S) (hr : Audit.Arbitrary.Regular R) :
  (∀ (X : Audit.Arbitrary.Row), Audit.Arbitrary.Realizes S X ↔ Audit.Arbitrary.Realizes R X) ↔
    ∀ (Γ : List Audit.Arbitrary.Literal) (a : Audit.Arbitrary.Literal),
      S.derives (List.map (Audit.Arbitrary.form S) Γ) (Audit.Arbitrary.form S a) ↔
        R.derives (List.map (Audit.Arbitrary.form R) Γ) (Audit.Arbitrary.form R a)
```

**Direct references** [`Arbitrary.listing_test`](Arbitrary.md#auditarbitrarylisting_test) · [`Arbitrary.literal_iff`](Arbitrary.md#auditarbitraryliteral_iff)

## [Audit/Arbitrary/Interpolation.lean](../../Audit/Arbitrary/Interpolation.lean)

### `Audit.Arbitrary.Interpolation.pull_closed_of`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L32) · [Axioms](../axiomas.txt#L1628) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Interpolation.pull_closed_of.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation}
  (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (σ : Audit.Argument.Comparison → Audit.Argument.Statement)
  (hs :
    ∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
      ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄,
      R Γ p → R (List.map (Audit.Modal.Formula.subst σ) Γ) (Audit.Modal.Formula.subst σ p)) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) (Audit.Arbitrary.Interpolation.pull d σ)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Interpolation.pull_closed`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L47) · [Axioms](../axiomas.txt#L1629) · Parameters 5 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Interpolation.pull_closed.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} (hs : Audit.Modal.System R)
  (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (σ : Audit.Argument.Comparison → Audit.Argument.Statement) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) (Audit.Arbitrary.Interpolation.pull d σ)
```

**Direct references** [`Arbitrary.Interpolation.pull_closed_of`](Arbitrary.md#auditarbitraryinterpolationpull_closed_of) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution)

### `Audit.Arbitrary.Interpolation.use_base`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L51) · [Axioms](../axiomas.txt#L1630) · Parameters 8 · Proof parameters 4 · Transitive theorems 0

```lean
Audit.Arbitrary.Interpolation.use_base.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p q : Audit.Argument.Statement}
  (ext :
    ∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
      ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p)
  (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d) (he : Audit.Modal.Entails [p] q)
  (hp : d { down := p }) : d { down := q }
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Interpolation.use_one`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L56) · [Axioms](../axiomas.txt#L1631) · Parameters 8 · Proof parameters 4 · Transitive theorems 2

```lean
Audit.Arbitrary.Interpolation.use_one.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p q : Audit.Argument.Statement}
  (hs : Audit.Modal.System R) (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (he : Audit.Modal.Entails [p] q) (hp : d { down := p }) : d { down := q }
```

**Direct references** [`Arbitrary.Interpolation.use_base`](Arbitrary.md#auditarbitraryinterpolationuse_base) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension)

### `Audit.Arbitrary.Interpolation.use_two`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L60) · [Axioms](../axiomas.txt#L1632) · Parameters 10 · Proof parameters 5 · Transitive theorems 1

```lean
Audit.Arbitrary.Interpolation.use_two.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p q : Audit.Argument.Statement}
  (hs : Audit.Modal.System R) (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  {r : Audit.Argument.Statement} (he : Audit.Modal.Entails [p, q] r) (hp : d { down := p })
  (hq : d { down := q }) : d { down := r }
```

**Direct references** [`Modal.System.extension`](Complementos.md#auditmodalsystemextension)

### `Audit.Arbitrary.Interpolation.lift_yes`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L69) · [Axioms](../axiomas.txt#L1633) · Parameters 8 · Proof parameters 3 · Transitive theorems 3

```lean
Audit.Arbitrary.Interpolation.lift_yes.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} {i : Audit.Modal.World}
  (hs : Audit.Modal.System R) (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (j : Audit.Modal.World) (hp : Audit.Arbitrary.Interpolation.yes d i p) :
  Audit.Arbitrary.Interpolation.yes d j (Audit.Modal.Formula.atW i p)
```

**Direct references** [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one)

### `Audit.Arbitrary.Interpolation.lift_no`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L73) · [Axioms](../axiomas.txt#L1634) · Parameters 8 · Proof parameters 3 · Transitive theorems 3

```lean
Audit.Arbitrary.Interpolation.lift_no.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} {i : Audit.Modal.World}
  (hs : Audit.Modal.System R) (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (j : Audit.Modal.World) (hp : Audit.Arbitrary.Interpolation.no d i p) :
  Audit.Arbitrary.Interpolation.no d j (Audit.Modal.Formula.atW i p)
```

**Direct references** [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one)

### `Audit.Arbitrary.Interpolation.clash_iff`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L77) · [Axioms](../axiomas.txt#L1635) · Parameters 6 · Proof parameters 2 · Transitive theorems 4

```lean
Audit.Arbitrary.Interpolation.clash_iff.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} {i : Audit.Modal.World}
  (hs : Audit.Modal.System R) (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d) :
  Audit.Arbitrary.Interpolation.yes d i (Audit.Modal.Formula.conj p (Audit.Modal.Formula.neg p)) ↔
    Audit.Arbitrary.Interpolation.yes d i p ∧ Audit.Arbitrary.Interpolation.no d i p
```

**Direct references** [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one) · [`Arbitrary.Interpolation.use_two`](Arbitrary.md#auditarbitraryinterpolationuse_two)

### `Audit.Arbitrary.Interpolation.against_clash`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L86) · [Axioms](../axiomas.txt#L1636) · Parameters 7 · Proof parameters 3 · Transitive theorems 3

```lean
Audit.Arbitrary.Interpolation.against_clash.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} {i : Audit.Modal.World}
  (hs : Audit.Modal.System R) (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (hp : Audit.Arbitrary.Interpolation.yes d i p ∨ Audit.Arbitrary.Interpolation.no d i p) :
  Audit.Arbitrary.Interpolation.no d i (Audit.Modal.Formula.conj p (Audit.Modal.Formula.neg p))
```

**Direct references** [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one)

### `Audit.Arbitrary.Interpolation.middle`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L92) · [Axioms](../axiomas.txt#L1637) · Parameters 9 · Proof parameters 7 · Transitive theorems 0

```lean
Audit.Arbitrary.Interpolation.middle.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation}
  (h : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (ha :
    ∀ (c : Audit.Argument.Comparison),
      Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A (Audit.Modal.Formula.atom c))
  (hb :
    ∀ (c : Audit.Argument.Comparison),
      ¬Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.B (Audit.Modal.Formula.atom c))
  (hn :
    ∀ (c : Audit.Argument.Comparison),
      Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B (Audit.Modal.Formula.atom c))
  (hp :
    Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.ordinary
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.np))
  (hq :
    ¬Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.ordinary
        (Audit.Modal.Formula.atom Audit.Argument.Comparison.space))
  (hr :
    Audit.Arbitrary.Interpolation.no d Audit.Modal.World.ordinary
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.space)) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.npOnly.table
    Audit.Arbitrary.permissive
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Interpolation.splice`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L124) · [Axioms](../axiomas.txt#L1638) · Parameters 10 · Proof parameters 5 · Transitive theorems 9

```lean
Audit.Arbitrary.Interpolation.splice.{u} {R : Audit.Existence.Logic}
  {d₀ d₁ : Audit.Arbitrary.Interpolation.Designation} (hs : Audit.Modal.System R)
  (h₀ :
    Audit.Arbitrary.Reads (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.neither.table
      Audit.Arbitrary.permissive d₀)
  (h₁ :
    Audit.Arbitrary.Reads (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.both.table
      Audit.Arbitrary.permissive d₁)
  (a b : Audit.Argument.Comparison)
  (ha : Audit.Arbitrary.Interpolation.no d₀ Audit.Modal.World.A (Audit.Modal.Formula.atom a))
  (hb : Audit.Arbitrary.Interpolation.no d₁ Audit.Modal.World.ordinary (Audit.Modal.Formula.atom b)) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.npOnly.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Interpolation.lift_no`](Arbitrary.md#auditarbitraryinterpolationlift_no) · [`Arbitrary.Interpolation.lift_yes`](Arbitrary.md#auditarbitraryinterpolationlift_yes) · [`Arbitrary.Interpolation.middle`](Arbitrary.md#auditarbitraryinterpolationmiddle) · [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed)

### `Audit.Arbitrary.Interpolation.split`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L161) · [Axioms](../axiomas.txt#L1639) · Parameters 7 · Proof parameters 4 · Transitive theorems 10

```lean
Audit.Arbitrary.Interpolation.split.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} (hs : Audit.Modal.System R)
  (h :
    Audit.Arbitrary.Reads (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.both.table
      Audit.Arbitrary.permissive d)
  (a : Audit.Argument.Comparison)
  (ha : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.A (Audit.Modal.Formula.atom a))
  (ho : ¬Audit.Arbitrary.Interpolation.no d Audit.Modal.World.ordinary (Audit.Modal.Formula.atom a)) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.npOnly.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Interpolation.against_clash`](Arbitrary.md#auditarbitraryinterpolationagainst_clash) · [`Arbitrary.Interpolation.clash_iff`](Arbitrary.md#auditarbitraryinterpolationclash_iff) · [`Arbitrary.Interpolation.middle`](Arbitrary.md#auditarbitraryinterpolationmiddle) · [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed)

### `Audit.Arbitrary.Interpolation.forced_glut`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L191) · [Axioms](../axiomas.txt#L1640) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Interpolation.forced_glut.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {s : Audit.Arbitrary.Scenario}
  (h : Audit.Arbitrary.Reads (Audit.Arbitrary.instanceOf R) s.table Audit.Arbitrary.permissive d)
  (k : ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) s.table Audit.Arbitrary.strict) :
  ∃ i c, s.table i c ∧ Audit.Arbitrary.Interpolation.no d i (Audit.Modal.Formula.atom c)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.interpolate`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L203) · [Axioms](../axiomas.txt#L1641) · Parameters 6 · Proof parameters 5 · Transitive theorems 15

```lean
Audit.Arbitrary.interpolate.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (h₀ :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.neither.table
      Audit.Arbitrary.permissive)
  (h₁ :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.both.table
      Audit.Arbitrary.permissive)
  (k₀ :
    ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.neither.table
        Audit.Arbitrary.strict)
  (k₁ :
    ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.both.table
        Audit.Arbitrary.strict) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.npOnly.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Interpolation.forced_glut`](Arbitrary.md#auditarbitraryinterpolationforced_glut) · [`Arbitrary.Interpolation.splice`](Arbitrary.md#auditarbitraryinterpolationsplice) · [`Arbitrary.Interpolation.split`](Arbitrary.md#auditarbitraryinterpolationsplit)

### `Audit.Arbitrary.HasSpectra.structural`

[Proof](../../Audit/Arbitrary/Interpolation.lean#L223) · [Axioms](../axiomas.txt#L1642) · Parameters 5 · Proof parameters 2 · Transitive theorems 30

```lean
Audit.Arbitrary.HasSpectra.structural.{u} {R : Audit.Existence.Logic} {W C : Audit.Arbitrary.Spectrum}
  (h : Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf R) W C) (hs : Audit.Modal.System R) :
  Audit.Arbitrary.StructuralConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.atomic`](Arbitrary.md#auditarbitraryhasspectraatomic) · [`Arbitrary.interpolate`](Arbitrary.md#auditarbitraryinterpolate) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes)

## [Audit/Arbitrary/JointPatterns.lean](../../Audit/Arbitrary/JointPatterns.lean)

### `Audit.Arbitrary.JointPatterns.all_profiles`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L25) · [Axioms](../axiomas.txt#L1643) · Parameters 1 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.JointPatterns.all_profiles (x : Audit.Arbitrary.JointPatterns.Profile) :
  x ∈ Audit.Arbitrary.JointPatterns.profiles
```

**Direct references** [`Arbitrary.Patterns.complete`](Arbitrary.md#auditarbitrarypatternscomplete)

### `Audit.Arbitrary.JointPatterns.profile_complete`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L30) · [Axioms](../axiomas.txt#L1644) · Parameters 5 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.JointPatterns.profile_complete {W C : Audit.Arbitrary.Spectrum}
  (h : Audit.Arbitrary.Nested W C) (P N : Prop) :
  ∃ x, x.readings.W = W ∧ x.readings.C = C ∧ (x.positive = Bool.true ↔ P) ∧ (x.negative = Bool.true ↔ N)
```

**Direct references** [`Arbitrary.Patterns.pattern_complete`](Arbitrary.md#auditarbitrarypatternspattern_complete)

### `Audit.Arbitrary.JointPatterns.profile_ext`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L37) · [Axioms](../axiomas.txt#L1645) · Parameters 6 · Proof parameters 4 · Transitive theorems 2

```lean
Audit.Arbitrary.JointPatterns.profile_ext {x y : Audit.Arbitrary.JointPatterns.Profile}
  (hw : x.readings.W = y.readings.W) (hc : x.readings.C = y.readings.C)
  (hp : x.positive = Bool.true ↔ y.positive = Bool.true)
  (hn : x.negative = Bool.true ↔ y.negative = Bool.true) : x = y
```

**Direct references** [`Arbitrary.Patterns.pattern_ext`](Arbitrary.md#auditarbitrarypatternspattern_ext)

### `Audit.Arbitrary.JointPatterns.limits_spec`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L62) · [Axioms](../axiomas.txt#L1646) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.JointPatterns.limits_spec (x : Audit.Arbitrary.JointPatterns.Profile) :
  Audit.Arbitrary.JointPatterns.limitsCheck x = Bool.true ↔
    Audit.Arbitrary.Outputs.Limits x.readings.W x.readings.C (x.positive = Bool.true)
      (x.negative = Bool.true)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.JointPatterns.arbitrary_spec`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L83) · [Axioms](../axiomas.txt#L1647) · Parameters 1 · Proof parameters 0 · Transitive theorems 56

```lean
Audit.Arbitrary.JointPatterns.arbitrary_spec.{u} (x : Audit.Arbitrary.JointPatterns.Profile) :
  x ∈ Audit.Arbitrary.JointPatterns.arbitrary ↔
    Audit.Arbitrary.Outputs.ArbitraryFits x.readings.W x.readings.C (x.positive = Bool.true)
      (x.negative = Bool.true)
```

**Direct references** [`Arbitrary.JointPatterns.all_profiles`](Arbitrary.md#auditarbitraryjointpatternsall_profiles) · [`Arbitrary.JointPatterns.limits_spec`](Arbitrary.md#auditarbitraryjointpatternslimits_spec) · [`Arbitrary.Outputs.exact_arbitrary_iff`](Arbitrary.md#auditarbitraryoutputsexact_arbitrary_iff) · [`Arbitrary.Patterns.nested`](Arbitrary.md#auditarbitrarypatternsnested)

### `Audit.Arbitrary.JointPatterns.reindex_spec`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L88) · [Axioms](../axiomas.txt#L1648) · Parameters 1 · Proof parameters 0 · Transitive theorems 64

```lean
Audit.Arbitrary.JointPatterns.reindex_spec.{u} (x : Audit.Arbitrary.JointPatterns.Profile) :
  x ∈ Audit.Arbitrary.JointPatterns.reindex ↔
    Audit.Arbitrary.Outputs.AtomicFits x.readings.W x.readings.C (x.positive = Bool.true)
      (x.negative = Bool.true)
```

**Direct references** [`Arbitrary.JointPatterns.all_profiles`](Arbitrary.md#auditarbitraryjointpatternsall_profiles) · [`Arbitrary.JointPatterns.limits_spec`](Arbitrary.md#auditarbitraryjointpatternslimits_spec) · [`Arbitrary.Outputs.exact_atomic_iff`](Arbitrary.md#auditarbitraryoutputsexact_atomic_iff) · [`Arbitrary.Patterns.atomic_spec`](Arbitrary.md#auditarbitrarypatternsatomic_spec) · [`Arbitrary.Patterns.complete`](Arbitrary.md#auditarbitrarypatternscomplete)

### `Audit.Arbitrary.JointPatterns.modal_spec`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L94) · [Axioms](../axiomas.txt#L1649) · Parameters 1 · Proof parameters 0 · Transitive theorems 146

```lean
Audit.Arbitrary.JointPatterns.modal_spec.{u} (x : Audit.Arbitrary.JointPatterns.Profile) :
  x ∈ Audit.Arbitrary.JointPatterns.modal ↔
    Audit.Arbitrary.Outputs.ModalFits x.readings.W x.readings.C (x.positive = Bool.true)
      (x.negative = Bool.true)
```

**Direct references** [`Arbitrary.JointPatterns.all_profiles`](Arbitrary.md#auditarbitraryjointpatternsall_profiles) · [`Arbitrary.JointPatterns.limits_spec`](Arbitrary.md#auditarbitraryjointpatternslimits_spec) · [`Arbitrary.Outputs.exact_modal_iff`](Arbitrary.md#auditarbitraryoutputsexact_modal_iff) · [`Arbitrary.Patterns.complete`](Arbitrary.md#auditarbitrarypatternscomplete) · [`Arbitrary.Patterns.structural_spec`](Arbitrary.md#auditarbitrarypatternsstructural_spec)

### `Audit.Arbitrary.JointPatterns.enumeration`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L107) · [Axioms](../axiomas.txt#L1650) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.JointPatterns.enumeration :
  Audit.Arbitrary.JointPatterns.profiles.Nodup ∧ Audit.Arbitrary.JointPatterns.profiles.length = 108
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.JointPatterns.distinct`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L109) · [Axioms](../axiomas.txt#L1651) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.JointPatterns.distinct :
  Audit.Arbitrary.JointPatterns.arbitrary.Nodup ∧
    Audit.Arbitrary.JointPatterns.reindex.Nodup ∧ Audit.Arbitrary.JointPatterns.modal.Nodup
```

**Direct references** [`Arbitrary.JointPatterns.enumeration`](Arbitrary.md#auditarbitraryjointpatternsenumeration)

### `Audit.Arbitrary.JointPatterns.counts`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L115) · [Axioms](../axiomas.txt#L1652) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.JointPatterns.counts :
  Audit.Arbitrary.JointPatterns.arbitrary.length = 44 ∧
    Audit.Arbitrary.JointPatterns.reindex.length = 27 ∧ Audit.Arbitrary.JointPatterns.modal.length = 22
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.JointPatterns.by_output`

[Proof](../../Audit/Arbitrary/JointPatterns.lean#L121) · [Axioms](../axiomas.txt#L1653) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.JointPatterns.by_output :
  Audit.Arbitrary.JointPatterns.breakdown Audit.Arbitrary.JointPatterns.arbitrary = [27, 3, 12, 2] ∧
    Audit.Arbitrary.JointPatterns.breakdown Audit.Arbitrary.JointPatterns.reindex = [14, 3, 8, 2] ∧
      Audit.Arbitrary.JointPatterns.breakdown Audit.Arbitrary.JointPatterns.modal = [13, 2, 5, 2]
```

No direct references to other indexed theorems.

## [Audit/Arbitrary/Outputs.lean](../../Audit/Arbitrary/Outputs.lean)

### `Audit.Arbitrary.Outputs.limits`

[Proof](../../Audit/Arbitrary/Outputs.lean#L25) · [Axioms](../axiomas.txt#L1654) · Parameters 8 · Proof parameters 2 · Transitive theorems 3

```lean
Audit.Arbitrary.Outputs.limits.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {W C : Audit.Arbitrary.Spectrum} {P N : Prop} (h : Audit.Arbitrary.HasSpectra S W C)
  (k : Audit.Arbitrary.Requests.Demands S P N) : Audit.Arbitrary.Outputs.Limits W C P N
```

**Direct references** [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Outputs.constant_context`

[Proof](../../Audit/Arbitrary/Outputs.lean#L38) · [Axioms](../axiomas.txt#L1655) · Parameters 7 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.constant_context.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement}
  (ha : Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A p)
  (hb : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B p) (q : ULift Audit.Argument.Statement) :
  q ∈ Audit.Arbitrary.context (Audit.Arbitrary.instanceOf R) →
    Audit.Arbitrary.Interpolation.pull d (fun x => p) q
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.positive_rule`

[Proof](../../Audit/Arbitrary/Outputs.lean#L44) · [Axioms](../axiomas.txt#L1656) · Parameters 8 · Proof parameters 5 · Transitive theorems 4

```lean
Audit.Arbitrary.Outputs.positive_rule.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} (hs : Audit.Modal.System R)
  (hd : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (h : R Audit.Argument.premises Audit.Argument.goal)
  (ha : Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A p)
  (hb : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B p) :
  Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.ordinary p
```

**Direct references** [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Outputs.constant_context`](Arbitrary.md#auditarbitraryoutputsconstant_context)

### `Audit.Arbitrary.Outputs.negative_rule`

[Proof](../../Audit/Arbitrary/Outputs.lean#L51) · [Axioms](../axiomas.txt#L1657) · Parameters 8 · Proof parameters 5 · Transitive theorems 4

```lean
Audit.Arbitrary.Outputs.negative_rule.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} (hs : Audit.Modal.System R)
  (hd : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (h :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np))
  (ha : Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A p)
  (hb : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B p) :
  Audit.Arbitrary.Interpolation.no d Audit.Modal.World.ordinary p
```

**Direct references** [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Outputs.constant_context`](Arbitrary.md#auditarbitraryoutputsconstant_context)

### `Audit.Arbitrary.Outputs.from_glut_B`

[Proof](../../Audit/Arbitrary/Outputs.lean#L60) · [Axioms](../axiomas.txt#L1658) · Parameters 9 · Proof parameters 6 · Transitive theorems 9

```lean
Audit.Arbitrary.Outputs.from_glut_B.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} (hs : Audit.Modal.System R)
  (hd : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (h :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np))
  (ha : Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A p)
  (hb : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B p)
  (hy : Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.B p) :
  Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.ordinary p
```

**Direct references** [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one) · [`Arbitrary.Interpolation.use_two`](Arbitrary.md#auditarbitraryinterpolationuse_two) · [`Arbitrary.Outputs.negative_rule`](Arbitrary.md#auditarbitraryoutputsnegative_rule)

### `Audit.Arbitrary.Outputs.from_glut_A`

[Proof](../../Audit/Arbitrary/Outputs.lean#L72) · [Axioms](../axiomas.txt#L1659) · Parameters 9 · Proof parameters 6 · Transitive theorems 11

```lean
Audit.Arbitrary.Outputs.from_glut_A.{u} {R : Audit.Existence.Logic}
  {d : Audit.Arbitrary.Interpolation.Designation} {p : Audit.Argument.Statement} (hs : Audit.Modal.System R)
  (hd : Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) d)
  (h : R Audit.Argument.premises Audit.Argument.goal)
  (ha : Audit.Arbitrary.Interpolation.yes d Audit.Modal.World.A p)
  (hb : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.B p)
  (hn : Audit.Arbitrary.Interpolation.no d Audit.Modal.World.A p) :
  Audit.Arbitrary.Interpolation.no d Audit.Modal.World.ordinary p
```

**Direct references** [`Arbitrary.Interpolation.against_clash`](Arbitrary.md#auditarbitraryinterpolationagainst_clash) · [`Arbitrary.Interpolation.clash_iff`](Arbitrary.md#auditarbitraryinterpolationclash_iff) · [`Arbitrary.Outputs.positive_rule`](Arbitrary.md#auditarbitraryoutputspositive_rule)

### `Audit.Arbitrary.Outputs.lower_of_negative_only`

[Proof](../../Audit/Arbitrary/Outputs.lean#L81) · [Axioms](../axiomas.txt#L1660) · Parameters 4 · Proof parameters 3 · Transitive theorems 16

```lean
Audit.Arbitrary.Outputs.lower_of_negative_only.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hn :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np))
  (hp : ¬R Audit.Argument.premises Audit.Argument.goal) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.neither.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Interpolation.use_one`](Arbitrary.md#auditarbitraryinterpolationuse_one) · [`Arbitrary.Interpolation.use_two`](Arbitrary.md#auditarbitraryinterpolationuse_two) · [`Arbitrary.Outputs.from_glut_B`](Arbitrary.md#auditarbitraryoutputsfrom_glut_b) · [`Arbitrary.Outputs.negative_rule`](Arbitrary.md#auditarbitraryoutputsnegative_rule) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Outputs.upper_of_positive_only`

[Proof](../../Audit/Arbitrary/Outputs.lean#L111) · [Axioms](../axiomas.txt#L1661) · Parameters 5 · Proof parameters 4 · Transitive theorems 18

```lean
Audit.Arbitrary.Outputs.upper_of_positive_only.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hp : R Audit.Argument.premises Audit.Argument.goal)
  (hn :
    ¬R Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np))
  (hy :
    ¬R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.both.table
    Audit.Arbitrary.strict
```

**Direct references** [`Arbitrary.Interpolation.pull_closed`](Arbitrary.md#auditarbitraryinterpolationpull_closed) · [`Arbitrary.Outputs.from_glut_A`](Arbitrary.md#auditarbitraryoutputsfrom_glut_a) · [`Arbitrary.Outputs.positive_rule`](Arbitrary.md#auditarbitraryoutputspositive_rule) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular)

### `Audit.Arbitrary.Outputs.no_false_source`

[Proof](../../Audit/Arbitrary/Outputs.lean#L140) · [Axioms](../axiomas.txt#L1662) · Parameters 4 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.Outputs.no_false_source.{u} {R : Audit.Existence.Logic} {s : Audit.Arbitrary.Scenario}
  {K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) s.table K) :
  ¬R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Requests.context_holds`](Arbitrary.md#auditarbitraryrequestscontext_holds) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Outputs.lower_iff`

[Proof](../../Audit/Arbitrary/Outputs.lean#L148) · [Axioms](../axiomas.txt#L1663) · Parameters 3 · Proof parameters 2 · Transitive theorems 20

```lean
Audit.Arbitrary.Outputs.lower_iff.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hn :
    R Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.neither.table
      Audit.Arbitrary.permissive ↔
    ¬R Audit.Argument.premises Audit.Argument.goal
```

**Direct references** [`Arbitrary.Outputs.lower_of_negative_only`](Arbitrary.md#auditarbitraryoutputslower_of_negative_only) · [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Outputs.upper_iff`

[Proof](../../Audit/Arbitrary/Outputs.lean#L155) · [Axioms](../axiomas.txt#L1664) · Parameters 3 · Proof parameters 2 · Transitive theorems 23

```lean
Audit.Arbitrary.Outputs.upper_iff.{u} {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (hp : R Audit.Argument.premises Audit.Argument.goal) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) Audit.Arbitrary.Scenario.both.table
      Audit.Arbitrary.strict ↔
    ¬R Audit.Argument.premises
          (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np) ∧
      ¬R Audit.Argument.premises (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Outputs.no_false_source`](Arbitrary.md#auditarbitraryoutputsno_false_source) · [`Arbitrary.Outputs.upper_of_positive_only`](Arbitrary.md#auditarbitraryoutputsupper_of_positive_only) · [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

### `Audit.Arbitrary.Outputs.constraints`

[Proof](../../Audit/Arbitrary/Outputs.lean#L166) · [Axioms](../axiomas.txt#L1665) · Parameters 7 · Proof parameters 2 · Transitive theorems 52

```lean
Audit.Arbitrary.Outputs.constraints.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {R : Audit.Existence.Logic} (hs : Audit.Modal.System R)
  (h : Audit.Arbitrary.Outputs.Fits (Audit.Arbitrary.instanceOf R) W C P N) :
  Audit.Arbitrary.Outputs.Constraints W C P N
```

**Direct references** [`Arbitrary.HasSpectra.structural`](Arbitrary.md#auditarbitraryhasspectrastructural) · [`Arbitrary.Outputs.limits`](Arbitrary.md#auditarbitraryoutputslimits) · [`Arbitrary.Outputs.lower_iff`](Arbitrary.md#auditarbitraryoutputslower_iff) · [`Arbitrary.Outputs.no_false_source`](Arbitrary.md#auditarbitraryoutputsno_false_source) · [`Arbitrary.Outputs.upper_iff`](Arbitrary.md#auditarbitraryoutputsupper_iff) · [`Arbitrary.Requests.Outputs.demands`](Arbitrary.md#auditarbitraryrequestsoutputsdemands)

## [Audit/Arbitrary/Patterns.lean](../../Audit/Arbitrary/Patterns.lean)

### `Audit.Arbitrary.Patterns.nested`

[Proof](../../Audit/Arbitrary/Patterns.lean#L35) · [Axioms](../axiomas.txt#L1666) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Patterns.nested (p : Audit.Arbitrary.Patterns.Pattern) : Audit.Arbitrary.Nested p.W p.C
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Patterns.status_ext`

[Proof](../../Audit/Arbitrary/Patterns.lean#L38) · [Axioms](../axiomas.txt#L1667) · Parameters 4 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Patterns.status_ext {a b : Audit.Arbitrary.Patterns.Status}
  (hw : a ≠ Audit.Arbitrary.Patterns.Status.absent ↔ b ≠ Audit.Arbitrary.Patterns.Status.absent)
  (hc : a = Audit.Arbitrary.Patterns.Status.certified ↔ b = Audit.Arbitrary.Patterns.Status.certified) :
  a = b
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Patterns.pattern_ext`

[Proof](../../Audit/Arbitrary/Patterns.lean#L43) · [Axioms](../axiomas.txt#L1668) · Parameters 4 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.Patterns.pattern_ext {p q : Audit.Arbitrary.Patterns.Pattern} (hw : p.W = q.W)
  (hc : p.C = q.C) : p = q
```

**Direct references** [`Arbitrary.Patterns.status_ext`](Arbitrary.md#auditarbitrarypatternsstatus_ext)

### `Audit.Arbitrary.Patterns.pattern_complete`

[Proof](../../Audit/Arbitrary/Patterns.lean#L50) · [Axioms](../axiomas.txt#L1669) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Patterns.pattern_complete {W C : Audit.Arbitrary.Spectrum}
  (h : Audit.Arbitrary.Nested W C) : ∃ p, p.W = W ∧ p.C = C
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Patterns.complete`

[Proof](../../Audit/Arbitrary/Patterns.lean#L71) · [Axioms](../axiomas.txt#L1670) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Patterns.complete (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.patterns
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Patterns.atomic_spec`

[Proof](../../Audit/Arbitrary/Patterns.lean#L88) · [Axioms](../axiomas.txt#L1671) · Parameters 1 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Patterns.atomic_spec (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.atomic ↔ Audit.Arbitrary.AtomicConditions p.W p.C
```

**Direct references** [`Arbitrary.Patterns.complete`](Arbitrary.md#auditarbitrarypatternscomplete) · [`Arbitrary.Patterns.nested`](Arbitrary.md#auditarbitrarypatternsnested)

### `Audit.Arbitrary.Patterns.structural_spec`

[Proof](../../Audit/Arbitrary/Patterns.lean#L93) · [Axioms](../axiomas.txt#L1672) · Parameters 1 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Patterns.structural_spec (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.structural ↔ Audit.Arbitrary.StructuralConditions p.W p.C
```

**Direct references** [`Arbitrary.Patterns.atomic_spec`](Arbitrary.md#auditarbitrarypatternsatomic_spec) · [`Arbitrary.Patterns.complete`](Arbitrary.md#auditarbitrarypatternscomplete)

### `Audit.Arbitrary.Patterns.arbitrary_iff`

[Proof](../../Audit/Arbitrary/Patterns.lean#L99) · [Axioms](../axiomas.txt#L1673) · Parameters 1 · Proof parameters 0 · Transitive theorems 44

```lean
Audit.Arbitrary.Patterns.arbitrary_iff.{u} (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.patterns ↔
    ∃ L S, Audit.Arbitrary.NonExplosive S ∧ Audit.Arbitrary.HasSpectra S p.W p.C
```

**Direct references** [`Arbitrary.Patterns.complete`](Arbitrary.md#auditarbitrarypatternscomplete) · [`Arbitrary.Patterns.nested`](Arbitrary.md#auditarbitrarypatternsnested) · [`Arbitrary.unrestricted_iff`](Arbitrary.md#auditarbitraryunrestricted_iff)

### `Audit.Arbitrary.Patterns.reindex_iff`

[Proof](../../Audit/Arbitrary/Patterns.lean#L103) · [Axioms](../axiomas.txt#L1674) · Parameters 1 · Proof parameters 0 · Transitive theorems 52

```lean
Audit.Arbitrary.Patterns.reindex_iff.{u} (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.atomic ↔
    ∃ L S,
      Audit.Arbitrary.NonExplosive S ∧ Audit.Arbitrary.Reindexes S ∧ Audit.Arbitrary.HasSpectra S p.W p.C
```

**Direct references** [`Arbitrary.Patterns.atomic_spec`](Arbitrary.md#auditarbitrarypatternsatomic_spec) · [`Arbitrary.atomic_iff`](Arbitrary.md#auditarbitraryatomic_iff)

### `Audit.Arbitrary.Patterns.modal_iff`

[Proof](../../Audit/Arbitrary/Patterns.lean#L108) · [Axioms](../axiomas.txt#L1675) · Parameters 1 · Proof parameters 0 · Transitive theorems 97

```lean
Audit.Arbitrary.Patterns.modal_iff.{u} (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.structural ↔
    ∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf R) p.W p.C
```

**Direct references** [`Arbitrary.Patterns.structural_spec`](Arbitrary.md#auditarbitrarypatternsstructural_spec) · [`Arbitrary.structural_iff`](Arbitrary.md#auditarbitrarystructural_iff)

### `Audit.Arbitrary.Patterns.counts`

[Proof](../../Audit/Arbitrary/Patterns.lean#L116) · [Axioms](../axiomas.txt#L1676) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Patterns.counts :
  Audit.Arbitrary.Patterns.patterns.Nodup ∧
    Audit.Arbitrary.Patterns.patterns.length = 27 ∧
      Audit.Arbitrary.Patterns.atomic.Nodup ∧
        Audit.Arbitrary.Patterns.atomic.length = 14 ∧
          Audit.Arbitrary.Patterns.structural.Nodup ∧ Audit.Arbitrary.Patterns.structural.length = 13
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Patterns.unique_exception`

[Proof](../../Audit/Arbitrary/Patterns.lean#L120) · [Axioms](../axiomas.txt#L1677) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Patterns.unique_exception (p : Audit.Arbitrary.Patterns.Pattern) :
  p ∈ Audit.Arbitrary.Patterns.atomic ∧ ¬p ∈ Audit.Arbitrary.Patterns.structural ↔
    p = Audit.Arbitrary.Patterns.exceptional
```

No direct references to other indexed theorems.

## [Audit/Arbitrary/Pinning.lean](../../Audit/Arbitrary/Pinning.lean)

### `Audit.Arbitrary.Realizes.reindex`

[Proof](../../Audit/Arbitrary/Pinning.lean#L29) · [Axioms](../axiomas.txt#L1678) · Parameters 6 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Realizes.reindex.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {X : Audit.Arbitrary.Row}
  (h : Audit.Arbitrary.Realizes S X) (hr : Audit.Arbitrary.Reindexes S)
  (σ : Audit.Argument.Comparison → Audit.Argument.Comparison) :
  Audit.Arbitrary.Realizes S (Audit.Arbitrary.changeLetters σ X)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.dirty_row`

[Proof](../../Audit/Arbitrary/Pinning.lean#L48) · [Axioms](../axiomas.txt#L1679) · Parameters 5 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.dirty_row.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {s : Audit.Arbitrary.Scenario}
  (h : Audit.Arbitrary.Admits S s.table Audit.Arbitrary.permissive)
  (k : ¬Audit.Arbitrary.Admits S s.table Audit.Arbitrary.strict) :
  ∃ N,
    Audit.Arbitrary.Realizes S (Audit.Arbitrary.row s.table N) ∧
      (∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison), ¬s.table i c → N i c) ∧
        ∃ i c, s.table i c ∧ N i c
```

**Direct references** [`Arbitrary.admits_rows`](Arbitrary.md#auditarbitraryadmits_rows)

### `Audit.Arbitrary.Pinning.lower`

[Proof](../../Audit/Arbitrary/Pinning.lean#L62) · [Axioms](../axiomas.txt#L1680) · Parameters 6 · Proof parameters 4 · Transitive theorems 3

```lean
Audit.Arbitrary.Pinning.lower.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Reindexes S) (hp : Audit.Arbitrary.Pins S Audit.Modal.World.A)
  (h : Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.neither.table Audit.Arbitrary.permissive)
  (k : ¬Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.neither.table Audit.Arbitrary.strict) :
  ∃ X,
    Audit.Arbitrary.Realizes S X ∧
      Audit.Arbitrary.Covers Audit.Arbitrary.Scenario.npOnly.table X ∧
        ¬X (Audit.Arbitrary.Literal.pos Audit.Modal.World.B Audit.Argument.Comparison.space) ∧
          ¬X (Audit.Arbitrary.Literal.pos Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Direct references** [`Arbitrary.Realizes.reindex`](Arbitrary.md#auditarbitraryrealizesreindex) · [`Arbitrary.dirty_row`](Arbitrary.md#auditarbitrarydirty_row)

### `Audit.Arbitrary.Pinning.upper`

[Proof](../../Audit/Arbitrary/Pinning.lean#L78) · [Axioms](../axiomas.txt#L1681) · Parameters 6 · Proof parameters 4 · Transitive theorems 3

```lean
Audit.Arbitrary.Pinning.upper.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Reindexes S) (hp : Audit.Arbitrary.Pins S Audit.Modal.World.A)
  (h : Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.both.table Audit.Arbitrary.permissive)
  (k : ¬Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.both.table Audit.Arbitrary.strict) :
  ∃ X,
    Audit.Arbitrary.Realizes S X ∧
      Audit.Arbitrary.Covers Audit.Arbitrary.Scenario.npOnly.table X ∧
        ¬X (Audit.Arbitrary.Literal.pos Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Realizes.reindex`](Arbitrary.md#auditarbitraryrealizesreindex) · [`Arbitrary.dirty_row`](Arbitrary.md#auditarbitrarydirty_row)

### `Audit.Arbitrary.pin_interpolation`

[Proof](../../Audit/Arbitrary/Pinning.lean#L102) · [Axioms](../axiomas.txt#L1682) · Parameters 8 · Proof parameters 6 · Transitive theorems 14

```lean
Audit.Arbitrary.pin_interpolation.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Reindexes S) (hp : Audit.Arbitrary.Pins S Audit.Modal.World.A)
  (h₀ : Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.neither.table Audit.Arbitrary.permissive)
  (h₁ : Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.both.table Audit.Arbitrary.permissive)
  (k₀ : ¬Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.neither.table Audit.Arbitrary.strict)
  (k₁ : ¬Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.both.table Audit.Arbitrary.strict) :
  Audit.Arbitrary.Admits S Audit.Arbitrary.Scenario.npOnly.table Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Pinning.lower`](Arbitrary.md#auditarbitrarypinninglower) · [`Arbitrary.Pinning.upper`](Arbitrary.md#auditarbitrarypinningupper) · [`Arbitrary.admits_visible`](Arbitrary.md#auditarbitraryadmits_visible) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.HasSpectra.pinned`

[Proof](../../Audit/Arbitrary/Pinning.lean#L117) · [Axioms](../axiomas.txt#L1683) · Parameters 7 · Proof parameters 3 · Transitive theorems 22

```lean
Audit.Arbitrary.HasSpectra.pinned.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {W C : Audit.Arbitrary.Spectrum} (h : Audit.Arbitrary.HasSpectra S W C) (hr : Audit.Arbitrary.Reindexes S)
  (hp : Audit.Arbitrary.Pins S Audit.Modal.World.A) : Audit.Arbitrary.StructuralConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.atomic`](Arbitrary.md#auditarbitraryhasspectraatomic) · [`Arbitrary.pin_interpolation`](Arbitrary.md#auditarbitrarypin_interpolation)

### `Audit.Arbitrary.pins_of_rule`

[Proof](../../Audit/Arbitrary/Pinning.lean#L134) · [Axioms](../axiomas.txt#L1684) · Parameters 4 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.pins_of_rule.{u} {R : Audit.Existence.Logic} (j : Audit.Modal.World)
  (ext :
    ∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
      ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p)
  (hs :
    ∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
      ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄,
      R Γ p →
        R (List.map (Audit.Modal.Formula.subst (Audit.Arbitrary.pinLetter j)) Γ)
          (Audit.Modal.Formula.subst (Audit.Arbitrary.pinLetter j) p)) :
  Audit.Arbitrary.Pins (Audit.Arbitrary.instanceOf R) j
```

**Direct references** [`Arbitrary.Interpolation.pull_closed_of`](Arbitrary.md#auditarbitraryinterpolationpull_closed_of) · [`Arbitrary.Interpolation.use_base`](Arbitrary.md#auditarbitraryinterpolationuse_base)

### `Audit.Arbitrary.system_pins`

[Proof](../../Audit/Arbitrary/Pinning.lean#L154) · [Axioms](../axiomas.txt#L1685) · Parameters 3 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.system_pins.{u} {R : Audit.Existence.Logic} (h : Audit.Modal.System R)
  (i : Audit.Modal.World) : Audit.Arbitrary.Pins (Audit.Arbitrary.instanceOf R) i
```

**Direct references** [`Arbitrary.pins_of_rule`](Arbitrary.md#auditarbitrarypins_of_rule) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution)

### `Audit.Arbitrary.pinned_iff`

[Proof](../../Audit/Arbitrary/Pinning.lean#L159) · [Axioms](../axiomas.txt#L1686) · Parameters 2 · Proof parameters 0 · Transitive theorems 104

```lean
Audit.Arbitrary.pinned_iff.{u} (W C : Audit.Arbitrary.Spectrum) :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧
          Audit.Arbitrary.Pins S Audit.Modal.World.A ∧ Audit.Arbitrary.HasSpectra S W C) ↔
    Audit.Arbitrary.StructuralConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.pinned`](Arbitrary.md#auditarbitraryhasspectrapinned) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.structural_iff`](Arbitrary.md#auditarbitrarystructural_iff) · [`Arbitrary.system_pins`](Arbitrary.md#auditarbitrarysystem_pins) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

## [Audit/Arbitrary/Policies.lean](../../Audit/Arbitrary/Policies.lean)

### `Audit.Arbitrary.scenario_opposed`

[Proof](../../Audit/Arbitrary/Policies.lean#L22) · [Axioms](../axiomas.txt#L1687) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.scenario_opposed (s : Audit.Arbitrary.Scenario) : Audit.Arbitrary.Opposed s.table
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.actual_opposed`

[Proof](../../Audit/Arbitrary/Policies.lean#L24) · [Axioms](../axiomas.txt#L1688) · Parameters 0 · Proof parameters 0 · Transitive theorems 399

```lean
Audit.Arbitrary.actual_opposed : Audit.Arbitrary.Opposed Audit.Arbitrary.actual
```

**Direct references** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Arbitrary.base_policy`

[Proof](../../Audit/Arbitrary/Policies.lean#L26) · [Axioms](../axiomas.txt#L1689) · Parameters 2 · Proof parameters 0 · Transitive theorems 9

```lean
Audit.Arbitrary.base_policy.{u} (T K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Modal.Entails) T K
```

**Direct references** [`Arbitrary.Transport.base_exact`](Arbitrary.md#auditarbitrarytransportbase_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff)

### `Audit.Arbitrary.pool_policy`

[Proof](../../Audit/Arbitrary/Policies.lean#L31) · [Axioms](../axiomas.txt#L1690) · Parameters 3 · Proof parameters 0 · Transitive theorems 18

```lean
Audit.Arbitrary.pool_policy.{u} {T K : Audit.Arbitrary.Table} (g : Audit.Modal.Pool.Grouping) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Modal.Pool.consequence g)) T K ↔
    ∀ (i j : Audit.Modal.World), g i = g j → ∀ (c : Audit.Argument.Comparison), T i c ↔ T j c
```

**Direct references** [`Arbitrary.Transport.pool_exact`](Arbitrary.md#auditarbitrarytransportpool_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff)

### `Audit.Arbitrary.incoming_test`

[Proof](../../Audit/Arbitrary/Policies.lean#L39) · [Axioms](../axiomas.txt#L1691) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.incoming_test {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Transport.Test Audit.Arbitrary.Transport.incoming T K ↔
    (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.reports_policy`

[Proof](../../Audit/Arbitrary/Policies.lean#L49) · [Axioms](../axiomas.txt#L1692) · Parameters 3 · Proof parameters 1 · Transitive theorems 53

```lean
Audit.Arbitrary.reports_policy.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Modal.Reports.Derives) T K ↔
    (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary
```

**Direct references** [`Arbitrary.Transport.reports_exact`](Arbitrary.md#auditarbitrarytransportreports_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff) · [`Arbitrary.Transport.trans_incoming`](Arbitrary.md#auditarbitrarytransporttrans_incoming) · [`Arbitrary.incoming_test`](Arbitrary.md#auditarbitraryincoming_test)

### `Audit.Arbitrary.inbox_policy`

[Proof](../../Audit/Arbitrary/Policies.lean#L54) · [Axioms](../axiomas.txt#L1693) · Parameters 3 · Proof parameters 1 · Transitive theorems 61

```lean
Audit.Arbitrary.inbox_policy.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Inbox.Derives) T K ↔
    (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary
```

**Direct references** [`Arbitrary.Transport.inbox_exact`](Arbitrary.md#auditarbitrarytransportinbox_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff) · [`Arbitrary.Transport.trans_incoming`](Arbitrary.md#auditarbitrarytransporttrans_incoming) · [`Arbitrary.incoming_test`](Arbitrary.md#auditarbitraryincoming_test)

### `Audit.Arbitrary.denial_policy`

[Proof](../../Audit/Arbitrary/Policies.lean#L59) · [Axioms](../axiomas.txt#L1694) · Parameters 3 · Proof parameters 1 · Transitive theorems 69

```lean
Audit.Arbitrary.denial_policy.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Denial.Derives) T K ↔
    (∀ (c : Audit.Argument.Comparison), ¬T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.A
```

**Direct references** [`Arbitrary.Transport.denial_exact`](Arbitrary.md#auditarbitrarytransportdenial_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff) · [`Arbitrary.Transport.trans_outward`](Arbitrary.md#auditarbitrarytransporttrans_outward)

### `Audit.Arbitrary.identification_policy`

[Proof](../../Audit/Arbitrary/Policies.lean#L75) · [Axioms](../axiomas.txt#L1695) · Parameters 3 · Proof parameters 1 · Transitive theorems 67

```lean
Audit.Arbitrary.identification_policy.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Identification.Derives) T K ↔
    (∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary ∧ Audit.Arbitrary.OpenAt K Audit.Modal.World.A
```

**Direct references** [`Arbitrary.Transport.identified_exact`](Arbitrary.md#auditarbitrarytransportidentified_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff) · [`Arbitrary.Transport.trans_identified`](Arbitrary.md#auditarbitrarytransporttrans_identified) · [`Arbitrary.incoming_test`](Arbitrary.md#auditarbitraryincoming_test)

### `Audit.Arbitrary.global_impossible`

[Proof](../../Audit/Arbitrary/Policies.lean#L87) · [Axioms](../axiomas.txt#L1696) · Parameters 3 · Proof parameters 1 · Transitive theorems 54

```lean
Audit.Arbitrary.global_impossible.{u} {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Opposed T) :
  ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Global.proof) T K
```

**Direct references** [`Arbitrary.Transport.global_exact`](Arbitrary.md#auditarbitrarytransportglobal_exact) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff)

### `Audit.Arbitrary.all_ordinary_iff`

[Proof](../../Audit/Arbitrary/Policies.lean#L92) · [Axioms](../axiomas.txt#L1697) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.all_ordinary_iff :
  (∀ (c : Audit.Argument.Comparison), Audit.Arbitrary.actual Audit.Modal.World.ordinary c) ↔
    Audit.Article.ordinaryConclusion
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.none_ordinary_iff`

[Proof](../../Audit/Arbitrary/Policies.lean#L95) · [Axioms](../axiomas.txt#L1698) · Parameters 0 · Proof parameters 0 · Transitive theorems 161

```lean
Audit.Arbitrary.none_ordinary_iff :
  (∀ (c : Audit.Argument.Comparison), ¬Audit.Arbitrary.actual Audit.Modal.World.ordinary c) ↔
    Audit.Machine.P ≠ Audit.Machine.NP
```

**Direct references** [`Compiler.ordinary_iff_space`](Compiler.md#auditcompilerordinary_iff_space)

### `Audit.Arbitrary.fixed_positive_iff`

[Proof](../../Audit/Arbitrary/Policies.lean#L103) · [Axioms](../axiomas.txt#L1699) · Parameters 0 · Proof parameters 0 · Transitive theorems 524

```lean
Audit.Arbitrary.fixed_positive_iff.{u, v} :
  (Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Inbox.Derives) Audit.Arbitrary.actual
      fun i x => i = Audit.Modal.World.A) ↔
    Audit.Arbitrary.ExistsFaithful
```

**Direct references** [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed) · [`Arbitrary.all_ordinary_iff`](Arbitrary.md#auditarbitraryall_ordinary_iff) · [`Arbitrary.inbox_policy`](Arbitrary.md#auditarbitraryinbox_policy) · [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff)

### `Audit.Arbitrary.fixed_negative_iff`

[Proof](../../Audit/Arbitrary/Policies.lean#L110) · [Axioms](../axiomas.txt#L1700) · Parameters 0 · Proof parameters 0 · Transitive theorems 526

```lean
Audit.Arbitrary.fixed_negative_iff.{u, v} :
  (Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Denial.Derives) Audit.Arbitrary.actual
        Audit.Arbitrary.permissive ↔
      Audit.Reduction.Unknown.ExistsNegative) ∧
    ¬Audit.Reduction.Denial.Derives Audit.Argument.premises
        (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed) · [`Arbitrary.denial_policy`](Arbitrary.md#auditarbitrarydenial_policy) · [`Arbitrary.none_ordinary_iff`](Arbitrary.md#auditarbitrarynone_ordinary_iff) · [`Reduction.Denial.adequacy`](Reduction.md#auditreductiondenialadequacy) · [`Reduction.Denial.no_B_transfer`](Reduction.md#auditreductiondenialno_b_transfer) · [`Reduction.Unknown.unknown_negative_iff`](Reduction.md#auditreductionunknownunknown_negative_iff)

### `Audit.Arbitrary.fixed_gap_iff`

[Proof](../../Audit/Arbitrary/Policies.lean#L117) · [Axioms](../axiomas.txt#L1701) · Parameters 0 · Proof parameters 0 · Transitive theorems 552

```lean
Audit.Arbitrary.fixed_gap_iff.{u, v} :
  ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Inbox.Derives) Audit.Arbitrary.actual
          Audit.Arbitrary.permissive ∧
      ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Reduction.Denial.Derives)
          Audit.Arbitrary.actual Audit.Arbitrary.permissive ↔
    Audit.Machine.P = Audit.Machine.NP ∧ Audit.Machine.P ≠ Audit.Machine.PSPACE
```

**Direct references** [`Arbitrary.actual_npOnly`](Arbitrary.md#auditarbitraryactual_nponly) · [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed) · [`Arbitrary.all_ordinary_iff`](Arbitrary.md#auditarbitraryall_ordinary_iff) · [`Arbitrary.denial_policy`](Arbitrary.md#auditarbitrarydenial_policy) · [`Arbitrary.gap_iff`](Arbitrary.md#auditarbitrarygap_iff) · [`Arbitrary.inbox_policy`](Arbitrary.md#auditarbitraryinbox_policy) · [`Arbitrary.none_ordinary_iff`](Arbitrary.md#auditarbitrarynone_ordinary_iff) · [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff) · [`Reduction.Unknown.unknown_negative_iff`](Reduction.md#auditreductionunknownunknown_negative_iff)

## [Audit/Arbitrary/Realization.lean](../../Audit/Arbitrary/Realization.lean)

### `Audit.Arbitrary.Outputs.combined_system`

[Proof](../../Audit/Arbitrary/Realization.lean#L23) · [Axioms](../axiomas.txt#L1702) · Parameters 4 · Proof parameters 0 · Transitive theorems 26

```lean
Audit.Arbitrary.Outputs.combined_system (W C : Audit.Arbitrary.Spectrum) (P N : Prop) :
  Audit.Modal.System (Audit.Arbitrary.Outputs.combined W C P N) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Outputs.combined W C P N)
```

**Direct references** [`Arbitrary.Structural.stable`](Arbitrary.md#auditarbitrarystructuralstable) · [`Arbitrary.Transport.stable`](Arbitrary.md#auditarbitrarytransportstable) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.Pool.test_generated`](Modal.md#auditmodalpooltest_generated) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Arbitrary.Outputs.combined_demands`

[Proof](../../Audit/Arbitrary/Realization.lean#L33) · [Axioms](../axiomas.txt#L1703) · Parameters 4 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Outputs.combined_demands.{u} (W C : Audit.Arbitrary.Spectrum) (P N : Prop) :
  Audit.Arbitrary.Requests.Demands (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.combined W C P N)) P
    N
```

**Direct references** [`Arbitrary.Requests.uniform_demands`](Arbitrary.md#auditarbitraryrequestsuniform_demands)

### `Audit.Arbitrary.Outputs.restrict_reading`

[Proof](../../Audit/Arbitrary/Realization.lean#L41) · [Axioms](../axiomas.txt#L1704) · Parameters 7 · Proof parameters 1 · Transitive theorems 23

```lean
Audit.Arbitrary.Outputs.restrict_reading.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {s : Audit.Arbitrary.Scenario} {K : Audit.Arbitrary.Table}
  (h :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.combined W C P N)) s.table
      K) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) s.table K
```

**Direct references** [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.Outputs.joint_clean`

[Proof](../../Audit/Arbitrary/Realization.lean#L49) · [Axioms](../axiomas.txt#L1705) · Parameters 8 · Proof parameters 3 · Transitive theorems 34

```lean
Audit.Arbitrary.Outputs.joint_clean.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {s : Audit.Arbitrary.Scenario} (h : Audit.Arbitrary.Outputs.Limits W C P N) (hw : W s) (hc : C s) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.combined W C P N)) s.table
    Audit.Arbitrary.strict
```

**Direct references** [`Arbitrary.Structural.anchored`](Arbitrary.md#auditarbitrarystructuralanchored) · [`Arbitrary.Structural.clean`](Arbitrary.md#auditarbitrarystructuralclean) · [`Arbitrary.Structural.supports`](Arbitrary.md#auditarbitrarystructuralsupports) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Outputs.joint_weak`

[Proof](../../Audit/Arbitrary/Realization.lean#L66) · [Axioms](../axiomas.txt#L1706) · Parameters 7 · Proof parameters 2 · Transitive theorems 41

```lean
Audit.Arbitrary.Outputs.joint_weak.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  {s : Audit.Arbitrary.Scenario} (h : Audit.Arbitrary.Outputs.Limits W C P N) (hw : W s) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.combined W C P N)) s.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Outputs.joint_clean`](Arbitrary.md#auditarbitraryoutputsjoint_clean) · [`Arbitrary.Structural.anchored`](Arbitrary.md#auditarbitrarystructuralanchored) · [`Arbitrary.Structural.dirty`](Arbitrary.md#auditarbitrarystructuraldirty) · [`Arbitrary.Structural.supports`](Arbitrary.md#auditarbitrarystructuralsupports) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Outputs.combined_spectra`

[Proof](../../Audit/Arbitrary/Realization.lean#L83) · [Axioms](../axiomas.txt#L1707) · Parameters 6 · Proof parameters 2 · Transitive theorems 56

```lean
Audit.Arbitrary.Outputs.combined_spectra.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  (h : Audit.Arbitrary.StructuralConditions W C) (hl : Audit.Arbitrary.Outputs.Limits W C P N) :
  Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.combined W C P N)) W C
```

**Direct references** [`Arbitrary.Outputs.joint_clean`](Arbitrary.md#auditarbitraryoutputsjoint_clean) · [`Arbitrary.Outputs.joint_weak`](Arbitrary.md#auditarbitraryoutputsjoint_weak) · [`Arbitrary.Outputs.restrict_reading`](Arbitrary.md#auditarbitraryoutputsrestrict_reading) · [`Arbitrary.Structural.spectra`](Arbitrary.md#auditarbitrarystructuralspectra)

### `Audit.Arbitrary.Outputs.broadcast_positive`

[Proof](../../Audit/Arbitrary/Realization.lean#L96) · [Axioms](../axiomas.txt#L1708) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.broadcast_positive :
  Audit.Arbitrary.Outputs.broadcastLogic Audit.Argument.premises Audit.Argument.goal
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.broadcast_block`

[Proof](../../Audit/Arbitrary/Realization.lean#L101) · [Axioms](../axiomas.txt#L1709) · Parameters 0 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.broadcast_block :
  Audit.Arbitrary.Outputs.broadcastLogic Audit.Argument.premises
    (Audit.Argument.equality Audit.Modal.World.B Audit.Argument.Comparison.np)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.broadcast_negative_fails`

[Proof](../../Audit/Arbitrary/Realization.lean#L105) · [Axioms](../axiomas.txt#L1710) · Parameters 0 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Outputs.broadcast_negative_fails :
  ¬Audit.Arbitrary.Outputs.broadcastLogic Audit.Argument.premises
      (Audit.Argument.separation Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Arbitrary.Outputs.broadcast_fits`

[Proof](../../Audit/Arbitrary/Realization.lean#L121) · [Axioms](../axiomas.txt#L1711) · Parameters 8 · Proof parameters 4 · Transitive theorems 29

```lean
Audit.Arbitrary.Outputs.broadcast_fits.{u} {W C : Audit.Arbitrary.Spectrum} {P N : Prop}
  (h : Audit.Arbitrary.Outputs.Constraints W C P N) (hp : P) (hn : ¬N)
  (hw : ¬W Audit.Arbitrary.Scenario.both) : Audit.Arbitrary.Outputs.ModalFits W C P N
```

**Direct references** [`Arbitrary.Outputs.broadcast_block`](Arbitrary.md#auditarbitraryoutputsbroadcast_block) · [`Arbitrary.Outputs.broadcast_negative_fails`](Arbitrary.md#auditarbitraryoutputsbroadcast_negative_fails) · [`Arbitrary.Outputs.broadcast_positive`](Arbitrary.md#auditarbitraryoutputsbroadcast_positive) · [`Arbitrary.Outputs.no_false_source`](Arbitrary.md#auditarbitraryoutputsno_false_source) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize)

### `Audit.Arbitrary.Outputs.exact_modal_iff`

[Proof](../../Audit/Arbitrary/Realization.lean#L135) · [Axioms](../axiomas.txt#L1712) · Parameters 4 · Proof parameters 0 · Transitive theorems 139

```lean
Audit.Arbitrary.Outputs.exact_modal_iff.{u} (W C : Audit.Arbitrary.Spectrum) (P N : Prop) :
  Audit.Arbitrary.Outputs.ModalFits W C P N ↔ Audit.Arbitrary.Outputs.Constraints W C P N
```

**Direct references** [`Arbitrary.Outputs.broadcast_fits`](Arbitrary.md#auditarbitraryoutputsbroadcast_fits) · [`Arbitrary.Outputs.combined_demands`](Arbitrary.md#auditarbitraryoutputscombined_demands) · [`Arbitrary.Outputs.combined_spectra`](Arbitrary.md#auditarbitraryoutputscombined_spectra) · [`Arbitrary.Outputs.combined_system`](Arbitrary.md#auditarbitraryoutputscombined_system) · [`Arbitrary.Outputs.constraints`](Arbitrary.md#auditarbitraryoutputsconstraints) · [`Arbitrary.Outputs.lower_iff`](Arbitrary.md#auditarbitraryoutputslower_iff) · [`Arbitrary.Outputs.silence_modal`](Arbitrary.md#auditarbitraryoutputssilence_modal) · [`Arbitrary.Outputs.silence_outputs`](Arbitrary.md#auditarbitraryoutputssilence_outputs) · [`Arbitrary.Outputs.silence_spectra`](Arbitrary.md#auditarbitraryoutputssilence_spectra) · [`Arbitrary.Outputs.silence_system`](Arbitrary.md#auditarbitraryoutputssilence_system) · [`Arbitrary.Outputs.upper_iff`](Arbitrary.md#auditarbitraryoutputsupper_iff)

## [Audit/Arbitrary/Representation.lean](../../Audit/Arbitrary/Representation.lean)

### `Audit.Arbitrary.form_down`

[Proof](../../Audit/Arbitrary/Representation.lean#L20) · [Axioms](../axiomas.txt#L1713) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.form_down.{u} (R : Audit.Existence.Logic) (a : Audit.Arbitrary.Literal) :
  (Audit.Arbitrary.form (Audit.Arbitrary.instanceOf R) a).down = Audit.Arbitrary.statement a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.signs_iff`

[Proof](../../Audit/Arbitrary/Representation.lean#L26) · [Axioms](../axiomas.txt#L1714) · Parameters 4 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.signs_iff {W : Type} (M : Audit.Modal.Model W Audit.Argument.Comparison) (w : W)
  (a : Audit.Arbitrary.Literal) :
  Audit.Modal.Holds M w (Audit.Arbitrary.statement a) ↔ Audit.Arbitrary.signs M a
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.closed_point`

[Proof](../../Audit/Arbitrary/Representation.lean#L29) · [Axioms](../axiomas.txt#L1715) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.closed_point.{u} {W : Type} {R : Audit.Existence.Logic}
  {M : Audit.Modal.Model W Audit.Argument.Comparison} (h : Audit.Modal.SoundIn R M) (w : W) :
  Audit.Arbitrary.Closed (Audit.Arbitrary.instanceOf R) fun p => Audit.Modal.Holds M w p.down
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.realizes_point`

[Proof](../../Audit/Arbitrary/Representation.lean#L38) · [Axioms](../axiomas.txt#L1716) · Parameters 4 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.realizes_point.{u} {W : Type} {R : Audit.Existence.Logic}
  {M : Audit.Modal.Model W Audit.Argument.Comparison} (h : Audit.Modal.SoundIn R M) :
  Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf R) (Audit.Arbitrary.signs M)
```

**Direct references** [`Arbitrary.closed_point`](Arbitrary.md#auditarbitraryclosed_point) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.signs_iff`](Arbitrary.md#auditarbitrarysigns_iff)

### `Audit.Arbitrary.signs_display`

[Proof](../../Audit/Arbitrary/Representation.lean#L51) · [Axioms](../axiomas.txt#L1717) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.signs_display (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.signs (Audit.Arbitrary.display X) = X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.canonical_extends`

[Proof](../../Audit/Arbitrary/Representation.lean#L61) · [Axioms](../axiomas.txt#L1718) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.canonical_extends (C : Audit.Arbitrary.Row → Prop)
  ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
  ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄ (h : Audit.Modal.Entails Γ p) :
  Audit.Arbitrary.canonical C Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.canonical_regular`

[Proof](../../Audit/Arbitrary/Representation.lean#L64) · [Axioms](../axiomas.txt#L1719) · Parameters 1 · Proof parameters 0 · Transitive theorems 6

```lean
Audit.Arbitrary.canonical_regular.{u} (C : Audit.Arbitrary.Row → Prop) :
  Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical C))
```

**Direct references** [`Arbitrary.canonical_extends`](Arbitrary.md#auditarbitrarycanonical_extends) · [`Arbitrary.instance_regular_of`](Arbitrary.md#auditarbitraryinstance_regular_of) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Moore.top`

[Proof](../../Audit/Arbitrary/Representation.lean#L67) · [Axioms](../axiomas.txt#L1720) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Moore.top {C : Audit.Arbitrary.Row → Prop} (hc : Audit.Arbitrary.Moore C) : C fun x => True
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.modal_of_test`

[Proof](../../Audit/Arbitrary/Representation.lean#L70) · [Axioms](../axiomas.txt#L1721) · Parameters 2 · Proof parameters 1 · Transitive theorems 3

```lean
Audit.Arbitrary.modal_of_test {D : Audit.Modal.Family Audit.Argument.Comparison}
  (ht : D Audit.Modal.Pool.test) :
  Audit.Modal.Paraconsistent (Audit.Modal.Consequence fun {U} => D) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Modal.Consequence fun {U} => D)
```

**Direct references** [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil)

### `Audit.Arbitrary.canonical_modal`

[Proof](../../Audit/Arbitrary/Representation.lean#L80) · [Axioms](../axiomas.txt#L1722) · Parameters 2 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.canonical_modal {C : Audit.Arbitrary.Row → Prop} (hc : Audit.Arbitrary.Moore C) :
  Audit.Modal.Paraconsistent (Audit.Arbitrary.canonical C) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.canonical C)
```

**Direct references** [`Arbitrary.Moore.top`](Arbitrary.md#auditarbitrarymooretop) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

### `Audit.Arbitrary.canonical_literal`

[Proof](../../Audit/Arbitrary/Representation.lean#L89) · [Axioms](../axiomas.txt#L1723) · Parameters 3 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.canonical_literal (C : Audit.Arbitrary.Row → Prop) (Γ : List Audit.Arbitrary.Literal)
  (a : Audit.Arbitrary.Literal) :
  Audit.Arbitrary.canonical C (List.map Audit.Arbitrary.statement Γ) (Audit.Arbitrary.statement a) ↔
    ∀ (Y : Audit.Arbitrary.Row), C Y → (∀ (b : Audit.Arbitrary.Literal), b ∈ Γ → Y b) → Y a
```

**Direct references** [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display) · [`Arbitrary.signs_iff`](Arbitrary.md#auditarbitrarysigns_iff)

### `Audit.Arbitrary.canonical_iff`

[Proof](../../Audit/Arbitrary/Representation.lean#L109) · [Axioms](../axiomas.txt#L1724) · Parameters 3 · Proof parameters 1 · Transitive theorems 21

```lean
Audit.Arbitrary.canonical_iff.{u} {C : Audit.Arbitrary.Row → Prop} {X : Audit.Arbitrary.Row}
  (hc : Audit.Arbitrary.Moore C) :
  Audit.Arbitrary.Realizes (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical C)) X ↔ C X
```

**Direct references** [`Arbitrary.canonical_literal`](Arbitrary.md#auditarbitrarycanonical_literal) · [`Arbitrary.canonical_regular`](Arbitrary.md#auditarbitrarycanonical_regular) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.listing_test`](Arbitrary.md#auditarbitrarylisting_test) · [`Arbitrary.mem_listing`](Arbitrary.md#auditarbitrarymem_listing) · [`Arbitrary.realizes_point`](Arbitrary.md#auditarbitraryrealizes_point) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

### `Audit.Arbitrary.representation_iff`

[Proof](../../Audit/Arbitrary/Representation.lean#L136) · [Axioms](../axiomas.txt#L1725) · Parameters 1 · Proof parameters 0 · Transitive theorems 29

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

[Proof](../../Audit/Arbitrary/Representation.lean#L150) · [Axioms](../axiomas.txt#L1726) · Parameters 2 · Proof parameters 0 · Transitive theorems 32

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

## [Audit/Arbitrary/Requests.lean](../../Audit/Arbitrary/Requests.lean)

### `Audit.Arbitrary.Requests.context_holds`

[Proof](../../Audit/Arbitrary/Requests.lean#L33) · [Axioms](../axiomas.txt#L1727) · Parameters 9 · Proof parameters 3 · Transitive theorems 0

```lean
Audit.Arbitrary.Requests.context_holds.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} {d : L → Prop} (h : Audit.Arbitrary.Opposed T)
  (hr : Audit.Arbitrary.Reads S T K d) (p : L) : p ∈ Audit.Arbitrary.context S → d p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Requests.needed`

[Proof](../../Audit/Arbitrary/Requests.lean#L42) · [Axioms](../axiomas.txt#L1728) · Parameters 9 · Proof parameters 3 · Transitive theorems 1

```lean
Audit.Arbitrary.Requests.needed.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} {P N : Prop} (h : Audit.Arbitrary.Opposed T)
  (hr : Audit.Arbitrary.Admits S T K) (hd : Audit.Arbitrary.Requests.Demands S P N) :
  (P → ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
    (N →
      K Audit.Modal.World.ordinary Audit.Argument.Comparison.np →
        ¬T Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Requests.context_holds`](Arbitrary.md#auditarbitraryrequestscontext_holds)

### `Audit.Arbitrary.Requests.needed_all`

[Proof](../../Audit/Arbitrary/Requests.lean#L54) · [Axioms](../axiomas.txt#L1729) · Parameters 10 · Proof parameters 4 · Transitive theorems 3

```lean
Audit.Arbitrary.Requests.needed_all.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} {P N : Prop} (h : Audit.Arbitrary.Opposed T)
  (hr : Audit.Arbitrary.Admits S T K) (hd : Audit.Arbitrary.Requests.Demands S P N)
  (hs : Audit.Arbitrary.Reindexes S) :
  (P → ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
    (N →
      ∀ (c : Audit.Argument.Comparison), K Audit.Modal.World.ordinary c → ¬T Audit.Modal.World.ordinary c)
```

**Direct references** [`Arbitrary.Admits.reindex`](Arbitrary.md#auditarbitraryadmitsreindex) · [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded)

### `Audit.Arbitrary.Requests.selective_modal`

[Proof](../../Audit/Arbitrary/Requests.lean#L67) · [Axioms](../axiomas.txt#L1730) · Parameters 2 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Requests.selective_modal (P N : Prop) :
  Audit.Modal.Paraconsistent (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Requests.selective P N) ∧
    Audit.Modal.DistinguishesPossibility
      (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Requests.selective P N)
```

**Direct references** [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test)

### `Audit.Arbitrary.Requests.selective_demands`

[Proof](../../Audit/Arbitrary/Requests.lean#L72) · [Axioms](../axiomas.txt#L1731) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Requests.selective_demands.{u} (P N : Prop) :
  Audit.Arbitrary.Requests.Demands
    (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Requests.selective P N))
    P N
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Requests.selective_iff`

[Proof](../../Audit/Arbitrary/Requests.lean#L80) · [Axioms](../axiomas.txt#L1732) · Parameters 5 · Proof parameters 1 · Transitive theorems 27

```lean
Audit.Arbitrary.Requests.selective_iff.{u} {T K : Audit.Arbitrary.Table} {P N : Prop}
  (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits
      (Audit.Arbitrary.instanceOf
        (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Requests.selective P N))
      T K ↔
    (P → ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      (N →
        K Audit.Modal.World.ordinary Audit.Argument.Comparison.np →
          ¬T Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded) · [`Arbitrary.Requests.selective_demands`](Arbitrary.md#auditarbitraryrequestsselective_demands) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits)

### `Audit.Arbitrary.Requests.possible_iff`

[Proof](../../Audit/Arbitrary/Requests.lean#L101) · [Axioms](../axiomas.txt#L1733) · Parameters 5 · Proof parameters 1 · Transitive theorems 34

```lean
Audit.Arbitrary.Requests.possible_iff.{u} {T K : Audit.Arbitrary.Table} {P N : Prop}
  (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Requests.Possible T K P N ↔
    (P → ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      (N →
        K Audit.Modal.World.ordinary Audit.Argument.Comparison.np →
          ¬T Audit.Modal.World.ordinary Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Requests.needed`](Arbitrary.md#auditarbitraryrequestsneeded) · [`Arbitrary.Requests.selective_demands`](Arbitrary.md#auditarbitraryrequestsselective_demands) · [`Arbitrary.Requests.selective_iff`](Arbitrary.md#auditarbitraryrequestsselective_iff) · [`Arbitrary.Requests.selective_modal`](Arbitrary.md#auditarbitraryrequestsselective_modal) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive)

### `Audit.Arbitrary.Requests.routes_trans`

[Proof](../../Audit/Arbitrary/Requests.lean#L114) · [Axioms](../axiomas.txt#L1734) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Requests.routes_trans (P N : Prop) :
  Audit.Arbitrary.Transport.Trans (Audit.Arbitrary.Requests.routes P N)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Requests.uniform_demands`

[Proof](../../Audit/Arbitrary/Requests.lean#L121) · [Axioms](../axiomas.txt#L1735) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Requests.uniform_demands.{u} (P N : Prop) :
  Audit.Arbitrary.Requests.Demands (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Requests.uniform P N)) P N
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Requests.uniform_iff`

[Proof](../../Audit/Arbitrary/Requests.lean#L131) · [Axioms](../axiomas.txt#L1736) · Parameters 5 · Proof parameters 1 · Transitive theorems 27

```lean
Audit.Arbitrary.Requests.uniform_iff.{u} {T K : Audit.Arbitrary.Table} {P N : Prop}
  (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Requests.uniform P N)) T K ↔
    (P → ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      (N →
        ∀ (c : Audit.Argument.Comparison), K Audit.Modal.World.ordinary c → ¬T Audit.Modal.World.ordinary c)
```

**Direct references** [`Arbitrary.Requests.routes_trans`](Arbitrary.md#auditarbitraryrequestsroutes_trans) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff)

### `Audit.Arbitrary.Requests.modal_to_letters`

[Proof](../../Audit/Arbitrary/Requests.lean#L146) · [Axioms](../axiomas.txt#L1737) · Parameters 5 · Proof parameters 1 · Transitive theorems 5

```lean
Audit.Arbitrary.Requests.modal_to_letters.{u} {T K : Audit.Arbitrary.Table} {P N : Prop}
  (h : Audit.Arbitrary.Requests.WithModality T K P N) : Audit.Arbitrary.Requests.WithLetters T K P N
```

**Direct references** [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

### `Audit.Arbitrary.Requests.modal_iff`

[Proof](../../Audit/Arbitrary/Requests.lean#L150) · [Axioms](../axiomas.txt#L1738) · Parameters 5 · Proof parameters 1 · Transitive theorems 39

```lean
Audit.Arbitrary.Requests.modal_iff.{u} {T K : Audit.Arbitrary.Table} {P N : Prop}
  (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Requests.WithModality T K P N ↔
    (P → ∀ (c : Audit.Argument.Comparison), T Audit.Modal.World.ordinary c) ∧
      (N →
        ∀ (c : Audit.Argument.Comparison), K Audit.Modal.World.ordinary c → ¬T Audit.Modal.World.ordinary c)
```

**Direct references** [`Arbitrary.Requests.modal_to_letters`](Arbitrary.md#auditarbitraryrequestsmodal_to_letters) · [`Arbitrary.Requests.needed_all`](Arbitrary.md#auditarbitraryrequestsneeded_all) · [`Arbitrary.Requests.uniform_demands`](Arbitrary.md#auditarbitraryrequestsuniform_demands) · [`Arbitrary.Requests.uniform_iff`](Arbitrary.md#auditarbitraryrequestsuniform_iff) · [`Arbitrary.Transport.realize`](Arbitrary.md#auditarbitrarytransportrealize)

### `Audit.Arbitrary.Requests.letters_iff`

[Proof](../../Audit/Arbitrary/Requests.lean#L161) · [Axioms](../axiomas.txt#L1739) · Parameters 5 · Proof parameters 1 · Transitive theorems 40

```lean
Audit.Arbitrary.Requests.letters_iff.{u} {T K : Audit.Arbitrary.Table} {P N : Prop}
  (h : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Requests.WithLetters T K P N ↔ Audit.Arbitrary.Requests.WithModality T K P N
```

**Direct references** [`Arbitrary.Requests.modal_iff`](Arbitrary.md#auditarbitraryrequestsmodal_iff) · [`Arbitrary.Requests.modal_to_letters`](Arbitrary.md#auditarbitraryrequestsmodal_to_letters) · [`Arbitrary.Requests.needed_all`](Arbitrary.md#auditarbitraryrequestsneeded_all)

### `Audit.Arbitrary.Requests.Outputs.demands`

[Proof](../../Audit/Arbitrary/Requests.lean#L173) · [Axioms](../axiomas.txt#L1740) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Requests.Outputs.demands.{u} {L : Type u} {S : Audit.Arbitrary.Language L} {P N : Prop}
  (h : Audit.Arbitrary.Requests.Outputs S P N) : Audit.Arbitrary.Requests.Demands S P N
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Requests.test_no`

[Proof](../../Audit/Arbitrary/Requests.lean#L175) · [Axioms](../axiomas.txt#L1741) · Parameters 3 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Requests.test_no {P N : Prop} (hn : ¬P) :
  Audit.Arbitrary.Transport.models (Audit.Arbitrary.Requests.routes P N)
    (Audit.Argument.exampleModel (fun x => Audit.Modal.Value.no) Audit.Modal.Value.yes)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Requests.test_yes`

[Proof](../../Audit/Arbitrary/Requests.lean#L183) · [Axioms](../axiomas.txt#L1742) · Parameters 3 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Requests.test_yes {P N : Prop} (hn : ¬N) :
  Audit.Arbitrary.Transport.models (Audit.Arbitrary.Requests.routes P N)
    (Audit.Argument.exampleModel (fun x => Audit.Modal.Value.yes) Audit.Modal.Value.yes)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Requests.to_selective`

[Proof](../../Audit/Arbitrary/Requests.lean#L191) · [Axioms](../axiomas.txt#L1743) · Parameters 5 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Requests.to_selective {P N : Prop} {V : Type}
  {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (h : Audit.Arbitrary.Transport.models (Audit.Arbitrary.Requests.routes P N) M) :
  Audit.Arbitrary.Requests.selective P N M
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Requests.uniform_outputs`

[Proof](../../Audit/Arbitrary/Requests.lean#L196) · [Axioms](../axiomas.txt#L1744) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Requests.uniform_outputs.{u} (P N : Prop) :
  Audit.Arbitrary.Requests.Outputs (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Requests.uniform P N)) P N
```

**Direct references** [`Arbitrary.Requests.test_no`](Arbitrary.md#auditarbitraryrequeststest_no) · [`Arbitrary.Requests.test_yes`](Arbitrary.md#auditarbitraryrequeststest_yes) · [`Arbitrary.Requests.uniform_demands`](Arbitrary.md#auditarbitraryrequestsuniform_demands) · [`Argument.free_ground`](General.md#auditargumentfree_ground)

### `Audit.Arbitrary.Requests.selective_outputs`

[Proof](../../Audit/Arbitrary/Requests.lean#L205) · [Axioms](../axiomas.txt#L1745) · Parameters 2 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Requests.selective_outputs.{u} (P N : Prop) :
  Audit.Arbitrary.Requests.Outputs
    (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Requests.selective P N))
    P N
```

**Direct references** [`Arbitrary.Requests.selective_demands`](Arbitrary.md#auditarbitraryrequestsselective_demands) · [`Arbitrary.Requests.test_no`](Arbitrary.md#auditarbitraryrequeststest_no) · [`Arbitrary.Requests.test_yes`](Arbitrary.md#auditarbitraryrequeststest_yes) · [`Arbitrary.Requests.to_selective`](Arbitrary.md#auditarbitraryrequeststo_selective) · [`Argument.free_ground`](General.md#auditargumentfree_ground)

### `Audit.Arbitrary.Requests.negative_policy`

[Proof](../../Audit/Arbitrary/Requests.lean#L217) · [Axioms](../axiomas.txt#L1746) · Parameters 1 · Proof parameters 0 · Transitive theorems 435

```lean
Audit.Arbitrary.Requests.negative_policy.{u} (K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Requests.Possible Audit.Arbitrary.actual K False True ↔
    K Audit.Modal.World.ordinary Audit.Argument.Comparison.np → Audit.Machine.P ≠ Audit.Machine.NP
```

**Direct references** [`Arbitrary.Requests.possible_iff`](Arbitrary.md#auditarbitraryrequestspossible_iff) · [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed)

### `Audit.Arbitrary.Requests.positive_policy`

[Proof](../../Audit/Arbitrary/Requests.lean#L222) · [Axioms](../axiomas.txt#L1747) · Parameters 1 · Proof parameters 0 · Transitive theorems 441

```lean
Audit.Arbitrary.Requests.positive_policy.{u} (K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Requests.WithModality Audit.Arbitrary.actual K True False ↔
    Audit.Article.ordinaryConclusion
```

**Direct references** [`Arbitrary.Requests.modal_iff`](Arbitrary.md#auditarbitraryrequestsmodal_iff) · [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed) · [`Arbitrary.all_ordinary_iff`](Arbitrary.md#auditarbitraryall_ordinary_iff)

### `Audit.Arbitrary.Requests.joint_policy`

[Proof](../../Audit/Arbitrary/Requests.lean#L227) · [Axioms](../axiomas.txt#L1748) · Parameters 1 · Proof parameters 0 · Transitive theorems 436

```lean
Audit.Arbitrary.Requests.joint_policy.{u} (K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Requests.Possible Audit.Arbitrary.actual K True True ↔
    Audit.Article.ordinaryConclusion ∧ ¬K Audit.Modal.World.ordinary Audit.Argument.Comparison.np
```

**Direct references** [`Arbitrary.Requests.possible_iff`](Arbitrary.md#auditarbitraryrequestspossible_iff) · [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed) · [`Arbitrary.all_ordinary_iff`](Arbitrary.md#auditarbitraryall_ordinary_iff)

### `Audit.Arbitrary.Requests.joint_modal_policy`

[Proof](../../Audit/Arbitrary/Requests.lean#L233) · [Axioms](../axiomas.txt#L1749) · Parameters 1 · Proof parameters 0 · Transitive theorems 441

```lean
Audit.Arbitrary.Requests.joint_modal_policy.{u} (K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.Requests.WithModality Audit.Arbitrary.actual K True True ↔
    Audit.Article.ordinaryConclusion ∧ Audit.Arbitrary.OpenAt K Audit.Modal.World.ordinary
```

**Direct references** [`Arbitrary.Requests.modal_iff`](Arbitrary.md#auditarbitraryrequestsmodal_iff) · [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed) · [`Arbitrary.all_ordinary_iff`](Arbitrary.md#auditarbitraryall_ordinary_iff)

### `Audit.Arbitrary.Requests.space_only`

[Proof](../../Audit/Arbitrary/Requests.lean#L241) · [Axioms](../axiomas.txt#L1750) · Parameters 0 · Proof parameters 0 · Transitive theorems 467

```lean
Audit.Arbitrary.Requests.space_only.{u} :
  have K := fun i c => i = Audit.Modal.World.ordinary ∧ c = Audit.Argument.Comparison.space;
  Audit.Arbitrary.Requests.Possible Audit.Arbitrary.actual K False True ∧
    (Audit.Arbitrary.Requests.WithLetters Audit.Arbitrary.actual K False True ↔
      Audit.Machine.P ≠ Audit.Machine.PSPACE)
```

**Direct references** [`Arbitrary.Requests.letters_iff`](Arbitrary.md#auditarbitraryrequestsletters_iff) · [`Arbitrary.Requests.modal_iff`](Arbitrary.md#auditarbitraryrequestsmodal_iff) · [`Arbitrary.Requests.negative_policy`](Arbitrary.md#auditarbitraryrequestsnegative_policy) · [`Arbitrary.actual_opposed`](Arbitrary.md#auditarbitraryactual_opposed)

## [Audit/Arbitrary/Scenarios.lean](../../Audit/Arbitrary/Scenarios.lean)

### `Audit.Arbitrary.scenario_ext`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L33) · [Axioms](../axiomas.txt#L1751) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.scenario_ext {s t : Audit.Arbitrary.Scenario}
  (h : ∀ (c : Audit.Argument.Comparison), s.ordinary c ↔ t.ordinary c) : s = t
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.actual_case`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L39) · [Axioms](../axiomas.txt#L1752) · Parameters 1 · Proof parameters 0 · Transitive theorems 399

```lean
Audit.Arbitrary.actual_case (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.actual = s.table ↔
    ∀ (c : Audit.Argument.Comparison), Audit.Article.comparisonAt Audit.Machine.empty c ↔ s.ordinary c
```

**Direct references** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a)

### `Audit.Arbitrary.actual_neither`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L51) · [Axioms](../axiomas.txt#L1753) · Parameters 0 · Proof parameters 0 · Transitive theorems 402

```lean
Audit.Arbitrary.actual_neither :
  Audit.Arbitrary.actual = Audit.Arbitrary.Scenario.neither.table ↔ Audit.Machine.P ≠ Audit.Machine.NP
```

**Direct references** [`Arbitrary.actual_case`](Arbitrary.md#auditarbitraryactual_case) · [`Compiler.ordinary_iff_space`](Compiler.md#auditcompilerordinary_iff_space)

### `Audit.Arbitrary.actual_npOnly`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L61) · [Axioms](../axiomas.txt#L1754) · Parameters 0 · Proof parameters 0 · Transitive theorems 400

```lean
Audit.Arbitrary.actual_npOnly :
  Audit.Arbitrary.actual = Audit.Arbitrary.Scenario.npOnly.table ↔
    Audit.Machine.P = Audit.Machine.NP ∧ Audit.Machine.P ≠ Audit.Machine.PSPACE
```

**Direct references** [`Arbitrary.actual_case`](Arbitrary.md#auditarbitraryactual_case)

### `Audit.Arbitrary.actual_both`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L67) · [Axioms](../axiomas.txt#L1755) · Parameters 0 · Proof parameters 0 · Transitive theorems 400

```lean
Audit.Arbitrary.actual_both :
  Audit.Arbitrary.actual = Audit.Arbitrary.Scenario.both.table ↔ Audit.Article.ordinaryConclusion
```

**Direct references** [`Arbitrary.actual_case`](Arbitrary.md#auditarbitraryactual_case)

### `Audit.Arbitrary.actual_unique`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L73) · [Axioms](../axiomas.txt#L1756) · Parameters 0 · Proof parameters 0 · Transitive theorems 406

```lean
Audit.Arbitrary.actual_unique :
  ∃ s,
    Audit.Arbitrary.actual = s.table ∧
      ∀ (t : Audit.Arbitrary.Scenario), Audit.Arbitrary.actual = t.table → t = s
```

**Direct references** [`Arbitrary.actual_both`](Arbitrary.md#auditarbitraryactual_both) · [`Arbitrary.actual_case`](Arbitrary.md#auditarbitraryactual_case) · [`Arbitrary.actual_neither`](Arbitrary.md#auditarbitraryactual_neither) · [`Arbitrary.actual_npOnly`](Arbitrary.md#auditarbitraryactual_nponly) · [`Arbitrary.scenario_ext`](Arbitrary.md#auditarbitraryscenario_ext)

### `Audit.Arbitrary.gap_iff`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L87) · [Axioms](../axiomas.txt#L1757) · Parameters 0 · Proof parameters 0 · Transitive theorems 471

```lean
Audit.Arbitrary.gap_iff.{u, v} :
  ¬Audit.Arbitrary.ExistsFaithful ∧ ¬Audit.Reduction.Unknown.ExistsNegative ↔
    Audit.Arbitrary.actual = Audit.Arbitrary.Scenario.npOnly.table
```

**Direct references** [`Arbitrary.actual_npOnly`](Arbitrary.md#auditarbitraryactual_nponly) · [`Arbitrary.unknown_iff`](General.md#auditarbitraryunknown_iff) · [`Reduction.Unknown.unknown_negative_iff`](Reduction.md#auditreductionunknownunknown_negative_iff)

### `Audit.Arbitrary.instance_reindexes`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L124) · [Axioms](../axiomas.txt#L1758) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.instance_reindexes.{u} {R : Audit.Existence.Logic}
  (h : Audit.Arbitrary.AtomSubstitution R) : Audit.Arbitrary.Reindexes (Audit.Arbitrary.instanceOf R)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.system_reindexes`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L135) · [Axioms](../axiomas.txt#L1759) · Parameters 2 · Proof parameters 1 · Transitive theorems 2

```lean
Audit.Arbitrary.system_reindexes.{u} {R : Audit.Existence.Logic} (h : Audit.Modal.System R) :
  Audit.Arbitrary.Reindexes (Audit.Arbitrary.instanceOf R)
```

**Direct references** [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution)

### `Audit.Arbitrary.Admits.reindex`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L138) · [Axioms](../axiomas.txt#L1760) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Admits.reindex.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} (h : Audit.Arbitrary.Admits S T K) (hr : Audit.Arbitrary.Reindexes S)
  (σ : Audit.Argument.Comparison → Audit.Argument.Comparison) :
  Audit.Arbitrary.Admits S (fun i c => T i (σ c)) fun i c => K i (σ c)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.HasSpectra.nested`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L164) · [Axioms](../axiomas.txt#L1761) · Parameters 5 · Proof parameters 1 · Transitive theorems 8

```lean
Audit.Arbitrary.HasSpectra.nested.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {W C : Audit.Arbitrary.Spectrum} (h : Audit.Arbitrary.HasSpectra S W C) : Audit.Arbitrary.Nested W C
```

**Direct references** [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy)

### `Audit.Arbitrary.endpoints_of_reindex`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L167) · [Axioms](../axiomas.txt#L1762) · Parameters 6 · Proof parameters 2 · Transitive theorems 1

```lean
Audit.Arbitrary.endpoints_of_reindex.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (hr : Audit.Arbitrary.Reindexes S) (k : Prop) (U : Audit.Arbitrary.Spectrum)
  (h : ∀ (s : Audit.Arbitrary.Scenario), (Audit.Arbitrary.Admits S s.table fun x x_1 => k) ↔ U s) :
  Audit.Arbitrary.Endpoints U
```

**Direct references** [`Arbitrary.Admits.reindex`](Arbitrary.md#auditarbitraryadmitsreindex)

### `Audit.Arbitrary.HasSpectra.atomic`

[Proof](../../Audit/Arbitrary/Scenarios.lean#L182) · [Axioms](../axiomas.txt#L1763) · Parameters 6 · Proof parameters 2 · Transitive theorems 11

```lean
Audit.Arbitrary.HasSpectra.atomic.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {W C : Audit.Arbitrary.Spectrum} (h : Audit.Arbitrary.HasSpectra S W C)
  (hr : Audit.Arbitrary.Reindexes S) : Audit.Arbitrary.AtomicConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.nested`](Arbitrary.md#auditarbitraryhasspectranested) · [`Arbitrary.endpoints_of_reindex`](Arbitrary.md#auditarbitraryendpoints_of_reindex)

## [Audit/Arbitrary/Separation.lean](../../Audit/Arbitrary/Separation.lean)

### `Audit.Arbitrary.required_eq`

[Proof](../../Audit/Arbitrary/Separation.lean#L23) · [Axioms](../axiomas.txt#L1764) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.required_eq.{u} {L : Type u} (S : Audit.Arbitrary.Language L) (T : Audit.Arbitrary.Table) :
  Audit.Arbitrary.required S T = Audit.Arbitrary.inputs S (Audit.Arbitrary.baseline T)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.forbidden_eq`

[Proof](../../Audit/Arbitrary/Separation.lean#L35) · [Axioms](../axiomas.txt#L1765) · Parameters 4 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.forbidden_eq.{u} {L : Type u} (S : Audit.Arbitrary.Language L)
  (T K : Audit.Arbitrary.Table) :
  Audit.Arbitrary.forbidden S T K = Audit.Arbitrary.inputs S (Audit.Arbitrary.banned T K)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.admits_visible`

[Proof](../../Audit/Arbitrary/Separation.lean#L47) · [Axioms](../axiomas.txt#L1766) · Parameters 4 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.admits_visible.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {T K : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Admits S T K ↔
    ∀ (a : Audit.Arbitrary.Literal),
      Audit.Arbitrary.banned T K a → ¬Audit.Arbitrary.visible S (Audit.Arbitrary.baseline T) a
```

**Direct references** [`Arbitrary.admits_iff`](Arbitrary.md#auditarbitraryadmits_iff) · [`Arbitrary.compatible_iff`](Arbitrary.md#auditarbitrarycompatible_iff) · [`Arbitrary.forbidden_eq`](Arbitrary.md#auditarbitraryforbidden_eq) · [`Arbitrary.required_eq`](Arbitrary.md#auditarbitraryrequired_eq)

### `Audit.Arbitrary.visible_listing`

[Proof](../../Audit/Arbitrary/Separation.lean#L55) · [Axioms](../axiomas.txt#L1767) · Parameters 5 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.visible_listing.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  (h : Audit.Arbitrary.Regular S) (X : Audit.Arbitrary.Row) (a : Audit.Arbitrary.Literal) :
  Audit.Arbitrary.visible S X a ↔
    S.derives (List.map (Audit.Arbitrary.form S) (Audit.Arbitrary.listing X)) (Audit.Arbitrary.form S a)
```

**Direct references** [`Arbitrary.literal_iff`](Arbitrary.md#auditarbitraryliteral_iff)

### `Audit.Arbitrary.baseline_size`

[Proof](../../Audit/Arbitrary/Separation.lean#L59) · [Axioms](../axiomas.txt#L1768) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.baseline_size (T : Audit.Arbitrary.Table) :
  (Audit.Arbitrary.listing (Audit.Arbitrary.baseline T)).length = 6
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.admits_sequents`

[Proof](../../Audit/Arbitrary/Separation.lean#L68) · [Axioms](../axiomas.txt#L1769) · Parameters 4 · Proof parameters 1 · Transitive theorems 14

```lean
Audit.Arbitrary.admits_sequents.{u} {T K : Audit.Arbitrary.Table} {R : Audit.Existence.Logic}
  (h : Audit.Arbitrary.Regular (Audit.Arbitrary.instanceOf R)) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K ↔
    ∀ (a : Audit.Arbitrary.Literal),
      Audit.Arbitrary.banned T K a →
        ¬R (List.map Audit.Arbitrary.statement (Audit.Arbitrary.listing (Audit.Arbitrary.baseline T)))
            (Audit.Arbitrary.statement a)
```

**Direct references** [`Arbitrary.admits_visible`](Arbitrary.md#auditarbitraryadmits_visible) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.visible_listing`](Arbitrary.md#auditarbitraryvisible_listing)

### `Audit.Arbitrary.models_baseline`

[Proof](../../Audit/Arbitrary/Separation.lean#L81) · [Axioms](../axiomas.txt#L1770) · Parameters 4 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.models_baseline {T : Audit.Arbitrary.Table} {U : Type}
  (M : Audit.Modal.Model U Audit.Argument.Comparison) (w : U) :
  Audit.Modal.Models M w
      (List.map Audit.Arbitrary.statement (Audit.Arbitrary.listing (Audit.Arbitrary.baseline T))) ↔
    Audit.Arbitrary.Covers T (Audit.Arbitrary.signs M)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.separation_iff`

[Proof](../../Audit/Arbitrary/Separation.lean#L85) · [Axioms](../axiomas.txt#L1771) · Parameters 3 · Proof parameters 0 · Transitive theorems 22

```lean
Audit.Arbitrary.separation_iff.{u} {T K : Audit.Arbitrary.Table}
  {D : Audit.Modal.Family Audit.Argument.Comparison} :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => D)) T K ↔
    ∀ (a : Audit.Arbitrary.Literal),
      Audit.Arbitrary.banned T K a →
        ∃ U M, D M ∧ Audit.Arbitrary.Covers T (Audit.Arbitrary.signs M) ∧ ¬Audit.Arbitrary.signs M a
```

**Direct references** [`Arbitrary.admits_sequents`](Arbitrary.md#auditarbitraryadmits_sequents) · [`Arbitrary.instance_regular_of`](Arbitrary.md#auditarbitraryinstance_regular_of) · [`Arbitrary.models_baseline`](Arbitrary.md#auditarbitrarymodels_baseline) · [`Arbitrary.signs_iff`](Arbitrary.md#auditarbitrarysigns_iff) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.point_admits`

[Proof](../../Audit/Arbitrary/Separation.lean#L104) · [Axioms](../axiomas.txt#L1772) · Parameters 8 · Proof parameters 3 · Transitive theorems 23

```lean
Audit.Arbitrary.point_admits.{u} {T K : Audit.Arbitrary.Table}
  {D : Audit.Modal.Family Audit.Argument.Comparison} {U : Type}
  {M : Audit.Modal.Model U Audit.Argument.Comparison} (h : D M)
  (hg : Audit.Arbitrary.Covers T (Audit.Arbitrary.signs M))
  (hn : ∀ (a : Audit.Arbitrary.Literal), Audit.Arbitrary.banned T K a → ¬Audit.Arbitrary.signs M a) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => D)) T K
```

**Direct references** [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.canonical_admits`

[Proof](../../Audit/Arbitrary/Separation.lean#L109) · [Axioms](../axiomas.txt#L1773) · Parameters 3 · Proof parameters 0 · Transitive theorems 24

```lean
Audit.Arbitrary.canonical_admits.{u} {T K : Audit.Arbitrary.Table} {C : Audit.Arbitrary.Row → Prop} :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.canonical C)) T K ↔
    ∀ (a : Audit.Arbitrary.Literal),
      Audit.Arbitrary.banned T K a → ∃ X, C X ∧ Audit.Arbitrary.Covers T X ∧ ¬X a
```

**Direct references** [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff) · [`Arbitrary.signs_display`](Arbitrary.md#auditarbitrarysigns_display)

## [Audit/Arbitrary/Sharpness.lean](../../Audit/Arbitrary/Sharpness.lean)

### `Audit.Arbitrary.Sharpness.classical_at_B`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L36) · [Axioms](../axiomas.txt#L1774) · Parameters 6 · Proof parameters 3 · Transitive theorems 7

```lean
Audit.Arbitrary.Sharpness.classical_at_B {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (hg : Audit.Modal.Pool.generated Audit.Reduction.Unknown.right M)
  (hb : Audit.Arbitrary.Sharpness.BivalentAtB M) (p : Audit.Argument.Statement)
  (hp : Audit.Arbitrary.Sharpness.Away p) :
  Audit.Modal.Against M (M.name Audit.Modal.World.B) p ↔ ¬Audit.Modal.Holds M (M.name Audit.Modal.World.B) p
```

**Direct references** [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval)

### `Audit.Arbitrary.Sharpness.substitutes`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L57) · [Axioms](../axiomas.txt#L1775) · Parameters 0 · Proof parameters 0 · Transitive theorems 11

```lean
Audit.Arbitrary.Sharpness.substitutes :
  Audit.Arbitrary.Sharpness.Substitutes Audit.Arbitrary.Sharpness.exampleLogic
```

**Direct references** [`Arbitrary.Sharpness.classical_at_B`](Arbitrary.md#auditarbitrarysharpnessclassical_at_b) · [`Modal.Pool.stable`](Modal.md#auditmodalpoolstable) · [`Modal.eval_subst`](General.md#auditmodaleval_subst) · [`Modal.models_subst`](General.md#auditmodalmodels_subst)

### `Audit.Arbitrary.Sharpness.modal`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L72) · [Axioms](../axiomas.txt#L1776) · Parameters 0 · Proof parameters 0 · Transitive theorems 15

```lean
Audit.Arbitrary.Sharpness.modal :
  Audit.Modal.Paraconsistent Audit.Arbitrary.Sharpness.exampleLogic ∧
    Audit.Modal.DistinguishesPossibility Audit.Arbitrary.Sharpness.exampleLogic
```

**Direct references** [`Arbitrary.Structural.common_backward`](Arbitrary.md#auditarbitrarystructuralcommon_backward) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Modal.Pool.test_generated`](Modal.md#auditmodalpooltest_generated)

### `Audit.Arbitrary.Sharpness.excludes_certification`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L76) · [Axioms](../axiomas.txt#L1777) · Parameters 1 · Proof parameters 0 · Transitive theorems 23

```lean
Audit.Arbitrary.Sharpness.excludes_certification.{u} (s : Audit.Arbitrary.Scenario) :
  ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Arbitrary.Sharpness.exampleLogic) s.table
      Audit.Arbitrary.strict
```

**Direct references** [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.Sharpness.excludes_middle`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L82) · [Axioms](../axiomas.txt#L1778) · Parameters 0 · Proof parameters 0 · Transitive theorems 32

```lean
Audit.Arbitrary.Sharpness.excludes_middle.{u} :
  ¬Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Arbitrary.Sharpness.exampleLogic)
      Audit.Arbitrary.Scenario.npOnly.table Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Structural.lower_support`](Arbitrary.md#auditarbitrarystructurallower_support) · [`Arbitrary.Structural.upper_support`](Arbitrary.md#auditarbitrarystructuralupper_support) · [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.Sharpness.endpoint`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L90) · [Axioms](../axiomas.txt#L1779) · Parameters 2 · Proof parameters 1 · Transitive theorems 36

```lean
Audit.Arbitrary.Sharpness.endpoint.{u} (s : Audit.Arbitrary.Scenario)
  (h : s ≠ Audit.Arbitrary.Scenario.npOnly) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf Audit.Arbitrary.Sharpness.exampleLogic) s.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Structural.anchored`](Arbitrary.md#auditarbitrarystructuralanchored) · [`Arbitrary.Structural.dirty`](Arbitrary.md#auditarbitrarystructuraldirty) · [`Arbitrary.Structural.supports`](Arbitrary.md#auditarbitrarystructuralsupports) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits)

### `Audit.Arbitrary.Sharpness.exceptional_spectra`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L104) · [Axioms](../axiomas.txt#L1780) · Parameters 0 · Proof parameters 0 · Transitive theorems 42

```lean
Audit.Arbitrary.Sharpness.exceptional_spectra.{u} :
  Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf Audit.Arbitrary.Sharpness.exampleLogic)
    Audit.Arbitrary.Patterns.exceptional.W Audit.Arbitrary.Patterns.exceptional.C
```

**Direct references** [`Arbitrary.Sharpness.endpoint`](Arbitrary.md#auditarbitrarysharpnessendpoint) · [`Arbitrary.Sharpness.excludes_certification`](Arbitrary.md#auditarbitrarysharpnessexcludes_certification) · [`Arbitrary.Sharpness.excludes_middle`](Arbitrary.md#auditarbitrarysharpnessexcludes_middle)

### `Audit.Arbitrary.Sharpness.extension`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L115) · [Axioms](../axiomas.txt#L1781) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Sharpness.extension ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
  ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄ (h : Audit.Modal.Entails Γ p) :
  Audit.Arbitrary.Sharpness.exampleLogic Γ p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Sharpness.reindexes`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L117) · [Axioms](../axiomas.txt#L1782) · Parameters 0 · Proof parameters 0 · Transitive theorems 13

```lean
Audit.Arbitrary.Sharpness.reindexes.{u} :
  Audit.Arbitrary.Reindexes (Audit.Arbitrary.instanceOf Audit.Arbitrary.Sharpness.exampleLogic)
```

**Direct references** [`Arbitrary.Sharpness.substitutes`](Arbitrary.md#auditarbitrarysharpnesssubstitutes) · [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes)

### `Audit.Arbitrary.Sharpness.pins_iff`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L120) · [Axioms](../axiomas.txt#L1783) · Parameters 1 · Proof parameters 0 · Transitive theorems 74

```lean
Audit.Arbitrary.Sharpness.pins_iff.{u} (j : Audit.Modal.World) :
  Audit.Arbitrary.Pins (Audit.Arbitrary.instanceOf Audit.Arbitrary.Sharpness.exampleLogic) j ↔
    j ≠ Audit.Modal.World.A
```

**Direct references** [`Arbitrary.HasSpectra.pinned`](Arbitrary.md#auditarbitraryhasspectrapinned) · [`Arbitrary.Patterns.structural_spec`](Arbitrary.md#auditarbitrarypatternsstructural_spec) · [`Arbitrary.Patterns.unique_exception`](Arbitrary.md#auditarbitrarypatternsunique_exception) · [`Arbitrary.Sharpness.exceptional_spectra`](Arbitrary.md#auditarbitrarysharpnessexceptional_spectra) · [`Arbitrary.Sharpness.extension`](Arbitrary.md#auditarbitrarysharpnessextension) · [`Arbitrary.Sharpness.reindexes`](Arbitrary.md#auditarbitrarysharpnessreindexes) · [`Arbitrary.Sharpness.substitutes`](Arbitrary.md#auditarbitrarysharpnesssubstitutes) · [`Arbitrary.pins_of_rule`](Arbitrary.md#auditarbitrarypins_of_rule)

### `Audit.Arbitrary.Sharpness.exception_of_gap`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L130) · [Axioms](../axiomas.txt#L1784) · Parameters 4 · Proof parameters 2 · Transitive theorems 6

```lean
Audit.Arbitrary.Sharpness.exception_of_gap {W C : Audit.Arbitrary.Spectrum}
  (h : Audit.Arbitrary.AtomicConditions W C) (hk : ¬Audit.Arbitrary.StructuralConditions W C) :
  W = Audit.Arbitrary.Patterns.exceptional.W ∧ C = Audit.Arbitrary.Patterns.exceptional.C
```

**Direct references** [`Arbitrary.Patterns.atomic_spec`](Arbitrary.md#auditarbitrarypatternsatomic_spec) · [`Arbitrary.Patterns.pattern_complete`](Arbitrary.md#auditarbitrarypatternspattern_complete) · [`Arbitrary.Patterns.structural_spec`](Arbitrary.md#auditarbitrarypatternsstructural_spec) · [`Arbitrary.Patterns.unique_exception`](Arbitrary.md#auditarbitrarypatternsunique_exception)

### `Audit.Arbitrary.Sharpness.away_iff`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L141) · [Axioms](../axiomas.txt#L1785) · Parameters 2 · Proof parameters 0 · Transitive theorems 110

```lean
Audit.Arbitrary.Sharpness.away_iff.{u} (W C : Audit.Arbitrary.Spectrum) :
  (∃ R,
      Audit.Modal.Tarski R ∧
        (∀ ⦃Γ : List (Audit.Modal.Formula Audit.Argument.Comparison)⦄
            ⦃p : Audit.Modal.Formula Audit.Argument.Comparison⦄, Audit.Modal.Entails Γ p → R Γ p) ∧
          Audit.Arbitrary.Sharpness.Substitutes R ∧
            Audit.Modal.Paraconsistent R ∧
              Audit.Modal.DistinguishesPossibility R ∧
                Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf R) W C) ↔
    Audit.Arbitrary.AtomicConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.atomic`](Arbitrary.md#auditarbitraryhasspectraatomic) · [`Arbitrary.Sharpness.exception_of_gap`](Arbitrary.md#auditarbitrarysharpnessexception_of_gap) · [`Arbitrary.Sharpness.exceptional_spectra`](Arbitrary.md#auditarbitrarysharpnessexceptional_spectra) · [`Arbitrary.Sharpness.extension`](Arbitrary.md#auditarbitrarysharpnessextension) · [`Arbitrary.Sharpness.modal`](Arbitrary.md#auditarbitrarysharpnessmodal) · [`Arbitrary.Sharpness.substitutes`](Arbitrary.md#auditarbitrarysharpnesssubstitutes) · [`Arbitrary.instance_reindexes`](Arbitrary.md#auditarbitraryinstance_reindexes) · [`Arbitrary.structural_iff`](Arbitrary.md#auditarbitrarystructural_iff) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Sharpness.names_iff`

[Proof](../../Audit/Arbitrary/Sharpness.lean#L158) · [Axioms](../axiomas.txt#L1786) · Parameters 3 · Proof parameters 0 · Transitive theorems 121

```lean
Audit.Arbitrary.Sharpness.names_iff.{u} (J : Audit.Modal.World → Prop) (W C : Audit.Arbitrary.Spectrum) :
  (∃ L S,
      Audit.Arbitrary.NonExplosive S ∧
        Audit.Arbitrary.Reindexes S ∧
          (∀ (i : Audit.Modal.World), J i → Audit.Arbitrary.Pins S i) ∧ Audit.Arbitrary.HasSpectra S W C) ↔
    Audit.Arbitrary.AtomicConditions W C ∧
      (J Audit.Modal.World.A → Audit.Arbitrary.StructuralConditions W C)
```

**Direct references** [`Arbitrary.HasSpectra.atomic`](Arbitrary.md#auditarbitraryhasspectraatomic) · [`Arbitrary.HasSpectra.pinned`](Arbitrary.md#auditarbitraryhasspectrapinned) · [`Arbitrary.Sharpness.exception_of_gap`](Arbitrary.md#auditarbitrarysharpnessexception_of_gap) · [`Arbitrary.Sharpness.exceptional_spectra`](Arbitrary.md#auditarbitrarysharpnessexceptional_spectra) · [`Arbitrary.Sharpness.modal`](Arbitrary.md#auditarbitrarysharpnessmodal) · [`Arbitrary.Sharpness.pins_iff`](Arbitrary.md#auditarbitrarysharpnesspins_iff) · [`Arbitrary.Sharpness.reindexes`](Arbitrary.md#auditarbitrarysharpnessreindexes) · [`Arbitrary.instance_nonexplosive`](General.md#auditarbitraryinstance_nonexplosive) · [`Arbitrary.structural_iff`](Arbitrary.md#auditarbitrarystructural_iff) · [`Arbitrary.system_pins`](Arbitrary.md#auditarbitrarysystem_pins) · [`Arbitrary.system_reindexes`](Arbitrary.md#auditarbitrarysystem_reindexes) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive)

## [Audit/Arbitrary/Silence.lean](../../Audit/Arbitrary/Silence.lean)

### `Audit.Arbitrary.Outputs.consistent_eval`

[Proof](../../Audit/Arbitrary/Silence.lean#L20) · [Axioms](../axiomas.txt#L1787) · Parameters 7 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.consistent_eval {V α : Type} {M : Audit.Modal.Model V α}
  (h : ∀ (w : V) (c : α), (M.val w c).pos → ¬(M.val w c).neg) (p : Audit.Modal.Formula α) (w : V) :
  Audit.Modal.Holds M w p → ¬Audit.Modal.Against M w p
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.quiet_stable`

[Proof](../../Audit/Arbitrary/Silence.lean#L41) · [Axioms](../axiomas.txt#L1788) · Parameters 0 · Proof parameters 0 · Transitive theorems 1

```lean
Audit.Arbitrary.Outputs.quiet_stable : Audit.Modal.Stable fun {U} => Audit.Arbitrary.Outputs.quiet
```

**Direct references** [`Modal.eval_subst`](General.md#auditmodaleval_subst)

### `Audit.Arbitrary.Outputs.silent_quiet`

[Proof](../../Audit/Arbitrary/Silence.lean#L49) · [Axioms](../axiomas.txt#L1789) · Parameters 0 · Proof parameters 0 · Transitive theorems 4

```lean
Audit.Arbitrary.Outputs.silent_quiet : Audit.Arbitrary.Outputs.quiet Audit.Arbitrary.Outputs.silentModel
```

**Direct references** [`Arbitrary.Outputs.consistent_eval`](Arbitrary.md#auditarbitraryoutputsconsistent_eval) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval)

### `Audit.Arbitrary.Outputs.quiet_never_covers`

[Proof](../../Audit/Arbitrary/Silence.lean#L60) · [Axioms](../axiomas.txt#L1790) · Parameters 5 · Proof parameters 2 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.quiet_never_covers {T : Audit.Arbitrary.Table} {U : Type}
  {M : Audit.Modal.Model U Audit.Argument.Comparison} (h : Audit.Arbitrary.Outputs.quiet M)
  (ht : Audit.Arbitrary.Opposed T) : ¬Audit.Arbitrary.Covers T (Audit.Arbitrary.signs M)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.silence_system`

[Proof](../../Audit/Arbitrary/Silence.lean#L68) · [Axioms](../axiomas.txt#L1791) · Parameters 2 · Proof parameters 1 · Transitive theorems 12

```lean
Audit.Arbitrary.Outputs.silence_system {R : Audit.Existence.Logic} (h : Audit.Modal.System R) :
  Audit.Modal.System (Audit.Arbitrary.Outputs.silence R)
```

**Direct references** [`Arbitrary.Outputs.quiet_stable`](Arbitrary.md#auditarbitraryoutputsquiet_stable) · [`Modal.System.consequence`](Complementos.md#auditmodalsystemconsequence) · [`Modal.System.extension`](Complementos.md#auditmodalsystemextension) · [`Modal.System.nonexplosive`](Complementos.md#auditmodalsystemnonexplosive) · [`Modal.System.substitution`](Complementos.md#auditmodalsystemsubstitution) · [`Modal.Tarski.assumption`](Complementos.md#auditmodaltarskiassumption) · [`Modal.Tarski.cut`](Complementos.md#auditmodaltarskicut) · [`Modal.Tarski.weakening`](Complementos.md#auditmodaltarskiweakening) · [`Modal.semantic_subst`](Modal.md#auditmodalsemantic_subst) · [`Modal.semantic_tarski`](Modal.md#auditmodalsemantic_tarski)

### `Audit.Arbitrary.Outputs.silence_modal`

[Proof](../../Audit/Arbitrary/Silence.lean#L79) · [Axioms](../axiomas.txt#L1792) · Parameters 2 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Outputs.silence_modal {R : Audit.Existence.Logic}
  (h : Audit.Modal.DistinguishesPossibility R) :
  Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Outputs.silence R)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Outputs.silence_outputs`

[Proof](../../Audit/Arbitrary/Silence.lean#L84) · [Axioms](../axiomas.txt#L1793) · Parameters 1 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Outputs.silence_outputs.{u} (R : Audit.Existence.Logic) :
  Audit.Arbitrary.Requests.Outputs (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.silence R)) False
    False
```

**Direct references** [`Arbitrary.Outputs.silent_quiet`](Arbitrary.md#auditarbitraryoutputssilent_quiet) · [`Argument.free_ground`](General.md#auditargumentfree_ground)

### `Audit.Arbitrary.Outputs.silence_iff`

[Proof](../../Audit/Arbitrary/Silence.lean#L92) · [Axioms](../axiomas.txt#L1794) · Parameters 5 · Proof parameters 2 · Transitive theorems 34

```lean
Audit.Arbitrary.Outputs.silence_iff.{u} {R : Audit.Existence.Logic} {T K : Audit.Arbitrary.Table}
  (h : Audit.Modal.System R) (ht : Audit.Arbitrary.Opposed T) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.silence R)) T K ↔
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf R) T K
```

**Direct references** [`Arbitrary.Outputs.quiet_never_covers`](Arbitrary.md#auditarbitraryoutputsquiet_never_covers) · [`Arbitrary.Outputs.silence_system`](Arbitrary.md#auditarbitraryoutputssilence_system) · [`Arbitrary.admits_sequents`](Arbitrary.md#auditarbitraryadmits_sequents) · [`Arbitrary.instance_regular`](Arbitrary.md#auditarbitraryinstance_regular) · [`Arbitrary.models_baseline`](Arbitrary.md#auditarbitrarymodels_baseline)

### `Audit.Arbitrary.Outputs.silence_spectra`

[Proof](../../Audit/Arbitrary/Silence.lean#L102) · [Axioms](../axiomas.txt#L1795) · Parameters 5 · Proof parameters 2 · Transitive theorems 36

```lean
Audit.Arbitrary.Outputs.silence_spectra.{u} {R : Audit.Existence.Logic} {W C : Audit.Arbitrary.Spectrum}
  (h : Audit.Modal.System R) (hs : Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf R) W C) :
  Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Outputs.silence R)) W C
```

**Direct references** [`Arbitrary.Outputs.silence_iff`](Arbitrary.md#auditarbitraryoutputssilence_iff) · [`Arbitrary.scenario_opposed`](Arbitrary.md#auditarbitraryscenario_opposed)

## [Audit/Arbitrary/Structural.lean](../../Audit/Arbitrary/Structural.lean)

### `Audit.Arbitrary.Structural.anchor_stable`

[Proof](../../Audit/Arbitrary/Structural.lean#L33) · [Axioms](../axiomas.txt#L1796) · Parameters 1 · Proof parameters 0 · Transitive theorems 8

```lean
Audit.Arbitrary.Structural.anchor_stable (s : Audit.Arbitrary.Scenario) :
  Audit.Modal.Stable fun {U} => Audit.Arbitrary.Structural.anchor s
```

**Direct references** [`Modal.Pool.stable`](Modal.md#auditmodalpoolstable)

### `Audit.Arbitrary.Structural.stable`

[Proof](../../Audit/Arbitrary/Structural.lean#L39) · [Axioms](../axiomas.txt#L1797) · Parameters 2 · Proof parameters 0 · Transitive theorems 11

```lean
Audit.Arbitrary.Structural.stable (W C : Audit.Arbitrary.Spectrum) :
  Audit.Modal.Stable fun {U} => Audit.Arbitrary.Structural.models W C
```

**Direct references** [`Arbitrary.Structural.anchor_stable`](Arbitrary.md#auditarbitrarystructuralanchor_stable) · [`Modal.Pool.stable`](Modal.md#auditmodalpoolstable) · [`Modal.classical_fragment`](Modal.md#auditmodalclassical_fragment) · [`Modal.eval_subst`](General.md#auditmodaleval_subst)

### `Audit.Arbitrary.Structural.system`

[Proof](../../Audit/Arbitrary/Structural.lean#L52) · [Axioms](../axiomas.txt#L1798) · Parameters 2 · Proof parameters 0 · Transitive theorems 23

```lean
Audit.Arbitrary.Structural.system (W C : Audit.Arbitrary.Spectrum) :
  Audit.Modal.System (Audit.Arbitrary.Structural.logic W C) ∧
    Audit.Modal.DistinguishesPossibility (Audit.Arbitrary.Structural.logic W C)
```

**Direct references** [`Arbitrary.Structural.stable`](Arbitrary.md#auditarbitrarystructuralstable) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Modal.Pool.test_generated`](Modal.md#auditmodalpooltest_generated) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)

### `Audit.Arbitrary.Structural.anchored`

[Proof](../../Audit/Arbitrary/Structural.lean#L67) · [Axioms](../axiomas.txt#L1799) · Parameters 2 · Proof parameters 0 · Transitive theorems 7

```lean
Audit.Arbitrary.Structural.anchored (s : Audit.Arbitrary.Scenario) (a : Audit.Modal.Value) :
  Audit.Arbitrary.Structural.anchor s (Audit.Arbitrary.Structural.witness s a)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff)

### `Audit.Arbitrary.Structural.clean`

[Proof](../../Audit/Arbitrary/Structural.lean#L81) · [Axioms](../axiomas.txt#L1800) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Structural.clean (s : Audit.Arbitrary.Scenario) :
  Audit.Modal.Bivalent (Audit.Arbitrary.Structural.witness s Audit.Modal.Value.yes)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Structural.dirty`

[Proof](../../Audit/Arbitrary/Structural.lean#L86) · [Axioms](../axiomas.txt#L1801) · Parameters 1 · Proof parameters 0 · Transitive theorems 3

```lean
Audit.Arbitrary.Structural.dirty (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Structural.Backward (Audit.Arbitrary.Structural.witness s Audit.Modal.Value.both)
```

**Direct references** [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal) · [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval)

### `Audit.Arbitrary.Structural.supports`

[Proof](../../Audit/Arbitrary/Structural.lean#L91) · [Axioms](../axiomas.txt#L1802) · Parameters 3 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Structural.supports {a : Audit.Modal.Value} (ha : a.pos) (s : Audit.Arbitrary.Scenario) :
  Audit.Arbitrary.Covers s.table (Audit.Arbitrary.signs (Audit.Arbitrary.Structural.witness s a)) ∧
    ∀ (i : Audit.Modal.World) (c : Audit.Argument.Comparison),
      Audit.Arbitrary.signs (Audit.Arbitrary.Structural.witness s a) (Audit.Arbitrary.Literal.pos i c) ↔
        s.table i c
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Structural.realize_clean`

[Proof](../../Audit/Arbitrary/Structural.lean#L101) · [Axioms](../axiomas.txt#L1803) · Parameters 5 · Proof parameters 2 · Transitive theorems 34

```lean
Audit.Arbitrary.Structural.realize_clean.{u} {s : Audit.Arbitrary.Scenario} {W C : Audit.Arbitrary.Spectrum}
  (hw : W s) (hc : C s) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) s.table
    Audit.Arbitrary.strict
```

**Direct references** [`Arbitrary.Structural.anchored`](Arbitrary.md#auditarbitrarystructuralanchored) · [`Arbitrary.Structural.clean`](Arbitrary.md#auditarbitrarystructuralclean) · [`Arbitrary.Structural.supports`](Arbitrary.md#auditarbitrarystructuralsupports) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits)

### `Audit.Arbitrary.Structural.realize_weak`

[Proof](../../Audit/Arbitrary/Structural.lean#L111) · [Axioms](../axiomas.txt#L1804) · Parameters 4 · Proof parameters 1 · Transitive theorems 41

```lean
Audit.Arbitrary.Structural.realize_weak.{u} {s : Audit.Arbitrary.Scenario} {W : Audit.Arbitrary.Spectrum}
  (C : Audit.Arbitrary.Spectrum) (hw : W s) :
  Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) s.table
    Audit.Arbitrary.permissive
```

**Direct references** [`Arbitrary.Structural.anchored`](Arbitrary.md#auditarbitrarystructuralanchored) · [`Arbitrary.Structural.dirty`](Arbitrary.md#auditarbitrarystructuraldirty) · [`Arbitrary.Structural.realize_clean`](Arbitrary.md#auditarbitrarystructuralrealize_clean) · [`Arbitrary.Structural.supports`](Arbitrary.md#auditarbitrarystructuralsupports) · [`Arbitrary.greatest_policy`](Arbitrary.md#auditarbitrarygreatest_policy) · [`Arbitrary.point_admits`](Arbitrary.md#auditarbitrarypoint_admits)

### `Audit.Arbitrary.Structural.transfer`

[Proof](../../Audit/Arbitrary/Structural.lean#L123) · [Axioms](../axiomas.txt#L1805) · Parameters 9 · Proof parameters 3 · Transitive theorems 6

```lean
Audit.Arbitrary.Structural.transfer {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  {g : Audit.Modal.Pool.Grouping} {i j : Audit.Modal.World} {c : Audit.Argument.Comparison}
  (h : Audit.Modal.Pool.generated g M) (he : g i = g j)
  (hp : Audit.Arbitrary.signs M (Audit.Arbitrary.Literal.pos i c)) :
  Audit.Arbitrary.signs M (Audit.Arbitrary.Literal.pos j c)
```

**Direct references** [`Modal.Pool.generated_iff`](Modal.md#auditmodalpoolgenerated_iff)

### `Audit.Arbitrary.Structural.common_backward`

[Proof](../../Audit/Arbitrary/Structural.lean#L130) · [Axioms](../axiomas.txt#L1806) · Parameters 3 · Proof parameters 1 · Transitive theorems 7

```lean
Audit.Arbitrary.Structural.common_backward {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  (h : Audit.Modal.Pool.generated Audit.Modal.Pool.all M) : Audit.Arbitrary.Structural.Backward M
```

**Direct references** [`Modal.Pool.same_eval`](Modal.md#auditmodalpoolsame_eval)

### `Audit.Arbitrary.Structural.upper_support`

[Proof](../../Audit/Arbitrary/Structural.lean#L136) · [Axioms](../axiomas.txt#L1807) · Parameters 5 · Proof parameters 2 · Transitive theorems 7

```lean
Audit.Arbitrary.Structural.upper_support {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  {t : Audit.Arbitrary.Scenario} (h : Audit.Arbitrary.Structural.anchor Audit.Arbitrary.Scenario.both M)
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.signs M)) :
  Audit.Arbitrary.signs M
    (Audit.Arbitrary.Literal.pos Audit.Modal.World.ordinary Audit.Argument.Comparison.space)
```

**Direct references** [`Arbitrary.Structural.transfer`](Arbitrary.md#auditarbitrarystructuraltransfer)

### `Audit.Arbitrary.Structural.lower_support`

[Proof](../../Audit/Arbitrary/Structural.lean#L140) · [Axioms](../axiomas.txt#L1808) · Parameters 6 · Proof parameters 3 · Transitive theorems 7

```lean
Audit.Arbitrary.Structural.lower_support {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  {t : Audit.Arbitrary.Scenario} (h : Audit.Arbitrary.Structural.anchor Audit.Arbitrary.Scenario.neither M)
  (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.signs M))
  (ht : t.ordinary Audit.Argument.Comparison.np) :
  Audit.Arbitrary.signs M (Audit.Arbitrary.Literal.pos Audit.Modal.World.B Audit.Argument.Comparison.np)
```

**Direct references** [`Arbitrary.Structural.transfer`](Arbitrary.md#auditarbitrarystructuraltransfer)

### `Audit.Arbitrary.Structural.locate`

[Proof](../../Audit/Arbitrary/Structural.lean#L146) · [Axioms](../axiomas.txt#L1809) · Parameters 7 · Proof parameters 3 · Transitive theorems 9

```lean
Audit.Arbitrary.Structural.locate {V : Type} {M : Audit.Modal.Model V Audit.Argument.Comparison}
  {s t : Audit.Arbitrary.Scenario} (ha : Audit.Arbitrary.Structural.anchor s M)
  (hb : Audit.Modal.Bivalent M) (hg : Audit.Arbitrary.Covers t.table (Audit.Arbitrary.signs M)) :
  s = t ∨ s = Audit.Arbitrary.Scenario.npOnly
```

**Direct references** [`Arbitrary.Structural.lower_support`](Arbitrary.md#auditarbitrarystructurallower_support) · [`Arbitrary.Structural.upper_support`](Arbitrary.md#auditarbitrarystructuralupper_support)

### `Audit.Arbitrary.Structural.certified_only`

[Proof](../../Audit/Arbitrary/Structural.lean#L165) · [Axioms](../axiomas.txt#L1810) · Parameters 5 · Proof parameters 2 · Transitive theorems 35

```lean
Audit.Arbitrary.Structural.certified_only.{u} {t : Audit.Arbitrary.Scenario}
  {W C : Audit.Arbitrary.Spectrum} (hc : Audit.Arbitrary.Endpoints C)
  (h :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) t.table
      Audit.Arbitrary.strict) :
  C t
```

**Direct references** [`Arbitrary.Structural.common_backward`](Arbitrary.md#auditarbitrarystructuralcommon_backward) · [`Arbitrary.Structural.locate`](Arbitrary.md#auditarbitrarystructurallocate) · [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.Structural.lower_test`

[Proof](../../Audit/Arbitrary/Structural.lean#L181) · [Axioms](../axiomas.txt#L1811) · Parameters 5 · Proof parameters 2 · Transitive theorems 33

```lean
Audit.Arbitrary.Structural.lower_test.{u} {t : Audit.Arbitrary.Scenario} {W C : Audit.Arbitrary.Spectrum}
  (h :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) t.table
      Audit.Arbitrary.permissive)
  (ht : ¬t.ordinary Audit.Argument.Comparison.space) :
  W Audit.Arbitrary.Scenario.npOnly ∨
    W Audit.Arbitrary.Scenario.neither ∧
      (C Audit.Arbitrary.Scenario.neither → t = Audit.Arbitrary.Scenario.neither)
```

**Direct references** [`Arbitrary.Structural.locate`](Arbitrary.md#auditarbitrarystructurallocate) · [`Arbitrary.Structural.transfer`](Arbitrary.md#auditarbitrarystructuraltransfer) · [`Arbitrary.Structural.upper_support`](Arbitrary.md#auditarbitrarystructuralupper_support) · [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.Structural.upper_test`

[Proof](../../Audit/Arbitrary/Structural.lean#L198) · [Axioms](../axiomas.txt#L1812) · Parameters 5 · Proof parameters 2 · Transitive theorems 33

```lean
Audit.Arbitrary.Structural.upper_test.{u} {t : Audit.Arbitrary.Scenario} {W C : Audit.Arbitrary.Spectrum}
  (h :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) t.table
      Audit.Arbitrary.permissive)
  (ht : t.ordinary Audit.Argument.Comparison.np) :
  W Audit.Arbitrary.Scenario.npOnly ∨
    W Audit.Arbitrary.Scenario.both ∧ (C Audit.Arbitrary.Scenario.both → t = Audit.Arbitrary.Scenario.both)
```

**Direct references** [`Arbitrary.Structural.locate`](Arbitrary.md#auditarbitrarystructurallocate) · [`Arbitrary.Structural.lower_support`](Arbitrary.md#auditarbitrarystructurallower_support) · [`Arbitrary.Structural.transfer`](Arbitrary.md#auditarbitrarystructuraltransfer) · [`Arbitrary.separation_iff`](Arbitrary.md#auditarbitraryseparation_iff)

### `Audit.Arbitrary.Structural.weak_only`

[Proof](../../Audit/Arbitrary/Structural.lean#L213) · [Axioms](../axiomas.txt#L1813) · Parameters 5 · Proof parameters 2 · Transitive theorems 35

```lean
Audit.Arbitrary.Structural.weak_only.{u} {t : Audit.Arbitrary.Scenario} {W C : Audit.Arbitrary.Spectrum}
  (hc : Audit.Arbitrary.StructuralConditions W C)
  (h :
    Audit.Arbitrary.Admits (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) t.table
      Audit.Arbitrary.permissive) :
  W t
```

**Direct references** [`Arbitrary.Structural.lower_test`](Arbitrary.md#auditarbitrarystructurallower_test) · [`Arbitrary.Structural.upper_test`](Arbitrary.md#auditarbitrarystructuralupper_test)

### `Audit.Arbitrary.Structural.spectra`

[Proof](../../Audit/Arbitrary/Structural.lean#L228) · [Axioms](../axiomas.txt#L1814) · Parameters 3 · Proof parameters 1 · Transitive theorems 52

```lean
Audit.Arbitrary.Structural.spectra.{u} {W C : Audit.Arbitrary.Spectrum}
  (h : Audit.Arbitrary.StructuralConditions W C) :
  Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf (Audit.Arbitrary.Structural.logic W C)) W C
```

**Direct references** [`Arbitrary.Structural.certified_only`](Arbitrary.md#auditarbitrarystructuralcertified_only) · [`Arbitrary.Structural.realize_clean`](Arbitrary.md#auditarbitrarystructuralrealize_clean) · [`Arbitrary.Structural.realize_weak`](Arbitrary.md#auditarbitrarystructuralrealize_weak) · [`Arbitrary.Structural.weak_only`](Arbitrary.md#auditarbitrarystructuralweak_only)

### `Audit.Arbitrary.structural_iff`

[Proof](../../Audit/Arbitrary/Structural.lean#L242) · [Axioms](../axiomas.txt#L1815) · Parameters 2 · Proof parameters 0 · Transitive theorems 92

```lean
Audit.Arbitrary.structural_iff.{u} (W C : Audit.Arbitrary.Spectrum) :
  (∃ R,
      Audit.Modal.System R ∧
        Audit.Modal.DistinguishesPossibility R ∧
          Audit.Arbitrary.HasSpectra (Audit.Arbitrary.instanceOf R) W C) ↔
    Audit.Arbitrary.StructuralConditions W C
```

**Direct references** [`Arbitrary.HasSpectra.structural`](Arbitrary.md#auditarbitraryhasspectrastructural) · [`Arbitrary.Structural.spectra`](Arbitrary.md#auditarbitrarystructuralspectra) · [`Arbitrary.Structural.system`](Arbitrary.md#auditarbitrarystructuralsystem)

## [Audit/Arbitrary/Transport.lean](../../Audit/Arbitrary/Transport.lean)

### `Audit.Arbitrary.Transport.row_iff`

[Proof](../../Audit/Arbitrary/Transport.lean#L37) · [Axioms](../axiomas.txt#L1816) · Parameters 3 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.row_iff {r : Audit.Arbitrary.Transport.Arrows} {P N : Audit.Arbitrary.Table} :
  Audit.Arbitrary.Transport.Flows r (Audit.Arbitrary.row P N) ↔
    Audit.Arbitrary.Transport.Up r P ∧ Audit.Arbitrary.Transport.Up r N
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.test_iff`

[Proof](../../Audit/Arbitrary/Transport.lean#L41) · [Axioms](../axiomas.txt#L1817) · Parameters 7 · Proof parameters 2 · Transitive theorems 2

```lean
Audit.Arbitrary.Transport.test_iff.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {r : Audit.Arbitrary.Transport.Arrows} {T K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Transport.Exact S r) (ht : Audit.Arbitrary.Transport.Trans r) :
  Audit.Arbitrary.Admits S T K ↔ Audit.Arbitrary.Transport.Test r T K
```

**Direct references** [`Arbitrary.Transport.row_iff`](Arbitrary.md#auditarbitrarytransportrow_iff) · [`Arbitrary.admits_rows`](Arbitrary.md#auditarbitraryadmits_rows)

### `Audit.Arbitrary.Transport.fill_flows`

[Proof](../../Audit/Arbitrary/Transport.lean#L69) · [Axioms](../axiomas.txt#L1818) · Parameters 4 · Proof parameters 1 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.fill_flows {r : Audit.Arbitrary.Transport.Arrows} {X : Audit.Arbitrary.Row}
  (h : Audit.Arbitrary.Transport.Flows r X) (b : Bool) :
  Audit.Arbitrary.Transport.Flows r (Audit.Arbitrary.signs (Audit.Arbitrary.Transport.fill X b))
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.exact_of_models`

[Proof](../../Audit/Arbitrary/Transport.lean#L76) · [Axioms](../axiomas.txt#L1819) · Parameters 3 · Proof parameters 1 · Transitive theorems 4

```lean
Audit.Arbitrary.Transport.exact_of_models.{u} {r : Audit.Arbitrary.Transport.Arrows}
  {D : Audit.Modal.Family Audit.Argument.Comparison}
  (h : Audit.Arbitrary.Transport.Captures (fun {U} => D) r) :
  Audit.Arbitrary.Transport.Exact (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => D)) r
```

**Direct references** [`Arbitrary.closed_intersection`](Arbitrary.md#auditarbitraryclosed_intersection) · [`Arbitrary.closed_point`](Arbitrary.md#auditarbitraryclosed_point) · [`Arbitrary.form_down`](Arbitrary.md#auditarbitraryform_down) · [`Arbitrary.signs_iff`](Arbitrary.md#auditarbitrarysigns_iff)

### `Audit.Arbitrary.Transport.reach_trans`

[Proof](../../Audit/Arbitrary/Transport.lean#L111) · [Axioms](../axiomas.txt#L1820) · Parameters 1 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.reach_trans (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Arbitrary.Transport.Trans (Audit.Arbitrary.Transport.Reach r)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.flows_paths`

[Proof](../../Audit/Arbitrary/Transport.lean#L117) · [Axioms](../axiomas.txt#L1821) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.flows_paths {r : Audit.Arbitrary.Transport.Arrows} {X : Audit.Arbitrary.Row} :
  Audit.Arbitrary.Transport.Flows (Audit.Arbitrary.Transport.Reach r) X ↔
    Audit.Arbitrary.Transport.Flows r X
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.Exact.paths`

[Proof](../../Audit/Arbitrary/Transport.lean#L125) · [Axioms](../axiomas.txt#L1822) · Parameters 4 · Proof parameters 1 · Transitive theorems 1

```lean
Audit.Arbitrary.Transport.Exact.paths.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {r : Audit.Arbitrary.Transport.Arrows} (h : Audit.Arbitrary.Transport.Exact S r) :
  Audit.Arbitrary.Transport.Exact S (Audit.Arbitrary.Transport.Reach r)
```

**Direct references** [`Arbitrary.Transport.flows_paths`](Arbitrary.md#auditarbitrarytransportflows_paths)

### `Audit.Arbitrary.Transport.path_test`

[Proof](../../Audit/Arbitrary/Transport.lean#L128) · [Axioms](../axiomas.txt#L1823) · Parameters 6 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Transport.path_test.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {r : Audit.Arbitrary.Transport.Arrows} {T K : Audit.Arbitrary.Table}
  (h : Audit.Arbitrary.Transport.Exact S r) :
  Audit.Arbitrary.Admits S T K ↔ Audit.Arbitrary.Transport.Test (Audit.Arbitrary.Transport.Reach r) T K
```

**Direct references** [`Arbitrary.Transport.Exact.paths`](Arbitrary.md#auditarbitrarytransportexactpaths) · [`Arbitrary.Transport.reach_trans`](Arbitrary.md#auditarbitrarytransportreach_trans) · [`Arbitrary.Transport.test_iff`](Arbitrary.md#auditarbitrarytransporttest_iff)

### `Audit.Arbitrary.Transport.propagate_flows`

[Proof](../../Audit/Arbitrary/Transport.lean#L135) · [Axioms](../axiomas.txt#L1824) · Parameters 2 · Proof parameters 0 · Transitive theorems 0

```lean
Audit.Arbitrary.Transport.propagate_flows (r : Audit.Arbitrary.Transport.Arrows) (X : Audit.Arbitrary.Row) :
  Audit.Arbitrary.Transport.Flows r (Audit.Arbitrary.Transport.propagate r X)
```

No direct references to other indexed theorems.

### `Audit.Arbitrary.Transport.visible_path`

[Proof](../../Audit/Arbitrary/Transport.lean#L140) · [Axioms](../axiomas.txt#L1825) · Parameters 6 · Proof parameters 1 · Transitive theorems 6

```lean
Audit.Arbitrary.Transport.visible_path.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {r : Audit.Arbitrary.Transport.Arrows} (h : Audit.Arbitrary.Transport.Exact S r) (X : Audit.Arbitrary.Row)
  (a : Audit.Arbitrary.Literal) : Audit.Arbitrary.visible S X a ↔ Audit.Arbitrary.Transport.propagate r X a
```

**Direct references** [`Arbitrary.Transport.Exact.paths`](Arbitrary.md#auditarbitrarytransportexactpaths) · [`Arbitrary.Transport.propagate_flows`](Arbitrary.md#auditarbitrarytransportpropagate_flows) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.Transport.literal_path`

[Proof](../../Audit/Arbitrary/Transport.lean#L157) · [Axioms](../axiomas.txt#L1826) · Parameters 7 · Proof parameters 2 · Transitive theorems 8

```lean
Audit.Arbitrary.Transport.literal_path.{u} {L : Type u} {S : Audit.Arbitrary.Language L}
  {r : Audit.Arbitrary.Transport.Arrows} (hs : Audit.Arbitrary.Regular S)
  (h : Audit.Arbitrary.Transport.Exact S r) (Γ : List Audit.Arbitrary.Literal)
  (a : Audit.Arbitrary.Literal) :
  S.derives (List.map (Audit.Arbitrary.form S) Γ) (Audit.Arbitrary.form S a) ↔
    Audit.Arbitrary.Transport.propagate r (fun x => x ∈ Γ) a
```

**Direct references** [`Arbitrary.Transport.visible_path`](Arbitrary.md#auditarbitrarytransportvisible_path) · [`Arbitrary.literal_iff`](Arbitrary.md#auditarbitraryliteral_iff) · [`Arbitrary.visible_iff`](Arbitrary.md#auditarbitraryvisible_iff)

### `Audit.Arbitrary.Transport.generated`

[Proof](../../Audit/Arbitrary/Transport.lean#L166) · [Axioms](../axiomas.txt#L1827) · Parameters 1 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Transport.generated (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Arbitrary.Transport.Captures (fun {U} => Audit.Arbitrary.Transport.models r) r
```

**Direct references** [`Arbitrary.Transport.fill_flows`](Arbitrary.md#auditarbitrarytransportfill_flows) · [`Argument.triangle_universal`](General.md#auditargumenttriangle_universal)

### `Audit.Arbitrary.Transport.stable`

[Proof](../../Audit/Arbitrary/Transport.lean#L169) · [Axioms](../axiomas.txt#L1828) · Parameters 1 · Proof parameters 0 · Transitive theorems 2

```lean
Audit.Arbitrary.Transport.stable (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Modal.Stable fun {U} => Audit.Arbitrary.Transport.models r
```

**Direct references** [`Modal.Reports.below_eval`](Modal.md#auditmodalreportsbelow_eval)

### `Audit.Arbitrary.Transport.realize`

[Proof](../../Audit/Arbitrary/Transport.lean#L175) · [Axioms](../axiomas.txt#L1829) · Parameters 1 · Proof parameters 0 · Transitive theorems 22

```lean
Audit.Arbitrary.Transport.realize.{u} (r : Audit.Arbitrary.Transport.Arrows) :
  Audit.Modal.System (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Transport.models r) ∧
    Audit.Modal.DistinguishesPossibility
        (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Transport.models r) ∧
      Audit.Arbitrary.Transport.Exact
        (Audit.Arbitrary.instanceOf (Audit.Modal.Consequence fun {U} => Audit.Arbitrary.Transport.models r))
        r
```

**Direct references** [`Arbitrary.Transport.exact_of_models`](Arbitrary.md#auditarbitrarytransportexact_of_models) · [`Arbitrary.Transport.generated`](Arbitrary.md#auditarbitrarytransportgenerated) · [`Arbitrary.Transport.stable`](Arbitrary.md#auditarbitrarytransportstable) · [`Arbitrary.modal_of_test`](Arbitrary.md#auditarbitrarymodal_of_test) · [`Modal.Pool.four_distinct`](Modal.md#auditmodalpoolfour_distinct) · [`Modal.Pool.four_universal`](Modal.md#auditmodalpoolfour_universal) · [`Modal.semantic_system`](Modal.md#auditmodalsemantic_system)
