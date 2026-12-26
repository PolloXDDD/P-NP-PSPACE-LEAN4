# Firmas de Universal

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Universal/Change.lean](../../Audit/Universal/Change.lean)

### `Audit.Universal.pack_injective`

[Prueba](../../Audit/Universal/Change.lean#L11) · [Axiomas](../axiomas.txt#L1429) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Universal.pack_injective {x y u v : Audit.Machine.Word}
  (h : Audit.Compiler.pack x y = Audit.Compiler.pack u v) : x = u ∧ y = v
```

**Citas directas** [`Universal.first_pack`](Universal.md#audituniversalfirst_pack) · [`Universal.rest_pack`](Universal.md#audituniversalrest_pack)

### `Audit.Universal.config_injective`

[Prueba](../../Audit/Universal/Change.lean#L19) · [Axiomas](../axiomas.txt#L1430) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Universal.config_injective {a b : Audit.Machine.Config}
  (h : Audit.Compiler.Data.bits a = Audit.Compiler.Data.bits b) : a = b
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Universal.pack_injective`](Universal.md#audituniversalpack_injective)

### `Audit.Universal.result_config`

[Prueba](../../Audit/Universal/Change.lean#L36) · [Axiomas](../axiomas.txt#L1431) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Universal.result_config (c : Audit.Machine.Config) :
  Audit.Universal.resultBit (Audit.Compiler.Data.bits c) = c.out.getD Bool.false
```

**Citas directas** [`Universal.rest_pack`](Universal.md#audituniversalrest_pack)

### `Audit.Universal.can_resultBit`

[Prueba](../../Audit/Universal/Change.lean#L42) · [Axiomas](../axiomas.txt#L1432) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 101

```lean
Audit.Universal.can_resultBit (R : Audit.Machine.Oracle) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R Audit.Universal.resultBit
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Universal.can_rest`](Universal.md#audituniversalcan_rest) · [`Universal.lift`](Universal.md#audituniversallift)

### `Audit.Universal.can_probe`

[Prueba](../../Audit/Universal/Change.lean#L47) · [Axiomas](../axiomas.txt#L1433) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 64

```lean
Audit.Universal.can_probe (R : Audit.Machine.Oracle) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R fun w =>
    Audit.Universal.input [Audit.Machine.Instr.reply] w Audit.Machine.zeros 1
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id)

### `Audit.Universal.Simulates.unique`

[Prueba](../../Audit/Universal/Change.lean#L54) · [Axiomas](../axiomas.txt#L1434) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 6

```lean
Audit.Universal.Simulates.unique {O R S : Audit.Machine.Oracle} {D : Audit.Machine.Program}
  {p : Audit.Machine.Poly} (h : Audit.Universal.Simulates D p R O) (g : Audit.Universal.Simulates D p R S) :
  O = S
```

**Citas directas** [`Universal.config_injective`](Universal.md#audituniversalconfig_injective)

### `Audit.Universal.Simulates.needs`

[Prueba](../../Audit/Universal/Change.lean#L59) · [Axiomas](../axiomas.txt#L1435) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 144

```lean
Audit.Universal.Simulates.needs {O R : Audit.Machine.Oracle} {D : Audit.Machine.Program}
  {p : Audit.Machine.Poly} (h : Audit.Universal.Simulates D p R O) :
  Audit.Machine.PWith R (Audit.Machine.language O)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.time_decides`](Compiler.md#auditcompilercantime_decides) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Universal.can_probe`](Universal.md#audituniversalcan_probe) · [`Universal.can_resultBit`](Universal.md#audituniversalcan_resultbit) · [`Universal.result_config`](Universal.md#audituniversalresult_config)

### `Audit.Universal.Simulates.change`

[Prueba](../../Audit/Universal/Change.lean#L70) · [Axiomas](../axiomas.txt#L1436) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 128

```lean
Audit.Universal.Simulates.change {O R S : Audit.Machine.Oracle} {D : Audit.Machine.Program}
  {p : Audit.Machine.Poly} (h : Audit.Universal.Simulates D p R O)
  (hs : Audit.Machine.PWith S (Audit.Machine.language R)) : ∃ N q, Audit.Universal.Simulates N q S O
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Compiler.can_oracle_of_time`](Compiler.md#auditcompilercan_oracle_of_time) · [`Universal.realize`](Universal.md#audituniversalrealize)

### `Audit.Universal.simulator_iff`

[Prueba](../../Audit/Universal/Change.lean#L81) · [Axiomas](../axiomas.txt#L1437) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 201

```lean
Audit.Universal.simulator_iff (O R : Audit.Machine.Oracle) :
  (∃ D p, Audit.Universal.Simulates D p R O) ↔ Audit.Machine.PWith R (Audit.Machine.language O)
```

**Citas directas** [`Universal.Simulates.change`](Universal.md#audituniversalsimulateschange) · [`Universal.Simulates.needs`](Universal.md#audituniversalsimulatesneeds) · [`Universal.universal_simulator`](Universal.md#audituniversaluniversal_simulator)

### `Audit.Universal.Simulates.erase`

[Prueba](../../Audit/Universal/Change.lean#L90) · [Axiomas](../axiomas.txt#L1438) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Universal.Simulates.erase {O : Audit.Machine.Oracle} {D : Audit.Machine.Program}
  {p : Audit.Machine.Poly} (h : Audit.Universal.Simulates D p Audit.Machine.empty O)
  (R : Audit.Machine.Oracle) : Audit.Universal.Simulates (List.map Audit.Machine.withoutQueries D) p R O
```

**Citas directas** [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries)

### `Audit.Universal.query_free_iff`

[Prueba](../../Audit/Universal/Change.lean#L95) · [Axiomas](../axiomas.txt#L1439) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 207

```lean
Audit.Universal.query_free_iff (O : Audit.Machine.Oracle) :
  (∃ D p, Audit.Machine.noOracle D ∧ Audit.Universal.Simulates D p Audit.Machine.empty O) ↔
    Audit.Machine.P (Audit.Machine.language O)
```

**Citas directas** [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure) · [`Universal.Simulates.erase`](Universal.md#audituniversalsimulateserase) · [`Universal.Simulates.needs`](Universal.md#audituniversalsimulatesneeds) · [`Universal.simulator_iff`](Universal.md#audituniversalsimulator_iff)

### `Audit.Universal.simulator_A_iff`

[Prueba](../../Audit/Universal/Change.lean#L104) · [Axiomas](../axiomas.txt#L1440) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 429

```lean
Audit.Universal.simulator_A_iff :
  (∃ D p, Audit.Machine.noOracle D ∧ Audit.Universal.Simulates D p Audit.Machine.empty Audit.QBF.A) ↔
    Audit.Article.ordinaryConclusion
```

**Citas directas** [`QBF.oracle_language`](General.md#auditqbforacle_language) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Universal.query_free_iff`](Universal.md#audituniversalquery_free_iff)

### `Audit.Universal.fixed_simulator_iff`

[Prueba](../../Audit/Universal/Change.lean#L108) · [Axiomas](../axiomas.txt#L1441) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Universal.fixed_simulator_iff {D : Audit.Machine.Program} {p : Audit.Machine.Poly}
  (h : ∀ (T : Audit.Machine.Oracle), Audit.Universal.Simulates D p T T) (O R : Audit.Machine.Oracle) :
  Audit.Universal.Simulates D p R O ↔ O = R
```

**Citas directas** [`Universal.Simulates.unique`](Universal.md#audituniversalsimulatesunique)

### `Audit.Universal.shared_simulation_opposite_classes`

[Prueba](../../Audit/Universal/Change.lean#L114) · [Axiomas](../axiomas.txt#L1442) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 456

```lean
Audit.Universal.shared_simulation_opposite_classes :
  Function.Injective Audit.Universal.code ∧
    Function.Surjective Audit.Separation.enumerate ∧
      (∃ D p, ∀ (T : Audit.Machine.Oracle), Audit.Universal.Simulates D p T T) ∧
        (∀ (D : Audit.Machine.Program) (p : Audit.Machine.Poly),
            (∀ (T : Audit.Machine.Oracle), Audit.Universal.Simulates D p T T) →
              ¬Audit.Universal.Simulates D p Audit.Machine.empty Audit.QBF.A) ∧
          Audit.Machine.PWith Audit.QBF.A = Audit.Machine.NPWith Audit.QBF.A ∧
            Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.NPWith Audit.Separation.B
```

**Citas directas** [`QBF.A_nonempty`](General.md#auditqbfa_nonempty) · [`Results.relativized_barrier`](General.md#auditresultsrelativized_barrier) · [`Separation.all_plans`](Separation.md#auditseparationall_plans) · [`Universal.code_injective`](Universal.md#audituniversalcode_injective) · [`Universal.fixed_simulator_iff`](Universal.md#audituniversalfixed_simulator_iff) · [`Universal.universal_simulator`](Universal.md#audituniversaluniversal_simulator)

## [Audit/Universal/Encoding.lean](../../Audit/Universal/Encoding.lean)

### `Audit.Universal.instr_row`

[Prueba](../../Audit/Universal/Encoding.lean#L38) · [Axiomas](../axiomas.txt#L1443) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.instr_row (i : Audit.Machine.Instr) : Audit.Universal.instr (Audit.Universal.row i) = i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.width_program`

[Prueba](../../Audit/Universal/Encoding.lean#L46) · [Axiomas](../axiomas.txt#L1444) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.width_program (M : Audit.Machine.Program) :
  Audit.Compiler.width M = List.length (Audit.Universal.code M)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.code_bound`

[Prueba](../../Audit/Universal/Encoding.lean#L48) · [Axiomas](../axiomas.txt#L1445) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Universal.code_bound (M : Audit.Machine.Program) :
  Audit.Compiler.cap M + List.length M ≤ List.length (Audit.Universal.code M)
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Universal.first_pack`

[Prueba](../../Audit/Universal/Encoding.lean#L61) · [Axiomas](../axiomas.txt#L1446) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Universal.first_pack (x y : Audit.Machine.Word) :
  Audit.Universal.firstField (Audit.Compiler.pack x y) = x
```

**Citas directas** [`QBF.strip_pack`](QBF.md#auditqbfstrip_pack)

### `Audit.Universal.rest_pack`

[Prueba](../../Audit/Universal/Encoding.lean#L64) · [Axiomas](../axiomas.txt#L1447) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Universal.rest_pack (x y : Audit.Machine.Word) : Audit.Universal.rest (Audit.Compiler.pack x y) = y
```

**Citas directas** [`QBF.strip_pack`](QBF.md#auditqbfstrip_pack)

### `Audit.Universal.rest_length`

[Prueba](../../Audit/Universal/Encoding.lean#L68) · [Axiomas](../axiomas.txt#L1448) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.rest_length (w : Audit.Machine.Word) : List.length (Audit.Universal.rest w) ≤ List.length w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.read_row`

[Prueba](../../Audit/Universal/Encoding.lean#L88) · [Axiomas](../axiomas.txt#L1449) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Universal.read_row (z : Audit.Universal.Row) :
  Audit.Universal.readRow (Audit.Compiler.Data.bits z) = z
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Universal.first_pack`](Universal.md#audituniversalfirst_pack) · [`Universal.rest_pack`](Universal.md#audituniversalrest_pack)

### `Audit.Universal.pack_nonempty`

[Prueba](../../Audit/Universal/Encoding.lean#L101) · [Axiomas](../axiomas.txt#L1450) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.pack_nonempty (x y : Audit.Machine.Word) :
  List.isEmpty (Audit.Compiler.pack x y) = Bool.false
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.read_code`

[Prueba](../../Audit/Universal/Encoding.lean#L103) · [Axiomas](../axiomas.txt#L1451) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Universal.read_code (M : Audit.Machine.Program) (t : Nat) (h : List.length M ≤ t) :
  Audit.Universal.readProgram t (Audit.Universal.code M) = M
```

**Citas directas** [`Universal.first_pack`](Universal.md#audituniversalfirst_pack) · [`Universal.instr_row`](Universal.md#audituniversalinstr_row) · [`Universal.pack_nonempty`](Universal.md#audituniversalpack_nonempty) · [`Universal.read_row`](Universal.md#audituniversalread_row) · [`Universal.rest_pack`](Universal.md#audituniversalrest_pack)

### `Audit.Universal.decode_code`

[Prueba](../../Audit/Universal/Encoding.lean#L116) · [Axiomas](../axiomas.txt#L1452) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 11

```lean
Audit.Universal.decode_code (M : Audit.Machine.Program) :
  Audit.Universal.decode (Audit.Universal.code M) = M
```

**Citas directas** [`Universal.code_bound`](Universal.md#audituniversalcode_bound) · [`Universal.read_code`](Universal.md#audituniversalread_code)

### `Audit.Universal.code_injective`

[Prueba](../../Audit/Universal/Encoding.lean#L119) · [Axiomas](../axiomas.txt#L1453) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Universal.code_injective : Function.Injective Audit.Universal.code
```

**Citas directas** [`Universal.decode_code`](Universal.md#audituniversaldecode_code)

### `Audit.Universal.scan_length`

[Prueba](../../Audit/Universal/Encoding.lean#L127) · [Axiomas](../axiomas.txt#L1454) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Universal.scan_length (w : Audit.Machine.Word) (j : Nat) :
  List.length (Audit.Universal.scan w j) ≤ List.length w
```

**Citas directas** [`Universal.rest_length`](Universal.md#audituniversalrest_length)

### `Audit.Universal.scan_succ`

[Prueba](../../Audit/Universal/Encoding.lean#L132) · [Axiomas](../axiomas.txt#L1455) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.scan_succ (w : Audit.Machine.Word) (j : Nat) :
  Audit.Universal.scan w (j + 1) = Audit.Universal.scan (Audit.Universal.rest w) j
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.scan_code`

[Prueba](../../Audit/Universal/Encoding.lean#L137) · [Axiomas](../axiomas.txt#L1456) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Universal.scan_code (M : Audit.Machine.Program) (i : Nat) :
  Audit.Universal.scan (Audit.Universal.code M) i = Audit.Universal.code (List.drop i M)
```

**Citas directas** [`Universal.rest_pack`](Universal.md#audituniversalrest_pack) · [`Universal.scan_succ`](Universal.md#audituniversalscan_succ)

### `Audit.Universal.lookup_code`

[Prueba](../../Audit/Universal/Encoding.lean#L150) · [Axiomas](../axiomas.txt#L1457) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Universal.lookup_code (M : Audit.Machine.Program) (i : Nat) :
  Audit.Universal.lookup (Audit.Universal.code M) i = Audit.Universal.row (Audit.Machine.fetch M i)
```

**Citas directas** [`Universal.first_pack`](Universal.md#audituniversalfirst_pack) · [`Universal.pack_nonempty`](Universal.md#audituniversalpack_nonempty) · [`Universal.read_row`](Universal.md#audituniversalread_row) · [`Universal.scan_code`](Universal.md#audituniversalscan_code)

## [Audit/Universal/Erase.lean](../../Audit/Universal/Erase.lean)

### `Audit.Universal.size_pure`

[Prueba](../../Audit/Universal/Erase.lean#L19) · [Axiomas](../axiomas.txt#L1458) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.size_pure (c : Audit.Compiler.Cmd) : (Audit.Universal.pureCode c).size = c.size
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.addr_pure`

[Prueba](../../Audit/Universal/Erase.lean#L25) · [Axiomas](../axiomas.txt#L1459) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Universal.addr_pure (f : Option Bool → Audit.Compiler.Cmd) (pc : Nat) :
  Audit.Compiler.Cmd.addr (fun a => Audit.Universal.pureCode (f a)) pc = Audit.Compiler.Cmd.addr f pc
```

**Citas directas** [`Universal.size_pure`](Universal.md#audituniversalsize_pure)

### `Audit.Universal.test0_instr`

[Prueba](../../Audit/Universal/Erase.lean#L30) · [Axiomas](../axiomas.txt#L1460) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.test0_instr (t : Audit.Compiler.Test) (k : Option Bool → Nat) :
  (Audit.Universal.test0 t).instr k = Audit.Machine.withoutQueries (t.instr k)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.emit_pure`

[Prueba](../../Audit/Universal/Erase.lean#L33) · [Axiomas](../axiomas.txt#L1461) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Universal.emit_pure (c : Audit.Compiler.Cmd) (pc k : Nat) :
  (Audit.Universal.pureCode c).emit pc k = List.map Audit.Machine.withoutQueries (c.emit pc k)
```

**Citas directas** [`Universal.addr_pure`](Universal.md#audituniversaladdr_pure) · [`Universal.size_pure`](Universal.md#audituniversalsize_pure) · [`Universal.test0_instr`](Universal.md#audituniversaltest0_instr)

### `Audit.Universal.isolate_at`

[Prueba](../../Audit/Universal/Erase.lean#L46) · [Axiomas](../axiomas.txt#L1462) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Universal.isolate_at (pc : Nat) (D : Audit.Machine.Program) :
  Audit.Compiler.At (Audit.Universal.isolate pc D) pc D
```

**Citas directas** [`Compiler.At.right`](Compiler.md#auditcompileratright) · [`Compiler.at_self`](Compiler.md#auditcompilerat_self)

### `Audit.Universal.isolate_else`

[Prueba](../../Audit/Universal/Erase.lean#L50) · [Axiomas](../axiomas.txt#L1463) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Universal.isolate_else (pc : Nat) (D : Audit.Machine.Program) (i : Nat)
  (h : ¬(pc ≤ i ∧ i < pc + List.length D)) :
  Audit.Machine.fetch (Audit.Universal.isolate pc D) i = Audit.Machine.Instr.jump i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.isolate_prefix`

[Prueba](../../Audit/Universal/Erase.lean#L60) · [Axiomas](../axiomas.txt#L1464) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Universal.isolate_prefix (M D : Audit.Machine.Program) (pc : Nat) (O : Audit.Machine.Oracle)
  (h : Audit.Compiler.At M pc (List.map Audit.Machine.withoutQueries D)) (a : Audit.Machine.Config)
  (t : Nat) :
  ∃ u,
    u ≤ t ∧
      Audit.Machine.run M O Audit.Machine.zeros a u =
          Audit.Machine.run (Audit.Universal.isolate pc D) Audit.Machine.empty Audit.Machine.zeros a t ∧
        ∀ (i : Nat),
          i ≤ u →
            Audit.Machine.run M O Audit.Machine.zeros a i =
              Audit.Machine.run (Audit.Universal.isolate pc D) Audit.Machine.empty Audit.Machine.zeros a i
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Universal.isolate_at`](Universal.md#audituniversalisolate_at) · [`Universal.isolate_else`](Universal.md#audituniversalisolate_else)

### `Audit.Universal.isolate_run`

[Prueba](../../Audit/Universal/Erase.lean#L101) · [Axiomas](../axiomas.txt#L1465) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Universal.isolate_run (M D : Audit.Machine.Program) (pc : Nat) (O : Audit.Machine.Oracle)
  (h : Audit.Compiler.At M pc (List.map Audit.Machine.withoutQueries D)) (a : Audit.Machine.Config)
  (t : Nat) :
  ∃ u,
    u ≤ t ∧
      Audit.Machine.run M O Audit.Machine.zeros a u =
        Audit.Machine.run (Audit.Universal.isolate pc D) Audit.Machine.empty Audit.Machine.zeros a t
```

**Citas directas** [`Universal.isolate_prefix`](Universal.md#audituniversalisolate_prefix)

### `Audit.Universal.pure_exec`

[Prueba](../../Audit/Universal/Erase.lean#L107) · [Axiomas](../axiomas.txt#L1466) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 11

```lean
Audit.Universal.pure_exec {r : Audit.Compiler.Resource} {c : Audit.Compiler.Cmd}
  {a b : Audit.Compiler.Tapes} {n : Nat} (h : Audit.Compiler.Exec r Audit.Machine.empty c a b n)
  (O : Audit.Machine.Oracle) : Audit.Compiler.Exec r O (Audit.Universal.pureCode c) a b n
```

**Citas directas** [`Universal.emit_pure`](Universal.md#audituniversalemit_pure) · [`Universal.isolate_at`](Universal.md#audituniversalisolate_at) · [`Universal.isolate_prefix`](Universal.md#audituniversalisolate_prefix)

## [Audit/Universal/Read.lean](../../Audit/Universal/Read.lean)

### `Audit.Universal.can_first`

[Prueba](../../Audit/Universal/Read.lean#L9) · [Axiomas](../axiomas.txt#L1467) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 94

```lean
Audit.Universal.can_first :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Universal.firstField
```

**Citas directas** [`Compiler.Can.reverse`](Compiler.md#auditcompilercanreverse) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`QBF.can_strip`](QBF.md#auditqbfcan_strip)

### `Audit.Universal.can_rest`

[Prueba](../../Audit/Universal/Read.lean#L10) · [Axiomas](../axiomas.txt#L1468) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 91

```lean
Audit.Universal.can_rest :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Universal.rest
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`QBF.can_strip`](QBF.md#auditqbfcan_strip)

### `Audit.Universal.can_readRow`

[Prueba](../../Audit/Universal/Read.lean#L12) · [Axiomas](../axiomas.txt#L1469) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 102

```lean
Audit.Universal.can_readRow :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Universal.readRow
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Universal.can_first`](Universal.md#audituniversalcan_first) · [`Universal.can_rest`](Universal.md#audituniversalcan_rest)

### `Audit.Universal.can_scan`

[Prueba](../../Audit/Universal/Read.lean#L20) · [Axiomas](../axiomas.txt#L1470) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 102

```lean
Audit.Universal.can_scan :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun z =>
    Audit.Universal.scan z.fst z.snd
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.can_rest`](Universal.md#audituniversalcan_rest) · [`Universal.scan_length`](Universal.md#audituniversalscan_length)

### `Audit.Universal.can_lookup`

[Prueba](../../Audit/Universal/Read.lean#L25) · [Axiomas](../axiomas.txt#L1471) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 110

```lean
Audit.Universal.can_lookup :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun z =>
    Audit.Universal.lookup z.fst z.snd
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.can_first`](Universal.md#audituniversalcan_first) · [`Universal.can_readRow`](Universal.md#audituniversalcan_readrow) · [`Universal.can_scan`](Universal.md#audituniversalcan_scan)

### `Audit.Universal.can_needs`

[Prueba](../../Audit/Universal/Read.lean#L39) · [Axiomas](../axiomas.txt#L1472) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 100

```lean
Audit.Universal.can_needs :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Universal.needs
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.or`](Compiler.md#auditcompilercanor) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.stopped`](Compiler.md#auditcompilercanstopped) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Universal.uniform_request`

[Prueba](../../Audit/Universal/Read.lean#L43) · [Axiomas](../axiomas.txt#L1473) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 116

```lean
Audit.Universal.uniform_request : Audit.Universal.Uniform Audit.Universal.request
```

**Citas directas** [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.Uniform.pre`](Universal.md#audituniversaluniformpre) · [`Universal.can_needs`](Universal.md#audituniversalcan_needs) · [`Universal.conditional`](Universal.md#audituniversalconditional) · [`Universal.lift`](Universal.md#audituniversallift) · [`Universal.query`](Universal.md#audituniversalquery)

### `Audit.Universal.needs_spec`

[Prueba](../../Audit/Universal/Read.lean#L46) · [Axiomas](../axiomas.txt#L1474) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Universal.needs_spec (i : Audit.Machine.Instr) (b : Bool) (c : Audit.Machine.Config) :
  Audit.Universal.needs (Audit.Universal.row i, b, c) = (!c.out.isSome && Audit.Machine.usesOracle i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Universal.can_update`

[Prueba](../../Audit/Universal/Read.lean#L71) · [Axiomas](../axiomas.txt#L1475) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 107

```lean
Audit.Universal.can_update :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty fun z =>
    Audit.Universal.update z.fst z.snd
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.pc`](Compiler.md#auditcompilercanpc) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.stopped`](Compiler.md#auditcompilercanstopped) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.Can.y`](Compiler.md#auditcompilercany) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_running`](Compiler.md#auditcompilercan_running) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.can_stopped`](Compiler.md#auditcompilercan_stopped)

### `Audit.Universal.uniform_dispatch`

[Prueba](../../Audit/Universal/Read.lean#L94) · [Axiomas](../axiomas.txt#L1476) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 127

```lean
Audit.Universal.uniform_dispatch : Audit.Universal.Uniform Audit.Universal.dispatch
```

**Citas directas** [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Universal.Uniform.map`](Universal.md#audituniversaluniformmap) · [`Universal.Uniform.pair`](Universal.md#audituniversaluniformpair) · [`Universal.can_update`](Universal.md#audituniversalcan_update) · [`Universal.lift`](Universal.md#audituniversallift) · [`Universal.uniform_request`](Universal.md#audituniversaluniform_request)

### `Audit.Universal.dispatch_step`

[Prueba](../../Audit/Universal/Read.lean#L97) · [Axiomas](../axiomas.txt#L1477) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Universal.dispatch_step (O : Audit.Machine.Oracle) (M : Audit.Machine.Program) (b : Bool)
  (c : Audit.Machine.Config) :
  Audit.Universal.dispatch O (Audit.Universal.lookup (Audit.Universal.code M) c.pc, b, c) =
    Audit.Machine.step M O b c
```

**Citas directas** [`Universal.lookup_code`](Universal.md#audituniversallookup_code)

## [Audit/Universal/Run.lean](../../Audit/Universal/Run.lean)

### `Audit.Universal.can_instruction`

[Prueba](../../Audit/Universal/Run.lean#L21) · [Axiomas](../axiomas.txt#L1478) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 115

```lean
Audit.Universal.can_instruction :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Universal.instruction
```

**Citas directas** [`Compiler.Can.atD`](Compiler.md#auditcompilercanatd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.pc`](Compiler.md#auditcompilercanpc) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.can_lookup`](Universal.md#audituniversalcan_lookup)

### `Audit.Universal.uniform_tick`

[Prueba](../../Audit/Universal/Run.lean#L25) · [Axiomas](../axiomas.txt#L1479) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 145

```lean
Audit.Universal.uniform_tick : Audit.Universal.Uniform Audit.Universal.tick
```

**Citas directas** [`Universal.Uniform.pre`](Universal.md#audituniversaluniformpre) · [`Universal.can_instruction`](Universal.md#audituniversalcan_instruction) · [`Universal.uniform_dispatch`](Universal.md#audituniversaluniform_dispatch)

### `Audit.Universal.snapshot_step`

[Prueba](../../Audit/Universal/Run.lean#L27) · [Axiomas](../axiomas.txt#L1480) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Universal.snapshot_step (O : Audit.Machine.Oracle) (a : Audit.Universal.Job) (i : Nat) :
  Audit.Universal.snapshot O a (i + 1) = Audit.Universal.tick O (a, i, Audit.Universal.snapshot O a i)
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Universal.dispatch_step`](Universal.md#audituniversaldispatch_step)

### `Audit.Universal.snapshot_width`

[Prueba](../../Audit/Universal/Run.lean#L33) · [Axiomas](../axiomas.txt#L1481) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 16

```lean
Audit.Universal.snapshot_width (O : Audit.Machine.Oracle) (a : Audit.Universal.Job) (i : Nat) :
  Audit.Compiler.width (Audit.Universal.snapshot O a i) ≤ 2 * (Audit.Compiler.width a + i) + 7
```

**Citas directas** [`Compiler.run_pc`](Compiler.md#auditcompilerrun_pc) · [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`Machine.space_run`](General.md#auditmachinespace_run) · [`Universal.code_bound`](Universal.md#audituniversalcode_bound) · [`Universal.width_program`](Universal.md#audituniversalwidth_program)

### `Audit.Universal.can_init`

[Prueba](../../Audit/Universal/Run.lean#L47) · [Axiomas](../axiomas.txt#L1482) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 74

```lean
Audit.Universal.can_init :
  Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty Audit.Universal.init
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.can_start`](Compiler.md#auditcompilercan_start)

### `Audit.Universal.uniform_advance`

[Prueba](../../Audit/Universal/Run.lean#L50) · [Axiomas](../axiomas.txt#L1483) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 146

```lean
Audit.Universal.uniform_advance :
  Audit.Universal.Uniform fun O => Audit.Compiler.advance (Audit.Universal.tick O)
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.pred`](Compiler.md#auditcompilercanpred) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.Uniform.pair`](Universal.md#audituniversaluniformpair) · [`Universal.Uniform.pre`](Universal.md#audituniversaluniformpre) · [`Universal.lift`](Universal.md#audituniversallift) · [`Universal.uniform_tick`](Universal.md#audituniversaluniform_tick)

### `Audit.Universal.uniform_finish`

[Prueba](../../Audit/Universal/Run.lean#L56) · [Axiomas](../axiomas.txt#L1484) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 169

```lean
Audit.Universal.uniform_finish : Audit.Universal.Uniform Audit.Universal.finish
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.recursion_trace`](Compiler.md#auditcompilerrecursion_trace) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Universal.can_init`](Universal.md#audituniversalcan_init) · [`Universal.iterate`](Universal.md#audituniversaliterate) · [`Universal.snapshot_step`](Universal.md#audituniversalsnapshot_step) · [`Universal.snapshot_width`](Universal.md#audituniversalsnapshot_width) · [`Universal.uniform_advance`](Universal.md#audituniversaluniform_advance)

### `Audit.Universal.uniform_snapshot`

[Prueba](../../Audit/Universal/Run.lean#L68) · [Axiomas](../axiomas.txt#L1485) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 170

```lean
Audit.Universal.uniform_snapshot : Audit.Universal.Uniform fun O z => Audit.Universal.snapshot O z.fst z.snd
```

**Citas directas** [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Universal.Uniform.map`](Universal.md#audituniversaluniformmap) · [`Universal.uniform_finish`](Universal.md#audituniversaluniform_finish)

### `Audit.Universal.realize`

[Prueba](../../Audit/Universal/Run.lean#L73) · [Axiomas](../axiomas.txt#L1486) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Universal.realize (c : Audit.Compiler.Cmd) (b : Audit.Compiler.Bound) :
  ∃ D p,
    ∀ {α β : Type} [inst : Audit.Compiler.Data α] [inst_1 : Audit.Compiler.Data β]
      (O : Audit.Machine.Oracle) (a : α) (v : β),
      Audit.Compiler.Works Audit.Compiler.Resource.time O c a v (b.val (Audit.Compiler.width a)) →
        have y := Audit.Machine.det D O (Audit.Compiler.Data.bits a) (p.eval (Audit.Compiler.width a));
        Audit.Machine.Halts y ∧ y.x = Audit.Compiler.Data.bits v
```

**Citas directas** [`Compiler.At.head`](Compiler.md#auditcompilerathead) · [`Compiler.At.left`](Compiler.md#auditcompileratleft) · [`Compiler.At.right_emit`](Compiler.md#auditcompileratright_emit) · [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.at_self`](Compiler.md#auditcompilerat_self) · [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Universal.transducer`

[Prueba](../../Audit/Universal/Run.lean#L101) · [Axiomas](../axiomas.txt#L1487) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 14

```lean
Audit.Universal.transducer {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {f : Audit.Machine.Oracle → α → β} (h : Audit.Universal.Uniform f) :
  ∃ D p,
    ∀ (O : Audit.Machine.Oracle) (a : α),
      have y := Audit.Machine.det D O (Audit.Compiler.Data.bits a) (p.eval (Audit.Compiler.width a));
      Audit.Machine.Halts y ∧ y.x = Audit.Compiler.Data.bits (f O a)
```

**Citas directas** [`Universal.realize`](Universal.md#audituniversalrealize)

### `Audit.Universal.input_size`

[Prueba](../../Audit/Universal/Run.lean#L112) · [Axiomas](../axiomas.txt#L1488) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Universal.input_size (M : Audit.Machine.Program) (x : Audit.Machine.Word) (r : Audit.Machine.Path)
  (t : Nat) :
  List.length (Audit.Universal.input M x r t) =
    4 * List.length (Audit.Universal.code M) + 4 * List.length x + 3 * t + 5
```

**Citas directas** [`Compiler.pathPrefix_length`](Compiler.md#auditcompilerpathprefix_length) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Universal.universal_simulator`

[Prueba](../../Audit/Universal/Run.lean#L123) · [Axiomas](../axiomas.txt#L1489) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 178

```lean
Audit.Universal.universal_simulator : ∃ D p, ∀ (O : Audit.Machine.Oracle), Audit.Universal.Simulates D p O O
```

**Citas directas** [`Compiler.prefix_agrees`](Compiler.md#auditcompilerprefix_agrees) · [`Compiler.run_paths`](Compiler.md#auditcompilerrun_paths) · [`Universal.transducer`](Universal.md#audituniversaltransducer) · [`Universal.uniform_snapshot`](Universal.md#audituniversaluniform_snapshot)

## [Audit/Universal/Uniform.lean](../../Audit/Universal/Uniform.lean)

### `Audit.Universal.lift`

[Prueba](../../Audit/Universal/Uniform.lean#L16) · [Axiomas](../axiomas.txt#L1490) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 12

```lean
Audit.Universal.lift {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β] {f : α → β}
  (h : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty f) :
  Audit.Universal.Uniform fun x => f
```

**Citas directas** [`Universal.pure_exec`](Universal.md#audituniversalpure_exec)

### `Audit.Universal.query`

[Prueba](../../Audit/Universal/Uniform.lean#L20) · [Axiomas](../axiomas.txt#L1491) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 33

```lean
Audit.Universal.query : Audit.Universal.Uniform fun O w => O w
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Universal.Uniform.comp`

[Prueba](../../Audit/Universal/Uniform.lean#L28) · [Axiomas](../axiomas.txt#L1492) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 22

```lean
Audit.Universal.Uniform.comp {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {f : Audit.Machine.Oracle → α → β} {g : Audit.Machine.Oracle → β → γ}
  (hg : Audit.Universal.Uniform g) (hf : Audit.Universal.Uniform f) :
  Audit.Universal.Uniform fun O x => g O (f O x)
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Compiler.Works.seq`](Compiler.md#auditcompilerworksseq) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken)

### `Audit.Universal.Uniform.map`

[Prueba](../../Audit/Universal/Uniform.lean#L35) · [Axiomas](../axiomas.txt#L1493) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 32

```lean
Audit.Universal.Uniform.map {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {f : Audit.Machine.Oracle → α → β} {g : β → γ} (hf : Audit.Universal.Uniform f)
  (hg : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty g) :
  Audit.Universal.Uniform fun O x => g (f O x)
```

**Citas directas** [`Universal.Uniform.comp`](Universal.md#audituniversaluniformcomp) · [`Universal.lift`](Universal.md#audituniversallift)

### `Audit.Universal.Uniform.pre`

[Prueba](../../Audit/Universal/Uniform.lean#L39) · [Axiomas](../axiomas.txt#L1494) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 32

```lean
Audit.Universal.Uniform.pre {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {f : α → β} {g : Audit.Machine.Oracle → β → γ} (hg : Audit.Universal.Uniform g)
  (hf : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty f) :
  Audit.Universal.Uniform fun O x => g O (f x)
```

**Citas directas** [`Universal.Uniform.comp`](Universal.md#audituniversaluniformcomp) · [`Universal.lift`](Universal.md#audituniversallift)

### `Audit.Universal.Uniform.pair`

[Prueba](../../Audit/Universal/Uniform.lean#L43) · [Axiomas](../axiomas.txt#L1495) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 53

```lean
Audit.Universal.Uniform.pair {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {f : Audit.Machine.Oracle → α → β} {g : Audit.Machine.Oracle → α → γ}
  (hf : Audit.Universal.Uniform f) (hg : Audit.Universal.Uniform g) :
  Audit.Universal.Uniform fun O a => (f O a, g O a)
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Compiler.Works.pair`](Compiler.md#auditcompilerworkspair) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken)

### `Audit.Universal.select`

[Prueba](../../Audit/Universal/Uniform.lean#L60) · [Axiomas](../axiomas.txt#L1496) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 29

```lean
Audit.Universal.select {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {f g : Audit.Machine.Oracle → α → β} (hf : Audit.Universal.Uniform f) (hg : Audit.Universal.Uniform g) :
  Audit.Universal.Uniform fun O z => if z.fst = Bool.true then f O z.snd else g O z.snd
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.select_exec`](Compiler.md#auditcompilerselect_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Universal.conditional`

[Prueba](../../Audit/Universal/Uniform.lean#L76) · [Axiomas](../axiomas.txt#L1497) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 73

```lean
Audit.Universal.conditional {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β] {test : α → Bool}
  {f g : Audit.Machine.Oracle → α → β}
  (ht : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty test)
  (hf : Audit.Universal.Uniform f) (hg : Audit.Universal.Uniform g) :
  Audit.Universal.Uniform fun O a => if test a = Bool.true then f O a else g O a
```

**Citas directas** [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Universal.Uniform.pre`](Universal.md#audituniversaluniformpre) · [`Universal.select`](Universal.md#audituniversalselect)

### `Audit.Universal.iterate`

[Prueba](../../Audit/Universal/Uniform.lean#L81) · [Axiomas](../axiomas.txt#L1498) · Parámetros externos 14 · De prueba 4 · Teoremas en el cierre 80

```lean
Audit.Universal.iterate {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β] {init : α → β}
  {test : β → Bool} {step : Audit.Machine.Oracle → β → β} {finish : Audit.Machine.Oracle → α → β}
  (hi : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty init)
  (ht : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty test)
  (hs : Audit.Universal.Uniform step) (size time : Audit.Compiler.Bound)
  (h :
    ∀ (O : Audit.Machine.Oracle) (a : α),
      ∃ n,
        n ≤ time.val (Audit.Compiler.width a) ∧
          Audit.Compiler.Trace test (step O) (size.val (Audit.Compiler.width a)) (init a) (finish O a) n) :
  Audit.Universal.Uniform finish
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.loop_exec`](Compiler.md#auditcompilerloop_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Universal.Uniform.map`](Universal.md#audituniversaluniformmap) · [`Universal.conditional`](Universal.md#audituniversalconditional) · [`Universal.lift`](Universal.md#audituniversallift)
