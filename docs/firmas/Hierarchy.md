# Firmas de Hierarchy

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Hierarchy/Classes.lean](../../Audit/Hierarchy/Classes.lean)

### `Audit.Hierarchy.initial_bound`

[Prueba](../../Audit/Hierarchy/Classes.lean#L31) · [Axiomas](../axiomas.txt#L476) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hierarchy.initial_bound {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd} {x : Audit.Machine.Word}
  {y b : Nat} (h : Audit.Compiler.Works Audit.Compiler.Resource.space O c x y b) : List.length x ≤ b
```

**Citas directas** [`Compiler.at_self`](Compiler.md#auditcompilerat_self)

### `Audit.Hierarchy.constructible_size`

[Prueba](../../Audit/Hierarchy/Classes.lean#L36) · [Axiomas](../axiomas.txt#L477) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Hierarchy.constructible_size {T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.Constructible T) :
  ∃ k, ∀ (n : Nat), n ≤ k * (T n + 1)
```

**Citas directas** [`Hierarchy.initial_bound`](Hierarchy.md#audithierarchyinitial_bound)

### `Audit.Hierarchy.Constructible.grows`

[Prueba](../../Audit/Hierarchy/Classes.lean#L41) · [Axiomas](../axiomas.txt#L478) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Hierarchy.Constructible.grows {T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.Constructible T)
  (b : Nat) : ∃ N, ∀ (n : Nat), n ≥ N → b ≤ T n
```

**Citas directas** [`Hierarchy.constructible_size`](Hierarchy.md#audithierarchyconstructible_size)

### `Audit.Hierarchy.LittleO.with_constant`

[Prueba](../../Audit/Hierarchy/Classes.lean#L47) · [Axiomas](../axiomas.txt#L479) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Hierarchy.LittleO.with_constant {S T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.LittleO S T)
  (ht : Audit.Hierarchy.Constructible T) (c b : Nat) : ∃ N, ∀ (n : Nat), n ≥ N → c * S n + b ≤ T n
```

**Citas directas** [`Hierarchy.Constructible.grows`](Hierarchy.md#audithierarchyconstructiblegrows)

### `Audit.Hierarchy.small_prefix`

[Prueba](../../Audit/Hierarchy/Classes.lean#L57) · [Axiomas](../axiomas.txt#L480) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.small_prefix (S : Audit.Hierarchy.Rate) (N : Nat) : ∃ m, ∀ (n : Nat), n < N → S n ≤ m
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.inclusion`

[Prueba](../../Audit/Hierarchy/Classes.lean#L67) · [Axiomas](../axiomas.txt#L481) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hierarchy.inclusion {S T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.LittleO S T)
  (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Hierarchy.DSPACE O S) (Audit.Hierarchy.DSPACE O T)
```

**Citas directas** [`Hierarchy.small_prefix`](Hierarchy.md#audithierarchysmall_prefix)

### `Audit.Hierarchy.pure_space`

[Prueba](../../Audit/Hierarchy/Classes.lean#L79) · [Axiomas](../axiomas.txt#L482) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 12

```lean
Audit.Hierarchy.pure_space (O : Audit.Machine.Oracle) {c : Audit.Compiler.Cmd} {x : Audit.Machine.Word}
  {y b : Nat} (h : Audit.Compiler.Works Audit.Compiler.Resource.space Audit.Machine.empty c x y b) :
  Audit.Compiler.Works Audit.Compiler.Resource.space O (Audit.Universal.pureCode c) x y b
```

**Citas directas** [`Universal.pure_exec`](Universal.md#audituniversalpure_exec)

### `Audit.Hierarchy.space_decider`

[Prueba](../../Audit/Hierarchy/Classes.lean#L84) · [Axiomas](../axiomas.txt#L483) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 68

```lean
Audit.Hierarchy.space_decider {T : Audit.Hierarchy.Rate} {O : Audit.Machine.Oracle}
  (ht : Audit.Hierarchy.Constructible T) {f : Audit.Hierarchy.Input → Bool}
  (hf : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.DSPACE O T fun x => f (x, T (List.length x)) = Bool.true
```

**Citas directas** [`Compiler.Works.from_time`](Compiler.md#auditcompilerworksfrom_time) · [`Compiler.Works.seq`](Compiler.md#auditcompilerworksseq) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.decision_moves`](Compiler.md#auditcompilerdecision_moves) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`Hierarchy.initial_bound`](Hierarchy.md#audithierarchyinitial_bound) · [`Hierarchy.pair_space`](Hierarchy.md#audithierarchypair_space) · [`Hierarchy.pure_space`](Hierarchy.md#audithierarchypure_space) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt) · [`Machine.run_stable`](General.md#auditmachinerun_stable)

## [Audit/Hierarchy/Cycle.lean](../../Audit/Hierarchy/Cycle.lean)

### `Audit.Hierarchy.linear_next`

[Prueba](../../Audit/Hierarchy/Cycle.lean#L25) · [Axiomas](../axiomas.txt#L484) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 127

```lean
Audit.Hierarchy.linear_next (O : Audit.Machine.Oracle) :
  Audit.Hierarchy.Linear O fun z => Audit.Hierarchy.next O z.fst z.snd
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.le`](Hierarchy.md#audithierarchylinearle) · [`Hierarchy.Linear.length`](Hierarchy.md#audithierarchylinearlength) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.pc`](Hierarchy.md#audithierarchylinearpc) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.lin_bits`](Hierarchy.md#audithierarchylin_bits) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_dispatch`](Hierarchy.md#audithierarchylin_dispatch) · [`Hierarchy.lin_first`](Hierarchy.md#audithierarchylin_first) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_lookup`](Hierarchy.md#audithierarchylin_lookup) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.bounded_trajectory`

[Prueba](../../Audit/Hierarchy/Cycle.lean#L33) · [Axiomas](../axiomas.txt#L485) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 130

```lean
Audit.Hierarchy.bounded_trajectory (O : Audit.Machine.Oracle) :
  ∃ k,
    ∀ (a : Audit.Hierarchy.Input) (n : Nat),
      Audit.Compiler.width (Audit.Hierarchy.trajectory O a n) ≤ k * (Audit.Compiler.width a + 1)
```

**Citas directas** [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.Linear.output`](Hierarchy.md#audithierarchylinearoutput) · [`Hierarchy.linear_next`](Hierarchy.md#audithierarchylinear_next)

### `Audit.Hierarchy.repeat_config`

[Prueba](../../Audit/Hierarchy/Cycle.lean#L55) · [Axiomas](../axiomas.txt#L486) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Hierarchy.repeat_config {f : Nat → Audit.Machine.Config} {N : Nat}
  (h : ∀ (n : Nat), Audit.Compiler.width (f n) ≤ N) : ∃ i j, i < j ∧ f i = f j
```

**Citas directas** [`Hardness.mem_shortWords`](Hardness.md#audithardnessmem_shortwords) · [`Universal.config_injective`](Universal.md#audituniversalconfig_injective)

### `Audit.Hierarchy.meet_at`

[Prueba](../../Audit/Hierarchy/Cycle.lean#L77) · [Axiomas](../axiomas.txt#L487) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.meet_at {α : Type} (f : Nat → α) (s : α → α) (step : ∀ (n : Nat), f (n + 1) = s (f n))
  {i j : Nat} (h : i < j) (he : f i = f j) : ∃ n, f n = f (2 * n + 1)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.trajectory_meets`

[Prueba](../../Audit/Hierarchy/Cycle.lean#L99) · [Axiomas](../axiomas.txt#L488) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 140

```lean
Audit.Hierarchy.trajectory_meets (O : Audit.Machine.Oracle) (a : Audit.Hierarchy.Input) :
  ∃ n, Audit.Hierarchy.trajectory O a n = Audit.Hierarchy.trajectory O a (2 * n + 1)
```

**Citas directas** [`Hierarchy.bounded_trajectory`](Hierarchy.md#audithierarchybounded_trajectory) · [`Hierarchy.meet_at`](Hierarchy.md#audithierarchymeet_at) · [`Hierarchy.repeat_config`](Hierarchy.md#audithierarchyrepeat_config)

## [Audit/Hierarchy/Detector.lean](../../Audit/Hierarchy/Detector.lean)

### `Audit.Hierarchy.linear_init`

[Prueba](../../Audit/Hierarchy/Detector.lean#L19) · [Axiomas](../axiomas.txt#L489) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 129

```lean
Audit.Hierarchy.linear_init (O : Audit.Machine.Oracle) :
  Audit.Hierarchy.Linear O fun a => Audit.Hierarchy.state O a 0
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_start`](Hierarchy.md#audithierarchylin_start) · [`Hierarchy.linear_next`](Hierarchy.md#audithierarchylinear_next)

### `Audit.Hierarchy.linear_check`

[Prueba](../../Audit/Hierarchy/Detector.lean#L23) · [Axiomas](../axiomas.txt#L490) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 91

```lean
Audit.Hierarchy.linear_check (O : Audit.Machine.Oracle) : Audit.Hierarchy.Linear O Audit.Hierarchy.checking
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.lin_bits`](Hierarchy.md#audithierarchylin_bits) · [`Hierarchy.lin_eq`](Hierarchy.md#audithierarchylin_eq) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.linear_move`

[Prueba](../../Audit/Hierarchy/Detector.lean#L26) · [Axiomas](../axiomas.txt#L491) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 128

```lean
Audit.Hierarchy.linear_move (O : Audit.Machine.Oracle) :
  Audit.Hierarchy.Linear O (Audit.Hierarchy.moveBoth O)
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd) · [`Hierarchy.linear_next`](Hierarchy.md#audithierarchylinear_next)

### `Audit.Hierarchy.check_spec`

[Prueba](../../Audit/Hierarchy/Detector.lean#L34) · [Axiomas](../axiomas.txt#L492) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Hierarchy.check_spec (O : Audit.Machine.Oracle) (a : Audit.Hierarchy.Input) (n : Nat) :
  Audit.Hierarchy.checking (Audit.Hierarchy.state O a n) = Bool.false ↔
    Audit.Hierarchy.trajectory O a n = Audit.Hierarchy.trajectory O a (2 * n + 1)
```

**Citas directas** [`Universal.config_injective`](Universal.md#audituniversalconfig_injective)

### `Audit.Hierarchy.move_spec`

[Prueba](../../Audit/Hierarchy/Detector.lean#L39) · [Axiomas](../axiomas.txt#L493) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.move_spec (O : Audit.Machine.Oracle) (a : Audit.Hierarchy.Input) (n : Nat) :
  Audit.Hierarchy.moveBoth O (Audit.Hierarchy.state O a n) = Audit.Hierarchy.state O a (n + 1)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.state_bound`

[Prueba](../../Audit/Hierarchy/Detector.lean#L45) · [Axiomas](../axiomas.txt#L494) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 131

```lean
Audit.Hierarchy.state_bound (O : Audit.Machine.Oracle) :
  ∃ K,
    ∀ (a : Audit.Hierarchy.Input) (n : Nat),
      Audit.Compiler.width (Audit.Hierarchy.state O a n) ≤ K * (Audit.Compiler.width a + 1)
```

**Citas directas** [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.bounded_trajectory`](Hierarchy.md#audithierarchybounded_trajectory)

### `Audit.Hierarchy.stop_trace`

[Prueba](../../Audit/Hierarchy/Detector.lean#L55) · [Axiomas](../axiomas.txt#L495) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.Hierarchy.stop_trace (O : Audit.Machine.Oracle) (a : Audit.Hierarchy.Input) (N : Nat)
  (hsize : ∀ (n : Nat), Audit.Compiler.width (Audit.Hierarchy.state O a n) ≤ N) (i d : Nat)
  (h : Audit.Hierarchy.checking (Audit.Hierarchy.state O a (i + d)) = Bool.false) :
  ∃ t j,
    Audit.Compiler.Trace Audit.Hierarchy.checking (Audit.Hierarchy.moveBoth O) N
        (Audit.Hierarchy.state O a i) (Audit.Hierarchy.state O a j) t ∧
      Audit.Hierarchy.trajectory O a j = Audit.Hierarchy.trajectory O a (2 * j + 1)
```

**Citas directas** [`Hierarchy.check_spec`](Hierarchy.md#audithierarchycheck_spec) · [`Hierarchy.move_spec`](Hierarchy.md#audithierarchymove_spec)

### `Audit.Hierarchy.detector`

[Prueba](../../Audit/Hierarchy/Detector.lean#L70) · [Axiomas](../axiomas.txt#L496) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 152

```lean
Audit.Hierarchy.detector (O : Audit.Machine.Oracle) :
  ∃ f,
    Audit.Hierarchy.Linear O f ∧
      ∀ (a : Audit.Hierarchy.Input),
        ∃ i,
          f a = Audit.Hierarchy.state O a i ∧
            Audit.Hierarchy.trajectory O a i = Audit.Hierarchy.trajectory O a (2 * i + 1)
```

**Citas directas** [`Hierarchy.Linear.loop`](Hierarchy.md#audithierarchylinearloop) · [`Hierarchy.check_spec`](Hierarchy.md#audithierarchycheck_spec) · [`Hierarchy.linear_check`](Hierarchy.md#audithierarchylinear_check) · [`Hierarchy.linear_init`](Hierarchy.md#audithierarchylinear_init) · [`Hierarchy.linear_move`](Hierarchy.md#audithierarchylinear_move) · [`Hierarchy.state_bound`](Hierarchy.md#audithierarchystate_bound) · [`Hierarchy.stop_trace`](Hierarchy.md#audithierarchystop_trace) · [`Hierarchy.trajectory_meets`](Hierarchy.md#audithierarchytrajectory_meets)

### `Audit.Hierarchy.simulates`

[Prueba](../../Audit/Hierarchy/Detector.lean#L87) · [Axiomas](../axiomas.txt#L497) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 12

```lean
Audit.Hierarchy.simulates {M : Audit.Machine.Program} {O : Audit.Machine.Oracle} {x : Audit.Machine.Word}
  {n : Nat} (hx : Audit.Universal.firstField x = Audit.Universal.code M)
  (hs : ∀ (t : Nat), Audit.Compiler.width (Audit.Machine.det M O x t) ≤ n) (t : Nat) :
  Audit.Hierarchy.trajectory O (x, n) t = Audit.Machine.det M O x t
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Universal.dispatch_step`](Universal.md#audituniversaldispatch_step)

### `Audit.Hierarchy.complement`

[Prueba](../../Audit/Hierarchy/Detector.lean#L96) · [Axiomas](../axiomas.txt#L498) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 167

```lean
Audit.Hierarchy.complement (O : Audit.Machine.Oracle) :
  ∃ f,
    Audit.Hierarchy.Linear O f ∧
      ∀ (M : Audit.Machine.Program) (x : Audit.Machine.Word) (n : Nat),
        Audit.Universal.firstField x = Audit.Universal.code M →
          (∃ t, Audit.Machine.Halts (Audit.Machine.det M O x t)) →
            (∀ (t : Nat), Audit.Compiler.width (Audit.Machine.det M O x t) ≤ n) →
              (f (x, n) = Bool.true ↔ ¬Audit.Machine.Accepts M O x)
```

**Citas directas** [`Hardness.cycle_halts`](Hardness.md#audithardnesscycle_halts) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.result`](Hierarchy.md#audithierarchylinearresult) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.detector`](Hierarchy.md#audithierarchydetector) · [`Hierarchy.simulates`](Hierarchy.md#audithierarchysimulates) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt)

## [Audit/Hierarchy/Examples.lean](../../Audit/Hierarchy/Examples.lean)

### `Audit.Hierarchy.to_square`

[Prueba](../../Audit/Hierarchy/Examples.lean#L13) · [Axiomas](../axiomas.txt#L499) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.to_square (n : Nat) : n ≤ Audit.Hierarchy.square n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.linear_constructible`

[Prueba](../../Audit/Hierarchy/Examples.lean#L18) · [Axiomas](../axiomas.txt#L500) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 89

```lean
Audit.Hierarchy.linear_constructible : Audit.Hierarchy.Constructible fun n => n
```

**Citas directas** [`Hierarchy.lin_length`](Hierarchy.md#audithierarchylin_length)

### `Audit.Hierarchy.square_trace`

[Prueba](../../Audit/Hierarchy/Examples.lean#L25) · [Axiomas](../axiomas.txt#L501) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Hierarchy.square_trace (n i j : Nat) (h : i + j = n) :
  Audit.Compiler.Trace Audit.Hierarchy.more Audit.Hierarchy.accumulate (5 * (Audit.Hierarchy.square n + 1))
    (n, i, n * j) (n, 0, Audit.Hierarchy.square n) i
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.to_square`](Hierarchy.md#audithierarchyto_square)

### `Audit.Hierarchy.square_constructible`

[Prueba](../../Audit/Hierarchy/Examples.lean#L48) · [Axiomas](../axiomas.txt#L502) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 98

```lean
Audit.Hierarchy.square_constructible : Audit.Hierarchy.Constructible Audit.Hierarchy.square
```

**Citas directas** [`Compiler.Works.seq`](Compiler.md#auditcompilerworksseq) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.Linear.add`](Hierarchy.md#audithierarchylinearadd) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.isZero`](Hierarchy.md#audithierarchylineariszero) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.pred`](Hierarchy.md#audithierarchylinearpred) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.bounded_loop`](Hierarchy.md#audithierarchybounded_loop) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_length`](Hierarchy.md#audithierarchylin_length) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd) · [`Hierarchy.square_trace`](Hierarchy.md#audithierarchysquare_trace) · [`Hierarchy.to_square`](Hierarchy.md#audithierarchyto_square)

### `Audit.Hierarchy.linear_little_square`

[Prueba](../../Audit/Hierarchy/Examples.lean#L65) · [Axiomas](../axiomas.txt#L503) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.linear_little_square : Audit.Hierarchy.LittleO (fun n => n) Audit.Hierarchy.square
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.linear_vs_square`

[Prueba](../../Audit/Hierarchy/Examples.lean#L68) · [Axiomas](../axiomas.txt#L504) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 199

```lean
Audit.Hierarchy.linear_vs_square (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Hierarchy.DSPACE O fun n => n)
      (Audit.Hierarchy.DSPACE O Audit.Hierarchy.square) ∧
    (Audit.Hierarchy.DSPACE O fun n => n) ≠ Audit.Hierarchy.DSPACE O Audit.Hierarchy.square
```

**Citas directas** [`Hierarchy.linear_little_square`](Hierarchy.md#audithierarchylinear_little_square) · [`Hierarchy.space_hierarchy`](Hierarchy.md#audithierarchyspace_hierarchy) · [`Hierarchy.square_constructible`](Hierarchy.md#audithierarchysquare_constructible)

### `Audit.Hierarchy.no_input_room`

[Prueba](../../Audit/Hierarchy/Examples.lean#L73) · [Axiomas](../axiomas.txt#L505) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hierarchy.no_input_room {S : Audit.Hierarchy.Rate} (h : ∀ (k : Nat), ∃ n, k * (S n + 1) < n)
  (O : Audit.Machine.Oracle) : Audit.Hierarchy.DSPACE O S = fun x => False
```

**Citas directas** [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Hierarchy.sublinear`

[Prueba](../../Audit/Hierarchy/Examples.lean#L85) · [Axiomas](../axiomas.txt#L506) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Hierarchy.sublinear (O : Audit.Machine.Oracle) :
  Audit.Hierarchy.LittleO (fun x => 1) Nat.sqrt ∧
    (Audit.Hierarchy.DSPACE O fun x => 1) = Audit.Hierarchy.DSPACE O Nat.sqrt ∧
      ¬Audit.Hierarchy.Constructible Nat.sqrt
```

**Citas directas** [`Hierarchy.constructible_size`](Hierarchy.md#audithierarchyconstructible_size) · [`Hierarchy.no_input_room`](Hierarchy.md#audithierarchyno_input_room) · [`Separation.sqrt_pair`](Separation.md#auditseparationsqrt_pair)

### `Audit.Hierarchy.pspace_union`

[Prueba](../../Audit/Hierarchy/Examples.lean#L110) · [Axiomas](../axiomas.txt#L507) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.pspace_union (O : Audit.Machine.Oracle) (L : Audit.Machine.Language) :
  Audit.Machine.PSPACEWith O L ↔ ∃ p, Audit.Hierarchy.DSPACE O p.eval L
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Hierarchy/Linear.lean](../../Audit/Hierarchy/Linear.lean)

### `Audit.Hierarchy.fromTime`

[Prueba](../../Audit/Hierarchy/Linear.lean#L14) · [Axiomas](../axiomas.txt#L508) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 11

```lean
Audit.Hierarchy.fromTime {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {f : α → β} (c : Audit.Compiler.Cmd) (k : Nat)
  (h :
    ∀ (a : α),
      Audit.Compiler.Works Audit.Compiler.Resource.time O c a (f a) (k * (Audit.Compiler.width a + 1))) :
  Audit.Hierarchy.Linear O f
```

**Citas directas** [`Compiler.Works.from_time`](Compiler.md#auditcompilerworksfrom_time) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken)

### `Audit.Hierarchy.Linear.output`

[Prueba](../../Audit/Hierarchy/Linear.lean#L18) · [Axiomas](../axiomas.txt#L509) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Hierarchy.Linear.output {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {f : α → β} (h : Audit.Hierarchy.Linear O f) :
  ∃ k, ∀ (a : α), Audit.Compiler.width (f a) ≤ k * (Audit.Compiler.width a + 1)
```

**Citas directas** [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput)

### `Audit.Hierarchy.Linear.comp`

[Prueba](../../Audit/Hierarchy/Linear.lean#L23) · [Axiomas](../axiomas.txt#L510) · Parámetros externos 11 · De prueba 2 · Teoremas en el cierre 17

```lean
Audit.Hierarchy.Linear.comp {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {O : Audit.Machine.Oracle} {f : α → β} {g : β → γ}
  (hg : Audit.Hierarchy.Linear O g) (hf : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => g (f a)
```

**Citas directas** [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Compiler.Works.seq`](Compiler.md#auditcompilerworksseq) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken)

### `Audit.Hierarchy.Linear.pair`

[Prueba](../../Audit/Hierarchy/Linear.lean#L31) · [Axiomas](../axiomas.txt#L511) · Parámetros externos 11 · De prueba 2 · Teoremas en el cierre 47

```lean
Audit.Hierarchy.Linear.pair {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {O : Audit.Machine.Oracle} {f : α → β} {g : α → γ}
  (hf : Audit.Hierarchy.Linear O f) (hg : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun a => (f a, g a)
```

**Citas directas** [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Hierarchy.pair_space`](Hierarchy.md#audithierarchypair_space)

### `Audit.Hierarchy.Linear.congr`

[Prueba](../../Audit/Hierarchy/Linear.lean#L39) · [Axiomas](../axiomas.txt#L512) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.Linear.congr {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {f g : α → β} (h : Audit.Hierarchy.Linear O f) (he : ∀ (x : α), f x = g x) :
  Audit.Hierarchy.Linear O g
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.Linear.recode`

[Prueba](../../Audit/Hierarchy/Linear.lean#L42) · [Axiomas](../axiomas.txt#L513) · Parámetros externos 15 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.Linear.recode {α β γ δ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] [Audit.Compiler.Data δ] {O : Audit.Machine.Oracle} {f : α → β}
  (h : Audit.Hierarchy.Linear O f) {i : γ → α} {g : γ → δ}
  (hi : ∀ (x : γ), Audit.Compiler.Data.bits (i x) = Audit.Compiler.Data.bits x)
  (ho : ∀ (x : γ), Audit.Compiler.Data.bits (f (i x)) = Audit.Compiler.Data.bits (g x)) :
  Audit.Hierarchy.Linear O g
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.lin_id`

[Prueba](../../Audit/Hierarchy/Linear.lean#L52) · [Axiomas](../axiomas.txt#L514) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 15

```lean
Audit.Hierarchy.lin_id {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O fun a => a
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.lin_bits`

[Prueba](../../Audit/Hierarchy/Linear.lean#L56) · [Axiomas](../axiomas.txt#L515) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Hierarchy.lin_bits {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O fun x => Audit.Compiler.Data.bits x
```

**Citas directas** [`Hierarchy.Linear.recode`](Hierarchy.md#audithierarchylinearrecode) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id)

### `Audit.Hierarchy.Linear.decode`

[Prueba](../../Audit/Hierarchy/Linear.lean#L59) · [Axiomas](../axiomas.txt#L516) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Hierarchy.Linear.decode {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} {g : α → β} (h : Audit.Hierarchy.Linear O f)
  (he : ∀ (a : α), f a = Audit.Compiler.Data.bits (g a)) : Audit.Hierarchy.Linear O g
```

**Citas directas** [`Hierarchy.Linear.recode`](Hierarchy.md#audithierarchylinearrecode)

### `Audit.Hierarchy.lin_const`

[Prueba](../../Audit/Hierarchy/Linear.lean#L63) · [Axiomas](../axiomas.txt#L517) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Hierarchy.lin_const {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} (b : β) : Audit.Hierarchy.Linear O fun x => b
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.writeWord_exec`](Compiler.md#auditcompilerwriteword_exec) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.lin_fst`

[Prueba](../../Audit/Hierarchy/Linear.lean#L70) · [Axiomas](../axiomas.txt#L518) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Hierarchy.lin_fst {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O fun z => z.fst
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.first_exec`](Compiler.md#auditcompilerfirst_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.lin_snd`

[Prueba](../../Audit/Hierarchy/Linear.lean#L78) · [Axiomas](../axiomas.txt#L519) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 33

```lean
Audit.Hierarchy.lin_snd {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O fun z => z.snd
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.discard_exec`](Compiler.md#auditcompilerdiscard_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.Linear.fst`

[Prueba](../../Audit/Hierarchy/Linear.lean#L87) · [Axiomas](../axiomas.txt#L520) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 49

```lean
Audit.Hierarchy.Linear.fst {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {O : Audit.Machine.Oracle} {f : α → β × γ} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).fst
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst)

### `Audit.Hierarchy.Linear.snd`

[Prueba](../../Audit/Hierarchy/Linear.lean#L90) · [Axiomas](../axiomas.txt#L521) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 39

```lean
Audit.Hierarchy.Linear.snd {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {O : Audit.Machine.Oracle} {f : α → β × γ} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).snd
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.lin_select`

[Prueba](../../Audit/Hierarchy/Linear.lean#L93) · [Axiomas](../axiomas.txt#L522) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 26

```lean
Audit.Hierarchy.lin_select {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {g h : α → β} (hg : Audit.Hierarchy.Linear O g)
  (hh : Audit.Hierarchy.Linear O h) :
  Audit.Hierarchy.Linear O fun z => if z.fst = Bool.true then g z.snd else h z.snd
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.select_exec`](Compiler.md#auditcompilerselect_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Hierarchy.Linear.cond`

[Prueba](../../Audit/Hierarchy/Linear.lean#L111) · [Axiomas](../axiomas.txt#L523) · Parámetros externos 11 · De prueba 3 · Teoremas en el cierre 57

```lean
Audit.Hierarchy.Linear.cond {β γ : Type} [Audit.Compiler.Data β] [Audit.Compiler.Data γ]
  {O : Audit.Machine.Oracle} {f : γ → Bool} {g h : γ → β} (hf : Audit.Hierarchy.Linear O f)
  (hg : Audit.Hierarchy.Linear O g) (hh : Audit.Hierarchy.Linear O h) :
  Audit.Hierarchy.Linear O fun x => if f x = Bool.true then g x else h x
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_select`](Hierarchy.md#audithierarchylin_select)

### `Audit.Hierarchy.Linear.not`

[Prueba](../../Audit/Hierarchy/Linear.lean#L115) · [Axiomas](../axiomas.txt#L524) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 62

```lean
Audit.Hierarchy.Linear.not {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f : α → Bool}
  (h : Audit.Hierarchy.Linear O f) : Audit.Hierarchy.Linear O fun x => !f x
```

**Citas directas** [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const)

### `Audit.Hierarchy.Linear.and`

[Prueba](../../Audit/Hierarchy/Linear.lean#L118) · [Axiomas](../axiomas.txt#L525) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 62

```lean
Audit.Hierarchy.Linear.and {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Bool}
  (h : Audit.Hierarchy.Linear O f) (k : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun x => f x && g x
```

**Citas directas** [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const)

### `Audit.Hierarchy.Linear.or`

[Prueba](../../Audit/Hierarchy/Linear.lean#L122) · [Axiomas](../axiomas.txt#L526) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 62

```lean
Audit.Hierarchy.Linear.or {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Bool}
  (h : Audit.Hierarchy.Linear O f) (k : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun x => f x || g x
```

**Citas directas** [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const)

## [Audit/Hierarchy/Loop.lean](../../Audit/Hierarchy/Loop.lean)

### `Audit.Hierarchy.lin_cons`

[Prueba](../../Audit/Hierarchy/Loop.lean#L9) · [Axiomas](../axiomas.txt#L527) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 15

```lean
Audit.Hierarchy.lin_cons {O : Audit.Machine.Oracle} (b : Bool) : Audit.Hierarchy.Linear O fun w => b :: w
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.Linear.cons`

[Prueba](../../Audit/Hierarchy/Loop.lean#L13) · [Axiomas](../axiomas.txt#L528) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 60

```lean
Audit.Hierarchy.Linear.cons {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f : α → Bool}
  {g : α → Audit.Machine.Word} (h : Audit.Hierarchy.Linear O f) (k : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun x => f x :: g x
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.lin_cons`](Hierarchy.md#audithierarchylin_cons)

### `Audit.Hierarchy.lin_tail`

[Prueba](../../Audit/Hierarchy/Loop.lean#L18) · [Axiomas](../axiomas.txt#L529) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 29

```lean
Audit.Hierarchy.lin_tail {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O fun w => List.tail w
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.popX_exec`](Compiler.md#auditcompilerpopx_exec) · [`Compiler.popX_nil`](Compiler.md#auditcompilerpopx_nil) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.lin_head`

[Prueba](../../Audit/Hierarchy/Loop.lean#L25) · [Axiomas](../axiomas.txt#L530) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Hierarchy.lin_head {O : Audit.Machine.Oracle} (f : Option Bool → Bool) :
  Audit.Hierarchy.Linear O fun w => f (List.head? w)
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.popX_exec`](Compiler.md#auditcompilerpopx_exec) · [`Compiler.popX_nil`](Compiler.md#auditcompilerpopx_nil) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.Linear.tail`

[Prueba](../../Audit/Hierarchy/Loop.lean#L35) · [Axiomas](../axiomas.txt#L531) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 35

```lean
Audit.Hierarchy.Linear.tail {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Word} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun x => List.tail (f x)
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.lin_tail`](Hierarchy.md#audithierarchylin_tail)

### `Audit.Hierarchy.Linear.head`

[Prueba](../../Audit/Hierarchy/Loop.lean#L38) · [Axiomas](../axiomas.txt#L532) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 41

```lean
Audit.Hierarchy.Linear.head {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Word} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun x => List.headD (f x) Bool.false
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.lin_head`](Hierarchy.md#audithierarchylin_head)

### `Audit.Hierarchy.Linear.isEmpty`

[Prueba](../../Audit/Hierarchy/Loop.lean#L42) · [Axiomas](../axiomas.txt#L533) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 41

```lean
Audit.Hierarchy.Linear.isEmpty {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Word} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun x => List.isEmpty (f x)
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.lin_head`](Hierarchy.md#audithierarchylin_head)

### `Audit.Hierarchy.lin_query`

[Prueba](../../Audit/Hierarchy/Loop.lean#L45) · [Axiomas](../axiomas.txt#L534) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 33

```lean
Audit.Hierarchy.lin_query {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O O
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Hierarchy.fromTime`](Hierarchy.md#audithierarchyfromtime)

### `Audit.Hierarchy.Linear.succ`

[Prueba](../../Audit/Hierarchy/Loop.lean#L55) · [Axiomas](../axiomas.txt#L535) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 31

```lean
Audit.Hierarchy.Linear.succ {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f : α → Nat}
  (h : Audit.Hierarchy.Linear O f) : Audit.Hierarchy.Linear O fun x => f x + 1
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.decode`](Hierarchy.md#audithierarchylineardecode) · [`Hierarchy.lin_bits`](Hierarchy.md#audithierarchylin_bits) · [`Hierarchy.lin_cons`](Hierarchy.md#audithierarchylin_cons)

### `Audit.Hierarchy.Linear.pred`

[Prueba](../../Audit/Hierarchy/Loop.lean#L58) · [Axiomas](../axiomas.txt#L536) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 40

```lean
Audit.Hierarchy.Linear.pred {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f : α → Nat}
  (h : Audit.Hierarchy.Linear O f) : Audit.Hierarchy.Linear O fun x => f x - 1
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.decode`](Hierarchy.md#audithierarchylineardecode) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.lin_bits`](Hierarchy.md#audithierarchylin_bits)

### `Audit.Hierarchy.Linear.isZero`

[Prueba](../../Audit/Hierarchy/Loop.lean#L64) · [Axiomas](../axiomas.txt#L537) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 45

```lean
Audit.Hierarchy.Linear.isZero {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f : α → Nat}
  (h : Audit.Hierarchy.Linear O f) : Audit.Hierarchy.Linear O fun x => f x == 0
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.lin_bits`](Hierarchy.md#audithierarchylin_bits)

### `Audit.Hierarchy.bounded_loop`

[Prueba](../../Audit/Hierarchy/Loop.lean#L72) · [Axiomas](../axiomas.txt#L538) · Parámetros externos 14 · De prueba 4 · Teoremas en el cierre 67

```lean
Audit.Hierarchy.bounded_loop {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {init finish : α → β} {test : β → Bool} {step : β → β}
  (hi : Audit.Hierarchy.Linear O init) (ht : Audit.Hierarchy.Linear O test)
  (hs : Audit.Hierarchy.Linear O step) (size : α → Nat)
  (proof : ∀ (a : α), ∃ n, Audit.Compiler.Trace test step (size a) (init a) (finish a) n) :
  ∃ c k,
    ∀ (a : α),
      Audit.Compiler.Works Audit.Compiler.Resource.space O c a (finish a)
        (k * (Audit.Compiler.width a + size a + 1))
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Trace.initial`](Compiler.md#auditcompilertraceinitial) · [`Compiler.loop_exec`](Compiler.md#auditcompilerloop_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.lin_bits`](Hierarchy.md#audithierarchylin_bits) · [`Hierarchy.lin_cons`](Hierarchy.md#audithierarchylin_cons)

### `Audit.Hierarchy.Linear.loop`

[Prueba](../../Audit/Hierarchy/Loop.lean#L96) · [Axiomas](../axiomas.txt#L539) · Parámetros externos 14 · De prueba 4 · Teoremas en el cierre 68

```lean
Audit.Hierarchy.Linear.loop {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {init finish : α → β} {test : β → Bool} {step : β → β}
  (hi : Audit.Hierarchy.Linear O init) (ht : Audit.Hierarchy.Linear O test)
  (hs : Audit.Hierarchy.Linear O step) (K : Nat)
  (proof :
    ∀ (a : α),
      ∃ n, Audit.Compiler.Trace test step (K * (Audit.Compiler.width a + 1)) (init a) (finish a) n) :
  Audit.Hierarchy.Linear O finish
```

**Citas directas** [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Hierarchy.bounded_loop`](Hierarchy.md#audithierarchybounded_loop)

## [Audit/Hierarchy/Memory.lean](../../Audit/Hierarchy/Memory.lean)

### `Audit.Hierarchy.insert_space`

[Prueba](../../Audit/Hierarchy/Memory.lean#L10) · [Axiomas](../axiomas.txt#L540) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 38

```lean
Audit.Hierarchy.insert_space (O : Audit.Machine.Oracle) (dup : Bool) (w p x y : Audit.Machine.Word)
  (N : Nat) (hN : 2 * List.length w + List.length p + List.length x ≤ N) :
  Audit.Compiler.Exec Audit.Compiler.Resource.space O (Audit.Compiler.insertAll dup)
    { x := Audit.Compiler.pack p x, y := Audit.Compiler.pack w y }
    { x := Audit.Compiler.pack (if dup = Bool.true then List.reverse w ++ p else p) (List.reverse w ++ x),
      y := y }
    (List.length y + 12 * N + 20)
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.insert_exec`](Compiler.md#auditcompilerinsert_exec) · [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Compiler.pack_nil`](Compiler.md#auditcompilerpack_nil) · [`Compiler.pop_exec`](Compiler.md#auditcompilerpop_exec) · [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons) · [`Compiler.repeat_exec`](Compiler.md#auditcompilerrepeat_exec)

### `Audit.Hierarchy.save_space`

[Prueba](../../Audit/Hierarchy/Memory.lean#L35) · [Axiomas](../axiomas.txt#L541) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 40

```lean
Audit.Hierarchy.save_space (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.space O Audit.Compiler.save { x := x, y := y }
    { x := x, y := Audit.Compiler.pack (List.reverse x) y } (List.length y + 24 * List.length x + 20)
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed) · [`Compiler.move_raw`](Compiler.md#auditcompilermove_raw) · [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Hierarchy.insert_space`](Hierarchy.md#audithierarchyinsert_space)

### `Audit.Hierarchy.swap_space`

[Prueba](../../Audit/Hierarchy/Memory.lean#L47) · [Axiomas](../axiomas.txt#L542) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 40

```lean
Audit.Hierarchy.swap_space (O : Audit.Machine.Oracle) (x w y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.space O Audit.Compiler.swap
    { x := x, y := Audit.Compiler.pack (List.reverse w) y }
    { x := w, y := Audit.Compiler.pack (List.reverse x) y }
    (List.length y + 24 * (List.length x + List.length w) + 20)
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed) · [`Compiler.move_raw`](Compiler.md#auditcompilermove_raw) · [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Hierarchy.insert_space`](Hierarchy.md#audithierarchyinsert_space)

### `Audit.Hierarchy.pair_space`

[Prueba](../../Audit/Hierarchy/Memory.lean#L63) · [Axiomas](../axiomas.txt#L543) · Parámetros externos 16 · De prueba 2 · Teoremas en el cierre 45

```lean
Audit.Hierarchy.pair_space {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {O : Audit.Machine.Oracle} {c d : Audit.Compiler.Cmd} {m n : Nat} {a : α} {b : β}
  {g : γ} (h : Audit.Compiler.Works Audit.Compiler.Resource.space O c a b m)
  (h' : Audit.Compiler.Works Audit.Compiler.Resource.space O d a g n) :
  Audit.Compiler.Works Audit.Compiler.Resource.space O (Audit.Compiler.pairCmd c d) a (b, g)
    (50 * (Audit.Compiler.width a + m + n + 1))
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Compiler.finish_pair`](Compiler.md#auditcompilerfinish_pair) · [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Hierarchy.save_space`](Hierarchy.md#audithierarchysave_space) · [`Hierarchy.swap_space`](Hierarchy.md#audithierarchyswap_space)

## [Audit/Hierarchy/Read.lean](../../Audit/Hierarchy/Read.lean)

### `Audit.Hierarchy.lin_strip`

[Prueba](../../Audit/Hierarchy/Read.lean#L11) · [Axiomas](../axiomas.txt#L544) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 88

```lean
Audit.Hierarchy.lin_strip {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O fun w => Audit.QBF.strip w []
```

**Citas directas** [`Hierarchy.Linear.and`](Hierarchy.md#audithierarchylinearand) · [`Hierarchy.Linear.cons`](Hierarchy.md#audithierarchylinearcons) · [`Hierarchy.Linear.head`](Hierarchy.md#audithierarchylinearhead) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.Linear.loop`](Hierarchy.md#audithierarchylinearloop) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd) · [`QBF.strip_trace`](QBF.md#auditqbfstrip_trace)

### `Audit.Hierarchy.lin_first`

[Prueba](../../Audit/Hierarchy/Read.lean#L19) · [Axiomas](../axiomas.txt#L545) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 92

```lean
Audit.Hierarchy.lin_first {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O Audit.Universal.firstField
```

**Citas directas** [`Hierarchy.Linear.reverse`](Hierarchy.md#audithierarchylinearreverse) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.lin_strip`](Hierarchy.md#audithierarchylin_strip)

### `Audit.Hierarchy.lin_rest`

[Prueba](../../Audit/Hierarchy/Read.lean#L20) · [Axiomas](../axiomas.txt#L546) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 90

```lean
Audit.Hierarchy.lin_rest {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O Audit.Universal.rest
```

**Citas directas** [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.lin_strip`](Hierarchy.md#audithierarchylin_strip)

### `Audit.Hierarchy.lin_readRow`

[Prueba](../../Audit/Hierarchy/Read.lean#L22) · [Axiomas](../axiomas.txt#L547) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 100

```lean
Audit.Hierarchy.lin_readRow {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O Audit.Universal.readRow
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.head`](Hierarchy.md#audithierarchylinearhead) · [`Hierarchy.Linear.length`](Hierarchy.md#audithierarchylinearlength) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_first`](Hierarchy.md#audithierarchylin_first) · [`Hierarchy.lin_rest`](Hierarchy.md#audithierarchylin_rest)

### `Audit.Hierarchy.lin_scan`

[Prueba](../../Audit/Hierarchy/Read.lean#L30) · [Axiomas](../axiomas.txt#L548) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 102

```lean
Audit.Hierarchy.lin_scan {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O fun z => Audit.Universal.scan z.fst z.snd
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_recurse`](Hierarchy.md#audithierarchylin_recurse) · [`Hierarchy.lin_rest`](Hierarchy.md#audithierarchylin_rest) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd) · [`Universal.scan_length`](Universal.md#audituniversalscan_length)

### `Audit.Hierarchy.lin_lookup`

[Prueba](../../Audit/Hierarchy/Read.lean#L35) · [Axiomas](../axiomas.txt#L549) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 109

```lean
Audit.Hierarchy.lin_lookup {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O fun z => Audit.Universal.lookup z.fst z.snd
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_first`](Hierarchy.md#audithierarchylin_first) · [`Hierarchy.lin_readRow`](Hierarchy.md#audithierarchylin_readrow) · [`Hierarchy.lin_scan`](Hierarchy.md#audithierarchylin_scan) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.Linear.fieldsOf`

[Prueba](../../Audit/Hierarchy/Read.lean#L40) · [Axiomas](../axiomas.txt#L550) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hierarchy.Linear.fieldsOf {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => Audit.Compiler.fields (f a)
```

**Citas directas** [`Hierarchy.Linear.recode`](Hierarchy.md#audithierarchylinearrecode)

### `Audit.Hierarchy.Linear.config`

[Prueba](../../Audit/Hierarchy/Read.lean#L43) · [Axiomas](../axiomas.txt#L551) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hierarchy.Linear.config {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O fun a => Audit.Compiler.fields (f a)) :
  Audit.Hierarchy.Linear O f
```

**Citas directas** [`Hierarchy.Linear.recode`](Hierarchy.md#audithierarchylinearrecode)

### `Audit.Hierarchy.Linear.pc`

[Prueba](../../Audit/Hierarchy/Read.lean#L46) · [Axiomas](../axiomas.txt#L552) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 52

```lean
Audit.Hierarchy.Linear.pc {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).pc
```

**Citas directas** [`Hierarchy.Linear.fieldsOf`](Hierarchy.md#audithierarchylinearfieldsof) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst)

### `Audit.Hierarchy.Linear.x`

[Prueba](../../Audit/Hierarchy/Read.lean#L49) · [Axiomas](../axiomas.txt#L553) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 55

```lean
Audit.Hierarchy.Linear.x {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).x
```

**Citas directas** [`Hierarchy.Linear.fieldsOf`](Hierarchy.md#audithierarchylinearfieldsof) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd)

### `Audit.Hierarchy.Linear.y`

[Prueba](../../Audit/Hierarchy/Read.lean#L52) · [Axiomas](../axiomas.txt#L554) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 55

```lean
Audit.Hierarchy.Linear.y {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).y
```

**Citas directas** [`Hierarchy.Linear.fieldsOf`](Hierarchy.md#audithierarchylinearfieldsof) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd)

### `Audit.Hierarchy.Linear.stopped`

[Prueba](../../Audit/Hierarchy/Read.lean#L55) · [Axiomas](../axiomas.txt#L555) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 55

```lean
Audit.Hierarchy.Linear.stopped {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).out.isSome
```

**Citas directas** [`Hierarchy.Linear.fieldsOf`](Hierarchy.md#audithierarchylinearfieldsof) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd)

### `Audit.Hierarchy.Linear.result`

[Prueba](../../Audit/Hierarchy/Read.lean#L58) · [Axiomas](../axiomas.txt#L556) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 42

```lean
Audit.Hierarchy.Linear.result {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Config} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => (f a).out.getD Bool.false
```

**Citas directas** [`Hierarchy.Linear.fieldsOf`](Hierarchy.md#audithierarchylinearfieldsof) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd)

### `Audit.Hierarchy.lin_running`

[Prueba](../../Audit/Hierarchy/Read.lean#L61) · [Axiomas](../axiomas.txt#L557) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 55

```lean
Audit.Hierarchy.lin_running {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {pc : α → Nat}
  {x y : α → Audit.Machine.Word} (hp : Audit.Hierarchy.Linear O pc) (hx : Audit.Hierarchy.Linear O x)
  (hy : Audit.Hierarchy.Linear O y) : Audit.Hierarchy.Linear O fun a => { pc := pc a, x := x a, y := y a }
```

**Citas directas** [`Hierarchy.Linear.config`](Hierarchy.md#audithierarchylinearconfig) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const)

### `Audit.Hierarchy.lin_stopped`

[Prueba](../../Audit/Hierarchy/Read.lean#L66) · [Axiomas](../axiomas.txt#L558) · Parámetros externos 11 · De prueba 4 · Teoremas en el cierre 55

```lean
Audit.Hierarchy.lin_stopped {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {pc : α → Nat}
  {x y : α → Audit.Machine.Word} {b : α → Bool} (hp : Audit.Hierarchy.Linear O pc)
  (hx : Audit.Hierarchy.Linear O x) (hy : Audit.Hierarchy.Linear O y) (hb : Audit.Hierarchy.Linear O b) :
  Audit.Hierarchy.Linear O fun a => { pc := pc a, x := x a, y := y a, out := Option.some (b a) }
```

**Citas directas** [`Hierarchy.Linear.config`](Hierarchy.md#audithierarchylinearconfig) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const)

### `Audit.Hierarchy.lin_start`

[Prueba](../../Audit/Hierarchy/Read.lean#L71) · [Axiomas](../axiomas.txt#L559) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 57

```lean
Audit.Hierarchy.lin_start {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O Audit.Machine.start
```

**Citas directas** [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_running`](Hierarchy.md#audithierarchylin_running)

### `Audit.Hierarchy.lin_needs`

[Prueba](../../Audit/Hierarchy/Read.lean#L73) · [Axiomas](../axiomas.txt#L560) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 100

```lean
Audit.Hierarchy.lin_needs {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O Audit.Universal.needs
```

**Citas directas** [`Hierarchy.Linear.and`](Hierarchy.md#audithierarchylinearand) · [`Hierarchy.Linear.eqNat`](Hierarchy.md#audithierarchylineareqnat) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.or`](Hierarchy.md#audithierarchylinearor) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.stopped`](Hierarchy.md#audithierarchylinearstopped) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.lin_request`

[Prueba](../../Audit/Hierarchy/Read.lean#L77) · [Axiomas](../axiomas.txt#L561) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 103

```lean
Audit.Hierarchy.lin_request {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O (Audit.Universal.request O)
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.x`](Hierarchy.md#audithierarchylinearx) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_needs`](Hierarchy.md#audithierarchylin_needs) · [`Hierarchy.lin_query`](Hierarchy.md#audithierarchylin_query) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.lin_update`

[Prueba](../../Audit/Hierarchy/Read.lean#L80) · [Axiomas](../axiomas.txt#L562) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 107

```lean
Audit.Hierarchy.lin_update {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O fun z => Audit.Universal.update z.fst z.snd
```

**Citas directas** [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.cons`](Hierarchy.md#audithierarchylinearcons) · [`Hierarchy.Linear.eqNat`](Hierarchy.md#audithierarchylineareqnat) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.head`](Hierarchy.md#audithierarchylinearhead) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.Linear.pc`](Hierarchy.md#audithierarchylinearpc) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.stopped`](Hierarchy.md#audithierarchylinearstopped) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.Linear.x`](Hierarchy.md#audithierarchylinearx) · [`Hierarchy.Linear.y`](Hierarchy.md#audithierarchylineary) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_running`](Hierarchy.md#audithierarchylin_running) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd) · [`Hierarchy.lin_stopped`](Hierarchy.md#audithierarchylin_stopped)

### `Audit.Hierarchy.lin_dispatch`

[Prueba](../../Audit/Hierarchy/Read.lean#L101) · [Axiomas](../axiomas.txt#L563) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 112

```lean
Audit.Hierarchy.lin_dispatch {O : Audit.Machine.Oracle} :
  Audit.Hierarchy.Linear O (Audit.Universal.dispatch O)
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_request`](Hierarchy.md#audithierarchylin_request) · [`Hierarchy.lin_update`](Hierarchy.md#audithierarchylin_update)

## [Audit/Hierarchy/Separation.lean](../../Audit/Hierarchy/Separation.lean)

### `Audit.Hierarchy.padded_input`

[Prueba](../../Audit/Hierarchy/Separation.lean#L11) · [Axiomas](../axiomas.txt#L564) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.Hierarchy.padded_input {S T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.LittleO S T)
  (ht : Audit.Hierarchy.Constructible T) (M : Audit.Machine.Program) (c : Nat) :
  ∃ x,
    Audit.Universal.firstField x = Audit.Universal.code M ∧
      2 * Audit.Compiler.cap M + 2 * (c * (S (List.length x) + 1)) + 7 ≤ T (List.length x)
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Hierarchy.LittleO.with_constant`](Hierarchy.md#audithierarchylittleowith_constant) · [`Universal.first_pack`](Universal.md#audituniversalfirst_pack)

### `Audit.Hierarchy.hierarchy_language`

[Prueba](../../Audit/Hierarchy/Separation.lean#L23) · [Axiomas](../axiomas.txt#L565) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 190

```lean
Audit.Hierarchy.hierarchy_language {S T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.LittleO S T)
  (ht : Audit.Hierarchy.Constructible T) (O : Audit.Machine.Oracle) :
  ∃ L, Audit.Hierarchy.DSPACE O T L ∧ ¬Audit.Hierarchy.DSPACE O S L
```

**Citas directas** [`Compiler.run_pc`](Compiler.md#auditcompilerrun_pc) · [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Hierarchy.complement`](Hierarchy.md#audithierarchycomplement) · [`Hierarchy.padded_input`](Hierarchy.md#audithierarchypadded_input) · [`Hierarchy.space_decider`](Hierarchy.md#audithierarchyspace_decider)

### `Audit.Hierarchy.space_hierarchy`

[Prueba](../../Audit/Hierarchy/Separation.lean#L38) · [Axiomas](../axiomas.txt#L566) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 193

```lean
Audit.Hierarchy.space_hierarchy {S T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.LittleO S T)
  (ht : Audit.Hierarchy.Constructible T) (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Hierarchy.DSPACE O S) (Audit.Hierarchy.DSPACE O T) ∧
    Audit.Hierarchy.DSPACE O S ≠ Audit.Hierarchy.DSPACE O T
```

**Citas directas** [`Hierarchy.hierarchy_language`](Hierarchy.md#audithierarchyhierarchy_language) · [`Hierarchy.inclusion`](Hierarchy.md#audithierarchyinclusion)

### `Audit.Hierarchy.relativizes`

[Prueba](../../Audit/Hierarchy/Separation.lean#L45) · [Axiomas](../axiomas.txt#L567) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 195

```lean
Audit.Hierarchy.relativizes {S T : Audit.Hierarchy.Rate} (h : Audit.Hierarchy.LittleO S T)
  (ht : Audit.Hierarchy.Constructible T) :
  (∀ (O : Audit.Machine.Oracle), Audit.Hierarchy.Separate S T O) ∧
    Audit.Hierarchy.Separate S T Audit.Machine.empty ∧
      Audit.Reduction.AllIff Audit.Machine.empty (Audit.Hierarchy.Separate S T) ∧
        Audit.Reduction.Invariant Audit.Machine.empty (Audit.Hierarchy.Separate S T)
```

**Citas directas** [`Hierarchy.space_hierarchy`](Hierarchy.md#audithierarchyspace_hierarchy) · [`Reduction.specialize_zero`](Reduction.md#auditreductionspecialize_zero)

### `Audit.Hierarchy.ordinary_DSPACE`

[Prueba](../../Audit/Hierarchy/Separation.lean#L54) · [Axiomas](../axiomas.txt#L568) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Hierarchy.ordinary_DSPACE (S : Audit.Hierarchy.Rate) (L : Audit.Machine.Language) :
  Audit.Hierarchy.DSPACE Audit.Machine.empty S L ↔
    ∃ M c,
      Audit.Machine.noOracle M ∧
        ∀ (x : Audit.Machine.Word),
          (∃ t, Audit.Machine.Halts (Audit.Machine.det M Audit.Machine.empty x t)) ∧
            (∀ (t : Nat),
                Audit.Machine.space (Audit.Machine.det M Audit.Machine.empty x t) ≤
                  c * (S (List.length x) + 1)) ∧
              (Audit.Machine.Accepts M Audit.Machine.empty x ↔ L x)
```

**Citas directas** [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries) · [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure)

## [Audit/Hierarchy/Words.lean](../../Audit/Hierarchy/Words.lean)

### `Audit.Hierarchy.grow_trace`

[Prueba](../../Audit/Hierarchy/Words.lean#L10) · [Axiomas](../axiomas.txt#L569) · Parámetros externos 11 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Hierarchy.grow_trace {α : Type} [Audit.Compiler.Data α] {test : α → Bool} {step : α → α} {N M n : Nat}
  {a b : α} (t : Audit.Compiler.Trace test step N a b n) (h : N ≤ M) :
  Audit.Compiler.Trace test step M a b n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hierarchy.lin_recurse`

[Prueba](../../Audit/Hierarchy/Words.lean#L18) · [Axiomas](../axiomas.txt#L570) · Parámetros externos 11 · De prueba 4 · Teoremas en el cierre 93

```lean
Audit.Hierarchy.lin_recurse {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} (f : α → Nat → β) {g : α × Nat × β → β}
  (hz : Audit.Hierarchy.Linear O fun a => f a 0) (hg : Audit.Hierarchy.Linear O g)
  (eqn : ∀ (a : α) (i : Nat), f a (i + 1) = g (a, i, f a i))
  (hw : ∀ (a : α) (i : Nat), Audit.Compiler.width (f a i) ≤ Audit.Compiler.width a + i) :
  Audit.Hierarchy.Linear O fun a => f a.fst a.snd
```

**Citas directas** [`Compiler.recursion_trace`](Compiler.md#auditcompilerrecursion_trace) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.isZero`](Hierarchy.md#audithierarchylineariszero) · [`Hierarchy.Linear.loop`](Hierarchy.md#audithierarchylinearloop) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.pred`](Hierarchy.md#audithierarchylinearpred) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.succ`](Hierarchy.md#audithierarchylinearsucc) · [`Hierarchy.grow_trace`](Hierarchy.md#audithierarchygrow_trace) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.Linear.add`

[Prueba](../../Audit/Hierarchy/Words.lean#L39) · [Axiomas](../axiomas.txt#L571) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 94

```lean
Audit.Hierarchy.Linear.add {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Nat}
  (hf : Audit.Hierarchy.Linear O f) (hg : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun a => f a + g a
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.succ`](Hierarchy.md#audithierarchylinearsucc) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_recurse`](Hierarchy.md#audithierarchylin_recurse) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.Linear.sub`

[Prueba](../../Audit/Hierarchy/Words.lean#L44) · [Axiomas](../axiomas.txt#L572) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 94

```lean
Audit.Hierarchy.Linear.sub {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Nat}
  (hf : Audit.Hierarchy.Linear O f) (hg : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun a => f a - g a
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.pred`](Hierarchy.md#audithierarchylinearpred) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_recurse`](Hierarchy.md#audithierarchylin_recurse) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.Linear.eqNat`

[Prueba](../../Audit/Hierarchy/Words.lean#L49) · [Axiomas](../axiomas.txt#L573) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 96

```lean
Audit.Hierarchy.Linear.eqNat {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Nat}
  (hf : Audit.Hierarchy.Linear O f) (hg : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun a => f a == g a
```

**Citas directas** [`Hierarchy.Linear.and`](Hierarchy.md#audithierarchylinearand) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.Linear.isZero`](Hierarchy.md#audithierarchylineariszero) · [`Hierarchy.Linear.sub`](Hierarchy.md#audithierarchylinearsub)

### `Audit.Hierarchy.Linear.le`

[Prueba](../../Audit/Hierarchy/Words.lean#L57) · [Axiomas](../axiomas.txt#L574) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 95

```lean
Audit.Hierarchy.Linear.le {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Nat}
  (hf : Audit.Hierarchy.Linear O f) (hg : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun a => Decidable.decide (f a ≤ g a)
```

**Citas directas** [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.Linear.isZero`](Hierarchy.md#audithierarchylineariszero) · [`Hierarchy.Linear.sub`](Hierarchy.md#audithierarchylinearsub)

### `Audit.Hierarchy.lin_length`

[Prueba](../../Audit/Hierarchy/Words.lean#L65) · [Axiomas](../axiomas.txt#L575) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 88

```lean
Audit.Hierarchy.lin_length {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O fun x => List.length x
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.Linear.loop`](Hierarchy.md#audithierarchylinearloop) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.succ`](Hierarchy.md#audithierarchylinearsucc) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.Linear.length`

[Prueba](../../Audit/Hierarchy/Words.lean#L86) · [Axiomas](../axiomas.txt#L576) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 89

```lean
Audit.Hierarchy.Linear.length {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Word} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => List.length (f a)
```

**Citas directas** [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.lin_length`](Hierarchy.md#audithierarchylin_length)

### `Audit.Hierarchy.Linear.reverse`

[Prueba](../../Audit/Hierarchy/Words.lean#L89) · [Axiomas](../axiomas.txt#L577) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 88

```lean
Audit.Hierarchy.Linear.reverse {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {f : α → Audit.Machine.Word} (h : Audit.Hierarchy.Linear O f) :
  Audit.Hierarchy.Linear O fun a => List.reverse (f a)
```

**Citas directas** [`Compiler.reverse_trace`](Compiler.md#auditcompilerreverse_trace) · [`Hierarchy.Linear.comp`](Hierarchy.md#audithierarchylinearcomp) · [`Hierarchy.Linear.cons`](Hierarchy.md#audithierarchylinearcons) · [`Hierarchy.Linear.head`](Hierarchy.md#audithierarchylinearhead) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.Linear.loop`](Hierarchy.md#audithierarchylinearloop) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.lin_const`](Hierarchy.md#audithierarchylin_const) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd)

### `Audit.Hierarchy.Linear.eqBool`

[Prueba](../../Audit/Hierarchy/Words.lean#L99) · [Axiomas](../axiomas.txt#L578) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 63

```lean
Audit.Hierarchy.Linear.eqBool {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} {f g : α → Bool}
  (h : Audit.Hierarchy.Linear O f) (k : Audit.Hierarchy.Linear O g) :
  Audit.Hierarchy.Linear O fun a => f a == g a
```

**Citas directas** [`Hierarchy.Linear.cond`](Hierarchy.md#audithierarchylinearcond) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot)

### `Audit.Hierarchy.trim_trace`

[Prueba](../../Audit/Hierarchy/Words.lean#L109) · [Axiomas](../axiomas.txt#L579) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Hierarchy.trim_trace (x y : Audit.Machine.Word) (N : Nat) (h : Audit.Compiler.width (x, y) ≤ N) :
  ∃ z n,
    Audit.Compiler.Trace Audit.Hierarchy.matching Audit.Hierarchy.trim N (x, y) z n ∧
      (z.fst = [] ∧ z.snd = [] ↔ x = y)
```

**Citas directas** [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Hierarchy.lin_eq`

[Prueba](../../Audit/Hierarchy/Words.lean#L123) · [Axiomas](../axiomas.txt#L580) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 90

```lean
Audit.Hierarchy.lin_eq {O : Audit.Machine.Oracle} : Audit.Hierarchy.Linear O fun z => z.fst == z.snd
```

**Citas directas** [`Hierarchy.Linear.and`](Hierarchy.md#audithierarchylinearand) · [`Hierarchy.Linear.congr`](Hierarchy.md#audithierarchylinearcongr) · [`Hierarchy.Linear.eqBool`](Hierarchy.md#audithierarchylineareqbool) · [`Hierarchy.Linear.fst`](Hierarchy.md#audithierarchylinearfst) · [`Hierarchy.Linear.head`](Hierarchy.md#audithierarchylinearhead) · [`Hierarchy.Linear.isEmpty`](Hierarchy.md#audithierarchylinearisempty) · [`Hierarchy.Linear.loop`](Hierarchy.md#audithierarchylinearloop) · [`Hierarchy.Linear.not`](Hierarchy.md#audithierarchylinearnot) · [`Hierarchy.Linear.pair`](Hierarchy.md#audithierarchylinearpair) · [`Hierarchy.Linear.snd`](Hierarchy.md#audithierarchylinearsnd) · [`Hierarchy.Linear.tail`](Hierarchy.md#audithierarchylineartail) · [`Hierarchy.lin_fst`](Hierarchy.md#audithierarchylin_fst) · [`Hierarchy.lin_id`](Hierarchy.md#audithierarchylin_id) · [`Hierarchy.lin_snd`](Hierarchy.md#audithierarchylin_snd) · [`Hierarchy.trim_trace`](Hierarchy.md#audithierarchytrim_trace)
