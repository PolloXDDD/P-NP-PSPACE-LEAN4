# Firmas de QBF

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/QBF/MatrixSpace.lean](../../Audit/QBF/MatrixSpace.lean)

### `Audit.QBF.Reader.stack_bound`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L19) · [Axiomas](../axiomas.txt#L749) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.stack_bound (s : List Audit.QBF.Reader.Frame) : s.length ≤ Audit.QBF.Reader.weight s
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.rank_decreases`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L24) · [Axiomas](../axiomas.txt#L750) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.rank_decreases (v : Audit.Machine.Word) (c : Audit.QBF.Reader.Cursor)
  (h : Audit.QBF.Reader.active c = Bool.true) :
  Audit.QBF.Reader.rank (Audit.QBF.Reader.next v c) < Audit.QBF.Reader.rank c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.width_bound`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L41) · [Axiomas](../axiomas.txt#L751) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.QBF.Reader.width_bound (c : Audit.QBF.Reader.Cursor) :
  Audit.Compiler.width c ≤ 6 * Audit.QBF.Reader.rank c + 12
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`QBF.Reader.stack_bound`](QBF.md#auditqbfreaderstack_bound) · [`QBF.Reader.stack_width`](QBF.md#auditqbfreaderstack_width)

### `Audit.QBF.Reader.terminates`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L53) · [Axiomas](../axiomas.txt#L752) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 15

```lean
Audit.QBF.Reader.terminates (v : Audit.Machine.Word) (c : Audit.QBF.Reader.Cursor) (n N : Nat)
  (hn : Audit.QBF.Reader.rank c ≤ n) (hs : 2 * List.length v + 6 * n + 13 ≤ N) :
  ∃ d k,
    k ≤ n ∧
      Audit.Compiler.Trace Audit.QBF.Reader.scanning Audit.QBF.Reader.scanStep N (v, c) (v, d) k ∧
        (Audit.QBF.Reader.result d = Bool.true ↔ Audit.QBF.Reader.good v c)
```

**Citas directas** [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`QBF.Reader.invariant`](QBF.md#auditqbfreaderinvariant) · [`QBF.Reader.rank_decreases`](QBF.md#auditqbfreaderrank_decreases) · [`QBF.Reader.terminal`](QBF.md#auditqbfreaderterminal) · [`QBF.Reader.width_bound`](QBF.md#auditqbfreaderwidth_bound)

### `Audit.QBF.Reader.drive_spec`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L81) · [Axiomas](../axiomas.txt#L753) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 8

```lean
Audit.QBF.Reader.drive_spec (v : Audit.Machine.Word) (t : Nat) (c : Audit.QBF.Reader.Cursor)
  (h : Audit.QBF.Reader.rank c ≤ t) : Audit.QBF.Reader.drive v t c = Bool.true ↔ Audit.QBF.Reader.good v c
```

**Citas directas** [`QBF.Reader.invariant`](QBF.md#auditqbfreaderinvariant) · [`QBF.Reader.rank_decreases`](QBF.md#auditqbfreaderrank_decreases) · [`QBF.Reader.terminal`](QBF.md#auditqbfreaderterminal)

### `Audit.QBF.Reader.check_spec`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L101) · [Axiomas](../axiomas.txt#L754) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 10

```lean
Audit.QBF.Reader.check_spec (w v : Audit.Machine.Word) :
  Audit.QBF.Reader.check (w, v) = Bool.true ↔ Audit.QBF.Reader.MatrixTrue w v
```

**Citas directas** [`QBF.Reader.drive_spec`](QBF.md#auditqbfreaderdrive_spec) · [`QBF.Reader.initial`](QBF.md#auditqbfreaderinitial)

### `Audit.QBF.Reader.can_check`

[Prueba](../../Audit/QBF/MatrixSpace.lean#L104) · [Axiomas](../axiomas.txt#L755) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 137

```lean
Audit.QBF.Reader.can_check {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O Audit.QBF.Reader.check
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`QBF.Reader.can_active`](QBF.md#auditqbfreadercan_active) · [`QBF.Reader.can_need`](QBF.md#auditqbfreadercan_need) · [`QBF.Reader.can_read`](QBF.md#auditqbfreadercan_read) · [`QBF.Reader.can_result`](QBF.md#auditqbfreadercan_result) · [`QBF.Reader.check_spec`](QBF.md#auditqbfreadercheck_spec) · [`QBF.Reader.initial`](QBF.md#auditqbfreaderinitial) · [`QBF.Reader.terminates`](QBF.md#auditqbfreaderterminates)

## [Audit/QBF/Prefix.lean](../../Audit/QBF/Prefix.lean)

### `Audit.QBF.bits_roundtrip`

[Prueba](../../Audit/QBF/Prefix.lean#L15) · [Axiomas](../axiomas.txt#L756) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.bits_roundtrip (bs : Audit.Machine.Word) :
  List.map Audit.QBF.quantBit (List.map Audit.QBF.ofBit bs) = bs
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.put_eq_pack`

[Prueba](../../Audit/QBF/Prefix.lean#L20) · [Axiomas](../axiomas.txt#L757) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.put_eq_pack (qs : List Audit.QBF.Quant) (m : Audit.Machine.Word) :
  Audit.QBF.put qs m = Audit.Compiler.pack (List.map Audit.QBF.quantBit qs) m
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.strip_pack`

[Prueba](../../Audit/QBF/Prefix.lean#L29) · [Axiomas](../axiomas.txt#L758) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.strip_pack (q w y : Audit.Machine.Word) :
  Audit.QBF.strip (Audit.Compiler.pack q w) y = (Bool.true :: w, List.reverse q ++ y)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.strip_inv`

[Prueba](../../Audit/QBF/Prefix.lean#L37) · [Axiomas](../axiomas.txt#L759) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.QBF.strip_inv (w y z a : Audit.Machine.Word) (h : Audit.QBF.strip w y = (Bool.true :: z, a)) :
  ∃ q, w = Audit.Compiler.pack q z ∧ a = List.reverse q ++ y
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.strip_trace`

[Prueba](../../Audit/QBF/Prefix.lean#L53) · [Axiomas](../axiomas.txt#L760) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.QBF.strip_trace (w y : Audit.Machine.Word) (N : Nat) (h : 2 * List.length w + 1 + List.length y ≤ N) :
  ∃ k,
    k ≤ List.length w ∧
      Audit.Compiler.Trace Audit.QBF.reading Audit.QBF.consume N (w, y) (Audit.QBF.strip w y) k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.can_strip`

[Prueba](../../Audit/QBF/Prefix.lean#L63) · [Axiomas](../axiomas.txt#L761) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 89

```lean
Audit.QBF.can_strip {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O fun w => Audit.QBF.strip w []
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`QBF.strip_trace`](QBF.md#auditqbfstrip_trace)

### `Audit.QBF.prefix_valid`

[Prueba](../../Audit/QBF/Prefix.lean#L75) · [Axiomas](../axiomas.txt#L762) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.QBF.prefix_valid (qs : List Audit.QBF.Quant) (m : Audit.Machine.Word) :
  Audit.QBF.validPrefix (Audit.QBF.put qs m) = Bool.true ∧
    Audit.QBF.matrixPart (Audit.QBF.put qs m) = m ∧
      Audit.QBF.quantPart (Audit.QBF.put qs m) = List.map Audit.QBF.quantBit qs
```

**Citas directas** [`QBF.put_eq_pack`](QBF.md#auditqbfput_eq_pack) · [`QBF.strip_pack`](QBF.md#auditqbfstrip_pack)

### `Audit.QBF.prefix_recover`

[Prueba](../../Audit/QBF/Prefix.lean#L80) · [Axiomas](../axiomas.txt#L763) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.QBF.prefix_recover {w : Audit.Machine.Word} (h : Audit.QBF.validPrefix w = Bool.true) :
  w = Audit.QBF.put (List.map Audit.QBF.ofBit (Audit.QBF.quantPart w)) (Audit.QBF.matrixPart w)
```

**Citas directas** [`QBF.bits_roundtrip`](QBF.md#auditqbfbits_roundtrip) · [`QBF.put_eq_pack`](QBF.md#auditqbfput_eq_pack) · [`QBF.strip_inv`](QBF.md#auditqbfstrip_inv)

## [Audit/QBF/Reader.lean](../../Audit/QBF/Reader.lean)

### `Audit.QBF.Reader.initial`

[Prueba](../../Audit/QBF/Reader.lean#L66) · [Axiomas](../axiomas.txt#L764) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.initial (w v : Audit.Machine.Word) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.need w []) ↔ Audit.QBF.Reader.MatrixTrue w v
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.terminal`

[Prueba](../../Audit/QBF/Reader.lean#L74) · [Axiomas](../axiomas.txt#L765) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.terminal {c : Audit.QBF.Reader.Cursor} (v : Audit.Machine.Word)
  (h : Audit.QBF.Reader.active c = Bool.false) :
  Audit.QBF.Reader.good v c ↔ Audit.QBF.Reader.result c = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.need_var`

[Prueba](../../Audit/QBF/Reader.lean#L80) · [Axiomas](../axiomas.txt#L766) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.need_var (v w : Audit.Machine.Word) (s : List Audit.QBF.Reader.Frame) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.index w s 0) ↔
    Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.need (Bool.false :: Bool.false :: w) s)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.need_neg`

[Prueba](../../Audit/QBF/Reader.lean#L90) · [Axiomas](../axiomas.txt#L767) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.need_neg (v w : Audit.Machine.Word) (s : List Audit.QBF.Reader.Frame) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.need w (Audit.QBF.Reader.Frame.neg :: s)) ↔
    Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.need (Bool.false :: Bool.true :: w) s)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.need_binary`

[Prueba](../../Audit/QBF/Reader.lean#L99) · [Axiomas](../axiomas.txt#L768) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.need_binary (v w : Audit.Machine.Word) (s : List Audit.QBF.Reader.Frame) (d : Bool) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.need w (Audit.QBF.Reader.Frame.left d :: s)) ↔
    Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.need (Bool.true :: d :: w) s)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.index_more`

[Prueba](../../Audit/QBF/Reader.lean#L111) · [Axiomas](../axiomas.txt#L769) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.index_more (v w : Audit.Machine.Word) (s : List Audit.QBF.Reader.Frame) (i : Nat) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.index w s (i + 1)) ↔
    Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.index (Bool.false :: w) s i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.index_end`

[Prueba](../../Audit/QBF/Reader.lean#L122) · [Axiomas](../axiomas.txt#L770) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.index_end (v w : Audit.Machine.Word) (s : List Audit.QBF.Reader.Frame) (i : Nat) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.next v (Audit.QBF.Reader.Cursor.index (Bool.true :: w) s i)) ↔
    Audit.QBF.Reader.good v (Audit.QBF.Reader.Cursor.index (Bool.true :: w) s i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.invariant`

[Prueba](../../Audit/QBF/Reader.lean#L137) · [Axiomas](../axiomas.txt#L771) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.QBF.Reader.invariant (v : Audit.Machine.Word) (c : Audit.QBF.Reader.Cursor) :
  Audit.QBF.Reader.good v (Audit.QBF.Reader.next v c) ↔ Audit.QBF.Reader.good v c
```

**Citas directas** [`QBF.Reader.index_end`](QBF.md#auditqbfreaderindex_end) · [`QBF.Reader.index_more`](QBF.md#auditqbfreaderindex_more) · [`QBF.Reader.need_binary`](QBF.md#auditqbfreaderneed_binary) · [`QBF.Reader.need_neg`](QBF.md#auditqbfreaderneed_neg) · [`QBF.Reader.need_var`](QBF.md#auditqbfreaderneed_var)

## [Audit/QBF/ReaderCode.lean](../../Audit/QBF/ReaderCode.lean)

### `Audit.QBF.Reader.stack_width`

[Prueba](../../Audit/QBF/ReaderCode.lean#L15) · [Axiomas](../axiomas.txt#L772) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.QBF.Reader.stack_width (s : List Audit.QBF.Reader.Frame) : Audit.Compiler.width s = 3 * s.length
```

Sin citas directas a otros teoremas del inventario.

### `Audit.QBF.Reader.can_parts`

[Prueba](../../Audit/QBF/ReaderCode.lean#L36) · [Axiomas](../axiomas.txt#L773) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.QBF.Reader.can_parts {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.QBF.Reader.Cursor} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.parts (f x)
```

**Citas directas** [`Compiler.Can.recode`](Compiler.md#auditcompilercanrecode)

### `Audit.QBF.Reader.can_cursor`

[Prueba](../../Audit/QBF/ReaderCode.lean#L40) · [Axiomas](../axiomas.txt#L774) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.QBF.Reader.can_cursor {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.QBF.Reader.Cursor}
  (h : Audit.Compiler.Can r O fun x => Audit.QBF.Reader.parts (f x)) : Audit.Compiler.Can r O f
```

**Citas directas** [`Compiler.Can.recode`](Compiler.md#auditcompilercanrecode)

### `Audit.QBF.Reader.can_need`

[Prueba](../../Audit/QBF/ReaderCode.lean#L43) · [Axiomas](../axiomas.txt#L775) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 61

```lean
Audit.QBF.Reader.can_need {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {w : α → Audit.Machine.Word} {s : α → List Audit.QBF.Reader.Frame}
  (hw : Audit.Compiler.Can r O w) (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.Cursor.need (w x) (s x)
```

**Citas directas** [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`QBF.Reader.can_cursor`](QBF.md#auditqbfreadercan_cursor)

### `Audit.QBF.Reader.can_index`

[Prueba](../../Audit/QBF/ReaderCode.lean#L47) · [Axiomas](../axiomas.txt#L776) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 61

```lean
Audit.QBF.Reader.can_index {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {w : α → Audit.Machine.Word} {s : α → List Audit.QBF.Reader.Frame}
  {i : α → Nat} (hw : Audit.Compiler.Can r O w) (hs : Audit.Compiler.Can r O s)
  (hi : Audit.Compiler.Can r O i) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.Cursor.index (w x) (s x) (i x)
```

**Citas directas** [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`QBF.Reader.can_cursor`](QBF.md#auditqbfreadercan_cursor)

### `Audit.QBF.Reader.can_give`

[Prueba](../../Audit/QBF/ReaderCode.lean#L52) · [Axiomas](../axiomas.txt#L777) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 61

```lean
Audit.QBF.Reader.can_give {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {w : α → Audit.Machine.Word} {s : α → List Audit.QBF.Reader.Frame}
  {b : α → Bool} (hw : Audit.Compiler.Can r O w) (hs : Audit.Compiler.Can r O s)
  (hb : Audit.Compiler.Can r O b) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.Cursor.give (w x) (s x) (b x)
```

**Citas directas** [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`QBF.Reader.can_cursor`](QBF.md#auditqbfreadercan_cursor)

### `Audit.QBF.Reader.can_stack_empty`

[Prueba](../../Audit/QBF/ReaderCode.lean#L57) · [Axiomas](../axiomas.txt#L778) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 51

```lean
Audit.QBF.Reader.can_stack_empty {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {s : α → List Audit.QBF.Reader.Frame} (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => (s x).isEmpty
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits)

### `Audit.QBF.Reader.can_stack_tail`

[Prueba](../../Audit/QBF/ReaderCode.lean#L65) · [Axiomas](../axiomas.txt#L779) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 45

```lean
Audit.QBF.Reader.can_stack_tail {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {s : α → List Audit.QBF.Reader.Frame} (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => (s x).tail
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits)

### `Audit.QBF.Reader.can_neg`

[Prueba](../../Audit/QBF/ReaderCode.lean#L73) · [Axiomas](../axiomas.txt#L780) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 73

```lean
Audit.QBF.Reader.can_neg {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {s : α → List Audit.QBF.Reader.Frame} (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.Frame.neg :: s x
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.QBF.Reader.can_left`

[Prueba](../../Audit/QBF/ReaderCode.lean#L78) · [Axiomas](../axiomas.txt#L781) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 73

```lean
Audit.QBF.Reader.can_left {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {s : α → List Audit.QBF.Reader.Frame} {d : α → Bool}
  (hd : Audit.Compiler.Can r O d) (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.Frame.left (d x) :: s x
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.QBF.Reader.can_right`

[Prueba](../../Audit/QBF/ReaderCode.lean#L83) · [Axiomas](../axiomas.txt#L782) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 73

```lean
Audit.QBF.Reader.can_right {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {s : α → List Audit.QBF.Reader.Frame} {d b : α → Bool}
  (hd : Audit.Compiler.Can r O d) (hb : Audit.Compiler.Can r O b) (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.Frame.right (d x) (b x) :: s x
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.QBF.Reader.can_read_need`

[Prueba](../../Audit/QBF/ReaderCode.lean#L88) · [Axiomas](../axiomas.txt#L783) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 84

```lean
Audit.QBF.Reader.can_read_need {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {w : α → Audit.Machine.Word} {s : α → List Audit.QBF.Reader.Frame}
  {v : α → Audit.Machine.Word} (hw : Audit.Compiler.Can r O w) (hs : Audit.Compiler.Can r O s) :
  Audit.Compiler.Can r O fun x => Audit.QBF.Reader.next (v x) (Audit.QBF.Reader.Cursor.need (w x) (s x))
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`QBF.Reader.can_index`](QBF.md#auditqbfreadercan_index) · [`QBF.Reader.can_left`](QBF.md#auditqbfreadercan_left) · [`QBF.Reader.can_need`](QBF.md#auditqbfreadercan_need) · [`QBF.Reader.can_neg`](QBF.md#auditqbfreadercan_neg)

### `Audit.QBF.Reader.can_read_index`

[Prueba](../../Audit/QBF/ReaderCode.lean#L98) · [Axiomas](../axiomas.txt#L784) · Parámetros externos 12 · De prueba 4 · Teoremas en el cierre 104

```lean
Audit.QBF.Reader.can_read_index {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {w : α → Audit.Machine.Word} {s : α → List Audit.QBF.Reader.Frame}
  {v : α → Audit.Machine.Word} {i : α → Nat} (hw : Audit.Compiler.Can r O w) (hs : Audit.Compiler.Can r O s)
  (hv : Audit.Compiler.Can r O v) (hi : Audit.Compiler.Can r O i) :
  Audit.Compiler.Can r O fun x =>
    Audit.QBF.Reader.next (v x) (Audit.QBF.Reader.Cursor.index (w x) (s x) (i x))
```

**Citas directas** [`Compiler.Can.atD`](Compiler.md#auditcompilercanatd) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.lt`](Compiler.md#auditcompilercanlt) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`QBF.Reader.can_give`](QBF.md#auditqbfreadercan_give) · [`QBF.Reader.can_index`](QBF.md#auditqbfreadercan_index)

### `Audit.QBF.Reader.can_read_give`

[Prueba](../../Audit/QBF/ReaderCode.lean#L108) · [Axiomas](../axiomas.txt#L785) · Parámetros externos 11 · De prueba 3 · Teoremas en el cierre 88

```lean
Audit.QBF.Reader.can_read_give {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {w : α → Audit.Machine.Word} {s : α → List Audit.QBF.Reader.Frame}
  {v : α → Audit.Machine.Word} {b : α → Bool} (hw : Audit.Compiler.Can r O w)
  (hs : Audit.Compiler.Can r O s) (hb : Audit.Compiler.Can r O b) :
  Audit.Compiler.Can r O fun x =>
    Audit.QBF.Reader.next (v x) (Audit.QBF.Reader.Cursor.give (w x) (s x) (b x))
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.or`](Compiler.md#auditcompilercanor) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`QBF.Reader.can_give`](QBF.md#auditqbfreadercan_give) · [`QBF.Reader.can_need`](QBF.md#auditqbfreadercan_need) · [`QBF.Reader.can_right`](QBF.md#auditqbfreadercan_right) · [`QBF.Reader.can_stack_empty`](QBF.md#auditqbfreadercan_stack_empty) · [`QBF.Reader.can_stack_tail`](QBF.md#auditqbfreadercan_stack_tail)

### `Audit.QBF.Reader.can_read`

[Prueba](../../Audit/QBF/ReaderCode.lean#L123) · [Axiomas](../axiomas.txt#L786) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 118

```lean
Audit.QBF.Reader.can_read {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O fun z => Audit.QBF.Reader.next z.fst z.snd
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`QBF.Reader.can_parts`](QBF.md#auditqbfreadercan_parts) · [`QBF.Reader.can_read_give`](QBF.md#auditqbfreadercan_read_give) · [`QBF.Reader.can_read_index`](QBF.md#auditqbfreadercan_read_index) · [`QBF.Reader.can_read_need`](QBF.md#auditqbfreadercan_read_need)

### `Audit.QBF.Reader.can_active`

[Prueba](../../Audit/QBF/ReaderCode.lean#L137) · [Axiomas](../axiomas.txt#L787) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 101

```lean
Audit.QBF.Reader.can_active {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O Audit.QBF.Reader.active
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.lt`](Compiler.md#auditcompilercanlt) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.or`](Compiler.md#auditcompilercanor) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`QBF.Reader.can_parts`](QBF.md#auditqbfreadercan_parts) · [`QBF.Reader.can_stack_empty`](QBF.md#auditqbfreadercan_stack_empty)

### `Audit.QBF.Reader.can_result`

[Prueba](../../Audit/QBF/ReaderCode.lean#L144) · [Axiomas](../axiomas.txt#L788) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 99

```lean
Audit.QBF.Reader.can_result {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O Audit.QBF.Reader.result
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`QBF.Reader.can_parts`](QBF.md#auditqbfreadercan_parts) · [`QBF.Reader.can_stack_empty`](QBF.md#auditqbfreadercan_stack_empty)

## [Audit/QBF/Space.lean](../../Audit/QBF/Space.lean)

### `Audit.QBF.truthTree_spec`

[Prueba](../../Audit/QBF/Space.lean#L12) · [Axiomas](../axiomas.txt#L789) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 15

```lean
Audit.QBF.truthTree_spec (w : Audit.Machine.Word) (qs : List Audit.QBF.Quant) (v : Audit.Machine.Word) :
  Audit.QBF.truthTree w (List.map Audit.QBF.quantBit qs) v = Bool.true ↔
    ∃ m,
      w = Audit.QBF.write m [] ∧
        Audit.QBF.wellScoped (List.length v + qs.length) m ∧ Audit.QBF.quantified m qs v
```

**Citas directas** [`Compiler.Tree.combine_all`](Compiler.md#auditcompilertreecombine_all) · [`Compiler.Tree.combine_ex`](Compiler.md#auditcompilertreecombine_ex) · [`QBF.write_unique`](General.md#auditqbfwrite_unique)

### `Audit.QBF.treeCheck_spec`

[Prueba](../../Audit/QBF/Space.lean#L45) · [Axiomas](../axiomas.txt#L790) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 22

```lean
Audit.QBF.treeCheck_spec (w : Audit.Machine.Word) : Audit.QBF.treeCheck w = Bool.true ↔ Audit.QBF.TQBF w
```

**Citas directas** [`QBF.bits_roundtrip`](QBF.md#auditqbfbits_roundtrip) · [`QBF.prefix_recover`](QBF.md#auditqbfprefix_recover) · [`QBF.prefix_valid`](QBF.md#auditqbfprefix_valid) · [`QBF.truthTree_spec`](QBF.md#auditqbftruthtree_spec)

### `Audit.QBF.treeCheck_space`

[Prueba](../../Audit/QBF/Space.lean#L61) · [Axiomas](../axiomas.txt#L791) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 150

```lean
Audit.QBF.treeCheck_space :
  Audit.Compiler.Can Audit.Compiler.Resource.space Audit.Machine.empty Audit.QBF.treeCheck
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.reverse`](Compiler.md#auditcompilercanreverse) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.Tree.can_value`](Compiler.md#auditcompilertreecan_value) · [`QBF.Reader.can_check`](QBF.md#auditqbfreadercan_check) · [`QBF.can_strip`](QBF.md#auditqbfcan_strip)

### `Audit.QBF.tqbf_in_PSPACE`

[Prueba](../../Audit/QBF/Space.lean#L65) · [Axiomas](../axiomas.txt#L792) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 170

```lean
Audit.QBF.tqbf_in_PSPACE : Audit.Machine.PSPACE Audit.QBF.TQBF
```

**Citas directas** [`Compiler.Can.space_decides`](Compiler.md#auditcompilercanspace_decides) · [`QBF.treeCheck_space`](QBF.md#auditqbftreecheck_space) · [`QBF.treeCheck_spec`](QBF.md#auditqbftreecheck_spec)

### `Audit.QBF.space_oracle_closed`

[Prueba](../../Audit/QBF/Space.lean#L67) · [Axiomas](../axiomas.txt#L793) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 204

```lean
Audit.QBF.space_oracle_closed : Audit.Machine.PSPACEWith Audit.QBF.A = Audit.Machine.PSPACE
```

**Citas directas** [`Compiler.oracle_space_eq`](Compiler.md#auditcompileroracle_space_eq) · [`QBF.oracle_language`](General.md#auditqbforacle_language) · [`QBF.tqbf_in_PSPACE`](QBF.md#auditqbftqbf_in_pspace)

### `Audit.QBF.np_A_upper`

[Prueba](../../Audit/QBF/Space.lean#L70) · [Axiomas](../axiomas.txt#L794) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 218

```lean
Audit.QBF.np_A_upper : Audit.Machine.Included (Audit.Machine.NPWith Audit.QBF.A) Audit.Machine.PSPACE
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`QBF.space_oracle_closed`](QBF.md#auditqbfspace_oracle_closed)
