# Firmas de Cook

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Cook/Complete.lean](../../Audit/Cook/Complete.lean)

### `Audit.Cook.parse_unary`

[Prueba](../../Audit/Cook/Complete.lean#L13) · [Axiomas](../axiomas.txt#L230) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.parse_unary (n : Nat) (w : Audit.Machine.Word) (i : Nat) :
  Audit.Cook.parse (Audit.QBF.unary n w) i = (Bool.true :: w, i + n)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.parse_inv`

[Prueba](../../Audit/Cook/Complete.lean#L22) · [Axiomas](../axiomas.txt#L231) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Cook.parse_inv (w u : Audit.Machine.Word) (n i : Nat)
  (he : Audit.Cook.parse w i = (Bool.true :: u, n)) : ∃ j, w = Audit.QBF.unary j u ∧ n = i + j
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.unary_length`

[Prueba](../../Audit/Cook/Complete.lean#L35) · [Axiomas](../axiomas.txt#L232) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.unary_length (n : Nat) (w : Audit.Machine.Word) :
  List.length (Audit.QBF.unary n w) = n + 1 + List.length w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.parse_trace`

[Prueba](../../Audit/Cook/Complete.lean#L43) · [Axiomas](../axiomas.txt#L233) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Cook.parse_trace (w : Audit.Machine.Word) (i N : Nat) (h : Audit.Compiler.width (w, i) ≤ N) :
  ∃ k,
    k ≤ List.length w ∧
      Audit.Compiler.Trace Audit.Cook.parsing Audit.Cook.advance N (w, i) (Audit.Cook.parse w i) k
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Cook.can_parse`

[Prueba](../../Audit/Cook/Complete.lean#L55) · [Axiomas](../axiomas.txt#L234) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 91

```lean
Audit.Cook.can_parse :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun x => Audit.Cook.parse x 0
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Cook.parse_trace`](Cook.md#auditcookparse_trace)

### `Audit.Cook.can_verify`

[Prueba](../../Audit/Cook/Complete.lean#L67) · [Axiomas](../axiomas.txt#L235) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 144

```lean
Audit.Cook.can_verify :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Cook.verify
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.Can.take`](Compiler.md#auditcompilercantake) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Cook.can_parse`](Cook.md#auditcookcan_parse) · [`QBF.Reader.can_check`](QBF.md#auditqbfreadercan_check)

### `Audit.Cook.verify_spec`

[Prueba](../../Audit/Cook/Complete.lean#L71) · [Axiomas](../axiomas.txt#L236) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 14

```lean
Audit.Cook.verify_spec (x : Audit.Machine.Word) :
  (∃ y, List.length y = List.length x ∧ Audit.Cook.verify (x, y) = Bool.true) ↔ Audit.QBF.SAT x
```

**Citas directas** [`Cook.parse_inv`](Cook.md#auditcookparse_inv) · [`Cook.parse_unary`](Cook.md#auditcookparse_unary) · [`Cook.unary_length`](Cook.md#auditcookunary_length) · [`QBF.Reader.check_spec`](QBF.md#auditqbfreadercheck_spec)

### `Audit.Cook.sat_in_NP`

[Prueba](../../Audit/Cook/Complete.lean#L104) · [Axiomas](../axiomas.txt#L237) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 173

```lean
Audit.Cook.sat_in_NP : Audit.Machine.NP Audit.QBF.SAT
```

**Citas directas** [`Cook.can_verify`](Cook.md#auditcookcan_verify) · [`Cook.certificate_NP`](Cook.md#auditcookcertificate_np) · [`Cook.verify_spec`](Cook.md#auditcookverify_spec)

### `Audit.Cook.sat_complete`

[Prueba](../../Audit/Cook/Complete.lean#L106) · [Axiomas](../axiomas.txt#L238) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 292

```lean
Audit.Cook.sat_complete : Audit.Machine.CompleteFor Audit.Machine.NP Audit.QBF.SAT
```

**Citas directas** [`Cook.sat_hard`](Cook.md#auditcooksat_hard) · [`Cook.sat_in_NP`](Cook.md#auditcooksat_in_np)

### `Audit.Cook.hard_to_P`

[Prueba](../../Audit/Cook/Complete.lean#L108) · [Axiomas](../axiomas.txt#L239) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 145

```lean
Audit.Cook.hard_to_P {C : Audit.Machine.Class} {K : Audit.Machine.Language} (h : Audit.Machine.HardFor C K)
  (hK : Audit.Machine.P K) : Audit.Machine.Included C Audit.Machine.P
```

**Citas directas** [`Compiler.oracle_time_eq`](Compiler.md#auditcompileroracle_time_eq) · [`Machine.hard_lower`](General.md#auditmachinehard_lower)

### `Audit.Cook.ordinary_iff_sat`

[Prueba](../../Audit/Cook/Complete.lean#L117) · [Axiomas](../axiomas.txt#L240) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 351

```lean
Audit.Cook.ordinary_iff_sat : Audit.Machine.P = Audit.Machine.NP ↔ Audit.Machine.P Audit.QBF.SAT
```

**Citas directas** [`Compiler.ordinary_chain`](Compiler.md#auditcompilerordinary_chain) · [`Cook.hard_to_P`](Cook.md#auditcookhard_to_p) · [`Cook.sat_hard`](Cook.md#auditcooksat_hard) · [`Cook.sat_in_NP`](Cook.md#auditcooksat_in_np) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm)

## [Audit/Cook/Guess.lean](../../Audit/Cook/Guess.lean)

### `Audit.Cook.weave_length`

[Prueba](../../Audit/Cook/Guess.lean#L12) · [Axiomas](../axiomas.txt#L241) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Cook.weave_length {x y : Audit.Machine.Word} (h : List.length y = List.length x) :
  List.length (Audit.Cook.weave x y) = 2 * List.length x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.gather_weave`

[Prueba](../../Audit/Cook/Guess.lean#L29) · [Axiomas](../axiomas.txt#L242) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Cook.gather_weave {x y : Audit.Machine.Word} (h : List.length y = List.length x)
  (u v : Audit.Machine.Word) :
  Audit.Cook.gather (Audit.Cook.weave x y) u v = ([], List.reverse x ++ u, List.reverse y ++ v)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.split_weave`

[Prueba](../../Audit/Cook/Guess.lean#L40) · [Axiomas](../axiomas.txt#L243) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Cook.split_weave {x y : Audit.Machine.Word} (h : List.length y = List.length x) :
  Audit.Cook.splitWord (Audit.Cook.weave x y) = (x, y)
```

**Citas directas** [`Cook.gather_weave`](Cook.md#auditcookgather_weave)

### `Audit.Cook.gather_trace`

[Prueba](../../Audit/Cook/Guess.lean#L48) · [Axiomas](../axiomas.txt#L244) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Cook.gather_trace (z x y : Audit.Machine.Word) (N : Nat) (h : Audit.Compiler.width (z, x, y) ≤ N) :
  ∃ j,
    j ≤ List.length z ∧
      Audit.Compiler.Trace Audit.Cook.gathering Audit.Cook.takeTwo N (z, x, y) (Audit.Cook.gather z x y) j
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.can_splitWord`

[Prueba](../../Audit/Cook/Guess.lean#L59) · [Axiomas](../axiomas.txt#L245) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 93

```lean
Audit.Cook.can_splitWord {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can Audit.Compiler.Resource.time O Audit.Cook.splitWord
```

**Citas directas** [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.reverse`](Compiler.md#auditcompilercanreverse) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Cook.gather_trace`](Cook.md#auditcookgather_trace)

### `Audit.Cook.choices_length`

[Prueba](../../Audit/Cook/Guess.lean#L80) · [Axiomas](../axiomas.txt#L246) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.choices_length (x : Audit.Machine.Word) (r : Audit.Machine.Path) :
  List.length (Audit.Cook.choices x r) = List.length x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.choices_cover`

[Prueba](../../Audit/Cook/Guess.lean#L85) · [Axiomas](../axiomas.txt#L247) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Cook.choices_cover {x y : Audit.Machine.Word} (h : List.length y = List.length x) :
  ∃ r, Audit.Cook.choices x r = y
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.guess_one`

[Prueba](../../Audit/Cook/Guess.lean#L98) · [Axiomas](../axiomas.txt#L248) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.guess_one (O : Audit.Machine.Oracle) (D : Audit.Machine.Program) (r : Audit.Machine.Path)
  (a : Bool) (x y : Audit.Machine.Word) :
  Audit.Machine.run (Audit.Cook.guess ++ D) O r { pc := 0, x := a :: x, y := y } 4 =
    { pc := 0, x := x, y := r 2 :: a :: y }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.collect_bits`

[Prueba](../../Audit/Cook/Guess.lean#L106) · [Axiomas](../axiomas.txt#L249) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Cook.collect_bits (O : Audit.Machine.Oracle) (D : Audit.Machine.Program) (r : Audit.Machine.Path)
  (x y : Audit.Machine.Word) :
  Audit.Machine.run (Audit.Cook.guess ++ D) O r { pc := 0, x := x, y := y } (4 * List.length x + 1) =
    { pc := 6, x := [], y := List.reverse (Audit.Cook.weave x (Audit.Cook.choices x r)) ++ y }
```

**Citas directas** [`Cook.guess_one`](Cook.md#auditcookguess_one) · [`Machine.run_add`](General.md#auditmachinerun_add)

### `Audit.Cook.restore_bits`

[Prueba](../../Audit/Cook/Guess.lean#L117) · [Axiomas](../axiomas.txt#L250) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.restore_bits (O : Audit.Machine.Oracle) (D : Audit.Machine.Program) (r : Audit.Machine.Path)
  (x y : Audit.Machine.Word) :
  Audit.Machine.run (Audit.Cook.guess ++ D) O r { pc := 6, x := x, y := y } (2 * List.length y + 1) =
    { pc := 9, x := List.reverse y ++ x, y := [] }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.after_guess`

[Prueba](../../Audit/Cook/Guess.lean#L125) · [Axiomas](../axiomas.txt#L251) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Cook.after_guess (O : Audit.Machine.Oracle) (D : Audit.Machine.Program) (r : Audit.Machine.Path)
  (x : Audit.Machine.Word) :
  Audit.Machine.run (Audit.Cook.guess ++ D) O r (Audit.Machine.start x) (8 * List.length x + 2) =
    { pc := 9, x := Audit.Cook.weave x (Audit.Cook.choices x r), y := [] }
```

**Citas directas** [`Cook.choices_length`](Cook.md#auditcookchoices_length) · [`Cook.collect_bits`](Cook.md#auditcookcollect_bits) · [`Cook.restore_bits`](Cook.md#auditcookrestore_bits) · [`Cook.weave_length`](Cook.md#auditcookweave_length) · [`Machine.run_add`](General.md#auditmachinerun_add)

## [Audit/Cook/Hard.lean](../../Audit/Cook/Hard.lean)

### `Audit.Cook.build_row`

[Prueba](../../Audit/Cook/Hard.lean#L10) · [Axiomas](../axiomas.txt#L252) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 97

```lean
Audit.Cook.build_row {α : Type} [Audit.Compiler.Data α] {n t : α → Nat} (M : Audit.Machine.Program)
  (hn : Audit.Hardness.Builds n) (ht : Audit.Hardness.Builds t) :
  Audit.Hardness.Builds fun a => Audit.Cook.row M (n a) (t a)
```

**Citas directas** [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize)

### `Audit.Cook.build_eitherStep`

[Prueba](../../Audit/Cook/Hard.lean#L13) · [Axiomas](../axiomas.txt#L253) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 135

```lean
Audit.Cook.build_eitherStep {α : Type} [Audit.Compiler.Data α] {n t : α → Nat} (M : Audit.Machine.Program)
  (hn : Audit.Hardness.Builds n) (ht : Audit.Hardness.Builds t) :
  Audit.Hardness.Builds fun a =>
    Audit.Cook.eitherStep M (n a) (Audit.Cook.row M (n a) (t a)) (Audit.Cook.row M (n a) (t a + 1))
```

**Citas directas** [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Cook.build_row`](Cook.md#auditcookbuild_row) · [`Hardness.build_disj`](Hardness.md#audithardnessbuild_disj) · [`Hardness.build_transition`](Hardness.md#audithardnessbuild_transition)

### `Audit.Cook.build_tableau`

[Prueba](../../Audit/Cook/Hard.lean#L19) · [Axiomas](../axiomas.txt#L254) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 144

```lean
Audit.Cook.build_tableau {α : Type} [Audit.Compiler.Data α] {n t : α → Nat} {x : α → Audit.Machine.Word}
  (M : Audit.Machine.Program) (hn : Audit.Hardness.Builds n) (ht : Audit.Hardness.Builds t)
  (hx : Audit.Hardness.Builds x) : Audit.Hardness.Builds fun a => Audit.Cook.tableau M (n a) (x a) (t a)
```

**Citas directas** [`Compiler.Can.atD`](Compiler.md#auditcompilercanatd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Cook.build_eitherStep`](Cook.md#auditcookbuild_eitherstep) · [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize) · [`Hardness.build_chain`](Hardness.md#audithardnessbuild_chain) · [`Hardness.build_setBits`](Hardness.md#audithardnessbuild_setbits) · [`Hardness.build_start`](Hardness.md#audithardnessbuild_start)

### `Audit.Cook.build_formula`

[Prueba](../../Audit/Cook/Hard.lean#L30) · [Axiomas](../axiomas.txt#L255) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 145

```lean
Audit.Cook.build_formula {α : Type} [Audit.Compiler.Data α] {n t : α → Nat} {x : α → Audit.Machine.Word}
  (M : Audit.Machine.Program) (hn : Audit.Hardness.Builds n) (ht : Audit.Hardness.Builds t)
  (hx : Audit.Hardness.Builds x) : Audit.Hardness.Builds fun a => Audit.Cook.formula M (n a) (t a) (x a)
```

**Citas directas** [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Cook.build_row`](Cook.md#auditcookbuild_row) · [`Cook.build_tableau`](Cook.md#auditcookbuild_tableau) · [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Cook.build_sat`

[Prueba](../../Audit/Cook/Hard.lean#L34) · [Axiomas](../axiomas.txt#L256) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 101

```lean
Audit.Cook.build_sat {α : Type} [Audit.Compiler.Data α] {n : α → Nat} {m : α → Audit.QBF.Matrix}
  (hn : Audit.Hardness.Builds n) (hm : Audit.Hardness.Builds m) :
  Audit.Hardness.Builds fun a => Audit.QBF.encodeSAT (n a) (m a)
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons)

### `Audit.Cook.build_reduction`

[Prueba](../../Audit/Cook/Hard.lean#L44) · [Axiomas](../axiomas.txt#L257) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 149

```lean
Audit.Cook.build_reduction (M : Audit.Machine.Program) (p : Audit.Machine.Poly) :
  Audit.Hardness.Builds (Audit.Cook.reduce M p)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Cook.build_formula`](Cook.md#auditcookbuild_formula) · [`Cook.build_row`](Cook.md#auditcookbuild_row) · [`Cook.build_sat`](Cook.md#auditcookbuild_sat)

### `Audit.Cook.sat_hard`

[Prueba](../../Audit/Cook/Hard.lean#L49) · [Axiomas](../axiomas.txt#L258) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 226

```lean
Audit.Cook.sat_hard : Audit.Machine.HardFor Audit.Machine.NP Audit.QBF.SAT
```

**Citas directas** [`Compiler.Can.reduces`](Compiler.md#auditcompilercanreduces) · [`Cook.build_reduction`](Cook.md#auditcookbuild_reduction) · [`Cook.reduce_correct`](Cook.md#auditcookreduce_correct)

## [Audit/Cook/Tableau.lean](../../Audit/Cook/Tableau.lean)

### `Audit.Cook.alternate_step`

[Prueba](../../Audit/Cook/Tableau.lean#L17) · [Axiomas](../axiomas.txt#L259) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Cook.alternate_step (M : Audit.Machine.Program) (c : Audit.Machine.Config) :
  Audit.Machine.step (Audit.Cook.alternate M) Audit.Machine.empty Bool.false c =
    Audit.Machine.step M Audit.Machine.empty Bool.true c
```

**Citas directas** [`Machine.step_map`](General.md#auditmachinestep_map)

### `Audit.Cook.header_alt`

[Prueba](../../Audit/Cook/Tableau.lean#L21) · [Axiomas](../axiomas.txt#L260) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.header_alt (M : Audit.Machine.Program) :
  Audit.Hardness.headerSize (Audit.Cook.alternate M) = Audit.Hardness.headerSize M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.rep_alt`

[Prueba](../../Audit/Cook/Tableau.lean#L24) · [Axiomas](../axiomas.txt#L261) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Cook.rep_alt (M : Audit.Machine.Program) (n : Nat) (v : Audit.Machine.Word) (s : Nat)
  (c : Audit.Machine.Config) :
  Audit.Hardness.Represents (Audit.Cook.alternate M) n v s c ↔ Audit.Hardness.Represents M n v s c
```

**Citas directas** [`Cook.header_alt`](Cook.md#auditcookheader_alt)

### `Audit.Cook.eval_either`

[Prueba](../../Audit/Cook/Tableau.lean#L33) · [Axiomas](../axiomas.txt#L262) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 36

```lean
Audit.Cook.eval_either {M : Audit.Machine.Program} {n s t : Nat} {v : Audit.Machine.Word}
  {c : Audit.Machine.Config} (hx : Audit.Hardness.Represents M n v s c) (hs : Audit.Machine.space c ≤ n)
  (hn : 0 < n) :
  Audit.QBF.eval v (Audit.Cook.eitherStep M n s t) = Bool.true ↔
    ∃ b, Audit.Hardness.Represents M n v t (Audit.Machine.step M Audit.Machine.empty b c)
```

**Citas directas** [`Cook.alternate_step`](Cook.md#auditcookalternate_step) · [`Cook.rep_alt`](Cook.md#auditcookrep_alt) · [`Hardness.eval_transition`](Hardness.md#audithardnesseval_transition)

### `Audit.Cook.scope_either`

[Prueba](../../Audit/Cook/Tableau.lean#L46) · [Axiomas](../axiomas.txt#L263) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 16

```lean
Audit.Cook.scope_either {M : Audit.Machine.Program} {n s t k : Nat}
  (hs : s + Audit.Hardness.blockSize M n ≤ k) (ht : t + Audit.Hardness.blockSize M n ≤ k) (hn : 0 < n) :
  Audit.QBF.wellScoped k (Audit.Cook.eitherStep M n s t)
```

**Citas directas** [`Cook.header_alt`](Cook.md#auditcookheader_alt) · [`Hardness.scope_transition`](Hardness.md#audithardnessscope_transition)

### `Audit.Cook.row_succ`

[Prueba](../../Audit/Cook/Tableau.lean#L60) · [Axiomas](../axiomas.txt#L264) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.row_succ (M : Audit.Machine.Program) (n i : Nat) :
  Audit.Cook.row M n (i + 1) = Audit.Cook.row M n i + Audit.Hardness.blockSize M n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.row_zero`

[Prueba](../../Audit/Cook/Tableau.lean#L63) · [Axiomas](../axiomas.txt#L265) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Cook.row_zero (M : Audit.Machine.Program) (n : Nat) : Audit.Cook.row M n 0 = 0
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.initial_row`

[Prueba](../../Audit/Cook/Tableau.lean#L65) · [Axiomas](../axiomas.txt#L266) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Cook.initial_row {M : Audit.Machine.Program} {n : Nat} {v x : Audit.Machine.Word} :
  Audit.QBF.eval v (Audit.Cook.firstRow M n x) = Bool.true ↔
    Audit.Hardness.Represents M n v 0 (Audit.Machine.start x)
```

**Citas directas** [`Hardness.eval_setBits`](Hardness.md#audithardnesseval_setbits) · [`Hardness.serial_length`](Hardness.md#audithardnessserial_length)

### `Audit.Cook.scope_tableau`

[Prueba](../../Audit/Cook/Tableau.lean#L69) · [Axiomas](../axiomas.txt#L267) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 20

```lean
Audit.Cook.scope_tableau {n : Nat} (M : Audit.Machine.Program) (hn : 0 < n) (x : Audit.Machine.Word)
  (t : Nat) : Audit.QBF.wellScoped (Audit.Cook.row M n (t + 1)) (Audit.Cook.tableau M n x t)
```

**Citas directas** [`Cook.row_succ`](Cook.md#auditcookrow_succ) · [`Cook.row_zero`](Cook.md#auditcookrow_zero) · [`Cook.scope_either`](Cook.md#auditcookscope_either) · [`Hardness.block_pos`](Hardness.md#audithardnessblock_pos) · [`Hardness.scope_mono`](Hardness.md#audithardnessscope_mono) · [`Hardness.scope_setBits`](Hardness.md#audithardnessscope_setbits)

### `Audit.Cook.extend_path`

[Prueba](../../Audit/Cook/Tableau.lean#L82) · [Axiomas](../axiomas.txt#L268) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Cook.extend_path (M : Audit.Machine.Program) (x : Audit.Machine.Word) (r : Audit.Machine.Path)
  (t : Nat) (b : Bool) :
  ∃ f,
    Audit.Machine.run M Audit.Machine.empty f (Audit.Machine.start x) (t + 1) =
      Audit.Machine.step M Audit.Machine.empty b
        (Audit.Machine.run M Audit.Machine.empty r (Audit.Machine.start x) t)
```

**Citas directas** [`Compiler.run_paths`](Compiler.md#auditcompilerrun_paths) · [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Cook.tableau_sound`

[Prueba](../../Audit/Cook/Tableau.lean#L88) · [Axiomas](../axiomas.txt#L269) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 46

```lean
Audit.Cook.tableau_sound {M : Audit.Machine.Program} {n t : Nat} {v x : Audit.Machine.Word}
  (hn : List.length x + t < n) (h : Audit.QBF.eval v (Audit.Cook.tableau M n x t) = Bool.true) :
  ∃ r,
    Audit.Hardness.Represents M n v (Audit.Cook.row M n t)
      (Audit.Machine.run M Audit.Machine.empty r (Audit.Machine.start x) t)
```

**Citas directas** [`Cook.eval_either`](Cook.md#auditcookeval_either) · [`Cook.extend_path`](Cook.md#auditcookextend_path) · [`Cook.initial_row`](Cook.md#auditcookinitial_row) · [`Cook.row_zero`](Cook.md#auditcookrow_zero) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Cook.tableau_complete`

[Prueba](../../Audit/Cook/Tableau.lean#L103) · [Axiomas](../axiomas.txt#L270) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 67

```lean
Audit.Cook.tableau_complete {n t : Nat} {x : Audit.Machine.Word} (hn : List.length x + t < n)
  (M : Audit.Machine.Program) (r : Audit.Machine.Path) :
  ∃ v,
    List.length v = Audit.Cook.row M n (t + 1) ∧
      Audit.QBF.eval v (Audit.Cook.tableau M n x t) = Bool.true ∧
        Audit.Hardness.Represents M n v (Audit.Cook.row M n t)
          (Audit.Machine.run M Audit.Machine.empty r (Audit.Machine.start x) t)
```

**Citas directas** [`Cook.eval_either`](Cook.md#auditcookeval_either) · [`Cook.initial_row`](Cook.md#auditcookinitial_row) · [`Cook.row_succ`](Cook.md#auditcookrow_succ) · [`Cook.row_zero`](Cook.md#auditcookrow_zero) · [`Cook.scope_tableau`](Cook.md#auditcookscope_tableau) · [`Hardness.Contains.extend`](Hardness.md#audithardnesscontainsextend) · [`Hardness.contains_extension`](Hardness.md#audithardnesscontains_extension) · [`Hardness.eval_append`](Hardness.md#audithardnesseval_append) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.serial_length`](Hardness.md#audithardnessserial_length) · [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Cook.sat_tableau`

[Prueba](../../Audit/Cook/Tableau.lean#L134) · [Axiomas](../axiomas.txt#L271) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 75

```lean
Audit.Cook.sat_tableau {n t : Nat} {x : Audit.Machine.Word} (M : Audit.Machine.Program)
  (hn : List.length x + t < n) :
  Audit.QBF.SAT (Audit.QBF.encodeSAT (Audit.Cook.row M n (t + 1)) (Audit.Cook.formula M n t x)) ↔
    ∃ r, (Audit.Machine.run M Audit.Machine.empty r (Audit.Machine.start x) t).out = Option.some Bool.true
```

**Citas directas** [`Cook.row_succ`](Cook.md#auditcookrow_succ) · [`Cook.scope_tableau`](Cook.md#auditcookscope_tableau) · [`Cook.tableau_complete`](Cook.md#auditcooktableau_complete) · [`Cook.tableau_sound`](Cook.md#auditcooktableau_sound) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.out_bit`](Hardness.md#audithardnessout_bit) · [`QBF.sat_spec`](General.md#auditqbfsat_spec)

### `Audit.Cook.reduce_correct`

[Prueba](../../Audit/Cook/Tableau.lean#L163) · [Axiomas](../axiomas.txt#L272) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 76

```lean
Audit.Cook.reduce_correct {M : Audit.Machine.Program} {L : Audit.Machine.Language} {p : Audit.Machine.Poly}
  (h : Audit.Machine.NTime Audit.Machine.empty L M p) (x : Audit.Machine.Word) :
  L x ↔ Audit.QBF.SAT (Audit.Cook.reduce M p x)
```

**Citas directas** [`Cook.sat_tableau`](Cook.md#auditcooksat_tableau)

## [Audit/Cook/Verifier.lean](../../Audit/Cook/Verifier.lean)

### `Audit.Cook.safe_test`

[Prueba](../../Audit/Cook/Verifier.lean#L18) · [Axiomas](../axiomas.txt#L273) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Cook.safe_test {p : Nat} (t : Audit.Compiler.Test) (k : Option Bool → Nat)
  (h : ∀ (o : Option Bool), p ≤ k o) : Audit.Cook.Safe p (t.instr k)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.Clean.append`

[Prueba](../../Audit/Cook/Verifier.lean#L26) · [Axiomas](../axiomas.txt#L274) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Cook.Clean.append {p : Nat} {M D : Audit.Machine.Program} (h : Audit.Cook.Clean p M)
  (k : Audit.Cook.Clean p D) : Audit.Cook.Clean p (M ++ D)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.clean_emit`

[Prueba](../../Audit/Cook/Verifier.lean#L31) · [Axiomas](../axiomas.txt#L275) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Cook.clean_emit (c : Audit.Compiler.Cmd) {p i k : Nat} (hi : p ≤ i) (hk : p ≤ k) :
  Audit.Cook.Clean p (c.emit i k)
```

**Citas directas** [`Cook.Clean.append`](Cook.md#auditcookcleanappend) · [`Cook.safe_test`](Cook.md#auditcooksafe_test)

### `Audit.Cook.safe_execute`

[Prueba](../../Audit/Cook/Verifier.lean#L56) · [Axiomas](../axiomas.txt#L276) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Cook.safe_execute {p : Nat} {i : Audit.Machine.Instr} {c : Audit.Machine.Config}
  (hi : Audit.Cook.Safe p i) (hc : p ≤ c.pc) (O : Audit.Machine.Oracle) (b : Bool) :
  p ≤ (Audit.Machine.execute O Bool.false c i).pc ∧
    Audit.Machine.execute O Bool.false c i = Audit.Machine.execute O b c i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Cook.safe_step`

[Prueba](../../Audit/Cook/Verifier.lean#L62) · [Axiomas](../axiomas.txt#L277) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Cook.safe_step {D : Audit.Machine.Program} {c : Audit.Machine.Config} (h : Audit.Cook.Clean 9 D)
  (hc : 9 ≤ c.pc) (O : Audit.Machine.Oracle) (b : Bool) :
  9 ≤ (Audit.Machine.step (Audit.Cook.guess ++ D) O Bool.false c).pc ∧
    Audit.Machine.step (Audit.Cook.guess ++ D) O Bool.false c =
      Audit.Machine.step (Audit.Cook.guess ++ D) O b c
```

**Citas directas** [`Cook.safe_execute`](Cook.md#auditcooksafe_execute)

### `Audit.Cook.safe_run`

[Prueba](../../Audit/Cook/Verifier.lean#L76) · [Axiomas](../axiomas.txt#L278) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Cook.safe_run {D : Audit.Machine.Program} {c : Audit.Machine.Config} (h : Audit.Cook.Clean 9 D)
  (hc : 9 ≤ c.pc) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path) (n : Nat) :
  Audit.Machine.run (Audit.Cook.guess ++ D) O r c n =
    Audit.Machine.run (Audit.Cook.guess ++ D) O Audit.Machine.zeros c n
```

**Citas directas** [`Cook.safe_step`](Cook.md#auditcooksafe_step)

### `Audit.Cook.clean_verifier`

[Prueba](../../Audit/Cook/Verifier.lean#L88) · [Axiomas](../axiomas.txt#L279) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Cook.clean_verifier (c : Audit.Compiler.Cmd) : Audit.Cook.Clean 9 (Audit.Cook.verifier c)
```

**Citas directas** [`Cook.Clean.append`](Cook.md#auditcookcleanappend) · [`Cook.clean_emit`](Cook.md#auditcookclean_emit)

### `Audit.Cook.verify_moves`

[Prueba](../../Audit/Cook/Verifier.lean#L94) · [Axiomas](../axiomas.txt#L280) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 16

```lean
Audit.Cook.verify_moves {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd} {w : Audit.Machine.Word}
  {b : Bool} {m : Nat} (h : Audit.Compiler.Works Audit.Compiler.Resource.time O c w b m) :
  ∃ t,
    t ≤ m + 3 ∧
      (Audit.Machine.run (Audit.Cook.guess ++ Audit.Cook.verifier c) O Audit.Machine.zeros
            { pc := 9, x := w, y := [] } t).out =
        Option.some b
```

**Citas directas** [`Compiler.At.left`](Compiler.md#auditcompileratleft) · [`Compiler.At.right`](Compiler.md#auditcompileratright) · [`Compiler.At.right_emit`](Compiler.md#auditcompileratright_emit) · [`Compiler.Moves.thenDo`](Compiler.md#auditcompilermovesthendo) · [`Compiler.at_self`](Compiler.md#auditcompilerat_self) · [`Compiler.return_moves`](Compiler.md#auditcompilerreturn_moves)

### `Audit.Cook.guess_verify`

[Prueba](../../Audit/Cook/Verifier.lean#L103) · [Axiomas](../axiomas.txt#L281) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 35

```lean
Audit.Cook.guess_verify {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd}
  {f : Audit.Machine.Word × Audit.Machine.Word → Bool} {p : Audit.Compiler.Bound}
  (h :
    ∀ (z : Audit.Machine.Word),
      Audit.Compiler.Works Audit.Compiler.Resource.time O c z (f (Audit.Cook.splitWord z))
        (p.val (Audit.Compiler.width z)))
  (x : Audit.Machine.Word) (r : Audit.Machine.Path) (N : Nat)
  (hle : 8 * List.length x + 2 + (p.val (2 * List.length x) + 3) ≤ N) :
  (Audit.Machine.run (Audit.Cook.guess ++ Audit.Cook.verifier c) O r (Audit.Machine.start x) N).out =
    Option.some (f (x, Audit.Cook.choices x r))
```

**Citas directas** [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`Cook.after_guess`](Cook.md#auditcookafter_guess) · [`Cook.choices_length`](Cook.md#auditcookchoices_length) · [`Cook.clean_verifier`](Cook.md#auditcookclean_verifier) · [`Cook.safe_run`](Cook.md#auditcooksafe_run) · [`Cook.split_weave`](Cook.md#auditcooksplit_weave) · [`Cook.verify_moves`](Cook.md#auditcookverify_moves) · [`Cook.weave_length`](Cook.md#auditcookweave_length) · [`Machine.run_add`](General.md#auditmachinerun_add) · [`Machine.run_stable`](General.md#auditmachinerun_stable)

### `Audit.Cook.certificate_NP`

[Prueba](../../Audit/Cook/Verifier.lean#L117) · [Axiomas](../axiomas.txt#L282) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 116

```lean
Audit.Cook.certificate_NP {O : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {f : Audit.Machine.Word × Audit.Machine.Word → Bool}
  (hf : Audit.Compiler.Can Audit.Compiler.Resource.time O f)
  (he : ∀ (x : Audit.Machine.Word), (∃ y, List.length y = List.length x ∧ f (x, y) = Bool.true) ↔ L x) :
  Audit.Machine.NPWith O L
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Cook.can_splitWord`](Cook.md#auditcookcan_splitword) · [`Cook.choices_cover`](Cook.md#auditcookchoices_cover) · [`Cook.choices_length`](Cook.md#auditcookchoices_length) · [`Cook.guess_verify`](Cook.md#auditcookguess_verify)
