# Firmas de Separation

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Separation/Counting.lean](../../Audit/Separation/Counting.lean)

### `Audit.Separation.square_le_power`

[Prueba](../../Audit/Separation/Counting.lean#L8) · [Axiomas](../axiomas.txt#L1153) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Separation.square_le_power {m : Nat} (hm : 4 ≤ m) : m * m ≤ 2 ^ m
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.fresh_spec`

[Prueba](../../Audit/Separation/Counting.lean#L23) · [Axiomas](../axiomas.txt#L1154) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Separation.fresh_spec (p : Audit.Machine.Poly) (k : Nat) :
  k < Audit.Separation.fresh p k ∧ p.eval (Audit.Separation.fresh p k) < 2 ^ Audit.Separation.fresh p k
```

**Citas directas** [`Separation.square_le_power`](Separation.md#auditseparationsquare_le_power)

### `Audit.Separation.fresh_length`

[Prueba](../../Audit/Separation/Counting.lean#L45) · [Axiomas](../axiomas.txt#L1155) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Separation.fresh_length (p : Audit.Machine.Poly) (k : Nat) : ∃ n, n > k ∧ p.eval n < 2 ^ n
```

**Citas directas** [`Separation.fresh_spec`](Separation.md#auditseparationfresh_spec)

### `Audit.Separation.words_count`

[Prueba](../../Audit/Separation/Counting.lean#L52) · [Axiomas](../axiomas.txt#L1156) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.words_count (n : Nat) : (Audit.Separation.words n).length = 2 ^ n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.words_length`

[Prueba](../../Audit/Separation/Counting.lean#L57) · [Axiomas](../axiomas.txt#L1157) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Separation.words_length {w : Audit.Machine.Word} {n : Nat} (h : w ∈ Audit.Separation.words n) :
  List.length w = n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.words_unique`

[Prueba](../../Audit/Separation/Counting.lean#L64) · [Axiomas](../axiomas.txt#L1158) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.words_unique (n : Nat) : (Audit.Separation.words n).Nodup
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.missing_spec`

[Prueba](../../Audit/Separation/Counting.lean#L80) · [Axiomas](../axiomas.txt#L1159) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Separation.missing_spec (xs : List Audit.Machine.Word) (n : Nat) (h : xs.length < 2 ^ n) :
  List.length (Audit.Separation.missing xs n) = n ∧ ¬Audit.Separation.missing xs n ∈ xs
```

**Citas directas** [`Separation.words_count`](Separation.md#auditseparationwords_count) · [`Separation.words_length`](Separation.md#auditseparationwords_length) · [`Separation.words_unique`](Separation.md#auditseparationwords_unique)

### `Audit.Separation.missing_word`

[Prueba](../../Audit/Separation/Counting.lean#L97) · [Axiomas](../axiomas.txt#L1160) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 4

```lean
Audit.Separation.missing_word (xs : List Audit.Machine.Word) (n : Nat) (h : xs.length < 2 ^ n) :
  ∃ w, List.length w = n ∧ ¬w ∈ xs
```

**Citas directas** [`Separation.missing_spec`](Separation.md#auditseparationmissing_spec)

## [Audit/Separation/Diagonal.lean](../../Audit/Separation/Diagonal.lean)

### `Audit.Separation.step_agrees`

[Prueba](../../Audit/Separation/Diagonal.lean#L18) · [Axiomas](../axiomas.txt#L1161) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Separation.step_agrees {O R : Audit.Machine.Oracle} (M : Audit.Machine.Program) (b : Bool)
  (c : Audit.Machine.Config) (h : O c.x = R c.x) : Audit.Machine.step M O b c = Audit.Machine.step M R b c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.det_agrees`

[Prueba](../../Audit/Separation/Diagonal.lean#L23) · [Axiomas](../axiomas.txt#L1162) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Separation.det_agrees {O R : Audit.Machine.Oracle} (M : Audit.Machine.Program)
  (x : Audit.Machine.Word) (t : Nat)
  (h : ∀ (w : Audit.Machine.Word), w ∈ Audit.Separation.seen M O x t → O w = R w) :
  Audit.Machine.det M O x t = Audit.Machine.det M R x t
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Separation.step_agrees`](Separation.md#auditseparationstep_agrees)

### `Audit.Separation.seen_size`

[Prueba](../../Audit/Separation/Diagonal.lean#L39) · [Axiomas](../axiomas.txt#L1163) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.seen_size (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (t : Nat) : (Audit.Separation.seen M O x t).length = t
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.seen_bound`

[Prueba](../../Audit/Separation/Diagonal.lean#L42) · [Axiomas](../axiomas.txt#L1164) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Separation.seen_bound {M : Audit.Machine.Program} {O : Audit.Machine.Oracle}
  {x w : Audit.Machine.Word} {t : Nat} (h : w ∈ Audit.Separation.seen M O x t) :
  List.length w ≤ List.length x + t
```

**Citas directas** [`Machine.query_length`](General.md#auditmachinequery_length)

### `Audit.Separation.ones_length`

[Prueba](../../Audit/Separation/Diagonal.lean#L63) · [Axiomas](../axiomas.txt#L1165) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.ones_length (n : Nat) : List.length (Audit.Separation.ones n) = n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.advance_spec`

[Prueba](../../Audit/Separation/Diagonal.lean#L82) · [Axiomas](../axiomas.txt#L1166) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Separation.advance_spec (s : Audit.Separation.Segment) (p : Audit.Separation.Plan) :
  have n := Audit.Separation.fresh p.clock s.limit;
  s.limit < n ∧
    p.clock.eval n < 2 ^ n ∧
      Audit.Separation.Agrees s (Audit.Separation.advance s p).table ∧
        ∀ (O : Audit.Machine.Oracle),
          Audit.Separation.Agrees (Audit.Separation.advance s p) O → Audit.Separation.FailsAt p O n
```

**Citas directas** [`Separation.det_agrees`](Separation.md#auditseparationdet_agrees) · [`Separation.fresh_spec`](Separation.md#auditseparationfresh_spec) · [`Separation.missing_spec`](Separation.md#auditseparationmissing_spec) · [`Separation.ones_length`](Separation.md#auditseparationones_length) · [`Separation.seen_bound`](Separation.md#auditseparationseen_bound) · [`Separation.seen_size`](Separation.md#auditseparationseen_size)

### `Audit.Separation.advances`

[Prueba](../../Audit/Separation/Diagonal.lean#L135) · [Axiomas](../axiomas.txt#L1167) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 18

```lean
Audit.Separation.advances (s : Audit.Separation.Segment) (p : Audit.Separation.Plan) :
  Audit.Separation.Advances s (Audit.Separation.advance s p) p
```

**Citas directas** [`Separation.advance_spec`](Separation.md#auditseparationadvance_spec) · [`Separation.ones_length`](Separation.md#auditseparationones_length)

### `Audit.Separation.extend`

[Prueba](../../Audit/Separation/Diagonal.lean#L142) · [Axiomas](../axiomas.txt#L1168) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 19

```lean
Audit.Separation.extend (s : Audit.Separation.Segment) (p : Audit.Separation.Plan) :
  ∃ t, Audit.Separation.Advances s t p
```

**Citas directas** [`Separation.advances`](Separation.md#auditseparationadvances)

### `Audit.Separation.stage_step`

[Prueba](../../Audit/Separation/Diagonal.lean#L148) · [Axiomas](../axiomas.txt#L1169) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 19

```lean
Audit.Separation.stage_step (i : Nat) :
  Audit.Separation.Advances (Audit.Separation.stage i) (Audit.Separation.stage (i + 1))
    (Audit.Separation.enumerate i)
```

**Citas directas** [`Separation.advances`](Separation.md#auditseparationadvances)

### `Audit.Separation.stage_bound`

[Prueba](../../Audit/Separation/Diagonal.lean#L152) · [Axiomas](../axiomas.txt#L1170) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 20

```lean
Audit.Separation.stage_bound (i : Nat) : i ≤ (Audit.Separation.stage i).limit
```

**Citas directas** [`Separation.stage_step`](Separation.md#auditseparationstage_step)

### `Audit.Separation.stage_mono`

[Prueba](../../Audit/Separation/Diagonal.lean#L157) · [Axiomas](../axiomas.txt#L1171) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 20

```lean
Audit.Separation.stage_mono {i j : Nat} (h : i ≤ j) :
  (Audit.Separation.stage i).limit ≤ (Audit.Separation.stage j).limit ∧
    Audit.Separation.Agrees (Audit.Separation.stage i) (Audit.Separation.stage j).table
```

**Citas directas** [`Separation.stage_step`](Separation.md#auditseparationstage_step)

### `Audit.Separation.readAt_spec`

[Prueba](../../Audit/Separation/Diagonal.lean#L173) · [Axiomas](../axiomas.txt#L1172) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.Separation.readAt_spec (w : Audit.Machine.Word) (i t : Nat) :
  Audit.Separation.readAt w i t = (Audit.Separation.stage (i + t)).table w
```

**Citas directas** [`Separation.stage_mono`](Separation.md#auditseparationstage_mono)

### `Audit.Separation.B_spec`

[Prueba](../../Audit/Separation/Diagonal.lean#L183) · [Axiomas](../axiomas.txt#L1173) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 22

```lean
Audit.Separation.B_spec (w : Audit.Machine.Word) :
  Audit.Separation.B w = (Audit.Separation.stage (List.length w)).table w
```

**Citas directas** [`Separation.readAt_spec`](Separation.md#auditseparationreadat_spec)

### `Audit.Separation.B_nil`

[Prueba](../../Audit/Separation/Diagonal.lean#L186) · [Axiomas](../axiomas.txt#L1174) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.B_nil : Audit.Separation.B [] = Bool.true
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.B_agrees`

[Prueba](../../Audit/Separation/Diagonal.lean#L188) · [Axiomas](../axiomas.txt#L1175) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 24

```lean
Audit.Separation.B_agrees (i : Nat) : Audit.Separation.Agrees (Audit.Separation.stage i) Audit.Separation.B
```

**Citas directas** [`Separation.B_spec`](Separation.md#auditseparationb_spec) · [`Separation.stage_bound`](Separation.md#auditseparationstage_bound) · [`Separation.stage_mono`](Separation.md#auditseparationstage_mono)

### `Audit.Separation.stage_failure`

[Prueba](../../Audit/Separation/Diagonal.lean#L197) · [Axiomas](../axiomas.txt#L1176) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 25

```lean
Audit.Separation.stage_failure (i : Nat) :
  (Audit.Separation.stage i).limit < Audit.Separation.challenge i ∧
    (Audit.Separation.enumerate i).clock.eval (Audit.Separation.challenge i) <
        2 ^ Audit.Separation.challenge i ∧
      Audit.Separation.FailsAt (Audit.Separation.enumerate i) Audit.Separation.B
        (Audit.Separation.challenge i)
```

**Citas directas** [`Separation.B_agrees`](Separation.md#auditseparationb_agrees) · [`Separation.advance_spec`](Separation.md#auditseparationadvance_spec)

### `Audit.Separation.witness_not_in_P`

[Prueba](../../Audit/Separation/Diagonal.lean#L203) · [Axiomas](../axiomas.txt#L1177) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 32

```lean
Audit.Separation.witness_not_in_P :
  ¬Audit.Machine.PWith Audit.Separation.B (Audit.Separation.ExistsLength Audit.Separation.B)
```

**Citas directas** [`Separation.B_agrees`](Separation.md#auditseparationb_agrees) · [`Separation.all_plans`](Separation.md#auditseparationall_plans) · [`Separation.stage_step`](Separation.md#auditseparationstage_step)

### `Audit.Separation.B_separates`

[Prueba](../../Audit/Separation/Diagonal.lean#L210) · [Axiomas](../axiomas.txt#L1178) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Separation.B_separates :
  Audit.Machine.PWith Audit.Separation.B ≠ Audit.Machine.NPWith Audit.Separation.B
```

**Citas directas** [`Separation.witness_in_NP`](Separation.md#auditseparationwitness_in_np) · [`Separation.witness_not_in_P`](Separation.md#auditseparationwitness_not_in_p)

### `Audit.Separation.separating_oracle`

[Prueba](../../Audit/Separation/Diagonal.lean#L216) · [Axiomas](../axiomas.txt#L1179) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Separation.separating_oracle : ∃ O, Audit.Machine.PWith O ≠ Audit.Machine.NPWith O
```

**Citas directas** [`Separation.B_separates`](Separation.md#auditseparationb_separates)

## [Audit/Separation/Enumeration.lean](../../Audit/Separation/Enumeration.lean)

### `Audit.Separation.pair_lt`

[Prueba](../../Audit/Separation/Enumeration.lean#L14) · [Axiomas](../axiomas.txt#L1180) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Separation.pair_lt {a b c d : Nat} (h : a + b < c + d) :
  Audit.Separation.pair a b < Audit.Separation.pair c d
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.pair_eq`

[Prueba](../../Audit/Separation/Enumeration.lean#L20) · [Axiomas](../axiomas.txt#L1181) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Separation.pair_eq {a b c d : Nat} :
  Audit.Separation.pair a b = Audit.Separation.pair c d ↔ a = c ∧ b = d
```

**Citas directas** [`Separation.pair_lt`](Separation.md#auditseparationpair_lt)

### `Audit.Separation.bit_eq`

[Prueba](../../Audit/Separation/Enumeration.lean#L44) · [Axiomas](../axiomas.txt#L1182) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.bit_eq {a b : Bool} : a.toNat = b.toNat ↔ a = b
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.instr_eq`

[Prueba](../../Audit/Separation/Enumeration.lean#L47) · [Axiomas](../axiomas.txt#L1183) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Separation.instr_eq {a b : Audit.Machine.Instr} :
  Audit.Separation.encodeInstr a = Audit.Separation.encodeInstr b ↔ a = b
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.program_eq`

[Prueba](../../Audit/Separation/Enumeration.lean#L54) · [Axiomas](../axiomas.txt#L1184) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Separation.program_eq {M N : Audit.Machine.Program} :
  Audit.Separation.encodeProgram M = Audit.Separation.encodeProgram N ↔ M = N
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.index_injective`

[Prueba](../../Audit/Separation/Enumeration.lean#L61) · [Axiomas](../axiomas.txt#L1185) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Separation.index_injective : Function.Injective Audit.Separation.index
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.sqrt_pair`

[Prueba](../../Audit/Separation/Enumeration.lean#L67) · [Axiomas](../axiomas.txt#L1186) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.sqrt_pair (a b : Nat) : (Audit.Separation.pair a b).sqrt = a + b
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.unpair_pair`

[Prueba](../../Audit/Separation/Enumeration.lean#L87) · [Axiomas](../axiomas.txt#L1187) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Separation.unpair_pair (a b : Nat) : Audit.Separation.unpair (Audit.Separation.pair a b) = (a, b)
```

**Citas directas** [`Separation.sqrt_pair`](Separation.md#auditseparationsqrt_pair)

### `Audit.Separation.decodeInstr_encode`

[Prueba](../../Audit/Separation/Enumeration.lean#L107) · [Axiomas](../axiomas.txt#L1188) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Separation.decodeInstr_encode (i : Audit.Machine.Instr) :
  Audit.Separation.decodeInstr (Audit.Separation.encodeInstr i) = i
```

**Citas directas** [`Separation.unpair_pair`](Separation.md#auditseparationunpair_pair)

### `Audit.Separation.readProgram_encode`

[Prueba](../../Audit/Separation/Enumeration.lean#L115) · [Axiomas](../axiomas.txt#L1189) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Separation.readProgram_encode (M : Audit.Machine.Program) (t : Nat) (ht : List.length M ≤ t) :
  Audit.Separation.readProgram t (Audit.Separation.encodeProgram M) = M
```

**Citas directas** [`Separation.decodeInstr_encode`](Separation.md#auditseparationdecodeinstr_encode) · [`Separation.unpair_pair`](Separation.md#auditseparationunpair_pair)

### `Audit.Separation.length_le_code`

[Prueba](../../Audit/Separation/Enumeration.lean#L125) · [Axiomas](../axiomas.txt#L1190) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.length_le_code (M : Audit.Machine.Program) :
  List.length M ≤ Audit.Separation.encodeProgram M
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.enumerate_index`

[Prueba](../../Audit/Separation/Enumeration.lean#L142) · [Axiomas](../axiomas.txt#L1191) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Separation.enumerate_index (t : Audit.Separation.Plan) :
  Audit.Separation.enumerate (Audit.Separation.index t) = t
```

**Citas directas** [`Separation.length_le_code`](Separation.md#auditseparationlength_le_code) · [`Separation.readProgram_encode`](Separation.md#auditseparationreadprogram_encode) · [`Separation.unpair_pair`](Separation.md#auditseparationunpair_pair)

### `Audit.Separation.all_plans`

[Prueba](../../Audit/Separation/Enumeration.lean#L145) · [Axiomas](../axiomas.txt#L1192) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 6

```lean
Audit.Separation.all_plans : Function.Surjective Audit.Separation.enumerate
```

**Citas directas** [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index)

## [Audit/Separation/Guess.lean](../../Audit/Separation/Guess.lean)

### `Audit.Separation.guesses_length`

[Prueba](../../Audit/Separation/Guess.lean#L28) · [Axiomas](../axiomas.txt#L1193) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.guesses_length (x : Audit.Machine.Word) (r : Audit.Machine.Path) :
  List.length (Audit.Separation.guesses x r) = List.length x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.guesses_surj`

[Prueba](../../Audit/Separation/Guess.lean#L33) · [Axiomas](../axiomas.txt#L1194) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Separation.guesses_surj (x w : Audit.Machine.Word) (h : List.length w = List.length x) :
  ∃ r, Audit.Separation.guesses x r = w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.guess_one`

[Prueba](../../Audit/Separation/Guess.lean#L50) · [Axiomas](../axiomas.txt#L1195) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.guess_one (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word) (b : Bool)
  (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Separation.guesser O r { pc := 0, x := b :: x, y := y } 3 =
    { pc := 0, x := x, y := r 1 :: y }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.guess_phase`

[Prueba](../../Audit/Separation/Guess.lean#L56) · [Axiomas](../axiomas.txt#L1196) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Separation.guess_phase (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word)
  (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Separation.guesser O r { pc := 0, x := x, y := y } (3 * List.length x + 1) =
    { pc := 4, x := [], y := List.reverse (Audit.Separation.guesses x r) ++ y }
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add) · [`Separation.guess_one`](Separation.md#auditseparationguess_one)

### `Audit.Separation.restore_phase`

[Prueba](../../Audit/Separation/Guess.lean#L66) · [Axiomas](../axiomas.txt#L1197) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Separation.restore_phase (O : Audit.Machine.Oracle) (x y : Audit.Machine.Word)
  (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Separation.guesser O r { pc := 4, x := x, y := y } (2 * List.length y + 2) =
    { pc := 7, x := List.reverse y ++ x, y := [], out := Option.some (O (List.reverse y ++ x)) }
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Separation.guesser_run`

[Prueba](../../Audit/Separation/Guess.lean#L75) · [Axiomas](../axiomas.txt#L1198) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Separation.guesser_run (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) (r : Audit.Machine.Path) :
  Audit.Machine.run Audit.Separation.guesser O r (Audit.Machine.start x) (5 * List.length x + 3) =
    { pc := 7, x := Audit.Separation.guesses x r, y := [],
      out := Option.some (O (Audit.Separation.guesses x r)) }
```

**Citas directas** [`Machine.run_add`](General.md#auditmachinerun_add) · [`Separation.guess_phase`](Separation.md#auditseparationguess_phase) · [`Separation.guesses_length`](Separation.md#auditseparationguesses_length) · [`Separation.restore_phase`](Separation.md#auditseparationrestore_phase)

### `Audit.Separation.guesser_clock`

[Prueba](../../Audit/Separation/Guess.lean#L84) · [Axiomas](../axiomas.txt#L1199) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Separation.guesser_clock (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  (r : Audit.Machine.Path) :
  (Audit.Machine.run Audit.Separation.guesser O r (Audit.Machine.start x)
        ({ coeff := 5, degree := 1 }.eval (List.length x))).out =
    Option.some (O (Audit.Separation.guesses x r))
```

**Citas directas** [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Separation.guesser_run`](Separation.md#auditseparationguesser_run)

### `Audit.Separation.witness_in_NP`

[Prueba](../../Audit/Separation/Guess.lean#L91) · [Axiomas](../axiomas.txt#L1200) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 10

```lean
Audit.Separation.witness_in_NP (O : Audit.Machine.Oracle) :
  Audit.Machine.NPWith O (Audit.Separation.ExistsLength O)
```

**Citas directas** [`Separation.guesser_clock`](Separation.md#auditseparationguesser_clock) · [`Separation.guesses_length`](Separation.md#auditseparationguesses_length) · [`Separation.guesses_surj`](Separation.md#auditseparationguesses_surj)
