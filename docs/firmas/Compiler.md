# Firmas de Compiler

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Compiler/Basic.lean](../../Audit/Compiler/Basic.lean)

### `Audit.Compiler.Can.recode`

[Prueba](../../Audit/Compiler/Basic.lean#L9) · [Axiomas](../axiomas.txt#L61) · Parámetros externos 16 · De prueba 3 · Teoremas en el cierre 0

```lean
Audit.Compiler.Can.recode {α β γ δ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] [Audit.Compiler.Data δ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {f : α → β} (h : Audit.Compiler.Can r O f) {i : γ → α} {g : γ → δ}
  (hi : ∀ (x : γ), Audit.Compiler.Data.bits (i x) = Audit.Compiler.Data.bits x)
  (ho : ∀ (x : γ), Audit.Compiler.Data.bits (f (i x)) = Audit.Compiler.Data.bits (g x)) :
  Audit.Compiler.Can r O g
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.can_bits`

[Prueba](../../Audit/Compiler/Basic.lean#L19) · [Axiomas](../axiomas.txt#L62) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 19

```lean
Audit.Compiler.can_bits {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} : Audit.Compiler.Can r O fun x => Audit.Compiler.Data.bits x
```

**Citas directas** [`Compiler.Can.recode`](Compiler.md#auditcompilercanrecode) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id)

### `Audit.Compiler.Can.decode`

[Prueba](../../Audit/Compiler/Basic.lean#L22) · [Axiomas](../axiomas.txt#L63) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Compiler.Can.decode {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} {g : α → β}
  (h : Audit.Compiler.Can r O f) (he : ∀ (a : α), f a = Audit.Compiler.Data.bits (g a)) :
  Audit.Compiler.Can r O g
```

**Citas directas** [`Compiler.Can.recode`](Compiler.md#auditcompilercanrecode)

### `Audit.Compiler.popX_exec`

[Prueba](../../Audit/Compiler/Basic.lean#L28) · [Axiomas](../axiomas.txt#L64) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 19

```lean
Audit.Compiler.popX_exec {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {s : Audit.Compiler.Tapes}
  {x y : Audit.Machine.Word} {b : Bool} {f : Option Bool → Audit.Compiler.Cmd} {n : Nat}
  (h : Audit.Compiler.Exec r O (f (Option.some b)) { x := x, y := y } s n) :
  Audit.Compiler.Exec r O (Audit.Compiler.popX f) { x := b :: x, y := y } s
    (r.join (r.cost (List.length x + 1 + List.length y) 1) n)
```

**Citas directas** [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons)

### `Audit.Compiler.popX_nil`

[Prueba](../../Audit/Compiler/Basic.lean#L33) · [Axiomas](../axiomas.txt#L65) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 19

```lean
Audit.Compiler.popX_nil {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {s : Audit.Compiler.Tapes}
  {y : Audit.Machine.Word} {f : Option Bool → Audit.Compiler.Cmd} {n : Nat}
  (h : Audit.Compiler.Exec r O (f Option.none) { x := [], y := y } s n) :
  Audit.Compiler.Exec r O (Audit.Compiler.popX f) { x := [], y := y } s
    (r.join (r.cost (0 + List.length y) 1) n)
```

**Citas directas** [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.read_nil`](Compiler.md#auditcompilerread_nil)

### `Audit.Compiler.select_exec`

[Prueba](../../Audit/Compiler/Basic.lean#L41) · [Axiomas](../axiomas.txt#L66) · Parámetros externos 10 · De prueba 1 · Teoremas en el cierre 22

```lean
Audit.Compiler.select_exec {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {x y : Audit.Machine.Word} {b : Bool} {c d : Audit.Compiler.Cmd} {s : Audit.Compiler.Tapes} {n : Nat}
  (h :
    Audit.Compiler.Exec r O (if b = Bool.true then c else d) { x := x, y := y } s
      (r.cost (List.length y) n)) :
  Audit.Compiler.Exec r O (Audit.Compiler.selectCmd c d) { x := Audit.Compiler.pack [b] x, y := y } s
    (r.cost (List.length y) (List.length x + n + 4))
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.popX_exec`](Compiler.md#auditcompilerpopx_exec)

### `Audit.Compiler.can_select`

[Prueba](../../Audit/Compiler/Basic.lean#L52) · [Axiomas](../axiomas.txt#L67) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 29

```lean
Audit.Compiler.can_select {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {g h : α → β} (hg : Audit.Compiler.Can r O g)
  (hh : Audit.Compiler.Can r O h) :
  Audit.Compiler.Can r O fun z => if z.fst = Bool.true then g z.snd else h z.snd
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.select_exec`](Compiler.md#auditcompilerselect_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.Can.cond`

[Prueba](../../Audit/Compiler/Basic.lean#L68) · [Axiomas](../axiomas.txt#L68) · Parámetros externos 12 · De prueba 3 · Teoremas en el cierre 63

```lean
Audit.Compiler.Can.cond {β γ : Type} [Audit.Compiler.Data β] [Audit.Compiler.Data γ]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : γ → Bool} {g h : γ → β}
  (hf : Audit.Compiler.Can r O f) (hg : Audit.Compiler.Can r O g) (hh : Audit.Compiler.Can r O h) :
  Audit.Compiler.Can r O fun x => if f x = Bool.true then g x else h x
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_select`](Compiler.md#auditcompilercan_select)

### `Audit.Compiler.Can.not`

[Prueba](../../Audit/Compiler/Basic.lean#L72) · [Axiomas](../axiomas.txt#L69) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 68

```lean
Audit.Compiler.Can.not {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Bool} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => !f x
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.Can.and`

[Prueba](../../Audit/Compiler/Basic.lean#L75) · [Axiomas](../axiomas.txt#L70) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 68

```lean
Audit.Compiler.Can.and {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Bool} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun x => f x && g x
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.Can.or`

[Prueba](../../Audit/Compiler/Basic.lean#L79) · [Axiomas](../axiomas.txt#L71) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 68

```lean
Audit.Compiler.Can.or {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Bool} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun x => f x || g x
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.can_cons`

[Prueba](../../Audit/Compiler/Basic.lean#L83) · [Axiomas](../axiomas.txt#L72) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Compiler.can_cons {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} (b : Bool) :
  Audit.Compiler.Can r O fun w => b :: w
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Compiler.Can.cons`

[Prueba](../../Audit/Compiler/Basic.lean#L87) · [Axiomas](../axiomas.txt#L73) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 66

```lean
Audit.Compiler.Can.cons {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Bool} {g : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun x => f x :: g x
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons)

### `Audit.Compiler.can_tail`

[Prueba](../../Audit/Compiler/Basic.lean#L92) · [Axiomas](../axiomas.txt#L74) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 31

```lean
Audit.Compiler.can_tail {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O fun w => List.tail w
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.popX_exec`](Compiler.md#auditcompilerpopx_exec) · [`Compiler.popX_nil`](Compiler.md#auditcompilerpopx_nil) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.can_head`

[Prueba](../../Audit/Compiler/Basic.lean#L99) · [Axiomas](../axiomas.txt#L75) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 38

```lean
Audit.Compiler.can_head {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} (f : Option Bool → Bool) :
  Audit.Compiler.Can r O fun w => f (List.head? w)
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.popX_exec`](Compiler.md#auditcompilerpopx_exec) · [`Compiler.popX_nil`](Compiler.md#auditcompilerpopx_nil) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Compiler.Can.tail`

[Prueba](../../Audit/Compiler/Basic.lean#L111) · [Axiomas](../axiomas.txt#L76) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 40

```lean
Audit.Compiler.Can.tail {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => List.tail (f x)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_tail`](Compiler.md#auditcompilercan_tail)

### `Audit.Compiler.Can.head`

[Prueba](../../Audit/Compiler/Basic.lean#L114) · [Axiomas](../axiomas.txt#L77) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 47

```lean
Audit.Compiler.Can.head {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => List.headD (f x) Bool.false
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_head`](Compiler.md#auditcompilercan_head)

### `Audit.Compiler.Can.isEmpty`

[Prueba](../../Audit/Compiler/Basic.lean#L118) · [Axiomas](../axiomas.txt#L78) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 47

```lean
Audit.Compiler.Can.isEmpty {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => List.isEmpty (f x)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_head`](Compiler.md#auditcompilercan_head)

### `Audit.Compiler.can_query`

[Prueba](../../Audit/Compiler/Basic.lean#L121) · [Axiomas](../axiomas.txt#L79) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 36

```lean
Audit.Compiler.can_query {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} : Audit.Compiler.Can r O O
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Compiler.Can.succ`

[Prueba](../../Audit/Compiler/Basic.lean#L130) · [Axiomas](../axiomas.txt#L80) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 36

```lean
Audit.Compiler.Can.succ {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Nat} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => f x + 1
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons)

### `Audit.Compiler.Can.pred`

[Prueba](../../Audit/Compiler/Basic.lean#L133) · [Axiomas](../axiomas.txt#L81) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 45

```lean
Audit.Compiler.Can.pred {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Nat} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => f x - 1
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.decode`](Compiler.md#auditcompilercandecode) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits)

### `Audit.Compiler.Can.isZero`

[Prueba](../../Audit/Compiler/Basic.lean#L139) · [Axiomas](../axiomas.txt#L82) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 51

```lean
Audit.Compiler.Can.isZero {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Nat} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun x => f x == 0
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits)

## [Audit/Compiler/Bounds.lean](../../Audit/Compiler/Bounds.lean)

### `Audit.Machine.Poly.mono`

[Prueba](../../Audit/Compiler/Bounds.lean#L12) · [Axiomas](../axiomas.txt#L83) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Machine.Poly.mono (p : Audit.Machine.Poly) {i j : Nat} (h : i ≤ j) : p.eval i ≤ p.eval j
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.Poly.add_bound`

[Prueba](../../Audit/Compiler/Bounds.lean#L15) · [Axiomas](../axiomas.txt#L84) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.Poly.add_bound (p q : Audit.Machine.Poly) (n : Nat) : p.eval n + q.eval n ≤ (p.add q).eval n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.Poly.mul_eq`

[Prueba](../../Audit/Compiler/Bounds.lean#L22) · [Axiomas](../axiomas.txt#L85) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.Poly.mul_eq (p q : Audit.Machine.Poly) (n : Nat) : p.eval n * q.eval n = (p.mul q).eval n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Machine.Poly.comp_bound`

[Prueba](../../Audit/Compiler/Bounds.lean#L27) · [Axiomas](../axiomas.txt#L86) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Machine.Poly.comp_bound (p q : Audit.Machine.Poly) (n : Nat) : p.eval (q.eval n) ≤ (p.comp q).eval n
```

Sin citas directas a otros teoremas del inventario.

## [Audit/Compiler/Code.lean](../../Audit/Compiler/Code.lean)

### `Audit.Compiler.test_step`

[Prueba](../../Audit/Compiler/Code.lean#L46) · [Axiomas](../axiomas.txt#L87) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.test_step (O : Audit.Machine.Oracle) (t : Audit.Compiler.Test) (s : Audit.Compiler.Tapes)
  (k : Option Bool → Nat) (pc : Nat) :
  Audit.Machine.execute O Bool.false (s.atPC pc) (t.instr k) =
    (Audit.Compiler.Test.read O t s).snd.atPC (k (Audit.Compiler.Test.read O t s).fst)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.Cmd.emit_length`

[Prueba](../../Audit/Compiler/Code.lean#L89) · [Axiomas](../axiomas.txt#L88) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.Cmd.emit_length (a : Audit.Compiler.Cmd) (pc k : Nat) : List.length (a.emit pc k) = a.size
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.at_self`

[Prueba](../../Audit/Compiler/Code.lean#L104) · [Axiomas](../axiomas.txt#L89) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.at_self (M : Audit.Machine.Program) : Audit.Compiler.At M 0 M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.At.head`

[Prueba](../../Audit/Compiler/Code.lean#L108) · [Axiomas](../axiomas.txt#L90) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.At.head {M l : Audit.Machine.Program} {pc : Nat} {i : Audit.Machine.Instr}
  (h : Audit.Compiler.At M pc (i :: l)) : Audit.Machine.fetch M pc = i
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.At.tail`

[Prueba](../../Audit/Compiler/Code.lean#L110) · [Axiomas](../axiomas.txt#L91) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.At.tail {M l : Audit.Machine.Program} {pc : Nat} {i : Audit.Machine.Instr}
  (h : Audit.Compiler.At M pc (i :: l)) : Audit.Compiler.At M (pc + 1) l
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.At.left`

[Prueba](../../Audit/Compiler/Code.lean#L115) · [Axiomas](../axiomas.txt#L92) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.At.left {M l l' : Audit.Machine.Program} {pc : Nat} (h : Audit.Compiler.At M pc (l ++ l')) :
  Audit.Compiler.At M pc l
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.At.right`

[Prueba](../../Audit/Compiler/Code.lean#L121) · [Axiomas](../axiomas.txt#L93) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.At.right {M l l' : Audit.Machine.Program} {pc : Nat} (h : Audit.Compiler.At M pc (l ++ l')) :
  Audit.Compiler.At M (pc + List.length l) l'
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.At.right_emit`

[Prueba](../../Audit/Compiler/Code.lean#L127) · [Axiomas](../axiomas.txt#L94) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Compiler.At.right_emit {M l : Audit.Machine.Program} {pc : Nat} {a : Audit.Compiler.Cmd} {p k : Nat}
  (h : Audit.Compiler.At M pc (a.emit p k ++ l)) : Audit.Compiler.At M (pc + a.size) l
```

**Citas directas** [`Compiler.At.right`](Compiler.md#auditcompileratright) · [`Compiler.Cmd.emit_length`](Compiler.md#auditcompilercmdemit_length)

### `Audit.Compiler.At.body`

[Prueba](../../Audit/Compiler/Code.lean#L131) · [Axiomas](../axiomas.txt#L95) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Compiler.At.body {M : Audit.Machine.Program} {pc : Nat} {t : Audit.Compiler.Test}
  {r : Option Bool → Bool} {f : Option Bool → Audit.Compiler.Cmd} {k : Nat}
  (h : Audit.Compiler.At M pc ((Audit.Compiler.Cmd.branch t r f).emit pc k)) (o : Option Bool) :
  Audit.Compiler.At M (Audit.Compiler.Cmd.addr f pc o)
    ((f o).emit (Audit.Compiler.Cmd.addr f pc o) (if r o = Bool.true then pc else k))
```

**Citas directas** [`Compiler.At.left`](Compiler.md#auditcompileratleft) · [`Compiler.At.right_emit`](Compiler.md#auditcompileratright_emit) · [`Compiler.At.tail`](Compiler.md#auditcompilerattail)

## [Audit/Compiler/Computable.lean](../../Audit/Compiler/Computable.lean)

### `Audit.Compiler.bits_word`

[Prueba](../../Audit/Compiler/Computable.lean#L26) · [Axiomas](../axiomas.txt#L96) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.bits_word (x : Audit.Machine.Word) : Audit.Compiler.Data.bits x = x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.width_word`

[Prueba](../../Audit/Compiler/Computable.lean#L27) · [Axiomas](../axiomas.txt#L97) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.width_word (x : Audit.Machine.Word) : Audit.Compiler.width x = List.length x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.width_bool`

[Prueba](../../Audit/Compiler/Computable.lean#L28) · [Axiomas](../axiomas.txt#L98) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.width_bool (b : Bool) : Audit.Compiler.width b = 1
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.width_nat`

[Prueba](../../Audit/Compiler/Computable.lean#L29) · [Axiomas](../axiomas.txt#L99) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.width_nat (n : Nat) : Audit.Compiler.width n = n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.width_pair`

[Prueba](../../Audit/Compiler/Computable.lean#L30) · [Axiomas](../axiomas.txt#L100) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Compiler.width_pair {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β] (a : α) (b : β) :
  Audit.Compiler.width (a, b) = 2 * Audit.Compiler.width a + 1 + Audit.Compiler.width b
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length)

### `Audit.Compiler.Works.weaken`

[Prueba](../../Audit/Compiler/Computable.lean#L41) · [Axiomas](../axiomas.txt#L101) · Parámetros externos 13 · De prueba 2 · Teoremas en el cierre 2

```lean
Audit.Compiler.Works.weaken {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd} {m n : Nat} {a : α}
  {b : β} (h : Audit.Compiler.Works r O c a b m) (hle : m ≤ n) : Audit.Compiler.Works r O c a b n
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken)

### `Audit.Compiler.Works.from_time`

[Prueba](../../Audit/Compiler/Computable.lean#L45) · [Axiomas](../axiomas.txt#L102) · Parámetros externos 11 · De prueba 1 · Teoremas en el cierre 9

```lean
Audit.Compiler.Works.from_time {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd} {m : Nat} {a : α} {b : β}
  (h : Audit.Compiler.Works Audit.Compiler.Resource.time O c a b m) (r : Audit.Compiler.Resource) :
  Audit.Compiler.Works r O c a b (Audit.Compiler.width a + m)
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken)

### `Audit.Compiler.Works.output`

[Prueba](../../Audit/Compiler/Computable.lean#L51) · [Axiomas](../axiomas.txt#L103) · Parámetros externos 11 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Compiler.Works.output {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd} {m : Nat} {a : α}
  {b : β} (h : Audit.Compiler.Works r O c a b m) : Audit.Compiler.width b ≤ Audit.Compiler.width a + m
```

**Citas directas** [`Compiler.at_self`](Compiler.md#auditcompilerat_self) · [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Compiler.Works.seq`

[Prueba](../../Audit/Compiler/Computable.lean#L65) · [Axiomas](../axiomas.txt#L104) · Parámetros externos 17 · De prueba 2 · Teoremas en el cierre 9

```lean
Audit.Compiler.Works.seq {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {c d : Audit.Compiler.Cmd} {m n : Nat} {a : α} {b : β} {g : γ} (h : Audit.Compiler.Works r O c a b m)
  (h' : Audit.Compiler.Works r O d b g n) : Audit.Compiler.Works r O (c.seq d) a g (m + n)
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken)

### `Audit.Compiler.Can.of_time`

[Prueba](../../Audit/Compiler/Computable.lean#L70) · [Axiomas](../axiomas.txt#L105) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 13

```lean
Audit.Compiler.Can.of_time {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {f : α → β} (h : Audit.Compiler.Can Audit.Compiler.Resource.time O f)
  (r : Audit.Compiler.Resource) : Audit.Compiler.Can r O f
```

**Citas directas** [`Compiler.Works.from_time`](Compiler.md#auditcompilerworksfrom_time)

### `Audit.Compiler.Can.output`

[Prueba](../../Audit/Compiler/Computable.lean#L74) · [Axiomas](../axiomas.txt#L106) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 10

```lean
Audit.Compiler.Can.output {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : α → β} (h : Audit.Compiler.Can r O f) :
  ∃ p, ∀ (a : α), Audit.Compiler.width (f a) ≤ p.val (Audit.Compiler.width a)
```

**Citas directas** [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput)

### `Audit.Compiler.Can.comp`

[Prueba](../../Audit/Compiler/Computable.lean#L79) · [Axiomas](../axiomas.txt#L107) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 22

```lean
Audit.Compiler.Can.comp {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : α → β} {g : β → γ}
  (hg : Audit.Compiler.Can r O g) (hf : Audit.Compiler.Can r O f) : Audit.Compiler.Can r O fun x => g (f x)
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Compiler.Works.seq`](Compiler.md#auditcompilerworksseq) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken)

### `Audit.Compiler.Can.congr`

[Prueba](../../Audit/Compiler/Computable.lean#L86) · [Axiomas](../axiomas.txt#L108) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Compiler.Can.congr {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f g : α → β} (h : Audit.Compiler.Can r O f)
  (he : ∀ (x : α), f x = g x) : Audit.Compiler.Can r O g
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.can_id`

[Prueba](../../Audit/Compiler/Computable.lean#L89) · [Axiomas](../axiomas.txt#L109) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Compiler.can_id {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} : Audit.Compiler.Can r O fun x => x
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.writeWord_exec`

[Prueba](../../Audit/Compiler/Computable.lean#L97) · [Axiomas](../axiomas.txt#L110) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 16

```lean
Audit.Compiler.writeWord_exec (O : Audit.Machine.Oracle) (w y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.writeWord w) { x := [], y := y }
    { x := w, y := y } (List.length w + 1)
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.can_const`

[Prueba](../../Audit/Compiler/Computable.lean#L103) · [Axiomas](../axiomas.txt#L111) · Parámetros externos 7 · De prueba 0 · Teoremas en el cierre 37

```lean
Audit.Compiler.can_const {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} (b : β) : Audit.Compiler.Can r O fun x => b
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.writeWord_exec`](Compiler.md#auditcompilerwriteword_exec)

### `Audit.Compiler.can_fst`

[Prueba](../../Audit/Compiler/Computable.lean#L108) · [Axiomas](../axiomas.txt#L112) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 47

```lean
Audit.Compiler.can_fst {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} : Audit.Compiler.Can r O fun z => z.fst
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.first_exec`](Compiler.md#auditcompilerfirst_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.can_snd`

[Prueba](../../Audit/Compiler/Computable.lean#L118) · [Axiomas](../axiomas.txt#L113) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 36

```lean
Audit.Compiler.can_snd {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} : Audit.Compiler.Can r O fun z => z.snd
```

**Citas directas** [`Compiler.Can.of_time`](Compiler.md#auditcompilercanof_time) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.discard_exec`](Compiler.md#auditcompilerdiscard_exec) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.Can.fst`

[Prueba](../../Audit/Compiler/Computable.lean#L128) · [Axiomas](../axiomas.txt#L114) · Parámetros externos 10 · De prueba 1 · Teoremas en el cierre 55

```lean
Audit.Compiler.Can.fst {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : α → β × γ}
  (h : Audit.Compiler.Can r O f) : Audit.Compiler.Can r O fun a => (f a).fst
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst)

### `Audit.Compiler.Can.snd`

[Prueba](../../Audit/Compiler/Computable.lean#L131) · [Axiomas](../axiomas.txt#L115) · Parámetros externos 10 · De prueba 1 · Teoremas en el cierre 45

```lean
Audit.Compiler.Can.snd {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : α → β × γ}
  (h : Audit.Compiler.Can r O f) : Audit.Compiler.Can r O fun a => (f a).snd
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Compiler.Works.pair`

[Prueba](../../Audit/Compiler/Computable.lean#L137) · [Axiomas](../axiomas.txt#L116) · Parámetros externos 17 · De prueba 2 · Teoremas en el cierre 43

```lean
Audit.Compiler.Works.pair {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {c d : Audit.Compiler.Cmd} {m n : Nat} {a : α} {b : β} {g : γ} (h : Audit.Compiler.Works r O c a b m)
  (h' : Audit.Compiler.Works r O d a g n) :
  Audit.Compiler.Works r O (Audit.Compiler.pairCmd c d) a (b, g)
    (Audit.Compiler.copyCost (Audit.Compiler.width a) +
              Audit.Compiler.copyCost (Audit.Compiler.width b + Audit.Compiler.width a) +
            12 * (Audit.Compiler.width a + Audit.Compiler.width b + Audit.Compiler.width g) +
          m +
        n +
      10)
```

**Citas directas** [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.finish_pair`](Compiler.md#auditcompilerfinish_pair) · [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Compiler.save_exec`](Compiler.md#auditcompilersave_exec) · [`Compiler.swap_exec`](Compiler.md#auditcompilerswap_exec)

### `Audit.Compiler.Can.pair`

[Prueba](../../Audit/Compiler/Computable.lean#L151) · [Axiomas](../axiomas.txt#L117) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 53

```lean
Audit.Compiler.Can.pair {α β γ : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  [Audit.Compiler.Data γ] {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {f : α → β} {g : α → γ}
  (hf : Audit.Compiler.Can r O f) (hg : Audit.Compiler.Can r O g) :
  Audit.Compiler.Can r O fun a => (f a, g a)
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Compiler.Works.pair`](Compiler.md#auditcompilerworkspair) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken)

## [Audit/Compiler/Copy.lean](../../Audit/Compiler/Copy.lean)

### `Audit.Compiler.clear_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L11) · [Axiomas](../axiomas.txt#L118) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 26

```lean
Audit.Compiler.clear_exec (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.clear d) (d.tapes x y) (d.tapes [] y)
    (2 * List.length x + 2)
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.raw_cons`](Compiler.md#auditcompilerraw_cons) · [`Compiler.raw_nil`](Compiler.md#auditcompilerraw_nil) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.discard_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L19) · [Axiomas](../axiomas.txt#L119) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 26

```lean
Audit.Compiler.discard_exec (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side)
  (w x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.discard d)
    (d.tapes (Audit.Compiler.pack w x) y) (d.tapes x y) (3 * List.length w + 2)
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.pack_cons`](Compiler.md#auditcompilerpack_cons) · [`Compiler.pack_nil`](Compiler.md#auditcompilerpack_nil) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.insert_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L33) · [Axiomas](../axiomas.txt#L120) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Compiler.insert_exec (O : Audit.Machine.Oracle) (dup b : Bool) (p x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.insertBelow dup b)
    { x := Audit.Compiler.pack p x, y := y }
    { x := Audit.Compiler.pack (if dup = Bool.true then b :: p else p) (b :: x), y := y }
    (8 * List.length p + 9)
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.addBit_exec`](Compiler.md#auditcompileraddbit_exec) · [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.insertAll_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L48) · [Axiomas](../axiomas.txt#L121) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 36

```lean
Audit.Compiler.insertAll_exec (O : Audit.Machine.Oracle) (dup : Bool) (w p x y : Audit.Machine.Word)
  (N : Nat) (hN : List.length w + List.length p ≤ N) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.insertAll dup)
    { x := Audit.Compiler.pack p x, y := Audit.Compiler.pack w y }
    { x := Audit.Compiler.pack (if dup = Bool.true then List.reverse w ++ p else p) (List.reverse w ++ x),
      y := y }
    ((8 * N + 12) * (List.length w + 1))
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.insert_exec`](Compiler.md#auditcompilerinsert_exec) · [`Compiler.pack_cons`](Compiler.md#auditcompilerpack_cons) · [`Compiler.pack_nil`](Compiler.md#auditcompilerpack_nil)

### `Audit.Compiler.save_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L77) · [Axiomas](../axiomas.txt#L122) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 38

```lean
Audit.Compiler.save_exec (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O Audit.Compiler.save { x := x, y := y }
    { x := x, y := Audit.Compiler.pack (List.reverse x) y } (Audit.Compiler.copyCost (List.length x))
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.insertAll_exec`](Compiler.md#auditcompilerinsertall_exec) · [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed) · [`Compiler.move_raw`](Compiler.md#auditcompilermove_raw) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Compiler.swap_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L84) · [Axiomas](../axiomas.txt#L123) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 38

```lean
Audit.Compiler.swap_exec (O : Audit.Machine.Oracle) (x w y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O Audit.Compiler.swap
    { x := x, y := Audit.Compiler.pack (List.reverse w) y }
    { x := w, y := Audit.Compiler.pack (List.reverse x) y }
    (Audit.Compiler.copyCost (List.length x + List.length w))
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.insertAll_exec`](Compiler.md#auditcompilerinsertall_exec) · [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed) · [`Compiler.move_raw`](Compiler.md#auditcompilermove_raw)

### `Audit.Compiler.first_exec`

[Prueba](../../Audit/Compiler/Copy.lean#L98) · [Axiomas](../axiomas.txt#L124) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 37

```lean
Audit.Compiler.first_exec (O : Audit.Machine.Oracle) (u v y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O Audit.Compiler.first
    { x := Audit.Compiler.pack u v, y := y } { x := u, y := y } (8 * List.length u + 2 * List.length v + 8)
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.clear_exec`](Compiler.md#auditcompilerclear_exec) · [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed) · [`Compiler.move_restore`](Compiler.md#auditcompilermove_restore)

### `Audit.Compiler.finish_pair`

[Prueba](../../Audit/Compiler/Copy.lean#L104) · [Axiomas](../axiomas.txt#L125) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 35

```lean
Audit.Compiler.finish_pair (O : Audit.Machine.Oracle) (u v y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O
    (Audit.Compiler.move Audit.Compiler.Side.y Bool.true Bool.true)
    { x := v, y := Audit.Compiler.pack (List.reverse u) y } { x := Audit.Compiler.pack u v, y := y }
    (4 * List.length u + 3)
```

**Citas directas** [`Compiler.move_packed`](Compiler.md#auditcompilermove_packed)

## [Audit/Compiler/Execution.lean](../../Audit/Compiler/Execution.lean)

### `Audit.Compiler.Moves.weaken`

[Prueba](../../Audit/Compiler/Execution.lean#L27) · [Axiomas](../axiomas.txt#L126) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Compiler.Moves.weaken {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {M : Audit.Machine.Program} {a b : Audit.Machine.Config} {m n : Nat}
  (h : Audit.Compiler.Moves r M O a b m) (hle : m ≤ n) : Audit.Compiler.Moves r M O a b n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.Moves.thenDo`

[Prueba](../../Audit/Compiler/Execution.lean#L32) · [Axiomas](../axiomas.txt#L127) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Compiler.Moves.thenDo {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {M : Audit.Machine.Program} {a b c : Audit.Machine.Config} {m n : Nat}
  (h : Audit.Compiler.Moves r M O a b m) (h' : Audit.Compiler.Moves r M O b c n) :
  Audit.Compiler.Moves r M O a c (r.join m n)
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add)

### `Audit.Compiler.Moves.from_time`

[Prueba](../../Audit/Compiler/Execution.lean#L49) · [Axiomas](../axiomas.txt#L128) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Compiler.Moves.from_time {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {a b : Audit.Machine.Config} {m : Nat} (h : Audit.Compiler.Moves Audit.Compiler.Resource.time M O a b m)
  (r : Audit.Compiler.Resource) : Audit.Compiler.Moves r M O a b (r.cost (Audit.Machine.space a) m)
```

**Citas directas** [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Compiler.moves_step`

[Prueba](../../Audit/Compiler/Execution.lean#L57) · [Axiomas](../axiomas.txt#L129) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Compiler.moves_step {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {a b : Audit.Machine.Config} (r : Audit.Compiler.Resource) (h : Audit.Machine.step M O Bool.false a = b) :
  Audit.Compiler.Moves r M O a b (r.cost (Audit.Machine.space a) 1)
```

**Citas directas** [`Compiler.Moves.from_time`](Compiler.md#auditcompilermovesfrom_time)

### `Audit.Compiler.Exec.weaken`

[Prueba](../../Audit/Compiler/Execution.lean#L64) · [Axiomas](../axiomas.txt#L130) · Parámetros externos 9 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Compiler.Exec.weaken {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {m n : Nat}
  {s u : Audit.Compiler.Tapes} {d : Audit.Compiler.Cmd} (h : Audit.Compiler.Exec r O d s u m)
  (hle : m ≤ n) : Audit.Compiler.Exec r O d s u n
```

**Citas directas** [`Compiler.Moves.weaken`](Compiler.md#auditcompilermovesweaken)

### `Audit.Compiler.Exec.from_time`

[Prueba](../../Audit/Compiler/Execution.lean#L67) · [Axiomas](../axiomas.txt#L131) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Compiler.Exec.from_time {O : Audit.Machine.Oracle} {m : Nat} {s u : Audit.Compiler.Tapes}
  {d : Audit.Compiler.Cmd} (h : Audit.Compiler.Exec Audit.Compiler.Resource.time O d s u m)
  (r : Audit.Compiler.Resource) : Audit.Compiler.Exec r O d s u (r.cost s.size m)
```

**Citas directas** [`Compiler.Moves.from_time`](Compiler.md#auditcompilermovesfrom_time)

### `Audit.Compiler.Exec.seq`

[Prueba](../../Audit/Compiler/Execution.lean#L70) · [Axiomas](../axiomas.txt#L132) · Parámetros externos 11 · De prueba 2 · Teoremas en el cierre 6

```lean
Audit.Compiler.Exec.seq {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {m n : Nat}
  {s u v : Audit.Compiler.Tapes} {d e : Audit.Compiler.Cmd} (h : Audit.Compiler.Exec r O d s u m)
  (h' : Audit.Compiler.Exec r O e u v n) : Audit.Compiler.Exec r O (d.seq e) s v (r.join m n)
```

**Citas directas** [`Compiler.At.left`](Compiler.md#auditcompileratleft) · [`Compiler.At.right_emit`](Compiler.md#auditcompileratright_emit) · [`Compiler.Moves.thenDo`](Compiler.md#auditcompilermovesthendo)

### `Audit.Compiler.skip_exec`

[Prueba](../../Audit/Compiler/Execution.lean#L76) · [Axiomas](../axiomas.txt#L133) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Compiler.skip_exec (O : Audit.Machine.Oracle) (s : Audit.Compiler.Tapes) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O Audit.Compiler.Cmd.skip s s 1
```

**Citas directas** [`Compiler.At.head`](Compiler.md#auditcompilerathead) · [`Compiler.moves_step`](Compiler.md#auditcompilermoves_step)

### `Audit.Compiler.push_exec`

[Prueba](../../Audit/Compiler/Execution.lean#L84) · [Axiomas](../axiomas.txt#L134) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Compiler.push_exec (O : Audit.Machine.Oracle) (s : Audit.Compiler.Tapes) (side : Audit.Compiler.Side)
  (b : Bool) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.Cmd.push side b) s (side.push b s) 1
```

**Citas directas** [`Compiler.At.head`](Compiler.md#auditcompilerathead) · [`Compiler.moves_step`](Compiler.md#auditcompilermoves_step)

### `Audit.Compiler.move_branch`

[Prueba](../../Audit/Compiler/Execution.lean#L93) · [Axiomas](../axiomas.txt#L135) · Parámetros externos 13 · De prueba 2 · Teoremas en el cierre 9

```lean
Audit.Compiler.move_branch {O : Audit.Machine.Oracle} {M : Audit.Machine.Program} {k : Nat}
  {s u : Audit.Compiler.Tapes} {t : Audit.Compiler.Test} {o : Option Bool}
  {f : Option Bool → Audit.Compiler.Cmd} {again : Option Bool → Bool} {pc : Nat}
  (h : Audit.Compiler.At M pc ((Audit.Compiler.Cmd.branch t again f).emit pc k))
  (read : Audit.Compiler.Test.read O t s = (o, u)) (r : Audit.Compiler.Resource) :
  Audit.Compiler.Moves r M O (s.atPC pc) (u.atPC (Audit.Compiler.Cmd.addr f pc o)) (r.cost s.size 1)
```

**Citas directas** [`Compiler.At.head`](Compiler.md#auditcompilerathead) · [`Compiler.moves_step`](Compiler.md#auditcompilermoves_step) · [`Compiler.test_step`](Compiler.md#auditcompilertest_step)

### `Audit.Compiler.exit_exec`

[Prueba](../../Audit/Compiler/Execution.lean#L101) · [Axiomas](../axiomas.txt#L136) · Parámetros externos 13 · De prueba 3 · Teoremas en el cierre 17

```lean
Audit.Compiler.exit_exec {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {n : Nat}
  {s u v : Audit.Compiler.Tapes} {t : Audit.Compiler.Test} {o : Option Bool}
  {f : Option Bool → Audit.Compiler.Cmd} {again : Option Bool → Bool}
  (read : Audit.Compiler.Test.read O t s = (o, u)) (exit : again o = Bool.false)
  (h : Audit.Compiler.Exec r O (f o) u v n) :
  Audit.Compiler.Exec r O (Audit.Compiler.Cmd.branch t again f) s v (r.join (r.cost s.size 1) n)
```

**Citas directas** [`Compiler.At.body`](Compiler.md#auditcompileratbody) · [`Compiler.Moves.thenDo`](Compiler.md#auditcompilermovesthendo) · [`Compiler.move_branch`](Compiler.md#auditcompilermove_branch)

### `Audit.Compiler.repeat_exec`

[Prueba](../../Audit/Compiler/Execution.lean#L109) · [Axiomas](../axiomas.txt#L137) · Parámetros externos 16 · De prueba 4 · Teoremas en el cierre 17

```lean
Audit.Compiler.repeat_exec {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {m n : Nat}
  {s u v w : Audit.Compiler.Tapes} {t : Audit.Compiler.Test} {o : Option Bool}
  {f : Option Bool → Audit.Compiler.Cmd} {again : Option Bool → Bool}
  (read : Audit.Compiler.Test.read O t s = (o, u)) (more : again o = Bool.true)
  (h : Audit.Compiler.Exec r O (f o) u v n)
  (h' : Audit.Compiler.Exec r O (Audit.Compiler.Cmd.branch t again f) v w m) :
  Audit.Compiler.Exec r O (Audit.Compiler.Cmd.branch t again f) s w (r.join (r.cost s.size 1) (r.join n m))
```

**Citas directas** [`Compiler.At.body`](Compiler.md#auditcompileratbody) · [`Compiler.Moves.thenDo`](Compiler.md#auditcompilermovesthendo) · [`Compiler.move_branch`](Compiler.md#auditcompilermove_branch)

## [Audit/Compiler/Loop.lean](../../Audit/Compiler/Loop.lean)

### `Audit.Compiler.Trace.initial`

[Prueba](../../Audit/Compiler/Loop.lean#L18) · [Axiomas](../axiomas.txt#L138) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.Trace.initial {α : Type} [Audit.Compiler.Data α] {test : α → Bool} {step : α → α} {N n : Nat}
  {a b : α} (h : Audit.Compiler.Trace test step N a b n) : Audit.Compiler.width a ≤ N
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.loop_exec`

[Prueba](../../Audit/Compiler/Loop.lean#L32) · [Axiomas](../axiomas.txt#L139) · Parámetros externos 15 · De prueba 2 · Teoremas en el cierre 26

```lean
Audit.Compiler.loop_exec {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {test : α → Bool} {step : α → α} {N n : Nat} {a b : α} {c : Audit.Compiler.Cmd}
  {p : Audit.Compiler.Bound}
  (h :
    ∀ (u : α),
      Audit.Compiler.Works r O c u (Audit.Compiler.loopBody test step u) (p.val (Audit.Compiler.width u)))
  (tr : Audit.Compiler.Trace test step N a b n) (y : Audit.Machine.Word) :
  Audit.Compiler.Exec r O (Audit.Compiler.loop c) { x := Bool.true :: Audit.Compiler.Data.bits a, y := y }
    { x := Audit.Compiler.Data.bits b, y := y }
    (r.cost (List.length y) (Audit.Compiler.loopCost r N (p.val N) n))
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Works.weaken`](Compiler.md#auditcompilerworksweaken) · [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons) · [`Compiler.repeat_exec`](Compiler.md#auditcompilerrepeat_exec) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.Can.loop`

[Prueba](../../Audit/Compiler/Loop.lean#L63) · [Axiomas](../axiomas.txt#L140) · Parámetros externos 16 · De prueba 4 · Teoremas en el cierre 69

```lean
Audit.Compiler.Can.loop {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} {init finish : α → β} {test : β → Bool}
  {step : β → β} (hi : Audit.Compiler.Can r O init) (ht : Audit.Compiler.Can r O test)
  (hs : Audit.Compiler.Can r O step) (size time : Audit.Compiler.Bound)
  (proof :
    ∀ (a : α),
      ∃ n,
        (r = Audit.Compiler.Resource.time → n ≤ time.val (Audit.Compiler.width a)) ∧
          Audit.Compiler.Trace test step (size.val (Audit.Compiler.width a)) (init a) (finish a) n) :
  Audit.Compiler.Can r O finish
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Exec.from_time`](Compiler.md#auditcompilerexecfrom_time) · [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.Trace.initial`](Compiler.md#auditcompilertraceinitial) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.loop_exec`](Compiler.md#auditcompilerloop_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Compiler.Can.spaceLoop`

[Prueba](../../Audit/Compiler/Loop.lean#L92) · [Axiomas](../axiomas.txt#L141) · Parámetros externos 14 · De prueba 4 · Teoremas en el cierre 70

```lean
Audit.Compiler.Can.spaceLoop {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {O : Audit.Machine.Oracle} {init finish : α → β} {test : β → Bool} {step : β → β}
  (hi : Audit.Compiler.Can Audit.Compiler.Resource.space O init)
  (ht : Audit.Compiler.Can Audit.Compiler.Resource.space O test)
  (hs : Audit.Compiler.Can Audit.Compiler.Resource.space O step) (size : Audit.Compiler.Bound)
  (proof :
    ∀ (a : α),
      ∃ n, Audit.Compiler.Trace test step (size.val (Audit.Compiler.width a)) (init a) (finish a) n) :
  Audit.Compiler.Can Audit.Compiler.Resource.space O finish
```

**Citas directas** [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop)

## [Audit/Compiler/Nondeterminism.lean](../../Audit/Compiler/Nondeterminism.lean)

### `Audit.Compiler.pathPrefix_length`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L15) · [Axiomas](../axiomas.txt#L142) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.pathPrefix_length (f : Audit.Machine.Path) (n : Nat) :
  List.length (Audit.Compiler.pathPrefix f n) = n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.prefix_agrees`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L20) · [Axiomas](../axiomas.txt#L143) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Compiler.prefix_agrees (f : Audit.Machine.Path) {i n : Nat} (h : i < n) :
  Audit.Compiler.pathOf (Audit.Compiler.pathPrefix f n) i = f i
```

**Citas directas** [`Compiler.pathPrefix_length`](Compiler.md#auditcompilerpathprefix_length)

### `Audit.Compiler.run_paths`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L32) · [Axiomas](../axiomas.txt#L144) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Compiler.run_paths (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (f g : Audit.Machine.Path) (n : Nat) (h : ∀ (i : Nat), i < n → f i = g i) :
  Audit.Machine.run M O f (Audit.Machine.start x) n = Audit.Machine.run M O g (Audit.Machine.start x) n
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Compiler.finite_paths`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L39) · [Axiomas](../axiomas.txt#L145) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Compiler.finite_paths (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (n : Nat) :
  (∃ w,
      List.length w = n ∧
        (Audit.Machine.run M O (Audit.Compiler.pathOf w) (Audit.Machine.start x) n).out =
          Option.some Bool.true) ↔
    ∃ f, (Audit.Machine.run M O f (Audit.Machine.start x) n).out = Option.some Bool.true
```

**Citas directas** [`Compiler.pathPrefix_length`](Compiler.md#auditcompilerpathprefix_length) · [`Compiler.prefix_agrees`](Compiler.md#auditcompilerprefix_agrees) · [`Compiler.run_paths`](Compiler.md#auditcompilerrun_paths)

### `Audit.Compiler.can_simulatePath_using`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L52) · [Axiomas](../axiomas.txt#L146) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 116

```lean
Audit.Compiler.can_simulatePath_using {r : Audit.Compiler.Resource} {R O : Audit.Machine.Oracle}
  (hO : Audit.Compiler.Can r R O) (M : Audit.Machine.Program) :
  Audit.Compiler.Can r R fun z => Audit.Compiler.simulatePath M O z.fst z.snd
```

**Citas directas** [`Compiler.Can.atD`](Compiler.md#auditcompilercanatd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.can_start`](Compiler.md#auditcompilercan_start) · [`Compiler.can_step`](Compiler.md#auditcompilercan_step) · [`Compiler.run_pc`](Compiler.md#auditcompilerrun_pc) · [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Compiler.can_simulatePath`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L66) · [Axiomas](../axiomas.txt#L147) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 118

```lean
Audit.Compiler.can_simulatePath (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) :
  Audit.Compiler.Can Audit.Compiler.Resource.space O fun z => Audit.Compiler.simulatePath M O z.fst z.snd
```

**Citas directas** [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Compiler.can_simulatePath_using`](Compiler.md#auditcompilercan_simulatepath_using)

### `Audit.Compiler.NP_subset_PSPACE`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L70) · [Axiomas](../axiomas.txt#L148) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 153

```lean
Audit.Compiler.NP_subset_PSPACE (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.PSPACEWith O)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.Can.space_decides`](Compiler.md#auditcompilercanspace_decides) · [`Compiler.Tree.can_value`](Compiler.md#auditcompilertreecan_value) · [`Compiler.Tree.exists_value`](Compiler.md#auditcompilertreeexists_value) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Compiler.can_simulatePath`](Compiler.md#auditcompilercan_simulatepath) · [`Compiler.finite_paths`](Compiler.md#auditcompilerfinite_paths)

### `Audit.Compiler.complete_collapse`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L81) · [Axiomas](../axiomas.txt#L149) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 179

```lean
Audit.Compiler.complete_collapse {O : Audit.Machine.Oracle}
  (h : Audit.Machine.CompleteFor Audit.Machine.PSPACE (Audit.Machine.language O)) :
  Audit.Machine.PWith O = Audit.Machine.NPWith O ∧ Audit.Machine.PWith O = Audit.Machine.PSPACEWith O
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Compiler.complete_space_collapse`](Compiler.md#auditcompilercomplete_space_collapse) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm)

### `Audit.Compiler.ordinary_chain`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L88) · [Axiomas](../axiomas.txt#L150) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 158

```lean
Audit.Compiler.ordinary_chain :
  Audit.Machine.Included Audit.Machine.P Audit.Machine.NP ∧
    Audit.Machine.Included Audit.Machine.NP Audit.Machine.PSPACE
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np)

### `Audit.Compiler.ordinary_iff_space`

[Prueba](../../Audit/Compiler/Nondeterminism.lean#L91) · [Axiomas](../axiomas.txt#L151) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 160

```lean
Audit.Compiler.ordinary_iff_space :
  Audit.Machine.P = Audit.Machine.NP ∧ Audit.Machine.P = Audit.Machine.PSPACE ↔
    Audit.Machine.P = Audit.Machine.PSPACE
```

**Citas directas** [`Compiler.ordinary_chain`](Compiler.md#auditcompilerordinary_chain) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm)

## [Audit/Compiler/Realization.lean](../../Audit/Compiler/Realization.lean)

### `Audit.Compiler.return_moves`

[Prueba](../../Audit/Compiler/Realization.lean#L13) · [Axiomas](../axiomas.txt#L152) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 9

```lean
Audit.Compiler.return_moves (r : Audit.Compiler.Resource) (O : Audit.Machine.Oracle)
  {M : Audit.Machine.Program} {pc : Nat} (h : Audit.Compiler.At M pc (Audit.Compiler.returns pc))
  (b : Bool) :
  Audit.Compiler.Moves r M O { pc := pc, x := [b], y := [] }
    { pc := pc + 1 + b.toNat, x := [], y := [], out := Option.some b } 3
```

**Citas directas** [`Compiler.At.head`](Compiler.md#auditcompilerathead) · [`Compiler.At.tail`](Compiler.md#auditcompilerattail) · [`Compiler.Moves.from_time`](Compiler.md#auditcompilermovesfrom_time) · [`Compiler.Moves.weaken`](Compiler.md#auditcompilermovesweaken)

### `Audit.Compiler.decision_moves`

[Prueba](../../Audit/Compiler/Realization.lean#L27) · [Axiomas](../axiomas.txt#L153) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 16

```lean
Audit.Compiler.decision_moves {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle}
  {c : Audit.Compiler.Cmd} {x : Audit.Machine.Word} {b : Bool} {n : Nat}
  (h : Audit.Compiler.Works r O c x b n) :
  Audit.Compiler.Moves r (Audit.Compiler.decision c) O (Audit.Machine.start x) (Audit.Compiler.answer c b)
    (n + 3)
```

**Citas directas** [`Compiler.At.left`](Compiler.md#auditcompileratleft) · [`Compiler.At.right_emit`](Compiler.md#auditcompileratright_emit) · [`Compiler.Moves.thenDo`](Compiler.md#auditcompilermovesthendo) · [`Compiler.Moves.weaken`](Compiler.md#auditcompilermovesweaken) · [`Compiler.at_self`](Compiler.md#auditcompilerat_self) · [`Compiler.return_moves`](Compiler.md#auditcompilerreturn_moves)

### `Audit.Compiler.Can.time_decides`

[Prueba](../../Audit/Compiler/Realization.lean#L39) · [Axiomas](../axiomas.txt#L154) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 22

```lean
Audit.Compiler.Can.time_decides {O : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {f : Audit.Machine.Word → Bool} (h : Audit.Compiler.Can Audit.Compiler.Resource.time O f)
  (he : ∀ (x : Audit.Machine.Word), f x = Bool.true ↔ L x) : Audit.Machine.PWith O L
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.decision_moves`](Compiler.md#auditcompilerdecision_moves) · [`Machine.run_stable`](General.md#auditmachinerun_stable)

### `Audit.Compiler.Can.space_decides`

[Prueba](../../Audit/Compiler/Realization.lean#L51) · [Axiomas](../axiomas.txt#L155) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 24

```lean
Audit.Compiler.Can.space_decides {O : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {f : Audit.Machine.Word → Bool} (h : Audit.Compiler.Can Audit.Compiler.Resource.space O f)
  (he : ∀ (x : Audit.Machine.Word), f x = Bool.true ↔ L x) : Audit.Machine.PSPACEWith O L
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.decision_moves`](Compiler.md#auditcompilerdecision_moves) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt) · [`Machine.run_stable`](General.md#auditmachinerun_stable)

### `Audit.Compiler.Can.reduces`

[Prueba](../../Audit/Compiler/Realization.lean#L72) · [Axiomas](../axiomas.txt#L156) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 17

```lean
Audit.Compiler.Can.reduces {L K : Audit.Machine.Language} {g : Audit.Machine.Word → Audit.Machine.Word}
  (h : Audit.Compiler.Can Audit.Compiler.Resource.time Audit.Machine.empty g)
  (he : ∀ (x : Audit.Machine.Word), L x ↔ K (g x)) : Audit.Machine.Reduces L K
```

**Citas directas** [`Compiler.At.head`](Compiler.md#auditcompilerathead) · [`Compiler.At.left`](Compiler.md#auditcompileratleft) · [`Compiler.At.right_emit`](Compiler.md#auditcompileratright_emit) · [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.at_self`](Compiler.md#auditcompilerat_self) · [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries) · [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure)

## [Audit/Compiler/Recursion.lean](../../Audit/Compiler/Recursion.lean)

### `Audit.Compiler.recursion_trace`

[Prueba](../../Audit/Compiler/Recursion.lean#L16) · [Axiomas](../axiomas.txt#L157) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Compiler.recursion_trace {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  (f : α → Nat → β) (g : α × Nat × β → β) (eqn : ∀ (a : α) (i : Nat), f a (i + 1) = g (a, i, f a i)) (a : α)
  (i n K : Nat) (hw : ∀ (j : Nat), j ≤ i + n → Audit.Compiler.width (f a j) ≤ K) :
  Audit.Compiler.Trace Audit.Compiler.keepGoing (Audit.Compiler.advance g)
    (2 * Audit.Compiler.width a + 2 * (i + n) + 3 + K) (a, n, i, f a i) (a, 0, i + n, f a (i + n)) n
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.can_recurse`

[Prueba](../../Audit/Compiler/Recursion.lean#L36) · [Axiomas](../axiomas.txt#L158) · Parámetros externos 13 · De prueba 4 · Teoremas en el cierre 93

```lean
Audit.Compiler.can_recurse {α β : Type} [Audit.Compiler.Data α] [Audit.Compiler.Data β]
  {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} (f : α → Nat → β) {g : α × Nat × β → β}
  (hz : Audit.Compiler.Can r O fun a => f a 0) (hg : Audit.Compiler.Can r O g)
  (eqn : ∀ (a : α) (i : Nat), f a (i + 1) = g (a, i, f a i)) (p : Audit.Compiler.Bound)
  (hw : ∀ (a : α) (i : Nat), Audit.Compiler.width (f a i) ≤ p.val (Audit.Compiler.width a + i)) :
  Audit.Compiler.Can r O fun a => f a.fst a.snd
```

**Citas directas** [`Compiler.Bound.mono`](Complementos.md#auditcompilerboundmono) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.pred`](Compiler.md#auditcompilercanpred) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.recursion_trace`](Compiler.md#auditcompilerrecursion_trace) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.Can.add`

[Prueba](../../Audit/Compiler/Recursion.lean#L65) · [Axiomas](../axiomas.txt#L159) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 94

```lean
Audit.Compiler.Can.add {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Nat} (hf : Audit.Compiler.Can r O f)
  (hg : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => f a + g a
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat)

### `Audit.Compiler.Can.sub`

[Prueba](../../Audit/Compiler/Recursion.lean#L72) · [Axiomas](../axiomas.txt#L160) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 94

```lean
Audit.Compiler.Can.sub {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Nat} (hf : Audit.Compiler.Can r O f)
  (hg : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => f a - g a
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.pred`](Compiler.md#auditcompilercanpred) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat)

### `Audit.Compiler.Can.mul`

[Prueba](../../Audit/Compiler/Recursion.lean#L79) · [Axiomas](../axiomas.txt#L161) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 95

```lean
Audit.Compiler.Can.mul {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Nat} (hf : Audit.Compiler.Can r O f)
  (hg : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => f a * g a
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat)

### `Audit.Compiler.Can.pow`

[Prueba](../../Audit/Compiler/Recursion.lean#L89) · [Axiomas](../axiomas.txt#L162) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 96

```lean
Audit.Compiler.Can.pow {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Nat} (hf : Audit.Compiler.Can r O f) (n : Nat) :
  Audit.Compiler.Can r O fun a => f a ^ n
```

**Citas directas** [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.Can.evalPoly`

[Prueba](../../Audit/Compiler/Recursion.lean#L95) · [Axiomas](../axiomas.txt#L163) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 97

```lean
Audit.Compiler.Can.evalPoly {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Nat} (hf : Audit.Compiler.Can r O f) (p : Audit.Machine.Poly) :
  Audit.Compiler.Can r O fun a => p.eval (f a)
```

**Citas directas** [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Compiler.Can.pow`](Compiler.md#auditcompilercanpow) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.Can.eqNat`

[Prueba](../../Audit/Compiler/Recursion.lean#L98) · [Axiomas](../axiomas.txt#L164) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 96

```lean
Audit.Compiler.Can.eqNat {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Nat} (hf : Audit.Compiler.Can r O f)
  (hg : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => f a == g a
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.sub`](Compiler.md#auditcompilercansub)

### `Audit.Compiler.Can.lt`

[Prueba](../../Audit/Compiler/Recursion.lean#L106) · [Axiomas](../axiomas.txt#L165) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 95

```lean
Audit.Compiler.Can.lt {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Nat} (hf : Audit.Compiler.Can r O f)
  (hg : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => Decidable.decide (f a < g a)
```

**Citas directas** [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.sub`](Compiler.md#auditcompilercansub)

### `Audit.Compiler.can_length`

[Prueba](../../Audit/Compiler/Recursion.lean#L114) · [Axiomas](../axiomas.txt#L166) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 89

```lean
Audit.Compiler.can_length {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O fun x => List.length x
```

**Citas directas** [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.succ`](Compiler.md#auditcompilercansucc) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

## [Audit/Compiler/Simulation.lean](../../Audit/Compiler/Simulation.lean)

### `Audit.Compiler.bool_out`

[Prueba](../../Audit/Compiler/Simulation.lean#L11) · [Axiomas](../axiomas.txt#L167) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.bool_out {c : Audit.Machine.Config} (h : Audit.Machine.Halts c) :
  c.out.getD Bool.false = Bool.true ↔ c.out = Option.some Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.det_size`

[Prueba](../../Audit/Compiler/Simulation.lean#L15) · [Axiomas](../axiomas.txt#L168) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Compiler.det_size (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (t : Nat) :
  Audit.Compiler.width (Audit.Machine.det M O x t) ≤ 2 * Audit.Compiler.cap M + 2 * (List.length x + t) + 7
```

**Citas directas** [`Compiler.run_pc`](Compiler.md#auditcompilerrun_pc) · [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Machine.space_run`](General.md#auditmachinespace_run)

### `Audit.Compiler.can_det`

[Prueba](../../Audit/Compiler/Simulation.lean#L22) · [Axiomas](../axiomas.txt#L169) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 114

```lean
Audit.Compiler.can_det {r : Audit.Compiler.Resource} {O R : Audit.Machine.Oracle}
  (hO : Audit.Compiler.Can r R O) (M : Audit.Machine.Program) :
  Audit.Compiler.Can r R fun z => Audit.Machine.det M O z.fst z.snd
```

**Citas directas** [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.can_start`](Compiler.md#auditcompilercan_start) · [`Compiler.can_step`](Compiler.md#auditcompilercan_step) · [`Compiler.det_size`](Compiler.md#auditcompilerdet_size) · [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Compiler.time_simulation`

[Prueba](../../Audit/Compiler/Simulation.lean#L32) · [Axiomas](../axiomas.txt#L170) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 122

```lean
Audit.Compiler.time_simulation {r : Audit.Compiler.Resource} {O R : Audit.Machine.Oracle}
  {M : Audit.Machine.Program} {p : Audit.Machine.Poly} {L : Audit.Machine.Language}
  (hO : Audit.Compiler.Can r R O) (h : Audit.Machine.DTime O L M p) :
  ∃ f, Audit.Compiler.Can r R f ∧ ∀ (x : Audit.Machine.Word), f x = Bool.true ↔ L x
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Compiler.can_det`](Compiler.md#auditcompilercan_det) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length)

### `Audit.Compiler.halting_trace`

[Prueba](../../Audit/Compiler/Simulation.lean#L37) · [Axiomas](../axiomas.txt#L171) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Compiler.halting_trace {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {c : Audit.Machine.Config} {t N : Nat}
  (hh : Audit.Machine.Halts (Audit.Machine.run M O Audit.Machine.zeros c t))
  (hw : ∀ (i : Nat), i ≤ t → Audit.Compiler.width (Audit.Machine.run M O Audit.Machine.zeros c i) ≤ N) :
  ∃ j,
    Audit.Compiler.Trace (fun z => !z.out.isSome) (Audit.Machine.step M O Bool.false) N c
      (Audit.Machine.run M O Audit.Machine.zeros c t) j
```

**Citas directas** [`Machine.run_stopped`](General.md#auditmachinerun_stopped)

### `Audit.Compiler.space_simulation`

[Prueba](../../Audit/Compiler/Simulation.lean#L55) · [Axiomas](../axiomas.txt#L172) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 118

```lean
Audit.Compiler.space_simulation {O R : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {p : Audit.Machine.Poly} {L : Audit.Machine.Language}
  (hO : Audit.Compiler.Can Audit.Compiler.Resource.space R O) (h : Audit.Machine.DSpace O L M p) :
  ∃ f,
    Audit.Compiler.Can Audit.Compiler.Resource.space R f ∧ ∀ (x : Audit.Machine.Word), f x = Bool.true ↔ L x
```

**Citas directas** [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.Can.spaceLoop`](Compiler.md#auditcompilercanspaceloop) · [`Compiler.Can.stopped`](Compiler.md#auditcompilercanstopped) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_start`](Compiler.md#auditcompilercan_start) · [`Compiler.can_step`](Compiler.md#auditcompilercan_step) · [`Compiler.halting_trace`](Compiler.md#auditcompilerhalting_trace) · [`Compiler.run_pc`](Compiler.md#auditcompilerrun_pc) · [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Machine.accepts_at_halt`](General.md#auditmachineaccepts_at_halt)

### `Audit.Compiler.can_oracle_of_space`

[Prueba](../../Audit/Compiler/Simulation.lean#L74) · [Axiomas](../axiomas.txt#L173) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 120

```lean
Audit.Compiler.can_oracle_of_space {O R : Audit.Machine.Oracle}
  (h : Audit.Machine.PSPACEWith R (Audit.Machine.language O)) :
  Audit.Compiler.Can Audit.Compiler.Resource.space R O
```

**Citas directas** [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Compiler.space_simulation`](Compiler.md#auditcompilerspace_simulation)

### `Audit.Compiler.can_oracle_of_time`

[Prueba](../../Audit/Compiler/Simulation.lean#L79) · [Axiomas](../axiomas.txt#L174) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 124

```lean
Audit.Compiler.can_oracle_of_time {O R : Audit.Machine.Oracle}
  (h : Audit.Machine.PWith R (Audit.Machine.language O)) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R O
```

**Citas directas** [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Compiler.time_simulation`](Compiler.md#auditcompilertime_simulation)

### `Audit.Compiler.substitute_space`

[Prueba](../../Audit/Compiler/Simulation.lean#L84) · [Axiomas](../axiomas.txt#L175) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 124

```lean
Audit.Compiler.substitute_space {O R : Audit.Machine.Oracle}
  (h : Audit.Machine.PSPACEWith R (Audit.Machine.language O)) :
  Audit.Machine.Included (Audit.Machine.PSPACEWith O) (Audit.Machine.PSPACEWith R)
```

**Citas directas** [`Compiler.Can.space_decides`](Compiler.md#auditcompilercanspace_decides) · [`Compiler.can_oracle_of_space`](Compiler.md#auditcompilercan_oracle_of_space) · [`Compiler.space_simulation`](Compiler.md#auditcompilerspace_simulation)

### `Audit.Compiler.substitute_time`

[Prueba](../../Audit/Compiler/Simulation.lean#L90) · [Axiomas](../axiomas.txt#L176) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 130

```lean
Audit.Compiler.substitute_time {O R : Audit.Machine.Oracle}
  (h : Audit.Machine.PWith R (Audit.Machine.language O)) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.PWith R)
```

**Citas directas** [`Compiler.Can.time_decides`](Compiler.md#auditcompilercantime_decides) · [`Compiler.can_oracle_of_time`](Compiler.md#auditcompilercan_oracle_of_time) · [`Compiler.time_simulation`](Compiler.md#auditcompilertime_simulation)

### `Audit.Compiler.oracle_space_eq`

[Prueba](../../Audit/Compiler/Simulation.lean#L95) · [Axiomas](../axiomas.txt#L177) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 131

```lean
Audit.Compiler.oracle_space_eq {O : Audit.Machine.Oracle}
  (h : Audit.Machine.PSPACE (Audit.Machine.language O)) : Audit.Machine.PSPACEWith O = Audit.Machine.PSPACE
```

**Citas directas** [`Compiler.substitute_space`](Compiler.md#auditcompilersubstitute_space) · [`Machine.PSPACE_lift`](General.md#auditmachinepspace_lift) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm)

### `Audit.Compiler.oracle_time_eq`

[Prueba](../../Audit/Compiler/Simulation.lean#L101) · [Axiomas](../axiomas.txt#L178) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 137

```lean
Audit.Compiler.oracle_time_eq {O : Audit.Machine.Oracle} (h : Audit.Machine.P (Audit.Machine.language O)) :
  Audit.Machine.PWith O = Audit.Machine.P
```

**Citas directas** [`Compiler.substitute_time`](Compiler.md#auditcompilersubstitute_time) · [`Machine.P_lift`](General.md#auditmachinep_lift) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm)

### `Audit.Compiler.complete_space_collapse`

[Prueba](../../Audit/Compiler/Simulation.lean#L107) · [Axiomas](../axiomas.txt#L179) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 143

```lean
Audit.Compiler.complete_space_collapse {O : Audit.Machine.Oracle}
  (h : Audit.Machine.CompleteFor Audit.Machine.PSPACE (Audit.Machine.language O)) :
  Audit.Machine.PWith O = Audit.Machine.PSPACEWith O
```

**Citas directas** [`Compiler.oracle_space_eq`](Compiler.md#auditcompileroracle_space_eq) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.complete_lower`](General.md#auditmachinecomplete_lower) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm)

## [Audit/Compiler/Step.lean](../../Audit/Compiler/Step.lean)

### `Audit.Compiler.width_config`

[Prueba](../../Audit/Compiler/Step.lean#L14) · [Axiomas](../axiomas.txt#L180) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Compiler.width_config (c : Audit.Machine.Config) :
  Audit.Compiler.width c = 2 * c.pc + 2 * Audit.Machine.space c + 7
```

**Citas directas** [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.Can.fieldsOf`

[Prueba](../../Audit/Compiler/Step.lean#L21) · [Axiomas](../axiomas.txt#L181) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Compiler.Can.fieldsOf {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config} (h : Audit.Compiler.Can r R f) :
  Audit.Compiler.Can r R fun a => Audit.Compiler.fields (f a)
```

**Citas directas** [`Compiler.Can.recode`](Compiler.md#auditcompilercanrecode)

### `Audit.Compiler.Can.config`

[Prueba](../../Audit/Compiler/Step.lean#L24) · [Axiomas](../axiomas.txt#L182) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Compiler.Can.config {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config}
  (h : Audit.Compiler.Can r R fun a => Audit.Compiler.fields (f a)) : Audit.Compiler.Can r R f
```

**Citas directas** [`Compiler.Can.recode`](Compiler.md#auditcompilercanrecode)

### `Audit.Compiler.Can.pc`

[Prueba](../../Audit/Compiler/Step.lean#L27) · [Axiomas](../axiomas.txt#L183) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 58

```lean
Audit.Compiler.Can.pc {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config} (h : Audit.Compiler.Can r R f) :
  Audit.Compiler.Can r R fun a => (f a).pc
```

**Citas directas** [`Compiler.Can.fieldsOf`](Compiler.md#auditcompilercanfieldsof) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst)

### `Audit.Compiler.Can.x`

[Prueba](../../Audit/Compiler/Step.lean#L30) · [Axiomas](../axiomas.txt#L184) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 61

```lean
Audit.Compiler.Can.x {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config} (h : Audit.Compiler.Can r R f) :
  Audit.Compiler.Can r R fun a => (f a).x
```

**Citas directas** [`Compiler.Can.fieldsOf`](Compiler.md#auditcompilercanfieldsof) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd)

### `Audit.Compiler.Can.y`

[Prueba](../../Audit/Compiler/Step.lean#L33) · [Axiomas](../axiomas.txt#L185) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 61

```lean
Audit.Compiler.Can.y {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config} (h : Audit.Compiler.Can r R f) :
  Audit.Compiler.Can r R fun a => (f a).y
```

**Citas directas** [`Compiler.Can.fieldsOf`](Compiler.md#auditcompilercanfieldsof) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd)

### `Audit.Compiler.Can.stopped`

[Prueba](../../Audit/Compiler/Step.lean#L36) · [Axiomas](../axiomas.txt#L186) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 61

```lean
Audit.Compiler.Can.stopped {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config} (h : Audit.Compiler.Can r R f) :
  Audit.Compiler.Can r R fun a => (f a).out.isSome
```

**Citas directas** [`Compiler.Can.fieldsOf`](Compiler.md#auditcompilercanfieldsof) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd)

### `Audit.Compiler.Can.result`

[Prueba](../../Audit/Compiler/Step.lean#L39) · [Axiomas](../axiomas.txt#L187) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 48

```lean
Audit.Compiler.Can.result {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {f : α → Audit.Machine.Config} (h : Audit.Compiler.Can r R f) :
  Audit.Compiler.Can r R fun a => (f a).out.getD Bool.false
```

**Citas directas** [`Compiler.Can.fieldsOf`](Compiler.md#auditcompilercanfieldsof) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd)

### `Audit.Compiler.can_running`

[Prueba](../../Audit/Compiler/Step.lean#L42) · [Axiomas](../axiomas.txt#L188) · Parámetros externos 10 · De prueba 3 · Teoremas en el cierre 61

```lean
Audit.Compiler.can_running {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {pc : α → Nat} {x y : α → Audit.Machine.Word} (hp : Audit.Compiler.Can r R pc)
  (hx : Audit.Compiler.Can r R x) (hy : Audit.Compiler.Can r R y) :
  Audit.Compiler.Can r R fun a => { pc := pc a, x := x a, y := y a }
```

**Citas directas** [`Compiler.Can.config`](Compiler.md#auditcompilercanconfig) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.can_stopped`

[Prueba](../../Audit/Compiler/Step.lean#L47) · [Axiomas](../axiomas.txt#L189) · Parámetros externos 12 · De prueba 4 · Teoremas en el cierre 61

```lean
Audit.Compiler.can_stopped {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R : Audit.Machine.Oracle} {pc : α → Nat} {x y : α → Audit.Machine.Word} {b : α → Bool}
  (hp : Audit.Compiler.Can r R pc) (hx : Audit.Compiler.Can r R x) (hy : Audit.Compiler.Can r R y)
  (hb : Audit.Compiler.Can r R b) :
  Audit.Compiler.Can r R fun a => { pc := pc a, x := x a, y := y a, out := Option.some (b a) }
```

**Citas directas** [`Compiler.Can.config`](Compiler.md#auditcompilercanconfig) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const)

### `Audit.Compiler.can_start`

[Prueba](../../Audit/Compiler/Step.lean#L52) · [Axiomas](../axiomas.txt#L190) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 63

```lean
Audit.Compiler.can_start {r : Audit.Compiler.Resource} {R : Audit.Machine.Oracle} :
  Audit.Compiler.Can r R Audit.Machine.start
```

**Citas directas** [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_running`](Compiler.md#auditcompilercan_running)

### `Audit.Compiler.can_execute`

[Prueba](../../Audit/Compiler/Step.lean#L54) · [Axiomas](../axiomas.txt#L191) · Parámetros externos 11 · De prueba 3 · Teoremas en el cierre 91

```lean
Audit.Compiler.can_execute {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R O : Audit.Machine.Oracle} (hO : Audit.Compiler.Can r R O) {fb : α → Bool}
  {fc : α → Audit.Machine.Config} (hb : Audit.Compiler.Can r R fb) (hc : Audit.Compiler.Can r R fc)
  (i : Audit.Machine.Instr) :
  Audit.Compiler.Can r R fun a =>
    Audit.Machine.execute O (fb a)
      (have __src := fc a;
      { pc := __src.pc, x := __src.x, y := __src.y })
      i
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.pc`](Compiler.md#auditcompilercanpc) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.Can.y`](Compiler.md#auditcompilercany) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_running`](Compiler.md#auditcompilercan_running) · [`Compiler.can_stopped`](Compiler.md#auditcompilercan_stopped)

### `Audit.Compiler.can_dispatch`

[Prueba](../../Audit/Compiler/Step.lean#L83) · [Axiomas](../axiomas.txt#L192) · Parámetros externos 13 · De prueba 4 · Teoremas en el cierre 96

```lean
Audit.Compiler.can_dispatch {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R O : Audit.Machine.Oracle} (hO : Audit.Compiler.Can r R O) {fb : α → Bool}
  {fc : α → Audit.Machine.Config} (hb : Audit.Compiler.Can r R fb) (hc : Audit.Compiler.Can r R fc)
  (M : Audit.Machine.Program) {fpc : α → Nat} (hp : Audit.Compiler.Can r R fpc) :
  Audit.Compiler.Can r R fun a => Audit.Compiler.dispatch M O (fb a) (fc a) (fpc a)
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.isZero`](Compiler.md#auditcompilercaniszero) · [`Compiler.Can.pred`](Compiler.md#auditcompilercanpred) · [`Compiler.can_execute`](Compiler.md#auditcompilercan_execute)

### `Audit.Compiler.can_step`

[Prueba](../../Audit/Compiler/Step.lean#L94) · [Axiomas](../axiomas.txt#L193) · Parámetros externos 11 · De prueba 3 · Teoremas en el cierre 98

```lean
Audit.Compiler.can_step {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {R O : Audit.Machine.Oracle} (hO : Audit.Compiler.Can r R O) (M : Audit.Machine.Program) {fb : α → Bool}
  {fc : α → Audit.Machine.Config} (hb : Audit.Compiler.Can r R fb) (hc : Audit.Compiler.Can r R fc) :
  Audit.Compiler.Can r R fun a => Audit.Machine.step M O (fb a) (fc a)
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.pc`](Compiler.md#auditcompilercanpc) · [`Compiler.Can.stopped`](Compiler.md#auditcompilercanstopped) · [`Compiler.can_dispatch`](Compiler.md#auditcompilercan_dispatch)

### `Audit.Compiler.dest_le_cap`

[Prueba](../../Audit/Compiler/Step.lean#L112) · [Axiomas](../axiomas.txt#L194) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Compiler.dest_le_cap {i : Audit.Machine.Instr} {M : Audit.Machine.Program} (h : i ∈ M) :
  Audit.Compiler.dest i ≤ Audit.Compiler.cap M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.execute_pc`

[Prueba](../../Audit/Compiler/Step.lean#L121) · [Axiomas](../axiomas.txt#L195) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.execute_pc (O : Audit.Machine.Oracle) (b : Bool) (c : Audit.Machine.Config)
  (i : Audit.Machine.Instr) : (Audit.Machine.execute O b c i).pc ≤ Max.max c.pc (Audit.Compiler.dest i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.step_pc`

[Prueba](../../Audit/Compiler/Step.lean#L126) · [Axiomas](../axiomas.txt#L196) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Compiler.step_pc (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (c : Audit.Machine.Config)
  (b : Bool) : (Audit.Machine.step M O b c).pc ≤ Max.max c.pc (Audit.Compiler.cap M)
```

**Citas directas** [`Compiler.dest_le_cap`](Compiler.md#auditcompilerdest_le_cap) · [`Compiler.execute_pc`](Compiler.md#auditcompilerexecute_pc)

### `Audit.Compiler.run_pc`

[Prueba](../../Audit/Compiler/Step.lean#L138) · [Axiomas](../axiomas.txt#L197) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Compiler.run_pc (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (w : Audit.Machine.Path) (t : Nat) :
  (Audit.Machine.run M O w (Audit.Machine.start x) t).pc ≤ Audit.Compiler.cap M
```

**Citas directas** [`Compiler.step_pc`](Compiler.md#auditcompilerstep_pc) · [`Machine.run_succ`](General.md#auditmachinerun_succ)

## [Audit/Compiler/Transfer.lean](../../Audit/Compiler/Transfer.lean)

### `Audit.Compiler.pack_length`

[Prueba](../../Audit/Compiler/Transfer.lean#L12) · [Axiomas](../axiomas.txt#L198) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.pack_length (w y : Audit.Machine.Word) :
  List.length (Audit.Compiler.pack w y) = 2 * List.length w + 1 + List.length y
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.read_cons`

[Prueba](../../Audit/Compiler/Transfer.lean#L44) · [Axiomas](../axiomas.txt#L199) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.read_cons (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (b : Bool)
  (x y : Audit.Machine.Word) :
  Audit.Compiler.Test.read O d.test (d.tapes (b :: x) y) = (Option.some b, d.tapes x y)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.read_nil`

[Prueba](../../Audit/Compiler/Transfer.lean#L47) · [Axiomas](../axiomas.txt#L200) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.read_nil (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (y : Audit.Machine.Word) :
  Audit.Compiler.Test.read O d.test (d.tapes [] y) = (Option.none, d.tapes [] y)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.pop_exec`

[Prueba](../../Audit/Compiler/Transfer.lean#L50) · [Axiomas](../axiomas.txt#L201) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 19

```lean
Audit.Compiler.pop_exec {O : Audit.Machine.Oracle} {d : Audit.Compiler.Side} {f : Bool → Audit.Compiler.Cmd}
  {b : Bool} {x y : Audit.Machine.Word} {u : Audit.Compiler.Tapes} {n : Nat}
  (h : Audit.Compiler.Exec Audit.Compiler.Resource.time O (f b) (d.tapes x y) u n) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.pop d f) (d.tapes (b :: x) y) u (1 + n)
```

**Citas directas** [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons)

### `Audit.Compiler.raw_nil`

[Prueba](../../Audit/Compiler/Transfer.lean#L54) · [Axiomas](../axiomas.txt#L202) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.Compiler.raw_nil (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (f : Bool → Audit.Compiler.Cmd)
  (y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.rawLoop d f) (d.tapes [] y)
    (d.tapes [] y) 2
```

**Citas directas** [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.read_nil`](Compiler.md#auditcompilerread_nil) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.raw_cons`

[Prueba](../../Audit/Compiler/Transfer.lean#L60) · [Axiomas](../axiomas.txt#L203) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 19

```lean
Audit.Compiler.raw_cons {O : Audit.Machine.Oracle} {d : Audit.Compiler.Side} {f : Bool → Audit.Compiler.Cmd}
  {b : Bool} {x y : Audit.Machine.Word} {u v : Audit.Compiler.Tapes} {m n : Nat}
  (h : Audit.Compiler.Exec Audit.Compiler.Resource.time O (f b) (d.tapes x y) u n)
  (more : Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.rawLoop d f) u v m) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.rawLoop d f) (d.tapes (b :: x) y) v
    (1 + (n + m))
```

**Citas directas** [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons) · [`Compiler.repeat_exec`](Compiler.md#auditcompilerrepeat_exec)

### `Audit.Compiler.pack_nil`

[Prueba](../../Audit/Compiler/Transfer.lean#L66) · [Axiomas](../axiomas.txt#L204) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.Compiler.pack_nil (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (f : Bool → Audit.Compiler.Cmd)
  (x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.packLoop d f)
    (d.tapes (Audit.Compiler.pack [] x) y) (d.tapes x y) 2
```

**Citas directas** [`Compiler.exit_exec`](Compiler.md#auditcompilerexit_exec) · [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.pack_cons`

[Prueba](../../Audit/Compiler/Transfer.lean#L71) · [Axiomas](../axiomas.txt#L205) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 21

```lean
Audit.Compiler.pack_cons {O : Audit.Machine.Oracle} {d : Audit.Compiler.Side}
  {f : Bool → Audit.Compiler.Cmd} {b : Bool} {x y : Audit.Machine.Word} {u v : Audit.Compiler.Tapes}
  {m n : Nat} (h : Audit.Compiler.Exec Audit.Compiler.Resource.time O (f b) (d.tapes x y) u n)
  (more : Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.packLoop d f) u v m) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.packLoop d f)
    (d.tapes (Bool.false :: b :: x) y) v (1 + (1 + n + m))
```

**Citas directas** [`Compiler.pop_exec`](Compiler.md#auditcompilerpop_exec) · [`Compiler.read_cons`](Compiler.md#auditcompilerread_cons) · [`Compiler.repeat_exec`](Compiler.md#auditcompilerrepeat_exec)

### `Audit.Compiler.addBit_exec`

[Prueba](../../Audit/Compiler/Transfer.lean#L83) · [Axiomas](../axiomas.txt#L206) · Parámetros externos 7 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Compiler.addBit_exec (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (coded b : Bool)
  (x y z : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.addBit d.other coded b)
    (d.tapes x (Audit.Compiler.frame coded z y)) (d.tapes x (Audit.Compiler.frame coded (b :: z) y)) 2
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec)

### `Audit.Compiler.moveLoop_exec`

[Prueba](../../Audit/Compiler/Transfer.lean#L95) · [Axiomas](../axiomas.txt#L207) · Parámetros externos 9 · De prueba 1 · Teoremas en el cierre 32

```lean
Audit.Compiler.moveLoop_exec (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (src dst : Bool)
  (w x y z : Audit.Machine.Word) (hx : src = Bool.false → x = []) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.moveLoop d src dst)
    (d.tapes (Audit.Compiler.frame src w x) (Audit.Compiler.frame dst z y))
    (d.tapes x (Audit.Compiler.frame dst (List.reverse w ++ z) y)) (4 * List.length w + 2)
```

**Citas directas** [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.addBit_exec`](Compiler.md#auditcompileraddbit_exec) · [`Compiler.pack_cons`](Compiler.md#auditcompilerpack_cons) · [`Compiler.pack_nil`](Compiler.md#auditcompilerpack_nil) · [`Compiler.raw_cons`](Compiler.md#auditcompilerraw_cons) · [`Compiler.raw_nil`](Compiler.md#auditcompilerraw_nil)

### `Audit.Compiler.move_exec`

[Prueba](../../Audit/Compiler/Transfer.lean#L117) · [Axiomas](../axiomas.txt#L208) · Parámetros externos 8 · De prueba 1 · Teoremas en el cierre 33

```lean
Audit.Compiler.move_exec (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (src dst : Bool)
  (w x y : Audit.Machine.Word) (hx : src = Bool.false → x = []) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.move d src dst)
    (d.tapes (Audit.Compiler.frame src w x) y) (d.tapes x (Audit.Compiler.frame dst (List.reverse w) y))
    (4 * List.length w + 3)
```

**Citas directas** [`Compiler.Exec.seq`](Compiler.md#auditcompilerexecseq) · [`Compiler.Exec.weaken`](Compiler.md#auditcompilerexecweaken) · [`Compiler.moveLoop_exec`](Compiler.md#auditcompilermoveloop_exec) · [`Compiler.push_exec`](Compiler.md#auditcompilerpush_exec) · [`Compiler.skip_exec`](Compiler.md#auditcompilerskip_exec)

### `Audit.Compiler.move_packed`

[Prueba](../../Audit/Compiler/Transfer.lean#L128) · [Axiomas](../axiomas.txt#L209) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Compiler.move_packed (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side)
  (w x y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.move d Bool.true Bool.true)
    (d.tapes (Audit.Compiler.pack w x) y) (d.tapes x (Audit.Compiler.pack (List.reverse w) y))
    (4 * List.length w + 3)
```

**Citas directas** [`Compiler.move_exec`](Compiler.md#auditcompilermove_exec)

### `Audit.Compiler.move_raw`

[Prueba](../../Audit/Compiler/Transfer.lean#L133) · [Axiomas](../axiomas.txt#L210) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Compiler.move_raw (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side) (w y : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.move d Bool.false Bool.true)
    (d.tapes w y) (d.tapes [] (Audit.Compiler.pack (List.reverse w) y)) (4 * List.length w + 3)
```

**Citas directas** [`Compiler.move_exec`](Compiler.md#auditcompilermove_exec)

### `Audit.Compiler.move_restore`

[Prueba](../../Audit/Compiler/Transfer.lean#L139) · [Axiomas](../axiomas.txt#L211) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Compiler.move_restore (O : Audit.Machine.Oracle) (d : Audit.Compiler.Side)
  (w x : Audit.Machine.Word) :
  Audit.Compiler.Exec Audit.Compiler.Resource.time O (Audit.Compiler.move d Bool.true Bool.false)
    (d.tapes (Audit.Compiler.pack (List.reverse w) x) []) (d.tapes x w) (4 * List.length w + 3)
```

**Citas directas** [`Compiler.move_exec`](Compiler.md#auditcompilermove_exec)

## [Audit/Compiler/Tree.lean](../../Audit/Compiler/Tree.lean)

### `Audit.Compiler.Tree.combine_ex`

[Prueba](../../Audit/Compiler/Tree.lean#L13) · [Axiomas](../axiomas.txt#L212) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.Tree.combine_ex (a b : Bool) :
  Audit.Compiler.Tree.combine Bool.false a b = Bool.true ↔ a = Bool.true ∨ b = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.Tree.combine_all`

[Prueba](../../Audit/Compiler/Tree.lean#L16) · [Axiomas](../axiomas.txt#L213) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Compiler.Tree.combine_all (a b : Bool) :
  Audit.Compiler.Tree.combine Bool.true a b = Bool.true ↔ a = Bool.true ∧ b = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Compiler.Tree.exists_value`

[Prueba](../../Audit/Compiler/Tree.lean#L24) · [Axiomas](../axiomas.txt#L214) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Compiler.Tree.exists_value (leaf : Audit.Machine.Word → Bool) (n : Nat) (v : Audit.Machine.Word) :
  Audit.Compiler.Tree.value leaf (List.replicate n Bool.false) v = Bool.true ↔
    ∃ w, List.length w = n ∧ leaf (v ++ w) = Bool.true
```

**Citas directas** [`Compiler.Tree.combine_ex`](Compiler.md#auditcompilertreecombine_ex)

### `Audit.Compiler.Tree.can_active`

[Prueba](../../Audit/Compiler/Tree.lean#L67) · [Axiomas](../axiomas.txt#L215) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 80

```lean
Audit.Compiler.Tree.can_active {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can Audit.Compiler.Resource.space O Audit.Compiler.Tree.active
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.or`](Compiler.md#auditcompilercanor) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Compiler.Tree.can_next`

[Prueba](../../Audit/Compiler/Tree.lean#L70) · [Axiomas](../axiomas.txt#L216) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 94

```lean
Audit.Compiler.Tree.can_next {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {test : α × Audit.Machine.Word → Bool} (h : Audit.Compiler.Can Audit.Compiler.Resource.space O test) :
  Audit.Compiler.Can Audit.Compiler.Resource.space O (Audit.Compiler.Tree.next test)
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.eqBool`](Compiler.md#auditcompilercaneqbool) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.reverse`](Compiler.md#auditcompilercanreverse) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Compiler.Tree.state_size`

[Prueba](../../Audit/Compiler/Tree.lean#L88) · [Axiomas](../axiomas.txt#L217) · Parámetros externos 8 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Compiler.Tree.state_size {α : Type} [Audit.Compiler.Data α] (a : α) (qs st v : Audit.Machine.Word)
  (up b : Bool) :
  Audit.Compiler.width (a, qs, st, v, up, b) =
    2 * Audit.Compiler.width a + 2 * List.length qs + 2 * List.length st + 2 * List.length v + 8
```

**Citas directas** [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.Tree.traverse`

[Prueba](../../Audit/Compiler/Tree.lean#L96) · [Axiomas](../axiomas.txt#L218) · Parámetros externos 12 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Compiler.Tree.traverse {α : Type} [Audit.Compiler.Data α] (test : α × Audit.Machine.Word → Bool)
  (a : α) (qs st v : Audit.Machine.Word) (N : Nat)
  (hN : 2 * Audit.Compiler.width a + 4 * List.length qs + 2 * List.length st + 2 * List.length v + 8 ≤ N)
  (finish : Audit.Compiler.Tree.State α) {n : Nat}
  (rest :
    Audit.Compiler.Trace Audit.Compiler.Tree.active (Audit.Compiler.Tree.next test) N
      (a, qs, st, v, Bool.true, Audit.Compiler.Tree.value (fun u => test (a, u)) qs (List.reverse v)) finish
      n) :
  ∃ j,
    Audit.Compiler.Trace Audit.Compiler.Tree.active (Audit.Compiler.Tree.next test) N
      (a, qs, st, v, Bool.false, Bool.false) finish j
```

**Citas directas** [`Compiler.Tree.state_size`](Compiler.md#auditcompilertreestate_size)

### `Audit.Compiler.Tree.can_value`

[Prueba](../../Audit/Compiler/Tree.lean#L141) · [Axiomas](../axiomas.txt#L219) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 100

```lean
Audit.Compiler.Tree.can_value {α : Type} [Audit.Compiler.Data α] {O : Audit.Machine.Oracle}
  {test : α × Audit.Machine.Word → Bool} (h : Audit.Compiler.Can Audit.Compiler.Resource.space O test) :
  Audit.Compiler.Can Audit.Compiler.Resource.space O fun z =>
    Audit.Compiler.Tree.value (fun u => test (z.fst, u)) z.snd []
```

**Citas directas** [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.spaceLoop`](Compiler.md#auditcompilercanspaceloop) · [`Compiler.Tree.can_active`](Compiler.md#auditcompilertreecan_active) · [`Compiler.Tree.can_next`](Compiler.md#auditcompilertreecan_next) · [`Compiler.Tree.traverse`](Compiler.md#auditcompilertreetraverse) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

## [Audit/Compiler/Words.lean](../../Audit/Compiler/Words.lean)

### `Audit.Compiler.Can.length`

[Prueba](../../Audit/Compiler/Words.lean#L9) · [Axiomas](../axiomas.txt#L220) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 90

```lean
Audit.Compiler.Can.length {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun a => List.length (f a)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length)

### `Audit.Compiler.Can.replicate`

[Prueba](../../Audit/Compiler/Words.lean#L12) · [Axiomas](../axiomas.txt#L221) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 94

```lean
Audit.Compiler.Can.replicate {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Nat} (h : Audit.Compiler.Can r O f) (b : Bool) :
  Audit.Compiler.Can r O fun a => List.replicate (f a) b
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_cons`](Compiler.md#auditcompilercan_cons) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.width_nat`](Compiler.md#auditcompilerwidth_nat)

### `Audit.Compiler.Can.drop`

[Prueba](../../Audit/Compiler/Words.lean#L20) · [Axiomas](../axiomas.txt#L222) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 94

```lean
Audit.Compiler.Can.drop {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} {g : α → Nat} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => List.drop (g a) (f a)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Compiler.Can.atD`

[Prueba](../../Audit/Compiler/Words.lean#L27) · [Axiomas](../axiomas.txt#L223) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 96

```lean
Audit.Compiler.Can.atD {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} {g : α → Nat} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => (f a)[g a]?.getD Bool.false
```

**Citas directas** [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.drop`](Compiler.md#auditcompilercandrop) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead)

### `Audit.Compiler.reverse_trace`

[Prueba](../../Audit/Compiler/Words.lean#L37) · [Axiomas](../axiomas.txt#L224) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Compiler.reverse_trace (x y : Audit.Machine.Word) (N : Nat)
  (h : 2 * List.length x + 1 + List.length y ≤ N) :
  Audit.Compiler.Trace Audit.Compiler.revTest Audit.Compiler.revNext N (x, y) ([], List.reverse x ++ y)
    (List.length x)
```

**Citas directas** [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.can_reverse_append`

[Prueba](../../Audit/Compiler/Words.lean#L46) · [Axiomas](../axiomas.txt#L225) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 89

```lean
Audit.Compiler.can_reverse_append {r : Audit.Compiler.Resource} {O : Audit.Machine.Oracle} :
  Audit.Compiler.Can r O fun z => List.reverse z.fst ++ z.snd
```

**Citas directas** [`Compiler.Can.cons`](Compiler.md#auditcompilercancons) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.Can.loop`](Compiler.md#auditcompilercanloop) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.reverse_trace`](Compiler.md#auditcompilerreverse_trace) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair)

### `Audit.Compiler.Can.reverse`

[Prueba](../../Audit/Compiler/Words.lean#L55) · [Axiomas](../axiomas.txt#L226) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 90

```lean
Audit.Compiler.Can.reverse {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f) :
  Audit.Compiler.Can r O fun a => List.reverse (f a)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_reverse_append`](Compiler.md#auditcompilercan_reverse_append)

### `Audit.Compiler.Can.append`

[Prueba](../../Audit/Compiler/Words.lean#L59) · [Axiomas](../axiomas.txt#L227) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 91

```lean
Audit.Compiler.Can.append {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Audit.Machine.Word} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => f a ++ g a
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.reverse`](Compiler.md#auditcompilercanreverse) · [`Compiler.can_reverse_append`](Compiler.md#auditcompilercan_reverse_append)

### `Audit.Compiler.Can.eqBool`

[Prueba](../../Audit/Compiler/Words.lean#L63) · [Axiomas](../axiomas.txt#L228) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 69

```lean
Audit.Compiler.Can.eqBool {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f g : α → Bool} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => f a == g a
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.not`](Compiler.md#auditcompilercannot)

### `Audit.Compiler.Can.take`

[Prueba](../../Audit/Compiler/Words.lean#L67) · [Axiomas](../axiomas.txt#L229) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 103

```lean
Audit.Compiler.Can.take {α : Type} [Audit.Compiler.Data α] {r : Audit.Compiler.Resource}
  {O : Audit.Machine.Oracle} {f : α → Audit.Machine.Word} {g : α → Nat} (h : Audit.Compiler.Can r O f)
  (k : Audit.Compiler.Can r O g) : Audit.Compiler.Can r O fun a => List.take (g a) (f a)
```

**Citas directas** [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.drop`](Compiler.md#auditcompilercandrop) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.reverse`](Compiler.md#auditcompilercanreverse) · [`Compiler.Can.sub`](Compiler.md#auditcompilercansub)
