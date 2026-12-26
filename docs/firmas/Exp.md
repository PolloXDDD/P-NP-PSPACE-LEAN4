# Firmas de Exp

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Exp/Bounds.lean](../../Audit/Exp/Bounds.lean)

### `Audit.Exponential.SingleExp.polynomial`

[Prueba](../../Audit/Exp/Bounds.lean#L20) · [Axiomas](../axiomas.txt#L317) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Exponential.SingleExp.polynomial (b : Audit.Compiler.Bound) : Audit.Exponential.SingleExp b.val
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Exponential.SingleExp.power`

[Prueba](../../Audit/Exp/Bounds.lean#L23) · [Axiomas](../axiomas.txt#L318) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Exponential.SingleExp.power (b : Audit.Compiler.Bound) :
  Audit.Exponential.SingleExp fun n => 2 ^ b.val n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Exponential.SingleExp.enlarge`

[Prueba](../../Audit/Exp/Bounds.lean#L26) · [Axiomas](../axiomas.txt#L319) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Exponential.SingleExp.enlarge {f g : Nat → Nat} (h : Audit.Exponential.SingleExp g)
  (k : ∀ (n : Nat), f n ≤ g n) : Audit.Exponential.SingleExp f
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Exponential.SingleExp.mul`

[Prueba](../../Audit/Exp/Bounds.lean#L30) · [Axiomas](../axiomas.txt#L320) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Exponential.SingleExp.mul {f g : Nat → Nat} (h : Audit.Exponential.SingleExp f)
  (k : Audit.Exponential.SingleExp g) : Audit.Exponential.SingleExp fun n => f n * g n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Exponential.SingleExp.add`

[Prueba](../../Audit/Exp/Bounds.lean#L38) · [Axiomas](../axiomas.txt#L321) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Exponential.SingleExp.add {f g : Nat → Nat} (h : Audit.Exponential.SingleExp f)
  (k : Audit.Exponential.SingleExp g) : Audit.Exponential.SingleExp fun n => f n + g n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Exponential.SingleExp.after`

[Prueba](../../Audit/Exp/Bounds.lean#L51) · [Axiomas](../axiomas.txt#L322) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Exponential.SingleExp.after {f : Nat → Nat} (h : Audit.Exponential.SingleExp f)
  (b : Audit.Compiler.Bound) : Audit.Exponential.SingleExp fun n => b.val (f n)
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Exponential.SingleExp.add`](Exp.md#auditexponentialsingleexpadd) · [`Exponential.SingleExp.polynomial`](Exp.md#auditexponentialsingleexppolynomial)

### `Audit.Exponential.SingleExp.clock`

[Prueba](../../Audit/Exp/Bounds.lean#L61) · [Axiomas](../axiomas.txt#L323) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Exponential.SingleExp.clock {f : Nat → Nat} (h : Audit.Exponential.SingleExp f) :
  ∃ p, ∀ (n : Nat), f n ≤ 2 ^ p.eval n
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly)

### `Audit.Exponential.space_to_exp`

[Prueba](../../Audit/Exp/Bounds.lean#L70) · [Axiomas](../axiomas.txt#L324) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 24

```lean
Audit.Exponential.space_to_exp (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PSPACEWith O) (Audit.Exponential.EXPWith O)
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Hardness.later_halts`](Hardness.md#audithardnesslater_halts) · [`Hardness.space_clock`](Hardness.md#audithardnessspace_clock) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt)

## [Audit/Exp/Complete.lean](../../Audit/Exp/Complete.lean)

### `Audit.Exponential.zero_prefix`

[Prueba](../../Audit/Exp/Complete.lean#L12) · [Axiomas](../axiomas.txt#L325) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Exponential.zero_prefix (n : Nat) :
  Audit.Compiler.pathPrefix Audit.Machine.zeros n = List.replicate n Bool.false
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Exponential.instance_length`

[Prueba](../../Audit/Exp/Complete.lean#L20) · [Axiomas](../axiomas.txt#L326) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Exponential.instance_length (M : Audit.Machine.Program) (x : Audit.Machine.Word) (n : Nat) :
  n ≤ List.length (Audit.Exponential.instanceCode M x n)
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length)

### `Audit.Exponential.can_instance`

[Prueba](../../Audit/Exp/Complete.lean#L25) · [Axiomas](../axiomas.txt#L327) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 99

```lean
Audit.Exponential.can_instance (M : Audit.Machine.Program) (p : Audit.Machine.Poly) :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun x =>
    Audit.Exponential.instanceCode M x (p.eval (List.length x))
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length)

### `Audit.Exponential.can_rebuild`

[Prueba](../../Audit/Exp/Complete.lean#L34) · [Axiomas](../axiomas.txt#L328) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 105

```lean
Audit.Exponential.can_rebuild :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Exponential.rebuild
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.can_first`](Universal.md#audituniversalcan_first) · [`Universal.can_rest`](Universal.md#audituniversalcan_rest)

### `Audit.Exponential.rebuild_spec`

[Prueba](../../Audit/Exp/Complete.lean#L38) · [Axiomas](../axiomas.txt#L329) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Exponential.rebuild_spec (M : Audit.Machine.Program) (x : Audit.Machine.Word) (n t : Nat) :
  Audit.Exponential.rebuild (Audit.Exponential.instanceCode M x n, t) =
    Audit.Universal.input M x Audit.Machine.zeros t
```

**Citas directas** [`Exponential.zero_prefix`](Exp.md#auditexponentialzero_prefix) · [`Universal.first_pack`](Universal.md#audituniversalfirst_pack) · [`Universal.rest_pack`](Universal.md#audituniversalrest_pack)

### `Audit.Exponential.can_bounded`

[Prueba](../../Audit/Exp/Complete.lean#L46) · [Axiomas](../axiomas.txt#L330) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 142

```lean
Audit.Exponential.can_bounded (D : Audit.Machine.Program) (q : Audit.Machine.Poly) :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty (Audit.Exponential.bounded D q)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Exponential.can_rebuild`](Exp.md#auditexponentialcan_rebuild) · [`Universal.can_resultBit`](Universal.md#audituniversalcan_resultbit)

### `Audit.Exponential.E_in_EXP`

[Prueba](../../Audit/Exp/Complete.lean#L53) · [Axiomas](../axiomas.txt#L331) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 164

```lean
Audit.Exponential.E_in_EXP (D : Audit.Machine.Program) (q : Audit.Machine.Poly) :
  Audit.Exponential.EXP (Audit.Machine.language (Audit.Exponential.E D q))
```

**Citas directas** [`Exponential.can_bounded`](Exp.md#auditexponentialcan_bounded) · [`Exponential.padding_iff`](Exp.md#auditexponentialpadding_iff)

### `Audit.Exponential.E_correct`

[Prueba](../../Audit/Exp/Complete.lean#L59) · [Axiomas](../axiomas.txt#L332) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Exponential.E_correct {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  (h : Audit.Universal.Simulates D q Audit.Machine.empty Audit.Machine.empty) (M : Audit.Machine.Program)
  (x : Audit.Machine.Word) (n : Nat) :
  Audit.Exponential.E D q (Audit.Exponential.instanceCode M x n) =
    (Audit.Machine.det M Audit.Machine.empty x
            (2 ^ (List.length (Audit.Exponential.instanceCode M x n) + 1))).out.getD
      Bool.false
```

**Citas directas** [`Exponential.rebuild_spec`](Exp.md#auditexponentialrebuild_spec) · [`Universal.result_config`](Universal.md#audituniversalresult_config)

### `Audit.Exponential.E_hard`

[Prueba](../../Audit/Exp/Complete.lean#L70) · [Axiomas](../axiomas.txt#L333) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 119

```lean
Audit.Exponential.E_hard {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  (h : Audit.Universal.Simulates D q Audit.Machine.empty Audit.Machine.empty) :
  Audit.Machine.HardFor Audit.Exponential.EXP (Audit.Machine.language (Audit.Exponential.E D q))
```

**Citas directas** [`Compiler.Can.reduces`](Compiler.md#auditcompilercanreduces) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Exponential.E_correct`](Exp.md#auditexponentiale_correct) · [`Exponential.can_instance`](Exp.md#auditexponentialcan_instance) · [`Exponential.instance_length`](Exp.md#auditexponentialinstance_length) · [`Hardness.later_halts`](Hardness.md#audithardnesslater_halts) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt)

### `Audit.Exponential.exp_complete_exists`

[Prueba](../../Audit/Exp/Complete.lean#L82) · [Axiomas](../axiomas.txt#L334) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 273

```lean
Audit.Exponential.exp_complete_exists :
  ∃ O,
    Audit.Machine.CompleteFor Audit.Exponential.EXP (Audit.Machine.language O) ∧
      Audit.Machine.PWith O = Audit.Machine.NPWith O ∧
        Audit.Machine.NPWith O = Audit.Machine.PSPACEWith O ∧
          Audit.Machine.PSPACEWith O = Audit.Exponential.EXP
```

**Citas directas** [`Exponential.E_hard`](Exp.md#auditexponentiale_hard) · [`Exponential.E_in_EXP`](Exp.md#auditexponentiale_in_exp) · [`Exponential.exp_complete_collapse`](Exp.md#auditexponentialexp_complete_collapse) · [`Universal.universal_simulator`](Universal.md#audituniversaluniversal_simulator)

### `Audit.Exponential.exp_lower_TQBF_iff`

[Prueba](../../Audit/Exp/Complete.lean#L89) · [Axiomas](../axiomas.txt#L335) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 363

```lean
Audit.Exponential.exp_lower_TQBF_iff :
  Audit.Machine.Included Audit.Exponential.EXP (Audit.Machine.PWith Audit.QBF.A) ↔
    Audit.Machine.PSPACE = Audit.Exponential.EXP
```

**Citas directas** [`Exponential.space_to_exp`](Exp.md#auditexponentialspace_to_exp) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Results.A_chain`](General.md#auditresultsa_chain) · [`Results.A_collapse`](General.md#auditresultsa_collapse)

## [Audit/Exp/Hierarchy.lean](../../Audit/Exp/Hierarchy.lean)

### `Audit.Exponential.can_selfInput`

[Prueba](../../Audit/Exp/Hierarchy.lean#L13) · [Axiomas](../axiomas.txt#L336) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 104

```lean
Audit.Exponential.can_selfInput :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Exponential.selfInput
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.can_first`](Universal.md#audituniversalcan_first)

### `Audit.Exponential.self_spec`

[Prueba](../../Audit/Exp/Hierarchy.lean#L17) · [Axiomas](../axiomas.txt#L337) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Exponential.self_spec {M : Audit.Machine.Program} {x : Audit.Machine.Word}
  (h : Audit.Universal.firstField x = Audit.Universal.code M) (t : Nat) :
  Audit.Exponential.selfInput (x, t) = Audit.Universal.input M x Audit.Machine.zeros t
```

**Citas directas** [`Exponential.zero_prefix`](Exp.md#auditexponentialzero_prefix)

### `Audit.Exponential.uniform_invert`

[Prueba](../../Audit/Exp/Hierarchy.lean#L26) · [Axiomas](../axiomas.txt#L338) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 178

```lean
Audit.Exponential.uniform_invert (D : Audit.Machine.Program) (q : Audit.Machine.Poly) :
  Audit.Universal.Uniform (Audit.Exponential.invert D q)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Exponential.can_selfInput`](Exp.md#auditexponentialcan_selfinput) · [`Universal.Uniform.map`](Universal.md#audituniversaluniformmap) · [`Universal.Uniform.pre`](Universal.md#audituniversaluniformpre) · [`Universal.can_resultBit`](Universal.md#audituniversalcan_resultbit) · [`Universal.uniform_snapshot`](Universal.md#audituniversaluniform_snapshot)

### `Audit.Exponential.self_word`

[Prueba](../../Audit/Exp/Hierarchy.lean#L42) · [Axiomas](../axiomas.txt#L339) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Exponential.self_word (M : Audit.Machine.Program) (p : Audit.Machine.Poly) :
  ∃ x,
    Audit.Universal.firstField x = Audit.Universal.code M ∧ p.eval (List.length x) ≤ 2 ^ (List.length x + 1)
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Separation.fresh_length`](Separation.md#auditseparationfresh_length) · [`Universal.first_pack`](Universal.md#audituniversalfirst_pack)

### `Audit.Exponential.diagonal_outside`

[Prueba](../../Audit/Exp/Hierarchy.lean#L56) · [Axiomas](../axiomas.txt#L340) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 18

```lean
Audit.Exponential.diagonal_outside {D : Audit.Machine.Program} {q : Audit.Machine.Poly}
  {O : Audit.Machine.Oracle} (h : Audit.Universal.Simulates D q O O) :
  ¬Audit.Machine.PWith O (Audit.Exponential.diagonalLanguage D q O)
```

**Citas directas** [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Exponential.self_spec`](Exp.md#auditexponentialself_spec) · [`Exponential.self_word`](Exp.md#auditexponentialself_word) · [`Hardness.later_halts`](Hardness.md#audithardnesslater_halts) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt) · [`Universal.result_config`](Universal.md#audituniversalresult_config)

### `Audit.Exponential.uniform_time_hierarchy`

[Prueba](../../Audit/Exp/Hierarchy.lean#L70) · [Axiomas](../axiomas.txt#L341) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 212

```lean
Audit.Exponential.uniform_time_hierarchy :
  ∃ M p L, ∀ (O : Audit.Machine.Oracle), Audit.Exponential.ETime O (L O) M p ∧ ¬Audit.Machine.PWith O (L O)
```

**Citas directas** [`Exponential.diagonal_outside`](Exp.md#auditexponentialdiagonal_outside) · [`Exponential.uniform_invert`](Exp.md#auditexponentialuniform_invert) · [`Exponential.uniform_padding`](Exp.md#auditexponentialuniform_padding) · [`Universal.universal_simulator`](Universal.md#audituniversaluniversal_simulator)

### `Audit.Exponential.time_hierarchy`

[Prueba](../../Audit/Exp/Hierarchy.lean#L76) · [Axiomas](../axiomas.txt#L342) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 227

```lean
Audit.Exponential.time_hierarchy (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Exponential.EXPWith O) ∧
    Audit.Machine.PWith O ≠ Audit.Exponential.EXPWith O
```

**Citas directas** [`Exponential.space_to_exp`](Exp.md#auditexponentialspace_to_exp) · [`Exponential.uniform_time_hierarchy`](Exp.md#auditexponentialuniform_time_hierarchy) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.included_trans`](General.md#auditmachineincluded_trans)

## [Audit/Exp/Padding.lean](../../Audit/Exp/Padding.lean)

### `Audit.Exponential.double_trace`

[Prueba](../../Audit/Exp/Padding.lean#L23) · [Axiomas](../axiomas.txt#L343) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Exponential.double_trace (x : Audit.Machine.Word) (i j : Nat) :
  Audit.Compiler.Trace Audit.Exponential.more Audit.Exponential.double
    (2 * List.length x + 2 * (i + j) + 2 + 2 ^ (i + j)) (x, j, 2 ^ i) (x, 0, 2 ^ (i + j)) j
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Exponential.padding_trace`

[Prueba](../../Audit/Exp/Padding.lean#L39) · [Axiomas](../axiomas.txt#L344) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Exponential.padding_trace (p : Audit.Machine.Poly) (x : Audit.Machine.Word) :
  Audit.Compiler.Trace Audit.Exponential.more Audit.Exponential.double
    (Audit.Exponential.storage p (List.length x)) (Audit.Exponential.beginPad p x)
    (Audit.Exponential.endPad p x) (p.eval (List.length x))
```

**Citas directas** [`Exponential.double_trace`](Exp.md#auditexponentialdouble_trace)

### `Audit.Exponential.storage_exp`

[Prueba](../../Audit/Exp/Padding.lean#L45) · [Axiomas](../axiomas.txt#L345) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Exponential.storage_exp (p : Audit.Machine.Poly) :
  Audit.Exponential.SingleExp (Audit.Exponential.storage p)
```

**Citas directas** [`Exponential.SingleExp.add`](Exp.md#auditexponentialsingleexpadd) · [`Exponential.SingleExp.polynomial`](Exp.md#auditexponentialsingleexppolynomial) · [`Exponential.SingleExp.power`](Exp.md#auditexponentialsingleexppower)

### `Audit.Exponential.padding_machine`

[Prueba](../../Audit/Exp/Padding.lean#L48) · [Axiomas](../axiomas.txt#L346) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 116

```lean
Audit.Exponential.padding_machine (p : Audit.Machine.Poly) :
  ∃ c cost,
    Audit.Exponential.SingleExp cost ∧
      ∀ (O : Audit.Machine.Oracle) (x : Audit.Machine.Word),
        Audit.Compiler.Works Audit.Compiler.Resource.time O c x (Audit.Exponential.endPad p x)
          (cost (List.length x))
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.pred`](Compiler.md#auditcompilercanpred) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.loop_exec`](Compiler.md#auditcompilerloop_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Exponential.SingleExp.add`](Exp.md#auditexponentialsingleexpadd) · [`Exponential.SingleExp.after`](Exp.md#auditexponentialsingleexpafter) · [`Exponential.SingleExp.mul`](Exp.md#auditexponentialsingleexpmul) · [`Exponential.SingleExp.polynomial`](Exp.md#auditexponentialsingleexppolynomial) · [`Exponential.padding_trace`](Exp.md#auditexponentialpadding_trace) · [`Exponential.storage_exp`](Exp.md#auditexponentialstorage_exp) · [`Universal.lift`](Universal.md#audituniversallift)

### `Audit.Exponential.uniform_padding`

[Prueba](../../Audit/Exp/Padding.lean#L72) · [Axiomas](../axiomas.txt#L347) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 124

```lean
Audit.Exponential.uniform_padding (p : Audit.Machine.Poly)
  {f : Audit.Machine.Oracle → Audit.Machine.Word × Nat → Bool} (hf : Audit.Universal.Uniform f) :
  ∃ M q, ∀ (O : Audit.Machine.Oracle), Audit.Exponential.ETime O (Audit.Exponential.padded p (f O)) M q
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Works.seq`](Compiler.md#auditcompilerworksseq) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.decision_moves`](Compiler.md#auditcompilerdecision_moves) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Exponential.SingleExp.add`](Exp.md#auditexponentialsingleexpadd) · [`Exponential.SingleExp.after`](Exp.md#auditexponentialsingleexpafter) · [`Exponential.SingleExp.clock`](Exp.md#auditexponentialsingleexpclock) · [`Exponential.SingleExp.polynomial`](Exp.md#auditexponentialsingleexppolynomial) · [`Exponential.padding_machine`](Exp.md#auditexponentialpadding_machine) · [`Exponential.storage_exp`](Exp.md#auditexponentialstorage_exp) · [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Universal.Uniform.pre`](Universal.md#audituniversaluniformpre)

### `Audit.Exponential.padding_exp`

[Prueba](../../Audit/Exp/Padding.lean#L92) · [Axiomas](../axiomas.txt#L348) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 125

```lean
Audit.Exponential.padding_exp (p : Audit.Machine.Poly) {f : Audit.Machine.Word × Nat → Bool}
  (hf : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty f) :
  Audit.Exponential.EXP (Audit.Exponential.padded p f)
```

**Citas directas** [`Exponential.uniform_padding`](Exp.md#auditexponentialuniform_padding) · [`Universal.lift`](Universal.md#audituniversallift)

### `Audit.Exponential.padding_iff`

[Prueba](../../Audit/Exp/Padding.lean#L97) · [Axiomas](../axiomas.txt#L349) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 150

```lean
Audit.Exponential.padding_iff (L : Audit.Machine.Language) :
  Audit.Exponential.EXP L ↔
    ∃ p f,
      Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty f ∧
        L = Audit.Exponential.padded p f
```

**Citas directas** [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Exponential.padding_exp`](Exp.md#auditexponentialpadding_exp)

## [Audit/Exp/Substitution.lean](../../Audit/Exp/Substitution.lean)

### `Audit.Exponential.approx_agrees`

[Prueba](../../Audit/Exp/Substitution.lean#L16) · [Axiomas](../axiomas.txt#L350) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 5

```lean
Audit.Exponential.approx_agrees {D : Audit.Machine.Program} {O : Audit.Machine.Oracle}
  {p : Audit.Machine.Poly} {n t : Nat}
  (h : Audit.Exponential.ETime Audit.Machine.empty (Audit.Machine.language O) D p) (ht : 2 ^ p.eval n ≤ t) :
  Audit.Transfer.Agree O (Audit.Exponential.approx D t) (n + 1)
```

**Citas directas** [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Machine.Poly.mono`](Compiler.md#auditmachinepolymono) · [`Machine.run_stable`](General.md#auditmachinerun_stable)

### `Audit.Exponential.can_advance`

[Prueba](../../Audit/Exp/Substitution.lean#L31) · [Axiomas](../axiomas.txt#L351) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 146

```lean
Audit.Exponential.can_advance (M D : Audit.Machine.Program) :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun z =>
    Audit.Machine.step M (Audit.Exponential.approx D z.fst.snd) Bool.false z.snd.snd
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.pc`](Compiler.md#auditcompilercanpc) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.can_lookup`](Universal.md#audituniversalcan_lookup) · [`Universal.can_needs`](Universal.md#audituniversalcan_needs) · [`Universal.can_update`](Universal.md#audituniversalcan_update) · [`Universal.dispatch_step`](Universal.md#audituniversaldispatch_step)

### `Audit.Exponential.can_traceAt`

[Prueba](../../Audit/Exp/Substitution.lean#L44) · [Axiomas](../axiomas.txt#L352) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 147

```lean
Audit.Exponential.can_traceAt (M D : Audit.Machine.Program) :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun z =>
    Audit.Exponential.traceAt M D z.fst z.snd
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_start`](Compiler.md#auditcompilercan_start) · [`Compiler.det_size`](Compiler.md#auditcompilerdet_size) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Exponential.can_advance`](Exp.md#auditexponentialcan_advance) · [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Exponential.can_answer`

[Prueba](../../Audit/Exp/Substitution.lean#L60) · [Axiomas](../axiomas.txt#L353) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 148

```lean
Audit.Exponential.can_answer (M D : Audit.Machine.Program) :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty (Audit.Exponential.answer M D)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Exponential.can_traceAt`](Exp.md#auditexponentialcan_traceat)

### `Audit.Exponential.space_oracle_exp`

[Prueba](../../Audit/Exp/Substitution.lean#L63) · [Axiomas](../axiomas.txt#L354) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 198

```lean
Audit.Exponential.space_oracle_exp {O : Audit.Machine.Oracle}
  (ho : Audit.Exponential.EXP (Audit.Machine.language O)) :
  Audit.Machine.Included (Audit.Machine.PSPACEWith O) Audit.Exponential.EXP
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Exponential.approx_agrees`](Exp.md#auditexponentialapprox_agrees) · [`Exponential.can_answer`](Exp.md#auditexponentialcan_answer) · [`Exponential.padding_iff`](Exp.md#auditexponentialpadding_iff) · [`Hardness.later_halts`](Hardness.md#audithardnesslater_halts) · [`Hardness.space_clock`](Hardness.md#audithardnessspace_clock) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt) · [`Transfer.det_agree_space`](Transfer.md#audittransferdet_agree_space)

### `Audit.Exponential.exp_chain`

[Prueba](../../Audit/Exp/Substitution.lean#L86) · [Axiomas](../axiomas.txt#L355) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 232

```lean
Audit.Exponential.exp_chain {O : Audit.Machine.Oracle}
  (h : Audit.Machine.CompleteFor Audit.Exponential.EXP (Audit.Machine.language O)) :
  Audit.Machine.Included Audit.Exponential.EXP (Audit.Machine.PWith O) ∧
    Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.NPWith O) ∧
      Audit.Machine.Included (Audit.Machine.NPWith O) Audit.Exponential.EXP
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Exponential.space_oracle_exp`](Exp.md#auditexponentialspace_oracle_exp) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Machine.hard_lower`](General.md#auditmachinehard_lower) · [`Machine.included_trans`](General.md#auditmachineincluded_trans)

### `Audit.Exponential.exp_complete_collapse`

[Prueba](../../Audit/Exp/Substitution.lean#L90) · [Axiomas](../axiomas.txt#L356) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 237

```lean
Audit.Exponential.exp_complete_collapse {O : Audit.Machine.Oracle}
  (h : Audit.Machine.CompleteFor Audit.Exponential.EXP (Audit.Machine.language O)) :
  Audit.Machine.PWith O = Audit.Machine.NPWith O ∧
    Audit.Machine.NPWith O = Audit.Machine.PSPACEWith O ∧ Audit.Machine.PSPACEWith O = Audit.Exponential.EXP
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Exponential.exp_chain`](Exp.md#auditexponentialexp_chain) · [`Exponential.space_oracle_exp`](Exp.md#auditexponentialspace_oracle_exp) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Machine.included_trans`](General.md#auditmachineincluded_trans)
