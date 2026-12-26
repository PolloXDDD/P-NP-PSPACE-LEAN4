# Firmas de Transfer

[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · [Reproducción](../Verificacion.md)

El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.

## [Audit/Transfer/Accessible.lean](../../Audit/Transfer/Accessible.lean)

### `Audit.Transfer.accessible_iff`

[Prueba](../../Audit/Transfer/Accessible.lean#L15) · [Axiomas](../axiomas.txt#L1210) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 257

```lean
Audit.Transfer.accessible_iff (T U : Audit.Machine.Oracle) :
  Audit.Transfer.Accessible T U ↔ Audit.Transfer.SameClasses T U
```

**Citas directas** [`Transfer.sameClasses_iff`](Transfer.md#audittransfersameclasses_iff) · [`Universal.simulator_iff`](Universal.md#audituniversalsimulator_iff)

### `Audit.Transfer.accessible_zero`

[Prueba](../../Audit/Transfer/Accessible.lean#L19) · [Axiomas](../axiomas.txt#L1211) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 270

```lean
Audit.Transfer.accessible_zero (O : Audit.Machine.Oracle) :
  Audit.Transfer.Accessible Audit.Machine.empty O ↔ Audit.Machine.P (Audit.Machine.language O)
```

**Citas directas** [`Transfer.SameClasses.symm`](Transfer.md#audittransfersameclassessymm) · [`Transfer.accessible_iff`](Transfer.md#audittransferaccessible_iff) · [`Transfer.same_zero_iff`](Transfer.md#audittransfersame_zero_iff)

### `Audit.Transfer.accessible_A`

[Prueba](../../Audit/Transfer/Accessible.lean#L24) · [Axiomas](../axiomas.txt#L1212) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 473

```lean
Audit.Transfer.accessible_A :
  Audit.Transfer.Accessible Audit.Machine.empty Audit.QBF.A ↔ Audit.Article.ordinaryConclusion
```

**Citas directas** [`QBF.oracle_language`](General.md#auditqbforacle_language) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Transfer.accessible_zero`](Transfer.md#audittransferaccessible_zero)

### `Audit.Transfer.accessible_B`

[Prueba](../../Audit/Transfer/Accessible.lean#L27) · [Axiomas](../axiomas.txt#L1213) · Parámetros externos 1 · De prueba 1 · Teoremas en el cierre 315

```lean
Audit.Transfer.accessible_B :
  Audit.Transfer.Accessible Audit.Machine.empty Audit.Separation.B → Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Reduction.if_B_is_easy`](Reduction.md#auditreductionif_b_is_easy) · [`Reduction.unary_bridge_implies`](Reduction.md#auditreductionunary_bridge_implies) · [`Transfer.accessible_zero`](Transfer.md#audittransferaccessible_zero)

### `Audit.Transfer.accessible_finite`

[Prueba](../../Audit/Transfer/Accessible.lean#L30) · [Axiomas](../axiomas.txt#L1214) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 265

```lean
Audit.Transfer.accessible_finite {T U : Audit.Machine.Oracle} (h : Audit.Transfer.FiniteChange T U) :
  Audit.Transfer.Accessible T U
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses) · [`Transfer.accessible_iff`](Transfer.md#audittransferaccessible_iff)

### `Audit.Transfer.accessible_comparison`

[Prueba](../../Audit/Transfer/Accessible.lean#L33) · [Axiomas](../axiomas.txt#L1215) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 259

```lean
Audit.Transfer.accessible_comparison {T U : Audit.Machine.Oracle} (h : Audit.Transfer.Accessible T U)
  (c : Audit.Argument.Comparison) : Audit.Article.comparisonAt T c ↔ Audit.Article.comparisonAt U c
```

**Citas directas** [`Transfer.SameClasses.comparison`](Transfer.md#audittransfersameclassescomparison) · [`Transfer.accessible_iff`](Transfer.md#audittransferaccessible_iff)

### `Audit.Transfer.not_accessible_pair`

[Prueba](../../Audit/Transfer/Accessible.lean#L37) · [Axiomas](../axiomas.txt#L1216) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 502

```lean
Audit.Transfer.not_accessible_pair : ¬Audit.Transfer.Accessible Audit.QBF.A Audit.Separation.B
```

**Citas directas** [`Results.A_collapse`](General.md#auditresultsa_collapse) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Transfer.accessible_comparison`](Transfer.md#audittransferaccessible_comparison)

### `Audit.Transfer.similarity_frame`

[Prueba](../../Audit/Transfer/Accessible.lean#L42) · [Axiomas](../axiomas.txt#L1217) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 261

```lean
Audit.Transfer.similarity_frame : Audit.Modal.EquivalenceFrame Audit.Transfer.similarity
```

**Citas directas** [`Transfer.SameClasses.refl`](Transfer.md#audittransfersameclassesrefl) · [`Transfer.SameClasses.symm`](Transfer.md#audittransfersameclassessymm) · [`Transfer.SameClasses.trans`](Transfer.md#audittransfersameclassestrans) · [`Transfer.accessible_iff`](Transfer.md#audittransferaccessible_iff)

### `Audit.Transfer.similarity_not_universal`

[Prueba](../../Audit/Transfer/Accessible.lean#L49) · [Axiomas](../axiomas.txt#L1218) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 503

```lean
Audit.Transfer.similarity_not_universal : ¬Audit.Modal.Universal Audit.Transfer.similarity
```

**Citas directas** [`Transfer.not_accessible_pair`](Transfer.md#audittransfernot_accessible_pair)

### `Audit.Transfer.certified_iff`

[Prueba](../../Audit/Transfer/Accessible.lean#L58) · [Axiomas](../axiomas.txt#L1219) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 32

```lean
Audit.Transfer.certified_iff (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  Audit.Transfer.certified T c ↔ Audit.Article.comparisonAt T c
```

**Citas directas** [`Transfer.comparison_inclusion`](Transfer.md#audittransfercomparison_inclusion) · [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.solves_near`](Transfer.md#audittransfersolves_near)

### `Audit.Transfer.checked_facts`

[Prueba](../../Audit/Transfer/Accessible.lean#L72) · [Axiomas](../axiomas.txt#L1220) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 473

```lean
Audit.Transfer.checked_facts (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  (Audit.Modal.Holds Audit.Transfer.checked T (Audit.Modal.Formula.atom c) ↔
      Audit.Article.comparisonAt T c) ∧
    Audit.Modal.Holds Audit.Transfer.checked T (Audit.Modal.Formula.atom c).neg
```

**Citas directas** [`Transfer.certified_iff`](Transfer.md#audittransfercertified_iff) · [`Transfer.near_both`](Transfer.md#audittransfernear_both)

### `Audit.Transfer.checked_premises`

[Prueba](../../Audit/Transfer/Accessible.lean#L76) · [Axiomas](../axiomas.txt#L1221) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 476

```lean
Audit.Transfer.checked_premises (T : Audit.Machine.Oracle) :
  Audit.Modal.Models Audit.Transfer.checked T Audit.Argument.premises
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Results.positive_A`](General.md#auditresultspositive_a) · [`Transfer.certified_iff`](Transfer.md#audittransfercertified_iff) · [`Transfer.near_both`](Transfer.md#audittransfernear_both)

### `Audit.Transfer.checked_nonexplosion`

[Prueba](../../Audit/Transfer/Accessible.lean#L81) · [Axiomas](../axiomas.txt#L1222) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 477

```lean
Audit.Transfer.checked_nonexplosion :
  Audit.Modal.Paraconsistent (Audit.Modal.ValidIn Audit.Transfer.checked)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a) · [`Transfer.certified_iff`](Transfer.md#audittransfercertified_iff) · [`Transfer.checked_facts`](Transfer.md#audittransferchecked_facts)

### `Audit.Transfer.checked_possibility`

[Prueba](../../Audit/Transfer/Accessible.lean#L90) · [Axiomas](../axiomas.txt#L1223) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 284

```lean
Audit.Transfer.checked_possibility (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  Audit.Modal.Holds Audit.Transfer.checked T (Audit.Modal.Formula.atom c).dia ↔
    Audit.Article.comparisonAt T c
```

**Citas directas** [`Transfer.accessible_comparison`](Transfer.md#audittransferaccessible_comparison) · [`Transfer.certified_iff`](Transfer.md#audittransfercertified_iff) · [`Transfer.similarity_frame`](Transfer.md#audittransfersimilarity_frame)

### `Audit.Transfer.checked_zero`

[Prueba](../../Audit/Transfer/Accessible.lean#L98) · [Axiomas](../axiomas.txt#L1224) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 285

```lean
Audit.Transfer.checked_zero :
  (Audit.Modal.Holds Audit.Transfer.checked Audit.Machine.empty
        (Audit.Modal.Formula.atom Audit.Argument.Comparison.np).dia ↔
      Audit.Machine.P = Audit.Machine.NP) ∧
    (Audit.Modal.Holds Audit.Transfer.checked Audit.Machine.empty
          (Audit.Modal.Formula.atom Audit.Argument.Comparison.space).dia ↔
        Audit.Machine.P = Audit.Machine.PSPACE) ∧
      (Audit.Modal.Holds Audit.Transfer.checked Audit.Machine.empty Audit.Argument.goal ↔
        Audit.Article.ordinaryConclusion)
```

**Citas directas** [`Transfer.certified_iff`](Transfer.md#audittransfercertified_iff) · [`Transfer.checked_possibility`](Transfer.md#audittransferchecked_possibility)

### `Audit.Transfer.checked_objection_not_separation`

[Prueba](../../Audit/Transfer/Accessible.lean#L105) · [Axiomas](../axiomas.txt#L1225) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 474

```lean
Audit.Transfer.checked_objection_not_separation :
  Audit.Modal.Holds Audit.Transfer.checked Audit.QBF.A
      (Audit.Modal.Formula.atom Audit.Argument.Comparison.np).neg ∧
    ¬Audit.Machine.PWith Audit.QBF.A ≠ Audit.Machine.NPWith Audit.QBF.A
```

**Citas directas** [`Results.A_collapse`](General.md#auditresultsa_collapse) · [`Transfer.checked_facts`](Transfer.md#audittransferchecked_facts)

## [Audit/Transfer/Certificate.lean](../../Audit/Transfer/Certificate.lean)

### `Audit.Transfer.extend_word`

[Prueba](../../Audit/Transfer/Certificate.lean#L16) · [Axiomas](../axiomas.txt#L1226) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.extend_word {w : Audit.Machine.Word} {n : Nat} (h : List.length w ≤ n) :
  ∃ z, List.length z = n ∧ List.take (List.length w) z = w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.certificate_length`

[Prueba](../../Audit/Transfer/Certificate.lean#L22) · [Axiomas](../axiomas.txt#L1227) · Parámetros externos 7 · De prueba 3 · Teoremas en el cierre 145

```lean
Audit.Transfer.certificate_length {O : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {b : Audit.Machine.Word → Nat} {v : Audit.Machine.Word × Audit.Machine.Word → Bool}
  (hb : Audit.Compiler.Can Audit.Compiler.Resource.time O b)
  (hv : Audit.Compiler.Can Audit.Compiler.Resource.time O v) (he : Audit.Transfer.Certificates L b v) :
  Audit.Machine.NPWith O L
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.Can.take`](Compiler.md#auditcompilercantake) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`Cook.certificate_NP`](Cook.md#auditcookcertificate_np) · [`QBF.strip_pack`](QBF.md#auditqbfstrip_pack) · [`Transfer.can_unpad`](Transfer.md#audittransfercan_unpad) · [`Transfer.extend_word`](Transfer.md#audittransferextend_word) · [`Transfer.preimage_NP`](Transfer.md#audittransferpreimage_np)

### `Audit.Transfer.can_testPath`

[Prueba](../../Audit/Transfer/Certificate.lean#L51) · [Axiomas](../axiomas.txt#L1228) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 125

```lean
Audit.Transfer.can_testPath (M : Audit.Machine.Program) (p : Audit.Machine.Poly)
  (O : Audit.Machine.Oracle) :
  Audit.Compiler.Can Audit.Compiler.Resource.time O (Audit.Transfer.testPath M p O)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Compiler.can_simulatePath_using`](Compiler.md#auditcompilercan_simulatepath_using)

### `Audit.Transfer.testPath_spec`

[Prueba](../../Audit/Transfer/Certificate.lean#L55) · [Axiomas](../axiomas.txt#L1229) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Transfer.testPath_spec {O : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {M : Audit.Machine.Program} {p : Audit.Machine.Poly} (h : Audit.Machine.NTime O L M p) :
  Audit.Transfer.Certificates L (fun x => p.eval (List.length x)) (Audit.Transfer.testPath M p O)
```

**Citas directas** [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Compiler.finite_paths`](Compiler.md#auditcompilerfinite_paths)

### `Audit.Transfer.NP_certificates`

[Prueba](../../Audit/Transfer/Certificate.lean#L61) · [Axiomas](../axiomas.txt#L1230) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 178

```lean
Audit.Transfer.NP_certificates {O : Audit.Machine.Oracle} {L : Audit.Machine.Language} :
  Audit.Machine.NPWith O L ↔
    ∃ p v,
      Audit.Compiler.Can Audit.Compiler.Resource.time O v ∧
        Audit.Transfer.Certificates L (fun x => p.eval (List.length x)) v
```

**Citas directas** [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Transfer.can_testPath`](Transfer.md#audittransfercan_testpath) · [`Transfer.certificate_length`](Transfer.md#audittransfercertificate_length) · [`Transfer.testPath_spec`](Transfer.md#audittransfertestpath_spec)

## [Audit/Transfer/Certified.lean](../../Audit/Transfer/Certified.lean)

### `Audit.Transfer.Transcript.can_bit`

[Prueba](../../Audit/Transfer/Certified.lean#L13) · [Axiomas](../axiomas.txt#L1231) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 65

```lean
Audit.Transfer.Transcript.can_bit {R : Audit.Machine.Oracle} :
  Audit.Compiler.Can Audit.Compiler.Resource.time R Audit.Transfer.Transcript.bit
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Transfer.Transcript.can_coin`

[Prueba](../../Audit/Transfer/Certified.lean#L14) · [Axiomas](../axiomas.txt#L1232) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 63

```lean
Audit.Transfer.Transcript.can_coin {R : Audit.Machine.Oracle} :
  Audit.Compiler.Can Audit.Compiler.Resource.time R Audit.Transfer.Transcript.coin
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Transfer.Transcript.can_payload`

[Prueba](../../Audit/Transfer/Certified.lean#L15) · [Axiomas](../axiomas.txt#L1233) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 62

```lean
Audit.Transfer.Transcript.can_payload {R : Audit.Machine.Oracle} :
  Audit.Compiler.Can Audit.Compiler.Resource.time R Audit.Transfer.Transcript.payload
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd)

### `Audit.Transfer.Transcript.can_need`

[Prueba](../../Audit/Transfer/Certified.lean#L17) · [Axiomas](../axiomas.txt#L1234) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 104

```lean
Audit.Transfer.Transcript.can_need {R : Audit.Machine.Oracle} (p : Audit.Transfer.Transcript.Clocks) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.Transcript.need p)
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Transfer.Transcript.can_bit`](Transfer.md#audittransfertranscriptcan_bit)

### `Audit.Transfer.Transcript.can_valid`

[Prueba](../../Audit/Transfer/Certified.lean#L24) · [Axiomas](../axiomas.txt#L1235) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 115

```lean
Audit.Transfer.Transcript.can_valid {R : Audit.Machine.Oracle} {v : Audit.Transfer.Transcript.Tests}
  (p : Audit.Transfer.Transcript.Clocks)
  (hv : ∀ (b : Bool), Audit.Compiler.Can Audit.Compiler.Resource.time R (v b)) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.Transcript.valid p v)
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.eqNat`](Compiler.md#auditcompilercaneqnat) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.Can.take`](Compiler.md#auditcompilercantake) · [`Compiler.Can.x`](Compiler.md#auditcompilercanx) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Transfer.Transcript.can_bit`](Transfer.md#audittransfertranscriptcan_bit) · [`Transfer.Transcript.can_need`](Transfer.md#audittransfertranscriptcan_need) · [`Transfer.Transcript.can_payload`](Transfer.md#audittransfertranscriptcan_payload)

### `Audit.Transfer.Transcript.can_tick`

[Prueba](../../Audit/Transfer/Certified.lean#L33) · [Axiomas](../axiomas.txt#L1236) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 126

```lean
Audit.Transfer.Transcript.can_tick {R : Audit.Machine.Oracle} {v : Audit.Transfer.Transcript.Tests}
  (M : Audit.Machine.Program) (p : Audit.Transfer.Transcript.Clocks)
  (hv : ∀ (b : Bool), Audit.Compiler.Can Audit.Compiler.Resource.time R (v b)) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.Transcript.tick M p v)
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.drop`](Compiler.md#auditcompilercandrop) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_step`](Compiler.md#auditcompilercan_step) · [`Transfer.Transcript.can_bit`](Transfer.md#audittransfertranscriptcan_bit) · [`Transfer.Transcript.can_coin`](Transfer.md#audittransfertranscriptcan_coin) · [`Transfer.Transcript.can_need`](Transfer.md#audittransfertranscriptcan_need) · [`Transfer.Transcript.can_payload`](Transfer.md#audittransfertranscriptcan_payload) · [`Transfer.Transcript.can_valid`](Transfer.md#audittransfertranscriptcan_valid)

### `Audit.Transfer.Transcript.replay_size`

[Prueba](../../Audit/Transfer/Certified.lean#L46) · [Axiomas](../axiomas.txt#L1237) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Transfer.Transcript.replay_size (M : Audit.Machine.Program) (p : Audit.Transfer.Transcript.Clocks)
  (v : Audit.Transfer.Transcript.Tests) (z : Audit.Machine.Word × Audit.Machine.Word) (t : Nat) :
  have s := Audit.Transfer.Transcript.replay M p v z t;
  s.fst.pc ≤ Audit.Compiler.cap M ∧
    Audit.Machine.space s.fst ≤ List.length z.fst + t ∧ List.length s.snd.fst ≤ List.length z.snd
```

**Citas directas** [`Compiler.step_pc`](Compiler.md#auditcompilerstep_pc) · [`Machine.space_step`](General.md#auditmachinespace_step)

### `Audit.Transfer.Transcript.can_replay`

[Prueba](../../Audit/Transfer/Certified.lean#L65) · [Axiomas](../axiomas.txt#L1238) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 135

```lean
Audit.Transfer.Transcript.can_replay {R : Audit.Machine.Oracle} {v : Audit.Transfer.Transcript.Tests}
  (M : Audit.Machine.Program) (p : Audit.Transfer.Transcript.Clocks)
  (hv : ∀ (b : Bool), Audit.Compiler.Can Audit.Compiler.Resource.time R (v b)) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R fun z =>
    Audit.Transfer.Transcript.replay M p v z.fst z.snd
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_recurse`](Compiler.md#auditcompilercan_recurse) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Compiler.can_start`](Compiler.md#auditcompilercan_start) · [`Compiler.width_bool`](Compiler.md#auditcompilerwidth_bool) · [`Compiler.width_config`](Compiler.md#auditcompilerwidth_config) · [`Compiler.width_pair`](Compiler.md#auditcompilerwidth_pair) · [`Compiler.width_word`](Compiler.md#auditcompilerwidth_word) · [`Transfer.Transcript.can_tick`](Transfer.md#audittransfertranscriptcan_tick) · [`Transfer.Transcript.replay_size`](Transfer.md#audittransfertranscriptreplay_size)

### `Audit.Transfer.Transcript.can_cost`

[Prueba](../../Audit/Transfer/Certified.lean#L89) · [Axiomas](../axiomas.txt#L1239) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 99

```lean
Audit.Transfer.Transcript.can_cost {R : Audit.Machine.Oracle} (p : Audit.Transfer.Transcript.Clocks)
  (q : Audit.Machine.Poly) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.Transcript.cost p q)
```

**Citas directas** [`Compiler.Can.add`](Compiler.md#auditcompilercanadd) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.mul`](Compiler.md#auditcompilercanmul) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length)

### `Audit.Transfer.Transcript.can_check`

[Prueba](../../Audit/Transfer/Certified.lean#L94) · [Axiomas](../axiomas.txt#L1240) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 137

```lean
Audit.Transfer.Transcript.can_check {R : Audit.Machine.Oracle} {v : Audit.Transfer.Transcript.Tests}
  (M : Audit.Machine.Program) (p : Audit.Transfer.Transcript.Clocks) (q : Audit.Machine.Poly)
  (hv : ∀ (b : Bool), Audit.Compiler.Can Audit.Compiler.Resource.time R (v b)) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.Transcript.check M p v q)
```

**Citas directas** [`Compiler.Can.and`](Compiler.md#auditcompilercanand) · [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.Can.snd`](Compiler.md#auditcompilercansnd) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Transfer.Transcript.can_replay`](Transfer.md#audittransfertranscriptcan_replay)

### `Audit.Transfer.Transcript.check_spec`

[Prueba](../../Audit/Transfer/Certified.lean#L99) · [Axiomas](../axiomas.txt#L1241) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 11

```lean
Audit.Transfer.Transcript.check_spec {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {p : Audit.Transfer.Transcript.Clocks} {v : Audit.Transfer.Transcript.Tests} {q : Audit.Machine.Poly}
  {L : Audit.Machine.Language} (h : Audit.Transfer.Transcript.Correct O p v)
  (hm : Audit.Machine.NTime O L M q) :
  Audit.Transfer.Certificates L (Audit.Transfer.Transcript.cost p q)
    (Audit.Transfer.Transcript.check M p v q)
```

**Citas directas** [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Transfer.Transcript.complete`](Transfer.md#audittransfertranscriptcomplete) · [`Transfer.Transcript.sound`](Transfer.md#audittransfertranscriptsound)

### `Audit.Transfer.Transcript.substitute`

[Prueba](../../Audit/Transfer/Certified.lean#L120) · [Axiomas](../axiomas.txt#L1242) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 188

```lean
Audit.Transfer.Transcript.substitute {O R : Audit.Machine.Oracle} {p : Audit.Transfer.Transcript.Clocks}
  {v : Audit.Transfer.Transcript.Tests} (h : Audit.Transfer.Transcript.Correct O p v)
  (hv : ∀ (b : Bool), Audit.Compiler.Can Audit.Compiler.Resource.time R (v b)) :
  Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.NPWith R)
```

**Citas directas** [`Transfer.Transcript.can_check`](Transfer.md#audittransfertranscriptcan_check) · [`Transfer.Transcript.can_cost`](Transfer.md#audittransfertranscriptcan_cost) · [`Transfer.Transcript.check_spec`](Transfer.md#audittransfertranscriptcheck_spec) · [`Transfer.certificate_length`](Transfer.md#audittransfercertificate_length)

### `Audit.Transfer.negative_iff`

[Prueba](../../Audit/Transfer/Certified.lean#L132) · [Axiomas](../axiomas.txt#L1243) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.negative_iff (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  Audit.Transfer.negative O x ↔ ¬Audit.Machine.language O x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.NP_inclusion_iff`

[Prueba](../../Audit/Transfer/Certified.lean#L136) · [Axiomas](../axiomas.txt#L1244) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 208

```lean
Audit.Transfer.NP_inclusion_iff (O R : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.NPWith R) ↔
    Audit.Machine.NPWith R (Audit.Machine.language O) ∧ Audit.Machine.NPWith R (Audit.Transfer.negative O)
```

**Citas directas** [`Compiler.Can.not`](Compiler.md#auditcompilercannot) · [`Compiler.Can.time_decides`](Compiler.md#auditcompilercantime_decides) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Transfer.NP_certificates`](Transfer.md#audittransfernp_certificates) · [`Transfer.Transcript.substitute`](Transfer.md#audittransfertranscriptsubstitute)

### `Audit.Transfer.NP_zero_iff`

[Prueba](../../Audit/Transfer/Certified.lean#L151) · [Axiomas](../axiomas.txt#L1245) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 213

```lean
Audit.Transfer.NP_zero_iff (O : Audit.Machine.Oracle) :
  Audit.Machine.NPWith O = Audit.Machine.NP ↔
    Audit.Machine.NP (Audit.Machine.language O) ∧ Audit.Machine.NP (Audit.Transfer.negative O)
```

**Citas directas** [`Machine.NP_lift`](General.md#auditmachinenp_lift) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Transfer.NP_inclusion_iff`](Transfer.md#audittransfernp_inclusion_iff)

## [Audit/Transfer/Compact.lean](../../Audit/Transfer/Compact.lean)

### `Audit.Transfer.Often.mono`

[Prueba](../../Audit/Transfer/Compact.lean#L11) · [Axiomas](../axiomas.txt#L1246) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.Often.mono {F G : Nat → Prop} (h : Audit.Transfer.Often F) (g : ∀ (i : Nat), F i → G i) :
  Audit.Transfer.Often G
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Often.disj`

[Prueba](../../Audit/Transfer/Compact.lean#L16) · [Axiomas](../axiomas.txt#L1247) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.Often.disj {F G : Nat → Prop} (h : Audit.Transfer.Often fun i => F i ∨ G i) :
  Audit.Transfer.Often F ∨ Audit.Transfer.Often G
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Often.finite`

[Prueba](../../Audit/Transfer/Compact.lean#L26) · [Axiomas](../axiomas.txt#L1248) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Transfer.Often.finite {α : Type} {xs : List α} {F : Nat → α → Prop}
  (h : Audit.Transfer.Often fun i => ∃ a, a ∈ xs ∧ F i a) :
  ∃ a, a ∈ xs ∧ Audit.Transfer.Often fun i => F i a
```

**Citas directas** [`Transfer.Often.disj`](Transfer.md#audittransferoftendisj) · [`Transfer.Often.mono`](Transfer.md#audittransferoftenmono)

### `Audit.Transfer.fragment_limit`

[Prueba](../../Audit/Transfer/Compact.lean#L53) · [Axiomas](../axiomas.txt#L1249) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 17

```lean
Audit.Transfer.fragment_limit {m : Audit.Transfer.Mode} {T : Audit.Machine.Oracle}
  {s : Nat → Audit.Machine.Oracle} {L : Audit.Machine.Language} {a : Audit.Separation.Plan}
  (hs : Audit.Transfer.Approaches s T)
  (h : Audit.Transfer.Often fun i => Audit.Transfer.ChecksBelow m (s i) L a i) :
  Audit.Transfer.Solves m T L a
```

**Citas directas** [`Transfer.inputwise_limit`](Transfer.md#audittransferinputwise_limit)

### `Audit.Transfer.finite_limit`

[Prueba](../../Audit/Transfer/Compact.lean#L60) · [Axiomas](../axiomas.txt#L1250) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 21

```lean
Audit.Transfer.finite_limit {m : Audit.Transfer.Mode} {T : Audit.Machine.Oracle}
  {s : Nat → Audit.Machine.Oracle} {L : Audit.Machine.Language} (hs : Audit.Transfer.Approaches s T)
  {xs : List Audit.Separation.Plan}
  (h : Audit.Transfer.Often fun i => ∃ a, a ∈ xs ∧ Audit.Transfer.ChecksBelow m (s i) L a i) :
  ∃ a, a ∈ xs ∧ Audit.Transfer.Solves m T L a
```

**Citas directas** [`Transfer.Often.finite`](Transfer.md#audittransferoftenfinite) · [`Transfer.fragment_limit`](Transfer.md#audittransferfragment_limit)

### `Audit.Transfer.finite_zero_limit`

[Prueba](../../Audit/Transfer/Compact.lean#L66) · [Axiomas](../axiomas.txt#L1251) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 28

```lean
Audit.Transfer.finite_zero_limit {m : Audit.Transfer.Mode} {s : Nat → Audit.Machine.Oracle}
  {L : Audit.Machine.Language} (hs : Audit.Transfer.Approaches s Audit.Machine.empty)
  {xs : List Audit.Separation.Plan}
  (h : Audit.Transfer.Often fun i => ∃ a, a ∈ xs ∧ Audit.Transfer.ChecksBelow m (s i) L a i) :
  ∃ a,
    a ∈ xs ∧
      Audit.Machine.noOracle (Audit.Transfer.erase a).program ∧
        Audit.Transfer.Solves m Audit.Machine.empty L (Audit.Transfer.erase a)
```

**Citas directas** [`Transfer.erase_correct`](Transfer.md#audittransfererase_correct) · [`Transfer.erase_pure`](Transfer.md#audittransfererase_pure) · [`Transfer.finite_limit`](Transfer.md#audittransferfinite_limit)

### `Audit.Transfer.finite_candidates_iff`

[Prueba](../../Audit/Transfer/Compact.lean#L72) · [Axiomas](../axiomas.txt#L1252) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 30

```lean
Audit.Transfer.finite_candidates_iff {m : Audit.Transfer.Mode} {s : Nat → Audit.Machine.Oracle}
  {L : Audit.Machine.Language} (hs : Audit.Transfer.Approaches s Audit.Machine.empty) :
  Audit.Transfer.FiniteCandidates m s L ↔ Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.finite_limit`](Transfer.md#audittransferfinite_limit) · [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness)

### `Audit.Transfer.bounded_codes_iff`

[Prueba](../../Audit/Transfer/Compact.lean#L87) · [Axiomas](../axiomas.txt#L1253) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 37

```lean
Audit.Transfer.bounded_codes_iff {m : Audit.Transfer.Mode} {s : Nat → Audit.Machine.Oracle}
  {L : Audit.Machine.Language} (hs : Audit.Transfer.Approaches s Audit.Machine.empty) :
  Audit.Transfer.BoundedCodes m s L ↔ Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Separation.enumerate_index`](Separation.md#auditseparationenumerate_index) · [`Transfer.Often.mono`](Transfer.md#audittransferoftenmono) · [`Transfer.finite_candidates_iff`](Transfer.md#audittransferfinite_candidates_iff) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness)

### `Audit.Transfer.eventually_fails`

[Prueba](../../Audit/Transfer/Compact.lean#L101) · [Axiomas](../axiomas.txt#L1254) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 31

```lean
Audit.Transfer.eventually_fails {m : Audit.Transfer.Mode} {s : Nat → Audit.Machine.Oracle}
  {L : Audit.Machine.Language} (hs : Audit.Transfer.Approaches s Audit.Machine.empty)
  (h : ¬Audit.Transfer.classes m Audit.Machine.empty L) (xs : List Audit.Separation.Plan) :
  ∃ n,
    ∀ (i : Nat), i ≥ n → ∀ (a : Audit.Separation.Plan), a ∈ xs → ¬Audit.Transfer.ChecksBelow m (s i) L a i
```

**Citas directas** [`Transfer.finite_candidates_iff`](Transfer.md#audittransferfinite_candidates_iff)

## [Audit/Transfer/Criteria.lean](../../Audit/Transfer/Criteria.lean)

### `Audit.Transfer.time_inclusion_iff`

[Prueba](../../Audit/Transfer/Criteria.lean#L12) · [Axiomas](../axiomas.txt#L1255) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 133

```lean
Audit.Transfer.time_inclusion_iff (O R : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Machine.PWith R) ↔
    Audit.Machine.PWith R (Audit.Machine.language O)
```

**Citas directas** [`Compiler.substitute_time`](Compiler.md#auditcompilersubstitute_time) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p)

### `Audit.Transfer.space_inclusion_iff`

[Prueba](../../Audit/Transfer/Criteria.lean#L16) · [Axiomas](../axiomas.txt#L1256) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 130

```lean
Audit.Transfer.space_inclusion_iff (O R : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PSPACEWith O) (Audit.Machine.PSPACEWith R) ↔
    Audit.Machine.PSPACEWith R (Audit.Machine.language O)
```

**Citas directas** [`Compiler.substitute_space`](Compiler.md#auditcompilersubstitute_space) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p)

### `Audit.Transfer.time_zero_iff`

[Prueba](../../Audit/Transfer/Criteria.lean#L20) · [Axiomas](../axiomas.txt#L1257) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 140

```lean
Audit.Transfer.time_zero_iff (O : Audit.Machine.Oracle) :
  Audit.Machine.PWith O = Audit.Machine.P ↔ Audit.Machine.P (Audit.Machine.language O)
```

**Citas directas** [`Compiler.oracle_time_eq`](Compiler.md#auditcompileroracle_time_eq) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p)

### `Audit.Transfer.space_zero_iff`

[Prueba](../../Audit/Transfer/Criteria.lean#L23) · [Axiomas](../axiomas.txt#L1258) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 137

```lean
Audit.Transfer.space_zero_iff (O : Audit.Machine.Oracle) :
  Audit.Machine.PSPACEWith O = Audit.Machine.PSPACE ↔ Audit.Machine.PSPACE (Audit.Machine.language O)
```

**Citas directas** [`Compiler.oracle_space_eq`](Compiler.md#auditcompileroracle_space_eq) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p)

### `Audit.Transfer.per_class`

[Prueba](../../Audit/Transfer/Criteria.lean#L26) · [Axiomas](../axiomas.txt#L1259) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 236

```lean
Audit.Transfer.per_class (O : Audit.Machine.Oracle) :
  (Audit.Machine.PWith O = Audit.Machine.P ↔ Audit.Machine.P (Audit.Machine.language O)) ∧
    (Audit.Machine.NPWith O = Audit.Machine.NP ↔
        Audit.Machine.NP (Audit.Machine.language O) ∧ Audit.Machine.NP (Audit.Transfer.negative O)) ∧
      (Audit.Machine.PSPACEWith O = Audit.Machine.PSPACE ↔ Audit.Machine.PSPACE (Audit.Machine.language O))
```

**Citas directas** [`Transfer.NP_zero_iff`](Transfer.md#audittransfernp_zero_iff) · [`Transfer.space_zero_iff`](Transfer.md#audittransferspace_zero_iff) · [`Transfer.time_zero_iff`](Transfer.md#audittransfertime_zero_iff)

### `Audit.Transfer.transfer_from_collapse`

[Prueba](../../Audit/Transfer/Criteria.lean#L32) · [Axiomas](../axiomas.txt#L1260) · Parámetros externos 3 · De prueba 2 · Teoremas en el cierre 193

```lean
Audit.Transfer.transfer_from_collapse {O : Audit.Machine.Oracle}
  (he : Audit.Machine.PWith O = Audit.Machine.NPWith O) (h : Audit.Machine.P (Audit.Machine.language O)) :
  Audit.Machine.P = Audit.Machine.NP
```

**Citas directas** [`Compiler.oracle_time_eq`](Compiler.md#auditcompileroracle_time_eq) · [`Transfer.oracle_NP_eq`](Transfer.md#audittransferoracle_np_eq)

### `Audit.Transfer.transfer_from_separation`

[Prueba](../../Audit/Transfer/Criteria.lean#L36) · [Axiomas](../axiomas.txt#L1261) · Parámetros externos 3 · De prueba 2 · Teoremas en el cierre 215

```lean
Audit.Transfer.transfer_from_separation {O : Audit.Machine.Oracle}
  (hn : Audit.Machine.PWith O ≠ Audit.Machine.NPWith O)
  (h : Audit.Machine.NP (Audit.Machine.language O) ∧ Audit.Machine.NP (Audit.Transfer.negative O)) :
  Audit.Machine.P ≠ Audit.Machine.NP
```

**Citas directas** [`Machine.P_lift`](General.md#auditmachinep_lift) · [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Transfer.NP_zero_iff`](Transfer.md#audittransfernp_zero_iff)

### `Audit.Transfer.A_per_class`

[Prueba](../../Audit/Transfer/Criteria.lean#L46) · [Axiomas](../axiomas.txt#L1262) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 362

```lean
Audit.Transfer.A_per_class :
  (Audit.Machine.PWith Audit.QBF.A = Audit.Machine.P ↔ Audit.Machine.P = Audit.Machine.PSPACE) ∧
    (Audit.Machine.NPWith Audit.QBF.A = Audit.Machine.NP ↔ Audit.Machine.NP = Audit.Machine.PSPACE) ∧
      Audit.Machine.PSPACEWith Audit.QBF.A = Audit.Machine.PSPACE
```

**Citas directas** [`Results.A_chain`](General.md#auditresultsa_chain)

### `Audit.Transfer.B_per_class`

[Prueba](../../Audit/Transfer/Criteria.lean#L54) · [Axiomas](../axiomas.txt#L1263) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 313

```lean
Audit.Transfer.B_per_class :
  (Audit.Machine.PWith Audit.Separation.B = Audit.Machine.P → Audit.Machine.P ≠ Audit.Machine.NP) ∧
    (Audit.Machine.NPWith Audit.Separation.B = Audit.Machine.NP → Audit.Machine.P ≠ Audit.Machine.NP) ∧
      (Audit.Machine.PSPACEWith Audit.Separation.B = Audit.Machine.PSPACE →
        ¬Audit.Machine.P (Audit.Reduction.U Audit.Separation.B) ∧
          Audit.Machine.PSPACE (Audit.Reduction.U Audit.Separation.B))
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Reduction.if_B_is_easy`](Reduction.md#auditreductionif_b_is_easy) · [`Reduction.unary_bridge_implies`](Reduction.md#auditreductionunary_bridge_implies) · [`Reduction.unary_in_NP`](Reduction.md#auditreductionunary_in_np) · [`Reduction.unary_outside_P`](Reduction.md#auditreductionunary_outside_p) · [`Separation.B_separates`](Separation.md#auditseparationb_separates) · [`Transfer.NP_zero_iff`](Transfer.md#audittransfernp_zero_iff) · [`Transfer.time_zero_iff`](Transfer.md#audittransfertime_zero_iff) · [`Transfer.transfer_from_separation`](Transfer.md#audittransfertransfer_from_separation)

### `Audit.Transfer.exp_obstruction`

[Prueba](../../Audit/Transfer/Criteria.lean#L66) · [Axiomas](../axiomas.txt#L1264) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 285

```lean
Audit.Transfer.exp_obstruction {E : Audit.Machine.Oracle}
  (h : Audit.Machine.CompleteFor Audit.Exponential.EXP (Audit.Machine.language E)) :
  Audit.Machine.PWith E = Audit.Machine.NPWith E ∧
    Audit.Machine.PWith E = Audit.Exponential.EXP ∧
      Audit.Machine.PWith E ≠ Audit.Machine.P ∧
        ¬Audit.Machine.P (Audit.Machine.language E) ∧
          ¬∃ D q, Audit.Universal.Simulates D q Audit.Machine.empty E
```

**Citas directas** [`Compiler.oracle_time_eq`](Compiler.md#auditcompileroracle_time_eq) · [`Exponential.exp_complete_collapse`](Exp.md#auditexponentialexp_complete_collapse) · [`Exponential.time_hierarchy`](Exp.md#auditexponentialtime_hierarchy) · [`Universal.simulator_iff`](Universal.md#audituniversalsimulator_iff)

### `Audit.Transfer.collapse_without_erasure`

[Prueba](../../Audit/Transfer/Criteria.lean#L75) · [Axiomas](../axiomas.txt#L1265) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 296

```lean
Audit.Transfer.collapse_without_erasure :
  ∃ O,
    Audit.Machine.PWith O = Audit.Machine.NPWith O ∧
      Audit.Machine.PWith O = Audit.Machine.PSPACEWith O ∧
        Audit.Machine.PWith O ≠ Audit.Machine.P ∧
          ¬∃ D q, Audit.Universal.Simulates D q Audit.Machine.empty O
```

**Citas directas** [`Exponential.exp_complete_exists`](Exp.md#auditexponentialexp_complete_exists) · [`Transfer.exp_obstruction`](Transfer.md#audittransferexp_obstruction)

## [Audit/Transfer/Density.lean](../../Audit/Transfer/Density.lean)

### `Audit.Transfer.SameClasses.collapse`

[Prueba](../../Audit/Transfer/Density.lean#L19) · [Axiomas](../axiomas.txt#L1266) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 361

```lean
Audit.Transfer.SameClasses.collapse {O : Audit.Machine.Oracle}
  (h : Audit.Transfer.SameClasses O Audit.QBF.A) : Audit.Transfer.Collapse O
```

**Citas directas** [`Results.A_collapse`](General.md#auditresultsa_collapse) · [`Transfer.SameClasses.comparison`](Transfer.md#audittransfersameclassescomparison)

### `Audit.Transfer.SameClasses.separate`

[Prueba](../../Audit/Transfer/Density.lean#L22) · [Axiomas](../axiomas.txt#L1267) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 199

```lean
Audit.Transfer.SameClasses.separate {O : Audit.Machine.Oracle}
  (h : Audit.Transfer.SameClasses O Audit.Separation.B) : Audit.Transfer.Separate O
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Transfer.SameClasses.comparison`](Transfer.md#audittransfersameclassescomparison)

### `Audit.Transfer.tail_A`

[Prueba](../../Audit/Transfer/Density.lean#L26) · [Axiomas](../axiomas.txt#L1268) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 418

```lean
Audit.Transfer.tail_A (k : Nat) :
  Audit.Machine.PWith (Audit.Transfer.tail Audit.QBF.A k) =
      Audit.Machine.NPWith (Audit.Transfer.tail Audit.QBF.A k) ∧
    Audit.Machine.NPWith (Audit.Transfer.tail Audit.QBF.A k) =
        Audit.Machine.PSPACEWith (Audit.Transfer.tail Audit.QBF.A k) ∧
      Audit.Machine.PSPACEWith (Audit.Transfer.tail Audit.QBF.A k) = Audit.Machine.PSPACE
```

**Citas directas** [`Results.A_chain`](General.md#auditresultsa_chain) · [`Transfer.tail_classes`](Transfer.md#audittransfertail_classes)

### `Audit.Transfer.tail_B`

[Prueba](../../Audit/Transfer/Density.lean#L33) · [Axiomas](../axiomas.txt#L1269) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 267

```lean
Audit.Transfer.tail_B (k : Nat) : Audit.Transfer.Separate (Audit.Transfer.tail Audit.Separation.B k)
```

**Citas directas** [`Transfer.SameClasses.separate`](Transfer.md#audittransfersameclassesseparate) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes)

### `Audit.Transfer.tail_decreases`

[Prueba](../../Audit/Transfer/Density.lean#L37) · [Axiomas](../axiomas.txt#L1270) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.tail_decreases (O : Audit.Machine.Oracle) {i j : Nat} (h : i ≤ j) (x : Audit.Machine.Word) :
  Audit.Machine.language (Audit.Transfer.tail O j) x → Audit.Machine.language (Audit.Transfer.tail O i) x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.tail_intersection`

[Prueba](../../Audit/Transfer/Density.lean#L44) · [Axiomas](../axiomas.txt#L1271) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.tail_intersection (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  (∀ (k : Nat), Audit.Machine.language (Audit.Transfer.tail O k) x) ↔
    Audit.Machine.language Audit.Machine.empty x
```

**Citas directas** [`Transfer.zero_language`](Transfer.md#audittransferzero_language)

### `Audit.Transfer.cut_union`

[Prueba](../../Audit/Transfer/Density.lean#L52) · [Axiomas](../axiomas.txt#L1272) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.cut_union (O : Audit.Machine.Oracle) (x : Audit.Machine.Word) :
  (∃ k, Audit.Machine.language (Audit.Transfer.cut O k) x) ↔ Audit.Machine.language O x
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.opposite_limits`

[Prueba](../../Audit/Transfer/Density.lean#L63) · [Axiomas](../axiomas.txt#L1273) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 461

```lean
Audit.Transfer.opposite_limits :
  Audit.Transfer.Approaches (Audit.Transfer.tail Audit.QBF.A) Audit.Machine.empty ∧
    Audit.Transfer.Approaches (Audit.Transfer.tail Audit.Separation.B) Audit.Machine.empty ∧
      (∀ (k : Nat), Audit.Transfer.Collapse (Audit.Transfer.tail Audit.QBF.A k)) ∧
        ∀ (k : Nat), Audit.Transfer.Separate (Audit.Transfer.tail Audit.Separation.B k)
```

**Citas directas** [`Transfer.SameClasses.collapse`](Transfer.md#audittransfersameclassescollapse) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes) · [`Transfer.tail_B`](Transfer.md#audittransfertail_b) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches)

### `Audit.Transfer.puncture_spec`

[Prueba](../../Audit/Transfer/Density.lean#L73) · [Axiomas](../axiomas.txt#L1274) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Transfer.puncture_spec (T R : Audit.Machine.Oracle) (k : Nat) :
  Audit.Transfer.Agree T (Audit.Transfer.puncture T R k) k ∧
    Audit.Transfer.puncture T R k ≠ T ∧ Audit.Transfer.FiniteChange (Audit.Transfer.puncture T R k) R
```

**Citas directas** [`Transfer.splice_finite`](Transfer.md#audittransfersplice_finite)

### `Audit.Transfer.dense_orbit`

[Prueba](../../Audit/Transfer/Density.lean#L83) · [Axiomas](../axiomas.txt#L1275) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.dense_orbit (T R : Audit.Machine.Oracle) :
  Audit.Transfer.Near T fun U => U ≠ T ∧ Audit.Transfer.FiniteChange U R
```

**Citas directas** [`Transfer.puncture_spec`](Transfer.md#audittransferpuncture_spec)

### `Audit.Transfer.dense_opposites`

[Prueba](../../Audit/Transfer/Density.lean#L88) · [Axiomas](../axiomas.txt#L1276) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 458

```lean
Audit.Transfer.dense_opposites (T : Audit.Machine.Oracle) :
  (Audit.Transfer.Near T fun U => U ≠ T ∧ Audit.Transfer.Collapse U) ∧
    Audit.Transfer.Near T fun U => U ≠ T ∧ Audit.Transfer.Separate U
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses) · [`Transfer.Near.mono`](Transfer.md#audittransfernearmono) · [`Transfer.SameClasses.collapse`](Transfer.md#audittransfersameclassescollapse) · [`Transfer.SameClasses.separate`](Transfer.md#audittransfersameclassesseparate) · [`Transfer.dense_orbit`](Transfer.md#audittransferdense_orbit)

### `Audit.Transfer.every_finite_table`

[Prueba](../../Audit/Transfer/Density.lean#L93) · [Axiomas](../axiomas.txt#L1277) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 463

```lean
Audit.Transfer.every_finite_table (T : Audit.Machine.Oracle) (xs : List Audit.Machine.Word) :
  ∃ U V,
    U ≠ T ∧
      V ≠ T ∧
        U ≠ V ∧
          (∀ (w : Audit.Machine.Word), w ∈ xs → U w = T w ∧ V w = T w) ∧
            Audit.Transfer.Collapse U ∧ Audit.Transfer.Separate V
```

**Citas directas** [`Transfer.dense_opposites`](Transfer.md#audittransferdense_opposites) · [`Transfer.near_finite`](Transfer.md#audittransfernear_finite)

### `Audit.Transfer.near_both`

[Prueba](../../Audit/Transfer/Density.lean#L102) · [Axiomas](../axiomas.txt#L1278) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 459

```lean
Audit.Transfer.near_both (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  (Audit.Transfer.Near T fun U => Audit.Article.comparisonAt U c) ∧
    Audit.Transfer.Near T fun U => ¬Audit.Article.comparisonAt U c
```

**Citas directas** [`Transfer.Near.mono`](Transfer.md#audittransfernearmono) · [`Transfer.dense_opposites`](Transfer.md#audittransferdense_opposites)

### `Audit.Transfer.neither_forced`

[Prueba](../../Audit/Transfer/Density.lean#L109) · [Axiomas](../axiomas.txt#L1279) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 461

```lean
Audit.Transfer.neither_forced (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  (¬Audit.Transfer.Interior T fun U => Audit.Article.comparisonAt U c) ∧
    ¬Audit.Transfer.Interior T fun U => ¬Audit.Article.comparisonAt U c
```

**Citas directas** [`Transfer.Interior.incompatible`](Transfer.md#audittransferinteriorincompatible) · [`Transfer.Near.mono`](Transfer.md#audittransfernearmono) · [`Transfer.near_both`](Transfer.md#audittransfernear_both)

### `Audit.Transfer.no_local_invariance`

[Prueba](../../Audit/Transfer/Density.lean#L118) · [Axiomas](../axiomas.txt#L1280) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 460

```lean
Audit.Transfer.no_local_invariance (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  ¬Audit.Transfer.Interior T fun U => Audit.Article.comparisonAt U c ↔ Audit.Article.comparisonAt T c
```

**Citas directas** [`Transfer.near_both`](Transfer.md#audittransfernear_both)

### `Audit.Transfer.adaptive_indistinguishability`

[Prueba](../../Audit/Transfer/Density.lean#L127) · [Axiomas](../axiomas.txt#L1281) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 462

```lean
Audit.Transfer.adaptive_indistinguishability (T : Audit.Machine.Oracle) (M : Audit.Machine.Program)
  (x : Audit.Machine.Word) (t : Nat) :
  ∃ U V,
    Audit.Transfer.Collapse U ∧
      Audit.Transfer.Separate V ∧
        ∀ (r : Audit.Machine.Path),
          Audit.Machine.run M U r (Audit.Machine.start x) t =
              Audit.Machine.run M T r (Audit.Machine.start x) t ∧
            Audit.Machine.run M V r (Audit.Machine.start x) t =
              Audit.Machine.run M T r (Audit.Machine.start x) t
```

**Citas directas** [`Transfer.Agree.symm`](Transfer.md#audittransferagreesymm) · [`Transfer.dense_opposites`](Transfer.md#audittransferdense_opposites) · [`Transfer.run_agree`](Transfer.md#audittransferrun_agree)

## [Audit/Transfer/Finite.lean](../../Audit/Transfer/Finite.lean)

### `Audit.Transfer.FiniteChange.refl`

[Prueba](../../Audit/Transfer/Finite.lean#L20) · [Axiomas](../axiomas.txt#L1282) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.FiniteChange.refl (O : Audit.Machine.Oracle) : Audit.Transfer.FiniteChange O O
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.FiniteChange.symm`

[Prueba](../../Audit/Transfer/Finite.lean#L22) · [Axiomas](../axiomas.txt#L1283) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.FiniteChange.symm {O R : Audit.Machine.Oracle} (h : Audit.Transfer.FiniteChange O R) :
  Audit.Transfer.FiniteChange R O
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.FiniteChange.trans`

[Prueba](../../Audit/Transfer/Finite.lean#L26) · [Axiomas](../axiomas.txt#L1284) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.FiniteChange.trans {O R T : Audit.Machine.Oracle} (h : Audit.Transfer.FiniteChange O R)
  (g : Audit.Transfer.FiniteChange R T) : Audit.Transfer.FiniteChange O T
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.finite_iff_table`

[Prueba](../../Audit/Transfer/Finite.lean#L33) · [Axiomas](../axiomas.txt#L1285) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Transfer.finite_iff_table {O R : Audit.Machine.Oracle} :
  Audit.Transfer.FiniteChange O R ↔ ∃ xs, ∀ (w : Audit.Machine.Word), ¬w ∈ xs → O w = R w
```

**Citas directas** [`Transfer.list_bounded`](Transfer.md#audittransferlist_bounded) · [`Transfer.mem_table`](Transfer.md#audittransfermem_table)

### `Audit.Transfer.splice_finite`

[Prueba](../../Audit/Transfer/Finite.lean#L42) · [Axiomas](../axiomas.txt#L1286) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.splice_finite (T R : Audit.Machine.Oracle) (k : Nat) :
  Audit.Transfer.FiniteChange (Audit.Transfer.splice T R k) R
```

**Citas directas** [`Transfer.splice_large`](Transfer.md#audittransfersplice_large)

### `Audit.Transfer.cut_finite`

[Prueba](../../Audit/Transfer/Finite.lean#L45) · [Axiomas](../axiomas.txt#L1287) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Transfer.cut_finite (O : Audit.Machine.Oracle) (k : Nat) :
  Audit.Transfer.FiniteOracle (Audit.Transfer.cut O k)
```

**Citas directas** [`Transfer.splice_finite`](Transfer.md#audittransfersplice_finite)

### `Audit.Transfer.can_cut`

[Prueba](../../Audit/Transfer/Finite.lean#L49) · [Axiomas](../axiomas.txt#L1288) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 74

```lean
Audit.Transfer.can_cut {R : Audit.Machine.Oracle} (T : Audit.Machine.Oracle) (k : Nat) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.cut T k)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.head`](Compiler.md#auditcompilercanhead) · [`Compiler.Can.isEmpty`](Compiler.md#auditcompilercanisempty) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_tail`](Compiler.md#auditcompilercan_tail) · [`Transfer.splice_zero`](Transfer.md#audittransfersplice_zero)

### `Audit.Transfer.can_splice`

[Prueba](../../Audit/Transfer/Finite.lean#L60) · [Axiomas](../axiomas.txt#L1289) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 101

```lean
Audit.Transfer.can_splice (T R : Audit.Machine.Oracle) (k : Nat) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.splice T R k)
```

**Citas directas** [`Compiler.Can.cond`](Compiler.md#auditcompilercancond) · [`Compiler.Can.congr`](Compiler.md#auditcompilercancongr) · [`Compiler.Can.lt`](Compiler.md#auditcompilercanlt) · [`Compiler.can_const`](Compiler.md#auditcompilercan_const) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length) · [`Compiler.can_query`](Compiler.md#auditcompilercan_query) · [`Transfer.can_cut`](Transfer.md#audittransfercan_cut)

### `Audit.Transfer.FiniteChange.decidable`

[Prueba](../../Audit/Transfer/Finite.lean#L65) · [Axiomas](../axiomas.txt#L1290) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 107

```lean
Audit.Transfer.FiniteChange.decidable {O R : Audit.Machine.Oracle} (h : Audit.Transfer.FiniteChange O R) :
  Audit.Machine.PWith R (Audit.Machine.language O)
```

**Citas directas** [`Compiler.Can.time_decides`](Compiler.md#auditcompilercantime_decides) · [`Transfer.can_splice`](Transfer.md#audittransfercan_splice)

### `Audit.Transfer.FiniteChange.classes`

[Prueba](../../Audit/Transfer/Finite.lean#L73) · [Axiomas](../axiomas.txt#L1291) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 206

```lean
Audit.Transfer.FiniteChange.classes {O R : Audit.Machine.Oracle} (h : Audit.Transfer.FiniteChange O R) :
  Audit.Transfer.SameClasses O R
```

**Citas directas** [`Transfer.FiniteChange.decidable`](Transfer.md#audittransferfinitechangedecidable) · [`Transfer.FiniteChange.symm`](Transfer.md#audittransferfinitechangesymm) · [`Transfer.sameClasses_iff`](Transfer.md#audittransfersameclasses_iff)

### `Audit.Transfer.SameClasses.comparison`

[Prueba](../../Audit/Transfer/Finite.lean#L76) · [Axiomas](../axiomas.txt#L1292) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.SameClasses.comparison {O R : Audit.Machine.Oracle} (h : Audit.Transfer.SameClasses O R)
  (c : Audit.Argument.Comparison) : Audit.Article.comparisonAt O c ↔ Audit.Article.comparisonAt R c
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.finite_zero`

[Prueba](../../Audit/Transfer/Finite.lean#L80) · [Axiomas](../axiomas.txt#L1293) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 207

```lean
Audit.Transfer.finite_zero {O : Audit.Machine.Oracle} (h : Audit.Transfer.FiniteOracle O) :
  Audit.Machine.PWith O = Audit.Machine.P ∧
    Audit.Machine.NPWith O = Audit.Machine.NP ∧ Audit.Machine.PSPACEWith O = Audit.Machine.PSPACE
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses)

### `Audit.Transfer.splice_classes`

[Prueba](../../Audit/Transfer/Finite.lean#L84) · [Axiomas](../axiomas.txt#L1294) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 209

```lean
Audit.Transfer.splice_classes (T R : Audit.Machine.Oracle) (k : Nat) :
  Audit.Transfer.SameClasses (Audit.Transfer.splice T R k) R
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses) · [`Transfer.splice_finite`](Transfer.md#audittransfersplice_finite)

### `Audit.Transfer.cut_classes`

[Prueba](../../Audit/Transfer/Finite.lean#L87) · [Axiomas](../axiomas.txt#L1295) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 211

```lean
Audit.Transfer.cut_classes (O : Audit.Machine.Oracle) (k : Nat) :
  Audit.Machine.PWith (Audit.Transfer.cut O k) = Audit.Machine.P ∧
    Audit.Machine.NPWith (Audit.Transfer.cut O k) = Audit.Machine.NP ∧
      Audit.Machine.PSPACEWith (Audit.Transfer.cut O k) = Audit.Machine.PSPACE
```

**Citas directas** [`Transfer.cut_finite`](Transfer.md#audittransfercut_finite) · [`Transfer.finite_zero`](Transfer.md#audittransferfinite_zero)

### `Audit.Transfer.tail_classes`

[Prueba](../../Audit/Transfer/Finite.lean#L91) · [Axiomas](../axiomas.txt#L1296) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 210

```lean
Audit.Transfer.tail_classes (O : Audit.Machine.Oracle) (k : Nat) :
  Audit.Machine.PWith (Audit.Transfer.tail O k) = Audit.Machine.PWith O ∧
    Audit.Machine.NPWith (Audit.Transfer.tail O k) = Audit.Machine.NPWith O ∧
      Audit.Machine.PSPACEWith (Audit.Transfer.tail O k) = Audit.Machine.PSPACEWith O
```

**Citas directas** [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes)

### `Audit.Transfer.finite_transfer`

[Prueba](../../Audit/Transfer/Finite.lean#L96) · [Axiomas](../axiomas.txt#L1297) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 208

```lean
Audit.Transfer.finite_transfer {O : Audit.Machine.Oracle} (c : Audit.Argument.Comparison)
  (h : Audit.Transfer.FiniteOracle O) :
  Audit.Article.comparisonAt O c ↔ Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses) · [`Transfer.SameClasses.comparison`](Transfer.md#audittransfersameclassescomparison)

### `Audit.Transfer.cut_transfer`

[Prueba](../../Audit/Transfer/Finite.lean#L101) · [Axiomas](../axiomas.txt#L1298) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 212

```lean
Audit.Transfer.cut_transfer (O : Audit.Machine.Oracle) (k : Nat) (c : Audit.Argument.Comparison) :
  Audit.Article.comparisonAt (Audit.Transfer.cut O k) c ↔ Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Transfer.cut_finite`](Transfer.md#audittransfercut_finite) · [`Transfer.finite_transfer`](Transfer.md#audittransferfinite_transfer)

### `Audit.Transfer.tail_transfer`

[Prueba](../../Audit/Transfer/Finite.lean#L105) · [Axiomas](../axiomas.txt#L1299) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 211

```lean
Audit.Transfer.tail_transfer (O : Audit.Machine.Oracle) (k : Nat) (c : Audit.Argument.Comparison) :
  Audit.Article.comparisonAt (Audit.Transfer.tail O k) c ↔ Audit.Article.comparisonAt O c
```

**Citas directas** [`Transfer.SameClasses.comparison`](Transfer.md#audittransfersameclassescomparison) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes)

## [Audit/Transfer/Local.lean](../../Audit/Transfer/Local.lean)

### `Audit.Transfer.zero_language`

[Prueba](../../Audit/Transfer/Local.lean#L39) · [Axiomas](../axiomas.txt#L1300) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.zero_language (w : Audit.Machine.Word) : ¬Audit.Machine.language Audit.Machine.empty w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Agree.refl`

[Prueba](../../Audit/Transfer/Local.lean#L41) · [Axiomas](../axiomas.txt#L1301) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.Agree.refl (T : Audit.Machine.Oracle) (k : Nat) : Audit.Transfer.Agree T T k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Agree.symm`

[Prueba](../../Audit/Transfer/Local.lean#L43) · [Axiomas](../axiomas.txt#L1302) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.Agree.symm {T U : Audit.Machine.Oracle} {k : Nat} (h : Audit.Transfer.Agree T U k) :
  Audit.Transfer.Agree U T k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Agree.trans`

[Prueba](../../Audit/Transfer/Local.lean#L45) · [Axiomas](../axiomas.txt#L1303) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.Agree.trans {T U R : Audit.Machine.Oracle} {k : Nat} (h : Audit.Transfer.Agree T U k)
  (g : Audit.Transfer.Agree U R k) : Audit.Transfer.Agree T R k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Agree.mono`

[Prueba](../../Audit/Transfer/Local.lean#L48) · [Axiomas](../axiomas.txt#L1304) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.Agree.mono {T U : Audit.Machine.Oracle} {k l : Nat} (h : Audit.Transfer.Agree T U k)
  (hle : l ≤ k) : Audit.Transfer.Agree T U l
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.agree_all`

[Prueba](../../Audit/Transfer/Local.lean#L51) · [Axiomas](../axiomas.txt#L1305) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.agree_all {T U : Audit.Machine.Oracle} : (∀ (k : Nat), Audit.Transfer.Agree T U k) ↔ T = U
```

**Citas directas** [`Transfer.Agree.refl`](Transfer.md#audittransferagreerefl)

### `Audit.Transfer.agree_splice`

[Prueba](../../Audit/Transfer/Local.lean#L54) · [Axiomas](../axiomas.txt#L1306) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.agree_splice (T R : Audit.Machine.Oracle) (k : Nat) :
  Audit.Transfer.Agree T (Audit.Transfer.splice T R k) k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.splice_zero`

[Prueba](../../Audit/Transfer/Local.lean#L57) · [Axiomas](../axiomas.txt#L1307) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.splice_zero (T R : Audit.Machine.Oracle) : Audit.Transfer.splice T R 0 = R
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.splice_large`

[Prueba](../../Audit/Transfer/Local.lean#L61) · [Axiomas](../axiomas.txt#L1308) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.splice_large {k : Nat} (T R : Audit.Machine.Oracle) {w : Audit.Machine.Word}
  (h : k ≤ List.length w) : Audit.Transfer.splice T R k w = R w
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.splice_approaches`

[Prueba](../../Audit/Transfer/Local.lean#L64) · [Axiomas](../axiomas.txt#L1309) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Transfer.splice_approaches (T R : Audit.Machine.Oracle) :
  Audit.Transfer.Approaches (Audit.Transfer.splice T R) T
```

**Citas directas** [`Transfer.Agree.mono`](Transfer.md#audittransferagreemono) · [`Transfer.agree_splice`](Transfer.md#audittransferagree_splice)

### `Audit.Transfer.tail_zero`

[Prueba](../../Audit/Transfer/Local.lean#L67) · [Axiomas](../axiomas.txt#L1310) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.tail_zero (O : Audit.Machine.Oracle) : Audit.Transfer.tail O 0 = O
```

**Citas directas** [`Transfer.splice_zero`](Transfer.md#audittransfersplice_zero)

### `Audit.Transfer.tail_approaches`

[Prueba](../../Audit/Transfer/Local.lean#L69) · [Axiomas](../axiomas.txt#L1311) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.tail_approaches (O : Audit.Machine.Oracle) :
  Audit.Transfer.Approaches (Audit.Transfer.tail O) Audit.Machine.empty
```

**Citas directas** [`Transfer.splice_approaches`](Transfer.md#audittransfersplice_approaches)

### `Audit.Transfer.cut_approaches`

[Prueba](../../Audit/Transfer/Local.lean#L71) · [Axiomas](../axiomas.txt#L1312) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.cut_approaches (O : Audit.Machine.Oracle) :
  Audit.Transfer.Approaches (Audit.Transfer.cut O) O
```

**Citas directas** [`Transfer.splice_approaches`](Transfer.md#audittransfersplice_approaches)

### `Audit.Transfer.unique_limit`

[Prueba](../../Audit/Transfer/Local.lean#L73) · [Axiomas](../axiomas.txt#L1313) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Transfer.unique_limit {T U : Audit.Machine.Oracle} {s : Nat → Audit.Machine.Oracle}
  (h : Audit.Transfer.Approaches s T) (g : Audit.Transfer.Approaches s U) : T = U
```

**Citas directas** [`Transfer.Agree.symm`](Transfer.md#audittransferagreesymm) · [`Transfer.Agree.trans`](Transfer.md#audittransferagreetrans) · [`Transfer.agree_all`](Transfer.md#audittransferagree_all)

### `Audit.Transfer.Near.of_center`

[Prueba](../../Audit/Transfer/Local.lean#L80) · [Axiomas](../axiomas.txt#L1314) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Transfer.Near.of_center {T : Audit.Machine.Oracle} {F : Audit.Machine.Oracle → Prop} (h : F T) :
  Audit.Transfer.Near T F
```

**Citas directas** [`Transfer.Agree.refl`](Transfer.md#audittransferagreerefl)

### `Audit.Transfer.Near.mono`

[Prueba](../../Audit/Transfer/Local.lean#L82) · [Axiomas](../axiomas.txt#L1315) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.Near.mono {T : Audit.Machine.Oracle} {F G : Audit.Machine.Oracle → Prop}
  (h : Audit.Transfer.Near T F) (g : ∀ (U : Audit.Machine.Oracle), F U → G U) : Audit.Transfer.Near T G
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Near.of_often`

[Prueba](../../Audit/Transfer/Local.lean#L87) · [Axiomas](../axiomas.txt#L1316) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.Near.of_often {T : Audit.Machine.Oracle} {s : Nat → Audit.Machine.Oracle}
  {F : Audit.Machine.Oracle → Prop} (hs : Audit.Transfer.Approaches s T)
  (h : Audit.Transfer.Often fun i => F (s i)) : Audit.Transfer.Near T F
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Interior.center`

[Prueba](../../Audit/Transfer/Local.lean#L93) · [Axiomas](../axiomas.txt#L1317) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Transfer.Interior.center {T : Audit.Machine.Oracle} {F : Audit.Machine.Oracle → Prop}
  (h : Audit.Transfer.Interior T F) : F T
```

**Citas directas** [`Transfer.Agree.refl`](Transfer.md#audittransferagreerefl)

### `Audit.Transfer.Interior.incompatible`

[Prueba](../../Audit/Transfer/Local.lean#L97) · [Axiomas](../axiomas.txt#L1318) · Parámetros externos 4 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.Interior.incompatible {T : Audit.Machine.Oracle} {F : Audit.Machine.Oracle → Prop}
  (h : Audit.Transfer.Interior T F) (g : Audit.Transfer.Near T fun U => ¬F U) : False
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.in_words`

[Prueba](../../Audit/Transfer/Local.lean#L108) · [Axiomas](../axiomas.txt#L1319) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.in_words (w : Audit.Machine.Word) : w ∈ Audit.Separation.words (List.length w)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.mem_table`

[Prueba](../../Audit/Transfer/Local.lean#L116) · [Axiomas](../axiomas.txt#L1320) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Transfer.mem_table {k : Nat} {w : Audit.Machine.Word} : w ∈ Audit.Transfer.table k ↔ List.length w < k
```

**Citas directas** [`Separation.words_length`](Separation.md#auditseparationwords_length) · [`Transfer.in_words`](Transfer.md#audittransferin_words)

### `Audit.Transfer.list_bounded`

[Prueba](../../Audit/Transfer/Local.lean#L130) · [Axiomas](../axiomas.txt#L1321) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.list_bounded (ws : List Audit.Machine.Word) :
  ∃ k, ∀ (w : Audit.Machine.Word), w ∈ ws → List.length w < k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.near_finite`

[Prueba](../../Audit/Transfer/Local.lean#L141) · [Axiomas](../axiomas.txt#L1322) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Transfer.near_finite {T : Audit.Machine.Oracle} {F : Audit.Machine.Oracle → Prop} :
  Audit.Transfer.Near T F ↔
    ∀ (xs : List Audit.Machine.Word), ∃ U, (∀ (w : Audit.Machine.Word), w ∈ xs → T w = U w) ∧ F U
```

**Citas directas** [`Transfer.list_bounded`](Transfer.md#audittransferlist_bounded) · [`Transfer.mem_table`](Transfer.md#audittransfermem_table)

### `Audit.Transfer.run_agree`

[Prueba](../../Audit/Transfer/Local.lean#L154) · [Axiomas](../axiomas.txt#L1323) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Transfer.run_agree {T U : Audit.Machine.Oracle} (M : Audit.Machine.Program) (x : Audit.Machine.Word)
  (r : Audit.Machine.Path) (t : Nat) (h : Audit.Transfer.Agree T U (List.length x + t)) :
  Audit.Machine.run M T r (Audit.Machine.start x) t = Audit.Machine.run M U r (Audit.Machine.start x) t
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ) · [`Machine.space_run`](General.md#auditmachinespace_run) · [`Separation.step_agrees`](Separation.md#auditseparationstep_agrees) · [`Transfer.Agree.mono`](Transfer.md#audittransferagreemono)

### `Audit.Transfer.det_agree_space`

[Prueba](../../Audit/Transfer/Local.lean#L166) · [Axiomas](../axiomas.txt#L1324) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Transfer.det_agree_space {T U : Audit.Machine.Oracle} {k : Nat} (M : Audit.Machine.Program)
  (x : Audit.Machine.Word) (h : Audit.Transfer.Agree T U (k + 1))
  (hs : ∀ (t : Nat), Audit.Machine.space (Audit.Machine.det M T x t) ≤ k) (t : Nat) :
  Audit.Machine.det M T x t = Audit.Machine.det M U x t
```

**Citas directas** [`Separation.det_agrees`](Separation.md#auditseparationdet_agrees)

## [Audit/Transfer/Neighborhood.lean](../../Audit/Transfer/Neighborhood.lean)

### `Audit.Transfer.SameClasses.membership`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L14) · [Axiomas](../axiomas.txt#L1325) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.SameClasses.membership {T U : Audit.Machine.Oracle} (h : Audit.Transfer.SameClasses T U)
  (m : Audit.Transfer.Mode) : Audit.Transfer.classes m T = Audit.Transfer.classes m U
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.time_in`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L21) · [Axiomas](../axiomas.txt#L1326) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 16

```lean
Audit.Transfer.time_in (m : Audit.Transfer.Mode) (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Machine.PWith O) (Audit.Transfer.classes m O)
```

**Citas directas** [`Machine.P_subset_NP`](General.md#auditmachinep_subset_np) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace)

### `Audit.Transfer.in_space`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L27) · [Axiomas](../axiomas.txt#L1327) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 157

```lean
Audit.Transfer.in_space (m : Audit.Transfer.Mode) (O : Audit.Machine.Oracle) :
  Audit.Machine.Included (Audit.Transfer.classes m O) (Audit.Machine.PSPACEWith O)
```

**Citas directas** [`Compiler.NP_subset_PSPACE`](Compiler.md#auditcompilernp_subset_pspace) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace)

### `Audit.Transfer.interior_invariant`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L35) · [Axiomas](../axiomas.txt#L1328) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Transfer.interior_invariant {T : Audit.Machine.Oracle} {F : Audit.Machine.Oracle → Prop}
  (inv : ∀ (O R : Audit.Machine.Oracle), Audit.Transfer.FiniteChange O R → (F O ↔ F R)) :
  Audit.Transfer.Interior T F ↔ ∀ (O : Audit.Machine.Oracle), F O
```

**Citas directas** [`Transfer.agree_splice`](Transfer.md#audittransferagree_splice) · [`Transfer.splice_finite`](Transfer.md#audittransfersplice_finite)

### `Audit.Transfer.near_invariant`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L44) · [Axiomas](../axiomas.txt#L1329) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Transfer.near_invariant {T : Audit.Machine.Oracle} {F : Audit.Machine.Oracle → Prop}
  (inv : ∀ (O R : Audit.Machine.Oracle), Audit.Transfer.FiniteChange O R → (F O ↔ F R)) :
  Audit.Transfer.Near T F ↔ ∃ O, F O
```

**Citas directas** [`Transfer.agree_splice`](Transfer.md#audittransferagree_splice) · [`Transfer.splice_finite`](Transfer.md#audittransfersplice_finite)

### `Audit.Transfer.interior_membership`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L56) · [Axiomas](../axiomas.txt#L1330) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 221

```lean
Audit.Transfer.interior_membership (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (Audit.Transfer.Interior T fun U => Audit.Transfer.classes m U L) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses) · [`Transfer.SameClasses.membership`](Transfer.md#audittransfersameclassesmembership) · [`Transfer.interior_invariant`](Transfer.md#audittransferinterior_invariant) · [`Transfer.intersection_iff`](Transfer.md#audittransferintersection_iff)

### `Audit.Transfer.interior_inclusion`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L63) · [Axiomas](../axiomas.txt#L1331) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 222

```lean
Audit.Transfer.interior_inclusion (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (C : Audit.Machine.Class) :
  (Audit.Transfer.Interior T fun U => Audit.Machine.Included C (Audit.Transfer.classes m U)) ↔
    Audit.Machine.Included C (Audit.Transfer.classes m Audit.Machine.empty)
```

**Citas directas** [`Transfer.interior_membership`](Transfer.md#audittransferinterior_membership) · [`Transfer.intersection_iff`](Transfer.md#audittransferintersection_iff)

### `Audit.Transfer.indicator_spec`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L77) · [Axiomas](../axiomas.txt#L1332) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.indicator_spec (L : Audit.Machine.Language) :
  Audit.Machine.language (Audit.Transfer.indicator L) = L
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.indicator_decides`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L82) · [Axiomas](../axiomas.txt#L1333) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.indicator_decides (L : Audit.Machine.Language) :
  Audit.Machine.PWith (Audit.Transfer.indicator L) L
```

**Citas directas** [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Transfer.indicator_spec`](Transfer.md#audittransferindicator_spec)

### `Audit.Transfer.near_membership`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L87) · [Axiomas](../axiomas.txt#L1334) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 219

```lean
Audit.Transfer.near_membership (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) : Audit.Transfer.Near T fun U => Audit.Transfer.classes m U L
```

**Citas directas** [`Transfer.SameClasses.membership`](Transfer.md#audittransfersameclassesmembership) · [`Transfer.agree_splice`](Transfer.md#audittransferagree_splice) · [`Transfer.indicator_decides`](Transfer.md#audittransferindicator_decides) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes) · [`Transfer.time_in`](Transfer.md#audittransfertime_in)

### `Audit.Transfer.near_nonmembership`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L95) · [Axiomas](../axiomas.txt#L1335) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 221

```lean
Audit.Transfer.near_nonmembership (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (Audit.Transfer.Near T fun U => ¬Audit.Transfer.classes m U L) ↔
    ¬Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.SameClasses.membership`](Transfer.md#audittransfersameclassesmembership) · [`Transfer.agree_splice`](Transfer.md#audittransferagree_splice) · [`Transfer.intersection_iff`](Transfer.md#audittransferintersection_iff) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes)

### `Audit.Transfer.all_finite_fragments`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L108) · [Axiomas](../axiomas.txt#L1336) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 128

```lean
Audit.Transfer.all_finite_fragments (m : Audit.Transfer.Mode) (L : Audit.Machine.Language) (k : Nat) :
  ∃ a, Audit.Machine.noOracle a.program ∧ ∀ (U : Audit.Machine.Oracle), Audit.Transfer.ChecksBelow m U L a k
```

**Citas directas** [`Transfer.FiniteChange.decidable`](Transfer.md#audittransferfinitechangedecidable) · [`Transfer.cut_finite`](Transfer.md#audittransfercut_finite) · [`Transfer.indicator_spec`](Transfer.md#audittransferindicator_spec) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness) · [`Transfer.time_in`](Transfer.md#audittransfertime_in)

### `Audit.Transfer.diagonal_outside`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L119) · [Axiomas](../axiomas.txt#L1337) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 165

```lean
Audit.Transfer.diagonal_outside (m : Audit.Transfer.Mode) :
  ¬Audit.Transfer.classes m Audit.Machine.empty (Audit.Machine.language Audit.Article.diagonal)
```

**Citas directas** [`Article.diagonal_not_decidable`](General.md#auditarticlediagonal_not_decidable) · [`Transfer.in_space`](Transfer.md#audittransferin_space)

### `Audit.Transfer.nonuniform_counterexample`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L127) · [Axiomas](../axiomas.txt#L1338) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 265

```lean
Audit.Transfer.nonuniform_counterexample (m : Audit.Transfer.Mode) :
  Audit.Transfer.Approaches (Audit.Transfer.tail Audit.Article.diagonal) Audit.Machine.empty ∧
    (∀ (k : Nat),
        Audit.Transfer.classes m (Audit.Transfer.tail Audit.Article.diagonal k)
          (Audit.Machine.language Audit.Article.diagonal)) ∧
      (∀ (xs : List Audit.Separation.Plan),
          ∃ n,
            ∀ (i : Nat),
              i ≥ n →
                ∀ (a : Audit.Separation.Plan),
                  a ∈ xs →
                    ¬Audit.Transfer.ChecksBelow m (Audit.Transfer.tail Audit.Article.diagonal i)
                        (Audit.Machine.language Audit.Article.diagonal) a i) ∧
        ¬Audit.Transfer.classes m Audit.Machine.empty (Audit.Machine.language Audit.Article.diagonal)
```

**Citas directas** [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Transfer.SameClasses.membership`](Transfer.md#audittransfersameclassesmembership) · [`Transfer.diagonal_outside`](Transfer.md#audittransferdiagonal_outside) · [`Transfer.eventually_fails`](Transfer.md#audittransfereventually_fails) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches) · [`Transfer.time_in`](Transfer.md#audittransfertime_in)

### `Audit.Transfer.no_quantifier_swap`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L140) · [Axiomas](../axiomas.txt#L1339) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 270

```lean
Audit.Transfer.no_quantifier_swap (m : Audit.Transfer.Mode) :
  ¬∀ (s : Nat → Audit.Machine.Oracle) (L : Audit.Machine.Language),
      Audit.Transfer.Approaches s Audit.Machine.empty →
        (∀ (i : Nat), ∃ a, Audit.Transfer.Solves m (s i) L a) →
          ∃ a, Audit.Transfer.Often fun i => Audit.Transfer.Solves m (s i) L a
```

**Citas directas** [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.nonuniform_counterexample`](Transfer.md#audittransfernonuniform_counterexample) · [`Transfer.uniform_iff`](Transfer.md#audittransferuniform_iff)

### `Audit.Transfer.failure_at_other_limits`

[Prueba](../../Audit/Transfer/Neighborhood.lean#L149) · [Axiomas](../axiomas.txt#L1340) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 458

```lean
Audit.Transfer.failure_at_other_limits (c : Audit.Argument.Comparison) :
  (Audit.Transfer.Approaches (Audit.Transfer.splice Audit.Separation.B Audit.QBF.A) Audit.Separation.B ∧
      (∀ (i : Nat), Audit.Article.comparisonAt (Audit.Transfer.splice Audit.Separation.B Audit.QBF.A i) c) ∧
        ¬Audit.Article.comparisonAt Audit.Separation.B c) ∧
    Audit.Transfer.Approaches (Audit.Transfer.splice Audit.QBF.A Audit.Separation.B) Audit.QBF.A ∧
      (∀ (i : Nat),
          ¬Audit.Article.comparisonAt (Audit.Transfer.splice Audit.QBF.A Audit.Separation.B i) c) ∧
        Audit.Article.comparisonAt Audit.QBF.A c
```

**Citas directas** [`Results.negative_B`](General.md#auditresultsnegative_b) · [`Results.positive_A`](General.md#auditresultspositive_a) · [`Transfer.SameClasses.comparison`](Transfer.md#audittransfersameclassescomparison) · [`Transfer.splice_approaches`](Transfer.md#audittransfersplice_approaches) · [`Transfer.splice_classes`](Transfer.md#audittransfersplice_classes)

## [Audit/Transfer/Preimage.lean](../../Audit/Transfer/Preimage.lean)

### `Audit.Transfer.fetch_shift`

[Prueba](../../Audit/Transfer/Preimage.lean#L26) · [Axiomas](../axiomas.txt#L1341) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.fetch_shift (D M : Audit.Machine.Program) (i : Nat) :
  Audit.Machine.fetch (Audit.Transfer.prepend D M) (List.length D + i) =
    Audit.Transfer.shift (List.length D) (Audit.Machine.fetch M i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.execute_shift`

[Prueba](../../Audit/Transfer/Preimage.lean#L32) · [Axiomas](../axiomas.txt#L1342) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.execute_shift (d : Nat) (O : Audit.Machine.Oracle) (b : Bool) (a : Audit.Machine.Config)
  (i : Audit.Machine.Instr) :
  Audit.Machine.execute O b (Audit.Transfer.relocate d a) (Audit.Transfer.shift d i) =
    Audit.Transfer.relocate d (Audit.Machine.execute O b a i)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.step_shift`

[Prueba](../../Audit/Transfer/Preimage.lean#L38) · [Axiomas](../axiomas.txt#L1343) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 2

```lean
Audit.Transfer.step_shift (D M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (b : Bool)
  (a : Audit.Machine.Config) :
  Audit.Machine.step (Audit.Transfer.prepend D M) O b (Audit.Transfer.relocate (List.length D) a) =
    Audit.Transfer.relocate (List.length D) (Audit.Machine.step M O b a)
```

**Citas directas** [`Transfer.execute_shift`](Transfer.md#audittransferexecute_shift) · [`Transfer.fetch_shift`](Transfer.md#audittransferfetch_shift)

### `Audit.Transfer.run_shift`

[Prueba](../../Audit/Transfer/Preimage.lean#L48) · [Axiomas](../axiomas.txt#L1344) · Parámetros externos 6 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.run_shift (D M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (r : Audit.Machine.Path)
  (a : Audit.Machine.Config) (t : Nat) :
  Audit.Machine.run (Audit.Transfer.prepend D M) O r (Audit.Transfer.relocate (List.length D) a) t =
    Audit.Transfer.relocate (List.length D) (Audit.Machine.run M O r a t)
```

**Citas directas** [`Transfer.step_shift`](Transfer.md#audittransferstep_shift)

### `Audit.Transfer.drop_surjective`

[Prueba](../../Audit/Transfer/Preimage.lean#L55) · [Axiomas](../axiomas.txt#L1345) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.drop_surjective (n : Nat) : Function.Surjective (Audit.Machine.drop n)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.out_of_code`

[Prueba](../../Audit/Transfer/Preimage.lean#L61) · [Axiomas](../axiomas.txt#L1346) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 2

```lean
Audit.Transfer.out_of_code (D : Audit.Machine.Program) (O : Audit.Machine.Oracle) (a : Audit.Machine.Config)
  (t : Nat) (h : List.length D ≤ a.pc) : Audit.Machine.run D O Audit.Machine.zeros a t = a
```

**Citas directas** [`Machine.run_succ`](General.md#auditmachinerun_succ)

### `Audit.Transfer.prefix_run`

[Prueba](../../Audit/Transfer/Preimage.lean#L74) · [Axiomas](../axiomas.txt#L1347) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 4

```lean
Audit.Transfer.prefix_run (D M : Audit.Machine.Program) (O : Audit.Machine.Oracle)
  (hd : Audit.Cook.Clean 0 D) (a : Audit.Machine.Config) (t : Nat)
  (h : List.length D ≤ (Audit.Machine.run D O Audit.Machine.zeros a t).pc) :
  ∃ u,
    u ≤ t ∧
      ∀ (r : Audit.Machine.Path),
        Audit.Machine.run (Audit.Transfer.prepend D M) O r a u =
          Audit.Machine.run D O Audit.Machine.zeros a t
```

**Citas directas** [`Cook.safe_execute`](Cook.md#auditcooksafe_execute) · [`Transfer.out_of_code`](Transfer.md#audittransferout_of_code)

### `Audit.Transfer.prepare_moves`

[Prueba](../../Audit/Transfer/Preimage.lean#L101) · [Axiomas](../axiomas.txt#L1348) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 14

```lean
Audit.Transfer.prepare_moves {O : Audit.Machine.Oracle} {c : Audit.Compiler.Cmd} {x y : Audit.Machine.Word}
  {m : Nat} (h : Audit.Compiler.Works Audit.Compiler.Resource.time O c x y m) (M : Audit.Machine.Program) :
  ∃ t,
    t ≤ m ∧
      ∀ (r : Audit.Machine.Path) (s : Nat),
        (Audit.Machine.run (Audit.Transfer.prepare c M) O r (Audit.Machine.start x) (t + s)).out =
          (Audit.Machine.run M O (Audit.Machine.drop t r) (Audit.Machine.start y) s).out
```

**Citas directas** [`Compiler.Cmd.emit_length`](Compiler.md#auditcompilercmdemit_length) · [`Compiler.at_self`](Compiler.md#auditcompilerat_self) · [`Cook.clean_emit`](Cook.md#auditcookclean_emit) · [`Machine.run_add`](General.md#auditmachinerun_add) · [`Transfer.prefix_run`](Transfer.md#audittransferprefix_run) · [`Transfer.run_shift`](Transfer.md#audittransferrun_shift)

### `Audit.Transfer.preimage_NP`

[Prueba](../../Audit/Transfer/Preimage.lean#L120) · [Axiomas](../axiomas.txt#L1349) · Parámetros externos 7 · De prueba 3 · Teoremas en el cierre 27

```lean
Audit.Transfer.preimage_NP {O : Audit.Machine.Oracle} {f : Audit.Machine.Word → Audit.Machine.Word}
  {K L : Audit.Machine.Language} (hf : Audit.Compiler.Can Audit.Compiler.Resource.time O f)
  (hk : Audit.Machine.NPWith O K) (he : ∀ (w : Audit.Machine.Word), K (f w) ↔ L w) :
  Audit.Machine.NPWith O L
```

**Citas directas** [`Compiler.Bound.poly`](Complementos.md#auditcompilerboundpoly) · [`Compiler.Works.output`](Compiler.md#auditcompilerworksoutput) · [`Machine.Poly.mono`](Compiler.md#auditmachinepolymono) · [`Machine.run_stable`](General.md#auditmachinerun_stable) · [`Transfer.drop_surjective`](Transfer.md#audittransferdrop_surjective) · [`Transfer.prepare_moves`](Transfer.md#audittransferprepare_moves)

## [Audit/Transfer/Program.lean](../../Audit/Transfer/Program.lean)

### `Audit.Transfer.lower_expand`

[Prueba](../../Audit/Transfer/Program.lean#L12) · [Axiomas](../axiomas.txt#L1350) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.lower_expand (w : Audit.Machine.Word) : List.length w ≤ List.length (Audit.QBF.expand w)
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.scope_positive`

[Prueba](../../Audit/Transfer/Program.lean#L17) · [Axiomas](../axiomas.txt#L1351) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.scope_positive {n : Nat} {p : Audit.QBF.Matrix} (h : Audit.QBF.wellScoped n p) : 0 < n
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.write_min`

[Prueba](../../Audit/Transfer/Program.lean#L23) · [Axiomas](../axiomas.txt#L1352) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.write_min (p : Audit.QBF.Matrix) (w : Audit.Machine.Word) :
  3 ≤ List.length (Audit.QBF.write p w)
```

**Citas directas** [`Cook.unary_length`](Cook.md#auditcookunary_length)

### `Audit.Transfer.sat_query_min`

[Prueba](../../Audit/Transfer/Program.lean#L30) · [Axiomas](../axiomas.txt#L1353) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 6

```lean
Audit.Transfer.sat_query_min {x : Audit.Machine.Word} (h : Audit.QBF.SAT x) :
  6 ≤ List.length (Audit.QBF.expand x)
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length) · [`QBF.expand_unary`](General.md#auditqbfexpand_unary) · [`QBF.put_eq_pack`](QBF.md#auditqbfput_eq_pack) · [`Transfer.scope_positive`](Transfer.md#audittransferscope_positive) · [`Transfer.write_min`](Transfer.md#audittransferwrite_min)

### `Audit.Transfer.sat_tail_answer`

[Prueba](../../Audit/Transfer/Program.lean#L37) · [Axiomas](../axiomas.txt#L1354) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.Transfer.sat_tail_answer (k : Nat) (x : Audit.Machine.Word) :
  (Audit.Machine.det Audit.QBF.satProgram (Audit.Transfer.tail Audit.QBF.A k) x
          (Audit.QBF.budget.eval (List.length x))).out =
      Option.some Bool.true ↔
    k ≤ List.length (Audit.QBF.expand x) ∧ Audit.QBF.SAT x
```

**Citas directas** [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf)

### `Audit.Transfer.sat_cut_answer`

[Prueba](../../Audit/Transfer/Program.lean#L46) · [Axiomas](../axiomas.txt#L1355) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 21

```lean
Audit.Transfer.sat_cut_answer (k : Nat) (x : Audit.Machine.Word) :
  (Audit.Machine.det Audit.QBF.satProgram (Audit.Transfer.cut Audit.QBF.A k) x
          (Audit.QBF.budget.eval (List.length x))).out =
      Option.some Bool.true ↔
    List.length (Audit.QBF.expand x) < k ∧ Audit.QBF.SAT x
```

**Citas directas** [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf)

### `Audit.Transfer.sat_tail_large`

[Prueba](../../Audit/Transfer/Program.lean#L53) · [Axiomas](../axiomas.txt#L1356) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 23

```lean
Audit.Transfer.sat_tail_large (k : Nat) (x : Audit.Machine.Word) (hx : k ≤ List.length x) :
  (Audit.Machine.det Audit.QBF.satProgram (Audit.Transfer.tail Audit.QBF.A k) x
          (Audit.QBF.budget.eval (List.length x))).out =
      Option.some Bool.true ↔
    Audit.QBF.SAT x
```

**Citas directas** [`Transfer.lower_expand`](Transfer.md#audittransferlower_expand) · [`Transfer.sat_tail_answer`](Transfer.md#audittransfersat_tail_answer)

### `Audit.Transfer.fails_after_six`

[Prueba](../../Audit/Transfer/Program.lean#L57) · [Axiomas](../axiomas.txt#L1357) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 20

```lean
Audit.Transfer.fails_after_six {k : Nat} (hk : 6 < k) :
  ¬∃ p, Audit.Machine.DTime (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.SAT Audit.QBF.satProgram p
```

**Citas directas** [`Machine.out_unique`](General.md#auditmachineout_unique) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`QBF.yes_instance`](General.md#auditqbfyes_instance)

### `Audit.Transfer.tail_threshold`

[Prueba](../../Audit/Transfer/Program.lean#L67) · [Axiomas](../axiomas.txt#L1358) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Transfer.tail_threshold (k : Nat) :
  (∃ p, Audit.Machine.DTime (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.SAT Audit.QBF.satProgram p) ↔
    k ≤ 6
```

**Citas directas** [`QBF.program_output`](General.md#auditqbfprogram_output) · [`Transfer.fails_after_six`](Transfer.md#audittransferfails_after_six) · [`Transfer.sat_query_min`](Transfer.md#audittransfersat_query_min) · [`Transfer.sat_tail_answer`](Transfer.md#audittransfersat_tail_answer)

### `Audit.Transfer.A_infinite`

[Prueba](../../Audit/Transfer/Program.lean#L76) · [Axiomas](../axiomas.txt#L1359) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 13

```lean
Audit.Transfer.A_infinite : ¬Audit.Transfer.FiniteOracle Audit.QBF.A
```

**Citas directas** [`Executable.family_size`](General.md#auditexecutablefamily_size) · [`Executable.family_yes`](General.md#auditexecutablefamily_yes) · [`QBF.oracle_spec`](General.md#auditqbforacle_spec) · [`QBF.sat_iff_tqbf`](General.md#auditqbfsat_iff_tqbf) · [`Transfer.lower_expand`](Transfer.md#audittransferlower_expand)

### `Audit.Transfer.no_finite_oracle_for_program`

[Prueba](../../Audit/Transfer/Program.lean#L83) · [Axiomas](../axiomas.txt#L1360) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 23

```lean
Audit.Transfer.no_finite_oracle_for_program {O : Audit.Machine.Oracle}
  (hO : Audit.Transfer.FiniteOracle O) : ¬∃ p, Audit.Machine.DTime O Audit.QBF.SAT Audit.QBF.satProgram p
```

**Citas directas** [`Executable.family_size`](General.md#auditexecutablefamily_size) · [`Executable.family_yes`](General.md#auditexecutablefamily_yes) · [`Machine.out_unique`](General.md#auditmachineout_unique) · [`QBF.program_output`](General.md#auditqbfprogram_output) · [`Transfer.lower_expand`](Transfer.md#audittransferlower_expand)

### `Audit.Transfer.cut_local_correct`

[Prueba](../../Audit/Transfer/Program.lean#L95) · [Axiomas](../axiomas.txt#L1361) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 23

```lean
Audit.Transfer.cut_local_correct (n : Nat) (x : Audit.Machine.Word) (hx : List.length x ≤ n) :
  (Audit.Machine.det Audit.QBF.satProgram (Audit.Transfer.cut Audit.QBF.A (2 * n + 1)) x
          (Audit.QBF.budget.eval (List.length x))).out =
      Option.some Bool.true ↔
    Audit.QBF.SAT x
```

**Citas directas** [`QBF.expand_length`](General.md#auditqbfexpand_length) · [`Transfer.sat_cut_answer`](Transfer.md#audittransfersat_cut_answer)

### `Audit.Transfer.cut_never_global`

[Prueba](../../Audit/Transfer/Program.lean#L99) · [Axiomas](../axiomas.txt#L1362) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 27

```lean
Audit.Transfer.cut_never_global (k : Nat) :
  ¬∃ p, Audit.Machine.DTime (Audit.Transfer.cut Audit.QBF.A k) Audit.QBF.SAT Audit.QBF.satProgram p
```

**Citas directas** [`Transfer.cut_finite`](Transfer.md#audittransfercut_finite) · [`Transfer.no_finite_oracle_for_program`](Transfer.md#audittransferno_finite_oracle_for_program)

### `Audit.Transfer.tail_solutions`

[Prueba](../../Audit/Transfer/Program.lean#L102) · [Axiomas](../axiomas.txt#L1363) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 232

```lean
Audit.Transfer.tail_solutions (k : Nat) :
  Audit.Machine.PWith (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.SAT ∧
    Audit.Machine.PWith (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.TQBF
```

**Citas directas** [`QBF.sat_in_P_A`](General.md#auditqbfsat_in_p_a) · [`QBF.tqbf_in_P_A`](General.md#auditqbftqbf_in_p_a) · [`Transfer.tail_classes`](Transfer.md#audittransfertail_classes)

### `Audit.Transfer.first_failure`

[Prueba](../../Audit/Transfer/Program.lean#L109) · [Axiomas](../axiomas.txt#L1364) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 244

```lean
Audit.Transfer.first_failure :
  Audit.Machine.DTime (Audit.Transfer.tail Audit.QBF.A 6) Audit.QBF.SAT Audit.QBF.satProgram
      Audit.QBF.budget ∧
    (¬∃ p, Audit.Machine.DTime (Audit.Transfer.tail Audit.QBF.A 7) Audit.QBF.SAT Audit.QBF.satProgram p) ∧
      Audit.Machine.PWith (Audit.Transfer.tail Audit.QBF.A 7) Audit.QBF.SAT
```

**Citas directas** [`QBF.program_output`](General.md#auditqbfprogram_output) · [`Transfer.fails_after_six`](Transfer.md#audittransferfails_after_six) · [`Transfer.sat_query_min`](Transfer.md#audittransfersat_query_min) · [`Transfer.sat_tail_answer`](Transfer.md#audittransfersat_tail_answer) · [`Transfer.tail_solutions`](Transfer.md#audittransfertail_solutions)

### `Audit.Transfer.SAT_uniform`

[Prueba](../../Audit/Transfer/Program.lean#L116) · [Axiomas](../axiomas.txt#L1365) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 374

```lean
Audit.Transfer.SAT_uniform :
  (∃ a,
      Audit.Transfer.Often fun k =>
        Audit.Transfer.Solves Audit.Transfer.Mode.p (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.SAT a) ↔
    Audit.Machine.P = Audit.Machine.NP
```

**Citas directas** [`Cook.ordinary_iff_sat`](Cook.md#auditcookordinary_iff_sat) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches) · [`Transfer.uniform_iff`](Transfer.md#audittransferuniform_iff)

### `Audit.Transfer.TQBF_uniform`

[Prueba](../../Audit/Transfer/Program.lean#L120) · [Axiomas](../axiomas.txt#L1366) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 394

```lean
Audit.Transfer.TQBF_uniform :
  (∃ a,
      Audit.Transfer.Often fun k =>
        Audit.Transfer.Solves Audit.Transfer.Mode.p (Audit.Transfer.tail Audit.QBF.A k) Audit.QBF.TQBF a) ↔
    Audit.Article.ordinaryConclusion
```

**Citas directas** [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches) · [`Transfer.uniform_iff`](Transfer.md#audittransferuniform_iff)

### `Audit.Transfer.finite_A_criteria`

[Prueba](../../Audit/Transfer/Program.lean#L124) · [Axiomas](../axiomas.txt#L1367) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 452

```lean
Audit.Transfer.finite_A_criteria :
  (Audit.Transfer.FiniteCandidates Audit.Transfer.Mode.p (Audit.Transfer.tail Audit.QBF.A) Audit.QBF.SAT ↔
      Audit.Machine.P = Audit.Machine.NP) ∧
    (Audit.Transfer.FiniteCandidates Audit.Transfer.Mode.p (Audit.Transfer.tail Audit.QBF.A)
        Audit.QBF.TQBF ↔
      Audit.Article.ordinaryConclusion)
```

**Citas directas** [`Cook.ordinary_iff_sat`](Cook.md#auditcookordinary_iff_sat) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Transfer.finite_candidates_iff`](Transfer.md#audittransferfinite_candidates_iff) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches)

### `Audit.Transfer.modal_A_criteria`

[Prueba](../../Audit/Transfer/Program.lean#L130) · [Axiomas](../axiomas.txt#L1368) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 453

```lean
Audit.Transfer.modal_A_criteria :
  ((∃ a,
        Audit.Modal.Holds Audit.Transfer.nearby Audit.QBF.A
          (Audit.Transfer.robust Audit.Transfer.Mode.p Audit.QBF.SAT a)) ↔
      Audit.Machine.P = Audit.Machine.NP) ∧
    ((∃ a,
        Audit.Modal.Holds Audit.Transfer.nearby Audit.QBF.A
          (Audit.Transfer.robust Audit.Transfer.Mode.p Audit.QBF.TQBF a)) ↔
      Audit.Article.ordinaryConclusion)
```

**Citas directas** [`Cook.ordinary_iff_sat`](Cook.md#auditcookordinary_iff_sat) · [`Results.ordinary_iff_tqbf`](General.md#auditresultsordinary_iff_tqbf) · [`Transfer.modal_erasure_iff`](Transfer.md#audittransfermodal_erasure_iff)

## [Audit/Transfer/Reports.lean](../../Audit/Transfer/Reports.lean)

### `Audit.Transfer.nearby_frame`

[Prueba](../../Audit/Transfer/Reports.lean#L29) · [Axiomas](../axiomas.txt#L1369) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.nearby_frame : Audit.Modal.EquivalenceFrame Audit.Transfer.nearby.toFrame
```

**Citas directas** [`Transfer.FiniteChange.refl`](Transfer.md#audittransferfinitechangerefl) · [`Transfer.FiniteChange.symm`](Transfer.md#audittransferfinitechangesymm) · [`Transfer.FiniteChange.trans`](Transfer.md#audittransferfinitechangetrans)

### `Audit.Transfer.observed_value`

[Prueba](../../Audit/Transfer/Reports.lean#L32) · [Axiomas](../axiomas.txt#L1370) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 3

```lean
Audit.Transfer.observed_value (T : Audit.Machine.Oracle) (a : Audit.Transfer.Claim) (k : Nat)
  (h :
    ∀ (U : Audit.Machine.Oracle),
      Audit.Transfer.Agree T U k → (Audit.Transfer.fact T a ↔ Audit.Transfer.fact U a)) :
  Audit.Transfer.nearby.val T a = Audit.Modal.Value.classical (Audit.Transfer.fact T a)
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Transfer.Near.of_center`](Transfer.md#audittransfernearof_center)

### `Audit.Transfer.answer_value`

[Prueba](../../Audit/Transfer/Reports.lean#L49) · [Axiomas](../axiomas.txt#L1371) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 4

```lean
Audit.Transfer.answer_value (T : Audit.Machine.Oracle) (w : Audit.Machine.Word) :
  Audit.Transfer.nearby.val T (Audit.Transfer.Claim.answer w) =
    Audit.Modal.Value.classical (T w = Bool.true)
```

**Citas directas** [`Transfer.observed_value`](Transfer.md#audittransferobserved_value)

### `Audit.Transfer.check_value`

[Prueba](../../Audit/Transfer/Reports.lean#L55) · [Axiomas](../axiomas.txt#L1372) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Transfer.check_value (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode) (L : Audit.Machine.Language)
  (a : Audit.Separation.Plan) (w : Audit.Machine.Word) :
  Audit.Transfer.nearby.val T (Audit.Transfer.Claim.check m L a w) =
    Audit.Modal.Value.classical (Audit.Transfer.Checks m T L a w)
```

**Citas directas** [`Transfer.local_check`](Transfer.md#audittransferlocal_check) · [`Transfer.observed_value`](Transfer.md#audittransferobserved_value)

### `Audit.Transfer.plan_support`

[Prueba](../../Audit/Transfer/Reports.lean#L59) · [Axiomas](../axiomas.txt#L1373) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 17

```lean
Audit.Transfer.plan_support (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) (a : Audit.Separation.Plan) :
  Audit.Modal.Holds Audit.Transfer.nearby T (Audit.Modal.Formula.atom (Audit.Transfer.Claim.plan m L a)) ↔
    Audit.Transfer.Solves m T L a
```

**Citas directas** [`Transfer.solves_near`](Transfer.md#audittransfersolves_near)

### `Audit.Transfer.member_value`

[Prueba](../../Audit/Transfer/Reports.lean#L62) · [Axiomas](../axiomas.txt#L1374) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 229

```lean
Audit.Transfer.member_value (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  Audit.Transfer.nearby.val T (Audit.Transfer.Claim.member m L) =
    { pos := True, neg := ¬Audit.Transfer.classes m Audit.Machine.empty L }
```

**Citas directas** [`Modal.Value.ext`](General.md#auditmodalvalueext) · [`Transfer.near_membership`](Transfer.md#audittransfernear_membership) · [`Transfer.near_nonmembership`](Transfer.md#audittransfernear_nonmembership)

### `Audit.Transfer.equality_value`

[Prueba](../../Audit/Transfer/Reports.lean#L66) · [Axiomas](../axiomas.txt#L1375) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 462

```lean
Audit.Transfer.equality_value (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  Audit.Transfer.nearby.val T (Audit.Transfer.Claim.equality c) = Audit.Modal.Value.both
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Transfer.near_both`](Transfer.md#audittransfernear_both)

### `Audit.Transfer.nearby_nonexplosion`

[Prueba](../../Audit/Transfer/Reports.lean#L69) · [Axiomas](../axiomas.txt#L1376) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 469

```lean
Audit.Transfer.nearby_nonexplosion : Audit.Modal.Paraconsistent (Audit.Modal.ValidIn Audit.Transfer.nearby)
```

**Citas directas** [`Modal.Value.both_iff`](General.md#auditmodalvalueboth_iff) · [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Transfer.answer_value`](Transfer.md#audittransferanswer_value) · [`Transfer.equality_value`](Transfer.md#audittransferequality_value)

### `Audit.Transfer.nearby_genuinely_modal`

[Prueba](../../Audit/Transfer/Reports.lean#L77) · [Axiomas](../axiomas.txt#L1377) · Parámetros externos 0 · De prueba 0 · Teoremas en el cierre 12

```lean
Audit.Transfer.nearby_genuinely_modal :
  Audit.Modal.DistinguishesPossibility (Audit.Modal.ValidIn Audit.Transfer.nearby)
```

**Citas directas** [`Modal.models_cons`](General.md#auditmodalmodels_cons) · [`Modal.models_nil`](General.md#auditmodalmodels_nil) · [`Separation.B_nil`](Separation.md#auditseparationb_nil) · [`Transfer.FiniteChange.symm`](Transfer.md#audittransferfinitechangesymm) · [`Transfer.answer_value`](Transfer.md#audittransferanswer_value) · [`Transfer.cut_finite`](Transfer.md#audittransfercut_finite)

### `Audit.Transfer.robust_spec`

[Prueba](../../Audit/Transfer/Reports.lean#L93) · [Axiomas](../axiomas.txt#L1378) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 25

```lean
Audit.Transfer.robust_spec (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode) (L : Audit.Machine.Language)
  (a : Audit.Separation.Plan) :
  Audit.Modal.Holds Audit.Transfer.nearby T (Audit.Transfer.robust m L a) ↔
    ∀ (U : Audit.Machine.Oracle), Audit.Transfer.Solves m U L a
```

**Citas directas** [`Modal.holds_box`](General.md#auditmodalholds_box) · [`Transfer.plan_support`](Transfer.md#audittransferplan_support) · [`Transfer.robust_plan`](Transfer.md#audittransferrobust_plan)

### `Audit.Transfer.modal_erasure`

[Prueba](../../Audit/Transfer/Reports.lean#L102) · [Axiomas](../axiomas.txt#L1379) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 30

```lean
Audit.Transfer.modal_erasure (m : Audit.Transfer.Mode) (L : Audit.Machine.Language)
  (a : Audit.Separation.Plan) :
  Audit.Modal.ValidIn Audit.Transfer.nearby [Audit.Transfer.robust m L a]
    (Audit.Modal.Formula.atW Audit.Modal.World.ordinary
      (Audit.Modal.Formula.atom (Audit.Transfer.Claim.plan m L (Audit.Transfer.erase a))))
```

**Citas directas** [`Transfer.erase_correct`](Transfer.md#audittransfererase_correct) · [`Transfer.plan_support`](Transfer.md#audittransferplan_support) · [`Transfer.robust_spec`](Transfer.md#audittransferrobust_spec)

### `Audit.Transfer.modal_erasure_iff`

[Prueba](../../Audit/Transfer/Reports.lean#L108) · [Axiomas](../axiomas.txt#L1380) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 34

```lean
Audit.Transfer.modal_erasure_iff (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (∃ a, Audit.Modal.Holds Audit.Transfer.nearby T (Audit.Transfer.robust m L a)) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness) · [`Transfer.robust_spec`](Transfer.md#audittransferrobust_spec)

### `Audit.Transfer.pointwise_is_weaker`

[Prueba](../../Audit/Transfer/Reports.lean#L117) · [Axiomas](../axiomas.txt#L1381) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 266

```lean
Audit.Transfer.pointwise_is_weaker (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode) :
  Audit.Modal.Holds Audit.Transfer.nearby T
      (Audit.Modal.Formula.atom
          (Audit.Transfer.Claim.member m (Audit.Machine.language Audit.Article.diagonal))).box ∧
    ¬∃ a,
        Audit.Modal.Holds Audit.Transfer.nearby T
          (Audit.Transfer.robust m (Audit.Machine.language Audit.Article.diagonal) a)
```

**Citas directas** [`Transfer.diagonal_outside`](Transfer.md#audittransferdiagonal_outside) · [`Transfer.modal_erasure_iff`](Transfer.md#audittransfermodal_erasure_iff) · [`Transfer.near_membership`](Transfer.md#audittransfernear_membership)

## [Audit/Transfer/Robust.lean](../../Audit/Transfer/Robust.lean)

### `Audit.Transfer.robust_plan`

[Prueba](../../Audit/Transfer/Robust.lean#L13) · [Axiomas](../axiomas.txt#L1382) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 22

```lean
Audit.Transfer.robust_plan {m : Audit.Transfer.Mode} {T : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {a : Audit.Separation.Plan} :
  (∀ (U : Audit.Machine.Oracle), Audit.Transfer.FiniteChange T U → Audit.Transfer.Solves m U L a) ↔
    ∀ (U : Audit.Machine.Oracle), Audit.Transfer.Solves m U L a
```

**Citas directas** [`Transfer.FiniteChange.symm`](Transfer.md#audittransferfinitechangesymm) · [`Transfer.Near.mono`](Transfer.md#audittransfernearmono) · [`Transfer.dense_orbit`](Transfer.md#audittransferdense_orbit) · [`Transfer.solves_near`](Transfer.md#audittransfersolves_near)

### `Audit.Transfer.robust_witness`

[Prueba](../../Audit/Transfer/Robust.lean#L21) · [Axiomas](../axiomas.txt#L1383) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 31

```lean
Audit.Transfer.robust_witness (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (∃ a, ∀ (U : Audit.Machine.Oracle), Audit.Transfer.FiniteChange T U → Audit.Transfer.Solves m U L a) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness) · [`Transfer.robust_plan`](Transfer.md#audittransferrobust_plan)

### `Audit.Transfer.pointwise_witness`

[Prueba](../../Audit/Transfer/Robust.lean#L30) · [Axiomas](../axiomas.txt#L1384) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 210

```lean
Audit.Transfer.pointwise_witness (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (∀ (U : Audit.Machine.Oracle), Audit.Transfer.FiniteChange T U → ∃ a, Audit.Transfer.Solves m U L a) ↔
    Audit.Transfer.classes m T L
```

**Citas directas** [`Transfer.FiniteChange.classes`](Transfer.md#audittransferfinitechangeclasses) · [`Transfer.FiniteChange.refl`](Transfer.md#audittransferfinitechangerefl) · [`Transfer.SameClasses.membership`](Transfer.md#audittransfersameclassesmembership) · [`Transfer.membership`](Transfer.md#audittransfermembership)

### `Audit.Transfer.robust_finite`

[Prueba](../../Audit/Transfer/Robust.lean#L38) · [Axiomas](../axiomas.txt#L1385) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 43

```lean
Audit.Transfer.robust_finite (T : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (∃ xs,
      ∀ (U : Audit.Machine.Oracle),
        Audit.Transfer.FiniteChange T U → ∃ a, a ∈ xs ∧ Audit.Transfer.Solves m U L a) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.FiniteChange.symm`](Transfer.md#audittransferfinitechangesymm) · [`Transfer.finite_candidates_iff`](Transfer.md#audittransferfinite_candidates_iff) · [`Transfer.robust_witness`](Transfer.md#audittransferrobust_witness) · [`Transfer.splice_finite`](Transfer.md#audittransfersplice_finite) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches)

### `Audit.Transfer.strict_order`

[Prueba](../../Audit/Transfer/Robust.lean#L51) · [Axiomas](../axiomas.txt#L1386) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 272

```lean
Audit.Transfer.strict_order (m : Audit.Transfer.Mode) :
  (∀ (U : Audit.Machine.Oracle),
      Audit.Transfer.FiniteChange Audit.Article.diagonal U →
        ∃ a, Audit.Transfer.Solves m U (Audit.Machine.language Audit.Article.diagonal) a) ∧
    ¬∃ xs,
        ∀ (U : Audit.Machine.Oracle),
          Audit.Transfer.FiniteChange Audit.Article.diagonal U →
            ∃ a, a ∈ xs ∧ Audit.Transfer.Solves m U (Audit.Machine.language Audit.Article.diagonal) a
```

**Citas directas** [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Transfer.diagonal_outside`](Transfer.md#audittransferdiagonal_outside) · [`Transfer.pointwise_witness`](Transfer.md#audittransferpointwise_witness) · [`Transfer.robust_finite`](Transfer.md#audittransferrobust_finite) · [`Transfer.time_in`](Transfer.md#audittransfertime_in)

### `Audit.Transfer.delete_finite`

[Prueba](../../Audit/Transfer/Robust.lean#L63) · [Axiomas](../axiomas.txt#L1387) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 5

```lean
Audit.Transfer.delete_finite (O : Audit.Machine.Oracle) (xs : List Audit.Machine.Word) :
  Audit.Transfer.FiniteChange O (Audit.Transfer.deleteFrom O xs)
```

**Citas directas** [`Transfer.finite_iff_table`](Transfer.md#audittransferfinite_iff_table)

### `Audit.Transfer.delete_table`

[Prueba](../../Audit/Transfer/Robust.lean#L66) · [Axiomas](../axiomas.txt#L1388) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.delete_table (O : Audit.Machine.Oracle) (k : Nat) :
  Audit.Transfer.deleteFrom O (Audit.Transfer.table k) = Audit.Transfer.tail O k
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.deletion_test`

[Prueba](../../Audit/Transfer/Robust.lean#L70) · [Axiomas](../axiomas.txt#L1389) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 38

```lean
Audit.Transfer.deletion_test (O : Audit.Machine.Oracle) (m : Audit.Transfer.Mode)
  (L : Audit.Machine.Language) :
  (∃ xs,
      ∀ (qs : List Audit.Machine.Word),
        ∃ a, a ∈ xs ∧ Audit.Transfer.Solves m (Audit.Transfer.deleteFrom O qs) L a) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.delete_table`](Transfer.md#audittransferdelete_table) · [`Transfer.finite_candidates_iff`](Transfer.md#audittransferfinite_candidates_iff) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness) · [`Transfer.tail_approaches`](Transfer.md#audittransfertail_approaches)

### `Audit.Transfer.comparison_inclusion`

[Prueba](../../Audit/Transfer/Robust.lean#L89) · [Axiomas](../axiomas.txt#L1390) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 18

```lean
Audit.Transfer.comparison_inclusion (O : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  Audit.Article.comparisonAt O c ↔
    Audit.Machine.Included (Audit.Transfer.classes (Audit.Transfer.target c) O) (Audit.Machine.PWith O)
```

**Citas directas** [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Transfer.time_in`](Transfer.md#audittransfertime_in)

### `Audit.Transfer.stable_inclusion`

[Prueba](../../Audit/Transfer/Robust.lean#L97) · [Axiomas](../axiomas.txt#L1391) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 227

```lean
Audit.Transfer.stable_inclusion (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  (Audit.Transfer.Interior T fun U =>
      Audit.Machine.Included (Audit.Transfer.classes (Audit.Transfer.target c) Audit.Machine.empty)
        (Audit.Machine.PWith U)) ↔
    Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Transfer.comparison_inclusion`](Transfer.md#audittransfercomparison_inclusion) · [`Transfer.interior_inclusion`](Transfer.md#audittransferinterior_inclusion)

### `Audit.Transfer.uniform_comparison`

[Prueba](../../Audit/Transfer/Robust.lean#L102) · [Axiomas](../axiomas.txt#L1392) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 44

```lean
Audit.Transfer.uniform_comparison (T : Audit.Machine.Oracle) (c : Audit.Argument.Comparison) :
  (∀ (L : Audit.Machine.Language),
      Audit.Transfer.classes (Audit.Transfer.target c) Audit.Machine.empty L →
        ∃ a,
          ∀ (U : Audit.Machine.Oracle),
            Audit.Transfer.FiniteChange T U → Audit.Transfer.Solves Audit.Transfer.Mode.p U L a) ↔
    Audit.Article.comparisonAt Audit.Machine.empty c
```

**Citas directas** [`Transfer.comparison_inclusion`](Transfer.md#audittransfercomparison_inclusion) · [`Transfer.robust_witness`](Transfer.md#audittransferrobust_witness)

### `Audit.Transfer.pointwise_A`

[Prueba](../../Audit/Transfer/Robust.lean#L111) · [Axiomas](../axiomas.txt#L1393) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 411

```lean
Audit.Transfer.pointwise_A (c : Audit.Argument.Comparison) (L : Audit.Machine.Language)
  (hL : Audit.Transfer.classes (Audit.Transfer.target c) Audit.Machine.empty L) (U : Audit.Machine.Oracle) :
  Audit.Transfer.FiniteChange Audit.QBF.A U → ∃ a, Audit.Transfer.Solves Audit.Transfer.Mode.p U L a
```

**Citas directas** [`Results.hardness_direction`](General.md#auditresultshardness_direction) · [`Transfer.in_space`](Transfer.md#audittransferin_space) · [`Transfer.pointwise_witness`](Transfer.md#audittransferpointwise_witness)

## [Audit/Transfer/Substitute.lean](../../Audit/Transfer/Substitute.lean)

### `Audit.Transfer.pad_length`

[Prueba](../../Audit/Transfer/Substitute.lean#L18) · [Axiomas](../axiomas.txt#L1394) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.pad_length (p : Audit.Machine.Poly) (x : Audit.Machine.Word) :
  p.eval (List.length x) ≤ List.length (Audit.Transfer.pad p x)
```

**Citas directas** [`Compiler.pack_length`](Compiler.md#auditcompilerpack_length)

### `Audit.Transfer.can_pad`

[Prueba](../../Audit/Transfer/Substitute.lean#L22) · [Axiomas](../axiomas.txt#L1395) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 100

```lean
Audit.Transfer.can_pad {R : Audit.Machine.Oracle} (p : Audit.Machine.Poly) :
  Audit.Compiler.Can Audit.Compiler.Resource.time R (Audit.Transfer.pad p)
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.replicate`](Compiler.md#auditcompilercanreplicate) · [`Compiler.can_bits`](Compiler.md#auditcompilercan_bits) · [`Compiler.can_id`](Compiler.md#auditcompilercan_id) · [`Compiler.can_length`](Compiler.md#auditcompilercan_length)

### `Audit.Transfer.unpad_pad`

[Prueba](../../Audit/Transfer/Substitute.lean#L27) · [Axiomas](../axiomas.txt#L1396) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.unpad_pad (p : Audit.Machine.Poly) (x : Audit.Machine.Word) :
  Audit.Transfer.unpad (Audit.Transfer.pad p x) = x
```

**Citas directas** [`QBF.strip_pack`](QBF.md#auditqbfstrip_pack)

### `Audit.Transfer.can_unpad`

[Prueba](../../Audit/Transfer/Substitute.lean#L31) · [Axiomas](../axiomas.txt#L1397) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 91

```lean
Audit.Transfer.can_unpad {R : Audit.Machine.Oracle} :
  Audit.Compiler.Can Audit.Compiler.Resource.time R Audit.Transfer.unpad
```

**Citas directas** [`Compiler.Can.fst`](Compiler.md#auditcompilercanfst) · [`Compiler.Can.tail`](Compiler.md#auditcompilercantail) · [`QBF.can_strip`](QBF.md#auditqbfcan_strip)

### `Audit.Transfer.long_paths`

[Prueba](../../Audit/Transfer/Substitute.lean#L33) · [Axiomas](../axiomas.txt#L1398) · Parámetros externos 6 · De prueba 1 · Teoremas en el cierre 5

```lean
Audit.Transfer.long_paths (M : Audit.Machine.Program) (O : Audit.Machine.Oracle) (x : Audit.Machine.Word)
  {n m : Nat} (h : n ≤ m) :
  (∃ w,
      List.length w = m ∧
        (Audit.Machine.run M O (Audit.Compiler.pathOf w) (Audit.Machine.start x) n).out =
          Option.some Bool.true) ↔
    ∃ f, (Audit.Machine.run M O f (Audit.Machine.start x) n).out = Option.some Bool.true
```

**Citas directas** [`Compiler.pathPrefix_length`](Compiler.md#auditcompilerpathprefix_length) · [`Compiler.prefix_agrees`](Compiler.md#auditcompilerprefix_agrees) · [`Compiler.run_paths`](Compiler.md#auditcompilerrun_paths)

### `Audit.Transfer.simulate_NTime`

[Prueba](../../Audit/Transfer/Substitute.lean#L44) · [Axiomas](../axiomas.txt#L1399) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 174

```lean
Audit.Transfer.simulate_NTime {O R : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {p : Audit.Machine.Poly} {L : Audit.Machine.Language}
  (hO : Audit.Compiler.Can Audit.Compiler.Resource.time R O) (h : Audit.Machine.NTime O L M p) :
  Audit.Machine.NPWith R L
```

**Citas directas** [`Compiler.Can.comp`](Compiler.md#auditcompilercancomp) · [`Compiler.Can.evalPoly`](Compiler.md#auditcompilercanevalpoly) · [`Compiler.Can.length`](Compiler.md#auditcompilercanlength) · [`Compiler.Can.pair`](Compiler.md#auditcompilercanpair) · [`Compiler.Can.result`](Compiler.md#auditcompilercanresult) · [`Compiler.bool_out`](Compiler.md#auditcompilerbool_out) · [`Compiler.can_fst`](Compiler.md#auditcompilercan_fst) · [`Compiler.can_simulatePath_using`](Compiler.md#auditcompilercan_simulatepath_using) · [`Compiler.can_snd`](Compiler.md#auditcompilercan_snd) · [`Cook.certificate_NP`](Cook.md#auditcookcertificate_np) · [`Transfer.can_pad`](Transfer.md#audittransfercan_pad) · [`Transfer.can_unpad`](Transfer.md#audittransfercan_unpad) · [`Transfer.long_paths`](Transfer.md#audittransferlong_paths) · [`Transfer.pad_length`](Transfer.md#audittransferpad_length) · [`Transfer.preimage_NP`](Transfer.md#audittransferpreimage_np) · [`Transfer.unpad_pad`](Transfer.md#audittransferunpad_pad)

### `Audit.Transfer.substitute_NP`

[Prueba](../../Audit/Transfer/Substitute.lean#L59) · [Axiomas](../axiomas.txt#L1400) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 180

```lean
Audit.Transfer.substitute_NP {O R : Audit.Machine.Oracle}
  (h : Audit.Machine.PWith R (Audit.Machine.language O)) :
  Audit.Machine.Included (Audit.Machine.NPWith O) (Audit.Machine.NPWith R)
```

**Citas directas** [`Compiler.can_oracle_of_time`](Compiler.md#auditcompilercan_oracle_of_time) · [`Transfer.simulate_NTime`](Transfer.md#audittransfersimulate_ntime)

### `Audit.Transfer.oracle_NP_eq`

[Prueba](../../Audit/Transfer/Substitute.lean#L63) · [Axiomas](../axiomas.txt#L1401) · Parámetros externos 2 · De prueba 1 · Teoremas en el cierre 187

```lean
Audit.Transfer.oracle_NP_eq {O : Audit.Machine.Oracle} (h : Audit.Machine.P (Audit.Machine.language O)) :
  Audit.Machine.NPWith O = Audit.Machine.NP
```

**Citas directas** [`Machine.NP_lift`](General.md#auditmachinenp_lift) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Transfer.substitute_NP`](Transfer.md#audittransfersubstitute_np)

### `Audit.Transfer.SameClasses.refl`

[Prueba](../../Audit/Transfer/Substitute.lean#L74) · [Axiomas](../axiomas.txt#L1402) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.SameClasses.refl (O : Audit.Machine.Oracle) : Audit.Transfer.SameClasses O O
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.SameClasses.symm`

[Prueba](../../Audit/Transfer/Substitute.lean#L76) · [Axiomas](../axiomas.txt#L1403) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 0

```lean
Audit.Transfer.SameClasses.symm {O R : Audit.Machine.Oracle} (h : Audit.Transfer.SameClasses O R) :
  Audit.Transfer.SameClasses R O
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.SameClasses.trans`

[Prueba](../../Audit/Transfer/Substitute.lean#L79) · [Axiomas](../axiomas.txt#L1404) · Parámetros externos 5 · De prueba 2 · Teoremas en el cierre 0

```lean
Audit.Transfer.SameClasses.trans {O R T : Audit.Machine.Oracle} (h : Audit.Transfer.SameClasses O R)
  (g : Audit.Transfer.SameClasses R T) : Audit.Transfer.SameClasses O T
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.sameClasses_iff`

[Prueba](../../Audit/Transfer/Substitute.lean#L83) · [Axiomas](../axiomas.txt#L1405) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 198

```lean
Audit.Transfer.sameClasses_iff {O R : Audit.Machine.Oracle} :
  Audit.Transfer.SameClasses O R ↔
    Audit.Machine.PWith R (Audit.Machine.language O) ∧ Audit.Machine.PWith O (Audit.Machine.language R)
```

**Citas directas** [`Compiler.substitute_space`](Compiler.md#auditcompilersubstitute_space) · [`Compiler.substitute_time`](Compiler.md#auditcompilersubstitute_time) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.included_antisymm`](General.md#auditmachineincluded_antisymm) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Transfer.substitute_NP`](Transfer.md#audittransfersubstitute_np)

### `Audit.Transfer.same_zero_iff`

[Prueba](../../Audit/Transfer/Substitute.lean#L94) · [Axiomas](../axiomas.txt#L1406) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 208

```lean
Audit.Transfer.same_zero_iff (O : Audit.Machine.Oracle) :
  Audit.Machine.PWith O = Audit.Machine.P ∧
      Audit.Machine.NPWith O = Audit.Machine.NP ∧ Audit.Machine.PSPACEWith O = Audit.Machine.PSPACE ↔
    Audit.Machine.P (Audit.Machine.language O)
```

**Citas directas** [`Compiler.oracle_space_eq`](Compiler.md#auditcompileroracle_space_eq) · [`Compiler.oracle_time_eq`](Compiler.md#auditcompileroracle_time_eq) · [`Machine.P_subset_PSPACE`](General.md#auditmachinep_subset_pspace) · [`Machine.oracle_in_P`](General.md#auditmachineoracle_in_p) · [`Transfer.oracle_NP_eq`](Transfer.md#audittransferoracle_np_eq)

## [Audit/Transfer/Transcript.lean](../../Audit/Transfer/Transcript.lean)

### `Audit.Transfer.Transcript.play_first`

[Prueba](../../Audit/Transfer/Transcript.lean#L38) · [Axiomas](../axiomas.txt#L1407) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.Transcript.play_first {M : Audit.Machine.Program} {p : Audit.Transfer.Transcript.Clocks}
  {v : Audit.Transfer.Transcript.Tests} (s : Audit.Transfer.Transcript.State) (t : Nat) :
  Audit.Transfer.Transcript.play M p v s (t + 1) =
    Audit.Transfer.Transcript.play M p v (Audit.Transfer.Transcript.tick M p v s) t
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Transcript.valid_step`

[Prueba](../../Audit/Transfer/Transcript.lean#L44) · [Axiomas](../axiomas.txt#L1408) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Transfer.Transcript.valid_step {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {p : Audit.Transfer.Transcript.Clocks} {v : Audit.Transfer.Transcript.Tests}
  (h : Audit.Transfer.Transcript.Correct O p v) {s : Audit.Transfer.Transcript.State}
  (hs : Audit.Transfer.Transcript.valid p v s = Bool.true) :
  s.snd.snd = Bool.true ∧
    Audit.Machine.step M (fun x => Audit.Transfer.Transcript.bit s) (Audit.Transfer.Transcript.coin s)
        s.fst =
      Audit.Machine.step M O (Audit.Transfer.Transcript.coin s) s.fst
```

**Citas directas** [`Separation.step_agrees`](Separation.md#auditseparationstep_agrees)

### `Audit.Transfer.Transcript.sound`

[Prueba](../../Audit/Transfer/Transcript.lean#L50) · [Axiomas](../axiomas.txt#L1409) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 3

```lean
Audit.Transfer.Transcript.sound {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {p : Audit.Transfer.Transcript.Clocks} {v : Audit.Transfer.Transcript.Tests}
  (h : Audit.Transfer.Transcript.Correct O p v) (s : Audit.Transfer.Transcript.State) (t : Nat)
  (hs : (Audit.Transfer.Transcript.play M p v s t).snd.snd = Bool.true) :
  s.snd.snd = Bool.true ∧
    ∃ r, (Audit.Transfer.Transcript.play M p v s t).fst = Audit.Machine.run M O r s.fst t
```

**Citas directas** [`Transfer.Transcript.play_first`](Transfer.md#audittransfertranscriptplay_first) · [`Transfer.Transcript.valid_step`](Transfer.md#audittransfertranscriptvalid_step)

### `Audit.Transfer.Transcript.block_bound`

[Prueba](../../Audit/Transfer/Transcript.lean#L68) · [Axiomas](../axiomas.txt#L1410) · Parámetros externos 5 · De prueba 1 · Teoremas en el cierre 1

```lean
Audit.Transfer.Transcript.block_bound (p : Audit.Transfer.Transcript.Clocks) {m n : Nat} (b : Bool)
  (h : m ≤ n) : (p b).eval m + 2 ≤ Audit.Transfer.Transcript.block p n
```

**Citas directas** [`Machine.Poly.mono`](Compiler.md#auditmachinepolymono)

### `Audit.Transfer.Transcript.tick_good`

[Prueba](../../Audit/Transfer/Transcript.lean#L73) · [Axiomas](../axiomas.txt#L1411) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 1

```lean
Audit.Transfer.Transcript.tick_good {O : Audit.Machine.Oracle} {M : Audit.Machine.Program}
  {p : Audit.Transfer.Transcript.Clocks} {v : Audit.Transfer.Transcript.Tests} (c : Audit.Machine.Config)
  (b : Bool) (y : Audit.Machine.Word) (hy : List.length y = (p (O c.x)).eval (List.length c.x))
  (he : v (O c.x) (c.x, y) = Bool.true) (w : Audit.Machine.Word) :
  Audit.Transfer.Transcript.tick M p v (c, b :: O c.x :: (y ++ w), Bool.true) =
    (Audit.Machine.step M O b c, w, Bool.true)
```

**Citas directas** [`Separation.step_agrees`](Separation.md#auditseparationstep_agrees)

### `Audit.Transfer.Transcript.complete`

[Prueba](../../Audit/Transfer/Transcript.lean#L83) · [Axiomas](../axiomas.txt#L1412) · Parámetros externos 10 · De prueba 2 · Teoremas en el cierre 7

```lean
Audit.Transfer.Transcript.complete {O : Audit.Machine.Oracle} {p : Audit.Transfer.Transcript.Clocks}
  {v : Audit.Transfer.Transcript.Tests} (h : Audit.Transfer.Transcript.Correct O p v)
  (M : Audit.Machine.Program) (c : Audit.Machine.Config) (r : Audit.Machine.Path) (n t : Nat)
  (hn : Audit.Machine.space c + t ≤ n) :
  ∃ w,
    List.length w ≤ t * Audit.Transfer.Transcript.block p n ∧
      ∀ (z : Audit.Machine.Word),
        Audit.Transfer.Transcript.play M p v (c, w ++ z, Bool.true) t =
          (Audit.Machine.run M O r c t, z, Bool.true)
```

**Citas directas** [`Machine.space_step`](General.md#auditmachinespace_step) · [`Transfer.Transcript.block_bound`](Transfer.md#audittransfertranscriptblock_bound) · [`Transfer.Transcript.play_first`](Transfer.md#audittransfertranscriptplay_first) · [`Transfer.Transcript.tick_good`](Transfer.md#audittransfertranscripttick_good)

## [Audit/Transfer/Witness.lean](../../Audit/Transfer/Witness.lean)

### `Audit.Transfer.solves_p`

[Prueba](../../Audit/Transfer/Witness.lean#L38) · [Axiomas](../axiomas.txt#L1413) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.solves_p {T : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {a : Audit.Separation.Plan} :
  Audit.Transfer.Solves Audit.Transfer.Mode.p T L a ↔ Audit.Machine.DTime T L a.program a.clock
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.solves_np`

[Prueba](../../Audit/Transfer/Witness.lean#L39) · [Axiomas](../axiomas.txt#L1414) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.solves_np {T : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {a : Audit.Separation.Plan} :
  Audit.Transfer.Solves Audit.Transfer.Mode.np T L a ↔ Audit.Machine.NTime T L a.program a.clock
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.solves_pspace`

[Prueba](../../Audit/Transfer/Witness.lean#L40) · [Axiomas](../axiomas.txt#L1415) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.solves_pspace {T : Audit.Machine.Oracle} {L : Audit.Machine.Language}
  {a : Audit.Separation.Plan} :
  Audit.Transfer.Solves Audit.Transfer.Mode.pspace T L a ↔ Audit.Machine.DSpace T L a.program a.clock
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.membership`

[Prueba](../../Audit/Transfer/Witness.lean#L42) · [Axiomas](../axiomas.txt#L1416) · Parámetros externos 3 · De prueba 0 · Teoremas en el cierre 0

```lean
Audit.Transfer.membership (m : Audit.Transfer.Mode) (T : Audit.Machine.Oracle)
  (L : Audit.Machine.Language) : Audit.Transfer.classes m T L ↔ ∃ a, Audit.Transfer.Solves m T L a
```

Sin citas directas a otros teoremas del inventario.

### `Audit.Transfer.Checks.transfer`

[Prueba](../../Audit/Transfer/Witness.lean#L51) · [Axiomas](../axiomas.txt#L1417) · Parámetros externos 8 · De prueba 2 · Teoremas en el cierre 10

```lean
Audit.Transfer.Checks.transfer {T U : Audit.Machine.Oracle} {m : Audit.Transfer.Mode}
  {L : Audit.Machine.Language} {a : Audit.Separation.Plan} {x : Audit.Machine.Word}
  (h : Audit.Transfer.Checks m T L a x) (he : Audit.Transfer.Agree T U (Audit.Transfer.radius a x)) :
  Audit.Transfer.Checks m U L a x
```

**Citas directas** [`Transfer.Agree.mono`](Transfer.md#audittransferagreemono) · [`Transfer.det_agree_space`](Transfer.md#audittransferdet_agree_space) · [`Transfer.run_agree`](Transfer.md#audittransferrun_agree)

### `Audit.Transfer.local_check`

[Prueba](../../Audit/Transfer/Witness.lean#L63) · [Axiomas](../axiomas.txt#L1418) · Parámetros externos 7 · De prueba 1 · Teoremas en el cierre 12

```lean
Audit.Transfer.local_check {T U : Audit.Machine.Oracle} {m : Audit.Transfer.Mode}
  {L : Audit.Machine.Language} {a : Audit.Separation.Plan} {x : Audit.Machine.Word}
  (he : Audit.Transfer.Agree T U (Audit.Transfer.radius a x)) :
  Audit.Transfer.Checks m T L a x ↔ Audit.Transfer.Checks m U L a x
```

**Citas directas** [`Transfer.Agree.symm`](Transfer.md#audittransferagreesymm) · [`Transfer.Checks.transfer`](Transfer.md#audittransfercheckstransfer)

### `Audit.Transfer.check_near`

[Prueba](../../Audit/Transfer/Witness.lean#L69) · [Axiomas](../axiomas.txt#L1419) · Parámetros externos 5 · De prueba 0 · Teoremas en el cierre 14

```lean
Audit.Transfer.check_near {T : Audit.Machine.Oracle} {m : Audit.Transfer.Mode} {L : Audit.Machine.Language}
  {a : Audit.Separation.Plan} {x : Audit.Machine.Word} :
  (Audit.Transfer.Near T fun U => Audit.Transfer.Checks m U L a x) ↔ Audit.Transfer.Checks m T L a x
```

**Citas directas** [`Transfer.Agree.symm`](Transfer.md#audittransferagreesymm) · [`Transfer.Checks.transfer`](Transfer.md#audittransfercheckstransfer) · [`Transfer.Near.of_center`](Transfer.md#audittransfernearof_center)

### `Audit.Transfer.solves_near`

[Prueba](../../Audit/Transfer/Witness.lean#L77) · [Axiomas](../axiomas.txt#L1420) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 16

```lean
Audit.Transfer.solves_near {T : Audit.Machine.Oracle} {m : Audit.Transfer.Mode} {L : Audit.Machine.Language}
  {a : Audit.Separation.Plan} :
  (Audit.Transfer.Near T fun U => Audit.Transfer.Solves m U L a) ↔ Audit.Transfer.Solves m T L a
```

**Citas directas** [`Transfer.Near.mono`](Transfer.md#audittransfernearmono) · [`Transfer.Near.of_center`](Transfer.md#audittransfernearof_center) · [`Transfer.check_near`](Transfer.md#audittransfercheck_near)

### `Audit.Transfer.fixed_limit`

[Prueba](../../Audit/Transfer/Witness.lean#L83) · [Axiomas](../axiomas.txt#L1421) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 18

```lean
Audit.Transfer.fixed_limit {T : Audit.Machine.Oracle} {s : Nat → Audit.Machine.Oracle}
  {m : Audit.Transfer.Mode} {L : Audit.Machine.Language} {a : Audit.Separation.Plan}
  (hs : Audit.Transfer.Approaches s T)
  (h : Audit.Transfer.Often fun i => Audit.Transfer.Solves m (s i) L a) : Audit.Transfer.Solves m T L a
```

**Citas directas** [`Transfer.Near.of_often`](Transfer.md#audittransfernearof_often) · [`Transfer.solves_near`](Transfer.md#audittransfersolves_near)

### `Audit.Transfer.inputwise_limit`

[Prueba](../../Audit/Transfer/Witness.lean#L88) · [Axiomas](../axiomas.txt#L1422) · Parámetros externos 7 · De prueba 2 · Teoremas en el cierre 16

```lean
Audit.Transfer.inputwise_limit {T : Audit.Machine.Oracle} {s : Nat → Audit.Machine.Oracle}
  {m : Audit.Transfer.Mode} {L : Audit.Machine.Language} {a : Audit.Separation.Plan}
  (hs : Audit.Transfer.Approaches s T)
  (h : ∀ (x : Audit.Machine.Word), Audit.Transfer.Often fun i => Audit.Transfer.Checks m (s i) L a x) :
  Audit.Transfer.Solves m T L a
```

**Citas directas** [`Transfer.Near.of_often`](Transfer.md#audittransfernearof_often) · [`Transfer.check_near`](Transfer.md#audittransfercheck_near)

### `Audit.Transfer.erase_pure`

[Prueba](../../Audit/Transfer/Witness.lean#L94) · [Axiomas](../axiomas.txt#L1423) · Parámetros externos 1 · De prueba 0 · Teoremas en el cierre 1

```lean
Audit.Transfer.erase_pure (a : Audit.Separation.Plan) :
  Audit.Machine.noOracle (Audit.Transfer.erase a).program
```

**Citas directas** [`Machine.withoutQueries_pure`](General.md#auditmachinewithoutqueries_pure)

### `Audit.Transfer.erase_correct`

[Prueba](../../Audit/Transfer/Witness.lean#L96) · [Axiomas](../axiomas.txt#L1424) · Parámetros externos 4 · De prueba 0 · Teoremas en el cierre 3

```lean
Audit.Transfer.erase_correct (m : Audit.Transfer.Mode) (T : Audit.Machine.Oracle)
  (L : Audit.Machine.Language) (a : Audit.Separation.Plan) :
  Audit.Transfer.Solves m T L (Audit.Transfer.erase a) ↔ Audit.Transfer.Solves m Audit.Machine.empty L a
```

**Citas directas** [`Machine.run_withoutQueries`](General.md#auditmachinerun_withoutqueries)

### `Audit.Transfer.pure_witness`

[Prueba](../../Audit/Transfer/Witness.lean#L100) · [Axiomas](../axiomas.txt#L1425) · Parámetros externos 3 · De prueba 1 · Teoremas en el cierre 7

```lean
Audit.Transfer.pure_witness {m : Audit.Transfer.Mode} {L : Audit.Machine.Language}
  (h : Audit.Transfer.classes m Audit.Machine.empty L) :
  ∃ a, Audit.Machine.noOracle a.program ∧ ∀ (U : Audit.Machine.Oracle), Audit.Transfer.Solves m U L a
```

**Citas directas** [`Transfer.erase_correct`](Transfer.md#audittransfererase_correct) · [`Transfer.erase_pure`](Transfer.md#audittransfererase_pure) · [`Transfer.membership`](Transfer.md#audittransfermembership)

### `Audit.Transfer.zero_limit`

[Prueba](../../Audit/Transfer/Witness.lean#L107) · [Axiomas](../axiomas.txt#L1426) · Parámetros externos 6 · De prueba 2 · Teoremas en el cierre 25

```lean
Audit.Transfer.zero_limit {s : Nat → Audit.Machine.Oracle} {m : Audit.Transfer.Mode}
  {L : Audit.Machine.Language} {a : Audit.Separation.Plan}
  (hs : Audit.Transfer.Approaches s Audit.Machine.empty)
  (h : Audit.Transfer.Often fun i => Audit.Transfer.Solves m (s i) L a) :
  Audit.Machine.noOracle (Audit.Transfer.erase a).program ∧
    Audit.Transfer.Solves m Audit.Machine.empty L (Audit.Transfer.erase a)
```

**Citas directas** [`Transfer.erase_correct`](Transfer.md#audittransfererase_correct) · [`Transfer.erase_pure`](Transfer.md#audittransfererase_pure) · [`Transfer.fixed_limit`](Transfer.md#audittransferfixed_limit)

### `Audit.Transfer.uniform_iff`

[Prueba](../../Audit/Transfer/Witness.lean#L112) · [Axiomas](../axiomas.txt#L1427) · Parámetros externos 4 · De prueba 1 · Teoremas en el cierre 27

```lean
Audit.Transfer.uniform_iff {s : Nat → Audit.Machine.Oracle} {m : Audit.Transfer.Mode}
  {L : Audit.Machine.Language} (hs : Audit.Transfer.Approaches s Audit.Machine.empty) :
  (∃ a, Audit.Transfer.Often fun i => Audit.Transfer.Solves m (s i) L a) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.fixed_limit`](Transfer.md#audittransferfixed_limit) · [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness)

### `Audit.Transfer.intersection_iff`

[Prueba](../../Audit/Transfer/Witness.lean#L121) · [Axiomas](../axiomas.txt#L1428) · Parámetros externos 2 · De prueba 0 · Teoremas en el cierre 8

```lean
Audit.Transfer.intersection_iff (m : Audit.Transfer.Mode) (L : Audit.Machine.Language) :
  (∀ (U : Audit.Machine.Oracle), Audit.Transfer.classes m U L) ↔
    Audit.Transfer.classes m Audit.Machine.empty L
```

**Citas directas** [`Transfer.membership`](Transfer.md#audittransfermembership) · [`Transfer.pure_witness`](Transfer.md#audittransferpure_witness)
