# Firmas de Hardness

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Hardness/Actions.lean](../../Audit/Hardness/Actions.lean)

### `Audit.Hardness.eval_assign`

[Prueba](../../Audit/Hardness/Actions.lean#L15) · [Axiomas](../axiomas.txt#L357) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Hardness.eval_assign {v : Audit.Machine.Word} {n t : Nat} {f : Nat → Audit.QBF.Matrix} :
  Audit.QBF.eval v (Audit.Hardness.assign n t f) = Bool.true ↔
    ∀ (i : Nat), i < n → Audit.Hardness.bit v (t + i) = Audit.QBF.eval v (f i)
```

**Citas directas** [`Hardness.eval_equal`](Hardness.md#audithardnesseval_equal) · [`Hardness.eval_every`](Hardness.md#audithardnesseval_every)

### `Audit.Hardness.eval_copy`

[Prueba](../../Audit/Hardness/Actions.lean#L21) · [Axiomas](../axiomas.txt#L358) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Hardness.eval_copy {v : Audit.Machine.Word} {n s t : Nat} :
  Audit.QBF.eval v (Audit.Hardness.copy n s t) = Bool.true ↔ Audit.Hardness.Same v t s n
```

**Citas directas** [`Hardness.eval_assign`](Hardness.md#audithardnesseval_assign)

### `Audit.Hardness.eval_setBits`

[Prueba](../../Audit/Hardness/Actions.lean#L23) · [Axiomas](../axiomas.txt#L359) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Hardness.eval_setBits {v : Audit.Machine.Word} {n t : Nat} {g : Nat → Bool} :
  Audit.QBF.eval v (Audit.Hardness.setBits n t g) = Bool.true ↔
    ∀ (i : Nat), i < n → Audit.Hardness.bit v (t + i) = g i
```

**Citas directas** [`Hardness.eval_assign`](Hardness.md#audithardnesseval_assign) · [`Hardness.eval_lit`](Hardness.md#audithardnesseval_lit)

### `Audit.Hardness.scope_assign`

[Prueba](../../Audit/Hardness/Actions.lean#L28) · [Axiomas](../axiomas.txt#L360) · Parámetros externos 7 · De prueba 3 · Teoremas en el cierre 3

```lean
Audit.Hardness.scope_assign {n t k : Nat} {f : Nat → Audit.QBF.Matrix} (hk : 0 < k) (ht : t + n ≤ k)
  (hf : ∀ (i : Nat), i < n → Audit.QBF.wellScoped k (f i)) :
  Audit.QBF.wellScoped k (Audit.Hardness.assign n t f)
```

**Citas directas** [`Hardness.scope_equal`](Hardness.md#audithardnessscope_equal) · [`Hardness.scope_every`](Hardness.md#audithardnessscope_every)

### `Audit.Hardness.scope_copy`

[Prueba](../../Audit/Hardness/Actions.lean#L32) · [Axiomas](../axiomas.txt#L361) · Parámetros externos 7 · De prueba 3 · Teoremas en el cierre 4

```lean
Audit.Hardness.scope_copy {n s t k : Nat} (hk : 0 < k) (hs : s + n ≤ k) (ht : t + n ≤ k) :
  Audit.QBF.wellScoped k (Audit.Hardness.copy n s t)
```

**Citas directas** [`Hardness.scope_assign`](Hardness.md#audithardnessscope_assign)

### `Audit.Hardness.scope_setBits`

[Prueba](../../Audit/Hardness/Actions.lean#L36) · [Axiomas](../axiomas.txt#L362) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Hardness.scope_setBits {n t k : Nat} {g : Nat → Bool} (hk : 0 < k) (ht : t + n ≤ k) :
  Audit.QBF.wellScoped k (Audit.Hardness.setBits n t g)
```

**Citas directas** [`Hardness.scope_assign`](Hardness.md#audithardnessscope_assign) · [`Hardness.scope_lit`](Hardness.md#audithardnessscope_lit)

### `Audit.Hardness.field_end`

[Prueba](../../Audit/Hardness/Actions.lean#L60) · [Axiomas](../axiomas.txt#L363) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.field_end {x : Audit.Machine.Word} (mask : Bool) {i : Nat} (h : List.length x ≤ i) :
  Audit.Hardness.field mask x i = Bool.false
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.field_pop`

[Prueba](../../Audit/Hardness/Actions.lean#L63) · [Axiomas](../axiomas.txt#L364) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.field_pop (mask : Bool) (x : Audit.Machine.Word) (i : Nat) :
  Audit.Hardness.field mask (List.tail x) i = Audit.Hardness.field mask x (i + 1)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.field_push`

[Prueba](../../Audit/Hardness/Actions.lean#L67) · [Axiomas](../axiomas.txt#L365) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.field_push (mask b : Bool) (x : Audit.Machine.Word) (i : Nat) :
  Audit.Hardness.field mask (b :: x) (i + 1) = Audit.Hardness.field mask x i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.eval_shifted`

[Prueba](../../Audit/Hardness/Actions.lean#L71) · [Axiomas](../axiomas.txt#L366) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 4

```lean
Audit.Hardness.eval_shifted {v x : Audit.Machine.Word} {n s : Nat} (a : Audit.Hardness.Action) (mask : Bool)
  (h : ∀ (i : Nat), i < n → Audit.Hardness.bit v (s + i) = Audit.Hardness.field mask x i)
  (hx : List.length x ≤ n) (i : Nat) (hi : i < n) :
  Audit.QBF.eval v (Audit.Hardness.shifted a mask n s i) =
    Audit.Hardness.field mask (Audit.Hardness.applyAction a x) i
```

**Citas directas** [`Hardness.eval_lit`](Hardness.md#audithardnesseval_lit) · [`Hardness.field_end`](Hardness.md#audithardnessfield_end) · [`Hardness.field_pop`](Hardness.md#audithardnessfield_pop) · [`Hardness.field_push`](Hardness.md#audithardnessfield_push)

### `Audit.Hardness.scope_shifted`

[Prueba](../../Audit/Hardness/Actions.lean#L91) · [Axiomas](../axiomas.txt#L367) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 1

```lean
Audit.Hardness.scope_shifted {n s k : Nat} (a : Audit.Hardness.Action) (mask : Bool) (hk : 0 < k)
  (hs : s + n ≤ k) (i : Nat) (hi : i < n) : Audit.QBF.wellScoped k (Audit.Hardness.shifted a mask n s i)
```

**Citas directas** [`Hardness.scope_lit`](Hardness.md#audithardnessscope_lit)

### `Audit.Hardness.eval_action`

[Prueba](../../Audit/Hardness/Actions.lean#L100) · [Axiomas](../axiomas.txt#L368) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 16

```lean
Audit.Hardness.eval_action {v x : Audit.Machine.Word} {n s t : Nat} (a : Audit.Hardness.Action)
  (h : Audit.Hardness.Contains v s (Audit.Hardness.stack n x)) (hx : List.length x ≤ n) :
  Audit.QBF.eval v (Audit.Hardness.action a n s t) = Bool.true ↔
    Audit.Hardness.Contains v t (Audit.Hardness.stack n (Audit.Hardness.applyAction a x))
```

**Citas directas** [`Hardness.eval_assign`](Hardness.md#audithardnesseval_assign) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.eval_shifted`](Hardness.md#audithardnesseval_shifted) · [`Hardness.stack_iff`](Hardness.md#audithardnessstack_iff)

### `Audit.Hardness.scope_action`

[Prueba](../../Audit/Hardness/Actions.lean#L113) · [Axiomas](../axiomas.txt#L369) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 5

```lean
Audit.Hardness.scope_action {n s t k : Nat} (a : Audit.Hardness.Action) (hk : 0 < k) (hs : s + n + n ≤ k)
  (ht : t + n + n ≤ k) : Audit.QBF.wellScoped k (Audit.Hardness.action a n s t)
```

**Citas directas** [`Hardness.scope_assign`](Hardness.md#audithardnessscope_assign) · [`Hardness.scope_shifted`](Hardness.md#audithardnessscope_shifted)

### `Audit.Hardness.eval_update`

[Prueba](../../Audit/Hardness/Actions.lean#L123) · [Axiomas](../axiomas.txt#L370) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 20

```lean
Audit.Hardness.eval_update {v : Audit.Machine.Word} {n s t : Nat} {M : Audit.Machine.Program}
  {c : Audit.Machine.Config} (h : Audit.Hardness.Represents M n v s c) (hs : Audit.Machine.space c ≤ n)
  (pc : Nat) (out : Option Bool) (ax ay : Audit.Hardness.Action) :
  Audit.QBF.eval v (Audit.Hardness.update M n s t pc out ax ay) = Bool.true ↔
    Audit.Hardness.Represents M n v t
      { pc := pc, x := Audit.Hardness.applyAction ax c.x, y := Audit.Hardness.applyAction ay c.y,
        out := out }
```

**Citas directas** [`Hardness.eval_action`](Hardness.md#audithardnesseval_action) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.eval_setBits`](Hardness.md#audithardnesseval_setbits) · [`Hardness.rep_iff`](Hardness.md#audithardnessrep_iff)

### `Audit.Hardness.scope_update`

[Prueba](../../Audit/Hardness/Actions.lean#L132) · [Axiomas](../axiomas.txt#L371) · Parámetros externos 12 · De prueba 3 · Teoremas en el cierre 7

```lean
Audit.Hardness.scope_update {n s t k : Nat} {M : Audit.Machine.Program} (hk : 0 < k)
  (hs : s + Audit.Hardness.blockSize M n ≤ k) (ht : t + Audit.Hardness.blockSize M n ≤ k) (pc : Nat)
  (out : Option Bool) (ax ay : Audit.Hardness.Action) :
  Audit.QBF.wellScoped k (Audit.Hardness.update M n s t pc out ax ay)
```

**Citas directas** [`Hardness.scope_action`](Hardness.md#audithardnessscope_action) · [`Hardness.scope_setBits`](Hardness.md#audithardnessscope_setbits)

## [Audit/Hardness/Blocks.lean](../../Audit/Hardness/Blocks.lean)

### `Audit.Hardness.tab_length`

[Prueba](../../Audit/Hardness/Blocks.lean#L9) · [Axiomas](../axiomas.txt#L372) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.tab_length (n : Nat) (f : Nat → Bool) : List.length (Audit.Hardness.tab n f) = n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.tab_bit`

[Prueba](../../Audit/Hardness/Blocks.lean#L11) · [Axiomas](../axiomas.txt#L373) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.tab_bit {i n : Nat} (hi : i < n) (f : Nat → Bool) :
  Audit.Hardness.bit (Audit.Hardness.tab n f) i = f i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.bit_append_left`

[Prueba](../../Audit/Hardness/Blocks.lean#L23) · [Axiomas](../axiomas.txt#L374) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.bit_append_left {v u : Audit.Machine.Word} {i : Nat} (hi : i < List.length v) :
  Audit.Hardness.bit (v ++ u) i = Audit.Hardness.bit v i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.bit_append_right`

[Prueba](../../Audit/Hardness/Blocks.lean#L26) · [Axiomas](../axiomas.txt#L375) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.bit_append_right {v u : Audit.Machine.Word} {i : Nat} (hi : List.length v ≤ i) :
  Audit.Hardness.bit (v ++ u) i = Audit.Hardness.bit u (i - List.length v)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.contains_tab`

[Prueba](../../Audit/Hardness/Blocks.lean#L30) · [Axiomas](../axiomas.txt#L376) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Hardness.contains_tab {v : Audit.Machine.Word} {s n : Nat} {f : Nat → Bool} :
  Audit.Hardness.Contains v s (Audit.Hardness.tab n f) ↔
    ∀ (i : Nat), i < n → Audit.Hardness.bit v (s + i) = f i
```

**Citas directas** [`Hardness.tab_bit`](Hardness.md#audithardnesstab_bit) · [`Hardness.tab_length`](Hardness.md#audithardnesstab_length)

### `Audit.Hardness.contains_append`

[Prueba](../../Audit/Hardness/Blocks.lean#L37) · [Axiomas](../axiomas.txt#L377) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Hardness.contains_append {v u w : Audit.Machine.Word} {s : Nat} :
  Audit.Hardness.Contains v s (u ++ w) ↔
    Audit.Hardness.Contains v s u ∧ Audit.Hardness.Contains v (s + List.length u) w
```

**Citas directas** [`Hardness.bit_append_left`](Hardness.md#audithardnessbit_append_left) · [`Hardness.bit_append_right`](Hardness.md#audithardnessbit_append_right)

### `Audit.Hardness.Contains.extend`

[Prueba](../../Audit/Hardness/Blocks.lean#L56) · [Axiomas](../axiomas.txt#L378) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Hardness.Contains.extend {v w : Audit.Machine.Word} {s : Nat} (h : Audit.Hardness.Contains v s w)
  (hs : s + List.length w ≤ List.length v) (z : Audit.Machine.Word) : Audit.Hardness.Contains (v ++ z) s w
```

**Citas directas** [`Hardness.bit_append_left`](Hardness.md#audithardnessbit_append_left)

### `Audit.Hardness.contains_new`

[Prueba](../../Audit/Hardness/Blocks.lean#L60) · [Axiomas](../axiomas.txt#L379) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Hardness.contains_new (v u : Audit.Machine.Word) : Audit.Hardness.Contains (v ++ u) (List.length v) u
```

**Citas directas** [`Hardness.bit_append_right`](Hardness.md#audithardnessbit_append_right)

### `Audit.Hardness.contains_extension`

[Prueba](../../Audit/Hardness/Blocks.lean#L64) · [Axiomas](../axiomas.txt#L380) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Hardness.contains_extension {s : Nat} (v u : Audit.Machine.Word) (h : s = List.length v) :
  Audit.Hardness.Contains (v ++ u) s u
```

**Citas directas** [`Hardness.contains_new`](Hardness.md#audithardnesscontains_new)

### `Audit.Hardness.same_of_contains`

[Prueba](../../Audit/Hardness/Blocks.lean#L67) · [Axiomas](../axiomas.txt#L381) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Hardness.same_of_contains {v w : Audit.Machine.Word} {s t n : Nat}
  (hs : Audit.Hardness.Contains v s w) (ht : Audit.Hardness.Contains v t w) (hl : List.length w = n) :
  Audit.Hardness.Same v s t n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.Same.transfer`

[Prueba](../../Audit/Hardness/Blocks.lean#L71) · [Axiomas](../axiomas.txt#L382) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Hardness.Same.transfer {v w : Audit.Machine.Word} {s t n : Nat} (he : Audit.Hardness.Same v s t n)
  (hl : List.length w = n) : Audit.Hardness.Contains v s w ↔ Audit.Hardness.Contains v t w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.block_pos`

[Prueba](../../Audit/Hardness/Blocks.lean#L79) · [Axiomas](../axiomas.txt#L383) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.block_pos (M : Audit.Machine.Program) (n : Nat) : 0 < Audit.Hardness.blockSize M n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.stack_length`

[Prueba](../../Audit/Hardness/Blocks.lean#L97) · [Axiomas](../axiomas.txt#L384) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Hardness.stack_length (n : Nat) (x : Audit.Machine.Word) :
  List.length (Audit.Hardness.stack n x) = n + n
```

**Citas directas** [`Hardness.tab_length`](Hardness.md#audithardnesstab_length)

### `Audit.Hardness.serial_length`

[Prueba](../../Audit/Hardness/Blocks.lean#L100) · [Axiomas](../axiomas.txt#L385) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Hardness.serial_length (M : Audit.Machine.Program) (n : Nat) (c : Audit.Machine.Config) :
  List.length (Audit.Hardness.serialize M n c) = Audit.Hardness.blockSize M n
```

**Citas directas** [`Hardness.stack_length`](Hardness.md#audithardnessstack_length) · [`Hardness.tab_length`](Hardness.md#audithardnesstab_length)

### `Audit.Hardness.rep_iff`

[Prueba](../../Audit/Hardness/Blocks.lean#L111) · [Axiomas](../axiomas.txt#L386) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 7

```lean
Audit.Hardness.rep_iff {v : Audit.Machine.Word} {s n : Nat} {M : Audit.Machine.Program}
  {c : Audit.Machine.Config} :
  Audit.Hardness.Represents M n v s c ↔
    (∀ (i : Nat),
        i < Audit.Hardness.headerSize M →
          Audit.Hardness.bit v (s + i) = Audit.Hardness.control c.pc c.out i) ∧
      Audit.Hardness.Contains v (Audit.Hardness.xPos M s) (Audit.Hardness.stack n c.x) ∧
        Audit.Hardness.Contains v (Audit.Hardness.yPos M n s) (Audit.Hardness.stack n c.y)
```

**Citas directas** [`Hardness.contains_append`](Hardness.md#audithardnesscontains_append) · [`Hardness.contains_tab`](Hardness.md#audithardnesscontains_tab) · [`Hardness.stack_length`](Hardness.md#audithardnessstack_length) · [`Hardness.tab_length`](Hardness.md#audithardnesstab_length)

### `Audit.Hardness.stack_iff`

[Prueba](../../Audit/Hardness/Blocks.lean#L118) · [Axiomas](../axiomas.txt#L387) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Hardness.stack_iff {v : Audit.Machine.Word} {s n : Nat} {x : Audit.Machine.Word} :
  Audit.Hardness.Contains v s (Audit.Hardness.stack n x) ↔
    (∀ (i : Nat), i < n → Audit.Hardness.bit v (s + i) = Audit.Hardness.present x i) ∧
      ∀ (i : Nat), i < n → Audit.Hardness.bit v (s + n + i) = Audit.Hardness.bit x i
```

**Citas directas** [`Hardness.contains_append`](Hardness.md#audithardnesscontains_append) · [`Hardness.contains_tab`](Hardness.md#audithardnesscontains_tab) · [`Hardness.tab_length`](Hardness.md#audithardnesstab_length)

### `Audit.Hardness.out_bit`

[Prueba](../../Audit/Hardness/Blocks.lean#L124) · [Axiomas](../axiomas.txt#L388) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.Hardness.out_bit {v : Audit.Machine.Word} {s n : Nat} {M : Audit.Machine.Program}
  {c : Audit.Machine.Config} (h : Audit.Hardness.Represents M n v s c) :
  Audit.Hardness.bit v (s + 1) = c.out.getD Bool.false
```

**Citas directas** [`Hardness.rep_iff`](Hardness.md#audithardnessrep_iff)

## [Audit/Hardness/Build.lean](../../Audit/Hardness/Build.lean)

### `Audit.Hardness.write_append`

[Prueba](../../Audit/Hardness/Build.lean#L11) · [Axiomas](../axiomas.txt#L389) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.write_append (p : Audit.QBF.Matrix) (w u : Audit.Machine.Word) :
  Audit.QBF.write p (w ++ u) = Audit.QBF.write p w ++ u
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.write_front`

[Prueba](../../Audit/Hardness/Build.lean#L22) · [Axiomas](../axiomas.txt#L390) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Hardness.write_front (p : Audit.QBF.Matrix) (u : Audit.Machine.Word) :
  Audit.QBF.write p u = Audit.QBF.write p [] ++ u
```

**Citas directas** [`Hardness.write_append`](Hardness.md#audithardnesswrite_append)

### `Audit.Hardness.write_var`

[Prueba](../../Audit/Hardness/Build.lean#L25) · [Axiomas](../axiomas.txt#L391) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.write_var (i : Nat) :
  Audit.QBF.write (Audit.QBF.Matrix.var i) [] =
    Bool.false :: Bool.false :: List.replicate i Bool.false ++ [Bool.true]
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.conj_width`

[Prueba](../../Audit/Hardness/Build.lean#L32) · [Axiomas](../axiomas.txt#L392) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Hardness.conj_width (p q : Audit.QBF.Matrix) :
  Audit.Compiler.width (p.conj q) = Audit.Compiler.width p + Audit.Compiler.width q + 2
```

**Citas directas** [`Hardness.write_front`](Hardness.md#audithardnesswrite_front)

### `Audit.Hardness.build_var`

[Prueba](../../Audit/Hardness/Build.lean#L41) · [Axiomas](../axiomas.txt#L393) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 102

```lean
Audit.Hardness.build_var {α : Type} [Audit.Compiler.Data α] {i : α → Nat} (hi : Audit.Hardness.Builds i) :
  Audit.Hardness.Builds fun a => Audit.QBF.Matrix.var (i a)
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Hardness.write_var`](Hardness.md#audithardnesswrite_var)

### `Audit.Hardness.build_literal`

[Prueba](../../Audit/Hardness/Build.lean#L48) · [Axiomas](../axiomas.txt#L394) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 68

```lean
Audit.Hardness.build_literal {α : Type} [Audit.Compiler.Data α] {b : α → Bool}
  (hb : Audit.Hardness.Builds b) : Audit.Hardness.Builds fun a => Audit.Hardness.literal (b a)
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Hardness.build_neg`

[Prueba](../../Audit/Hardness/Build.lean#L52) · [Axiomas](../axiomas.txt#L395) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 36

```lean
Audit.Hardness.build_neg {α : Type} [Audit.Compiler.Data α] {f : α → Audit.QBF.Matrix}
  (hf : Audit.Hardness.Builds f) : Audit.Hardness.Builds fun a => (f a).neg
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons)

### `Audit.Hardness.build_conj`

[Prueba](../../Audit/Hardness/Build.lean#L55) · [Axiomas](../axiomas.txt#L396) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 95

```lean
Audit.Hardness.build_conj {α : Type} [Audit.Compiler.Data α] {f g : α → Audit.QBF.Matrix}
  (hf : Audit.Hardness.Builds f) (hg : Audit.Hardness.Builds g) :
  Audit.Hardness.Builds fun a => (f a).conj (g a)
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Hardness.write_front`](Hardness.md#audithardnesswrite_front)

### `Audit.Hardness.build_disj`

[Prueba](../../Audit/Hardness/Build.lean#L63) · [Axiomas](../axiomas.txt#L397) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 95

```lean
Audit.Hardness.build_disj {α : Type} [Audit.Compiler.Data α] {f g : α → Audit.QBF.Matrix}
  (hf : Audit.Hardness.Builds f) (hg : Audit.Hardness.Builds g) :
  Audit.Hardness.Builds fun a => (f a).disj (g a)
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Hardness.write_front`](Hardness.md#audithardnesswrite_front)

### `Audit.Hardness.build_equalBit`

[Prueba](../../Audit/Hardness/Build.lean#L71) · [Axiomas](../axiomas.txt#L398) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 98

```lean
Audit.Hardness.build_equalBit {α : Type} [Audit.Compiler.Data α] {f g : α → Audit.QBF.Matrix}
  (hf : Audit.Hardness.Builds f) (hg : Audit.Hardness.Builds g) :
  Audit.Hardness.Builds fun a => Audit.Hardness.equalBit (f a) (g a)
```

**Citas directas** [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_disj`](Hardness.md#audithardnessbuild_disj) · [`Hardness.build_neg`](Hardness.md#audithardnessbuild_neg)

### `Audit.Hardness.build_mux`

[Prueba](../../Audit/Hardness/Build.lean#L75) · [Axiomas](../axiomas.txt#L399) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 98

```lean
Audit.Hardness.build_mux {α : Type} [Audit.Compiler.Data α] {f g t : α → Audit.QBF.Matrix}
  (ht : Audit.Hardness.Builds t) (hf : Audit.Hardness.Builds f) (hg : Audit.Hardness.Builds g) :
  Audit.Hardness.Builds fun a => Audit.Hardness.mux (t a) (f a) (g a)
```

**Citas directas** [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_disj`](Hardness.md#audithardnessbuild_disj) · [`Hardness.build_neg`](Hardness.md#audithardnessbuild_neg)

### `Audit.Hardness.chain_width`

[Prueba](../../Audit/Hardness/Build.lean#L83) · [Axiomas](../axiomas.txt#L400) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Hardness.chain_width {f : Nat → Audit.QBF.Matrix} (p : Audit.QBF.Matrix) (n k : Nat)
  (h : ∀ (i : Nat), i < n → Audit.Compiler.width (f i) ≤ k) :
  Audit.Compiler.width (Audit.Hardness.chain f p n) ≤ Audit.Compiler.width p + n * (k + 2)
```

**Citas directas** [`Hardness.conj_width`](Hardness.md#audithardnessconj_width)

### `Audit.Hardness.build_chain`

[Prueba](../../Audit/Hardness/Build.lean#L94) · [Axiomas](../axiomas.txt#L401) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 106

```lean
Audit.Hardness.build_chain {α : Type} [Audit.Compiler.Data α] {f : α × Nat → Audit.QBF.Matrix}
  {p : α → Audit.QBF.Matrix} {n : α → Nat} (hf : Audit.Hardness.Builds f) (hp : Audit.Hardness.Builds p)
  (hn : Audit.Hardness.Builds n) :
  Audit.Hardness.Builds fun a => Audit.Hardness.chain (fun i => f (a, i)) (p a) (n a)
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.output`](Compiler.md#auditcompilercanoutput) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.chain_width`](Hardness.md#audithardnesschain_width)

### `Audit.Hardness.build_every`

[Prueba](../../Audit/Hardness/Build.lean#L118) · [Axiomas](../axiomas.txt#L402) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 107

```lean
Audit.Hardness.build_every {α : Type} [Audit.Compiler.Data α] {f : α × Nat → Audit.QBF.Matrix} {n : α → Nat}
  (hf : Audit.Hardness.Builds f) (hn : Audit.Hardness.Builds n) :
  Audit.Hardness.Builds fun a => Audit.Hardness.every (fun i => f (a, i)) (n a)
```

**Citas directas** [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Hardness.build_chain`](Hardness.md#audithardnessbuild_chain)

## [Audit/Hardness/BuildReach.lean](../../Audit/Hardness/BuildReach.lean)

### `Audit.Hardness.build_link`

[Prueba](../../Audit/Hardness/BuildReach.lean#L12) · [Axiomas](../axiomas.txt#L403) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 118

```lean
Audit.Hardness.build_link {α : Type} [Audit.Compiler.Data α] {n s : α → Nat} (hn : Audit.Hardness.Builds n)
  (hs : Audit.Hardness.Builds s) : Audit.Hardness.Builds fun a => Audit.Hardness.link (n a) (s a)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_copy`](Hardness.md#audithardnessbuild_copy) · [`Hardness.build_mux`](Hardness.md#audithardnessbuild_mux) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.next_eq`

[Prueba](../../Audit/Hardness/BuildReach.lean#L23) · [Axiomas](../axiomas.txt#L404) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.next_eq (s w : Nat) : Audit.Hardness.nextPos w s = s + Audit.Hardness.stride w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.bottomUp_eq`

[Prueba](../../Audit/Hardness/BuildReach.lean#L33) · [Axiomas](../axiomas.txt#L405) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hardness.bottomUp_eq (M : Audit.Machine.Program) (n k j : Nat) (h : j ≤ k) :
  Audit.Hardness.bottomUp M n k j =
    Audit.Hardness.reach M n ((k - j) * Audit.Hardness.stride (Audit.Hardness.blockSize M n)) j
```

**Citas directas** [`Hardness.next_eq`](Hardness.md#audithardnessnext_eq)

### `Audit.Hardness.build_reach`

[Prueba](../../Audit/Hardness/BuildReach.lean#L44) · [Axiomas](../axiomas.txt#L406) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 137

```lean
Audit.Hardness.build_reach {α : Type} [Audit.Compiler.Data α] {n k : α → Nat} (M : Audit.Machine.Program)
  (hn : Audit.Hardness.Builds n) (hk : Audit.Hardness.Builds k) :
  Audit.Hardness.Builds fun a => Audit.Hardness.reach M (n a) 0 (k a)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Compiler.Can.sub`](Compiler.md#auditcompilercansub) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.bottomUp_eq`](Hardness.md#audithardnessbottomup_eq) · [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize) · [`Hardness.build_chain`](Hardness.md#audithardnessbuild_chain) · [`Hardness.build_link`](Hardness.md#audithardnessbuild_link) · [`Hardness.build_transition`](Hardness.md#audithardnessbuild_transition)

### `Audit.Hardness.build_tab`

[Prueba](../../Audit/Hardness/BuildReach.lean#L58) · [Axiomas](../axiomas.txt#L407) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 101

```lean
Audit.Hardness.build_tab {α : Type} [Audit.Compiler.Data α] {n : α → Nat} {f : α × Nat → Bool}
  (hn : Audit.Hardness.Builds n) (hf : Audit.Hardness.Builds f) :
  Audit.Hardness.Builds fun a => Audit.Hardness.tab (n a) fun i => f (a, i)
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.tab_length`](Hardness.md#audithardnesstab_length)

### `Audit.Hardness.build_stack`

[Prueba](../../Audit/Hardness/BuildReach.lean#L70) · [Axiomas](../axiomas.txt#L408) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 108

```lean
Audit.Hardness.build_stack {α : Type} [Audit.Compiler.Data α] {n : α → Nat} {f : α → Audit.Machine.Word}
  (hn : Audit.Hardness.Builds n) (hf : Audit.Hardness.Builds f) :
  Audit.Hardness.Builds fun a => Audit.Hardness.stack (n a) (f a)
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.atD`](Compiler.md#auditcompilercanatd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.lt`](Compiler.md#auditcompilercanlt) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.build_tab`](Hardness.md#audithardnessbuild_tab)

### `Audit.Hardness.build_start`

[Prueba](../../Audit/Hardness/BuildReach.lean#L75) · [Axiomas](../axiomas.txt#L409) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 109

```lean
Audit.Hardness.build_start {α : Type} [Audit.Compiler.Data α] {n : α → Nat} (M : Audit.Machine.Program)
  {f : α → Audit.Machine.Word} (hn : Audit.Hardness.Builds n) (hf : Audit.Hardness.Builds f) :
  Audit.Hardness.Builds fun a => Audit.Hardness.serialize M (n a) (Audit.Machine.start (f a))
```

**Citas directas** [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Hardness.build_stack`](Hardness.md#audithardnessbuild_stack)

### `Audit.Hardness.build_matrix`

[Prueba](../../Audit/Hardness/BuildReach.lean#L80) · [Axiomas](../axiomas.txt#L410) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 146

```lean
Audit.Hardness.build_matrix {α : Type} [Audit.Compiler.Data α] {n k : α → Nat} (M : Audit.Machine.Program)
  {f : α → Audit.Machine.Word} (hn : Audit.Hardness.Builds n) (hk : Audit.Hardness.Builds k)
  (hf : Audit.Hardness.Builds f) : Audit.Hardness.Builds fun a => Audit.Hardness.matrix M (n a) (k a) (f a)
```

**Citas directas** [`Compiler.Can.atD`](Compiler.md#auditcompilercanatd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize) · [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_reach`](Hardness.md#audithardnessbuild_reach) · [`Hardness.build_setBits`](Hardness.md#audithardnessbuild_setbits) · [`Hardness.build_start`](Hardness.md#audithardnessbuild_start) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.build_rounds`

[Prueba](../../Audit/Hardness/BuildReach.lean#L89) · [Axiomas](../axiomas.txt#L411) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 104

```lean
Audit.Hardness.build_rounds {α : Type} [Audit.Compiler.Data α] {n k : α → Nat}
  (hn : Audit.Hardness.Builds n) (hk : Audit.Hardness.Builds k) :
  Audit.Hardness.Builds fun a => List.map Audit.QBF.quantBit (Audit.Hardness.rounds (n a) (k a))
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`Hardness.round_length`](Hardness.md#audithardnessround_length)

### `Audit.Hardness.build_quantifiers`

[Prueba](../../Audit/Hardness/BuildReach.lean#L111) · [Axiomas](../axiomas.txt#L412) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 105

```lean
Audit.Hardness.build_quantifiers {α : Type} [Audit.Compiler.Data α] {n k : α → Nat}
  (hn : Audit.Hardness.Builds n) (hk : Audit.Hardness.Builds k) :
  Audit.Hardness.Builds fun a => List.map Audit.QBF.quantBit (Audit.Hardness.quantifiers (n a) (k a))
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.append`](Compiler.md#auditcompilercanappend) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Hardness.build_rounds`](Hardness.md#audithardnessbuild_rounds)

### `Audit.Hardness.build_instance`

[Prueba](../../Audit/Hardness/BuildReach.lean#L117) · [Axiomas](../axiomas.txt#L413) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 152

```lean
Audit.Hardness.build_instance {α : Type} [Audit.Compiler.Data α] {n k : α → Nat} (M : Audit.Machine.Program)
  {f : α → Audit.Machine.Word} (hn : Audit.Hardness.Builds n) (hk : Audit.Hardness.Builds k)
  (hf : Audit.Hardness.Builds f) :
  Audit.Hardness.Builds fun a => Audit.Hardness.instanceWord M (n a) (k a) (f a)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize) · [`Hardness.build_matrix`](Hardness.md#audithardnessbuild_matrix) · [`Hardness.build_quantifiers`](Hardness.md#audithardnessbuild_quantifiers) · [`QBF.put_eq_pack`](QBF.md#auditqbfput_eq_pack)

### `Audit.Hardness.build_reduce`

[Prueba](../../Audit/Hardness/BuildReach.lean#L126) · [Axiomas](../axiomas.txt#L414) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 155

```lean
Audit.Hardness.build_reduce (M : Audit.Machine.Program) (p : Audit.Machine.Poly) :
  Audit.Hardness.Builds (Audit.Hardness.reduce M p)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Hardness.build_instance`](Hardness.md#audithardnessbuild_instance)

## [Audit/Hardness/BuildStep.lean](../../Audit/Hardness/BuildStep.lean)

### `Audit.Hardness.build_assign`

[Prueba](../../Audit/Hardness/BuildStep.lean#L11) · [Axiomas](../axiomas.txt#L415) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 115

```lean
Audit.Hardness.build_assign {α : Type} [Audit.Compiler.Data α] {n t : α → Nat}
  {f : α × Nat → Audit.QBF.Matrix} (hn : Audit.Hardness.Builds n) (ht : Audit.Hardness.Builds t)
  (hf : Audit.Hardness.Builds f) :
  Audit.Hardness.Builds fun a => Audit.Hardness.assign (n a) (t a) fun i => f (a, i)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.build_equalBit`](Hardness.md#audithardnessbuild_equalbit) · [`Hardness.build_every`](Hardness.md#audithardnessbuild_every) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.build_copy`

[Prueba](../../Audit/Hardness/BuildStep.lean#L15) · [Axiomas](../axiomas.txt#L416) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 116

```lean
Audit.Hardness.build_copy {α : Type} [Audit.Compiler.Data α] {n s t : α → Nat}
  (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s) (ht : Audit.Hardness.Builds t) :
  Audit.Hardness.Builds fun a => Audit.Hardness.copy (n a) (s a) (t a)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.build_assign`](Hardness.md#audithardnessbuild_assign) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.build_setBits`

[Prueba](../../Audit/Hardness/BuildStep.lean#L19) · [Axiomas](../axiomas.txt#L417) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 117

```lean
Audit.Hardness.build_setBits {α : Type} [Audit.Compiler.Data α] {n t : α → Nat} {f : α × Nat → Bool}
  (hn : Audit.Hardness.Builds n) (ht : Audit.Hardness.Builds t) (hf : Audit.Hardness.Builds f) :
  Audit.Hardness.Builds fun a => Audit.Hardness.setBits (n a) (t a) fun i => f (a, i)
```

**Citas directas** [`Hardness.build_assign`](Hardness.md#audithardnessbuild_assign) · [`Hardness.build_literal`](Hardness.md#audithardnessbuild_literal)

### `Audit.Hardness.build_shift`

[Prueba](../../Audit/Hardness/BuildStep.lean#L23) · [Axiomas](../axiomas.txt#L418) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 106

```lean
Audit.Hardness.build_shift {α : Type} [Audit.Compiler.Data α] {n s : α → Nat} (act : Audit.Hardness.Action)
  (mask : Bool) (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s) :
  Audit.Hardness.Builds fun z => Audit.Hardness.shifted act mask (n z.fst) (s z.fst) z.snd
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.lt`](Compiler.md#auditcompilercanlt) · [`Compiler.Can.pred`](Compiler.md#auditcompilercanpred) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.build_action`

[Prueba](../../Audit/Hardness/BuildStep.lean#L36) · [Axiomas](../axiomas.txt#L419) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 119

```lean
Audit.Hardness.build_action {α : Type} [Audit.Compiler.Data α] {n s t : α → Nat}
  (act : Audit.Hardness.Action) (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s)
  (ht : Audit.Hardness.Builds t) :
  Audit.Hardness.Builds fun a => Audit.Hardness.action act (n a) (s a) (t a)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Hardness.build_assign`](Hardness.md#audithardnessbuild_assign) · [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_shift`](Hardness.md#audithardnessbuild_shift)

### `Audit.Hardness.build_control`

[Prueba](../../Audit/Hardness/BuildStep.lean#L41) · [Axiomas](../axiomas.txt#L420) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 97

```lean
Audit.Hardness.build_control (pc : Nat) (out : Option Bool) :
  Audit.Hardness.Builds fun i => Audit.Hardness.control pc out i
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.sub`](Compiler.md#auditcompilercansub) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id)

### `Audit.Hardness.build_update`

[Prueba](../../Audit/Hardness/BuildStep.lean#L50) · [Axiomas](../axiomas.txt#L421) · Parámetros externos 13 · De prueba 3 · Teoremas en el cierre 125

```lean
Audit.Hardness.build_update {α : Type} [Audit.Compiler.Data α] {n s t : α → Nat} (M : Audit.Machine.Program)
  (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s) (ht : Audit.Hardness.Builds t) (pc : Nat)
  (out : Option Bool) (ax ay : Audit.Hardness.Action) :
  Audit.Hardness.Builds fun a => Audit.Hardness.update M (n a) (s a) (t a) pc out ax ay
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Hardness.build_action`](Hardness.md#audithardnessbuild_action) · [`Hardness.build_conj`](Hardness.md#audithardnessbuild_conj) · [`Hardness.build_control`](Hardness.md#audithardnessbuild_control) · [`Hardness.build_setBits`](Hardness.md#audithardnessbuild_setbits)

### `Audit.Hardness.build_pop`

[Prueba](../../Audit/Hardness/BuildStep.lean#L60) · [Axiomas](../axiomas.txt#L422) · Parámetros externos 12 · De prueba 5 · Teoremas en el cierre 110

```lean
Audit.Hardness.build_pop {α : Type} [Audit.Compiler.Data α] {n s : α → Nat} {a b d : α → Audit.QBF.Matrix}
  (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s) (ha : Audit.Hardness.Builds a)
  (hb : Audit.Hardness.Builds b) (hd : Audit.Hardness.Builds d) :
  Audit.Hardness.Builds fun x => Audit.Hardness.popTest (n x) (s x) (a x) (b x) (d x)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Hardness.build_mux`](Hardness.md#audithardnessbuild_mux) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.build_instruction`

[Prueba](../../Audit/Hardness/BuildStep.lean#L65) · [Axiomas](../axiomas.txt#L423) · Parámetros externos 11 · De prueba 3 · Teoremas en el cierre 128

```lean
Audit.Hardness.build_instruction {α : Type} [Audit.Compiler.Data α] {n s t : α → Nat}
  (M : Audit.Machine.Program) (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s)
  (ht : Audit.Hardness.Builds t) (pc : Nat) (i : Audit.Machine.Instr) :
  Audit.Hardness.Builds fun a => Audit.Hardness.instruction M (n a) (s a) (t a) pc i
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Hardness.build_pop`](Hardness.md#audithardnessbuild_pop) · [`Hardness.build_update`](Hardness.md#audithardnessbuild_update)

### `Audit.Hardness.build_blockSize`

[Prueba](../../Audit/Hardness/BuildStep.lean#L75) · [Axiomas](../axiomas.txt#L424) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 96

```lean
Audit.Hardness.build_blockSize {α : Type} [Audit.Compiler.Data α] {n : α → Nat} (M : Audit.Machine.Program)
  (hn : Audit.Hardness.Builds n) : Audit.Hardness.Builds fun a => Audit.Hardness.blockSize M (n a)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Hardness.build_dispatch`

[Prueba](../../Audit/Hardness/BuildStep.lean#L79) · [Axiomas](../axiomas.txt#L425) · Parámetros externos 11 · De prueba 3 · Teoremas en el cierre 132

```lean
Audit.Hardness.build_dispatch {α : Type} [Audit.Compiler.Data α] {n s t : α → Nat}
  (M : Audit.Machine.Program) (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s)
  (ht : Audit.Hardness.Builds t) (pc : Nat) (l : Audit.Machine.Program) :
  Audit.Hardness.Builds fun a => Audit.Hardness.dispatch M (n a) (s a) (t a) pc l
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize) · [`Hardness.build_copy`](Hardness.md#audithardnessbuild_copy) · [`Hardness.build_instruction`](Hardness.md#audithardnessbuild_instruction) · [`Hardness.build_mux`](Hardness.md#audithardnessbuild_mux) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

### `Audit.Hardness.build_transition`

[Prueba](../../Audit/Hardness/BuildStep.lean#L88) · [Axiomas](../axiomas.txt#L426) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 133

```lean
Audit.Hardness.build_transition {α : Type} [Audit.Compiler.Data α] {n s t : α → Nat}
  (M : Audit.Machine.Program) (hn : Audit.Hardness.Builds n) (hs : Audit.Hardness.Builds s)
  (ht : Audit.Hardness.Builds t) :
  Audit.Hardness.Builds fun a => Audit.Hardness.transition M (n a) (s a) (t a)
```

**Citas directas** [`Hardness.build_blockSize`](Hardness.md#audithardnessbuild_blocksize) · [`Hardness.build_copy`](Hardness.md#audithardnessbuild_copy) · [`Hardness.build_dispatch`](Hardness.md#audithardnessbuild_dispatch) · [`Hardness.build_mux`](Hardness.md#audithardnessbuild_mux) · [`Hardness.build_var`](Hardness.md#audithardnessbuild_var)

## [Audit/Hardness/Clock.lean](../../Audit/Hardness/Clock.lean)

### `Audit.Hardness.mem_words`

[Prueba](../../Audit/Hardness/Clock.lean#L15) · [Axiomas](../axiomas.txt#L427) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.mem_words (x : Audit.Machine.Word) : x ∈ Audit.Separation.words (List.length x)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.mem_shortWords`

[Prueba](../../Audit/Hardness/Clock.lean#L24) · [Axiomas](../axiomas.txt#L428) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Hardness.mem_shortWords (x : Audit.Machine.Word) {n : Nat} (h : List.length x ≤ n) :
  x ∈ Audit.Hardness.shortWords n
```

**Citas directas** [`Hardness.mem_words`](Hardness.md#audithardnessmem_words)

### `Audit.Hardness.short_count`

[Prueba](../../Audit/Hardness/Clock.lean#L36) · [Axiomas](../axiomas.txt#L429) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Hardness.short_count (n : Nat) : (Audit.Hardness.shortWords n).length ≤ 2 ^ (n + 1)
```

**Citas directas** [`Separation.words_count`](Separation.md#auditseparationwords_count)

### `Audit.Hardness.flat_count`

[Prueba](../../Audit/Hardness/Clock.lean#L51) · [Axiomas](../axiomas.txt#L430) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.flat_count {α β : Type} (l : List α) (f : α → List β) (k : Nat)
  (h : ∀ (a : α), (f a).length = k) : (List.flatMap f l).length = l.length * k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.live_bound`

[Prueba](../../Audit/Hardness/Clock.lean#L57) · [Axiomas](../axiomas.txt#L431) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Hardness.live_bound (M : Audit.Machine.Program) (n : Nat) :
  (Audit.Hardness.live M n).length ≤ 2 ^ Audit.Hardness.depth M n
```

**Citas directas** [`Hardness.flat_count`](Hardness.md#audithardnessflat_count) · [`Hardness.short_count`](Hardness.md#audithardnessshort_count)

### `Audit.Hardness.mem_live`

[Prueba](../../Audit/Hardness/Clock.lean#L64) · [Axiomas](../axiomas.txt#L432) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.Hardness.mem_live {M : Audit.Machine.Program} {O : Audit.Machine.Oracle} {x : Audit.Machine.Word}
  {t n : Nat} (hs : Audit.Machine.space (Audit.Machine.det M O x t) ≤ n)
  (hh : ¬Audit.Machine.Halts (Audit.Machine.det M O x t)) :
  Audit.Machine.det M O x t ∈ Audit.Hardness.live M n
```

**Citas directas** [`Compiler.run_pc`](Compiler.md#auditcompilerrun_pc) · [`Hardness.mem_shortWords`](Hardness.md#audithardnessmem_shortwords)

### `Audit.Hardness.later_halts`

[Prueba](../../Audit/Hardness/Clock.lean#L76) · [Axiomas](../axiomas.txt#L433) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Hardness.later_halts {M : Audit.Machine.Program} {O : Audit.Machine.Oracle} {x : Audit.Machine.Word}
  {i j : Nat} (hi : Audit.Machine.Halts (Audit.Machine.det M O x i)) (h : i ≤ j) :
  Audit.Machine.Halts (Audit.Machine.det M O x j)
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable)

### `Audit.Hardness.cycle_halts`

[Prueba](../../Audit/Hardness/Clock.lean#L81) · [Axiomas](../axiomas.txt#L434) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 4

```lean
Audit.Hardness.cycle_halts {M : Audit.Machine.Program} {O : Audit.Machine.Oracle} {x : Audit.Machine.Word}
  {i j t : Nat} (h : i < j) (e : Audit.Machine.det M O x i = Audit.Machine.det M O x j)
  (ht : Audit.Machine.Halts (Audit.Machine.det M O x t)) : Audit.Machine.Halts (Audit.Machine.det M O x j)
```

**Citas directas** [`Hardness.later_halts`](Hardness.md#audithardnesslater_halts) · [`Machine.run_add`](General.md#auditmachinerun_add)

### `Audit.Hardness.space_clock`

[Prueba](../../Audit/Hardness/Clock.lean#L96) · [Axiomas](../axiomas.txt#L435) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 17

```lean
Audit.Hardness.space_clock {M : Audit.Machine.Program} {O : Audit.Machine.Oracle} {x : Audit.Machine.Word}
  {n : Nat} (ht : ∃ t, Audit.Machine.Halts (Audit.Machine.det M O x t))
  (hs : ∀ (t : Nat), Audit.Machine.space (Audit.Machine.det M O x t) ≤ n) :
  Audit.Machine.Halts (Audit.Machine.det M O x (2 ^ Audit.Hardness.depth M n))
```

**Citas directas** [`Hardness.cycle_halts`](Hardness.md#audithardnesscycle_halts) · [`Hardness.later_halts`](Hardness.md#audithardnesslater_halts) · [`Hardness.live_bound`](Hardness.md#audithardnesslive_bound) · [`Hardness.mem_live`](Hardness.md#audithardnessmem_live)

## [Audit/Hardness/Link.lean](../../Audit/Hardness/Link.lean)

### `Audit.Hardness.Contains.unique`

[Prueba](../../Audit/Hardness/Link.lean#L26) · [Axiomas](../axiomas.txt#L436) · Parámetros externos 7 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Hardness.Contains.unique {s : Nat} {v x y : Audit.Machine.Word} (h : Audit.Hardness.Contains v s x)
  (h' : Audit.Hardness.Contains v s y) (hl : List.length x = List.length y) : x = y
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.scope_link`

[Prueba](../../Audit/Hardness/Link.lean#L33) · [Axiomas](../axiomas.txt#L437) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Hardness.scope_link {s w k : Nat} (h : Audit.Hardness.mid w (Audit.Hardness.nextPos w s) ≤ k) :
  Audit.QBF.wellScoped k (Audit.Hardness.link w s)
```

**Citas directas** [`Hardness.scope_copy`](Hardness.md#audithardnessscope_copy) · [`Hardness.scope_mux`](Hardness.md#audithardnessscope_mux)

### `Audit.Hardness.extended_size`

[Prueba](../../Audit/Hardness/Link.lean#L41) · [Axiomas](../axiomas.txt#L438) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Hardness.extended_size {s w : Nat} {v z u : Audit.Machine.Word}
  (hv : List.length v = Audit.Hardness.mid w s) (hz : List.length z = w) (hu : List.length u = w + w)
  (b : Bool) :
  List.length (Audit.Hardness.extend v z b u) = Audit.Hardness.mid w (Audit.Hardness.nextPos w s)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.flag_value`

[Prueba](../../Audit/Hardness/Link.lean#L48) · [Axiomas](../axiomas.txt#L439) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Hardness.flag_value {s w : Nat} {v z : Audit.Machine.Word}
  (hv : List.length v = Audit.Hardness.mid w s) (hz : List.length z = w) (b : Bool)
  (u : Audit.Machine.Word) :
  Audit.QBF.eval (Audit.Hardness.extend v z b u) (Audit.QBF.Matrix.var (Audit.Hardness.flag w s)) = b
```

**Citas directas** [`Hardness.bit_append_left`](Hardness.md#audithardnessbit_append_left) · [`Hardness.bit_append_right`](Hardness.md#audithardnessbit_append_right)

### `Audit.Hardness.copy_from`

[Prueba](../../Audit/Hardness/Link.lean#L55) · [Axiomas](../axiomas.txt#L440) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.Hardness.copy_from {s w : Nat} {v x : Audit.Machine.Word} (h : Audit.Hardness.Contains v s x)
  (hl : List.length x = w) (d : Nat) :
  Audit.QBF.eval v (Audit.Hardness.copy w s d) = Bool.true ↔ Audit.Hardness.Contains v d x
```

**Citas directas** [`Hardness.Same.transfer`](Hardness.md#audithardnesssametransfer) · [`Hardness.eval_copy`](Hardness.md#audithardnesseval_copy) · [`Hardness.same_of_contains`](Hardness.md#audithardnesssame_of_contains)

### `Audit.Hardness.link_spec`

[Prueba](../../Audit/Hardness/Link.lean#L60) · [Axiomas](../axiomas.txt#L441) · Parámetros externos 14 · De prueba 6 · Teoremas en el cierre 15

```lean
Audit.Hardness.link_spec {s w : Nat} {v x y z : Audit.Machine.Word}
  (hv : List.length v = Audit.Hardness.mid w s) (hx : List.length x = w) (hy : List.length y = w)
  (hz : List.length z = w) (h1 : Audit.Hardness.Contains v s x) (h2 : Audit.Hardness.Contains v (s + w) y)
  (b : Bool) (u : Audit.Machine.Word) :
  Audit.QBF.eval (Audit.Hardness.extend v z b u) (Audit.Hardness.link w s) = Bool.true ↔
    Audit.Hardness.Contains (Audit.Hardness.extend v z b u) (Audit.Hardness.nextPos w s)
        (if b = Bool.true then z else x) ∧
      Audit.Hardness.Contains (Audit.Hardness.extend v z b u) (Audit.Hardness.nextPos w s + w)
        (if b = Bool.true then y else z)
```

**Citas directas** [`Hardness.Contains.extend`](Hardness.md#audithardnesscontainsextend) · [`Hardness.contains_new`](Hardness.md#audithardnesscontains_new) · [`Hardness.copy_from`](Hardness.md#audithardnesscopy_from) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.eval_mux`](Hardness.md#audithardnesseval_mux) · [`Hardness.flag_value`](Hardness.md#audithardnessflag_value)

### `Audit.Hardness.fill_pair`

[Prueba](../../Audit/Hardness/Link.lean#L82) · [Axiomas](../axiomas.txt#L442) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Hardness.fill_pair {w : Nat} (v x y : Audit.Machine.Word) (hx : List.length x = w)
  (hy : List.length y = w) :
  ∃ u,
    List.length u = w + w ∧
      Audit.Hardness.Contains (v ++ u) (List.length v) x ∧
        Audit.Hardness.Contains (v ++ u) (List.length v + w) y
```

**Citas directas** [`Hardness.contains_append`](Hardness.md#audithardnesscontains_append) · [`Hardness.contains_new`](Hardness.md#audithardnesscontains_new)

### `Audit.Hardness.link_realizable`

[Prueba](../../Audit/Hardness/Link.lean#L89) · [Axiomas](../axiomas.txt#L443) · Parámetros externos 13 · De prueba 6 · Teoremas en el cierre 18

```lean
Audit.Hardness.link_realizable {s w : Nat} {v x y z : Audit.Machine.Word}
  (hv : List.length v = Audit.Hardness.mid w s) (hx : List.length x = w) (hy : List.length y = w)
  (hz : List.length z = w) (h1 : Audit.Hardness.Contains v s x) (h2 : Audit.Hardness.Contains v (s + w) y)
  (b : Bool) :
  ∃ u,
    List.length u = w + w ∧
      Audit.QBF.eval (Audit.Hardness.extend v z b u) (Audit.Hardness.link w s) = Bool.true
```

**Citas directas** [`Hardness.fill_pair`](Hardness.md#audithardnessfill_pair) · [`Hardness.link_spec`](Hardness.md#audithardnesslink_spec)

## [Audit/Hardness/Logic.lean](../../Audit/Hardness/Logic.lean)

### `Audit.Hardness.eval_lit`

[Prueba](../../Audit/Hardness/Logic.lean#L26) · [Axiomas](../axiomas.txt#L444) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.eval_lit (v : Audit.Machine.Word) (b : Bool) :
  Audit.QBF.eval v (Audit.Hardness.literal b) = b
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.eval_conj`

[Prueba](../../Audit/Hardness/Logic.lean#L29) · [Axiomas](../axiomas.txt#L445) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.eval_conj {v : Audit.Machine.Word} {p q : Audit.QBF.Matrix} :
  Audit.QBF.eval v (p.conj q) = Bool.true ↔ Audit.QBF.eval v p = Bool.true ∧ Audit.QBF.eval v q = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.eval_equal`

[Prueba](../../Audit/Hardness/Logic.lean#L32) · [Axiomas](../axiomas.txt#L446) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.eval_equal {v : Audit.Machine.Word} {p q : Audit.QBF.Matrix} :
  Audit.QBF.eval v (Audit.Hardness.equalBit p q) = Bool.true ↔ Audit.QBF.eval v p = Audit.QBF.eval v q
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.eval_mux`

[Prueba](../../Audit/Hardness/Logic.lean#L36) · [Axiomas](../axiomas.txt#L447) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.eval_mux {v : Audit.Machine.Word} {p q t : Audit.QBF.Matrix} :
  Audit.QBF.eval v (Audit.Hardness.mux t p q) =
    if Audit.QBF.eval v t = Bool.true then Audit.QBF.eval v p else Audit.QBF.eval v q
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.eval_every`

[Prueba](../../Audit/Hardness/Logic.lean#L40) · [Axiomas](../axiomas.txt#L448) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Hardness.eval_every {v : Audit.Machine.Word} {n : Nat} {f : Nat → Audit.QBF.Matrix} :
  Audit.QBF.eval v (Audit.Hardness.every f n) = Bool.true ↔
    ∀ (i : Nat), i < n → Audit.QBF.eval v (f i) = Bool.true
```

**Citas directas** [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.eval_lit`](Hardness.md#audithardnesseval_lit)

### `Audit.Hardness.scope_lit`

[Prueba](../../Audit/Hardness/Logic.lean#L52) · [Axiomas](../axiomas.txt#L449) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.scope_lit {n : Nat} (h : 0 < n) (b : Bool) :
  Audit.QBF.wellScoped n (Audit.Hardness.literal b)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.scope_equal`

[Prueba](../../Audit/Hardness/Logic.lean#L55) · [Axiomas](../axiomas.txt#L450) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Hardness.scope_equal {p q : Audit.QBF.Matrix} {n : Nat} (hp : Audit.QBF.wellScoped n p)
  (hq : Audit.QBF.wellScoped n q) : Audit.QBF.wellScoped n (Audit.Hardness.equalBit p q)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.scope_mux`

[Prueba](../../Audit/Hardness/Logic.lean#L58) · [Axiomas](../axiomas.txt#L451) · Parámetros externos 7 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Hardness.scope_mux {p q t : Audit.QBF.Matrix} {n : Nat} (ht : Audit.QBF.wellScoped n t)
  (hp : Audit.QBF.wellScoped n p) (hq : Audit.QBF.wellScoped n q) :
  Audit.QBF.wellScoped n (Audit.Hardness.mux t p q)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.scope_every`

[Prueba](../../Audit/Hardness/Logic.lean#L61) · [Axiomas](../axiomas.txt#L452) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Hardness.scope_every {n k : Nat} {f : Nat → Audit.QBF.Matrix} (hn : 0 < n)
  (h : ∀ (i : Nat), i < k → Audit.QBF.wellScoped n (f i)) :
  Audit.QBF.wellScoped n (Audit.Hardness.every f k)
```

**Citas directas** [`Hardness.scope_lit`](Hardness.md#audithardnessscope_lit)

### `Audit.Hardness.scope_mono`

[Prueba](../../Audit/Hardness/Logic.lean#L67) · [Axiomas](../axiomas.txt#L453) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Hardness.scope_mono {p : Audit.QBF.Matrix} {n k : Nat} (hp : Audit.QBF.wellScoped n p) (h : n ≤ k) :
  Audit.QBF.wellScoped k p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.eval_append`

[Prueba](../../Audit/Hardness/Logic.lean#L73) · [Axiomas](../axiomas.txt#L454) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Hardness.eval_append {v : Audit.Machine.Word} {p : Audit.QBF.Matrix}
  (hp : Audit.QBF.wellScoped (List.length v) p) (u : Audit.Machine.Word) :
  Audit.QBF.eval (v ++ u) p = Audit.QBF.eval v p
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.pull_conj`

[Prueba](../../Audit/Hardness/Logic.lean#L80) · [Axiomas](../axiomas.txt#L455) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Hardness.pull_conj {v : Audit.Machine.Word} {p q : Audit.QBF.Matrix}
  (hp : Audit.QBF.wellScoped (List.length v) p) (qs : List Audit.QBF.Quant) :
  Audit.QBF.quantified (p.conj q) qs v ↔ Audit.QBF.eval v p = Bool.true ∧ Audit.QBF.quantified q qs v
```

**Citas directas** [`Hardness.eval_append`](Hardness.md#audithardnesseval_append) · [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.scope_mono`](Hardness.md#audithardnessscope_mono)

### `Audit.Hardness.exBlock_spec`

[Prueba](../../Audit/Hardness/Logic.lean#L104) · [Axiomas](../axiomas.txt#L456) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.exBlock_spec (p : Audit.QBF.Matrix) (qs : List Audit.QBF.Quant) (v : Audit.Machine.Word)
  (n : Nat) :
  Audit.QBF.quantified p (Audit.Hardness.exBlock n qs) v ↔
    ∃ u, List.length u = n ∧ Audit.QBF.quantified p qs (v ++ u)
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Hardness/Reach.lean](../../Audit/Hardness/Reach.lean)

### `Audit.Hardness.round_length`

[Prueba](../../Audit/Hardness/Reach.lean#L21) · [Axiomas](../axiomas.txt#L457) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Hardness.round_length (w k : Nat) :
  (Audit.Hardness.rounds w (k + 1)).length = w + (1 + (w + w)) + (Audit.Hardness.rounds w k).length
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Hardness.scope_reach`

[Prueba](../../Audit/Hardness/Reach.lean#L26) · [Axiomas](../axiomas.txt#L458) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 17

```lean
Audit.Hardness.scope_reach {n : Nat} (M : Audit.Machine.Program) (hn : 0 < n) (s k : Nat) :
  Audit.QBF.wellScoped
    (Audit.Hardness.mid (Audit.Hardness.blockSize M n) s +
      (Audit.Hardness.rounds (Audit.Hardness.blockSize M n) k).length)
    (Audit.Hardness.reach M n s k)
```

**Citas directas** [`Hardness.round_length`](Hardness.md#audithardnessround_length) · [`Hardness.scope_link`](Hardness.md#audithardnessscope_link) · [`Hardness.scope_transition`](Hardness.md#audithardnessscope_transition)

### `Audit.Hardness.checks_more`

[Prueba](../../Audit/Hardness/Reach.lean#L40) · [Axiomas](../axiomas.txt#L459) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 13

```lean
Audit.Hardness.checks_more {M : Audit.Machine.Program} {n s k : Nat} {v : Audit.Machine.Word}
  (hv : List.length v = Audit.Hardness.mid (Audit.Hardness.blockSize M n) s) :
  Audit.Hardness.Checks M n s (k + 1) v ↔
    ∃ z,
      List.length z = Audit.Hardness.blockSize M n ∧
        ∀ (b : Bool),
          ∃ u,
            List.length u = Audit.Hardness.blockSize M n + Audit.Hardness.blockSize M n ∧
              Audit.QBF.eval (Audit.Hardness.extend v z b u)
                    (Audit.Hardness.link (Audit.Hardness.blockSize M n) s) =
                  Bool.true ∧
                Audit.Hardness.Checks M n (Audit.Hardness.nextPos (Audit.Hardness.blockSize M n) s) k
                  (Audit.Hardness.extend v z b u)
```

**Citas directas** [`Hardness.exBlock_spec`](Hardness.md#audithardnessexblock_spec) · [`Hardness.extended_size`](Hardness.md#audithardnessextended_size) · [`Hardness.pull_conj`](Hardness.md#audithardnesspull_conj) · [`Hardness.scope_link`](Hardness.md#audithardnessscope_link)

### `Audit.Hardness.checks_iff`

[Prueba](../../Audit/Hardness/Reach.lean#L66) · [Axiomas](../axiomas.txt#L460) · Parámetros externos 14 · De prueba 6 · Teoremas en el cierre 52

```lean
Audit.Hardness.checks_iff {M : Audit.Machine.Program} {n : Nat} {c : Nat → Audit.Machine.Config}
  (hc : Audit.Hardness.Trajectory M n c) (hn : 0 < n) (k i s : Nat) (v y : Audit.Machine.Word)
  (hv : List.length v = Audit.Hardness.mid (Audit.Hardness.blockSize M n) s)
  (hx : Audit.Hardness.Represents M n v s (c i))
  (hy : Audit.Hardness.Contains v (s + Audit.Hardness.blockSize M n) y)
  (ly : List.length y = Audit.Hardness.blockSize M n) :
  Audit.Hardness.Checks M n s k v ↔ y = Audit.Hardness.serialize M n (c (i + 2 ^ k))
```

**Citas directas** [`Hardness.Contains.unique`](Hardness.md#audithardnesscontainsunique) · [`Hardness.checks_more`](Hardness.md#audithardnesschecks_more) · [`Hardness.eval_transition`](Hardness.md#audithardnesseval_transition) · [`Hardness.extended_size`](Hardness.md#audithardnessextended_size) · [`Hardness.link_realizable`](Hardness.md#audithardnesslink_realizable) · [`Hardness.link_spec`](Hardness.md#audithardnesslink_spec) · [`Hardness.serial_length`](Hardness.md#audithardnessserial_length)

## [Audit/Hardness/Reduction.lean](../../Audit/Hardness/Reduction.lean)

### `Audit.Hardness.scope_conditions`

[Prueba](../../Audit/Hardness/Reduction.lean#L28) · [Axiomas](../axiomas.txt#L461) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Hardness.scope_conditions {M : Audit.Machine.Program} {n k : Nat} {x : Audit.Machine.Word}
  (h : Audit.Hardness.blockSize M n + Audit.Hardness.blockSize M n ≤ k) :
  Audit.QBF.wellScoped k (Audit.Hardness.conditions M n x)
```

**Citas directas** [`Hardness.scope_setBits`](Hardness.md#audithardnessscope_setbits)

### `Audit.Hardness.scope_matrix`

[Prueba](../../Audit/Hardness/Reduction.lean#L33) · [Axiomas](../axiomas.txt#L462) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 19

```lean
Audit.Hardness.scope_matrix {M : Audit.Machine.Program} {n k : Nat} {x : Audit.Machine.Word} (hn : 0 < n) :
  Audit.QBF.wellScoped (Audit.Hardness.quantifiers (Audit.Hardness.blockSize M n) k).length
    (Audit.Hardness.matrix M n k x)
```

**Citas directas** [`Hardness.scope_conditions`](Hardness.md#audithardnessscope_conditions) · [`Hardness.scope_reach`](Hardness.md#audithardnessscope_reach)

### `Audit.Hardness.eval_conditions`

[Prueba](../../Audit/Hardness/Reduction.lean#L40) · [Axiomas](../axiomas.txt#L463) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 9

```lean
Audit.Hardness.eval_conditions {M : Audit.Machine.Program} {n : Nat} {x v : Audit.Machine.Word} :
  Audit.QBF.eval v (Audit.Hardness.conditions M n x) = Bool.true ↔
    Audit.Hardness.Represents M n v 0 (Audit.Machine.start x) ∧
      Audit.Hardness.bit v (Audit.Hardness.blockSize M n + 1) = Bool.true
```

**Citas directas** [`Hardness.eval_conj`](Hardness.md#audithardnesseval_conj) · [`Hardness.eval_setBits`](Hardness.md#audithardnesseval_setbits) · [`Hardness.serial_length`](Hardness.md#audithardnessserial_length)

### `Audit.Hardness.instance_iff`

[Prueba](../../Audit/Hardness/Reduction.lean#L46) · [Axiomas](../axiomas.txt#L464) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 38

```lean
Audit.Hardness.instance_iff {M : Audit.Machine.Program} {n k : Nat} {x : Audit.Machine.Word} (hn : 0 < n) :
  Audit.QBF.TQBF (Audit.Hardness.instanceWord M n k x) ↔
    ∃ v,
      List.length v = Audit.Hardness.mid (Audit.Hardness.blockSize M n) 0 ∧
        (Audit.Hardness.Represents M n v 0 (Audit.Machine.start x) ∧
            Audit.Hardness.bit v (Audit.Hardness.blockSize M n + 1) = Bool.true) ∧
          Audit.Hardness.Checks M n 0 k v
```

**Citas directas** [`Hardness.eval_conditions`](Hardness.md#audithardnesseval_conditions) · [`Hardness.exBlock_spec`](Hardness.md#audithardnessexblock_spec) · [`Hardness.pull_conj`](Hardness.md#audithardnesspull_conj) · [`Hardness.scope_conditions`](Hardness.md#audithardnessscope_conditions) · [`Hardness.scope_matrix`](Hardness.md#audithardnessscope_matrix) · [`QBF.tqbf_spec`](General.md#auditqbftqbf_spec)

### `Audit.Hardness.instance_correct`

[Prueba](../../Audit/Hardness/Reduction.lean#L60) · [Axiomas](../axiomas.txt#L465) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 75

```lean
Audit.Hardness.instance_correct {M : Audit.Machine.Program} {n k : Nat} {x : Audit.Machine.Word}
  (hn : 0 < n) (hs : ∀ (i : Nat), Audit.Machine.space (Audit.Machine.det M Audit.Machine.empty x i) ≤ n) :
  Audit.QBF.TQBF (Audit.Hardness.instanceWord M n k x) ↔
    (Audit.Machine.det M Audit.Machine.empty x (2 ^ k)).out.getD Bool.false = Bool.true
```

**Citas directas** [`Hardness.checks_iff`](Hardness.md#audithardnesschecks_iff) · [`Hardness.contains_tab`](Hardness.md#audithardnesscontains_tab) · [`Hardness.fill_pair`](Hardness.md#audithardnessfill_pair) · [`Hardness.instance_iff`](Hardness.md#audithardnessinstance_iff) · [`Hardness.out_bit`](Hardness.md#audithardnessout_bit) · [`Hardness.serial_length`](Hardness.md#audithardnessserial_length) · [`Hardness.tab_length`](Hardness.md#audithardnesstab_length) · [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Hardness.reduce_correct`

[Prueba](../../Audit/Hardness/Reduction.lean#L87) · [Axiomas](../axiomas.txt#L466) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 95

```lean
Audit.Hardness.reduce_correct {M : Audit.Machine.Program} {p : Audit.Machine.Poly}
  {L : Audit.Machine.Language} (h : Audit.Machine.DSpace Audit.Machine.empty L M p)
  (x : Audit.Machine.Word) : L x ↔ Audit.QBF.TQBF (Audit.Hardness.reduce M p x)
```

**Citas directas** [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Hardness.instance_correct`](Hardness.md#audithardnessinstance_correct) · [`Hardness.space_clock`](Hardness.md#audithardnessspace_clock) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt)

## [Audit/Hardness/Transition.lean](../../Audit/Hardness/Transition.lean)

### `Audit.Hardness.eval_pop`

[Prueba](../../Audit/Hardness/Transition.lean#L35) · [Axiomas](../axiomas.txt#L467) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 8

```lean
Audit.Hardness.eval_pop {v x : Audit.Machine.Word} {s n : Nat}
  (h : Audit.Hardness.Contains v s (Audit.Hardness.stack n x)) (hn : 0 < n) (a b d : Audit.QBF.Matrix) :
  Audit.QBF.eval v (Audit.Hardness.popTest n s a b d) =
    Audit.QBF.eval v
      (match x, h with
      | [], h => a
      | Bool.false :: tail, h => b
      | Bool.true :: tail, h => d)
```

**Citas directas** [`Hardness.eval_mux`](Hardness.md#audithardnesseval_mux) · [`Hardness.stack_iff`](Hardness.md#audithardnessstack_iff)

### `Audit.Hardness.eval_instruction`

[Prueba](../../Audit/Hardness/Transition.lean#L44) · [Axiomas](../axiomas.txt#L468) · Parámetros externos 11 · De prueba 4 · Teoremas en el cierre 23

```lean
Audit.Hardness.eval_instruction {M : Audit.Machine.Program} {v : Audit.Machine.Word} {s t n : Nat}
  {c : Audit.Machine.Config} (h : Audit.Hardness.Represents M n v s c) (hs : Audit.Machine.space c ≤ n)
  (hn : 0 < n) (hr : c.out = Option.none) (i : Audit.Machine.Instr) :
  Audit.QBF.eval v (Audit.Hardness.instruction M n s t c.pc i) = Bool.true ↔
    Audit.Hardness.Represents M n v t (Audit.Machine.execute Audit.Machine.empty Bool.false c i)
```

**Citas directas** [`Hardness.eval_pop`](Hardness.md#audithardnesseval_pop) · [`Hardness.eval_update`](Hardness.md#audithardnesseval_update) · [`Hardness.rep_iff`](Hardness.md#audithardnessrep_iff)

### `Audit.Hardness.eval_stay`

[Prueba](../../Audit/Hardness/Transition.lean#L61) · [Axiomas](../axiomas.txt#L469) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 11

```lean
Audit.Hardness.eval_stay {M : Audit.Machine.Program} {v : Audit.Machine.Word} {s t n : Nat}
  {c : Audit.Machine.Config} (h : Audit.Hardness.Represents M n v s c) :
  Audit.QBF.eval v (Audit.Hardness.copy (Audit.Hardness.blockSize M n) s t) = Bool.true ↔
    Audit.Hardness.Represents M n v t c
```

**Citas directas** [`Hardness.Same.transfer`](Hardness.md#audithardnesssametransfer) · [`Hardness.eval_copy`](Hardness.md#audithardnesseval_copy) · [`Hardness.same_of_contains`](Hardness.md#audithardnesssame_of_contains) · [`Hardness.serial_length`](Hardness.md#audithardnessserial_length)

### `Audit.Hardness.eval_dispatch`

[Prueba](../../Audit/Hardness/Transition.lean#L67) · [Axiomas](../axiomas.txt#L470) · Parámetros externos 14 · De prueba 6 · Teoremas en el cierre 29

```lean
Audit.Hardness.eval_dispatch {M : Audit.Machine.Program} {v : Audit.Machine.Word} {s t n : Nat}
  {c : Audit.Machine.Config} (h : Audit.Hardness.Represents M n v s c) (hs : Audit.Machine.space c ≤ n)
  (hn : 0 < n) (hr : c.out = Option.none) (j : Nat) (l : Audit.Machine.Program) (hj : j ≤ c.pc)
  (hl : j + List.length l = List.length M) :
  Audit.QBF.eval v (Audit.Hardness.dispatch M n s t j l) = Bool.true ↔
    Audit.Hardness.Represents M n v t
      (match l[c.pc - j]? with
      | Option.none => c
      | Option.some i => Audit.Machine.execute Audit.Machine.empty Bool.false c i)
```

**Citas directas** [`Hardness.eval_instruction`](Hardness.md#audithardnesseval_instruction) · [`Hardness.eval_mux`](Hardness.md#audithardnesseval_mux) · [`Hardness.eval_stay`](Hardness.md#audithardnesseval_stay) · [`Hardness.rep_iff`](Hardness.md#audithardnessrep_iff)

### `Audit.Hardness.eval_transition`

[Prueba](../../Audit/Hardness/Transition.lean#L89) · [Axiomas](../axiomas.txt#L471) · Parámetros externos 9 · De prueba 3 · Teoremas en el cierre 30

```lean
Audit.Hardness.eval_transition {M : Audit.Machine.Program} {v : Audit.Machine.Word} {s t n : Nat}
  {c : Audit.Machine.Config} (h : Audit.Hardness.Represents M n v s c) (hs : Audit.Machine.space c ≤ n)
  (hn : 0 < n) :
  Audit.QBF.eval v (Audit.Hardness.transition M n s t) = Bool.true ↔
    Audit.Hardness.Represents M n v t (Audit.Machine.step M Audit.Machine.empty Bool.false c)
```

**Citas directas** [`Hardness.eval_dispatch`](Hardness.md#audithardnesseval_dispatch) · [`Hardness.eval_mux`](Hardness.md#audithardnesseval_mux) · [`Hardness.eval_stay`](Hardness.md#audithardnesseval_stay) · [`Hardness.rep_iff`](Hardness.md#audithardnessrep_iff)

### `Audit.Hardness.scope_pop`

[Prueba](../../Audit/Hardness/Transition.lean#L103) · [Axiomas](../axiomas.txt#L472) · Parámetros externos 10 · De prueba 4 · Teoremas en el cierre 1

```lean
Audit.Hardness.scope_pop {s n k : Nat} {a b d : Audit.QBF.Matrix} (hs : s + n < k)
  (ha : Audit.QBF.wellScoped k a) (hb : Audit.QBF.wellScoped k b) (hd : Audit.QBF.wellScoped k d) :
  Audit.QBF.wellScoped k (Audit.Hardness.popTest n s a b d)
```

**Citas directas** [`Hardness.scope_mux`](Hardness.md#audithardnessscope_mux)

### `Audit.Hardness.scope_instruction`

[Prueba](../../Audit/Hardness/Transition.lean#L108) · [Axiomas](../axiomas.txt#L473) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 11

```lean
Audit.Hardness.scope_instruction {M : Audit.Machine.Program} {s t n k : Nat}
  (hs : s + Audit.Hardness.blockSize M n ≤ k) (ht : t + Audit.Hardness.blockSize M n ≤ k) (hn : 0 < n)
  (j : Nat) (i : Audit.Machine.Instr) : Audit.QBF.wellScoped k (Audit.Hardness.instruction M n s t j i)
```

**Citas directas** [`Hardness.block_pos`](Hardness.md#audithardnessblock_pos) · [`Hardness.scope_pop`](Hardness.md#audithardnessscope_pop) · [`Hardness.scope_update`](Hardness.md#audithardnessscope_update)

### `Audit.Hardness.scope_dispatch`

[Prueba](../../Audit/Hardness/Transition.lean#L119) · [Axiomas](../axiomas.txt#L474) · Parámetros externos 11 · De prueba 4 · Teoremas en el cierre 13

```lean
Audit.Hardness.scope_dispatch {M : Audit.Machine.Program} {s t n k : Nat}
  (hs : s + Audit.Hardness.blockSize M n ≤ k) (ht : t + Audit.Hardness.blockSize M n ≤ k) (hn : 0 < n)
  (j : Nat) (l : Audit.Machine.Program) (hl : j + List.length l = List.length M) :
  Audit.QBF.wellScoped k (Audit.Hardness.dispatch M n s t j l)
```

**Citas directas** [`Hardness.block_pos`](Hardness.md#audithardnessblock_pos) · [`Hardness.scope_copy`](Hardness.md#audithardnessscope_copy) · [`Hardness.scope_instruction`](Hardness.md#audithardnessscope_instruction) · [`Hardness.scope_mux`](Hardness.md#audithardnessscope_mux)

### `Audit.Hardness.scope_transition`

[Prueba](../../Audit/Hardness/Transition.lean#L129) · [Axiomas](../axiomas.txt#L475) · Parámetros externos 8 · De prueba 3 · Teoremas en el cierre 14

```lean
Audit.Hardness.scope_transition {M : Audit.Machine.Program} {s t n k : Nat}
  (hs : s + Audit.Hardness.blockSize M n ≤ k) (ht : t + Audit.Hardness.blockSize M n ≤ k) (hn : 0 < n) :
  Audit.QBF.wellScoped k (Audit.Hardness.transition M n s t)
```

**Citas directas** [`Hardness.block_pos`](Hardness.md#audithardnessblock_pos) · [`Hardness.scope_copy`](Hardness.md#audithardnessscope_copy) · [`Hardness.scope_dispatch`](Hardness.md#audithardnessscope_dispatch) · [`Hardness.scope_mux`](Hardness.md#audithardnessscope_mux)
