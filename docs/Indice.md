# Índice de teoremas

Cada uno de los 2342 nombres enlaza con su declaración. Las columnas siguientes llevan al tipo con sus dependencias y al informe de axiomas.

Las primeras entradas corresponden a los enunciados con `theorem` o `lemma`. Las [declaraciones complementarias](firmas/Complementos.md) incluyen las proyecciones de prueba y los resultados locales que Lean registra con ubicación propia.

**P** equivale a `propext` | **C** equivale a `Classical.choice` | **Q** equivale a `Quot.sound` | **∅** indica que no usa axiomas.

[Reducción principal](../Audit/Reduction/Main.lean) · [Dependencias](Dependencias.md) · [Dictamen](../Audit/Verdict.lean) · [Auditoría](Auditoria.md) · [Reproducción](Verificacion.md) · [Consultas de Lean](../Axioms.lean)

## [Audit/Arbitrary.lean](../Audit/Arbitrary.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Arbitrary.designated_context`](../Audit/Arbitrary.lean#L41) | [Firma](firmas/General.md#auditarbitrarydesignated_context) | [P C Q](axiomas.txt#L1) |
| [`Audit.Arbitrary.sound_result`](../Audit/Arbitrary.lean#L49) | [Firma](firmas/General.md#auditarbitrarysound_result) | [P C Q](axiomas.txt#L2) |
| [`Audit.Arbitrary.instance_nonexplosive`](../Audit/Arbitrary.lean#L69) | [Firma](firmas/General.md#auditarbitraryinstance_nonexplosive) | [∅](axiomas.txt#L3) |
| [`Audit.Arbitrary.unknown_exists`](../Audit/Arbitrary.lean#L74) | [Firma](firmas/General.md#auditarbitraryunknown_exists) | [P Q](axiomas.txt#L4) |
| [`Audit.Arbitrary.instance_reading`](../Audit/Arbitrary.lean#L78) | [Firma](firmas/General.md#auditarbitraryinstance_reading) | [P C Q](axiomas.txt#L5) |
| [`Audit.Arbitrary.unknown_iff`](../Audit/Arbitrary.lean#L90) | [Firma](firmas/General.md#auditarbitraryunknown_iff) | [P C Q](axiomas.txt#L6) |
| [`Audit.Arbitrary.unknown_iff_tqbf`](../Audit/Arbitrary.lean#L98) | [Firma](firmas/General.md#auditarbitraryunknown_iff_tqbf) | [P C Q](axiomas.txt#L7) |

## [Audit/Argument.lean](../Audit/Argument.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Argument.triangle_universal`](../Audit/Argument.lean#L34) | [Firma](firmas/General.md#auditargumenttriangle_universal) | [∅](axiomas.txt#L8) |
| [`Audit.Argument.three_distinct`](../Audit/Argument.lean#L35) | [Firma](firmas/General.md#auditargumentthree_distinct) | [∅](axiomas.txt#L9) |
| [`Audit.Argument.choose_A`](../Audit/Argument.lean#L47) | [Firma](firmas/General.md#auditargumentchoose_a) | [∅](axiomas.txt#L10) |
| [`Audit.Argument.choose_B`](../Audit/Argument.lean#L48) | [Firma](firmas/General.md#auditargumentchoose_b) | [∅](axiomas.txt#L11) |
| [`Audit.Argument.choose_equality`](../Audit/Argument.lean#L50) | [Firma](firmas/General.md#auditargumentchoose_equality) | [∅](axiomas.txt#L12) |
| [`Audit.Argument.free_ground`](../Audit/Argument.lean#L55) | [Firma](firmas/General.md#auditargumentfree_ground) | [∅](axiomas.txt#L13) |
| [`Audit.Argument.counter_bivalent`](../Audit/Argument.lean#L62) | [Firma](firmas/General.md#auditargumentcounter_bivalent) | [P](axiomas.txt#L14) |
| [`Audit.Argument.coexistence`](../Audit/Argument.lean#L66) | [Firma](firmas/General.md#auditargumentcoexistence) | [P C Q](axiomas.txt#L15) |
| [`Audit.Argument.possibilities`](../Audit/Argument.lean#L72) | [Firma](firmas/General.md#auditargumentpossibilities) | [∅](axiomas.txt#L16) |
| [`Audit.Argument.first_step_fails`](../Audit/Argument.lean#L82) | [Firma](firmas/General.md#auditargumentfirst_step_fails) | [P C Q](axiomas.txt#L17) |
| [`Audit.Argument.conclusion_fails`](../Audit/Argument.lean#L85) | [Firma](firmas/General.md#auditargumentconclusion_fails) | [P C Q](axiomas.txt#L18) |
| [`Audit.Argument.joint_conclusion_fails`](../Audit/Argument.lean#L88) | [Firma](firmas/General.md#auditargumentjoint_conclusion_fails) | [P C Q](axiomas.txt#L19) |
| [`Audit.Argument.equivalence_fails`](../Audit/Argument.lean#L91) | [Firma](firmas/General.md#auditargumentequivalence_fails) | [P C Q](axiomas.txt#L20) |
| [`Audit.Argument.material_equivalence_fails`](../Audit/Argument.lean#L95) | [Firma](firmas/General.md#auditargumentmaterial_equivalence_fails) | [P C Q](axiomas.txt#L21) |
| [`Audit.Argument.even_with_contradiction`](../Audit/Argument.lean#L101) | [Firma](firmas/General.md#auditargumenteven_with_contradiction) | [∅](axiomas.txt#L22) |
| [`Audit.Argument.no_negative_transfer`](../Audit/Argument.lean#L106) | [Firma](firmas/General.md#auditargumentno_negative_transfer) | [∅](axiomas.txt#L23) |
| [`Audit.Argument.strong_counter`](../Audit/Argument.lean#L115) | [Firma](firmas/General.md#auditargumentstrong_counter) | [∅](axiomas.txt#L24) |
| [`Audit.Argument.strong_failure`](../Audit/Argument.lean#L128) | [Firma](firmas/General.md#auditargumentstrong_failure) | [∅](axiomas.txt#L25) |

## [Audit/Article.lean](../Audit/Article.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Article.concrete_bivalent`](../Audit/Article.lean#L27) | [Firma](firmas/General.md#auditarticleconcrete_bivalent) | [P C Q](axiomas.txt#L26) |
| [`Audit.Article.concrete_universal`](../Audit/Article.lean#L28) | [Firma](firmas/General.md#auditarticleconcrete_universal) | [P C Q](axiomas.txt#L27) |
| [`Audit.Article.equality_spec`](../Audit/Article.lean#L32) | [Firma](firmas/General.md#auditarticleequality_spec) | [P C Q](axiomas.txt#L28) |
| [`Audit.Article.separation_spec`](../Audit/Article.lean#L35) | [Firma](firmas/General.md#auditarticleseparation_spec) | [P C Q](axiomas.txt#L29) |
| [`Audit.Article.possible_spec`](../Audit/Article.lean#L38) | [Firma](firmas/General.md#auditarticlepossible_spec) | [P C Q](axiomas.txt#L30) |
| [`Audit.Article.possibleNeg_spec`](../Audit/Article.lean#L42) | [Firma](firmas/General.md#auditarticlepossibleneg_spec) | [P C Q](axiomas.txt#L31) |
| [`Audit.Article.necessary_spec`](../Audit/Article.lean#L46) | [Firma](firmas/General.md#auditarticlenecessary_spec) | [P C Q](axiomas.txt#L32) |
| [`Audit.Article.distinct_oracles`](../Audit/Article.lean#L50) | [Firma](firmas/General.md#auditarticledistinct_oracles) | [P C Q](axiomas.txt#L33) |
| [`Audit.Article.B_nonempty`](../Audit/Article.lean#L57) | [Firma](firmas/General.md#auditarticleb_nonempty) | [P C](axiomas.txt#L34) |
| [`Audit.Article.named_distinct`](../Audit/Article.lean#L60) | [Firma](firmas/General.md#auditarticlenamed_distinct) | [P C Q](axiomas.txt#L35) |
| [`Audit.Article.concrete_B`](../Audit/Article.lean#L65) | [Firma](firmas/General.md#auditarticleconcrete_b) | [P C Q](axiomas.txt#L36) |
| [`Audit.Article.no_B_equality`](../Audit/Article.lean#L68) | [Firma](firmas/General.md#auditarticleno_b_equality) | [P C Q](axiomas.txt#L37) |
| [`Audit.Article.barrier_spec`](../Audit/Article.lean#L86) | [Firma](firmas/General.md#auditarticlebarrier_spec) | [P C Q](axiomas.txt#L38) |
| [`Audit.Article.premises_spec`](../Audit/Article.lean#L90) | [Firma](firmas/General.md#auditarticlepremises_spec) | [P C Q](axiomas.txt#L39) |
| [`Audit.Article.conclusion_spec`](../Audit/Article.lean#L94) | [Firma](firmas/General.md#auditarticleconclusion_spec) | [P C Q](axiomas.txt#L40) |
| [`Audit.Article.conclusion_chain`](../Audit/Article.lean#L100) | [Firma](firmas/General.md#auditarticleconclusion_chain) | [P C](axiomas.txt#L41) |
| [`Audit.Article.independent_results`](../Audit/Article.lean#L105) | [Firma](firmas/General.md#auditarticleindependent_results) | [P C Q](axiomas.txt#L42) |
| [`Audit.Article.B_transfer_price`](../Audit/Article.lean#L112) | [Firma](firmas/General.md#auditarticleb_transfer_price) | [P C Q](axiomas.txt#L43) |
| [`Audit.Article.simulation_needs_decider`](../Audit/Article.lean#L119) | [Firma](firmas/General.md#auditarticlesimulation_needs_decider) | [P C](axiomas.txt#L44) |
| [`Audit.Article.diagonal_not_decidable`](../Audit/Article.lean#L131) | [Firma](firmas/General.md#auditarticlediagonal_not_decidable) | [P C Q](axiomas.txt#L45) |
| [`Audit.Article.no_uniform_removal`](../Audit/Article.lean#L143) | [Firma](firmas/General.md#auditarticleno_uniform_removal) | [P C Q](axiomas.txt#L46) |

## [Audit/Classes.lean](../Audit/Classes.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Machine.Poly.covers`](../Audit/Classes.lean#L15) | [Firma](firmas/General.md#auditmachinepolycovers) | [P](axiomas.txt#L47) |
| [`Audit.Machine.included_antisymm`](../Audit/Classes.lean#L54) | [Firma](firmas/General.md#auditmachineincluded_antisymm) | [P Q](axiomas.txt#L48) |
| [`Audit.Machine.included_trans`](../Audit/Classes.lean#L57) | [Firma](firmas/General.md#auditmachineincluded_trans) | [∅](axiomas.txt#L49) |
| [`Audit.Machine.P_subset_NP`](../Audit/Classes.lean#L60) | [Firma](firmas/General.md#auditmachinep_subset_np) | [P C](axiomas.txt#L50) |
| [`Audit.Machine.accepts_at_halt`](../Audit/Classes.lean#L75) | [Firma](firmas/General.md#auditmachineaccepts_at_halt) | [P C Q](axiomas.txt#L51) |
| [`Audit.Machine.time_to_space`](../Audit/Classes.lean#L85) | [Firma](firmas/General.md#auditmachinetime_to_space) | [P C Q](axiomas.txt#L52) |
| [`Audit.Machine.P_subset_PSPACE`](../Audit/Classes.lean#L105) | [Firma](firmas/General.md#auditmachinep_subset_pspace) | [P C Q](axiomas.txt#L53) |
| [`Audit.Machine.P_lift`](../Audit/Classes.lean#L109) | [Firma](firmas/General.md#auditmachinep_lift) | [P C Q](axiomas.txt#L54) |
| [`Audit.Machine.NP_lift`](../Audit/Classes.lean#L115) | [Firma](firmas/General.md#auditmachinenp_lift) | [P C Q](axiomas.txt#L55) |
| [`Audit.Machine.PSPACE_lift`](../Audit/Classes.lean#L121) | [Firma](firmas/General.md#auditmachinepspace_lift) | [P C Q](axiomas.txt#L56) |
| [`Audit.Machine.ordinary_P`](../Audit/Classes.lean#L127) | [Firma](firmas/General.md#auditmachineordinary_p) | [P C Q](axiomas.txt#L57) |
| [`Audit.Machine.ordinary_NP`](../Audit/Classes.lean#L134) | [Firma](firmas/General.md#auditmachineordinary_np) | [P C Q](axiomas.txt#L58) |
| [`Audit.Machine.ordinary_PSPACE`](../Audit/Classes.lean#L141) | [Firma](firmas/General.md#auditmachineordinary_pspace) | [P C Q](axiomas.txt#L59) |
| [`Audit.Machine.oracle_in_P`](../Audit/Classes.lean#L148) | [Firma](firmas/General.md#auditmachineoracle_in_p) | [P C](axiomas.txt#L60) |

## [Audit/Compiler/Basic.lean](../Audit/Compiler/Basic.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.Can.recode`](../Audit/Compiler/Basic.lean#L9) | [Firma](firmas/Compiler.md#auditcompilercanrecode) | [P C](axiomas.txt#L61) |
| [`Audit.Compiler.can_bits`](../Audit/Compiler/Basic.lean#L19) | [Firma](firmas/Compiler.md#auditcompilercan_bits) | [P C Q](axiomas.txt#L62) |
| [`Audit.Compiler.Can.decode`](../Audit/Compiler/Basic.lean#L22) | [Firma](firmas/Compiler.md#auditcompilercandecode) | [P C](axiomas.txt#L63) |
| [`Audit.Compiler.popX_exec`](../Audit/Compiler/Basic.lean#L28) | [Firma](firmas/Compiler.md#auditcompilerpopx_exec) | [P C Q](axiomas.txt#L64) |
| [`Audit.Compiler.popX_nil`](../Audit/Compiler/Basic.lean#L33) | [Firma](firmas/Compiler.md#auditcompilerpopx_nil) | [P C Q](axiomas.txt#L65) |
| [`Audit.Compiler.select_exec`](../Audit/Compiler/Basic.lean#L41) | [Firma](firmas/Compiler.md#auditcompilerselect_exec) | [P C Q](axiomas.txt#L66) |
| [`Audit.Compiler.can_select`](../Audit/Compiler/Basic.lean#L52) | [Firma](firmas/Compiler.md#auditcompilercan_select) | [P C Q](axiomas.txt#L67) |
| [`Audit.Compiler.Can.cond`](../Audit/Compiler/Basic.lean#L68) | [Firma](firmas/Compiler.md#auditcompilercancond) | [P C Q](axiomas.txt#L68) |
| [`Audit.Compiler.Can.not`](../Audit/Compiler/Basic.lean#L72) | [Firma](firmas/Compiler.md#auditcompilercannot) | [P C Q](axiomas.txt#L69) |
| [`Audit.Compiler.Can.and`](../Audit/Compiler/Basic.lean#L75) | [Firma](firmas/Compiler.md#auditcompilercanand) | [P C Q](axiomas.txt#L70) |
| [`Audit.Compiler.Can.or`](../Audit/Compiler/Basic.lean#L79) | [Firma](firmas/Compiler.md#auditcompilercanor) | [P C Q](axiomas.txt#L71) |
| [`Audit.Compiler.can_cons`](../Audit/Compiler/Basic.lean#L83) | [Firma](firmas/Compiler.md#auditcompilercan_cons) | [P C Q](axiomas.txt#L72) |
| [`Audit.Compiler.Can.cons`](../Audit/Compiler/Basic.lean#L87) | [Firma](firmas/Compiler.md#auditcompilercancons) | [P C Q](axiomas.txt#L73) |
| [`Audit.Compiler.can_tail`](../Audit/Compiler/Basic.lean#L92) | [Firma](firmas/Compiler.md#auditcompilercan_tail) | [P C Q](axiomas.txt#L74) |
| [`Audit.Compiler.can_head`](../Audit/Compiler/Basic.lean#L99) | [Firma](firmas/Compiler.md#auditcompilercan_head) | [P C Q](axiomas.txt#L75) |
| [`Audit.Compiler.Can.tail`](../Audit/Compiler/Basic.lean#L111) | [Firma](firmas/Compiler.md#auditcompilercantail) | [P C Q](axiomas.txt#L76) |
| [`Audit.Compiler.Can.head`](../Audit/Compiler/Basic.lean#L114) | [Firma](firmas/Compiler.md#auditcompilercanhead) | [P C Q](axiomas.txt#L77) |
| [`Audit.Compiler.Can.isEmpty`](../Audit/Compiler/Basic.lean#L118) | [Firma](firmas/Compiler.md#auditcompilercanisempty) | [P C Q](axiomas.txt#L78) |
| [`Audit.Compiler.can_query`](../Audit/Compiler/Basic.lean#L121) | [Firma](firmas/Compiler.md#auditcompilercan_query) | [P C Q](axiomas.txt#L79) |
| [`Audit.Compiler.Can.succ`](../Audit/Compiler/Basic.lean#L130) | [Firma](firmas/Compiler.md#auditcompilercansucc) | [P C Q](axiomas.txt#L80) |
| [`Audit.Compiler.Can.pred`](../Audit/Compiler/Basic.lean#L133) | [Firma](firmas/Compiler.md#auditcompilercanpred) | [P C Q](axiomas.txt#L81) |
| [`Audit.Compiler.Can.isZero`](../Audit/Compiler/Basic.lean#L139) | [Firma](firmas/Compiler.md#auditcompilercaniszero) | [P C Q](axiomas.txt#L82) |

## [Audit/Compiler/Bounds.lean](../Audit/Compiler/Bounds.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Machine.Poly.mono`](../Audit/Compiler/Bounds.lean#L12) | [Firma](firmas/Compiler.md#auditmachinepolymono) | [∅](axiomas.txt#L83) |
| [`Audit.Machine.Poly.add_bound`](../Audit/Compiler/Bounds.lean#L15) | [Firma](firmas/Compiler.md#auditmachinepolyadd_bound) | [P](axiomas.txt#L84) |
| [`Audit.Machine.Poly.mul_eq`](../Audit/Compiler/Bounds.lean#L22) | [Firma](firmas/Compiler.md#auditmachinepolymul_eq) | [P C](axiomas.txt#L85) |
| [`Audit.Machine.Poly.comp_bound`](../Audit/Compiler/Bounds.lean#L27) | [Firma](firmas/Compiler.md#auditmachinepolycomp_bound) | [P](axiomas.txt#L86) |

## [Audit/Compiler/Code.lean](../Audit/Compiler/Code.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.test_step`](../Audit/Compiler/Code.lean#L46) | [Firma](firmas/Compiler.md#auditcompilertest_step) | [∅](axiomas.txt#L87) |
| [`Audit.Compiler.Cmd.emit_length`](../Audit/Compiler/Code.lean#L89) | [Firma](firmas/Compiler.md#auditcompilercmdemit_length) | [P](axiomas.txt#L88) |
| [`Audit.Compiler.at_self`](../Audit/Compiler/Code.lean#L104) | [Firma](firmas/Compiler.md#auditcompilerat_self) | [P C](axiomas.txt#L89) |
| [`Audit.Compiler.At.head`](../Audit/Compiler/Code.lean#L108) | [Firma](firmas/Compiler.md#auditcompilerathead) | [P C](axiomas.txt#L90) |
| [`Audit.Compiler.At.tail`](../Audit/Compiler/Code.lean#L110) | [Firma](firmas/Compiler.md#auditcompilerattail) | [P C Q](axiomas.txt#L91) |
| [`Audit.Compiler.At.left`](../Audit/Compiler/Code.lean#L115) | [Firma](firmas/Compiler.md#auditcompileratleft) | [P C](axiomas.txt#L92) |
| [`Audit.Compiler.At.right`](../Audit/Compiler/Code.lean#L121) | [Firma](firmas/Compiler.md#auditcompileratright) | [P C](axiomas.txt#L93) |
| [`Audit.Compiler.At.right_emit`](../Audit/Compiler/Code.lean#L127) | [Firma](firmas/Compiler.md#auditcompileratright_emit) | [P C](axiomas.txt#L94) |
| [`Audit.Compiler.At.body`](../Audit/Compiler/Code.lean#L131) | [Firma](firmas/Compiler.md#auditcompileratbody) | [P C Q](axiomas.txt#L95) |

## [Audit/Compiler/Computable.lean](../Audit/Compiler/Computable.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.bits_word`](../Audit/Compiler/Computable.lean#L26) | [Firma](firmas/Compiler.md#auditcompilerbits_word) | [∅](axiomas.txt#L96) |
| [`Audit.Compiler.width_word`](../Audit/Compiler/Computable.lean#L27) | [Firma](firmas/Compiler.md#auditcompilerwidth_word) | [∅](axiomas.txt#L97) |
| [`Audit.Compiler.width_bool`](../Audit/Compiler/Computable.lean#L28) | [Firma](firmas/Compiler.md#auditcompilerwidth_bool) | [∅](axiomas.txt#L98) |
| [`Audit.Compiler.width_nat`](../Audit/Compiler/Computable.lean#L29) | [Firma](firmas/Compiler.md#auditcompilerwidth_nat) | [P](axiomas.txt#L99) |
| [`Audit.Compiler.width_pair`](../Audit/Compiler/Computable.lean#L30) | [Firma](firmas/Compiler.md#auditcompilerwidth_pair) | [P C Q](axiomas.txt#L100) |
| [`Audit.Compiler.Works.weaken`](../Audit/Compiler/Computable.lean#L41) | [Firma](firmas/Compiler.md#auditcompilerworksweaken) | [P C](axiomas.txt#L101) |
| [`Audit.Compiler.Works.from_time`](../Audit/Compiler/Computable.lean#L45) | [Firma](firmas/Compiler.md#auditcompilerworksfrom_time) | [P C Q](axiomas.txt#L102) |
| [`Audit.Compiler.Works.output`](../Audit/Compiler/Computable.lean#L51) | [Firma](firmas/Compiler.md#auditcompilerworksoutput) | [P C Q](axiomas.txt#L103) |
| [`Audit.Compiler.Works.seq`](../Audit/Compiler/Computable.lean#L65) | [Firma](firmas/Compiler.md#auditcompilerworksseq) | [P C Q](axiomas.txt#L104) |
| [`Audit.Compiler.Can.of_time`](../Audit/Compiler/Computable.lean#L70) | [Firma](firmas/Compiler.md#auditcompilercanof_time) | [P C Q](axiomas.txt#L105) |
| [`Audit.Compiler.Can.output`](../Audit/Compiler/Computable.lean#L74) | [Firma](firmas/Compiler.md#auditcompilercanoutput) | [P C Q](axiomas.txt#L106) |
| [`Audit.Compiler.Can.comp`](../Audit/Compiler/Computable.lean#L79) | [Firma](firmas/Compiler.md#auditcompilercancomp) | [P C Q](axiomas.txt#L107) |
| [`Audit.Compiler.Can.congr`](../Audit/Compiler/Computable.lean#L86) | [Firma](firmas/Compiler.md#auditcompilercancongr) | [P C Q](axiomas.txt#L108) |
| [`Audit.Compiler.can_id`](../Audit/Compiler/Computable.lean#L89) | [Firma](firmas/Compiler.md#auditcompilercan_id) | [P C Q](axiomas.txt#L109) |
| [`Audit.Compiler.writeWord_exec`](../Audit/Compiler/Computable.lean#L97) | [Firma](firmas/Compiler.md#auditcompilerwriteword_exec) | [P C Q](axiomas.txt#L110) |
| [`Audit.Compiler.can_const`](../Audit/Compiler/Computable.lean#L103) | [Firma](firmas/Compiler.md#auditcompilercan_const) | [P C Q](axiomas.txt#L111) |
| [`Audit.Compiler.can_fst`](../Audit/Compiler/Computable.lean#L108) | [Firma](firmas/Compiler.md#auditcompilercan_fst) | [P C Q](axiomas.txt#L112) |
| [`Audit.Compiler.can_snd`](../Audit/Compiler/Computable.lean#L118) | [Firma](firmas/Compiler.md#auditcompilercan_snd) | [P C Q](axiomas.txt#L113) |
| [`Audit.Compiler.Can.fst`](../Audit/Compiler/Computable.lean#L128) | [Firma](firmas/Compiler.md#auditcompilercanfst) | [P C Q](axiomas.txt#L114) |
| [`Audit.Compiler.Can.snd`](../Audit/Compiler/Computable.lean#L131) | [Firma](firmas/Compiler.md#auditcompilercansnd) | [P C Q](axiomas.txt#L115) |
| [`Audit.Compiler.Works.pair`](../Audit/Compiler/Computable.lean#L137) | [Firma](firmas/Compiler.md#auditcompilerworkspair) | [P C Q](axiomas.txt#L116) |
| [`Audit.Compiler.Can.pair`](../Audit/Compiler/Computable.lean#L151) | [Firma](firmas/Compiler.md#auditcompilercanpair) | [P C Q](axiomas.txt#L117) |

## [Audit/Compiler/Copy.lean](../Audit/Compiler/Copy.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.clear_exec`](../Audit/Compiler/Copy.lean#L11) | [Firma](firmas/Compiler.md#auditcompilerclear_exec) | [P C Q](axiomas.txt#L118) |
| [`Audit.Compiler.discard_exec`](../Audit/Compiler/Copy.lean#L19) | [Firma](firmas/Compiler.md#auditcompilerdiscard_exec) | [P C Q](axiomas.txt#L119) |
| [`Audit.Compiler.insert_exec`](../Audit/Compiler/Copy.lean#L33) | [Firma](firmas/Compiler.md#auditcompilerinsert_exec) | [P C Q](axiomas.txt#L120) |
| [`Audit.Compiler.insertAll_exec`](../Audit/Compiler/Copy.lean#L48) | [Firma](firmas/Compiler.md#auditcompilerinsertall_exec) | [P C Q](axiomas.txt#L121) |
| [`Audit.Compiler.save_exec`](../Audit/Compiler/Copy.lean#L77) | [Firma](firmas/Compiler.md#auditcompilersave_exec) | [P C Q](axiomas.txt#L122) |
| [`Audit.Compiler.swap_exec`](../Audit/Compiler/Copy.lean#L84) | [Firma](firmas/Compiler.md#auditcompilerswap_exec) | [P C Q](axiomas.txt#L123) |
| [`Audit.Compiler.first_exec`](../Audit/Compiler/Copy.lean#L98) | [Firma](firmas/Compiler.md#auditcompilerfirst_exec) | [P C Q](axiomas.txt#L124) |
| [`Audit.Compiler.finish_pair`](../Audit/Compiler/Copy.lean#L104) | [Firma](firmas/Compiler.md#auditcompilerfinish_pair) | [P C Q](axiomas.txt#L125) |

## [Audit/Compiler/Execution.lean](../Audit/Compiler/Execution.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.Moves.weaken`](../Audit/Compiler/Execution.lean#L27) | [Firma](firmas/Compiler.md#auditcompilermovesweaken) | [P C](axiomas.txt#L126) |
| [`Audit.Compiler.Moves.thenDo`](../Audit/Compiler/Execution.lean#L32) | [Firma](firmas/Compiler.md#auditcompilermovesthendo) | [P C Q](axiomas.txt#L127) |
| [`Audit.Compiler.Moves.from_time`](../Audit/Compiler/Execution.lean#L49) | [Firma](firmas/Compiler.md#auditcompilermovesfrom_time) | [P C Q](axiomas.txt#L128) |
| [`Audit.Compiler.moves_step`](../Audit/Compiler/Execution.lean#L57) | [Firma](firmas/Compiler.md#auditcompilermoves_step) | [P C Q](axiomas.txt#L129) |
| [`Audit.Compiler.Exec.weaken`](../Audit/Compiler/Execution.lean#L64) | [Firma](firmas/Compiler.md#auditcompilerexecweaken) | [P C](axiomas.txt#L130) |
| [`Audit.Compiler.Exec.from_time`](../Audit/Compiler/Execution.lean#L67) | [Firma](firmas/Compiler.md#auditcompilerexecfrom_time) | [P C Q](axiomas.txt#L131) |
| [`Audit.Compiler.Exec.seq`](../Audit/Compiler/Execution.lean#L70) | [Firma](firmas/Compiler.md#auditcompilerexecseq) | [P C Q](axiomas.txt#L132) |
| [`Audit.Compiler.skip_exec`](../Audit/Compiler/Execution.lean#L76) | [Firma](firmas/Compiler.md#auditcompilerskip_exec) | [P C Q](axiomas.txt#L133) |
| [`Audit.Compiler.push_exec`](../Audit/Compiler/Execution.lean#L84) | [Firma](firmas/Compiler.md#auditcompilerpush_exec) | [P C Q](axiomas.txt#L134) |
| [`Audit.Compiler.move_branch`](../Audit/Compiler/Execution.lean#L93) | [Firma](firmas/Compiler.md#auditcompilermove_branch) | [P C Q](axiomas.txt#L135) |
| [`Audit.Compiler.exit_exec`](../Audit/Compiler/Execution.lean#L101) | [Firma](firmas/Compiler.md#auditcompilerexit_exec) | [P C Q](axiomas.txt#L136) |
| [`Audit.Compiler.repeat_exec`](../Audit/Compiler/Execution.lean#L109) | [Firma](firmas/Compiler.md#auditcompilerrepeat_exec) | [P C Q](axiomas.txt#L137) |

## [Audit/Compiler/Loop.lean](../Audit/Compiler/Loop.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.Trace.initial`](../Audit/Compiler/Loop.lean#L18) | [Firma](firmas/Compiler.md#auditcompilertraceinitial) | [∅](axiomas.txt#L138) |
| [`Audit.Compiler.loop_exec`](../Audit/Compiler/Loop.lean#L32) | [Firma](firmas/Compiler.md#auditcompilerloop_exec) | [P C Q](axiomas.txt#L139) |
| [`Audit.Compiler.Can.loop`](../Audit/Compiler/Loop.lean#L63) | [Firma](firmas/Compiler.md#auditcompilercanloop) | [P C Q](axiomas.txt#L140) |
| [`Audit.Compiler.Can.spaceLoop`](../Audit/Compiler/Loop.lean#L92) | [Firma](firmas/Compiler.md#auditcompilercanspaceloop) | [P C Q](axiomas.txt#L141) |

## [Audit/Compiler/Nondeterminism.lean](../Audit/Compiler/Nondeterminism.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.pathPrefix_length`](../Audit/Compiler/Nondeterminism.lean#L15) | [Firma](firmas/Compiler.md#auditcompilerpathprefix_length) | [P](axiomas.txt#L142) |
| [`Audit.Compiler.prefix_agrees`](../Audit/Compiler/Nondeterminism.lean#L20) | [Firma](firmas/Compiler.md#auditcompilerprefix_agrees) | [P C Q](axiomas.txt#L143) |
| [`Audit.Compiler.run_paths`](../Audit/Compiler/Nondeterminism.lean#L32) | [Firma](firmas/Compiler.md#auditcompilerrun_paths) | [P C Q](axiomas.txt#L144) |
| [`Audit.Compiler.finite_paths`](../Audit/Compiler/Nondeterminism.lean#L39) | [Firma](firmas/Compiler.md#auditcompilerfinite_paths) | [P C Q](axiomas.txt#L145) |
| [`Audit.Compiler.can_simulatePath_using`](../Audit/Compiler/Nondeterminism.lean#L52) | [Firma](firmas/Compiler.md#auditcompilercan_simulatepath_using) | [P C Q](axiomas.txt#L146) |
| [`Audit.Compiler.can_simulatePath`](../Audit/Compiler/Nondeterminism.lean#L66) | [Firma](firmas/Compiler.md#auditcompilercan_simulatepath) | [P C Q](axiomas.txt#L147) |
| [`Audit.Compiler.NP_subset_PSPACE`](../Audit/Compiler/Nondeterminism.lean#L70) | [Firma](firmas/Compiler.md#auditcompilernp_subset_pspace) | [P C Q](axiomas.txt#L148) |
| [`Audit.Compiler.complete_collapse`](../Audit/Compiler/Nondeterminism.lean#L81) | [Firma](firmas/Compiler.md#auditcompilercomplete_collapse) | [P C Q](axiomas.txt#L149) |
| [`Audit.Compiler.ordinary_chain`](../Audit/Compiler/Nondeterminism.lean#L88) | [Firma](firmas/Compiler.md#auditcompilerordinary_chain) | [P C Q](axiomas.txt#L150) |
| [`Audit.Compiler.ordinary_iff_space`](../Audit/Compiler/Nondeterminism.lean#L91) | [Firma](firmas/Compiler.md#auditcompilerordinary_iff_space) | [P C Q](axiomas.txt#L151) |

## [Audit/Compiler/Realization.lean](../Audit/Compiler/Realization.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.return_moves`](../Audit/Compiler/Realization.lean#L13) | [Firma](firmas/Compiler.md#auditcompilerreturn_moves) | [P C Q](axiomas.txt#L152) |
| [`Audit.Compiler.decision_moves`](../Audit/Compiler/Realization.lean#L27) | [Firma](firmas/Compiler.md#auditcompilerdecision_moves) | [P C Q](axiomas.txt#L153) |
| [`Audit.Compiler.Can.time_decides`](../Audit/Compiler/Realization.lean#L39) | [Firma](firmas/Compiler.md#auditcompilercantime_decides) | [P C Q](axiomas.txt#L154) |
| [`Audit.Compiler.Can.space_decides`](../Audit/Compiler/Realization.lean#L51) | [Firma](firmas/Compiler.md#auditcompilercanspace_decides) | [P C Q](axiomas.txt#L155) |
| [`Audit.Compiler.Can.reduces`](../Audit/Compiler/Realization.lean#L72) | [Firma](firmas/Compiler.md#auditcompilercanreduces) | [P C Q](axiomas.txt#L156) |

## [Audit/Compiler/Recursion.lean](../Audit/Compiler/Recursion.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.recursion_trace`](../Audit/Compiler/Recursion.lean#L16) | [Firma](firmas/Compiler.md#auditcompilerrecursion_trace) | [P C Q](axiomas.txt#L157) |
| [`Audit.Compiler.can_recurse`](../Audit/Compiler/Recursion.lean#L36) | [Firma](firmas/Compiler.md#auditcompilercan_recurse) | [P C Q](axiomas.txt#L158) |
| [`Audit.Compiler.Can.add`](../Audit/Compiler/Recursion.lean#L65) | [Firma](firmas/Compiler.md#auditcompilercanadd) | [P C Q](axiomas.txt#L159) |
| [`Audit.Compiler.Can.sub`](../Audit/Compiler/Recursion.lean#L72) | [Firma](firmas/Compiler.md#auditcompilercansub) | [P C Q](axiomas.txt#L160) |
| [`Audit.Compiler.Can.mul`](../Audit/Compiler/Recursion.lean#L79) | [Firma](firmas/Compiler.md#auditcompilercanmul) | [P C Q](axiomas.txt#L161) |
| [`Audit.Compiler.Can.pow`](../Audit/Compiler/Recursion.lean#L89) | [Firma](firmas/Compiler.md#auditcompilercanpow) | [P C Q](axiomas.txt#L162) |
| [`Audit.Compiler.Can.evalPoly`](../Audit/Compiler/Recursion.lean#L95) | [Firma](firmas/Compiler.md#auditcompilercanevalpoly) | [P C Q](axiomas.txt#L163) |
| [`Audit.Compiler.Can.eqNat`](../Audit/Compiler/Recursion.lean#L98) | [Firma](firmas/Compiler.md#auditcompilercaneqnat) | [P C Q](axiomas.txt#L164) |
| [`Audit.Compiler.Can.lt`](../Audit/Compiler/Recursion.lean#L106) | [Firma](firmas/Compiler.md#auditcompilercanlt) | [P C Q](axiomas.txt#L165) |
| [`Audit.Compiler.can_length`](../Audit/Compiler/Recursion.lean#L114) | [Firma](firmas/Compiler.md#auditcompilercan_length) | [P C Q](axiomas.txt#L166) |

## [Audit/Compiler/Simulation.lean](../Audit/Compiler/Simulation.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.bool_out`](../Audit/Compiler/Simulation.lean#L11) | [Firma](firmas/Compiler.md#auditcompilerbool_out) | [P](axiomas.txt#L167) |
| [`Audit.Compiler.det_size`](../Audit/Compiler/Simulation.lean#L15) | [Firma](firmas/Compiler.md#auditcompilerdet_size) | [P C Q](axiomas.txt#L168) |
| [`Audit.Compiler.can_det`](../Audit/Compiler/Simulation.lean#L22) | [Firma](firmas/Compiler.md#auditcompilercan_det) | [P C Q](axiomas.txt#L169) |
| [`Audit.Compiler.time_simulation`](../Audit/Compiler/Simulation.lean#L32) | [Firma](firmas/Compiler.md#auditcompilertime_simulation) | [P C Q](axiomas.txt#L170) |
| [`Audit.Compiler.halting_trace`](../Audit/Compiler/Simulation.lean#L37) | [Firma](firmas/Compiler.md#auditcompilerhalting_trace) | [P C](axiomas.txt#L171) |
| [`Audit.Compiler.space_simulation`](../Audit/Compiler/Simulation.lean#L55) | [Firma](firmas/Compiler.md#auditcompilerspace_simulation) | [P C Q](axiomas.txt#L172) |
| [`Audit.Compiler.can_oracle_of_space`](../Audit/Compiler/Simulation.lean#L74) | [Firma](firmas/Compiler.md#auditcompilercan_oracle_of_space) | [P C Q](axiomas.txt#L173) |
| [`Audit.Compiler.can_oracle_of_time`](../Audit/Compiler/Simulation.lean#L79) | [Firma](firmas/Compiler.md#auditcompilercan_oracle_of_time) | [P C Q](axiomas.txt#L174) |
| [`Audit.Compiler.substitute_space`](../Audit/Compiler/Simulation.lean#L84) | [Firma](firmas/Compiler.md#auditcompilersubstitute_space) | [P C Q](axiomas.txt#L175) |
| [`Audit.Compiler.substitute_time`](../Audit/Compiler/Simulation.lean#L90) | [Firma](firmas/Compiler.md#auditcompilersubstitute_time) | [P C Q](axiomas.txt#L176) |
| [`Audit.Compiler.oracle_space_eq`](../Audit/Compiler/Simulation.lean#L95) | [Firma](firmas/Compiler.md#auditcompileroracle_space_eq) | [P C Q](axiomas.txt#L177) |
| [`Audit.Compiler.oracle_time_eq`](../Audit/Compiler/Simulation.lean#L101) | [Firma](firmas/Compiler.md#auditcompileroracle_time_eq) | [P C Q](axiomas.txt#L178) |
| [`Audit.Compiler.complete_space_collapse`](../Audit/Compiler/Simulation.lean#L107) | [Firma](firmas/Compiler.md#auditcompilercomplete_space_collapse) | [P C Q](axiomas.txt#L179) |

## [Audit/Compiler/Step.lean](../Audit/Compiler/Step.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.width_config`](../Audit/Compiler/Step.lean#L14) | [Firma](firmas/Compiler.md#auditcompilerwidth_config) | [P C Q](axiomas.txt#L180) |
| [`Audit.Compiler.Can.fieldsOf`](../Audit/Compiler/Step.lean#L21) | [Firma](firmas/Compiler.md#auditcompilercanfieldsof) | [P C](axiomas.txt#L181) |
| [`Audit.Compiler.Can.config`](../Audit/Compiler/Step.lean#L24) | [Firma](firmas/Compiler.md#auditcompilercanconfig) | [P C](axiomas.txt#L182) |
| [`Audit.Compiler.Can.pc`](../Audit/Compiler/Step.lean#L27) | [Firma](firmas/Compiler.md#auditcompilercanpc) | [P C Q](axiomas.txt#L183) |
| [`Audit.Compiler.Can.x`](../Audit/Compiler/Step.lean#L30) | [Firma](firmas/Compiler.md#auditcompilercanx) | [P C Q](axiomas.txt#L184) |
| [`Audit.Compiler.Can.y`](../Audit/Compiler/Step.lean#L33) | [Firma](firmas/Compiler.md#auditcompilercany) | [P C Q](axiomas.txt#L185) |
| [`Audit.Compiler.Can.stopped`](../Audit/Compiler/Step.lean#L36) | [Firma](firmas/Compiler.md#auditcompilercanstopped) | [P C Q](axiomas.txt#L186) |
| [`Audit.Compiler.Can.result`](../Audit/Compiler/Step.lean#L39) | [Firma](firmas/Compiler.md#auditcompilercanresult) | [P C Q](axiomas.txt#L187) |
| [`Audit.Compiler.can_running`](../Audit/Compiler/Step.lean#L42) | [Firma](firmas/Compiler.md#auditcompilercan_running) | [P C Q](axiomas.txt#L188) |
| [`Audit.Compiler.can_stopped`](../Audit/Compiler/Step.lean#L47) | [Firma](firmas/Compiler.md#auditcompilercan_stopped) | [P C Q](axiomas.txt#L189) |
| [`Audit.Compiler.can_start`](../Audit/Compiler/Step.lean#L52) | [Firma](firmas/Compiler.md#auditcompilercan_start) | [P C Q](axiomas.txt#L190) |
| [`Audit.Compiler.can_execute`](../Audit/Compiler/Step.lean#L54) | [Firma](firmas/Compiler.md#auditcompilercan_execute) | [P C Q](axiomas.txt#L191) |
| [`Audit.Compiler.can_dispatch`](../Audit/Compiler/Step.lean#L83) | [Firma](firmas/Compiler.md#auditcompilercan_dispatch) | [P C Q](axiomas.txt#L192) |
| [`Audit.Compiler.can_step`](../Audit/Compiler/Step.lean#L94) | [Firma](firmas/Compiler.md#auditcompilercan_step) | [P C Q](axiomas.txt#L193) |
| [`Audit.Compiler.dest_le_cap`](../Audit/Compiler/Step.lean#L112) | [Firma](firmas/Compiler.md#auditcompilerdest_le_cap) | [∅](axiomas.txt#L194) |
| [`Audit.Compiler.execute_pc`](../Audit/Compiler/Step.lean#L121) | [Firma](firmas/Compiler.md#auditcompilerexecute_pc) | [P C Q](axiomas.txt#L195) |
| [`Audit.Compiler.step_pc`](../Audit/Compiler/Step.lean#L126) | [Firma](firmas/Compiler.md#auditcompilerstep_pc) | [P C Q](axiomas.txt#L196) |
| [`Audit.Compiler.run_pc`](../Audit/Compiler/Step.lean#L138) | [Firma](firmas/Compiler.md#auditcompilerrun_pc) | [P C Q](axiomas.txt#L197) |

## [Audit/Compiler/Transfer.lean](../Audit/Compiler/Transfer.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.pack_length`](../Audit/Compiler/Transfer.lean#L12) | [Firma](firmas/Compiler.md#auditcompilerpack_length) | [P C Q](axiomas.txt#L198) |
| [`Audit.Compiler.read_cons`](../Audit/Compiler/Transfer.lean#L44) | [Firma](firmas/Compiler.md#auditcompilerread_cons) | [∅](axiomas.txt#L199) |
| [`Audit.Compiler.read_nil`](../Audit/Compiler/Transfer.lean#L47) | [Firma](firmas/Compiler.md#auditcompilerread_nil) | [∅](axiomas.txt#L200) |
| [`Audit.Compiler.pop_exec`](../Audit/Compiler/Transfer.lean#L50) | [Firma](firmas/Compiler.md#auditcompilerpop_exec) | [P C Q](axiomas.txt#L201) |
| [`Audit.Compiler.raw_nil`](../Audit/Compiler/Transfer.lean#L54) | [Firma](firmas/Compiler.md#auditcompilerraw_nil) | [P C Q](axiomas.txt#L202) |
| [`Audit.Compiler.raw_cons`](../Audit/Compiler/Transfer.lean#L60) | [Firma](firmas/Compiler.md#auditcompilerraw_cons) | [P C Q](axiomas.txt#L203) |
| [`Audit.Compiler.pack_nil`](../Audit/Compiler/Transfer.lean#L66) | [Firma](firmas/Compiler.md#auditcompilerpack_nil) | [P C Q](axiomas.txt#L204) |
| [`Audit.Compiler.pack_cons`](../Audit/Compiler/Transfer.lean#L71) | [Firma](firmas/Compiler.md#auditcompilerpack_cons) | [P C Q](axiomas.txt#L205) |
| [`Audit.Compiler.addBit_exec`](../Audit/Compiler/Transfer.lean#L83) | [Firma](firmas/Compiler.md#auditcompileraddbit_exec) | [P C Q](axiomas.txt#L206) |
| [`Audit.Compiler.moveLoop_exec`](../Audit/Compiler/Transfer.lean#L95) | [Firma](firmas/Compiler.md#auditcompilermoveloop_exec) | [P C Q](axiomas.txt#L207) |
| [`Audit.Compiler.move_exec`](../Audit/Compiler/Transfer.lean#L117) | [Firma](firmas/Compiler.md#auditcompilermove_exec) | [P C Q](axiomas.txt#L208) |
| [`Audit.Compiler.move_packed`](../Audit/Compiler/Transfer.lean#L128) | [Firma](firmas/Compiler.md#auditcompilermove_packed) | [P C Q](axiomas.txt#L209) |
| [`Audit.Compiler.move_raw`](../Audit/Compiler/Transfer.lean#L133) | [Firma](firmas/Compiler.md#auditcompilermove_raw) | [P C Q](axiomas.txt#L210) |
| [`Audit.Compiler.move_restore`](../Audit/Compiler/Transfer.lean#L139) | [Firma](firmas/Compiler.md#auditcompilermove_restore) | [P C Q](axiomas.txt#L211) |

## [Audit/Compiler/Tree.lean](../Audit/Compiler/Tree.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.Tree.combine_ex`](../Audit/Compiler/Tree.lean#L13) | [Firma](firmas/Compiler.md#auditcompilertreecombine_ex) | [∅](axiomas.txt#L212) |
| [`Audit.Compiler.Tree.combine_all`](../Audit/Compiler/Tree.lean#L16) | [Firma](firmas/Compiler.md#auditcompilertreecombine_all) | [∅](axiomas.txt#L213) |
| [`Audit.Compiler.Tree.exists_value`](../Audit/Compiler/Tree.lean#L24) | [Firma](firmas/Compiler.md#auditcompilertreeexists_value) | [P Q](axiomas.txt#L214) |
| [`Audit.Compiler.Tree.can_active`](../Audit/Compiler/Tree.lean#L67) | [Firma](firmas/Compiler.md#auditcompilertreecan_active) | [P C Q](axiomas.txt#L215) |
| [`Audit.Compiler.Tree.can_next`](../Audit/Compiler/Tree.lean#L70) | [Firma](firmas/Compiler.md#auditcompilertreecan_next) | [P C Q](axiomas.txt#L216) |
| [`Audit.Compiler.Tree.state_size`](../Audit/Compiler/Tree.lean#L88) | [Firma](firmas/Compiler.md#auditcompilertreestate_size) | [P C Q](axiomas.txt#L217) |
| [`Audit.Compiler.Tree.traverse`](../Audit/Compiler/Tree.lean#L96) | [Firma](firmas/Compiler.md#auditcompilertreetraverse) | [P C Q](axiomas.txt#L218) |
| [`Audit.Compiler.Tree.can_value`](../Audit/Compiler/Tree.lean#L141) | [Firma](firmas/Compiler.md#auditcompilertreecan_value) | [P C Q](axiomas.txt#L219) |

## [Audit/Compiler/Words.lean](../Audit/Compiler/Words.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.Can.length`](../Audit/Compiler/Words.lean#L9) | [Firma](firmas/Compiler.md#auditcompilercanlength) | [P C Q](axiomas.txt#L220) |
| [`Audit.Compiler.Can.replicate`](../Audit/Compiler/Words.lean#L12) | [Firma](firmas/Compiler.md#auditcompilercanreplicate) | [P C Q](axiomas.txt#L221) |
| [`Audit.Compiler.Can.drop`](../Audit/Compiler/Words.lean#L20) | [Firma](firmas/Compiler.md#auditcompilercandrop) | [P C Q](axiomas.txt#L222) |
| [`Audit.Compiler.Can.atD`](../Audit/Compiler/Words.lean#L27) | [Firma](firmas/Compiler.md#auditcompilercanatd) | [P C Q](axiomas.txt#L223) |
| [`Audit.Compiler.reverse_trace`](../Audit/Compiler/Words.lean#L37) | [Firma](firmas/Compiler.md#auditcompilerreverse_trace) | [P C Q](axiomas.txt#L224) |
| [`Audit.Compiler.can_reverse_append`](../Audit/Compiler/Words.lean#L46) | [Firma](firmas/Compiler.md#auditcompilercan_reverse_append) | [P C Q](axiomas.txt#L225) |
| [`Audit.Compiler.Can.reverse`](../Audit/Compiler/Words.lean#L55) | [Firma](firmas/Compiler.md#auditcompilercanreverse) | [P C Q](axiomas.txt#L226) |
| [`Audit.Compiler.Can.append`](../Audit/Compiler/Words.lean#L59) | [Firma](firmas/Compiler.md#auditcompilercanappend) | [P C Q](axiomas.txt#L227) |
| [`Audit.Compiler.Can.eqBool`](../Audit/Compiler/Words.lean#L63) | [Firma](firmas/Compiler.md#auditcompilercaneqbool) | [P C Q](axiomas.txt#L228) |
| [`Audit.Compiler.Can.take`](../Audit/Compiler/Words.lean#L67) | [Firma](firmas/Compiler.md#auditcompilercantake) | [P C Q](axiomas.txt#L229) |

## [Audit/Cook/Complete.lean](../Audit/Cook/Complete.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Cook.parse_unary`](../Audit/Cook/Complete.lean#L13) | [Firma](firmas/Cook.md#auditcookparse_unary) | [P C Q](axiomas.txt#L230) |
| [`Audit.Cook.parse_inv`](../Audit/Cook/Complete.lean#L22) | [Firma](firmas/Cook.md#auditcookparse_inv) | [P C Q](axiomas.txt#L231) |
| [`Audit.Cook.unary_length`](../Audit/Cook/Complete.lean#L35) | [Firma](firmas/Cook.md#auditcookunary_length) | [P C Q](axiomas.txt#L232) |
| [`Audit.Cook.parse_trace`](../Audit/Cook/Complete.lean#L43) | [Firma](firmas/Cook.md#auditcookparse_trace) | [P C Q](axiomas.txt#L233) |
| [`Audit.Cook.can_parse`](../Audit/Cook/Complete.lean#L55) | [Firma](firmas/Cook.md#auditcookcan_parse) | [P C Q](axiomas.txt#L234) |
| [`Audit.Cook.can_verify`](../Audit/Cook/Complete.lean#L67) | [Firma](firmas/Cook.md#auditcookcan_verify) | [P C Q](axiomas.txt#L235) |
| [`Audit.Cook.verify_spec`](../Audit/Cook/Complete.lean#L71) | [Firma](firmas/Cook.md#auditcookverify_spec) | [P C Q](axiomas.txt#L236) |
| [`Audit.Cook.sat_in_NP`](../Audit/Cook/Complete.lean#L104) | [Firma](firmas/Cook.md#auditcooksat_in_np) | [P C Q](axiomas.txt#L237) |
| [`Audit.Cook.sat_complete`](../Audit/Cook/Complete.lean#L106) | [Firma](firmas/Cook.md#auditcooksat_complete) | [P C Q](axiomas.txt#L238) |
| [`Audit.Cook.hard_to_P`](../Audit/Cook/Complete.lean#L108) | [Firma](firmas/Cook.md#auditcookhard_to_p) | [P C Q](axiomas.txt#L239) |
| [`Audit.Cook.ordinary_iff_sat`](../Audit/Cook/Complete.lean#L117) | [Firma](firmas/Cook.md#auditcookordinary_iff_sat) | [P C Q](axiomas.txt#L240) |

## [Audit/Cook/Guess.lean](../Audit/Cook/Guess.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Cook.weave_length`](../Audit/Cook/Guess.lean#L12) | [Firma](firmas/Cook.md#auditcookweave_length) | [P C Q](axiomas.txt#L241) |
| [`Audit.Cook.gather_weave`](../Audit/Cook/Guess.lean#L29) | [Firma](firmas/Cook.md#auditcookgather_weave) | [P C](axiomas.txt#L242) |
| [`Audit.Cook.split_weave`](../Audit/Cook/Guess.lean#L40) | [Firma](firmas/Cook.md#auditcooksplit_weave) | [P C](axiomas.txt#L243) |
| [`Audit.Cook.gather_trace`](../Audit/Cook/Guess.lean#L48) | [Firma](firmas/Cook.md#auditcookgather_trace) | [P C Q](axiomas.txt#L244) |
| [`Audit.Cook.can_splitWord`](../Audit/Cook/Guess.lean#L59) | [Firma](firmas/Cook.md#auditcookcan_splitword) | [P C Q](axiomas.txt#L245) |
| [`Audit.Cook.choices_length`](../Audit/Cook/Guess.lean#L80) | [Firma](firmas/Cook.md#auditcookchoices_length) | [P](axiomas.txt#L246) |
| [`Audit.Cook.choices_cover`](../Audit/Cook/Guess.lean#L85) | [Firma](firmas/Cook.md#auditcookchoices_cover) | [P Q](axiomas.txt#L247) |
| [`Audit.Cook.guess_one`](../Audit/Cook/Guess.lean#L98) | [Firma](firmas/Cook.md#auditcookguess_one) | [P C](axiomas.txt#L248) |
| [`Audit.Cook.collect_bits`](../Audit/Cook/Guess.lean#L106) | [Firma](firmas/Cook.md#auditcookcollect_bits) | [P C Q](axiomas.txt#L249) |
| [`Audit.Cook.restore_bits`](../Audit/Cook/Guess.lean#L117) | [Firma](firmas/Cook.md#auditcookrestore_bits) | [P C](axiomas.txt#L250) |
| [`Audit.Cook.after_guess`](../Audit/Cook/Guess.lean#L125) | [Firma](firmas/Cook.md#auditcookafter_guess) | [P C Q](axiomas.txt#L251) |

## [Audit/Cook/Hard.lean](../Audit/Cook/Hard.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Cook.build_row`](../Audit/Cook/Hard.lean#L10) | [Firma](firmas/Cook.md#auditcookbuild_row) | [P C Q](axiomas.txt#L252) |
| [`Audit.Cook.build_eitherStep`](../Audit/Cook/Hard.lean#L13) | [Firma](firmas/Cook.md#auditcookbuild_eitherstep) | [P C Q](axiomas.txt#L253) |
| [`Audit.Cook.build_tableau`](../Audit/Cook/Hard.lean#L19) | [Firma](firmas/Cook.md#auditcookbuild_tableau) | [P C Q](axiomas.txt#L254) |
| [`Audit.Cook.build_formula`](../Audit/Cook/Hard.lean#L30) | [Firma](firmas/Cook.md#auditcookbuild_formula) | [P C Q](axiomas.txt#L255) |
| [`Audit.Cook.build_sat`](../Audit/Cook/Hard.lean#L34) | [Firma](firmas/Cook.md#auditcookbuild_sat) | [P C Q](axiomas.txt#L256) |
| [`Audit.Cook.build_reduction`](../Audit/Cook/Hard.lean#L44) | [Firma](firmas/Cook.md#auditcookbuild_reduction) | [P C Q](axiomas.txt#L257) |
| [`Audit.Cook.sat_hard`](../Audit/Cook/Hard.lean#L49) | [Firma](firmas/Cook.md#auditcooksat_hard) | [P C Q](axiomas.txt#L258) |

## [Audit/Cook/Tableau.lean](../Audit/Cook/Tableau.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Cook.alternate_step`](../Audit/Cook/Tableau.lean#L17) | [Firma](firmas/Cook.md#auditcookalternate_step) | [P C](axiomas.txt#L259) |
| [`Audit.Cook.header_alt`](../Audit/Cook/Tableau.lean#L21) | [Firma](firmas/Cook.md#auditcookheader_alt) | [P C](axiomas.txt#L260) |
| [`Audit.Cook.rep_alt`](../Audit/Cook/Tableau.lean#L24) | [Firma](firmas/Cook.md#auditcookrep_alt) | [P C](axiomas.txt#L261) |
| [`Audit.Cook.eval_either`](../Audit/Cook/Tableau.lean#L33) | [Firma](firmas/Cook.md#auditcookeval_either) | [P C Q](axiomas.txt#L262) |
| [`Audit.Cook.scope_either`](../Audit/Cook/Tableau.lean#L46) | [Firma](firmas/Cook.md#auditcookscope_either) | [P C Q](axiomas.txt#L263) |
| [`Audit.Cook.row_succ`](../Audit/Cook/Tableau.lean#L60) | [Firma](firmas/Cook.md#auditcookrow_succ) | [∅](axiomas.txt#L264) |
| [`Audit.Cook.row_zero`](../Audit/Cook/Tableau.lean#L63) | [Firma](firmas/Cook.md#auditcookrow_zero) | [∅](axiomas.txt#L265) |
| [`Audit.Cook.initial_row`](../Audit/Cook/Tableau.lean#L65) | [Firma](firmas/Cook.md#auditcookinitial_row) | [P C Q](axiomas.txt#L266) |
| [`Audit.Cook.scope_tableau`](../Audit/Cook/Tableau.lean#L69) | [Firma](firmas/Cook.md#auditcookscope_tableau) | [P C Q](axiomas.txt#L267) |
| [`Audit.Cook.extend_path`](../Audit/Cook/Tableau.lean#L82) | [Firma](firmas/Cook.md#auditcookextend_path) | [P C Q](axiomas.txt#L268) |
| [`Audit.Cook.tableau_sound`](../Audit/Cook/Tableau.lean#L88) | [Firma](firmas/Cook.md#auditcooktableau_sound) | [P C Q](axiomas.txt#L269) |
| [`Audit.Cook.tableau_complete`](../Audit/Cook/Tableau.lean#L103) | [Firma](firmas/Cook.md#auditcooktableau_complete) | [P C Q](axiomas.txt#L270) |
| [`Audit.Cook.sat_tableau`](../Audit/Cook/Tableau.lean#L134) | [Firma](firmas/Cook.md#auditcooksat_tableau) | [P C Q](axiomas.txt#L271) |
| [`Audit.Cook.reduce_correct`](../Audit/Cook/Tableau.lean#L163) | [Firma](firmas/Cook.md#auditcookreduce_correct) | [P C Q](axiomas.txt#L272) |

## [Audit/Cook/Verifier.lean](../Audit/Cook/Verifier.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Cook.safe_test`](../Audit/Cook/Verifier.lean#L18) | [Firma](firmas/Cook.md#auditcooksafe_test) | [∅](axiomas.txt#L273) |
| [`Audit.Cook.Clean.append`](../Audit/Cook/Verifier.lean#L26) | [Firma](firmas/Cook.md#auditcookcleanappend) | [P](axiomas.txt#L274) |
| [`Audit.Cook.clean_emit`](../Audit/Cook/Verifier.lean#L31) | [Firma](firmas/Cook.md#auditcookclean_emit) | [P C Q](axiomas.txt#L275) |
| [`Audit.Cook.safe_execute`](../Audit/Cook/Verifier.lean#L56) | [Firma](firmas/Cook.md#auditcooksafe_execute) | [P C Q](axiomas.txt#L276) |
| [`Audit.Cook.safe_step`](../Audit/Cook/Verifier.lean#L62) | [Firma](firmas/Cook.md#auditcooksafe_step) | [P C Q](axiomas.txt#L277) |
| [`Audit.Cook.safe_run`](../Audit/Cook/Verifier.lean#L76) | [Firma](firmas/Cook.md#auditcooksafe_run) | [P C Q](axiomas.txt#L278) |
| [`Audit.Cook.clean_verifier`](../Audit/Cook/Verifier.lean#L88) | [Firma](firmas/Cook.md#auditcookclean_verifier) | [P C Q](axiomas.txt#L279) |
| [`Audit.Cook.verify_moves`](../Audit/Cook/Verifier.lean#L94) | [Firma](firmas/Cook.md#auditcookverify_moves) | [P C Q](axiomas.txt#L280) |
| [`Audit.Cook.guess_verify`](../Audit/Cook/Verifier.lean#L103) | [Firma](firmas/Cook.md#auditcookguess_verify) | [P C Q](axiomas.txt#L281) |
| [`Audit.Cook.certificate_NP`](../Audit/Cook/Verifier.lean#L117) | [Firma](firmas/Cook.md#auditcookcertificate_np) | [P C Q](axiomas.txt#L282) |

## [Audit/Examples.lean](../Audit/Examples.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Examples.designated_contradiction`](../Audit/Examples.lean#L8) | [Firma](firmas/General.md#auditexamplesdesignated_contradiction) | [∅](axiomas.txt#L283) |
| [`Audit.Examples.absent_supports`](../Audit/Examples.lean#L12) | [Firma](firmas/General.md#auditexamplesabsent_supports) | [∅](axiomas.txt#L284) |
| [`Audit.Examples.possibilities_without_actuality`](../Audit/Examples.lean#L16) | [Firma](firmas/General.md#auditexamplespossibilities_without_actuality) | [∅](axiomas.txt#L285) |
| [`Audit.Examples.sample_bits`](../Audit/Examples.lean#L24) | [Firma](firmas/General.md#auditexamplessample_bits) | [∅](axiomas.txt#L286) |
| [`Audit.Examples.concrete_difference`](../Audit/Examples.lean#L27) | [Firma](firmas/General.md#auditexamplesconcrete_difference) | [P C Q](axiomas.txt#L287) |
| [`Audit.Examples.negative_sat`](../Audit/Examples.lean#L34) | [Firma](firmas/General.md#auditexamplesnegative_sat) | [P C](axiomas.txt#L288) |
| [`Audit.Examples.empty_word_rejected`](../Audit/Examples.lean#L39) | [Firma](firmas/General.md#auditexamplesempty_word_rejected) | [P C Q](axiomas.txt#L289) |
| [`Audit.Examples.free_variable_rejected`](../Audit/Examples.lean#L42) | [Firma](firmas/General.md#auditexamplesfree_variable_rejected) | [P C](axiomas.txt#L290) |
| [`Audit.Examples.quantifier_order`](../Audit/Examples.lean#L49) | [Firma](firmas/General.md#auditexamplesquantifier_order) | [P C](axiomas.txt#L291) |

## [Audit/Executable.lean](../Audit/Executable.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Executable.treeCheck_eq_A`](../Audit/Executable.lean#L14) | [Firma](firmas/General.md#auditexecutabletreecheck_eq_a) | [P C Q](axiomas.txt#L292) |
| [`Audit.Executable.runSAT_eq`](../Audit/Executable.lean#L21) | [Firma](firmas/General.md#auditexecutablerunsat_eq) | [P C Q](axiomas.txt#L293) |
| [`Audit.Executable.runSAT_spec`](../Audit/Executable.lean#L24) | [Firma](firmas/General.md#auditexecutablerunsat_spec) | [P C Q](axiomas.txt#L294) |
| [`Audit.Executable.visit_spec`](../Audit/Executable.lean#L36) | [Firma](firmas/General.md#auditexecutablevisit_spec) | [∅](axiomas.txt#L295) |
| [`Audit.Executable.measured_spec`](../Audit/Executable.lean#L47) | [Firma](firmas/General.md#auditexecutablemeasured_spec) | [P C](axiomas.txt#L296) |
| [`Audit.Executable.measured_correct`](../Audit/Executable.lean#L52) | [Firma](firmas/General.md#auditexecutablemeasured_correct) | [P C Q](axiomas.txt#L297) |
| [`Audit.Executable.exact_leaves`](../Audit/Executable.lean#L57) | [Firma](firmas/General.md#auditexecutableexact_leaves) | [P C](axiomas.txt#L298) |
| [`Audit.Executable.family_size`](../Audit/Executable.lean#L66) | [Firma](firmas/General.md#auditexecutablefamily_size) | [P C Q](axiomas.txt#L299) |
| [`Audit.Executable.family_yes`](../Audit/Executable.lean#L71) | [Firma](firmas/General.md#auditexecutablefamily_yes) | [P C](axiomas.txt#L300) |
| [`Audit.Executable.shift_clock`](../Audit/Executable.lean#L75) | [Firma](firmas/General.md#auditexecutableshift_clock) | [P C Q](axiomas.txt#L301) |
| [`Audit.Executable.exhaustive_cost`](../Audit/Executable.lean#L83) | [Firma](firmas/General.md#auditexecutableexhaustive_cost) | [P C Q](axiomas.txt#L302) |
| [`Audit.Executable.no_leaf_clock`](../Audit/Executable.lean#L91) | [Firma](firmas/General.md#auditexecutableno_leaf_clock) | [P C Q](axiomas.txt#L303) |

## [Audit/Existence.lean](../Audit/Existence.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Existence.steps_iff`](../Audit/Existence.lean#L30) | [Firma](firmas/General.md#auditexistencesteps_iff) | [P Q](axiomas.txt#L304) |
| [`Audit.Existence.combined_derivation`](../Audit/Existence.lean#L55) | [Firma](firmas/General.md#auditexistencecombined_derivation) | [P Q](axiomas.txt#L305) |
| [`Audit.Existence.positive_witness`](../Audit/Existence.lean#L64) | [Firma](firmas/General.md#auditexistencepositive_witness) | [P Q](axiomas.txt#L306) |
| [`Audit.Existence.some_system`](../Audit/Existence.lean#L75) | [Firma](firmas/General.md#auditexistencesome_system) | [P Q](axiomas.txt#L307) |
| [`Audit.Existence.negative_witness`](../Audit/Existence.lean#L81) | [Firma](firmas/General.md#auditexistencenegative_witness) | [P C Q](axiomas.txt#L308) |
| [`Audit.Existence.all_sources_unsound`](../Audit/Existence.lean#L90) | [Firma](firmas/General.md#auditexistenceall_sources_unsound) | [P C Q](axiomas.txt#L309) |
| [`Audit.Existence.no_faithful_all_names`](../Audit/Existence.lean#L96) | [Firma](firmas/General.md#auditexistenceno_faithful_all_names) | [P C Q](axiomas.txt#L310) |
| [`Audit.Existence.sound_derivation`](../Audit/Existence.lean#L103) | [Firma](firmas/General.md#auditexistencesound_derivation) | [P C Q](axiomas.txt#L311) |
| [`Audit.Existence.faithful_pool_iff`](../Audit/Existence.lean#L107) | [Firma](firmas/General.md#auditexistencefaithful_pool_iff) | [P C Q](axiomas.txt#L312) |
| [`Audit.Existence.left_iff`](../Audit/Existence.lean#L125) | [Firma](firmas/General.md#auditexistenceleft_iff) | [P C Q](axiomas.txt#L313) |
| [`Audit.Existence.faithful_existence_iff`](../Audit/Existence.lean#L141) | [Firma](firmas/General.md#auditexistencefaithful_existence_iff) | [P C Q](axiomas.txt#L314) |
| [`Audit.Existence.minimal_faithful_iff`](../Audit/Existence.lean#L149) | [Firma](firmas/General.md#auditexistenceminimal_faithful_iff) | [P C Q](axiomas.txt#L315) |
| [`Audit.Existence.faithful_iff_tqbf`](../Audit/Existence.lean#L158) | [Firma](firmas/General.md#auditexistencefaithful_iff_tqbf) | [P C Q](axiomas.txt#L316) |

## [Audit/Exp/Bounds.lean](../Audit/Exp/Bounds.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Exponential.SingleExp.polynomial`](../Audit/Exp/Bounds.lean#L20) | [Firma](firmas/Exp.md#auditexponentialsingleexppolynomial) | [∅](axiomas.txt#L317) |
| [`Audit.Exponential.SingleExp.power`](../Audit/Exp/Bounds.lean#L23) | [Firma](firmas/Exp.md#auditexponentialsingleexppower) | [∅](axiomas.txt#L318) |
| [`Audit.Exponential.SingleExp.enlarge`](../Audit/Exp/Bounds.lean#L26) | [Firma](firmas/Exp.md#auditexponentialsingleexpenlarge) | [∅](axiomas.txt#L319) |
| [`Audit.Exponential.SingleExp.mul`](../Audit/Exp/Bounds.lean#L30) | [Firma](firmas/Exp.md#auditexponentialsingleexpmul) | [P](axiomas.txt#L320) |
| [`Audit.Exponential.SingleExp.add`](../Audit/Exp/Bounds.lean#L38) | [Firma](firmas/Exp.md#auditexponentialsingleexpadd) | [P C Q](axiomas.txt#L321) |
| [`Audit.Exponential.SingleExp.after`](../Audit/Exp/Bounds.lean#L51) | [Firma](firmas/Exp.md#auditexponentialsingleexpafter) | [P C Q](axiomas.txt#L322) |
| [`Audit.Exponential.SingleExp.clock`](../Audit/Exp/Bounds.lean#L61) | [Firma](firmas/Exp.md#auditexponentialsingleexpclock) | [∅](axiomas.txt#L323) |
| [`Audit.Exponential.space_to_exp`](../Audit/Exp/Bounds.lean#L70) | [Firma](firmas/Exp.md#auditexponentialspace_to_exp) | [P C Q](axiomas.txt#L324) |

## [Audit/Exp/Complete.lean](../Audit/Exp/Complete.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Exponential.zero_prefix`](../Audit/Exp/Complete.lean#L12) | [Firma](firmas/Exp.md#auditexponentialzero_prefix) | [P](axiomas.txt#L325) |
| [`Audit.Exponential.instance_length`](../Audit/Exp/Complete.lean#L20) | [Firma](firmas/Exp.md#auditexponentialinstance_length) | [P C Q](axiomas.txt#L326) |
| [`Audit.Exponential.can_instance`](../Audit/Exp/Complete.lean#L25) | [Firma](firmas/Exp.md#auditexponentialcan_instance) | [P C Q](axiomas.txt#L327) |
| [`Audit.Exponential.can_rebuild`](../Audit/Exp/Complete.lean#L34) | [Firma](firmas/Exp.md#auditexponentialcan_rebuild) | [P C Q](axiomas.txt#L328) |
| [`Audit.Exponential.rebuild_spec`](../Audit/Exp/Complete.lean#L38) | [Firma](firmas/Exp.md#auditexponentialrebuild_spec) | [P C](axiomas.txt#L329) |
| [`Audit.Exponential.can_bounded`](../Audit/Exp/Complete.lean#L46) | [Firma](firmas/Exp.md#auditexponentialcan_bounded) | [P C Q](axiomas.txt#L330) |
| [`Audit.Exponential.E_in_EXP`](../Audit/Exp/Complete.lean#L53) | [Firma](firmas/Exp.md#auditexponentiale_in_exp) | [P C Q](axiomas.txt#L331) |
| [`Audit.Exponential.E_correct`](../Audit/Exp/Complete.lean#L59) | [Firma](firmas/Exp.md#auditexponentiale_correct) | [P C](axiomas.txt#L332) |
| [`Audit.Exponential.E_hard`](../Audit/Exp/Complete.lean#L70) | [Firma](firmas/Exp.md#auditexponentiale_hard) | [P C Q](axiomas.txt#L333) |
| [`Audit.Exponential.exp_complete_exists`](../Audit/Exp/Complete.lean#L82) | [Firma](firmas/Exp.md#auditexponentialexp_complete_exists) | [P C Q](axiomas.txt#L334) |
| [`Audit.Exponential.exp_lower_TQBF_iff`](../Audit/Exp/Complete.lean#L89) | [Firma](firmas/Exp.md#auditexponentialexp_lower_tqbf_iff) | [P C Q](axiomas.txt#L335) |

## [Audit/Exp/Hierarchy.lean](../Audit/Exp/Hierarchy.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Exponential.can_selfInput`](../Audit/Exp/Hierarchy.lean#L13) | [Firma](firmas/Exp.md#auditexponentialcan_selfinput) | [P C Q](axiomas.txt#L336) |
| [`Audit.Exponential.self_spec`](../Audit/Exp/Hierarchy.lean#L17) | [Firma](firmas/Exp.md#auditexponentialself_spec) | [P C](axiomas.txt#L337) |
| [`Audit.Exponential.uniform_invert`](../Audit/Exp/Hierarchy.lean#L26) | [Firma](firmas/Exp.md#auditexponentialuniform_invert) | [P C Q](axiomas.txt#L338) |
| [`Audit.Exponential.self_word`](../Audit/Exp/Hierarchy.lean#L42) | [Firma](firmas/Exp.md#auditexponentialself_word) | [P C Q](axiomas.txt#L339) |
| [`Audit.Exponential.diagonal_outside`](../Audit/Exp/Hierarchy.lean#L56) | [Firma](firmas/Exp.md#auditexponentialdiagonal_outside) | [P C Q](axiomas.txt#L340) |
| [`Audit.Exponential.uniform_time_hierarchy`](../Audit/Exp/Hierarchy.lean#L70) | [Firma](firmas/Exp.md#auditexponentialuniform_time_hierarchy) | [P C Q](axiomas.txt#L341) |
| [`Audit.Exponential.time_hierarchy`](../Audit/Exp/Hierarchy.lean#L76) | [Firma](firmas/Exp.md#auditexponentialtime_hierarchy) | [P C Q](axiomas.txt#L342) |

## [Audit/Exp/Padding.lean](../Audit/Exp/Padding.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Exponential.double_trace`](../Audit/Exp/Padding.lean#L23) | [Firma](firmas/Exp.md#auditexponentialdouble_trace) | [P C Q](axiomas.txt#L343) |
| [`Audit.Exponential.padding_trace`](../Audit/Exp/Padding.lean#L39) | [Firma](firmas/Exp.md#auditexponentialpadding_trace) | [P C Q](axiomas.txt#L344) |
| [`Audit.Exponential.storage_exp`](../Audit/Exp/Padding.lean#L45) | [Firma](firmas/Exp.md#auditexponentialstorage_exp) | [P C Q](axiomas.txt#L345) |
| [`Audit.Exponential.padding_machine`](../Audit/Exp/Padding.lean#L48) | [Firma](firmas/Exp.md#auditexponentialpadding_machine) | [P C Q](axiomas.txt#L346) |
| [`Audit.Exponential.uniform_padding`](../Audit/Exp/Padding.lean#L72) | [Firma](firmas/Exp.md#auditexponentialuniform_padding) | [P C Q](axiomas.txt#L347) |
| [`Audit.Exponential.padding_exp`](../Audit/Exp/Padding.lean#L92) | [Firma](firmas/Exp.md#auditexponentialpadding_exp) | [P C Q](axiomas.txt#L348) |
| [`Audit.Exponential.padding_iff`](../Audit/Exp/Padding.lean#L97) | [Firma](firmas/Exp.md#auditexponentialpadding_iff) | [P C Q](axiomas.txt#L349) |

## [Audit/Exp/Substitution.lean](../Audit/Exp/Substitution.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Exponential.approx_agrees`](../Audit/Exp/Substitution.lean#L16) | [Firma](firmas/Exp.md#auditexponentialapprox_agrees) | [P C Q](axiomas.txt#L350) |
| [`Audit.Exponential.can_advance`](../Audit/Exp/Substitution.lean#L31) | [Firma](firmas/Exp.md#auditexponentialcan_advance) | [P C Q](axiomas.txt#L351) |
| [`Audit.Exponential.can_traceAt`](../Audit/Exp/Substitution.lean#L44) | [Firma](firmas/Exp.md#auditexponentialcan_traceat) | [P C Q](axiomas.txt#L352) |
| [`Audit.Exponential.can_answer`](../Audit/Exp/Substitution.lean#L60) | [Firma](firmas/Exp.md#auditexponentialcan_answer) | [P C Q](axiomas.txt#L353) |
| [`Audit.Exponential.space_oracle_exp`](../Audit/Exp/Substitution.lean#L63) | [Firma](firmas/Exp.md#auditexponentialspace_oracle_exp) | [P C Q](axiomas.txt#L354) |
| [`Audit.Exponential.exp_chain`](../Audit/Exp/Substitution.lean#L86) | [Firma](firmas/Exp.md#auditexponentialexp_chain) | [P C Q](axiomas.txt#L355) |
| [`Audit.Exponential.exp_complete_collapse`](../Audit/Exp/Substitution.lean#L90) | [Firma](firmas/Exp.md#auditexponentialexp_complete_collapse) | [P C Q](axiomas.txt#L356) |

## [Audit/Hardness/Actions.lean](../Audit/Hardness/Actions.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.eval_assign`](../Audit/Hardness/Actions.lean#L15) | [Firma](firmas/Hardness.md#audithardnesseval_assign) | [P C Q](axiomas.txt#L357) |
| [`Audit.Hardness.eval_copy`](../Audit/Hardness/Actions.lean#L21) | [Firma](firmas/Hardness.md#audithardnesseval_copy) | [P C Q](axiomas.txt#L358) |
| [`Audit.Hardness.eval_setBits`](../Audit/Hardness/Actions.lean#L23) | [Firma](firmas/Hardness.md#audithardnesseval_setbits) | [P C Q](axiomas.txt#L359) |
| [`Audit.Hardness.scope_assign`](../Audit/Hardness/Actions.lean#L28) | [Firma](firmas/Hardness.md#audithardnessscope_assign) | [P C Q](axiomas.txt#L360) |
| [`Audit.Hardness.scope_copy`](../Audit/Hardness/Actions.lean#L32) | [Firma](firmas/Hardness.md#audithardnessscope_copy) | [P C Q](axiomas.txt#L361) |
| [`Audit.Hardness.scope_setBits`](../Audit/Hardness/Actions.lean#L36) | [Firma](firmas/Hardness.md#audithardnessscope_setbits) | [P C Q](axiomas.txt#L362) |
| [`Audit.Hardness.field_end`](../Audit/Hardness/Actions.lean#L60) | [Firma](firmas/Hardness.md#audithardnessfield_end) | [P C](axiomas.txt#L363) |
| [`Audit.Hardness.field_pop`](../Audit/Hardness/Actions.lean#L63) | [Firma](firmas/Hardness.md#audithardnessfield_pop) | [P C](axiomas.txt#L364) |
| [`Audit.Hardness.field_push`](../Audit/Hardness/Actions.lean#L67) | [Firma](firmas/Hardness.md#audithardnessfield_push) | [P C](axiomas.txt#L365) |
| [`Audit.Hardness.eval_shifted`](../Audit/Hardness/Actions.lean#L71) | [Firma](firmas/Hardness.md#audithardnesseval_shifted) | [P C Q](axiomas.txt#L366) |
| [`Audit.Hardness.scope_shifted`](../Audit/Hardness/Actions.lean#L91) | [Firma](firmas/Hardness.md#audithardnessscope_shifted) | [P C Q](axiomas.txt#L367) |
| [`Audit.Hardness.eval_action`](../Audit/Hardness/Actions.lean#L100) | [Firma](firmas/Hardness.md#audithardnesseval_action) | [P C Q](axiomas.txt#L368) |
| [`Audit.Hardness.scope_action`](../Audit/Hardness/Actions.lean#L113) | [Firma](firmas/Hardness.md#audithardnessscope_action) | [P C Q](axiomas.txt#L369) |
| [`Audit.Hardness.eval_update`](../Audit/Hardness/Actions.lean#L123) | [Firma](firmas/Hardness.md#audithardnesseval_update) | [P C Q](axiomas.txt#L370) |
| [`Audit.Hardness.scope_update`](../Audit/Hardness/Actions.lean#L132) | [Firma](firmas/Hardness.md#audithardnessscope_update) | [P C Q](axiomas.txt#L371) |

## [Audit/Hardness/Blocks.lean](../Audit/Hardness/Blocks.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.tab_length`](../Audit/Hardness/Blocks.lean#L9) | [Firma](firmas/Hardness.md#audithardnesstab_length) | [P](axiomas.txt#L372) |
| [`Audit.Hardness.tab_bit`](../Audit/Hardness/Blocks.lean#L11) | [Firma](firmas/Hardness.md#audithardnesstab_bit) | [P C](axiomas.txt#L373) |
| [`Audit.Hardness.bit_append_left`](../Audit/Hardness/Blocks.lean#L23) | [Firma](firmas/Hardness.md#audithardnessbit_append_left) | [P C](axiomas.txt#L374) |
| [`Audit.Hardness.bit_append_right`](../Audit/Hardness/Blocks.lean#L26) | [Firma](firmas/Hardness.md#audithardnessbit_append_right) | [P C](axiomas.txt#L375) |
| [`Audit.Hardness.contains_tab`](../Audit/Hardness/Blocks.lean#L30) | [Firma](firmas/Hardness.md#audithardnesscontains_tab) | [P C](axiomas.txt#L376) |
| [`Audit.Hardness.contains_append`](../Audit/Hardness/Blocks.lean#L37) | [Firma](firmas/Hardness.md#audithardnesscontains_append) | [P C Q](axiomas.txt#L377) |
| [`Audit.Hardness.Contains.extend`](../Audit/Hardness/Blocks.lean#L56) | [Firma](firmas/Hardness.md#audithardnesscontainsextend) | [P C Q](axiomas.txt#L378) |
| [`Audit.Hardness.contains_new`](../Audit/Hardness/Blocks.lean#L60) | [Firma](firmas/Hardness.md#audithardnesscontains_new) | [P C](axiomas.txt#L379) |
| [`Audit.Hardness.contains_extension`](../Audit/Hardness/Blocks.lean#L64) | [Firma](firmas/Hardness.md#audithardnesscontains_extension) | [P C](axiomas.txt#L380) |
| [`Audit.Hardness.same_of_contains`](../Audit/Hardness/Blocks.lean#L67) | [Firma](firmas/Hardness.md#audithardnesssame_of_contains) | [P C Q](axiomas.txt#L381) |
| [`Audit.Hardness.Same.transfer`](../Audit/Hardness/Blocks.lean#L71) | [Firma](firmas/Hardness.md#audithardnesssametransfer) | [P C Q](axiomas.txt#L382) |
| [`Audit.Hardness.block_pos`](../Audit/Hardness/Blocks.lean#L79) | [Firma](firmas/Hardness.md#audithardnessblock_pos) | [P C Q](axiomas.txt#L383) |
| [`Audit.Hardness.stack_length`](../Audit/Hardness/Blocks.lean#L97) | [Firma](firmas/Hardness.md#audithardnessstack_length) | [P C](axiomas.txt#L384) |
| [`Audit.Hardness.serial_length`](../Audit/Hardness/Blocks.lean#L100) | [Firma](firmas/Hardness.md#audithardnessserial_length) | [P C Q](axiomas.txt#L385) |
| [`Audit.Hardness.rep_iff`](../Audit/Hardness/Blocks.lean#L111) | [Firma](firmas/Hardness.md#audithardnessrep_iff) | [P C Q](axiomas.txt#L386) |
| [`Audit.Hardness.stack_iff`](../Audit/Hardness/Blocks.lean#L118) | [Firma](firmas/Hardness.md#audithardnessstack_iff) | [P C Q](axiomas.txt#L387) |
| [`Audit.Hardness.out_bit`](../Audit/Hardness/Blocks.lean#L124) | [Firma](firmas/Hardness.md#audithardnessout_bit) | [P C Q](axiomas.txt#L388) |

## [Audit/Hardness/Build.lean](../Audit/Hardness/Build.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.write_append`](../Audit/Hardness/Build.lean#L11) | [Firma](firmas/Hardness.md#audithardnesswrite_append) | [P](axiomas.txt#L389) |
| [`Audit.Hardness.write_front`](../Audit/Hardness/Build.lean#L22) | [Firma](firmas/Hardness.md#audithardnesswrite_front) | [P](axiomas.txt#L390) |
| [`Audit.Hardness.write_var`](../Audit/Hardness/Build.lean#L25) | [Firma](firmas/Hardness.md#audithardnesswrite_var) | [P](axiomas.txt#L391) |
| [`Audit.Hardness.conj_width`](../Audit/Hardness/Build.lean#L32) | [Firma](firmas/Hardness.md#audithardnessconj_width) | [P](axiomas.txt#L392) |
| [`Audit.Hardness.build_var`](../Audit/Hardness/Build.lean#L41) | [Firma](firmas/Hardness.md#audithardnessbuild_var) | [P C Q](axiomas.txt#L393) |
| [`Audit.Hardness.build_literal`](../Audit/Hardness/Build.lean#L48) | [Firma](firmas/Hardness.md#audithardnessbuild_literal) | [P C Q](axiomas.txt#L394) |
| [`Audit.Hardness.build_neg`](../Audit/Hardness/Build.lean#L52) | [Firma](firmas/Hardness.md#audithardnessbuild_neg) | [P C Q](axiomas.txt#L395) |
| [`Audit.Hardness.build_conj`](../Audit/Hardness/Build.lean#L55) | [Firma](firmas/Hardness.md#audithardnessbuild_conj) | [P C Q](axiomas.txt#L396) |
| [`Audit.Hardness.build_disj`](../Audit/Hardness/Build.lean#L63) | [Firma](firmas/Hardness.md#audithardnessbuild_disj) | [P C Q](axiomas.txt#L397) |
| [`Audit.Hardness.build_equalBit`](../Audit/Hardness/Build.lean#L71) | [Firma](firmas/Hardness.md#audithardnessbuild_equalbit) | [P C Q](axiomas.txt#L398) |
| [`Audit.Hardness.build_mux`](../Audit/Hardness/Build.lean#L75) | [Firma](firmas/Hardness.md#audithardnessbuild_mux) | [P C Q](axiomas.txt#L399) |
| [`Audit.Hardness.chain_width`](../Audit/Hardness/Build.lean#L83) | [Firma](firmas/Hardness.md#audithardnesschain_width) | [P C Q](axiomas.txt#L400) |
| [`Audit.Hardness.build_chain`](../Audit/Hardness/Build.lean#L94) | [Firma](firmas/Hardness.md#audithardnessbuild_chain) | [P C Q](axiomas.txt#L401) |
| [`Audit.Hardness.build_every`](../Audit/Hardness/Build.lean#L118) | [Firma](firmas/Hardness.md#audithardnessbuild_every) | [P C Q](axiomas.txt#L402) |

## [Audit/Hardness/BuildReach.lean](../Audit/Hardness/BuildReach.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.build_link`](../Audit/Hardness/BuildReach.lean#L12) | [Firma](firmas/Hardness.md#audithardnessbuild_link) | [P C Q](axiomas.txt#L403) |
| [`Audit.Hardness.next_eq`](../Audit/Hardness/BuildReach.lean#L23) | [Firma](firmas/Hardness.md#audithardnessnext_eq) | [P C Q](axiomas.txt#L404) |
| [`Audit.Hardness.bottomUp_eq`](../Audit/Hardness/BuildReach.lean#L33) | [Firma](firmas/Hardness.md#audithardnessbottomup_eq) | [P C Q](axiomas.txt#L405) |
| [`Audit.Hardness.build_reach`](../Audit/Hardness/BuildReach.lean#L44) | [Firma](firmas/Hardness.md#audithardnessbuild_reach) | [P C Q](axiomas.txt#L406) |
| [`Audit.Hardness.build_tab`](../Audit/Hardness/BuildReach.lean#L58) | [Firma](firmas/Hardness.md#audithardnessbuild_tab) | [P C Q](axiomas.txt#L407) |
| [`Audit.Hardness.build_stack`](../Audit/Hardness/BuildReach.lean#L70) | [Firma](firmas/Hardness.md#audithardnessbuild_stack) | [P C Q](axiomas.txt#L408) |
| [`Audit.Hardness.build_start`](../Audit/Hardness/BuildReach.lean#L75) | [Firma](firmas/Hardness.md#audithardnessbuild_start) | [P C Q](axiomas.txt#L409) |
| [`Audit.Hardness.build_matrix`](../Audit/Hardness/BuildReach.lean#L80) | [Firma](firmas/Hardness.md#audithardnessbuild_matrix) | [P C Q](axiomas.txt#L410) |
| [`Audit.Hardness.build_rounds`](../Audit/Hardness/BuildReach.lean#L89) | [Firma](firmas/Hardness.md#audithardnessbuild_rounds) | [P C Q](axiomas.txt#L411) |
| [`Audit.Hardness.build_quantifiers`](../Audit/Hardness/BuildReach.lean#L111) | [Firma](firmas/Hardness.md#audithardnessbuild_quantifiers) | [P C Q](axiomas.txt#L412) |
| [`Audit.Hardness.build_instance`](../Audit/Hardness/BuildReach.lean#L117) | [Firma](firmas/Hardness.md#audithardnessbuild_instance) | [P C Q](axiomas.txt#L413) |
| [`Audit.Hardness.build_reduce`](../Audit/Hardness/BuildReach.lean#L126) | [Firma](firmas/Hardness.md#audithardnessbuild_reduce) | [P C Q](axiomas.txt#L414) |

## [Audit/Hardness/BuildStep.lean](../Audit/Hardness/BuildStep.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.build_assign`](../Audit/Hardness/BuildStep.lean#L11) | [Firma](firmas/Hardness.md#audithardnessbuild_assign) | [P C Q](axiomas.txt#L415) |
| [`Audit.Hardness.build_copy`](../Audit/Hardness/BuildStep.lean#L15) | [Firma](firmas/Hardness.md#audithardnessbuild_copy) | [P C Q](axiomas.txt#L416) |
| [`Audit.Hardness.build_setBits`](../Audit/Hardness/BuildStep.lean#L19) | [Firma](firmas/Hardness.md#audithardnessbuild_setbits) | [P C Q](axiomas.txt#L417) |
| [`Audit.Hardness.build_shift`](../Audit/Hardness/BuildStep.lean#L23) | [Firma](firmas/Hardness.md#audithardnessbuild_shift) | [P C Q](axiomas.txt#L418) |
| [`Audit.Hardness.build_action`](../Audit/Hardness/BuildStep.lean#L36) | [Firma](firmas/Hardness.md#audithardnessbuild_action) | [P C Q](axiomas.txt#L419) |
| [`Audit.Hardness.build_control`](../Audit/Hardness/BuildStep.lean#L41) | [Firma](firmas/Hardness.md#audithardnessbuild_control) | [P C Q](axiomas.txt#L420) |
| [`Audit.Hardness.build_update`](../Audit/Hardness/BuildStep.lean#L50) | [Firma](firmas/Hardness.md#audithardnessbuild_update) | [P C Q](axiomas.txt#L421) |
| [`Audit.Hardness.build_pop`](../Audit/Hardness/BuildStep.lean#L60) | [Firma](firmas/Hardness.md#audithardnessbuild_pop) | [P C Q](axiomas.txt#L422) |
| [`Audit.Hardness.build_instruction`](../Audit/Hardness/BuildStep.lean#L65) | [Firma](firmas/Hardness.md#audithardnessbuild_instruction) | [P C Q](axiomas.txt#L423) |
| [`Audit.Hardness.build_blockSize`](../Audit/Hardness/BuildStep.lean#L75) | [Firma](firmas/Hardness.md#audithardnessbuild_blocksize) | [P C Q](axiomas.txt#L424) |
| [`Audit.Hardness.build_dispatch`](../Audit/Hardness/BuildStep.lean#L79) | [Firma](firmas/Hardness.md#audithardnessbuild_dispatch) | [P C Q](axiomas.txt#L425) |
| [`Audit.Hardness.build_transition`](../Audit/Hardness/BuildStep.lean#L88) | [Firma](firmas/Hardness.md#audithardnessbuild_transition) | [P C Q](axiomas.txt#L426) |

## [Audit/Hardness/Clock.lean](../Audit/Hardness/Clock.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.mem_words`](../Audit/Hardness/Clock.lean#L15) | [Firma](firmas/Hardness.md#audithardnessmem_words) | [P Q](axiomas.txt#L427) |
| [`Audit.Hardness.mem_shortWords`](../Audit/Hardness/Clock.lean#L24) | [Firma](firmas/Hardness.md#audithardnessmem_shortwords) | [P C Q](axiomas.txt#L428) |
| [`Audit.Hardness.short_count`](../Audit/Hardness/Clock.lean#L36) | [Firma](firmas/Hardness.md#audithardnessshort_count) | [P C Q](axiomas.txt#L429) |
| [`Audit.Hardness.flat_count`](../Audit/Hardness/Clock.lean#L51) | [Firma](firmas/Hardness.md#audithardnessflat_count) | [P](axiomas.txt#L430) |
| [`Audit.Hardness.live_bound`](../Audit/Hardness/Clock.lean#L57) | [Firma](firmas/Hardness.md#audithardnesslive_bound) | [P C Q](axiomas.txt#L431) |
| [`Audit.Hardness.mem_live`](../Audit/Hardness/Clock.lean#L64) | [Firma](firmas/Hardness.md#audithardnessmem_live) | [P C Q](axiomas.txt#L432) |
| [`Audit.Hardness.later_halts`](../Audit/Hardness/Clock.lean#L76) | [Firma](firmas/Hardness.md#audithardnesslater_halts) | [P C Q](axiomas.txt#L433) |
| [`Audit.Hardness.cycle_halts`](../Audit/Hardness/Clock.lean#L81) | [Firma](firmas/Hardness.md#audithardnesscycle_halts) | [P C Q](axiomas.txt#L434) |
| [`Audit.Hardness.space_clock`](../Audit/Hardness/Clock.lean#L96) | [Firma](firmas/Hardness.md#audithardnessspace_clock) | [P C Q](axiomas.txt#L435) |

## [Audit/Hardness/Link.lean](../Audit/Hardness/Link.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.Contains.unique`](../Audit/Hardness/Link.lean#L26) | [Firma](firmas/Hardness.md#audithardnesscontainsunique) | [P C Q](axiomas.txt#L436) |
| [`Audit.Hardness.scope_link`](../Audit/Hardness/Link.lean#L33) | [Firma](firmas/Hardness.md#audithardnessscope_link) | [P C Q](axiomas.txt#L437) |
| [`Audit.Hardness.extended_size`](../Audit/Hardness/Link.lean#L41) | [Firma](firmas/Hardness.md#audithardnessextended_size) | [P C Q](axiomas.txt#L438) |
| [`Audit.Hardness.flag_value`](../Audit/Hardness/Link.lean#L48) | [Firma](firmas/Hardness.md#audithardnessflag_value) | [P C](axiomas.txt#L439) |
| [`Audit.Hardness.copy_from`](../Audit/Hardness/Link.lean#L55) | [Firma](firmas/Hardness.md#audithardnesscopy_from) | [P C Q](axiomas.txt#L440) |
| [`Audit.Hardness.link_spec`](../Audit/Hardness/Link.lean#L60) | [Firma](firmas/Hardness.md#audithardnesslink_spec) | [P C Q](axiomas.txt#L441) |
| [`Audit.Hardness.fill_pair`](../Audit/Hardness/Link.lean#L82) | [Firma](firmas/Hardness.md#audithardnessfill_pair) | [P C Q](axiomas.txt#L442) |
| [`Audit.Hardness.link_realizable`](../Audit/Hardness/Link.lean#L89) | [Firma](firmas/Hardness.md#audithardnesslink_realizable) | [P C Q](axiomas.txt#L443) |

## [Audit/Hardness/Logic.lean](../Audit/Hardness/Logic.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.eval_lit`](../Audit/Hardness/Logic.lean#L26) | [Firma](firmas/Hardness.md#audithardnesseval_lit) | [P C](axiomas.txt#L444) |
| [`Audit.Hardness.eval_conj`](../Audit/Hardness/Logic.lean#L29) | [Firma](firmas/Hardness.md#audithardnesseval_conj) | [P C](axiomas.txt#L445) |
| [`Audit.Hardness.eval_equal`](../Audit/Hardness/Logic.lean#L32) | [Firma](firmas/Hardness.md#audithardnesseval_equal) | [P C](axiomas.txt#L446) |
| [`Audit.Hardness.eval_mux`](../Audit/Hardness/Logic.lean#L36) | [Firma](firmas/Hardness.md#audithardnesseval_mux) | [P C](axiomas.txt#L447) |
| [`Audit.Hardness.eval_every`](../Audit/Hardness/Logic.lean#L40) | [Firma](firmas/Hardness.md#audithardnesseval_every) | [P C Q](axiomas.txt#L448) |
| [`Audit.Hardness.scope_lit`](../Audit/Hardness/Logic.lean#L52) | [Firma](firmas/Hardness.md#audithardnessscope_lit) | [∅](axiomas.txt#L449) |
| [`Audit.Hardness.scope_equal`](../Audit/Hardness/Logic.lean#L55) | [Firma](firmas/Hardness.md#audithardnessscope_equal) | [∅](axiomas.txt#L450) |
| [`Audit.Hardness.scope_mux`](../Audit/Hardness/Logic.lean#L58) | [Firma](firmas/Hardness.md#audithardnessscope_mux) | [∅](axiomas.txt#L451) |
| [`Audit.Hardness.scope_every`](../Audit/Hardness/Logic.lean#L61) | [Firma](firmas/Hardness.md#audithardnessscope_every) | [P C Q](axiomas.txt#L452) |
| [`Audit.Hardness.scope_mono`](../Audit/Hardness/Logic.lean#L67) | [Firma](firmas/Hardness.md#audithardnessscope_mono) | [∅](axiomas.txt#L453) |
| [`Audit.Hardness.eval_append`](../Audit/Hardness/Logic.lean#L73) | [Firma](firmas/Hardness.md#audithardnesseval_append) | [P C](axiomas.txt#L454) |
| [`Audit.Hardness.pull_conj`](../Audit/Hardness/Logic.lean#L80) | [Firma](firmas/Hardness.md#audithardnesspull_conj) | [P C](axiomas.txt#L455) |
| [`Audit.Hardness.exBlock_spec`](../Audit/Hardness/Logic.lean#L104) | [Firma](firmas/Hardness.md#audithardnessexblock_spec) | [P C Q](axiomas.txt#L456) |

## [Audit/Hardness/Reach.lean](../Audit/Hardness/Reach.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.round_length`](../Audit/Hardness/Reach.lean#L21) | [Firma](firmas/Hardness.md#audithardnessround_length) | [P C Q](axiomas.txt#L457) |
| [`Audit.Hardness.scope_reach`](../Audit/Hardness/Reach.lean#L26) | [Firma](firmas/Hardness.md#audithardnessscope_reach) | [P C Q](axiomas.txt#L458) |
| [`Audit.Hardness.checks_more`](../Audit/Hardness/Reach.lean#L40) | [Firma](firmas/Hardness.md#audithardnesschecks_more) | [P C Q](axiomas.txt#L459) |
| [`Audit.Hardness.checks_iff`](../Audit/Hardness/Reach.lean#L66) | [Firma](firmas/Hardness.md#audithardnesschecks_iff) | [P C Q](axiomas.txt#L460) |

## [Audit/Hardness/Reduction.lean](../Audit/Hardness/Reduction.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.scope_conditions`](../Audit/Hardness/Reduction.lean#L28) | [Firma](firmas/Hardness.md#audithardnessscope_conditions) | [P C Q](axiomas.txt#L461) |
| [`Audit.Hardness.scope_matrix`](../Audit/Hardness/Reduction.lean#L33) | [Firma](firmas/Hardness.md#audithardnessscope_matrix) | [P C Q](axiomas.txt#L462) |
| [`Audit.Hardness.eval_conditions`](../Audit/Hardness/Reduction.lean#L40) | [Firma](firmas/Hardness.md#audithardnesseval_conditions) | [P C Q](axiomas.txt#L463) |
| [`Audit.Hardness.instance_iff`](../Audit/Hardness/Reduction.lean#L46) | [Firma](firmas/Hardness.md#audithardnessinstance_iff) | [P C Q](axiomas.txt#L464) |
| [`Audit.Hardness.instance_correct`](../Audit/Hardness/Reduction.lean#L60) | [Firma](firmas/Hardness.md#audithardnessinstance_correct) | [P C Q](axiomas.txt#L465) |
| [`Audit.Hardness.reduce_correct`](../Audit/Hardness/Reduction.lean#L87) | [Firma](firmas/Hardness.md#audithardnessreduce_correct) | [P C Q](axiomas.txt#L466) |

## [Audit/Hardness/Transition.lean](../Audit/Hardness/Transition.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hardness.eval_pop`](../Audit/Hardness/Transition.lean#L35) | [Firma](firmas/Hardness.md#audithardnesseval_pop) | [P C Q](axiomas.txt#L467) |
| [`Audit.Hardness.eval_instruction`](../Audit/Hardness/Transition.lean#L44) | [Firma](firmas/Hardness.md#audithardnesseval_instruction) | [P C Q](axiomas.txt#L468) |
| [`Audit.Hardness.eval_stay`](../Audit/Hardness/Transition.lean#L61) | [Firma](firmas/Hardness.md#audithardnesseval_stay) | [P C Q](axiomas.txt#L469) |
| [`Audit.Hardness.eval_dispatch`](../Audit/Hardness/Transition.lean#L67) | [Firma](firmas/Hardness.md#audithardnesseval_dispatch) | [P C Q](axiomas.txt#L470) |
| [`Audit.Hardness.eval_transition`](../Audit/Hardness/Transition.lean#L89) | [Firma](firmas/Hardness.md#audithardnesseval_transition) | [P C Q](axiomas.txt#L471) |
| [`Audit.Hardness.scope_pop`](../Audit/Hardness/Transition.lean#L103) | [Firma](firmas/Hardness.md#audithardnessscope_pop) | [P C Q](axiomas.txt#L472) |
| [`Audit.Hardness.scope_instruction`](../Audit/Hardness/Transition.lean#L108) | [Firma](firmas/Hardness.md#audithardnessscope_instruction) | [P C Q](axiomas.txt#L473) |
| [`Audit.Hardness.scope_dispatch`](../Audit/Hardness/Transition.lean#L119) | [Firma](firmas/Hardness.md#audithardnessscope_dispatch) | [P C Q](axiomas.txt#L474) |
| [`Audit.Hardness.scope_transition`](../Audit/Hardness/Transition.lean#L129) | [Firma](firmas/Hardness.md#audithardnessscope_transition) | [P C Q](axiomas.txt#L475) |

## [Audit/Hierarchy/Classes.lean](../Audit/Hierarchy/Classes.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.initial_bound`](../Audit/Hierarchy/Classes.lean#L31) | [Firma](firmas/Hierarchy.md#audithierarchyinitial_bound) | [P C](axiomas.txt#L476) |
| [`Audit.Hierarchy.constructible_size`](../Audit/Hierarchy/Classes.lean#L36) | [Firma](firmas/Hierarchy.md#audithierarchyconstructible_size) | [P C](axiomas.txt#L477) |
| [`Audit.Hierarchy.Constructible.grows`](../Audit/Hierarchy/Classes.lean#L41) | [Firma](firmas/Hierarchy.md#audithierarchyconstructiblegrows) | [P C](axiomas.txt#L478) |
| [`Audit.Hierarchy.LittleO.with_constant`](../Audit/Hierarchy/Classes.lean#L47) | [Firma](firmas/Hierarchy.md#audithierarchylittleowith_constant) | [P C Q](axiomas.txt#L479) |
| [`Audit.Hierarchy.small_prefix`](../Audit/Hierarchy/Classes.lean#L57) | [Firma](firmas/Hierarchy.md#audithierarchysmall_prefix) | [P C Q](axiomas.txt#L480) |
| [`Audit.Hierarchy.inclusion`](../Audit/Hierarchy/Classes.lean#L67) | [Firma](firmas/Hierarchy.md#audithierarchyinclusion) | [P C Q](axiomas.txt#L481) |
| [`Audit.Hierarchy.pure_space`](../Audit/Hierarchy/Classes.lean#L79) | [Firma](firmas/Hierarchy.md#audithierarchypure_space) | [P C Q](axiomas.txt#L482) |
| [`Audit.Hierarchy.space_decider`](../Audit/Hierarchy/Classes.lean#L84) | [Firma](firmas/Hierarchy.md#audithierarchyspace_decider) | [P C Q](axiomas.txt#L483) |

## [Audit/Hierarchy/Cycle.lean](../Audit/Hierarchy/Cycle.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.linear_next`](../Audit/Hierarchy/Cycle.lean#L25) | [Firma](firmas/Hierarchy.md#audithierarchylinear_next) | [P C Q](axiomas.txt#L484) |
| [`Audit.Hierarchy.bounded_trajectory`](../Audit/Hierarchy/Cycle.lean#L33) | [Firma](firmas/Hierarchy.md#audithierarchybounded_trajectory) | [P C Q](axiomas.txt#L485) |
| [`Audit.Hierarchy.repeat_config`](../Audit/Hierarchy/Cycle.lean#L55) | [Firma](firmas/Hierarchy.md#audithierarchyrepeat_config) | [P C Q](axiomas.txt#L486) |
| [`Audit.Hierarchy.meet_at`](../Audit/Hierarchy/Cycle.lean#L77) | [Firma](firmas/Hierarchy.md#audithierarchymeet_at) | [P C Q](axiomas.txt#L487) |
| [`Audit.Hierarchy.trajectory_meets`](../Audit/Hierarchy/Cycle.lean#L99) | [Firma](firmas/Hierarchy.md#audithierarchytrajectory_meets) | [P C Q](axiomas.txt#L488) |

## [Audit/Hierarchy/Detector.lean](../Audit/Hierarchy/Detector.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.linear_init`](../Audit/Hierarchy/Detector.lean#L19) | [Firma](firmas/Hierarchy.md#audithierarchylinear_init) | [P C Q](axiomas.txt#L489) |
| [`Audit.Hierarchy.linear_check`](../Audit/Hierarchy/Detector.lean#L23) | [Firma](firmas/Hierarchy.md#audithierarchylinear_check) | [P C Q](axiomas.txt#L490) |
| [`Audit.Hierarchy.linear_move`](../Audit/Hierarchy/Detector.lean#L26) | [Firma](firmas/Hierarchy.md#audithierarchylinear_move) | [P C Q](axiomas.txt#L491) |
| [`Audit.Hierarchy.check_spec`](../Audit/Hierarchy/Detector.lean#L34) | [Firma](firmas/Hierarchy.md#audithierarchycheck_spec) | [P C](axiomas.txt#L492) |
| [`Audit.Hierarchy.move_spec`](../Audit/Hierarchy/Detector.lean#L39) | [Firma](firmas/Hierarchy.md#audithierarchymove_spec) | [P C Q](axiomas.txt#L493) |
| [`Audit.Hierarchy.state_bound`](../Audit/Hierarchy/Detector.lean#L45) | [Firma](firmas/Hierarchy.md#audithierarchystate_bound) | [P C Q](axiomas.txt#L494) |
| [`Audit.Hierarchy.stop_trace`](../Audit/Hierarchy/Detector.lean#L55) | [Firma](firmas/Hierarchy.md#audithierarchystop_trace) | [P C Q](axiomas.txt#L495) |
| [`Audit.Hierarchy.detector`](../Audit/Hierarchy/Detector.lean#L70) | [Firma](firmas/Hierarchy.md#audithierarchydetector) | [P C Q](axiomas.txt#L496) |
| [`Audit.Hierarchy.simulates`](../Audit/Hierarchy/Detector.lean#L87) | [Firma](firmas/Hierarchy.md#audithierarchysimulates) | [P C Q](axiomas.txt#L497) |
| [`Audit.Hierarchy.complement`](../Audit/Hierarchy/Detector.lean#L96) | [Firma](firmas/Hierarchy.md#audithierarchycomplement) | [P C Q](axiomas.txt#L498) |

## [Audit/Hierarchy/Examples.lean](../Audit/Hierarchy/Examples.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.to_square`](../Audit/Hierarchy/Examples.lean#L13) | [Firma](firmas/Hierarchy.md#audithierarchyto_square) | [∅](axiomas.txt#L499) |
| [`Audit.Hierarchy.linear_constructible`](../Audit/Hierarchy/Examples.lean#L18) | [Firma](firmas/Hierarchy.md#audithierarchylinear_constructible) | [P C Q](axiomas.txt#L500) |
| [`Audit.Hierarchy.square_trace`](../Audit/Hierarchy/Examples.lean#L25) | [Firma](firmas/Hierarchy.md#audithierarchysquare_trace) | [P C Q](axiomas.txt#L501) |
| [`Audit.Hierarchy.square_constructible`](../Audit/Hierarchy/Examples.lean#L48) | [Firma](firmas/Hierarchy.md#audithierarchysquare_constructible) | [P C Q](axiomas.txt#L502) |
| [`Audit.Hierarchy.linear_little_square`](../Audit/Hierarchy/Examples.lean#L65) | [Firma](firmas/Hierarchy.md#audithierarchylinear_little_square) | [∅](axiomas.txt#L503) |
| [`Audit.Hierarchy.linear_vs_square`](../Audit/Hierarchy/Examples.lean#L68) | [Firma](firmas/Hierarchy.md#audithierarchylinear_vs_square) | [P C Q](axiomas.txt#L504) |
| [`Audit.Hierarchy.no_input_room`](../Audit/Hierarchy/Examples.lean#L73) | [Firma](firmas/Hierarchy.md#audithierarchyno_input_room) | [P C Q](axiomas.txt#L505) |
| [`Audit.Hierarchy.sublinear`](../Audit/Hierarchy/Examples.lean#L85) | [Firma](firmas/Hierarchy.md#audithierarchysublinear) | [P C Q](axiomas.txt#L506) |
| [`Audit.Hierarchy.pspace_union`](../Audit/Hierarchy/Examples.lean#L110) | [Firma](firmas/Hierarchy.md#audithierarchypspace_union) | [P C](axiomas.txt#L507) |

## [Audit/Hierarchy/Linear.lean](../Audit/Hierarchy/Linear.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.fromTime`](../Audit/Hierarchy/Linear.lean#L14) | [Firma](firmas/Hierarchy.md#audithierarchyfromtime) | [P C Q](axiomas.txt#L508) |
| [`Audit.Hierarchy.Linear.output`](../Audit/Hierarchy/Linear.lean#L18) | [Firma](firmas/Hierarchy.md#audithierarchylinearoutput) | [P C Q](axiomas.txt#L509) |
| [`Audit.Hierarchy.Linear.comp`](../Audit/Hierarchy/Linear.lean#L23) | [Firma](firmas/Hierarchy.md#audithierarchylinearcomp) | [P C Q](axiomas.txt#L510) |
| [`Audit.Hierarchy.Linear.pair`](../Audit/Hierarchy/Linear.lean#L31) | [Firma](firmas/Hierarchy.md#audithierarchylinearpair) | [P C Q](axiomas.txt#L511) |
| [`Audit.Hierarchy.Linear.congr`](../Audit/Hierarchy/Linear.lean#L39) | [Firma](firmas/Hierarchy.md#audithierarchylinearcongr) | [P C Q](axiomas.txt#L512) |
| [`Audit.Hierarchy.Linear.recode`](../Audit/Hierarchy/Linear.lean#L42) | [Firma](firmas/Hierarchy.md#audithierarchylinearrecode) | [P C](axiomas.txt#L513) |
| [`Audit.Hierarchy.lin_id`](../Audit/Hierarchy/Linear.lean#L52) | [Firma](firmas/Hierarchy.md#audithierarchylin_id) | [P C Q](axiomas.txt#L514) |
| [`Audit.Hierarchy.lin_bits`](../Audit/Hierarchy/Linear.lean#L56) | [Firma](firmas/Hierarchy.md#audithierarchylin_bits) | [P C Q](axiomas.txt#L515) |
| [`Audit.Hierarchy.Linear.decode`](../Audit/Hierarchy/Linear.lean#L59) | [Firma](firmas/Hierarchy.md#audithierarchylineardecode) | [P C](axiomas.txt#L516) |
| [`Audit.Hierarchy.lin_const`](../Audit/Hierarchy/Linear.lean#L63) | [Firma](firmas/Hierarchy.md#audithierarchylin_const) | [P C Q](axiomas.txt#L517) |
| [`Audit.Hierarchy.lin_fst`](../Audit/Hierarchy/Linear.lean#L70) | [Firma](firmas/Hierarchy.md#audithierarchylin_fst) | [P C Q](axiomas.txt#L518) |
| [`Audit.Hierarchy.lin_snd`](../Audit/Hierarchy/Linear.lean#L78) | [Firma](firmas/Hierarchy.md#audithierarchylin_snd) | [P C Q](axiomas.txt#L519) |
| [`Audit.Hierarchy.Linear.fst`](../Audit/Hierarchy/Linear.lean#L87) | [Firma](firmas/Hierarchy.md#audithierarchylinearfst) | [P C Q](axiomas.txt#L520) |
| [`Audit.Hierarchy.Linear.snd`](../Audit/Hierarchy/Linear.lean#L90) | [Firma](firmas/Hierarchy.md#audithierarchylinearsnd) | [P C Q](axiomas.txt#L521) |
| [`Audit.Hierarchy.lin_select`](../Audit/Hierarchy/Linear.lean#L93) | [Firma](firmas/Hierarchy.md#audithierarchylin_select) | [P C Q](axiomas.txt#L522) |
| [`Audit.Hierarchy.Linear.cond`](../Audit/Hierarchy/Linear.lean#L111) | [Firma](firmas/Hierarchy.md#audithierarchylinearcond) | [P C Q](axiomas.txt#L523) |
| [`Audit.Hierarchy.Linear.not`](../Audit/Hierarchy/Linear.lean#L115) | [Firma](firmas/Hierarchy.md#audithierarchylinearnot) | [P C Q](axiomas.txt#L524) |
| [`Audit.Hierarchy.Linear.and`](../Audit/Hierarchy/Linear.lean#L118) | [Firma](firmas/Hierarchy.md#audithierarchylinearand) | [P C Q](axiomas.txt#L525) |
| [`Audit.Hierarchy.Linear.or`](../Audit/Hierarchy/Linear.lean#L122) | [Firma](firmas/Hierarchy.md#audithierarchylinearor) | [P C Q](axiomas.txt#L526) |

## [Audit/Hierarchy/Loop.lean](../Audit/Hierarchy/Loop.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.lin_cons`](../Audit/Hierarchy/Loop.lean#L9) | [Firma](firmas/Hierarchy.md#audithierarchylin_cons) | [P C Q](axiomas.txt#L527) |
| [`Audit.Hierarchy.Linear.cons`](../Audit/Hierarchy/Loop.lean#L13) | [Firma](firmas/Hierarchy.md#audithierarchylinearcons) | [P C Q](axiomas.txt#L528) |
| [`Audit.Hierarchy.lin_tail`](../Audit/Hierarchy/Loop.lean#L18) | [Firma](firmas/Hierarchy.md#audithierarchylin_tail) | [P C Q](axiomas.txt#L529) |
| [`Audit.Hierarchy.lin_head`](../Audit/Hierarchy/Loop.lean#L25) | [Firma](firmas/Hierarchy.md#audithierarchylin_head) | [P C Q](axiomas.txt#L530) |
| [`Audit.Hierarchy.Linear.tail`](../Audit/Hierarchy/Loop.lean#L35) | [Firma](firmas/Hierarchy.md#audithierarchylineartail) | [P C Q](axiomas.txt#L531) |
| [`Audit.Hierarchy.Linear.head`](../Audit/Hierarchy/Loop.lean#L38) | [Firma](firmas/Hierarchy.md#audithierarchylinearhead) | [P C Q](axiomas.txt#L532) |
| [`Audit.Hierarchy.Linear.isEmpty`](../Audit/Hierarchy/Loop.lean#L42) | [Firma](firmas/Hierarchy.md#audithierarchylinearisempty) | [P C Q](axiomas.txt#L533) |
| [`Audit.Hierarchy.lin_query`](../Audit/Hierarchy/Loop.lean#L45) | [Firma](firmas/Hierarchy.md#audithierarchylin_query) | [P C Q](axiomas.txt#L534) |
| [`Audit.Hierarchy.Linear.succ`](../Audit/Hierarchy/Loop.lean#L55) | [Firma](firmas/Hierarchy.md#audithierarchylinearsucc) | [P C Q](axiomas.txt#L535) |
| [`Audit.Hierarchy.Linear.pred`](../Audit/Hierarchy/Loop.lean#L58) | [Firma](firmas/Hierarchy.md#audithierarchylinearpred) | [P C Q](axiomas.txt#L536) |
| [`Audit.Hierarchy.Linear.isZero`](../Audit/Hierarchy/Loop.lean#L64) | [Firma](firmas/Hierarchy.md#audithierarchylineariszero) | [P C Q](axiomas.txt#L537) |
| [`Audit.Hierarchy.bounded_loop`](../Audit/Hierarchy/Loop.lean#L72) | [Firma](firmas/Hierarchy.md#audithierarchybounded_loop) | [P C Q](axiomas.txt#L538) |
| [`Audit.Hierarchy.Linear.loop`](../Audit/Hierarchy/Loop.lean#L96) | [Firma](firmas/Hierarchy.md#audithierarchylinearloop) | [P C Q](axiomas.txt#L539) |

## [Audit/Hierarchy/Memory.lean](../Audit/Hierarchy/Memory.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.insert_space`](../Audit/Hierarchy/Memory.lean#L10) | [Firma](firmas/Hierarchy.md#audithierarchyinsert_space) | [P C Q](axiomas.txt#L540) |
| [`Audit.Hierarchy.save_space`](../Audit/Hierarchy/Memory.lean#L35) | [Firma](firmas/Hierarchy.md#audithierarchysave_space) | [P C Q](axiomas.txt#L541) |
| [`Audit.Hierarchy.swap_space`](../Audit/Hierarchy/Memory.lean#L47) | [Firma](firmas/Hierarchy.md#audithierarchyswap_space) | [P C Q](axiomas.txt#L542) |
| [`Audit.Hierarchy.pair_space`](../Audit/Hierarchy/Memory.lean#L63) | [Firma](firmas/Hierarchy.md#audithierarchypair_space) | [P C Q](axiomas.txt#L543) |

## [Audit/Hierarchy/Read.lean](../Audit/Hierarchy/Read.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.lin_strip`](../Audit/Hierarchy/Read.lean#L11) | [Firma](firmas/Hierarchy.md#audithierarchylin_strip) | [P C Q](axiomas.txt#L544) |
| [`Audit.Hierarchy.lin_first`](../Audit/Hierarchy/Read.lean#L19) | [Firma](firmas/Hierarchy.md#audithierarchylin_first) | [P C Q](axiomas.txt#L545) |
| [`Audit.Hierarchy.lin_rest`](../Audit/Hierarchy/Read.lean#L20) | [Firma](firmas/Hierarchy.md#audithierarchylin_rest) | [P C Q](axiomas.txt#L546) |
| [`Audit.Hierarchy.lin_readRow`](../Audit/Hierarchy/Read.lean#L22) | [Firma](firmas/Hierarchy.md#audithierarchylin_readrow) | [P C Q](axiomas.txt#L547) |
| [`Audit.Hierarchy.lin_scan`](../Audit/Hierarchy/Read.lean#L30) | [Firma](firmas/Hierarchy.md#audithierarchylin_scan) | [P C Q](axiomas.txt#L548) |
| [`Audit.Hierarchy.lin_lookup`](../Audit/Hierarchy/Read.lean#L35) | [Firma](firmas/Hierarchy.md#audithierarchylin_lookup) | [P C Q](axiomas.txt#L549) |
| [`Audit.Hierarchy.Linear.fieldsOf`](../Audit/Hierarchy/Read.lean#L40) | [Firma](firmas/Hierarchy.md#audithierarchylinearfieldsof) | [P C](axiomas.txt#L550) |
| [`Audit.Hierarchy.Linear.config`](../Audit/Hierarchy/Read.lean#L43) | [Firma](firmas/Hierarchy.md#audithierarchylinearconfig) | [P C](axiomas.txt#L551) |
| [`Audit.Hierarchy.Linear.pc`](../Audit/Hierarchy/Read.lean#L46) | [Firma](firmas/Hierarchy.md#audithierarchylinearpc) | [P C Q](axiomas.txt#L552) |
| [`Audit.Hierarchy.Linear.x`](../Audit/Hierarchy/Read.lean#L49) | [Firma](firmas/Hierarchy.md#audithierarchylinearx) | [P C Q](axiomas.txt#L553) |
| [`Audit.Hierarchy.Linear.y`](../Audit/Hierarchy/Read.lean#L52) | [Firma](firmas/Hierarchy.md#audithierarchylineary) | [P C Q](axiomas.txt#L554) |
| [`Audit.Hierarchy.Linear.stopped`](../Audit/Hierarchy/Read.lean#L55) | [Firma](firmas/Hierarchy.md#audithierarchylinearstopped) | [P C Q](axiomas.txt#L555) |
| [`Audit.Hierarchy.Linear.result`](../Audit/Hierarchy/Read.lean#L58) | [Firma](firmas/Hierarchy.md#audithierarchylinearresult) | [P C Q](axiomas.txt#L556) |
| [`Audit.Hierarchy.lin_running`](../Audit/Hierarchy/Read.lean#L61) | [Firma](firmas/Hierarchy.md#audithierarchylin_running) | [P C Q](axiomas.txt#L557) |
| [`Audit.Hierarchy.lin_stopped`](../Audit/Hierarchy/Read.lean#L66) | [Firma](firmas/Hierarchy.md#audithierarchylin_stopped) | [P C Q](axiomas.txt#L558) |
| [`Audit.Hierarchy.lin_start`](../Audit/Hierarchy/Read.lean#L71) | [Firma](firmas/Hierarchy.md#audithierarchylin_start) | [P C Q](axiomas.txt#L559) |
| [`Audit.Hierarchy.lin_needs`](../Audit/Hierarchy/Read.lean#L73) | [Firma](firmas/Hierarchy.md#audithierarchylin_needs) | [P C Q](axiomas.txt#L560) |
| [`Audit.Hierarchy.lin_request`](../Audit/Hierarchy/Read.lean#L77) | [Firma](firmas/Hierarchy.md#audithierarchylin_request) | [P C Q](axiomas.txt#L561) |
| [`Audit.Hierarchy.lin_update`](../Audit/Hierarchy/Read.lean#L80) | [Firma](firmas/Hierarchy.md#audithierarchylin_update) | [P C Q](axiomas.txt#L562) |
| [`Audit.Hierarchy.lin_dispatch`](../Audit/Hierarchy/Read.lean#L101) | [Firma](firmas/Hierarchy.md#audithierarchylin_dispatch) | [P C Q](axiomas.txt#L563) |

## [Audit/Hierarchy/Separation.lean](../Audit/Hierarchy/Separation.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.padded_input`](../Audit/Hierarchy/Separation.lean#L11) | [Firma](firmas/Hierarchy.md#audithierarchypadded_input) | [P C Q](axiomas.txt#L564) |
| [`Audit.Hierarchy.hierarchy_language`](../Audit/Hierarchy/Separation.lean#L23) | [Firma](firmas/Hierarchy.md#audithierarchyhierarchy_language) | [P C Q](axiomas.txt#L565) |
| [`Audit.Hierarchy.space_hierarchy`](../Audit/Hierarchy/Separation.lean#L38) | [Firma](firmas/Hierarchy.md#audithierarchyspace_hierarchy) | [P C Q](axiomas.txt#L566) |
| [`Audit.Hierarchy.relativizes`](../Audit/Hierarchy/Separation.lean#L45) | [Firma](firmas/Hierarchy.md#audithierarchyrelativizes) | [P C Q](axiomas.txt#L567) |
| [`Audit.Hierarchy.ordinary_DSPACE`](../Audit/Hierarchy/Separation.lean#L54) | [Firma](firmas/Hierarchy.md#audithierarchyordinary_dspace) | [P C Q](axiomas.txt#L568) |

## [Audit/Hierarchy/Words.lean](../Audit/Hierarchy/Words.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Hierarchy.grow_trace`](../Audit/Hierarchy/Words.lean#L10) | [Firma](firmas/Hierarchy.md#audithierarchygrow_trace) | [∅](axiomas.txt#L569) |
| [`Audit.Hierarchy.lin_recurse`](../Audit/Hierarchy/Words.lean#L18) | [Firma](firmas/Hierarchy.md#audithierarchylin_recurse) | [P C Q](axiomas.txt#L570) |
| [`Audit.Hierarchy.Linear.add`](../Audit/Hierarchy/Words.lean#L39) | [Firma](firmas/Hierarchy.md#audithierarchylinearadd) | [P C Q](axiomas.txt#L571) |
| [`Audit.Hierarchy.Linear.sub`](../Audit/Hierarchy/Words.lean#L44) | [Firma](firmas/Hierarchy.md#audithierarchylinearsub) | [P C Q](axiomas.txt#L572) |
| [`Audit.Hierarchy.Linear.eqNat`](../Audit/Hierarchy/Words.lean#L49) | [Firma](firmas/Hierarchy.md#audithierarchylineareqnat) | [P C Q](axiomas.txt#L573) |
| [`Audit.Hierarchy.Linear.le`](../Audit/Hierarchy/Words.lean#L57) | [Firma](firmas/Hierarchy.md#audithierarchylinearle) | [P C Q](axiomas.txt#L574) |
| [`Audit.Hierarchy.lin_length`](../Audit/Hierarchy/Words.lean#L65) | [Firma](firmas/Hierarchy.md#audithierarchylin_length) | [P C Q](axiomas.txt#L575) |
| [`Audit.Hierarchy.Linear.length`](../Audit/Hierarchy/Words.lean#L86) | [Firma](firmas/Hierarchy.md#audithierarchylinearlength) | [P C Q](axiomas.txt#L576) |
| [`Audit.Hierarchy.Linear.reverse`](../Audit/Hierarchy/Words.lean#L89) | [Firma](firmas/Hierarchy.md#audithierarchylinearreverse) | [P C Q](axiomas.txt#L577) |
| [`Audit.Hierarchy.Linear.eqBool`](../Audit/Hierarchy/Words.lean#L99) | [Firma](firmas/Hierarchy.md#audithierarchylineareqbool) | [P C Q](axiomas.txt#L578) |
| [`Audit.Hierarchy.trim_trace`](../Audit/Hierarchy/Words.lean#L109) | [Firma](firmas/Hierarchy.md#audithierarchytrim_trace) | [P C Q](axiomas.txt#L579) |
| [`Audit.Hierarchy.lin_eq`](../Audit/Hierarchy/Words.lean#L123) | [Firma](firmas/Hierarchy.md#audithierarchylin_eq) | [P C Q](axiomas.txt#L580) |

## [Audit/Logic/Adequacy.lean](../Audit/Logic/Adequacy.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.adequacy`](../Audit/Logic/Adequacy.lean#L17) | [Firma](firmas/Logic.md#auditmodaladequacy) | [P C Q](axiomas.txt#L581) |
| [`Audit.Modal.finite_countermodel`](../Audit/Logic/Adequacy.lean#L29) | [Firma](firmas/Logic.md#auditmodalfinite_countermodel) | [P C Q](axiomas.txt#L582) |
| [`Audit.Modal.no_derivation_of_explosion`](../Audit/Logic/Adequacy.lean#L41) | [Firma](firmas/Logic.md#auditmodalno_derivation_of_explosion) | [P C Q](axiomas.txt#L583) |
| [`Audit.Modal.no_derivation_modal_explosion`](../Audit/Logic/Adequacy.lean#L45) | [Firma](firmas/Logic.md#auditmodalno_derivation_modal_explosion) | [P C Q](axiomas.txt#L584) |
| [`Audit.Modal.selection_derivable`](../Audit/Logic/Adequacy.lean#L51) | [Firma](firmas/Logic.md#auditmodalselection_derivable) | [P C Q](axiomas.txt#L585) |
| [`Audit.Modal.transfer_underivable`](../Audit/Logic/Adequacy.lean#L54) | [Firma](firmas/Logic.md#auditmodaltransfer_underivable) | [P C Q](axiomas.txt#L586) |
| [`Audit.Modal.contradiction_insufficient`](../Audit/Logic/Adequacy.lean#L57) | [Firma](firmas/Logic.md#auditmodalcontradiction_insufficient) | [P C Q](axiomas.txt#L587) |
| [`Audit.Modal.strengthened_underivable`](../Audit/Logic/Adequacy.lean#L61) | [Firma](firmas/Logic.md#auditmodalstrengthened_underivable) | [P C Q](axiomas.txt#L588) |

## [Audit/Logic/Completeness.lean](../Audit/Logic/Completeness.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Complete.left`](../Audit/Logic/Completeness.lean#L13) | [Firma](firmas/Logic.md#auditmodalcompleteleft) | [P Q](axiomas.txt#L589) |
| [`Audit.Modal.Complete.right`](../Audit/Logic/Completeness.lean#L46) | [Firma](firmas/Logic.md#auditmodalcompleteright) | [P Q](axiomas.txt#L590) |
| [`Audit.Modal.tableaux_complete`](../Audit/Logic/Completeness.lean#L79) | [Firma](firmas/Logic.md#auditmodaltableaux_complete) | [P C Q](axiomas.txt#L591) |
| [`Audit.Modal.designated_norms`](../Audit/Logic/Completeness.lean#L92) | [Firma](firmas/Logic.md#auditmodaldesignated_norms) | [P Q](axiomas.txt#L592) |
| [`Audit.Modal.local_adequacy`](../Audit/Logic/Completeness.lean#L98) | [Firma](firmas/Logic.md#auditmodallocal_adequacy) | [P C Q](axiomas.txt#L593) |

## [Audit/Logic/Evaluate.lean](../Audit/Logic/Evaluate.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Finite.compute_spec`](../Audit/Logic/Evaluate.lean#L31) | [Firma](firmas/Logic.md#auditmodalfinitecompute_spec) | [P](axiomas.txt#L594) |
| [`Audit.Modal.Finite.evaluate_spec`](../Audit/Logic/Evaluate.lean#L41) | [Firma](firmas/Logic.md#auditmodalfiniteevaluate_spec) | [P Q](axiomas.txt#L595) |
| [`Audit.Modal.Finite.raw_spec`](../Audit/Logic/Evaluate.lean#L55) | [Firma](firmas/Logic.md#auditmodalfiniteraw_spec) | [∅](axiomas.txt#L596) |
| [`Audit.Modal.Finite.direct`](../Audit/Logic/Evaluate.lean#L60) | [Firma](firmas/Logic.md#auditmodalfinitedirect) | [P Q](axiomas.txt#L597) |
| [`Audit.Modal.Finite.reports_spec`](../Audit/Logic/Evaluate.lean#L67) | [Firma](firmas/Logic.md#auditmodalfinitereports_spec) | [P Q](axiomas.txt#L598) |
| [`Audit.Modal.Finite.three_universal`](../Audit/Logic/Evaluate.lean#L77) | [Firma](firmas/Logic.md#auditmodalfinitethree_universal) | [P](axiomas.txt#L599) |
| [`Audit.Modal.Finite.sample_values`](../Audit/Logic/Evaluate.lean#L89) | [Firma](firmas/Logic.md#auditmodalfinitesample_values) | [∅](axiomas.txt#L600) |

## [Audit/Logic/Filtration.lean](../Audit/Logic/Filtration.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Filtration.edge`](../Audit/Logic/Filtration.lean#L20) | [Firma](firmas/Logic.md#auditmodalfiltrationedge) | [P C Q](axiomas.txt#L601) |
| [`Audit.Modal.Filtration.all_edges`](../Audit/Logic/Filtration.lean#L28) | [Firma](firmas/Logic.md#auditmodalfiltrationall_edges) | [P C Q](axiomas.txt#L602) |
| [`Audit.Modal.Filtration.some_edge`](../Audit/Logic/Filtration.lean#L37) | [Firma](firmas/Logic.md#auditmodalfiltrationsome_edge) | [P C Q](axiomas.txt#L603) |
| [`Audit.Modal.Filtration.truth`](../Audit/Logic/Filtration.lean#L46) | [Firma](firmas/Logic.md#auditmodalfiltrationtruth) | [P C Q](axiomas.txt#L604) |
| [`Audit.Modal.Filtration.premises_preserved`](../Audit/Logic/Filtration.lean#L78) | [Firma](firmas/Logic.md#auditmodalfiltrationpremises_preserved) | [P C Q](axiomas.txt#L605) |
| [`Audit.Modal.Filtration.goal_preserved`](../Audit/Logic/Filtration.lean#L86) | [Firma](firmas/Logic.md#auditmodalfiltrationgoal_preserved) | [P C Q](axiomas.txt#L606) |

## [Audit/Logic/Normal.lean](../Audit/Logic/Normal.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Normal.every_spec`](../Audit/Logic/Normal.lean#L41) | [Firma](firmas/Logic.md#auditmodalnormalevery_spec) | [P Q](axiomas.txt#L607) |
| [`Audit.Modal.Normal.any_spec`](../Audit/Logic/Normal.lean#L47) | [Firma](firmas/Logic.md#auditmodalnormalany_spec) | [P Q](axiomas.txt#L608) |
| [`Audit.Modal.normalize_correct`](../Audit/Logic/Normal.lean#L84) | [Firma](firmas/Logic.md#auditmodalnormalize_correct) | [P Q](axiomas.txt#L609) |
| [`Audit.Modal.normalize_positive`](../Audit/Logic/Normal.lean#L95) | [Firma](firmas/Logic.md#auditmodalnormalize_positive) | [P Q](axiomas.txt#L610) |
| [`Audit.Modal.read_surjective`](../Audit/Logic/Normal.lean#L100) | [Firma](firmas/Logic.md#auditmodalread_surjective) | [Q](axiomas.txt#L611) |

## [Audit/Logic/Profiles.lean](../Audit/Logic/Profiles.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Filtration.mem_parts`](../Audit/Logic/Profiles.lean#L21) | [Firma](firmas/Logic.md#auditmodalfiltrationmem_parts) | [∅](axiomas.txt#L612) |
| [`Audit.Modal.Filtration.basis_contains`](../Audit/Logic/Profiles.lean#L25) | [Firma](firmas/Logic.md#auditmodalfiltrationbasis_contains) | [P Q](axiomas.txt#L613) |
| [`Audit.Modal.Filtration.profiles_length`](../Audit/Logic/Profiles.lean#L38) | [Firma](firmas/Logic.md#auditmodalfiltrationprofiles_length) | [P C Q](axiomas.txt#L614) |
| [`Audit.Modal.Filtration.mem_profiles`](../Audit/Logic/Profiles.lean#L45) | [Firma](firmas/Logic.md#auditmodalfiltrationmem_profiles) | [P Q](axiomas.txt#L615) |
| [`Audit.Modal.Filtration.states_length`](../Audit/Logic/Profiles.lean#L59) | [Firma](firmas/Logic.md#auditmodalfiltrationstates_length) | [P C Q](axiomas.txt#L616) |
| [`Audit.Modal.Filtration.states_all`](../Audit/Logic/Profiles.lean#L62) | [Firma](firmas/Logic.md#auditmodalfiltrationstates_all) | [P Q](axiomas.txt#L617) |
| [`Audit.Modal.Filtration.Table.adjacent`](../Audit/Logic/Profiles.lean#L72) | [Firma](firmas/Logic.md#auditmodalfiltrationtableadjacent) | [P Q](axiomas.txt#L618) |
| [`Audit.Modal.Filtration.mark_injective`](../Audit/Logic/Profiles.lean#L80) | [Firma](firmas/Logic.md#auditmodalfiltrationmark_injective) | [P C Q](axiomas.txt#L619) |
| [`Audit.Modal.Filtration.agrees`](../Audit/Logic/Profiles.lean#L94) | [Firma](firmas/Logic.md#auditmodalfiltrationagrees) | [P C Q](axiomas.txt#L620) |
| [`Audit.Modal.Filtration.pick_project`](../Audit/Logic/Profiles.lean#L104) | [Firma](firmas/Logic.md#auditmodalfiltrationpick_project) | [P C Q](axiomas.txt#L621) |
| [`Audit.Modal.Filtration.selected`](../Audit/Logic/Profiles.lean#L109) | [Firma](firmas/Logic.md#auditmodalfiltrationselected) | [P C Q](axiomas.txt#L622) |

## [Audit/Logic/ReportAdequacy.lean](../Audit/Logic/ReportAdequacy.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Reports.adequacy`](../Audit/Logic/ReportAdequacy.lean#L19) | [Firma](firmas/Logic.md#auditmodalreportsadequacy) | [P C Q](axiomas.txt#L623) |
| [`Audit.Modal.Reports.calculus_eq`](../Audit/Logic/ReportAdequacy.lean#L34) | [Firma](firmas/Logic.md#auditmodalreportscalculus_eq) | [P C Q](axiomas.txt#L624) |
| [`Audit.Modal.Reports.syntactic_witness`](../Audit/Logic/ReportAdequacy.lean#L39) | [Firma](firmas/Logic.md#auditmodalreportssyntactic_witness) | [P C Q](axiomas.txt#L625) |

## [Audit/Logic/ReportFrames.lean](../Audit/Logic/ReportFrames.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Reports.points_length`](../Audit/Logic/ReportFrames.lean#L16) | [Firma](firmas/Logic.md#auditmodalreportspoints_length) | [P C Q](axiomas.txt#L626) |
| [`Audit.Modal.Reports.universal`](../Audit/Logic/ReportFrames.lean#L22) | [Firma](firmas/Logic.md#auditmodalreportsuniversal) | [P Q](axiomas.txt#L627) |
| [`Audit.Modal.Reports.distinct`](../Audit/Logic/ReportFrames.lean#L29) | [Firma](firmas/Logic.md#auditmodalreportsdistinct) | [∅](axiomas.txt#L628) |
| [`Audit.Modal.Reports.small_generated`](../Audit/Logic/ReportFrames.lean#L41) | [Firma](firmas/Logic.md#auditmodalreportssmall_generated) | [P C Q](axiomas.txt#L629) |
| [`Audit.Modal.Reports.all_points`](../Audit/Logic/ReportFrames.lean#L45) | [Firma](firmas/Logic.md#auditmodalreportsall_points) | [P C Q](axiomas.txt#L630) |
| [`Audit.Modal.Reports.some_point`](../Audit/Logic/ReportFrames.lean#L53) | [Firma](firmas/Logic.md#auditmodalreportssome_point) | [P C Q](axiomas.txt#L631) |
| [`Audit.Modal.Reports.truth`](../Audit/Logic/ReportFrames.lean#L61) | [Firma](firmas/Logic.md#auditmodalreportstruth) | [P C Q](axiomas.txt#L632) |
| [`Audit.Modal.Reports.holds_small`](../Audit/Logic/ReportFrames.lean#L88) | [Firma](firmas/Logic.md#auditmodalreportsholds_small) | [P C Q](axiomas.txt#L633) |

## [Audit/Logic/ReportNormal.lean](../Audit/Logic/ReportNormal.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Normal.replace_spec`](../Audit/Logic/ReportNormal.lean#L20) | [Firma](firmas/Logic.md#auditmodalnormalreplace_spec) | [∅](axiomas.txt#L634) |
| [`Audit.Modal.Reports.expand_spec`](../Audit/Logic/ReportNormal.lean#L37) | [Firma](firmas/Logic.md#auditmodalreportsexpand_spec) | [P Q](axiomas.txt#L635) |
| [`Audit.Modal.Reports.unroll_spec`](../Audit/Logic/ReportNormal.lean#L58) | [Firma](firmas/Logic.md#auditmodalreportsunroll_spec) | [P Q](axiomas.txt#L636) |
| [`Audit.Modal.Reports.local_adequacy`](../Audit/Logic/ReportNormal.lean#L65) | [Firma](firmas/Logic.md#auditmodalreportslocal_adequacy) | [P C Q](axiomas.txt#L637) |

## [Audit/Logic/Tableau.lean](../Audit/Logic/Tableau.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.all_cons`](../Audit/Logic/Tableau.lean#L29) | [Firma](firmas/Logic.md#auditmodalall_cons) | [P Q](axiomas.txt#L638) |
| [`Audit.Modal.all_nil`](../Audit/Logic/Tableau.lean#L32) | [Firma](firmas/Logic.md#auditmodalall_nil) | [P Q](axiomas.txt#L639) |
| [`Audit.Modal.Closed.sound`](../Audit/Logic/Tableau.lean#L40) | [Firma](firmas/Logic.md#auditmodalclosedsound) | [P C Q](axiomas.txt#L640) |
| [`Audit.Modal.saturated`](../Audit/Logic/Tableau.lean#L77) | [Firma](firmas/Logic.md#auditmodalsaturated) | [P C Q](axiomas.txt#L641) |

## [Audit/Machine.lean](../Audit/Machine.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Machine.run_add`](../Audit/Machine.lean#L84) | [Firma](firmas/General.md#auditmachinerun_add) | [P C Q](axiomas.txt#L642) |
| [`Audit.Machine.run_succ`](../Audit/Machine.lean#L95) | [Firma](firmas/General.md#auditmachinerun_succ) | [P C Q](axiomas.txt#L643) |
| [`Audit.Machine.run_stopped`](../Audit/Machine.lean#L99) | [Firma](firmas/General.md#auditmachinerun_stopped) | [P C](axiomas.txt#L644) |
| [`Audit.Machine.run_stable`](../Audit/Machine.lean#L104) | [Firma](firmas/General.md#auditmachinerun_stable) | [P C Q](axiomas.txt#L645) |
| [`Audit.Machine.out_unique`](../Audit/Machine.lean#L109) | [Firma](firmas/General.md#auditmachineout_unique) | [P C Q](axiomas.txt#L646) |
| [`Audit.Machine.space_execute`](../Audit/Machine.lean#L115) | [Firma](firmas/General.md#auditmachinespace_execute) | [P C Q](axiomas.txt#L647) |
| [`Audit.Machine.space_step`](../Audit/Machine.lean#L121) | [Firma](firmas/General.md#auditmachinespace_step) | [P C Q](axiomas.txt#L648) |
| [`Audit.Machine.space_run`](../Audit/Machine.lean#L127) | [Firma](firmas/General.md#auditmachinespace_run) | [P C Q](axiomas.txt#L649) |
| [`Audit.Machine.query_length`](../Audit/Machine.lean#L134) | [Firma](firmas/General.md#auditmachinequery_length) | [P C Q](axiomas.txt#L650) |
| [`Audit.Machine.reply_spec`](../Audit/Machine.lean#L140) | [Firma](firmas/General.md#auditmachinereply_spec) | [P C](axiomas.txt#L651) |
| [`Audit.Machine.different_runs`](../Audit/Machine.lean#L143) | [Firma](firmas/General.md#auditmachinedifferent_runs) | [P C](axiomas.txt#L652) |

## [Audit/Modal/Frames.lean](../Audit/Modal/Frames.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Argument.frame_iff`](../Audit/Modal/Frames.lean#L17) | [Firma](firmas/Modal.md#auditargumentframe_iff) | [∅](axiomas.txt#L653) |
| [`Audit.Argument.bivalent_on_distinct`](../Audit/Modal/Frames.lean#L33) | [Firma](firmas/Modal.md#auditargumentbivalent_on_distinct) | [∅](axiomas.txt#L654) |
| [`Audit.Argument.any_accessibility`](../Audit/Modal/Frames.lean#L44) | [Firma](firmas/Modal.md#auditargumentany_accessibility) | [∅](axiomas.txt#L655) |

## [Audit/Modal/Laws.lean](../Audit/Modal/Laws.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.universal_equivalence`](../Audit/Modal/Laws.lean#L18) | [Firma](firmas/Modal.md#auditmodaluniversal_equivalence) | [∅](axiomas.txt#L656) |
| [`Audit.Modal.box_T`](../Audit/Modal/Laws.lean#L23) | [Firma](firmas/Modal.md#auditmodalbox_t) | [∅](axiomas.txt#L657) |
| [`Audit.Modal.box_four`](../Audit/Modal/Laws.lean#L26) | [Firma](firmas/Modal.md#auditmodalbox_four) | [∅](axiomas.txt#L658) |
| [`Audit.Modal.dia_five`](../Audit/Modal/Laws.lean#L31) | [Firma](firmas/Modal.md#auditmodaldia_five) | [∅](axiomas.txt#L659) |
| [`Audit.Modal.name_to_dia`](../Audit/Modal/Laws.lean#L37) | [Firma](firmas/Modal.md#auditmodalname_to_dia) | [∅](axiomas.txt#L660) |
| [`Audit.Modal.box_to_actual_iff`](../Audit/Modal/Laws.lean#L45) | [Firma](firmas/Modal.md#auditmodalbox_to_actual_iff) | [∅](axiomas.txt#L661) |
| [`Audit.Modal.possible_to_actual_iff`](../Audit/Modal/Laws.lean#L53) | [Firma](firmas/Modal.md#auditmodalpossible_to_actual_iff) | [∅](axiomas.txt#L662) |
| [`Audit.Modal.name_to_actual_iff`](../Audit/Modal/Laws.lean#L63) | [Firma](firmas/Modal.md#auditmodalname_to_actual_iff) | [∅](axiomas.txt#L663) |
| [`Audit.Modal.classical_fragment`](../Audit/Modal/Laws.lean#L75) | [Firma](firmas/Modal.md#auditmodalclassical_fragment) | [P C Q](axiomas.txt#L664) |
| [`Audit.Modal.no_glut`](../Audit/Modal/Laws.lean#L92) | [Firma](firmas/Modal.md#auditmodalno_glut) | [P C Q](axiomas.txt#L665) |
| [`Audit.Modal.inconsistency_possible`](../Audit/Modal/Laws.lean#L100) | [Firma](firmas/Modal.md#auditmodalinconsistency_possible) | [∅](axiomas.txt#L666) |
| [`Audit.Modal.non_explosion`](../Audit/Modal/Laws.lean#L105) | [Firma](firmas/Modal.md#auditmodalnon_explosion) | [∅](axiomas.txt#L667) |
| [`Audit.Modal.modal_non_explosion`](../Audit/Modal/Laws.lean#L109) | [Firma](firmas/Modal.md#auditmodalmodal_non_explosion) | [∅](axiomas.txt#L668) |
| [`Audit.Modal.material_detachment_fails`](../Audit/Modal/Laws.lean#L118) | [Firma](firmas/Modal.md#auditmodalmaterial_detachment_fails) | [∅](axiomas.txt#L669) |

## [Audit/Modal/Pooling.lean](../Audit/Modal/Pooling.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Pool.source_at`](../Audit/Modal/Pooling.lean#L35) | [Firma](firmas/Modal.md#auditmodalpoolsource_at) | [∅](axiomas.txt#L670) |
| [`Audit.Modal.Pool.same_sources`](../Audit/Modal/Pooling.lean#L44) | [Firma](firmas/Modal.md#auditmodalpoolsame_sources) | [P Q](axiomas.txt#L671) |
| [`Audit.Modal.Pool.collect_eq`](../Audit/Modal/Pooling.lean#L50) | [Firma](firmas/Modal.md#auditmodalpoolcollect_eq) | [P Q](axiomas.txt#L672) |
| [`Audit.Modal.Pool.collect_fixed`](../Audit/Modal/Pooling.lean#L55) | [Firma](firmas/Modal.md#auditmodalpoolcollect_fixed) | [P Q](axiomas.txt#L673) |
| [`Audit.Modal.Pool.generated_iff`](../Audit/Modal/Pooling.lean#L67) | [Firma](firmas/Modal.md#auditmodalpoolgenerated_iff) | [P Q](axiomas.txt#L674) |
| [`Audit.Modal.Pool.same_eval`](../Audit/Modal/Pooling.lean#L77) | [Firma](firmas/Modal.md#auditmodalpoolsame_eval) | [P Q](axiomas.txt#L675) |
| [`Audit.Modal.Pool.stable`](../Audit/Modal/Pooling.lean#L89) | [Firma](firmas/Modal.md#auditmodalpoolstable) | [P Q](axiomas.txt#L676) |
| [`Audit.Modal.Pool.transfer`](../Audit/Modal/Pooling.lean#L94) | [Firma](firmas/Modal.md#auditmodalpooltransfer) | [P Q](axiomas.txt#L677) |
| [`Audit.Modal.Pool.transfer_in`](../Audit/Modal/Pooling.lean#L102) | [Firma](firmas/Modal.md#auditmodalpooltransfer_in) | [P Q](axiomas.txt#L678) |

## [Audit/Modal/Reports.lean](../Audit/Modal/Reports.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Reports.below_refl`](../Audit/Modal/Reports.lean#L27) | [Firma](firmas/Modal.md#auditmodalreportsbelow_refl) | [∅](axiomas.txt#L679) |
| [`Audit.Modal.Reports.other`](../Audit/Modal/Reports.lean#L29) | [Firma](firmas/Modal.md#auditmodalreportsother) | [P](axiomas.txt#L680) |
| [`Audit.Modal.Reports.at_summary`](../Audit/Modal/Reports.lean#L37) | [Firma](firmas/Modal.md#auditmodalreportsat_summary) | [P](axiomas.txt#L681) |
| [`Audit.Modal.Reports.generated_iff`](../Audit/Modal/Reports.lean#L46) | [Firma](firmas/Modal.md#auditmodalreportsgenerated_iff) | [P Q](axiomas.txt#L682) |
| [`Audit.Modal.Reports.below_eval`](../Audit/Modal/Reports.lean#L64) | [Firma](firmas/Modal.md#auditmodalreportsbelow_eval) | [P Q](axiomas.txt#L683) |
| [`Audit.Modal.Reports.upwards`](../Audit/Modal/Reports.lean#L80) | [Firma](firmas/Modal.md#auditmodalreportsupwards) | [P Q](axiomas.txt#L684) |
| [`Audit.Modal.Reports.stable`](../Audit/Modal/Reports.lean#L84) | [Firma](firmas/Modal.md#auditmodalreportsstable) | [P Q](axiomas.txt#L685) |
| [`Audit.Modal.Reports.transfer`](../Audit/Modal/Reports.lean#L89) | [Firma](firmas/Modal.md#auditmodalreportstransfer) | [P Q](axiomas.txt#L686) |
| [`Audit.Modal.Reports.possible_to_report`](../Audit/Modal/Reports.lean#L94) | [Firma](firmas/Modal.md#auditmodalreportspossible_to_report) | [P Q](axiomas.txt#L687) |
| [`Audit.Modal.Reports.test_generated`](../Audit/Modal/Reports.lean#L100) | [Firma](firmas/Modal.md#auditmodalreportstest_generated) | [P Q](axiomas.txt#L688) |
| [`Audit.Modal.Reports.is_system`](../Audit/Modal/Reports.lean#L104) | [Firma](firmas/Modal.md#auditmodalreportsis_system) | [P Q](axiomas.txt#L689) |
| [`Audit.Modal.Reports.genuinely_modal`](../Audit/Modal/Reports.lean#L111) | [Firma](firmas/Modal.md#auditmodalreportsgenuinely_modal) | [P Q](axiomas.txt#L690) |

## [Audit/Modal/Systems.lean](../Audit/Modal/Systems.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.semantic_tarski`](../Audit/Modal/Systems.lean#L47) | [Firma](firmas/Modal.md#auditmodalsemantic_tarski) | [∅](axiomas.txt#L691) |
| [`Audit.Modal.semantic_subst`](../Audit/Modal/Systems.lean#L52) | [Firma](firmas/Modal.md#auditmodalsemantic_subst) | [P Q](axiomas.txt#L692) |
| [`Audit.Modal.semantic_system`](../Audit/Modal/Systems.lean#L58) | [Firma](firmas/Modal.md#auditmodalsemantic_system) | [P Q](axiomas.txt#L693) |
| [`Audit.Modal.system_paraconsistent`](../Audit/Modal/Systems.lean#L62) | [Firma](firmas/Modal.md#auditmodalsystem_paraconsistent) | [∅](axiomas.txt#L694) |
| [`Audit.Modal.entailment_system`](../Audit/Modal/Systems.lean#L65) | [Firma](firmas/Modal.md#auditmodalentailment_system) | [P C Q](axiomas.txt#L695) |

## [Audit/Modal/Witness.lean](../Audit/Modal/Witness.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Pool.four_universal`](../Audit/Modal/Witness.lean#L13) | [Firma](firmas/Modal.md#auditmodalpoolfour_universal) | [∅](axiomas.txt#L696) |
| [`Audit.Modal.Pool.four_distinct`](../Audit/Modal/Witness.lean#L14) | [Firma](firmas/Modal.md#auditmodalpoolfour_distinct) | [∅](axiomas.txt#L697) |
| [`Audit.Modal.Pool.test_generated`](../Audit/Modal/Witness.lean#L21) | [Firma](firmas/Modal.md#auditmodalpooltest_generated) | [P Q](axiomas.txt#L698) |
| [`Audit.Modal.Pool.non_explosive`](../Audit/Modal/Witness.lean#L24) | [Firma](firmas/Modal.md#auditmodalpoolnon_explosive) | [P Q](axiomas.txt#L699) |
| [`Audit.Modal.Pool.genuinely_modal`](../Audit/Modal/Witness.lean#L31) | [Firma](firmas/Modal.md#auditmodalpoolgenuinely_modal) | [P Q](axiomas.txt#L700) |
| [`Audit.Modal.Pool.is_system`](../Audit/Modal/Witness.lean#L38) | [Firma](firmas/Modal.md#auditmodalpoolis_system) | [P Q](axiomas.txt#L701) |
| [`Audit.Modal.Pool.transfer_iff`](../Audit/Modal/Witness.lean#L43) | [Firma](firmas/Modal.md#auditmodalpooltransfer_iff) | [P Q](axiomas.txt#L702) |

## [Audit/Modal.lean](../Audit/Modal.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Value.ext`](../Audit/Modal.lean#L32) | [Firma](firmas/General.md#auditmodalvalueext) | [P](axiomas.txt#L703) |
| [`Audit.Modal.Value.double_flip`](../Audit/Modal.lean#L37) | [Firma](firmas/General.md#auditmodalvaluedouble_flip) | [∅](axiomas.txt#L704) |
| [`Audit.Modal.Value.both_iff`](../Audit/Modal.lean#L39) | [Firma](firmas/General.md#auditmodalvalueboth_iff) | [P](axiomas.txt#L705) |
| [`Audit.Modal.Value.neither_iff`](../Audit/Modal.lean#L43) | [Firma](firmas/General.md#auditmodalvalueneither_iff) | [P](axiomas.txt#L706) |
| [`Audit.Modal.models_nil`](../Audit/Modal.lean#L100) | [Firma](firmas/General.md#auditmodalmodels_nil) | [∅](axiomas.txt#L707) |
| [`Audit.Modal.models_cons`](../Audit/Modal.lean#L102) | [Firma](firmas/General.md#auditmodalmodels_cons) | [∅](axiomas.txt#L708) |
| [`Audit.Modal.holds_neg`](../Audit/Modal.lean#L111) | [Firma](firmas/General.md#auditmodalholds_neg) | [∅](axiomas.txt#L709) |
| [`Audit.Modal.holds_conj`](../Audit/Modal.lean#L112) | [Firma](firmas/General.md#auditmodalholds_conj) | [∅](axiomas.txt#L710) |
| [`Audit.Modal.holds_disj`](../Audit/Modal.lean#L113) | [Firma](firmas/General.md#auditmodalholds_disj) | [∅](axiomas.txt#L711) |
| [`Audit.Modal.holds_at`](../Audit/Modal.lean#L114) | [Firma](firmas/General.md#auditmodalholds_at) | [∅](axiomas.txt#L712) |
| [`Audit.Modal.holds_box`](../Audit/Modal.lean#L115) | [Firma](firmas/General.md#auditmodalholds_box) | [∅](axiomas.txt#L713) |
| [`Audit.Modal.holds_dia`](../Audit/Modal.lean#L116) | [Firma](firmas/General.md#auditmodalholds_dia) | [∅](axiomas.txt#L714) |
| [`Audit.Modal.holds_both`](../Audit/Modal.lean#L118) | [Firma](firmas/General.md#auditmodalholds_both) | [P](axiomas.txt#L715) |
| [`Audit.Modal.box_duality`](../Audit/Modal.lean#L121) | [Firma](firmas/General.md#auditmodalbox_duality) | [∅](axiomas.txt#L716) |
| [`Audit.Modal.dia_duality`](../Audit/Modal.lean#L122) | [Firma](firmas/General.md#auditmodaldia_duality) | [∅](axiomas.txt#L717) |
| [`Audit.Modal.eval_subst`](../Audit/Modal.lean#L137) | [Firma](firmas/General.md#auditmodaleval_subst) | [P Q](axiomas.txt#L718) |
| [`Audit.Modal.models_subst`](../Audit/Modal.lean#L145) | [Firma](firmas/General.md#auditmodalmodels_subst) | [P Q](axiomas.txt#L719) |

## [Audit/Operational.lean](../Audit/Operational.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Operational.embedding`](../Audit/Operational.lean#L25) | [Firma](firmas/General.md#auditoperationalembedding) | [P C Q](axiomas.txt#L720) |
| [`Audit.Operational.diagnostic_spec`](../Audit/Operational.lean#L36) | [Firma](firmas/General.md#auditoperationaldiagnostic_spec) | [P C Q](axiomas.txt#L721) |
| [`Audit.Operational.diagnostic_yes`](../Audit/Operational.lean#L43) | [Firma](firmas/General.md#auditoperationaldiagnostic_yes) | [P C Q](axiomas.txt#L722) |
| [`Audit.Operational.diagnostic_empty`](../Audit/Operational.lean#L50) | [Firma](firmas/General.md#auditoperationaldiagnostic_empty) | [P C Q](axiomas.txt#L723) |
| [`Audit.Operational.diagnostic_B`](../Audit/Operational.lean#L53) | [Firma](firmas/General.md#auditoperationaldiagnostic_b) | [P C Q](axiomas.txt#L724) |
| [`Audit.Operational.reported_answer`](../Audit/Operational.lean#L58) | [Firma](firmas/General.md#auditoperationalreported_answer) | [P C Q](axiomas.txt#L725) |
| [`Audit.Operational.diagnostic_premises`](../Audit/Operational.lean#L75) | [Firma](firmas/General.md#auditoperationaldiagnostic_premises) | [P C Q](axiomas.txt#L726) |
| [`Audit.Operational.substitution_obstruction`](../Audit/Operational.lean#L85) | [Firma](firmas/General.md#auditoperationalsubstitution_obstruction) | [P C Q](axiomas.txt#L727) |
| [`Audit.Operational.no_structural_extension`](../Audit/Operational.lean#L95) | [Firma](firmas/General.md#auditoperationalno_structural_extension) | [P C Q](axiomas.txt#L728) |
| [`Audit.Operational.single_step_price`](../Audit/Operational.lean#L103) | [Firma](firmas/General.md#auditoperationalsingle_step_price) | [P C Q](axiomas.txt#L729) |

## [Audit/OracleWorlds.lean](../Audit/OracleWorlds.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.OracleWorlds.distinct`](../Audit/OracleWorlds.lean#L12) | [Firma](firmas/General.md#auditoracleworldsdistinct) | [P C Q](axiomas.txt#L730) |
| [`Audit.OracleWorlds.consistent_premises`](../Audit/OracleWorlds.lean#L14) | [Firma](firmas/General.md#auditoracleworldsconsistent_premises) | [P C Q](axiomas.txt#L731) |
| [`Audit.OracleWorlds.two_possibilities`](../Audit/OracleWorlds.lean#L19) | [Firma](firmas/General.md#auditoracleworldstwo_possibilities) | [P C Q](axiomas.txt#L732) |
| [`Audit.OracleWorlds.neither_necessary`](../Audit/OracleWorlds.lean#L23) | [Firma](firmas/General.md#auditoracleworldsneither_necessary) | [P C Q](axiomas.txt#L733) |
| [`Audit.OracleWorlds.not_a_possible_contradiction`](../Audit/OracleWorlds.lean#L27) | [Firma](firmas/General.md#auditoracleworldsnot_a_possible_contradiction) | [P C Q](axiomas.txt#L734) |
| [`Audit.OracleWorlds.modal_profile`](../Audit/OracleWorlds.lean#L35) | [Firma](firmas/General.md#auditoracleworldsmodal_profile) | [P C Q](axiomas.txt#L735) |
| [`Audit.OracleWorlds.no_oracle_invariance`](../Audit/OracleWorlds.lean#L44) | [Firma](firmas/General.md#auditoracleworldsno_oracle_invariance) | [P C Q](axiomas.txt#L736) |
| [`Audit.OracleWorlds.modal_step_iff`](../Audit/OracleWorlds.lean#L48) | [Firma](firmas/General.md#auditoracleworldsmodal_step_iff) | [P C Q](axiomas.txt#L737) |
| [`Audit.OracleWorlds.combined_generated`](../Audit/OracleWorlds.lean#L58) | [Firma](firmas/General.md#auditoracleworldscombined_generated) | [P C Q](axiomas.txt#L738) |
| [`Audit.OracleWorlds.combined_both`](../Audit/OracleWorlds.lean#L61) | [Firma](firmas/General.md#auditoracleworldscombined_both) | [P C Q](axiomas.txt#L739) |
| [`Audit.OracleWorlds.designation_is_not_a_decider`](../Audit/OracleWorlds.lean#L67) | [Firma](firmas/General.md#auditoracleworldsdesignation_is_not_a_decider) | [P C Q](axiomas.txt#L740) |

## [Audit/Positive.lean](../Audit/Positive.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Positive.positive_necessity`](../Audit/Positive.lean#L30) | [Firma](firmas/General.md#auditpositivepositive_necessity) | [P C Q](axiomas.txt#L741) |
| [`Audit.Positive.contested_premises`](../Audit/Positive.lean#L41) | [Firma](firmas/General.md#auditpositivecontested_premises) | [P C Q](axiomas.txt#L742) |
| [`Audit.Positive.contested_both`](../Audit/Positive.lean#L45) | [Firma](firmas/General.md#auditpositivecontested_both) | [P C Q](axiomas.txt#L743) |
| [`Audit.Positive.contested_reflects`](../Audit/Positive.lean#L49) | [Firma](firmas/General.md#auditpositivecontested_reflects) | [P C Q](axiomas.txt#L744) |
| [`Audit.Positive.glut_to_positive`](../Audit/Positive.lean#L51) | [Firma](firmas/General.md#auditpositiveglut_to_positive) | [P C Q](axiomas.txt#L745) |
| [`Audit.Positive.glut_iff`](../Audit/Positive.lean#L59) | [Firma](firmas/General.md#auditpositiveglut_iff) | [P C Q](axiomas.txt#L746) |
| [`Audit.Positive.positive_iff`](../Audit/Positive.lean#L73) | [Firma](firmas/General.md#auditpositivepositive_iff) | [P C Q](axiomas.txt#L747) |
| [`Audit.Positive.combined_fails_positive`](../Audit/Positive.lean#L80) | [Firma](firmas/General.md#auditpositivecombined_fails_positive) | [P C Q](axiomas.txt#L748) |

## [Audit/QBF/MatrixSpace.lean](../Audit/QBF/MatrixSpace.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.Reader.stack_bound`](../Audit/QBF/MatrixSpace.lean#L19) | [Firma](firmas/QBF.md#auditqbfreaderstack_bound) | [P C Q](axiomas.txt#L749) |
| [`Audit.QBF.Reader.rank_decreases`](../Audit/QBF/MatrixSpace.lean#L24) | [Firma](firmas/QBF.md#auditqbfreaderrank_decreases) | [P C Q](axiomas.txt#L750) |
| [`Audit.QBF.Reader.width_bound`](../Audit/QBF/MatrixSpace.lean#L41) | [Firma](firmas/QBF.md#auditqbfreaderwidth_bound) | [P C Q](axiomas.txt#L751) |
| [`Audit.QBF.Reader.terminates`](../Audit/QBF/MatrixSpace.lean#L53) | [Firma](firmas/QBF.md#auditqbfreaderterminates) | [P C Q](axiomas.txt#L752) |
| [`Audit.QBF.Reader.drive_spec`](../Audit/QBF/MatrixSpace.lean#L81) | [Firma](firmas/QBF.md#auditqbfreaderdrive_spec) | [P C Q](axiomas.txt#L753) |
| [`Audit.QBF.Reader.check_spec`](../Audit/QBF/MatrixSpace.lean#L101) | [Firma](firmas/QBF.md#auditqbfreadercheck_spec) | [P C Q](axiomas.txt#L754) |
| [`Audit.QBF.Reader.can_check`](../Audit/QBF/MatrixSpace.lean#L104) | [Firma](firmas/QBF.md#auditqbfreadercan_check) | [P C Q](axiomas.txt#L755) |

## [Audit/QBF/Prefix.lean](../Audit/QBF/Prefix.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.bits_roundtrip`](../Audit/QBF/Prefix.lean#L15) | [Firma](firmas/QBF.md#auditqbfbits_roundtrip) | [P](axiomas.txt#L756) |
| [`Audit.QBF.put_eq_pack`](../Audit/QBF/Prefix.lean#L20) | [Firma](firmas/QBF.md#auditqbfput_eq_pack) | [P](axiomas.txt#L757) |
| [`Audit.QBF.strip_pack`](../Audit/QBF/Prefix.lean#L29) | [Firma](firmas/QBF.md#auditqbfstrip_pack) | [P C](axiomas.txt#L758) |
| [`Audit.QBF.strip_inv`](../Audit/QBF/Prefix.lean#L37) | [Firma](firmas/QBF.md#auditqbfstrip_inv) | [P C](axiomas.txt#L759) |
| [`Audit.QBF.strip_trace`](../Audit/QBF/Prefix.lean#L53) | [Firma](firmas/QBF.md#auditqbfstrip_trace) | [P C Q](axiomas.txt#L760) |
| [`Audit.QBF.can_strip`](../Audit/QBF/Prefix.lean#L63) | [Firma](firmas/QBF.md#auditqbfcan_strip) | [P C Q](axiomas.txt#L761) |
| [`Audit.QBF.prefix_valid`](../Audit/QBF/Prefix.lean#L75) | [Firma](firmas/QBF.md#auditqbfprefix_valid) | [P C](axiomas.txt#L762) |
| [`Audit.QBF.prefix_recover`](../Audit/QBF/Prefix.lean#L80) | [Firma](firmas/QBF.md#auditqbfprefix_recover) | [P C](axiomas.txt#L763) |

## [Audit/QBF/Reader.lean](../Audit/QBF/Reader.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.Reader.initial`](../Audit/QBF/Reader.lean#L66) | [Firma](firmas/QBF.md#auditqbfreaderinitial) | [P C](axiomas.txt#L764) |
| [`Audit.QBF.Reader.terminal`](../Audit/QBF/Reader.lean#L74) | [Firma](firmas/QBF.md#auditqbfreaderterminal) | [P C](axiomas.txt#L765) |
| [`Audit.QBF.Reader.need_var`](../Audit/QBF/Reader.lean#L80) | [Firma](firmas/QBF.md#auditqbfreaderneed_var) | [P C](axiomas.txt#L766) |
| [`Audit.QBF.Reader.need_neg`](../Audit/QBF/Reader.lean#L90) | [Firma](firmas/QBF.md#auditqbfreaderneed_neg) | [P C](axiomas.txt#L767) |
| [`Audit.QBF.Reader.need_binary`](../Audit/QBF/Reader.lean#L99) | [Firma](firmas/QBF.md#auditqbfreaderneed_binary) | [P C](axiomas.txt#L768) |
| [`Audit.QBF.Reader.index_more`](../Audit/QBF/Reader.lean#L111) | [Firma](firmas/QBF.md#auditqbfreaderindex_more) | [P C Q](axiomas.txt#L769) |
| [`Audit.QBF.Reader.index_end`](../Audit/QBF/Reader.lean#L122) | [Firma](firmas/QBF.md#auditqbfreaderindex_end) | [P C](axiomas.txt#L770) |
| [`Audit.QBF.Reader.invariant`](../Audit/QBF/Reader.lean#L137) | [Firma](firmas/QBF.md#auditqbfreaderinvariant) | [P C Q](axiomas.txt#L771) |

## [Audit/QBF/ReaderCode.lean](../Audit/QBF/ReaderCode.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.Reader.stack_width`](../Audit/QBF/ReaderCode.lean#L15) | [Firma](firmas/QBF.md#auditqbfreaderstack_width) | [P C Q](axiomas.txt#L772) |
| [`Audit.QBF.Reader.can_parts`](../Audit/QBF/ReaderCode.lean#L36) | [Firma](firmas/QBF.md#auditqbfreadercan_parts) | [P C](axiomas.txt#L773) |
| [`Audit.QBF.Reader.can_cursor`](../Audit/QBF/ReaderCode.lean#L40) | [Firma](firmas/QBF.md#auditqbfreadercan_cursor) | [P C](axiomas.txt#L774) |
| [`Audit.QBF.Reader.can_need`](../Audit/QBF/ReaderCode.lean#L43) | [Firma](firmas/QBF.md#auditqbfreadercan_need) | [P C Q](axiomas.txt#L775) |
| [`Audit.QBF.Reader.can_index`](../Audit/QBF/ReaderCode.lean#L47) | [Firma](firmas/QBF.md#auditqbfreadercan_index) | [P C Q](axiomas.txt#L776) |
| [`Audit.QBF.Reader.can_give`](../Audit/QBF/ReaderCode.lean#L52) | [Firma](firmas/QBF.md#auditqbfreadercan_give) | [P C Q](axiomas.txt#L777) |
| [`Audit.QBF.Reader.can_stack_empty`](../Audit/QBF/ReaderCode.lean#L57) | [Firma](firmas/QBF.md#auditqbfreadercan_stack_empty) | [P C Q](axiomas.txt#L778) |
| [`Audit.QBF.Reader.can_stack_tail`](../Audit/QBF/ReaderCode.lean#L65) | [Firma](firmas/QBF.md#auditqbfreadercan_stack_tail) | [P C Q](axiomas.txt#L779) |
| [`Audit.QBF.Reader.can_neg`](../Audit/QBF/ReaderCode.lean#L73) | [Firma](firmas/QBF.md#auditqbfreadercan_neg) | [P C Q](axiomas.txt#L780) |
| [`Audit.QBF.Reader.can_left`](../Audit/QBF/ReaderCode.lean#L78) | [Firma](firmas/QBF.md#auditqbfreadercan_left) | [P C Q](axiomas.txt#L781) |
| [`Audit.QBF.Reader.can_right`](../Audit/QBF/ReaderCode.lean#L83) | [Firma](firmas/QBF.md#auditqbfreadercan_right) | [P C Q](axiomas.txt#L782) |
| [`Audit.QBF.Reader.can_read_need`](../Audit/QBF/ReaderCode.lean#L88) | [Firma](firmas/QBF.md#auditqbfreadercan_read_need) | [P C Q](axiomas.txt#L783) |
| [`Audit.QBF.Reader.can_read_index`](../Audit/QBF/ReaderCode.lean#L98) | [Firma](firmas/QBF.md#auditqbfreadercan_read_index) | [P C Q](axiomas.txt#L784) |
| [`Audit.QBF.Reader.can_read_give`](../Audit/QBF/ReaderCode.lean#L108) | [Firma](firmas/QBF.md#auditqbfreadercan_read_give) | [P C Q](axiomas.txt#L785) |
| [`Audit.QBF.Reader.can_read`](../Audit/QBF/ReaderCode.lean#L123) | [Firma](firmas/QBF.md#auditqbfreadercan_read) | [P C Q](axiomas.txt#L786) |
| [`Audit.QBF.Reader.can_active`](../Audit/QBF/ReaderCode.lean#L137) | [Firma](firmas/QBF.md#auditqbfreadercan_active) | [P C Q](axiomas.txt#L787) |
| [`Audit.QBF.Reader.can_result`](../Audit/QBF/ReaderCode.lean#L144) | [Firma](firmas/QBF.md#auditqbfreadercan_result) | [P C Q](axiomas.txt#L788) |

## [Audit/QBF/Space.lean](../Audit/QBF/Space.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.truthTree_spec`](../Audit/QBF/Space.lean#L12) | [Firma](firmas/QBF.md#auditqbftruthtree_spec) | [P C Q](axiomas.txt#L789) |
| [`Audit.QBF.treeCheck_spec`](../Audit/QBF/Space.lean#L45) | [Firma](firmas/QBF.md#auditqbftreecheck_spec) | [P C Q](axiomas.txt#L790) |
| [`Audit.QBF.treeCheck_space`](../Audit/QBF/Space.lean#L61) | [Firma](firmas/QBF.md#auditqbftreecheck_space) | [P C Q](axiomas.txt#L791) |
| [`Audit.QBF.tqbf_in_PSPACE`](../Audit/QBF/Space.lean#L65) | [Firma](firmas/QBF.md#auditqbftqbf_in_pspace) | [P C Q](axiomas.txt#L792) |
| [`Audit.QBF.space_oracle_closed`](../Audit/QBF/Space.lean#L67) | [Firma](firmas/QBF.md#auditqbfspace_oracle_closed) | [P C Q](axiomas.txt#L793) |
| [`Audit.QBF.np_A_upper`](../Audit/QBF/Space.lean#L70) | [Firma](firmas/QBF.md#auditqbfnp_a_upper) | [P C Q](axiomas.txt#L794) |

## [Audit/QBF.lean](../Audit/QBF.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.oracle_spec`](../Audit/QBF.lean#L76) | [Firma](firmas/General.md#auditqbforacle_spec) | [P C Q](axiomas.txt#L795) |
| [`Audit.QBF.nil_not_tqbf`](../Audit/QBF.lean#L80) | [Firma](firmas/General.md#auditqbfnil_not_tqbf) | [P C](axiomas.txt#L796) |
| [`Audit.QBF.oracle_language`](../Audit/QBF.lean#L85) | [Firma](firmas/General.md#auditqbforacle_language) | [P C Q](axiomas.txt#L797) |
| [`Audit.QBF.unary_unique`](../Audit/QBF.lean#L88) | [Firma](firmas/General.md#auditqbfunary_unique) | [P](axiomas.txt#L798) |
| [`Audit.QBF.write_unique`](../Audit/QBF.lean#L99) | [Firma](firmas/General.md#auditqbfwrite_unique) | [P](axiomas.txt#L799) |
| [`Audit.QBF.put_unique`](../Audit/QBF.lean#L116) | [Firma](firmas/General.md#auditqbfput_unique) | [P](axiomas.txt#L800) |
| [`Audit.QBF.sat_spec`](../Audit/QBF.lean#L132) | [Firma](firmas/General.md#auditqbfsat_spec) | [P C](axiomas.txt#L801) |
| [`Audit.QBF.tqbf_spec`](../Audit/QBF.lean#L141) | [Firma](firmas/General.md#auditqbftqbf_spec) | [P C](axiomas.txt#L802) |
| [`Audit.QBF.exists_prefix`](../Audit/QBF.lean#L150) | [Firma](firmas/General.md#auditqbfexists_prefix) | [P C Q](axiomas.txt#L803) |
| [`Audit.QBF.existential_closure`](../Audit/QBF.lean#L165) | [Firma](firmas/General.md#auditqbfexistential_closure) | [P C Q](axiomas.txt#L804) |
| [`Audit.QBF.expand_unary`](../Audit/QBF.lean#L176) | [Firma](firmas/General.md#auditqbfexpand_unary) | [P](axiomas.txt#L805) |
| [`Audit.QBF.expand_length`](../Audit/QBF.lean#L182) | [Firma](firmas/General.md#auditqbfexpand_length) | [P C Q](axiomas.txt#L806) |
| [`Audit.QBF.expand_reflects`](../Audit/QBF.lean#L189) | [Firma](firmas/General.md#auditqbfexpand_reflects) | [P](axiomas.txt#L807) |
| [`Audit.QBF.sat_iff_tqbf`](../Audit/QBF.lean#L207) | [Firma](firmas/General.md#auditqbfsat_iff_tqbf) | [P C Q](axiomas.txt#L808) |

## [Audit/Query.lean](../Audit/Query.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.query_code`](../Audit/Query.lean#L12) | [Firma](firmas/General.md#auditqbfquery_code) | [P C](axiomas.txt#L809) |
| [`Audit.QBF.fetched`](../Audit/Query.lean#L16) | [Firma](firmas/General.md#auditqbffetched) | [P C](axiomas.txt#L810) |
| [`Audit.QBF.instruction_cases`](../Audit/Query.lean#L23) | [Firma](firmas/General.md#auditqbfinstruction_cases) | [P C](axiomas.txt#L811) |
| [`Audit.QBF.query_stops`](../Audit/Query.lean#L42) | [Firma](firmas/General.md#auditqbfquery_stops) | [P C Q](axiomas.txt#L812) |
| [`Audit.QBF.query_before_halt`](../Audit/Query.lean#L58) | [Firma](firmas/General.md#auditqbfquery_before_halt) | [P C Q](axiomas.txt#L813) |
| [`Audit.QBF.no_second_query`](../Audit/Query.lean#L78) | [Firma](firmas/General.md#auditqbfno_second_query) | [P C Q](axiomas.txt#L814) |
| [`Audit.QBF.exactly_one_query`](../Audit/Query.lean#L87) | [Firma](firmas/General.md#auditqbfexactly_one_query) | [P C Q](axiomas.txt#L815) |

## [Audit/Reception.lean](../Audit/Reception.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reception.generated`](../Audit/Reception.lean#L14) | [Firma](firmas/General.md#auditreceptiongenerated) | [P C Q](axiomas.txt#L816) |
| [`Audit.Reception.keeps_sources`](../Audit/Reception.lean#L17) | [Firma](firmas/General.md#auditreceptionkeeps_sources) | [P C Q](axiomas.txt#L817) |
| [`Audit.Reception.received_both`](../Audit/Reception.lean#L21) | [Firma](firmas/General.md#auditreceptionreceived_both) | [P C Q](axiomas.txt#L818) |
| [`Audit.Reception.sources`](../Audit/Reception.lean#L28) | [Firma](firmas/General.md#auditreceptionsources) | [P C Q](axiomas.txt#L819) |
| [`Audit.Reception.premises_received`](../Audit/Reception.lean#L34) | [Firma](firmas/General.md#auditreceptionpremises_received) | [P C Q](axiomas.txt#L820) |
| [`Audit.Reception.article_received`](../Audit/Reception.lean#L38) | [Firma](firmas/General.md#auditreceptionarticle_received) | [P Q](axiomas.txt#L821) |
| [`Audit.Reception.objection_received`](../Audit/Reception.lean#L43) | [Firma](firmas/General.md#auditreceptionobjection_received) | [P Q](axiomas.txt#L822) |
| [`Audit.Reception.neither_source_replaced`](../Audit/Reception.lean#L47) | [Firma](firmas/General.md#auditreceptionneither_source_replaced) | [P C Q](axiomas.txt#L823) |
| [`Audit.Reception.no_faithfulness`](../Audit/Reception.lean#L62) | [Firma](firmas/General.md#auditreceptionno_faithfulness) | [P C Q](axiomas.txt#L824) |
| [`Audit.Reception.positive_price`](../Audit/Reception.lean#L66) | [Firma](firmas/General.md#auditreceptionpositive_price) | [P C Q](axiomas.txt#L825) |
| [`Audit.Reception.directed_witness`](../Audit/Reception.lean#L81) | [Firma](firmas/General.md#auditreceptiondirected_witness) | [P C Q](axiomas.txt#L826) |

## [Audit/Reduction/Barrier.lean](../Audit/Reduction/Barrier.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Barrier.external_iff`](../Audit/Reduction/Barrier.lean#L15) | [Firma](firmas/Reduction.md#auditreductionbarrierexternal_iff) | [P C Q](axiomas.txt#L827) |
| [`Audit.Reduction.Barrier.actual_mixed`](../Audit/Reduction/Barrier.lean#L24) | [Firma](firmas/Reduction.md#auditreductionbarrieractual_mixed) | [P C Q](axiomas.txt#L828) |
| [`Audit.Reduction.Barrier.coexist_iff`](../Audit/Reduction/Barrier.lean#L32) | [Firma](firmas/Reduction.md#auditreductionbarriercoexist_iff) | [P](axiomas.txt#L829) |
| [`Audit.Reduction.Barrier.absence_iff`](../Audit/Reduction/Barrier.lean#L37) | [Firma](firmas/Reduction.md#auditreductionbarrierabsence_iff) | [∅](axiomas.txt#L830) |
| [`Audit.Reduction.Barrier.actual`](../Audit/Reduction/Barrier.lean#L47) | [Firma](firmas/Reduction.md#auditreductionbarrieractual) | [P C Q](axiomas.txt#L831) |
| [`Audit.Reduction.Barrier.forced`](../Audit/Reduction/Barrier.lean#L54) | [Firma](firmas/Reduction.md#auditreductionbarrierforced) | [P](axiomas.txt#L832) |
| [`Audit.Reduction.Barrier.total_formula`](../Audit/Reduction/Barrier.lean#L60) | [Firma](firmas/Reduction.md#auditreductionbarriertotal_formula) | [P C Q](axiomas.txt#L833) |
| [`Audit.Reduction.Barrier.absence_scheme`](../Audit/Reduction/Barrier.lean#L89) | [Firma](firmas/Reduction.md#auditreductionbarrierabsence_scheme) | [P C Q](axiomas.txt#L834) |
| [`Audit.Reduction.Barrier.both_directions`](../Audit/Reduction/Barrier.lean#L108) | [Firma](firmas/Reduction.md#auditreductionbarrierboth_directions) | [P Q](axiomas.txt#L835) |

## [Audit/Reduction/Calculi.lean](../Audit/Reduction/Calculi.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Inbox.scheme_spec`](../Audit/Reduction/Calculi.lean#L14) | [Firma](firmas/Reduction.md#auditreductioninboxscheme_spec) | [P](axiomas.txt#L836) |
| [`Audit.Reduction.Inbox.adequacy`](../Audit/Reduction/Calculi.lean#L26) | [Firma](firmas/Reduction.md#auditreductioninboxadequacy) | [P C Q](axiomas.txt#L837) |
| [`Audit.Reduction.Inbox.calculus_eq`](../Audit/Reduction/Calculi.lean#L39) | [Firma](firmas/Reduction.md#auditreductioninboxcalculus_eq) | [P C Q](axiomas.txt#L838) |
| [`Audit.Reduction.Denial.clash_iff`](../Audit/Reduction/Calculi.lean#L58) | [Firma](firmas/Reduction.md#auditreductiondenialclash_iff) | [∅](axiomas.txt#L839) |
| [`Audit.Reduction.Denial.exception_iff`](../Audit/Reduction/Calculi.lean#L61) | [Firma](firmas/Reduction.md#auditreductiondenialexception_iff) | [P C Q](axiomas.txt#L840) |
| [`Audit.Reduction.Denial.adequacy`](../Audit/Reduction/Calculi.lean#L73) | [Firma](firmas/Reduction.md#auditreductiondenialadequacy) | [P C Q](axiomas.txt#L841) |
| [`Audit.Reduction.Denial.calculus_eq`](../Audit/Reduction/Calculi.lean#L95) | [Firma](firmas/Reduction.md#auditreductiondenialcalculus_eq) | [P C Q](axiomas.txt#L842) |

## [Audit/Reduction/Denial.lean](../Audit/Reduction/Denial.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Denial.stable`](../Audit/Reduction/Denial.lean#L19) | [Firma](firmas/Reduction.md#auditreductiondenialstable) | [P Q](axiomas.txt#L843) |
| [`Audit.Reduction.Denial.example_models`](../Audit/Reduction/Denial.lean#L32) | [Firma](firmas/Reduction.md#auditreductiondenialexample_models) | [P C Q](axiomas.txt#L844) |
| [`Audit.Reduction.Denial.without_barrier`](../Audit/Reduction/Denial.lean#L37) | [Firma](firmas/Reduction.md#auditreductiondenialwithout_barrier) | [∅](axiomas.txt#L845) |
| [`Audit.Reduction.Denial.with_barrier`](../Audit/Reduction/Denial.lean#L40) | [Firma](firmas/Reduction.md#auditreductiondenialwith_barrier) | [P](axiomas.txt#L846) |
| [`Audit.Reduction.Denial.no_B_transfer`](../Audit/Reduction/Denial.lean#L43) | [Firma](firmas/Reduction.md#auditreductiondenialno_b_transfer) | [P C Q](axiomas.txt#L847) |
| [`Audit.Reduction.Denial.no_A_transfer`](../Audit/Reduction/Denial.lean#L47) | [Firma](firmas/Reduction.md#auditreductiondenialno_a_transfer) | [P C Q](axiomas.txt#L848) |
| [`Audit.Reduction.Denial.not_explosive`](../Audit/Reduction/Denial.lean#L51) | [Firma](firmas/Reduction.md#auditreductiondenialnot_explosive) | [P C Q](axiomas.txt#L849) |
| [`Audit.Reduction.Denial.system`](../Audit/Reduction/Denial.lean#L60) | [Firma](firmas/Reduction.md#auditreductiondenialsystem) | [P C Q](axiomas.txt#L850) |
| [`Audit.Reduction.Denial.modality`](../Audit/Reduction/Denial.lean#L63) | [Firma](firmas/Reduction.md#auditreductiondenialmodality) | [P C Q](axiomas.txt#L851) |
| [`Audit.Reduction.Denial.not_sound`](../Audit/Reduction/Denial.lean#L68) | [Firma](firmas/Reduction.md#auditreductiondenialnot_sound) | [P C Q](axiomas.txt#L852) |
| [`Audit.Reduction.Denial.audit`](../Audit/Reduction/Denial.lean#L74) | [Firma](firmas/Reduction.md#auditreductiondenialaudit) | [P C Q](axiomas.txt#L853) |

## [Audit/Reduction/Derivation.lean](../Audit/Reduction/Derivation.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Inbox.leaves`](../Audit/Reduction/Derivation.lean#L34) | [Firma](firmas/Reduction.md#auditreductioninboxleaves) | [P C](axiomas.txt#L854) |
| [`Audit.Reduction.Inbox.explicit_derivation`](../Audit/Reduction/Derivation.lean#L42) | [Firma](firmas/Reduction.md#auditreductioninboxexplicit_derivation) | [P C Q](axiomas.txt#L855) |
| [`Audit.Reduction.Inbox.reception_required`](../Audit/Reduction/Derivation.lean#L49) | [Firma](firmas/Reduction.md#auditreductioninboxreception_required) | [P C Q](axiomas.txt#L856) |
| [`Audit.Reduction.Inbox.test_model`](../Audit/Reduction/Derivation.lean#L67) | [Firma](firmas/Reduction.md#auditreductioninboxtest_model) | [P C Q](axiomas.txt#L857) |
| [`Audit.Reduction.Inbox.no_explosion_after_delivery`](../Audit/Reduction/Derivation.lean#L80) | [Firma](firmas/Reduction.md#auditreductioninboxno_explosion_after_delivery) | [P C Q](axiomas.txt#L858) |
| [`Audit.Reduction.Inbox.delivery_price`](../Audit/Reduction/Derivation.lean#L92) | [Firma](firmas/Reduction.md#auditreductioninboxdelivery_price) | [P C Q](axiomas.txt#L859) |
| [`Audit.Reduction.Inbox.no_concrete_delivery`](../Audit/Reduction/Derivation.lean#L100) | [Firma](firmas/Reduction.md#auditreductioninboxno_concrete_delivery) | [P C Q](axiomas.txt#L860) |

## [Audit/Reduction/Dual.lean](../Audit/Reduction/Dual.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Dual.involution`](../Audit/Reduction/Dual.lean#L17) | [Firma](firmas/Reduction.md#auditreductiondualinvolution) | [P C Q](axiomas.txt#L861) |
| [`Audit.Reduction.Dual.twice`](../Audit/Reduction/Dual.lean#L20) | [Firma](firmas/Reduction.md#auditreductiondualtwice) | [P C Q](axiomas.txt#L862) |
| [`Audit.Reduction.Dual.eval_swap`](../Audit/Reduction/Dual.lean#L33) | [Firma](firmas/Reduction.md#auditreductiondualeval_swap) | [P C Q](axiomas.txt#L863) |
| [`Audit.Reduction.Dual.designation`](../Audit/Reduction/Dual.lean#L57) | [Firma](firmas/Reduction.md#auditreductiondualdesignation) | [P C Q](axiomas.txt#L864) |
| [`Audit.Reduction.Dual.reverse_order`](../Audit/Reduction/Dual.lean#L63) | [Firma](firmas/Reduction.md#auditreductiondualreverse_order) | [P C Q](axiomas.txt#L865) |
| [`Audit.Reduction.Dual.generated_iff`](../Audit/Reduction/Dual.lean#L72) | [Firma](firmas/Reduction.md#auditreductiondualgenerated_iff) | [P C Q](axiomas.txt#L866) |

## [Audit/Reduction/Equivalence.lean](../Audit/Reduction/Equivalence.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Equivalence.base_spec`](../Audit/Reduction/Equivalence.lean#L19) | [Firma](firmas/Reduction.md#auditreductionequivalencebase_spec) | [P C Q](axiomas.txt#L867) |
| [`Audit.Reduction.Equivalence.context_iff`](../Audit/Reduction/Equivalence.lean#L25) | [Firma](firmas/Reduction.md#auditreductionequivalencecontext_iff) | [P](axiomas.txt#L868) |
| [`Audit.Reduction.Equivalence.article_iff`](../Audit/Reduction/Equivalence.lean#L37) | [Firma](firmas/Reduction.md#auditreductionequivalencearticle_iff) | [P Q](axiomas.txt#L869) |
| [`Audit.Reduction.Equivalence.reports_direction`](../Audit/Reduction/Equivalence.lean#L44) | [Firma](firmas/Reduction.md#auditreductionequivalencereports_direction) | [P C Q](axiomas.txt#L870) |
| [`Audit.Reduction.Equivalence.context_matters`](../Audit/Reduction/Equivalence.lean#L56) | [Firma](firmas/Reduction.md#auditreductionequivalencecontext_matters) | [P C Q](axiomas.txt#L871) |
| [`Audit.Reduction.Equivalence.material_value`](../Audit/Reduction/Equivalence.lean#L67) | [Firma](firmas/Reduction.md#auditreductionequivalencematerial_value) | [∅](axiomas.txt#L872) |
| [`Audit.Reduction.Equivalence.detachment_iff`](../Audit/Reduction/Equivalence.lean#L70) | [Firma](firmas/Reduction.md#auditreductionequivalencedetachment_iff) | [∅](axiomas.txt#L873) |
| [`Audit.Reduction.Equivalence.detach_if_consistent`](../Audit/Reduction/Equivalence.lean#L76) | [Firma](firmas/Reduction.md#auditreductionequivalencedetach_if_consistent) | [∅](axiomas.txt#L874) |
| [`Audit.Reduction.Equivalence.material_all_iff`](../Audit/Reduction/Equivalence.lean#L83) | [Firma](firmas/Reduction.md#auditreductionequivalencematerial_all_iff) | [P C Q](axiomas.txt#L875) |
| [`Audit.Reduction.Equivalence.named_of_absence`](../Audit/Reduction/Equivalence.lean#L100) | [Firma](firmas/Reduction.md#auditreductionequivalencenamed_of_absence) | [P C Q](axiomas.txt#L876) |
| [`Audit.Reduction.Equivalence.every_named`](../Audit/Reduction/Equivalence.lean#L104) | [Firma](firmas/Reduction.md#auditreductionequivalenceevery_named) | [P C Q](axiomas.txt#L877) |
| [`Audit.Reduction.Equivalence.material_without_transfer`](../Audit/Reduction/Equivalence.lean#L111) | [Firma](firmas/Reduction.md#auditreductionequivalencematerial_without_transfer) | [P C Q](axiomas.txt#L878) |
| [`Audit.Reduction.Equivalence.exchange_without_material`](../Audit/Reduction/Equivalence.lean#L126) | [Firma](firmas/Reduction.md#auditreductionequivalenceexchange_without_material) | [P C Q](axiomas.txt#L879) |
| [`Audit.Reduction.Equivalence.independent_readings`](../Audit/Reduction/Equivalence.lean#L137) | [Firma](firmas/Reduction.md#auditreductionequivalenceindependent_readings) | [P C Q](axiomas.txt#L880) |
| [`Audit.Reduction.Equivalence.return_objection`](../Audit/Reduction/Equivalence.lean#L162) | [Firma](firmas/Reduction.md#auditreductionequivalencereturn_objection) | [P Q](axiomas.txt#L881) |

## [Audit/Reduction/Experiment.lean](../Audit/Reduction/Experiment.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Experiment.adequate`](../Audit/Reduction/Experiment.lean#L29) | [Firma](firmas/Reduction.md#auditreductionexperimentadequate) | [P C Q](axiomas.txt#L882) |
| [`Audit.Reduction.Experiment.denials`](../Audit/Reduction/Experiment.lean#L41) | [Firma](firmas/Reduction.md#auditreductionexperimentdenials) | [∅](axiomas.txt#L883) |
| [`Audit.Reduction.Experiment.receives`](../Audit/Reduction/Experiment.lean#L47) | [Firma](firmas/Reduction.md#auditreductionexperimentreceives) | [P Q](axiomas.txt#L884) |
| [`Audit.Reduction.Experiment.common`](../Audit/Reduction/Experiment.lean#L54) | [Firma](firmas/Reduction.md#auditreductionexperimentcommon) | [P Q](axiomas.txt#L885) |
| [`Audit.Reduction.Experiment.atName_spec`](../Audit/Reduction/Experiment.lean#L81) | [Firma](firmas/Reduction.md#auditreductionexperimentatname_spec) | [∅](axiomas.txt#L886) |
| [`Audit.Reduction.Experiment.all_selected`](../Audit/Reduction/Experiment.lean#L92) | [Firma](firmas/Reduction.md#auditreductionexperimentall_selected) | [∅](axiomas.txt#L887) |
| [`Audit.Reduction.Experiment.selected_iff`](../Audit/Reduction/Experiment.lean#L94) | [Firma](firmas/Reduction.md#auditreductionexperimentselected_iff) | [P Q](axiomas.txt#L888) |
| [`Audit.Reduction.Experiment.shrink`](../Audit/Reduction/Experiment.lean#L107) | [Firma](firmas/Reduction.md#auditreductionexperimentshrink) | [P Q](axiomas.txt#L889) |
| [`Audit.Reduction.Experiment.omitted`](../Audit/Reduction/Experiment.lean#L116) | [Firma](firmas/Reduction.md#auditreductionexperimentomitted) | [P C Q](axiomas.txt#L890) |
| [`Audit.Reduction.Experiment.isolated_ok`](../Audit/Reduction/Experiment.lean#L131) | [Firma](firmas/Reduction.md#auditreductionexperimentisolated_ok) | [P Q](axiomas.txt#L891) |
| [`Audit.Reduction.Experiment.possibility`](../Audit/Reduction/Experiment.lean#L136) | [Firma](firmas/Reduction.md#auditreductionexperimentpossibility) | [P C Q](axiomas.txt#L892) |
| [`Audit.Reduction.Experiment.at_zero`](../Audit/Reduction/Experiment.lean#L164) | [Firma](firmas/Reduction.md#auditreductionexperimentat_zero) | [P C Q](axiomas.txt#L893) |
| [`Audit.Reduction.Experiment.low_model`](../Audit/Reduction/Experiment.lean#L193) | [Firma](firmas/Reduction.md#auditreductionexperimentlow_model) | [P C Q](axiomas.txt#L894) |
| [`Audit.Reduction.Experiment.at_B`](../Audit/Reduction/Experiment.lean#L210) | [Firma](firmas/Reduction.md#auditreductionexperimentat_b) | [P C Q](axiomas.txt#L895) |
| [`Audit.Reduction.Experiment.no_neg_q`](../Audit/Reduction/Experiment.lean#L234) | [Firma](firmas/Reduction.md#auditreductionexperimentno_neg_q) | [P C Q](axiomas.txt#L896) |
| [`Audit.Reduction.Experiment.conjunction`](../Audit/Reduction/Experiment.lean#L245) | [Firma](firmas/Reduction.md#auditreductionexperimentconjunction) | [P C Q](axiomas.txt#L897) |
| [`Audit.Reduction.Experiment.split_model`](../Audit/Reduction/Experiment.lean#L256) | [Firma](firmas/Reduction.md#auditreductionexperimentsplit_model) | [P Q](axiomas.txt#L898) |
| [`Audit.Reduction.Experiment.uniform_absence`](../Audit/Reduction/Experiment.lean#L270) | [Firma](firmas/Reduction.md#auditreductionexperimentuniform_absence) | [P C Q](axiomas.txt#L899) |
| [`Audit.Reduction.Experiment.absence_checked`](../Audit/Reduction/Experiment.lean#L310) | [Firma](firmas/Reduction.md#auditreductionexperimentabsence_checked) | [P C Q](axiomas.txt#L900) |
| [`Audit.Reduction.Experiment.modality_checked`](../Audit/Reduction/Experiment.lean#L322) | [Firma](firmas/Reduction.md#auditreductionexperimentmodality_checked) | [P C Q](axiomas.txt#L901) |
| [`Audit.Reduction.Experiment.extra_checked`](../Audit/Reduction/Experiment.lean#L335) | [Firma](firmas/Reduction.md#auditreductionexperimentextra_checked) | [P C Q](axiomas.txt#L902) |
| [`Audit.Reduction.Experiment.high_out_model`](../Audit/Reduction/Experiment.lean#L375) | [Firma](firmas/Reduction.md#auditreductionexperimenthigh_out_model) | [P C Q](axiomas.txt#L903) |
| [`Audit.Reduction.Experiment.against_A`](../Audit/Reduction/Experiment.lean#L384) | [Firma](firmas/Reduction.md#auditreductionexperimentagainst_a) | [P C Q](axiomas.txt#L904) |
| [`Audit.Reduction.Experiment.answer_spec`](../Audit/Reduction/Experiment.lean#L439) | [Firma](firmas/Reduction.md#auditreductionexperimentanswer_spec) | [P C Q](axiomas.txt#L905) |

## [Audit/Reduction/Identification.lean](../Audit/Reduction/Identification.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Identification.stable`](../Audit/Reduction/Identification.lean#L37) | [Firma](firmas/Reduction.md#auditreductionidentificationstable) | [P Q](axiomas.txt#L906) |
| [`Audit.Reduction.Identification.rename_spec`](../Audit/Reduction/Identification.lean#L45) | [Firma](firmas/Reduction.md#auditreductionidentificationrename_spec) | [P Q](axiomas.txt#L907) |
| [`Audit.Reduction.Identification.duplicate_distinct`](../Audit/Reduction/Identification.lean#L69) | [Firma](firmas/Reduction.md#auditreductionidentificationduplicate_distinct) | [∅](axiomas.txt#L908) |
| [`Audit.Reduction.Identification.duplicate_eval`](../Audit/Reduction/Identification.lean#L74) | [Firma](firmas/Reduction.md#auditreductionidentificationduplicate_eval) | [P](axiomas.txt#L909) |
| [`Audit.Reduction.Identification.duplicate_models`](../Audit/Reduction/Identification.lean#L102) | [Firma](firmas/Reduction.md#auditreductionidentificationduplicate_models) | [P Q](axiomas.txt#L910) |
| [`Audit.Reduction.Identification.adequacy`](../Audit/Reduction/Identification.lean#L114) | [Firma](firmas/Reduction.md#auditreductionidentificationadequacy) | [P C Q](axiomas.txt#L911) |
| [`Audit.Reduction.Identification.calculus_eq`](../Audit/Reduction/Identification.lean#L136) | [Firma](firmas/Reduction.md#auditreductionidentificationcalculus_eq) | [P C Q](axiomas.txt#L912) |
| [`Audit.Reduction.Identification.example_models`](../Audit/Reduction/Identification.lean#L139) | [Firma](firmas/Reduction.md#auditreductionidentificationexample_models) | [P C Q](axiomas.txt#L913) |
| [`Audit.Reduction.Identification.system`](../Audit/Reduction/Identification.lean#L147) | [Firma](firmas/Reduction.md#auditreductionidentificationsystem) | [P C Q](axiomas.txt#L914) |
| [`Audit.Reduction.Identification.modal`](../Audit/Reduction/Identification.lean#L154) | [Firma](firmas/Reduction.md#auditreductionidentificationmodal) | [P C Q](axiomas.txt#L915) |
| [`Audit.Reduction.Identification.extends_inbox`](../Audit/Reduction/Identification.lean#L159) | [Firma](firmas/Reduction.md#auditreductionidentificationextends_inbox) | [P C Q](axiomas.txt#L916) |
| [`Audit.Reduction.Identification.exchange`](../Audit/Reduction/Identification.lean#L165) | [Firma](firmas/Reduction.md#auditreductionidentificationexchange) | [P C Q](axiomas.txt#L917) |
| [`Audit.Reduction.Identification.objection_at_A`](../Audit/Reduction/Identification.lean#L171) | [Firma](firmas/Reduction.md#auditreductionidentificationobjection_at_a) | [P C Q](axiomas.txt#L918) |
| [`Audit.Reduction.Identification.strict_extension`](../Audit/Reduction/Identification.lean#L174) | [Firma](firmas/Reduction.md#auditreductionidentificationstrict_extension) | [P C Q](axiomas.txt#L919) |
| [`Audit.Reduction.Identification.not_explosive`](../Audit/Reduction/Identification.lean#L178) | [Firma](firmas/Reduction.md#auditreductionidentificationnot_explosive) | [P C Q](axiomas.txt#L920) |
| [`Audit.Reduction.Identification.cost`](../Audit/Reduction/Identification.lean#L191) | [Firma](firmas/Reduction.md#auditreductionidentificationcost) | [P C Q](axiomas.txt#L921) |
| [`Audit.Reduction.Identification.audit`](../Audit/Reduction/Identification.lean#L197) | [Firma](firmas/Reduction.md#auditreductionidentificationaudit) | [P C Q](axiomas.txt#L922) |

## [Audit/Reduction/Invariant.lean](../Audit/Reduction/Invariant.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Global.homogeneous`](../Audit/Reduction/Invariant.lean#L31) | [Firma](firmas/Reduction.md#auditreductionglobalhomogeneous) | [P](axiomas.txt#L923) |
| [`Audit.Reduction.Global.dia_value`](../Audit/Reduction/Invariant.lean#L33) | [Firma](firmas/Reduction.md#auditreductionglobaldia_value) | [P](axiomas.txt#L924) |
| [`Audit.Reduction.Global.box_value`](../Audit/Reduction/Invariant.lean#L40) | [Firma](firmas/Reduction.md#auditreductionglobalbox_value) | [P](axiomas.txt#L925) |
| [`Audit.Reduction.Global.eval_project`](../Audit/Reduction/Invariant.lean#L45) | [Firma](firmas/Reduction.md#auditreductionglobaleval_project) | [P](axiomas.txt#L926) |
| [`Audit.Reduction.Global.constant_models`](../Audit/Reduction/Invariant.lean#L58) | [Firma](firmas/Reduction.md#auditreductionglobalconstant_models) | [P Q](axiomas.txt#L927) |
| [`Audit.Reduction.Global.eval_constant`](../Audit/Reduction/Invariant.lean#L63) | [Firma](firmas/Reduction.md#auditreductionglobaleval_constant) | [P Q](axiomas.txt#L928) |
| [`Audit.Reduction.Global.adequate`](../Audit/Reduction/Invariant.lean#L76) | [Firma](firmas/Reduction.md#auditreductionglobaladequate) | [P C Q](axiomas.txt#L929) |
| [`Audit.Reduction.Global.proof_eq`](../Audit/Reduction/Invariant.lean#L98) | [Firma](firmas/Reduction.md#auditreductionglobalproof_eq) | [P C Q](axiomas.txt#L930) |
| [`Audit.Reduction.Global.stable`](../Audit/Reduction/Invariant.lean#L101) | [Firma](firmas/Reduction.md#auditreductionglobalstable) | [P Q](axiomas.txt#L931) |
| [`Audit.Reduction.Global.no_explosion`](../Audit/Reduction/Invariant.lean#L107) | [Firma](firmas/Reduction.md#auditreductionglobalno_explosion) | [P C Q](axiomas.txt#L932) |
| [`Audit.Reduction.Global.system`](../Audit/Reduction/Invariant.lean#L113) | [Firma](firmas/Reduction.md#auditreductionglobalsystem) | [P C Q](axiomas.txt#L933) |
| [`Audit.Reduction.Global.exchange`](../Audit/Reduction/Invariant.lean#L119) | [Firma](firmas/Reduction.md#auditreductionglobalexchange) | [P C Q](axiomas.txt#L934) |
| [`Audit.Reduction.Global.modal_cost`](../Audit/Reduction/Invariant.lean#L128) | [Firma](firmas/Reduction.md#auditreductionglobalmodal_cost) | [P C Q](axiomas.txt#L935) |
| [`Audit.Reduction.Global.transfer_B`](../Audit/Reduction/Invariant.lean#L137) | [Firma](firmas/Reduction.md#auditreductionglobaltransfer_b) | [P C Q](axiomas.txt#L936) |
| [`Audit.Reduction.Global.positive_result`](../Audit/Reduction/Invariant.lean#L144) | [Firma](firmas/Reduction.md#auditreductionglobalpositive_result) | [P C Q](axiomas.txt#L937) |
| [`Audit.Reduction.Global.negative_result`](../Audit/Reduction/Invariant.lean#L153) | [Firma](firmas/Reduction.md#auditreductionglobalnegative_result) | [P C Q](axiomas.txt#L938) |
| [`Audit.Reduction.Global.article_nontrivial`](../Audit/Reduction/Invariant.lean#L158) | [Firma](firmas/Reduction.md#auditreductionglobalarticle_nontrivial) | [P C Q](axiomas.txt#L939) |
| [`Audit.Reduction.Global.not_sound_for_machines`](../Audit/Reduction/Invariant.lean#L165) | [Firma](firmas/Reduction.md#auditreductionglobalnot_sound_for_machines) | [P C Q](axiomas.txt#L940) |
| [`Audit.Reduction.Global.hypothetical_reduction`](../Audit/Reduction/Invariant.lean#L170) | [Firma](firmas/Reduction.md#auditreductionglobalhypothetical_reduction) | [P C Q](axiomas.txt#L941) |

## [Audit/Reduction/Main.lean](../Audit/Reduction/Main.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.reports_with_sources`](../Audit/Reduction/Main.lean#L21) | [Firma](firmas/Reduction.md#auditreductionreports_with_sources) | [P C Q](axiomas.txt#L942) |
| [`Audit.Reduction.explicit_report`](../Audit/Reduction/Main.lean#L39) | [Firma](firmas/Reduction.md#auditreductionexplicit_report) | [P C Q](axiomas.txt#L943) |
| [`Audit.Reduction.equivalence_audit`](../Audit/Reduction/Main.lean#L57) | [Firma](firmas/Reduction.md#auditreductionequivalence_audit) | [P C Q](axiomas.txt#L944) |
| [`Audit.Reduction.main_reduction`](../Audit/Reduction/Main.lean#L74) | [Firma](firmas/Reduction.md#auditreductionmain_reduction) | [P C Q](axiomas.txt#L945) |
| [`Audit.Reduction.erasure_tasks`](../Audit/Reduction/Main.lean#L91) | [Firma](firmas/Reduction.md#auditreductionerasure_tasks) | [P C Q](axiomas.txt#L946) |
| [`Audit.Reduction.simulation_audit`](../Audit/Reduction/Main.lean#L104) | [Firma](firmas/Reduction.md#auditreductionsimulation_audit) | [P C Q](axiomas.txt#L947) |
| [`Audit.Reduction.absence_audit`](../Audit/Reduction/Main.lean#L116) | [Firma](firmas/Reduction.md#auditreductionabsence_audit) | [P C Q](axiomas.txt#L948) |
| [`Audit.Reduction.positive_controls`](../Audit/Reduction/Main.lean#L135) | [Firma](firmas/Reduction.md#auditreductionpositive_controls) | [P C Q](axiomas.txt#L949) |

## [Audit/Reduction/Maps.lean](../Audit/Reduction/Maps.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Maps.extension_mono`](../Audit/Reduction/Maps.lean#L22) | [Firma](firmas/Reduction.md#auditreductionmapsextension_mono) | [∅](axiomas.txt#L950) |
| [`Audit.Reduction.Maps.interpolate`](../Audit/Reduction/Maps.lean#L25) | [Firma](firmas/Reduction.md#auditreductionmapsinterpolate) | [P Q](axiomas.txt#L951) |
| [`Audit.Reduction.Maps.endpoints`](../Audit/Reduction/Maps.lean#L47) | [Firma](firmas/Reduction.md#auditreductionmapsendpoints) | [P C](axiomas.txt#L952) |
| [`Audit.Reduction.Maps.congruence`](../Audit/Reduction/Maps.lean#L50) | [Firma](firmas/Reduction.md#auditreductionmapscongruence) | [P C](axiomas.txt#L953) |
| [`Audit.Reduction.Maps.transport_iff`](../Audit/Reduction/Maps.lean#L57) | [Firma](firmas/Reduction.md#auditreductionmapstransport_iff) | [P C Q](axiomas.txt#L954) |
| [`Audit.Reduction.Maps.mere_function`](../Audit/Reduction/Maps.lean#L74) | [Firma](firmas/Reduction.md#auditreductionmapsmere_function) | [P C Q](axiomas.txt#L955) |
| [`Audit.Reduction.Maps.preserves_separation`](../Audit/Reduction/Maps.lean#L78) | [Firma](firmas/Reduction.md#auditreductionmapspreserves_separation) | [P C Q](axiomas.txt#L956) |
| [`Audit.Reduction.Maps.roundtrip`](../Audit/Reduction/Maps.lean#L84) | [Firma](firmas/Reduction.md#auditreductionmapsroundtrip) | [P C](axiomas.txt#L957) |
| [`Audit.Reduction.Maps.maps_iff_law`](../Audit/Reduction/Maps.lean#L98) | [Firma](firmas/Reduction.md#auditreductionmapsmaps_iff_law) | [P C Q](axiomas.txt#L958) |
| [`Audit.Reduction.Maps.direction`](../Audit/Reduction/Maps.lean#L107) | [Firma](firmas/Reduction.md#auditreductionmapsdirection) | [P C Q](axiomas.txt#L959) |
| [`Audit.Reduction.Maps.no_two_way`](../Audit/Reduction/Maps.lean#L119) | [Firma](firmas/Reduction.md#auditreductionmapsno_two_way) | [P C Q](axiomas.txt#L960) |
| [`Audit.Reduction.Maps.map_vs_program`](../Audit/Reduction/Maps.lean#L127) | [Firma](firmas/Reduction.md#auditreductionmapsmap_vs_program) | [P C Q](axiomas.txt#L961) |

## [Audit/Reduction/Method.lean](../Audit/Reduction/Method.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.common_facts`](../Audit/Reduction/Method.lean#L24) | [Firma](firmas/Reduction.md#auditreductioncommon_facts) | [P C Q](axiomas.txt#L962) |
| [`Audit.Reduction.at_zero`](../Audit/Reduction/Method.lean#L33) | [Firma](firmas/Reduction.md#auditreductionat_zero) | [∅](axiomas.txt#L963) |
| [`Audit.Reduction.uniform_inclusions`](../Audit/Reduction/Method.lean#L36) | [Firma](firmas/Reduction.md#auditreductionuniform_inclusions) | [P C Q](axiomas.txt#L964) |
| [`Audit.Reduction.no_uniform_polarity`](../Audit/Reduction/Method.lean#L40) | [Firma](firmas/Reduction.md#auditreductionno_uniform_polarity) | [P C Q](axiomas.txt#L965) |
| [`Audit.Reduction.common_facts_insufficient`](../Audit/Reduction/Method.lean#L44) | [Firma](firmas/Reduction.md#auditreductioncommon_facts_insufficient) | [P C Q](axiomas.txt#L966) |
| [`Audit.Reduction.common_facts_distinguishable`](../Audit/Reduction/Method.lean#L53) | [Firma](firmas/Reduction.md#auditreductioncommon_facts_distinguishable) | [P C Q](axiomas.txt#L967) |
| [`Audit.Reduction.unary_bridge_implies`](../Audit/Reduction/Method.lean#L65) | [Firma](firmas/Reduction.md#auditreductionunary_bridge_implies) | [P C](axiomas.txt#L968) |
| [`Audit.Reduction.unary_zero`](../Audit/Reduction/Method.lean#L68) | [Firma](firmas/Reduction.md#auditreductionunary_zero) | [P Q](axiomas.txt#L969) |
| [`Audit.Reduction.unary_zero_in_P`](../Audit/Reduction/Method.lean#L76) | [Firma](firmas/Reduction.md#auditreductionunary_zero_in_p) | [P C Q](axiomas.txt#L970) |
| [`Audit.Reduction.unary_change`](../Audit/Reduction/Method.lean#L81) | [Firma](firmas/Reduction.md#auditreductionunary_change) | [P C Q](axiomas.txt#L971) |
| [`Audit.Reduction.if_B_is_easy`](../Audit/Reduction/Method.lean#L88) | [Firma](firmas/Reduction.md#auditreductionif_b_is_easy) | [P C Q](axiomas.txt#L972) |
| [`Audit.Reduction.unary_same_program_fails`](../Audit/Reduction/Method.lean#L96) | [Firma](firmas/Reduction.md#auditreductionunary_same_program_fails) | [P C Q](axiomas.txt#L973) |

## [Audit/Reduction/Polarity.lean](../Audit/Reduction/Polarity.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.box_as_all`](../Audit/Reduction/Polarity.lean#L26) | [Firma](firmas/Reduction.md#auditreductionbox_as_all) | [∅](axiomas.txt#L974) |
| [`Audit.Reduction.dia_as_exists`](../Audit/Reduction/Polarity.lean#L30) | [Firma](firmas/Reduction.md#auditreductiondia_as_exists) | [∅](axiomas.txt#L975) |
| [`Audit.Reduction.box_support_iff`](../Audit/Reduction/Polarity.lean#L34) | [Firma](firmas/Reduction.md#auditreductionbox_support_iff) | [P Q](axiomas.txt#L976) |
| [`Audit.Reduction.homogeneous_iff_atoms`](../Audit/Reduction/Polarity.lean#L44) | [Firma](firmas/Reduction.md#auditreductionhomogeneous_iff_atoms) | [P Q](axiomas.txt#L977) |
| [`Audit.Reduction.box_value_iff`](../Audit/Reduction/Polarity.lean#L53) | [Firma](firmas/Reduction.md#auditreductionbox_value_iff) | [P](axiomas.txt#L978) |
| [`Audit.Reduction.concrete_laws`](../Audit/Reduction/Polarity.lean#L78) | [Firma](firmas/Reduction.md#auditreductionconcrete_laws) | [P C Q](axiomas.txt#L979) |
| [`Audit.Reduction.oneSided_box`](../Audit/Reduction/Polarity.lean#L93) | [Firma](firmas/Reduction.md#auditreductiononesided_box) | [P Q](axiomas.txt#L980) |
| [`Audit.Reduction.oneSided_premises`](../Audit/Reduction/Polarity.lean#L101) | [Firma](firmas/Reduction.md#auditreductiononesided_premises) | [∅](axiomas.txt#L981) |
| [`Audit.Reduction.oneSided_total`](../Audit/Reduction/Polarity.lean#L105) | [Firma](firmas/Reduction.md#auditreductiononesided_total) | [∅](axiomas.txt#L982) |
| [`Audit.Reduction.oneSided_not_full`](../Audit/Reduction/Polarity.lean#L109) | [Firma](firmas/Reduction.md#auditreductiononesided_not_full) | [P](axiomas.txt#L983) |
| [`Audit.Reduction.object_countermodels`](../Audit/Reduction/Polarity.lean#L119) | [Firma](firmas/Reduction.md#auditreductionobject_countermodels) | [P Q](axiomas.txt#L984) |
| [`Audit.Reduction.no_concrete_box_support`](../Audit/Reduction/Polarity.lean#L129) | [Firma](firmas/Reduction.md#auditreductionno_concrete_box_support) | [P C Q](axiomas.txt#L985) |
| [`Audit.Reduction.no_concrete_box_value`](../Audit/Reduction/Polarity.lean#L135) | [Firma](firmas/Reduction.md#auditreductionno_concrete_box_value) | [P C Q](axiomas.txt#L986) |

## [Audit/Reduction/PositiveQuery.lean](../Audit/Reduction/PositiveQuery.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.unaryTest_spec`](../Audit/Reduction/PositiveQuery.lean#L15) | [Firma](firmas/Reduction.md#auditreductionunarytest_spec) | [P C Q](axiomas.txt#L987) |
| [`Audit.Reduction.can_unaryTest`](../Audit/Reduction/PositiveQuery.lean#L18) | [Firma](firmas/Reduction.md#auditreductioncan_unarytest) | [P C Q](axiomas.txt#L988) |
| [`Audit.Reduction.can_nested`](../Audit/Reduction/PositiveQuery.lean#L25) | [Firma](firmas/Reduction.md#auditreductioncan_nested) | [P C Q](axiomas.txt#L989) |
| [`Audit.Reduction.nested_spec`](../Audit/Reduction/PositiveQuery.lean#L30) | [Firma](firmas/Reduction.md#auditreductionnested_spec) | [P C Q](axiomas.txt#L990) |
| [`Audit.Reduction.positive_query`](../Audit/Reduction/PositiveQuery.lean#L49) | [Firma](firmas/Reduction.md#auditreductionpositive_query) | [P C Q](axiomas.txt#L991) |
| [`Audit.Reduction.easier_bridge`](../Audit/Reduction/PositiveQuery.lean#L55) | [Firma](firmas/Reduction.md#auditreductioneasier_bridge) | [P C Q](axiomas.txt#L992) |
| [`Audit.Reduction.collapse_cost`](../Audit/Reduction/PositiveQuery.lean#L58) | [Firma](firmas/Reduction.md#auditreductioncollapse_cost) | [P C Q](axiomas.txt#L993) |

## [Audit/Reduction/Provenance.lean](../Audit/Reduction/Provenance.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Inbox.constant_models`](../Audit/Reduction/Provenance.lean#L14) | [Firma](firmas/Reduction.md#auditreductioninboxconstant_models) | [P Q](axiomas.txt#L994) |
| [`Audit.Reduction.Inbox.omit_models`](../Audit/Reduction/Provenance.lean#L24) | [Firma](firmas/Reduction.md#auditreductioninboxomit_models) | [P Q](axiomas.txt#L995) |
| [`Audit.Reduction.Inbox.needs_positive`](../Audit/Reduction/Provenance.lean#L32) | [Firma](firmas/Reduction.md#auditreductioninboxneeds_positive) | [P C Q](axiomas.txt#L996) |
| [`Audit.Reduction.Inbox.needs_negative`](../Audit/Reduction/Provenance.lean#L51) | [Firma](firmas/Reduction.md#auditreductioninboxneeds_negative) | [P C Q](axiomas.txt#L997) |
| [`Audit.Reduction.Inbox.deliver_positive`](../Audit/Reduction/Provenance.lean#L66) | [Firma](firmas/Reduction.md#auditreductioninboxdeliver_positive) | [P C Q](axiomas.txt#L998) |
| [`Audit.Reduction.Inbox.deliver_negative`](../Audit/Reduction/Provenance.lean#L71) | [Firma](firmas/Reduction.md#auditreductioninboxdeliver_negative) | [P C Q](axiomas.txt#L999) |
| [`Audit.Reduction.Inbox.exact_positive`](../Audit/Reduction/Provenance.lean#L76) | [Firma](firmas/Reduction.md#auditreductioninboxexact_positive) | [P C Q](axiomas.txt#L1000) |
| [`Audit.Reduction.Inbox.exact_negative`](../Audit/Reduction/Provenance.lean#L80) | [Firma](firmas/Reduction.md#auditreductioninboxexact_negative) | [P C Q](axiomas.txt#L1001) |
| [`Audit.Reduction.Inbox.and_iff`](../Audit/Reduction/Provenance.lean#L84) | [Firma](firmas/Reduction.md#auditreductioninboxand_iff) | [P C Q](axiomas.txt#L1002) |
| [`Audit.Reduction.Inbox.exact_goal`](../Audit/Reduction/Provenance.lean#L90) | [Firma](firmas/Reduction.md#auditreductioninboxexact_goal) | [P C Q](axiomas.txt#L1003) |
| [`Audit.Reduction.Inbox.exact_joint`](../Audit/Reduction/Provenance.lean#L94) | [Firma](firmas/Reduction.md#auditreductioninboxexact_joint) | [P C Q](axiomas.txt#L1004) |
| [`Audit.Reduction.Inbox.premise_cost`](../Audit/Reduction/Provenance.lean#L120) | [Firma](firmas/Reduction.md#auditreductioninboxpremise_cost) | [P C Q](axiomas.txt#L1005) |
| [`Audit.Reduction.Inbox.provenance`](../Audit/Reduction/Provenance.lean#L132) | [Firma](firmas/Reduction.md#auditreductioninboxprovenance) | [P C Q](axiomas.txt#L1006) |
| [`Audit.Reduction.Inbox.optimal`](../Audit/Reduction/Provenance.lean#L144) | [Firma](firmas/Reduction.md#auditreductioninboxoptimal) | [P C Q](axiomas.txt#L1007) |

## [Audit/Reduction/Quantifiers.lean](../Audit/Reduction/Quantifiers.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.specialize_zero`](../Audit/Reduction/Quantifiers.lean#L23) | [Firma](firmas/Reduction.md#auditreductionspecialize_zero) | [∅](axiomas.txt#L1008) |
| [`Audit.Reduction.all_iff_forward`](../Audit/Reduction/Quantifiers.lean#L25) | [Firma](firmas/Reduction.md#auditreductionall_iff_forward) | [∅](axiomas.txt#L1009) |
| [`Audit.Reduction.reflect_one_iff`](../Audit/Reduction/Quantifiers.lean#L29) | [Firma](firmas/Reduction.md#auditreductionreflect_one_iff) | [∅](axiomas.txt#L1010) |
| [`Audit.Reduction.invariant_iff`](../Audit/Reduction/Quantifiers.lean#L32) | [Firma](firmas/Reduction.md#auditreductioninvariant_iff) | [∅](axiomas.txt#L1011) |
| [`Audit.Reduction.contra_at`](../Audit/Reduction/Quantifiers.lean#L39) | [Firma](firmas/Reduction.md#auditreductioncontra_at) | [∅](axiomas.txt#L1012) |
| [`Audit.Reduction.contra_converse`](../Audit/Reduction/Quantifiers.lean#L42) | [Firma](firmas/Reduction.md#auditreductioncontra_converse) | [∅](axiomas.txt#L1013) |
| [`Audit.Reduction.opposite_polarity`](../Audit/Reduction/Quantifiers.lean#L46) | [Firma](firmas/Reduction.md#auditreductionopposite_polarity) | [P C Q](axiomas.txt#L1014) |
| [`Audit.Reduction.opposite_polarity_neg`](../Audit/Reduction/Quantifiers.lean#L53) | [Firma](firmas/Reduction.md#auditreductionopposite_polarity_neg) | [P C Q](axiomas.txt#L1015) |
| [`Audit.Reduction.invariant_both`](../Audit/Reduction/Quantifiers.lean#L60) | [Firma](firmas/Reduction.md#auditreductioninvariant_both) | [P C Q](axiomas.txt#L1016) |
| [`Audit.Reduction.quantifier_countermodel`](../Audit/Reduction/Quantifiers.lean#L66) | [Firma](firmas/Reduction.md#auditreductionquantifier_countermodel) | [∅](axiomas.txt#L1017) |
| [`Audit.Reduction.invalid_syllogism`](../Audit/Reduction/Quantifiers.lean#L73) | [Firma](firmas/Reduction.md#auditreductioninvalid_syllogism) | [∅](axiomas.txt#L1018) |
| [`Audit.Reduction.machine_countermodel`](../Audit/Reduction/Quantifiers.lean#L83) | [Firma](firmas/Reduction.md#auditreductionmachine_countermodel) | [P C](axiomas.txt#L1019) |
| [`Audit.Reduction.B_reduction`](../Audit/Reduction/Quantifiers.lean#L99) | [Firma](firmas/Reduction.md#auditreductionb_reduction) | [P C Q](axiomas.txt#L1020) |
| [`Audit.Reduction.A_reduction`](../Audit/Reduction/Quantifiers.lean#L104) | [Firma](firmas/Reduction.md#auditreductiona_reduction) | [P C Q](axiomas.txt#L1021) |
| [`Audit.Reduction.universal_results_fail`](../Audit/Reduction/Quantifiers.lean#L108) | [Firma](firmas/Reduction.md#auditreductionuniversal_results_fail) | [P C Q](axiomas.txt#L1022) |
| [`Audit.Reduction.equality_law_iff`](../Audit/Reduction/Quantifiers.lean#L114) | [Firma](firmas/Reduction.md#auditreductionequality_law_iff) | [P C Q](axiomas.txt#L1023) |
| [`Audit.Reduction.separation_law_iff`](../Audit/Reduction/Quantifiers.lean#L118) | [Firma](firmas/Reduction.md#auditreductionseparation_law_iff) | [P C Q](axiomas.txt#L1024) |
| [`Audit.Reduction.absolute_impossible`](../Audit/Reduction/Quantifiers.lean#L123) | [Firma](firmas/Reduction.md#auditreductionabsolute_impossible) | [P C Q](axiomas.txt#L1025) |
| [`Audit.Reduction.incompatible_laws`](../Audit/Reduction/Quantifiers.lean#L126) | [Firma](firmas/Reduction.md#auditreductionincompatible_laws) | [P C Q](axiomas.txt#L1026) |
| [`Audit.Reduction.written_step_iff`](../Audit/Reduction/Quantifiers.lean#L131) | [Firma](firmas/Reduction.md#auditreductionwritten_step_iff) | [P C Q](axiomas.txt#L1027) |
| [`Audit.Reduction.np_laws`](../Audit/Reduction/Quantifiers.lean#L136) | [Firma](firmas/Reduction.md#auditreductionnp_laws) | [P C Q](axiomas.txt#L1028) |
| [`Audit.Reduction.space_laws`](../Audit/Reduction/Quantifiers.lean#L142) | [Firma](firmas/Reduction.md#auditreductionspace_laws) | [P C Q](axiomas.txt#L1029) |

## [Audit/Reduction/Reception.lean](../Audit/Reduction/Reception.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Inbox.common_sign`](../Audit/Reduction/Reception.lean#L14) | [Firma](firmas/Reduction.md#auditreductioninboxcommon_sign) | [∅](axiomas.txt#L1030) |
| [`Audit.Reduction.Inbox.stable`](../Audit/Reduction/Reception.lean#L52) | [Firma](firmas/Reduction.md#auditreductioninboxstable) | [P Q](axiomas.txt#L1031) |
| [`Audit.Reduction.Inbox.example_models`](../Audit/Reduction/Reception.lean#L64) | [Firma](firmas/Reduction.md#auditreductioninboxexample_models) | [P C Q](axiomas.txt#L1032) |
| [`Audit.Reduction.Inbox.example_premises`](../Audit/Reduction/Reception.lean#L78) | [Firma](firmas/Reduction.md#auditreductioninboxexample_premises) | [P C](axiomas.txt#L1033) |
| [`Audit.Reduction.Inbox.system`](../Audit/Reduction/Reception.lean#L82) | [Firma](firmas/Reduction.md#auditreductioninboxsystem) | [P C Q](axiomas.txt#L1034) |
| [`Audit.Reduction.Inbox.modality`](../Audit/Reduction/Reception.lean#L88) | [Firma](firmas/Reduction.md#auditreductioninboxmodality) | [P C Q](axiomas.txt#L1035) |
| [`Audit.Reduction.Inbox.without_barrier`](../Audit/Reduction/Reception.lean#L93) | [Firma](firmas/Reduction.md#auditreductioninboxwithout_barrier) | [∅](axiomas.txt#L1036) |
| [`Audit.Reduction.Inbox.receive`](../Audit/Reduction/Reception.lean#L96) | [Firma](firmas/Reduction.md#auditreductioninboxreceive) | [P Q](axiomas.txt#L1037) |
| [`Audit.Reduction.Inbox.no_uniform_forward`](../Audit/Reduction/Reception.lean#L100) | [Firma](firmas/Reduction.md#auditreductioninboxno_uniform_forward) | [P C Q](axiomas.txt#L1038) |
| [`Audit.Reduction.Inbox.audit`](../Audit/Reduction/Reception.lean#L103) | [Firma](firmas/Reduction.md#auditreductioninboxaudit) | [P C Q](axiomas.txt#L1039) |

## [Audit/Reduction/Repair.lean](../Audit/Reduction/Repair.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.signed_contra`](../Audit/Reduction/Repair.lean#L20) | [Firma](firmas/Reduction.md#auditreductionsigned_contra) | [∅](axiomas.txt#L1040) |
| [`Audit.Reduction.signed_dual`](../Audit/Reduction/Repair.lean#L25) | [Firma](firmas/Reduction.md#auditreductionsigned_dual) | [∅](axiomas.txt#L1041) |
| [`Audit.Reduction.repair_from_B`](../Audit/Reduction/Repair.lean#L30) | [Firma](firmas/Reduction.md#auditreductionrepair_from_b) | [∅](axiomas.txt#L1042) |
| [`Audit.Reduction.repair_from_A`](../Audit/Reduction/Repair.lean#L38) | [Firma](firmas/Reduction.md#auditreductionrepair_from_a) | [∅](axiomas.txt#L1043) |
| [`Audit.Reduction.forced_gap`](../Audit/Reduction/Repair.lean#L49) | [Firma](firmas/Reduction.md#auditreductionforced_gap) | [P](axiomas.txt#L1044) |
| [`Audit.Reduction.gap_possible`](../Audit/Reduction/Repair.lean#L61) | [Firma](firmas/Reduction.md#auditreductiongap_possible) | [P Q](axiomas.txt#L1045) |
| [`Audit.Reduction.designated_laws`](../Audit/Reduction/Repair.lean#L74) | [Firma](firmas/Reduction.md#auditreductiondesignated_laws) | [P Q](axiomas.txt#L1046) |
| [`Audit.Reduction.material_no_transfer`](../Audit/Reduction/Repair.lean#L87) | [Firma](firmas/Reduction.md#auditreductionmaterial_no_transfer) | [P Q](axiomas.txt#L1047) |

## [Audit/Reduction/Sources.lean](../Audit/Reduction/Sources.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Sources.existential_iff`](../Audit/Reduction/Sources.lean#L18) | [Firma](firmas/Reduction.md#auditreductionsourcesexistential_iff) | [P Q](axiomas.txt#L1048) |
| [`Audit.Reduction.Sources.additional_sign`](../Audit/Reduction/Sources.lean#L33) | [Firma](firmas/Reduction.md#auditreductionsourcesadditional_sign) | [∅](axiomas.txt#L1049) |
| [`Audit.Reduction.Sources.one_source_both`](../Audit/Reduction/Sources.lean#L40) | [Firma](firmas/Reduction.md#auditreductionsourcesone_source_both) | [P](axiomas.txt#L1050) |
| [`Audit.Reduction.Sources.in_inbox`](../Audit/Reduction/Sources.lean#L48) | [Firma](firmas/Reduction.md#auditreductionsourcesin_inbox) | [P](axiomas.txt#L1051) |
| [`Audit.Reduction.Sources.extra_inbox`](../Audit/Reduction/Sources.lean#L55) | [Firma](firmas/Reduction.md#auditreductionsourcesextra_inbox) | [P C Q](axiomas.txt#L1052) |
| [`Audit.Reduction.Sources.high_model`](../Audit/Reduction/Sources.lean#L65) | [Firma](firmas/Reduction.md#auditreductionsourceshigh_model) | [P C Q](axiomas.txt#L1053) |
| [`Audit.Reduction.Sources.disjunction_only`](../Audit/Reduction/Sources.lean#L77) | [Firma](firmas/Reduction.md#auditreductionsourcesdisjunction_only) | [P C Q](axiomas.txt#L1054) |
| [`Audit.Reduction.Sources.actual_reports`](../Audit/Reduction/Sources.lean#L86) | [Firma](firmas/Reduction.md#auditreductionsourcesactual_reports) | [P C Q](axiomas.txt#L1055) |
| [`Audit.Reduction.Sources.reception_alone`](../Audit/Reduction/Sources.lean#L104) | [Firma](firmas/Reduction.md#auditreductionsourcesreception_alone) | [P C Q](axiomas.txt#L1056) |

## [Audit/Reduction/Steps.lean](../Audit/Reduction/Steps.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Inbox.delivery_iff`](../Audit/Reduction/Steps.lean#L19) | [Firma](firmas/Reduction.md#auditreductioninboxdelivery_iff) | [P Q](axiomas.txt#L1057) |
| [`Audit.Reduction.Inbox.Tree.sound`](../Audit/Reduction/Steps.lean#L56) | [Firma](firmas/Reduction.md#auditreductioninboxtreesound) | [P C Q](axiomas.txt#L1058) |
| [`Audit.Reduction.Inbox.Tree.reports`](../Audit/Reduction/Steps.lean#L70) | [Firma](firmas/Reduction.md#auditreductioninboxtreereports) | [P C Q](axiomas.txt#L1059) |
| [`Audit.Reduction.Inbox.Tree.tableau`](../Audit/Reduction/Steps.lean#L75) | [Firma](firmas/Reduction.md#auditreductioninboxtreetableau) | [P C Q](axiomas.txt#L1060) |
| [`Audit.Reduction.Inbox.Tree.from_mem`](../Audit/Reduction/Steps.lean#L80) | [Firma](firmas/Reduction.md#auditreductioninboxtreefrom_mem) | [P C Q](axiomas.txt#L1061) |

## [Audit/Reduction/Unary.lean](../Audit/Reduction/Unary.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.unary_spec`](../Audit/Reduction/Unary.lean#L11) | [Firma](firmas/Reduction.md#auditreductionunary_spec) | [P Q](axiomas.txt#L1062) |
| [`Audit.Reduction.unary_ones`](../Audit/Reduction/Unary.lean#L19) | [Firma](firmas/Reduction.md#auditreductionunary_ones) | [P Q](axiomas.txt#L1063) |
| [`Audit.Reduction.unary_empty`](../Audit/Reduction/Unary.lean#L23) | [Firma](firmas/Reduction.md#auditreductionunary_empty) | [P Q](axiomas.txt#L1064) |
| [`Audit.Reduction.unary_take`](../Audit/Reduction/Unary.lean#L31) | [Firma](firmas/Reduction.md#auditreductionunary_take) | [P C](axiomas.txt#L1065) |
| [`Audit.Reduction.unary_collect`](../Audit/Reduction/Unary.lean#L36) | [Firma](firmas/Reduction.md#auditreductionunary_collect) | [P C Q](axiomas.txt#L1066) |
| [`Audit.Reduction.unary_restore`](../Audit/Reduction/Unary.lean#L47) | [Firma](firmas/Reduction.md#auditreductionunary_restore) | [P C](axiomas.txt#L1067) |
| [`Audit.Reduction.unary_query`](../Audit/Reduction/Unary.lean#L56) | [Firma](firmas/Reduction.md#auditreductionunary_query) | [P C Q](axiomas.txt#L1068) |
| [`Audit.Reduction.unary_output`](../Audit/Reduction/Unary.lean#L64) | [Firma](firmas/Reduction.md#auditreductionunary_output) | [P C Q](axiomas.txt#L1069) |
| [`Audit.Reduction.unary_only_query`](../Audit/Reduction/Unary.lean#L72) | [Firma](firmas/Reduction.md#auditreductionunary_only_query) | [P C Q](axiomas.txt#L1070) |
| [`Audit.Reduction.reject_nonunary`](../Audit/Reduction/Unary.lean#L112) | [Firma](firmas/Reduction.md#auditreductionreject_nonunary) | [P C Q](axiomas.txt#L1071) |
| [`Audit.Reduction.unary_clock`](../Audit/Reduction/Unary.lean#L131) | [Firma](firmas/Reduction.md#auditreductionunary_clock) | [P C Q](axiomas.txt#L1072) |
| [`Audit.Reduction.unary_machine`](../Audit/Reduction/Unary.lean#L145) | [Firma](firmas/Reduction.md#auditreductionunary_machine) | [P C Q](axiomas.txt#L1073) |
| [`Audit.Reduction.unary_in_NP`](../Audit/Reduction/Unary.lean#L159) | [Firma](firmas/Reduction.md#auditreductionunary_in_np) | [P C Q](axiomas.txt#L1074) |
| [`Audit.Reduction.unary_stage`](../Audit/Reduction/Unary.lean#L162) | [Firma](firmas/Reduction.md#auditreductionunary_stage) | [P C Q](axiomas.txt#L1075) |
| [`Audit.Reduction.unary_not_in_P`](../Audit/Reduction/Unary.lean#L171) | [Firma](firmas/Reduction.md#auditreductionunary_not_in_p) | [P C Q](axiomas.txt#L1076) |
| [`Audit.Reduction.unary_separation`](../Audit/Reduction/Unary.lean#L180) | [Firma](firmas/Reduction.md#auditreductionunary_separation) | [P C Q](axiomas.txt#L1077) |

## [Audit/Reduction/Unknown.lean](../Audit/Reduction/Unknown.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Unknown.from_B`](../Audit/Reduction/Unknown.lean#L16) | [Firma](firmas/Reduction.md#auditreductionunknownfrom_b) | [P Q](axiomas.txt#L1078) |
| [`Audit.Reduction.Unknown.right_iff`](../Audit/Reduction/Unknown.lean#L22) | [Firma](firmas/Reduction.md#auditreductionunknownright_iff) | [P C Q](axiomas.txt#L1079) |
| [`Audit.Reduction.Unknown.modal_iff`](../Audit/Reduction/Unknown.lean#L37) | [Firma](firmas/Reduction.md#auditreductionunknownmodal_iff) | [P C Q](axiomas.txt#L1080) |
| [`Audit.Reduction.Unknown.unknown_negative_iff`](../Audit/Reduction/Unknown.lean#L59) | [Firma](firmas/Reduction.md#auditreductionunknownunknown_negative_iff) | [P C Q](axiomas.txt#L1081) |
| [`Audit.Reduction.Unknown.unknown_bare`](../Audit/Reduction/Unknown.lean#L68) | [Firma](firmas/Reduction.md#auditreductionunknownunknown_bare) | [P C Q](axiomas.txt#L1082) |
| [`Audit.Reduction.Unknown.no_pair`](../Audit/Reduction/Unknown.lean#L78) | [Firma](firmas/Reduction.md#auditreductionunknownno_pair) | [P C Q](axiomas.txt#L1083) |

## [Audit/Reduction/Variant.lean](../Audit/Reduction/Variant.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.Variant.accepts_spec`](../Audit/Reduction/Variant.lean#L18) | [Firma](firmas/Reduction.md#auditreductionvariantaccepts_spec) | [P C Q](axiomas.txt#L1084) |
| [`Audit.Reduction.Variant.preserves`](../Audit/Reduction/Variant.lean#L33) | [Firma](firmas/Reduction.md#auditreductionvariantpreserves) | [P C](axiomas.txt#L1085) |
| [`Audit.Reduction.Variant.defeat_other`](../Audit/Reduction/Variant.lean#L36) | [Firma](firmas/Reduction.md#auditreductionvariantdefeat_other) | [P C Q](axiomas.txt#L1086) |
| [`Audit.Reduction.Variant.grows`](../Audit/Reduction/Variant.lean#L59) | [Firma](firmas/Reduction.md#auditreductionvariantgrows) | [P C Q](axiomas.txt#L1087) |
| [`Audit.Reduction.Variant.bound`](../Audit/Reduction/Variant.lean#L66) | [Firma](firmas/Reduction.md#auditreductionvariantbound) | [P C Q](axiomas.txt#L1088) |
| [`Audit.Reduction.Variant.mono`](../Audit/Reduction/Variant.lean#L71) | [Firma](firmas/Reduction.md#auditreductionvariantmono) | [P C Q](axiomas.txt#L1089) |
| [`Audit.Reduction.Variant.agrees`](../Audit/Reduction/Variant.lean#L83) | [Firma](firmas/Reduction.md#auditreductionvariantagrees) | [P C Q](axiomas.txt#L1090) |
| [`Audit.Reduction.Variant.relative_failure`](../Audit/Reduction/Variant.lean#L89) | [Firma](firmas/Reduction.md#auditreductionvariantrelative_failure) | [P C Q](axiomas.txt#L1091) |
| [`Audit.Reduction.Variant.base_failure`](../Audit/Reduction/Variant.lean#L105) | [Firma](firmas/Reduction.md#auditreductionvariantbase_failure) | [P C Q](axiomas.txt#L1092) |
| [`Audit.Reduction.Variant.relative_separation`](../Audit/Reduction/Variant.lean#L115) | [Firma](firmas/Reduction.md#auditreductionvariantrelative_separation) | [P C Q](axiomas.txt#L1093) |
| [`Audit.Reduction.Variant.dense_failure`](../Audit/Reduction/Variant.lean#L121) | [Firma](firmas/Reduction.md#auditreductionvariantdense_failure) | [P C Q](axiomas.txt#L1094) |
| [`Audit.Reduction.Variant.no_general_transfer`](../Audit/Reduction/Variant.lean#L128) | [Firma](firmas/Reduction.md#auditreductionvariantno_general_transfer) | [P C Q](axiomas.txt#L1095) |
| [`Audit.Reduction.Variant.alternative`](../Audit/Reduction/Variant.lean#L135) | [Firma](firmas/Reduction.md#auditreductionvariantalternative) | [P C Q](axiomas.txt#L1096) |

## [Audit/Reduction/Witness.lean](../Audit/Reduction/Witness.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.negative_down`](../Audit/Reduction/Witness.lean#L11) | [Firma](firmas/Reduction.md#auditreductionnegative_down) | [P C Q](axiomas.txt#L1097) |
| [`Audit.Reduction.unary_outside_P`](../Audit/Reduction/Witness.lean#L17) | [Firma](firmas/Reduction.md#auditreductionunary_outside_p) | [P C Q](axiomas.txt#L1098) |
| [`Audit.Reduction.unary_bridge_iff`](../Audit/Reduction/Witness.lean#L20) | [Firma](firmas/Reduction.md#auditreductionunary_bridge_iff) | [P C Q](axiomas.txt#L1099) |
| [`Audit.Reduction.unary_remaining`](../Audit/Reduction/Witness.lean#L23) | [Firma](firmas/Reduction.md#auditreductionunary_remaining) | [P C Q](axiomas.txt#L1100) |
| [`Audit.Reduction.unary_fixed_language`](../Audit/Reduction/Witness.lean#L28) | [Firma](firmas/Reduction.md#auditreductionunary_fixed_language) | [P C Q](axiomas.txt#L1101) |
| [`Audit.Reduction.unary_uniform_iff`](../Audit/Reduction/Witness.lean#L33) | [Firma](firmas/Reduction.md#auditreductionunary_uniform_iff) | [P C Q](axiomas.txt#L1102) |
| [`Audit.Reduction.unary_finite_iff`](../Audit/Reduction/Witness.lean#L37) | [Firma](firmas/Reduction.md#auditreductionunary_finite_iff) | [P C Q](axiomas.txt#L1103) |
| [`Audit.Reduction.unary_modal_iff`](../Audit/Reduction/Witness.lean#L40) | [Firma](firmas/Reduction.md#auditreductionunary_modal_iff) | [P C Q](axiomas.txt#L1104) |
| [`Audit.Reduction.unary_modal_reduction`](../Audit/Reduction/Witness.lean#L44) | [Firma](firmas/Reduction.md#auditreductionunary_modal_reduction) | [P C Q](axiomas.txt#L1105) |
| [`Audit.Reduction.original_not_robust`](../Audit/Reduction/Witness.lean#L51) | [Firma](firmas/Reduction.md#auditreductionoriginal_not_robust) | [P C Q](axiomas.txt#L1106) |
| [`Audit.Reduction.fixed_vs_replaced`](../Audit/Reduction/Witness.lean#L56) | [Firma](firmas/Reduction.md#auditreductionfixed_vs_replaced) | [P C Q](axiomas.txt#L1107) |

## [Audit/Reduction.lean](../Audit/Reduction.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Machine.execute_endQuery`](../Audit/Reduction.lean#L31) | [Firma](firmas/General.md#auditmachineexecute_endquery) | [P C](axiomas.txt#L1108) |
| [`Audit.Machine.step_endQuery`](../Audit/Reduction.lean#L36) | [Firma](firmas/General.md#auditmachinestep_endquery) | [P C](axiomas.txt#L1109) |
| [`Audit.Machine.run_endQuery`](../Audit/Reduction.lean#L45) | [Firma](firmas/General.md#auditmachinerun_endquery) | [P C Q](axiomas.txt#L1110) |
| [`Audit.Machine.det_endQuery`](../Audit/Reduction.lean#L52) | [Firma](firmas/General.md#auditmachinedet_endquery) | [P C Q](axiomas.txt#L1111) |
| [`Audit.Machine.transducer_query`](../Audit/Reduction.lean#L56) | [Firma](firmas/General.md#auditmachinetransducer_query) | [P C Q](axiomas.txt#L1112) |
| [`Audit.Machine.reduction_in_P`](../Audit/Reduction.lean#L63) | [Firma](firmas/General.md#auditmachinereduction_in_p) | [P C Q](axiomas.txt#L1113) |
| [`Audit.Machine.hard_lower`](../Audit/Reduction.lean#L72) | [Firma](firmas/General.md#auditmachinehard_lower) | [P C Q](axiomas.txt#L1114) |
| [`Audit.Machine.complete_lower`](../Audit/Reduction.lean#L77) | [Firma](firmas/General.md#auditmachinecomplete_lower) | [P C Q](axiomas.txt#L1115) |

## [Audit/Results.lean](../Audit/Results.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Results.tqbf_hard`](../Audit/Results.lean#L13) | [Firma](firmas/General.md#auditresultstqbf_hard) | [P C Q](axiomas.txt#L1116) |
| [`Audit.Results.tqbf_complete`](../Audit/Results.lean#L17) | [Firma](firmas/General.md#auditresultstqbf_complete) | [P C Q](axiomas.txt#L1117) |
| [`Audit.Results.A_complete`](../Audit/Results.lean#L19) | [Firma](firmas/General.md#auditresultsa_complete) | [P C Q](axiomas.txt#L1118) |
| [`Audit.Results.hardness_direction`](../Audit/Results.lean#L23) | [Firma](firmas/General.md#auditresultshardness_direction) | [P C Q](axiomas.txt#L1119) |
| [`Audit.Results.A_collapse`](../Audit/Results.lean#L26) | [Firma](firmas/General.md#auditresultsa_collapse) | [P C Q](axiomas.txt#L1120) |
| [`Audit.Results.A_chain`](../Audit/Results.lean#L29) | [Firma](firmas/General.md#auditresultsa_chain) | [P C Q](axiomas.txt#L1121) |
| [`Audit.Results.relativized_barrier`](../Audit/Results.lean#L32) | [Firma](firmas/General.md#auditresultsrelativized_barrier) | [P C Q](axiomas.txt#L1122) |
| [`Audit.Results.B_space_separates`](../Audit/Results.lean#L35) | [Firma](firmas/General.md#auditresultsb_space_separates) | [P C Q](axiomas.txt#L1123) |
| [`Audit.Results.all_premises`](../Audit/Results.lean#L39) | [Firma](firmas/General.md#auditresultsall_premises) | [P C Q](axiomas.txt#L1124) |
| [`Audit.Results.canonical_barrier`](../Audit/Results.lean#L41) | [Firma](firmas/General.md#auditresultscanonical_barrier) | [P C Q](axiomas.txt#L1125) |
| [`Audit.Results.positive_A`](../Audit/Results.lean#L43) | [Firma](firmas/General.md#auditresultspositive_a) | [P C Q](axiomas.txt#L1126) |
| [`Audit.Results.negative_B`](../Audit/Results.lean#L48) | [Firma](firmas/General.md#auditresultsnegative_b) | [P C Q](axiomas.txt#L1127) |
| [`Audit.Results.no_uniform_transfer`](../Audit/Results.lean#L55) | [Firma](firmas/General.md#auditresultsno_uniform_transfer) | [P C Q](axiomas.txt#L1128) |
| [`Audit.Results.fixed_bridge_iff`](../Audit/Results.lean#L60) | [Firma](firmas/General.md#auditresultsfixed_bridge_iff) | [P C Q](axiomas.txt#L1129) |
| [`Audit.Results.np_bridge_iff`](../Audit/Results.lean#L64) | [Firma](firmas/General.md#auditresultsnp_bridge_iff) | [P C Q](axiomas.txt#L1130) |
| [`Audit.Results.space_bridge_iff`](../Audit/Results.lean#L66) | [Firma](firmas/General.md#auditresultsspace_bridge_iff) | [P C Q](axiomas.txt#L1131) |
| [`Audit.Results.simulation_iff`](../Audit/Results.lean#L74) | [Firma](firmas/General.md#auditresultssimulation_iff) | [P C Q](axiomas.txt#L1132) |
| [`Audit.Results.ordinary_iff_tqbf`](../Audit/Results.lean#L82) | [Firma](firmas/General.md#auditresultsordinary_iff_tqbf) | [P C Q](axiomas.txt#L1133) |
| [`Audit.Results.simulation_A_iff`](../Audit/Results.lean#L92) | [Firma](firmas/General.md#auditresultssimulation_a_iff) | [P C Q](axiomas.txt#L1134) |
| [`Audit.Results.concrete_goals_iff`](../Audit/Results.lean#L95) | [Firma](firmas/General.md#auditresultsconcrete_goals_iff) | [P C Q](axiomas.txt#L1135) |

## [Audit/SAT.lean](../Audit/SAT.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.QBF.drain`](../Audit/SAT.lean#L23) | [Firma](firmas/General.md#auditqbfdrain) | [P C](axiomas.txt#L1136) |
| [`Audit.QBF.scan`](../Audit/SAT.lean#L32) | [Firma](firmas/General.md#auditqbfscan) | [P C Q](axiomas.txt#L1137) |
| [`Audit.QBF.transducer_run`](../Audit/SAT.lean#L48) | [Firma](firmas/General.md#auditqbftransducer_run) | [P C Q](axiomas.txt#L1138) |
| [`Audit.QBF.transducer_correct`](../Audit/SAT.lean#L58) | [Firma](firmas/General.md#auditqbftransducer_correct) | [P C Q](axiomas.txt#L1139) |
| [`Audit.QBF.transducer_pure`](../Audit/SAT.lean#L63) | [Firma](firmas/General.md#auditqbftransducer_pure) | [P C](axiomas.txt#L1140) |
| [`Audit.QBF.sat_reduces_tqbf`](../Audit/SAT.lean#L68) | [Firma](firmas/General.md#auditqbfsat_reduces_tqbf) | [P C Q](axiomas.txt#L1141) |
| [`Audit.QBF.program_output`](../Audit/SAT.lean#L73) | [Firma](firmas/General.md#auditqbfprogram_output) | [P C Q](axiomas.txt#L1142) |
| [`Audit.QBF.sat_with_tqbf`](../Audit/SAT.lean#L77) | [Firma](firmas/General.md#auditqbfsat_with_tqbf) | [P C Q](axiomas.txt#L1143) |
| [`Audit.QBF.sat_in_P_A`](../Audit/SAT.lean#L82) | [Firma](firmas/General.md#auditqbfsat_in_p_a) | [P C Q](axiomas.txt#L1144) |
| [`Audit.QBF.tqbf_in_P_A`](../Audit/SAT.lean#L84) | [Firma](firmas/General.md#auditqbftqbf_in_p_a) | [P C Q](axiomas.txt#L1145) |
| [`Audit.QBF.exists_yes`](../Audit/SAT.lean#L89) | [Firma](firmas/General.md#auditqbfexists_yes) | [P C](axiomas.txt#L1146) |
| [`Audit.QBF.forall_no`](../Audit/SAT.lean#L92) | [Firma](firmas/General.md#auditqbfforall_no) | [P C](axiomas.txt#L1147) |
| [`Audit.QBF.A_nonempty`](../Audit/SAT.lean#L97) | [Firma](firmas/General.md#auditqbfa_nonempty) | [P C Q](axiomas.txt#L1148) |
| [`Audit.QBF.behavior_changes`](../Audit/SAT.lean#L103) | [Firma](firmas/General.md#auditqbfbehavior_changes) | [P C Q](axiomas.txt#L1149) |
| [`Audit.QBF.acceptance_changes`](../Audit/SAT.lean#L106) | [Firma](firmas/General.md#auditqbfacceptance_changes) | [P C Q](axiomas.txt#L1150) |
| [`Audit.QBF.yes_instance`](../Audit/SAT.lean#L109) | [Firma](firmas/General.md#auditqbfyes_instance) | [P C](axiomas.txt#L1151) |
| [`Audit.QBF.same_program_fails`](../Audit/SAT.lean#L114) | [Firma](firmas/General.md#auditqbfsame_program_fails) | [P C Q](axiomas.txt#L1152) |

## [Audit/Separation/Counting.lean](../Audit/Separation/Counting.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Separation.square_le_power`](../Audit/Separation/Counting.lean#L8) | [Firma](firmas/Separation.md#auditseparationsquare_le_power) | [P C Q](axiomas.txt#L1153) |
| [`Audit.Separation.fresh_spec`](../Audit/Separation/Counting.lean#L23) | [Firma](firmas/Separation.md#auditseparationfresh_spec) | [P C Q](axiomas.txt#L1154) |
| [`Audit.Separation.fresh_length`](../Audit/Separation/Counting.lean#L45) | [Firma](firmas/Separation.md#auditseparationfresh_length) | [P C Q](axiomas.txt#L1155) |
| [`Audit.Separation.words_count`](../Audit/Separation/Counting.lean#L52) | [Firma](firmas/Separation.md#auditseparationwords_count) | [P](axiomas.txt#L1156) |
| [`Audit.Separation.words_length`](../Audit/Separation/Counting.lean#L57) | [Firma](firmas/Separation.md#auditseparationwords_length) | [P Q](axiomas.txt#L1157) |
| [`Audit.Separation.words_unique`](../Audit/Separation/Counting.lean#L64) | [Firma](firmas/Separation.md#auditseparationwords_unique) | [P Q](axiomas.txt#L1158) |
| [`Audit.Separation.missing_spec`](../Audit/Separation/Counting.lean#L80) | [Firma](firmas/Separation.md#auditseparationmissing_spec) | [P C Q](axiomas.txt#L1159) |
| [`Audit.Separation.missing_word`](../Audit/Separation/Counting.lean#L97) | [Firma](firmas/Separation.md#auditseparationmissing_word) | [P C Q](axiomas.txt#L1160) |

## [Audit/Separation/Diagonal.lean](../Audit/Separation/Diagonal.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Separation.step_agrees`](../Audit/Separation/Diagonal.lean#L18) | [Firma](firmas/Separation.md#auditseparationstep_agrees) | [P C Q](axiomas.txt#L1161) |
| [`Audit.Separation.det_agrees`](../Audit/Separation/Diagonal.lean#L23) | [Firma](firmas/Separation.md#auditseparationdet_agrees) | [P C Q](axiomas.txt#L1162) |
| [`Audit.Separation.seen_size`](../Audit/Separation/Diagonal.lean#L39) | [Firma](firmas/Separation.md#auditseparationseen_size) | [P C](axiomas.txt#L1163) |
| [`Audit.Separation.seen_bound`](../Audit/Separation/Diagonal.lean#L42) | [Firma](firmas/Separation.md#auditseparationseen_bound) | [P C Q](axiomas.txt#L1164) |
| [`Audit.Separation.ones_length`](../Audit/Separation/Diagonal.lean#L63) | [Firma](firmas/Separation.md#auditseparationones_length) | [P](axiomas.txt#L1165) |
| [`Audit.Separation.advance_spec`](../Audit/Separation/Diagonal.lean#L82) | [Firma](firmas/Separation.md#auditseparationadvance_spec) | [P C Q](axiomas.txt#L1166) |
| [`Audit.Separation.advances`](../Audit/Separation/Diagonal.lean#L135) | [Firma](firmas/Separation.md#auditseparationadvances) | [P C Q](axiomas.txt#L1167) |
| [`Audit.Separation.extend`](../Audit/Separation/Diagonal.lean#L142) | [Firma](firmas/Separation.md#auditseparationextend) | [P C Q](axiomas.txt#L1168) |
| [`Audit.Separation.stage_step`](../Audit/Separation/Diagonal.lean#L148) | [Firma](firmas/Separation.md#auditseparationstage_step) | [P C Q](axiomas.txt#L1169) |
| [`Audit.Separation.stage_bound`](../Audit/Separation/Diagonal.lean#L152) | [Firma](firmas/Separation.md#auditseparationstage_bound) | [P C Q](axiomas.txt#L1170) |
| [`Audit.Separation.stage_mono`](../Audit/Separation/Diagonal.lean#L157) | [Firma](firmas/Separation.md#auditseparationstage_mono) | [P C Q](axiomas.txt#L1171) |
| [`Audit.Separation.readAt_spec`](../Audit/Separation/Diagonal.lean#L173) | [Firma](firmas/Separation.md#auditseparationreadat_spec) | [P C Q](axiomas.txt#L1172) |
| [`Audit.Separation.B_spec`](../Audit/Separation/Diagonal.lean#L183) | [Firma](firmas/Separation.md#auditseparationb_spec) | [P C Q](axiomas.txt#L1173) |
| [`Audit.Separation.B_nil`](../Audit/Separation/Diagonal.lean#L186) | [Firma](firmas/Separation.md#auditseparationb_nil) | [P C](axiomas.txt#L1174) |
| [`Audit.Separation.B_agrees`](../Audit/Separation/Diagonal.lean#L188) | [Firma](firmas/Separation.md#auditseparationb_agrees) | [P C Q](axiomas.txt#L1175) |
| [`Audit.Separation.stage_failure`](../Audit/Separation/Diagonal.lean#L197) | [Firma](firmas/Separation.md#auditseparationstage_failure) | [P C Q](axiomas.txt#L1176) |
| [`Audit.Separation.witness_not_in_P`](../Audit/Separation/Diagonal.lean#L203) | [Firma](firmas/Separation.md#auditseparationwitness_not_in_p) | [P C Q](axiomas.txt#L1177) |
| [`Audit.Separation.B_separates`](../Audit/Separation/Diagonal.lean#L210) | [Firma](firmas/Separation.md#auditseparationb_separates) | [P C Q](axiomas.txt#L1178) |
| [`Audit.Separation.separating_oracle`](../Audit/Separation/Diagonal.lean#L216) | [Firma](firmas/Separation.md#auditseparationseparating_oracle) | [P C Q](axiomas.txt#L1179) |

## [Audit/Separation/Enumeration.lean](../Audit/Separation/Enumeration.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Separation.pair_lt`](../Audit/Separation/Enumeration.lean#L14) | [Firma](firmas/Separation.md#auditseparationpair_lt) | [P C Q](axiomas.txt#L1180) |
| [`Audit.Separation.pair_eq`](../Audit/Separation/Enumeration.lean#L20) | [Firma](firmas/Separation.md#auditseparationpair_eq) | [P C Q](axiomas.txt#L1181) |
| [`Audit.Separation.bit_eq`](../Audit/Separation/Enumeration.lean#L44) | [Firma](firmas/Separation.md#auditseparationbit_eq) | [∅](axiomas.txt#L1182) |
| [`Audit.Separation.instr_eq`](../Audit/Separation/Enumeration.lean#L47) | [Firma](firmas/Separation.md#auditseparationinstr_eq) | [P C Q](axiomas.txt#L1183) |
| [`Audit.Separation.program_eq`](../Audit/Separation/Enumeration.lean#L54) | [Firma](firmas/Separation.md#auditseparationprogram_eq) | [P C Q](axiomas.txt#L1184) |
| [`Audit.Separation.index_injective`](../Audit/Separation/Enumeration.lean#L61) | [Firma](firmas/Separation.md#auditseparationindex_injective) | [P C Q](axiomas.txt#L1185) |
| [`Audit.Separation.sqrt_pair`](../Audit/Separation/Enumeration.lean#L67) | [Firma](firmas/Separation.md#auditseparationsqrt_pair) | [P C Q](axiomas.txt#L1186) |
| [`Audit.Separation.unpair_pair`](../Audit/Separation/Enumeration.lean#L87) | [Firma](firmas/Separation.md#auditseparationunpair_pair) | [P C Q](axiomas.txt#L1187) |
| [`Audit.Separation.decodeInstr_encode`](../Audit/Separation/Enumeration.lean#L107) | [Firma](firmas/Separation.md#auditseparationdecodeinstr_encode) | [P C Q](axiomas.txt#L1188) |
| [`Audit.Separation.readProgram_encode`](../Audit/Separation/Enumeration.lean#L115) | [Firma](firmas/Separation.md#auditseparationreadprogram_encode) | [P C Q](axiomas.txt#L1189) |
| [`Audit.Separation.length_le_code`](../Audit/Separation/Enumeration.lean#L125) | [Firma](firmas/Separation.md#auditseparationlength_le_code) | [P C Q](axiomas.txt#L1190) |
| [`Audit.Separation.enumerate_index`](../Audit/Separation/Enumeration.lean#L142) | [Firma](firmas/Separation.md#auditseparationenumerate_index) | [P C Q](axiomas.txt#L1191) |
| [`Audit.Separation.all_plans`](../Audit/Separation/Enumeration.lean#L145) | [Firma](firmas/Separation.md#auditseparationall_plans) | [P C Q](axiomas.txt#L1192) |

## [Audit/Separation/Guess.lean](../Audit/Separation/Guess.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Separation.guesses_length`](../Audit/Separation/Guess.lean#L28) | [Firma](firmas/Separation.md#auditseparationguesses_length) | [P](axiomas.txt#L1193) |
| [`Audit.Separation.guesses_surj`](../Audit/Separation/Guess.lean#L33) | [Firma](firmas/Separation.md#auditseparationguesses_surj) | [P Q](axiomas.txt#L1194) |
| [`Audit.Separation.guess_one`](../Audit/Separation/Guess.lean#L50) | [Firma](firmas/Separation.md#auditseparationguess_one) | [P C](axiomas.txt#L1195) |
| [`Audit.Separation.guess_phase`](../Audit/Separation/Guess.lean#L56) | [Firma](firmas/Separation.md#auditseparationguess_phase) | [P C Q](axiomas.txt#L1196) |
| [`Audit.Separation.restore_phase`](../Audit/Separation/Guess.lean#L66) | [Firma](firmas/Separation.md#auditseparationrestore_phase) | [P C](axiomas.txt#L1197) |
| [`Audit.Separation.guesser_run`](../Audit/Separation/Guess.lean#L75) | [Firma](firmas/Separation.md#auditseparationguesser_run) | [P C Q](axiomas.txt#L1198) |
| [`Audit.Separation.guesser_clock`](../Audit/Separation/Guess.lean#L84) | [Firma](firmas/Separation.md#auditseparationguesser_clock) | [P C Q](axiomas.txt#L1199) |
| [`Audit.Separation.witness_in_NP`](../Audit/Separation/Guess.lean#L91) | [Firma](firmas/Separation.md#auditseparationwitness_in_np) | [P C Q](axiomas.txt#L1200) |

## [Audit/Simulation.lean](../Audit/Simulation.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Machine.withoutQueries_pure`](../Audit/Simulation.lean#L22) | [Firma](firmas/General.md#auditmachinewithoutqueries_pure) | [P C Q](axiomas.txt#L1201) |
| [`Audit.Machine.fetch_map`](../Audit/Simulation.lean#L27) | [Firma](firmas/General.md#auditmachinefetch_map) | [P C](axiomas.txt#L1202) |
| [`Audit.Machine.step_map`](../Audit/Simulation.lean#L34) | [Firma](firmas/General.md#auditmachinestep_map) | [P C](axiomas.txt#L1203) |
| [`Audit.Machine.run_withoutQueries`](../Audit/Simulation.lean#L41) | [Firma](firmas/General.md#auditmachinerun_withoutqueries) | [P C](axiomas.txt#L1204) |
| [`Audit.Machine.run_withoutCoins`](../Audit/Simulation.lean#L49) | [Firma](firmas/General.md#auditmachinerun_withoutcoins) | [P C](axiomas.txt#L1205) |
| [`Audit.Machine.pure_fixed`](../Audit/Simulation.lean#L58) | [Firma](firmas/General.md#auditmachinepure_fixed) | [P C Q](axiomas.txt#L1206) |
| [`Audit.Machine.pure_invariant`](../Audit/Simulation.lean#L64) | [Firma](firmas/General.md#auditmachinepure_invariant) | [P C Q](axiomas.txt#L1207) |
| [`Audit.Machine.sameBehavior_iff`](../Audit/Simulation.lean#L74) | [Firma](firmas/General.md#auditmachinesamebehavior_iff) | [P C Q](axiomas.txt#L1208) |
| [`Audit.Machine.sameAcceptance_iff`](../Audit/Simulation.lean#L88) | [Firma](firmas/General.md#auditmachinesameacceptance_iff) | [P C Q](axiomas.txt#L1209) |

## [Audit/Transfer/Accessible.lean](../Audit/Transfer/Accessible.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.accessible_iff`](../Audit/Transfer/Accessible.lean#L15) | [Firma](firmas/Transfer.md#audittransferaccessible_iff) | [P C Q](axiomas.txt#L1210) |
| [`Audit.Transfer.accessible_zero`](../Audit/Transfer/Accessible.lean#L19) | [Firma](firmas/Transfer.md#audittransferaccessible_zero) | [P C Q](axiomas.txt#L1211) |
| [`Audit.Transfer.accessible_A`](../Audit/Transfer/Accessible.lean#L24) | [Firma](firmas/Transfer.md#audittransferaccessible_a) | [P C Q](axiomas.txt#L1212) |
| [`Audit.Transfer.accessible_B`](../Audit/Transfer/Accessible.lean#L27) | [Firma](firmas/Transfer.md#audittransferaccessible_b) | [P C Q](axiomas.txt#L1213) |
| [`Audit.Transfer.accessible_finite`](../Audit/Transfer/Accessible.lean#L30) | [Firma](firmas/Transfer.md#audittransferaccessible_finite) | [P C Q](axiomas.txt#L1214) |
| [`Audit.Transfer.accessible_comparison`](../Audit/Transfer/Accessible.lean#L33) | [Firma](firmas/Transfer.md#audittransferaccessible_comparison) | [P C Q](axiomas.txt#L1215) |
| [`Audit.Transfer.not_accessible_pair`](../Audit/Transfer/Accessible.lean#L37) | [Firma](firmas/Transfer.md#audittransfernot_accessible_pair) | [P C Q](axiomas.txt#L1216) |
| [`Audit.Transfer.similarity_frame`](../Audit/Transfer/Accessible.lean#L42) | [Firma](firmas/Transfer.md#audittransfersimilarity_frame) | [P C Q](axiomas.txt#L1217) |
| [`Audit.Transfer.similarity_not_universal`](../Audit/Transfer/Accessible.lean#L49) | [Firma](firmas/Transfer.md#audittransfersimilarity_not_universal) | [P C Q](axiomas.txt#L1218) |
| [`Audit.Transfer.certified_iff`](../Audit/Transfer/Accessible.lean#L58) | [Firma](firmas/Transfer.md#audittransfercertified_iff) | [P C Q](axiomas.txt#L1219) |
| [`Audit.Transfer.checked_facts`](../Audit/Transfer/Accessible.lean#L72) | [Firma](firmas/Transfer.md#audittransferchecked_facts) | [P C Q](axiomas.txt#L1220) |
| [`Audit.Transfer.checked_premises`](../Audit/Transfer/Accessible.lean#L76) | [Firma](firmas/Transfer.md#audittransferchecked_premises) | [P C Q](axiomas.txt#L1221) |
| [`Audit.Transfer.checked_nonexplosion`](../Audit/Transfer/Accessible.lean#L81) | [Firma](firmas/Transfer.md#audittransferchecked_nonexplosion) | [P C Q](axiomas.txt#L1222) |
| [`Audit.Transfer.checked_possibility`](../Audit/Transfer/Accessible.lean#L90) | [Firma](firmas/Transfer.md#audittransferchecked_possibility) | [P C Q](axiomas.txt#L1223) |
| [`Audit.Transfer.checked_zero`](../Audit/Transfer/Accessible.lean#L98) | [Firma](firmas/Transfer.md#audittransferchecked_zero) | [P C Q](axiomas.txt#L1224) |
| [`Audit.Transfer.checked_objection_not_separation`](../Audit/Transfer/Accessible.lean#L105) | [Firma](firmas/Transfer.md#audittransferchecked_objection_not_separation) | [P C Q](axiomas.txt#L1225) |

## [Audit/Transfer/Certificate.lean](../Audit/Transfer/Certificate.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.extend_word`](../Audit/Transfer/Certificate.lean#L16) | [Firma](firmas/Transfer.md#audittransferextend_word) | [P C Q](axiomas.txt#L1226) |
| [`Audit.Transfer.certificate_length`](../Audit/Transfer/Certificate.lean#L22) | [Firma](firmas/Transfer.md#audittransfercertificate_length) | [P C Q](axiomas.txt#L1227) |
| [`Audit.Transfer.can_testPath`](../Audit/Transfer/Certificate.lean#L51) | [Firma](firmas/Transfer.md#audittransfercan_testpath) | [P C Q](axiomas.txt#L1228) |
| [`Audit.Transfer.testPath_spec`](../Audit/Transfer/Certificate.lean#L55) | [Firma](firmas/Transfer.md#audittransfertestpath_spec) | [P C Q](axiomas.txt#L1229) |
| [`Audit.Transfer.NP_certificates`](../Audit/Transfer/Certificate.lean#L61) | [Firma](firmas/Transfer.md#audittransfernp_certificates) | [P C Q](axiomas.txt#L1230) |

## [Audit/Transfer/Certified.lean](../Audit/Transfer/Certified.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.Transcript.can_bit`](../Audit/Transfer/Certified.lean#L13) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_bit) | [P C Q](axiomas.txt#L1231) |
| [`Audit.Transfer.Transcript.can_coin`](../Audit/Transfer/Certified.lean#L14) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_coin) | [P C Q](axiomas.txt#L1232) |
| [`Audit.Transfer.Transcript.can_payload`](../Audit/Transfer/Certified.lean#L15) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_payload) | [P C Q](axiomas.txt#L1233) |
| [`Audit.Transfer.Transcript.can_need`](../Audit/Transfer/Certified.lean#L17) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_need) | [P C Q](axiomas.txt#L1234) |
| [`Audit.Transfer.Transcript.can_valid`](../Audit/Transfer/Certified.lean#L24) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_valid) | [P C Q](axiomas.txt#L1235) |
| [`Audit.Transfer.Transcript.can_tick`](../Audit/Transfer/Certified.lean#L33) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_tick) | [P C Q](axiomas.txt#L1236) |
| [`Audit.Transfer.Transcript.replay_size`](../Audit/Transfer/Certified.lean#L46) | [Firma](firmas/Transfer.md#audittransfertranscriptreplay_size) | [P C Q](axiomas.txt#L1237) |
| [`Audit.Transfer.Transcript.can_replay`](../Audit/Transfer/Certified.lean#L65) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_replay) | [P C Q](axiomas.txt#L1238) |
| [`Audit.Transfer.Transcript.can_cost`](../Audit/Transfer/Certified.lean#L89) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_cost) | [P C Q](axiomas.txt#L1239) |
| [`Audit.Transfer.Transcript.can_check`](../Audit/Transfer/Certified.lean#L94) | [Firma](firmas/Transfer.md#audittransfertranscriptcan_check) | [P C Q](axiomas.txt#L1240) |
| [`Audit.Transfer.Transcript.check_spec`](../Audit/Transfer/Certified.lean#L99) | [Firma](firmas/Transfer.md#audittransfertranscriptcheck_spec) | [P C Q](axiomas.txt#L1241) |
| [`Audit.Transfer.Transcript.substitute`](../Audit/Transfer/Certified.lean#L120) | [Firma](firmas/Transfer.md#audittransfertranscriptsubstitute) | [P C Q](axiomas.txt#L1242) |
| [`Audit.Transfer.negative_iff`](../Audit/Transfer/Certified.lean#L132) | [Firma](firmas/Transfer.md#audittransfernegative_iff) | [P](axiomas.txt#L1243) |
| [`Audit.Transfer.NP_inclusion_iff`](../Audit/Transfer/Certified.lean#L136) | [Firma](firmas/Transfer.md#audittransfernp_inclusion_iff) | [P C Q](axiomas.txt#L1244) |
| [`Audit.Transfer.NP_zero_iff`](../Audit/Transfer/Certified.lean#L151) | [Firma](firmas/Transfer.md#audittransfernp_zero_iff) | [P C Q](axiomas.txt#L1245) |

## [Audit/Transfer/Compact.lean](../Audit/Transfer/Compact.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.Often.mono`](../Audit/Transfer/Compact.lean#L11) | [Firma](firmas/Transfer.md#audittransferoftenmono) | [∅](axiomas.txt#L1246) |
| [`Audit.Transfer.Often.disj`](../Audit/Transfer/Compact.lean#L16) | [Firma](firmas/Transfer.md#audittransferoftendisj) | [P C Q](axiomas.txt#L1247) |
| [`Audit.Transfer.Often.finite`](../Audit/Transfer/Compact.lean#L26) | [Firma](firmas/Transfer.md#audittransferoftenfinite) | [P C Q](axiomas.txt#L1248) |
| [`Audit.Transfer.fragment_limit`](../Audit/Transfer/Compact.lean#L53) | [Firma](firmas/Transfer.md#audittransferfragment_limit) | [P C Q](axiomas.txt#L1249) |
| [`Audit.Transfer.finite_limit`](../Audit/Transfer/Compact.lean#L60) | [Firma](firmas/Transfer.md#audittransferfinite_limit) | [P C Q](axiomas.txt#L1250) |
| [`Audit.Transfer.finite_zero_limit`](../Audit/Transfer/Compact.lean#L66) | [Firma](firmas/Transfer.md#audittransferfinite_zero_limit) | [P C Q](axiomas.txt#L1251) |
| [`Audit.Transfer.finite_candidates_iff`](../Audit/Transfer/Compact.lean#L72) | [Firma](firmas/Transfer.md#audittransferfinite_candidates_iff) | [P C Q](axiomas.txt#L1252) |
| [`Audit.Transfer.bounded_codes_iff`](../Audit/Transfer/Compact.lean#L87) | [Firma](firmas/Transfer.md#audittransferbounded_codes_iff) | [P C Q](axiomas.txt#L1253) |
| [`Audit.Transfer.eventually_fails`](../Audit/Transfer/Compact.lean#L101) | [Firma](firmas/Transfer.md#audittransfereventually_fails) | [P C Q](axiomas.txt#L1254) |

## [Audit/Transfer/Criteria.lean](../Audit/Transfer/Criteria.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.time_inclusion_iff`](../Audit/Transfer/Criteria.lean#L12) | [Firma](firmas/Transfer.md#audittransfertime_inclusion_iff) | [P C Q](axiomas.txt#L1255) |
| [`Audit.Transfer.space_inclusion_iff`](../Audit/Transfer/Criteria.lean#L16) | [Firma](firmas/Transfer.md#audittransferspace_inclusion_iff) | [P C Q](axiomas.txt#L1256) |
| [`Audit.Transfer.time_zero_iff`](../Audit/Transfer/Criteria.lean#L20) | [Firma](firmas/Transfer.md#audittransfertime_zero_iff) | [P C Q](axiomas.txt#L1257) |
| [`Audit.Transfer.space_zero_iff`](../Audit/Transfer/Criteria.lean#L23) | [Firma](firmas/Transfer.md#audittransferspace_zero_iff) | [P C Q](axiomas.txt#L1258) |
| [`Audit.Transfer.per_class`](../Audit/Transfer/Criteria.lean#L26) | [Firma](firmas/Transfer.md#audittransferper_class) | [P C Q](axiomas.txt#L1259) |
| [`Audit.Transfer.transfer_from_collapse`](../Audit/Transfer/Criteria.lean#L32) | [Firma](firmas/Transfer.md#audittransfertransfer_from_collapse) | [P C Q](axiomas.txt#L1260) |
| [`Audit.Transfer.transfer_from_separation`](../Audit/Transfer/Criteria.lean#L36) | [Firma](firmas/Transfer.md#audittransfertransfer_from_separation) | [P C Q](axiomas.txt#L1261) |
| [`Audit.Transfer.A_per_class`](../Audit/Transfer/Criteria.lean#L46) | [Firma](firmas/Transfer.md#audittransfera_per_class) | [P C Q](axiomas.txt#L1262) |
| [`Audit.Transfer.B_per_class`](../Audit/Transfer/Criteria.lean#L54) | [Firma](firmas/Transfer.md#audittransferb_per_class) | [P C Q](axiomas.txt#L1263) |
| [`Audit.Transfer.exp_obstruction`](../Audit/Transfer/Criteria.lean#L66) | [Firma](firmas/Transfer.md#audittransferexp_obstruction) | [P C Q](axiomas.txt#L1264) |
| [`Audit.Transfer.collapse_without_erasure`](../Audit/Transfer/Criteria.lean#L75) | [Firma](firmas/Transfer.md#audittransfercollapse_without_erasure) | [P C Q](axiomas.txt#L1265) |

## [Audit/Transfer/Density.lean](../Audit/Transfer/Density.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.SameClasses.collapse`](../Audit/Transfer/Density.lean#L19) | [Firma](firmas/Transfer.md#audittransfersameclassescollapse) | [P C Q](axiomas.txt#L1266) |
| [`Audit.Transfer.SameClasses.separate`](../Audit/Transfer/Density.lean#L22) | [Firma](firmas/Transfer.md#audittransfersameclassesseparate) | [P C Q](axiomas.txt#L1267) |
| [`Audit.Transfer.tail_A`](../Audit/Transfer/Density.lean#L26) | [Firma](firmas/Transfer.md#audittransfertail_a) | [P C Q](axiomas.txt#L1268) |
| [`Audit.Transfer.tail_B`](../Audit/Transfer/Density.lean#L33) | [Firma](firmas/Transfer.md#audittransfertail_b) | [P C Q](axiomas.txt#L1269) |
| [`Audit.Transfer.tail_decreases`](../Audit/Transfer/Density.lean#L37) | [Firma](firmas/Transfer.md#audittransfertail_decreases) | [P C Q](axiomas.txt#L1270) |
| [`Audit.Transfer.tail_intersection`](../Audit/Transfer/Density.lean#L44) | [Firma](firmas/Transfer.md#audittransfertail_intersection) | [P](axiomas.txt#L1271) |
| [`Audit.Transfer.cut_union`](../Audit/Transfer/Density.lean#L52) | [Firma](firmas/Transfer.md#audittransfercut_union) | [P](axiomas.txt#L1272) |
| [`Audit.Transfer.opposite_limits`](../Audit/Transfer/Density.lean#L63) | [Firma](firmas/Transfer.md#audittransferopposite_limits) | [P C Q](axiomas.txt#L1273) |
| [`Audit.Transfer.puncture_spec`](../Audit/Transfer/Density.lean#L73) | [Firma](firmas/Transfer.md#audittransferpuncture_spec) | [P](axiomas.txt#L1274) |
| [`Audit.Transfer.dense_orbit`](../Audit/Transfer/Density.lean#L83) | [Firma](firmas/Transfer.md#audittransferdense_orbit) | [P](axiomas.txt#L1275) |
| [`Audit.Transfer.dense_opposites`](../Audit/Transfer/Density.lean#L88) | [Firma](firmas/Transfer.md#audittransferdense_opposites) | [P C Q](axiomas.txt#L1276) |
| [`Audit.Transfer.every_finite_table`](../Audit/Transfer/Density.lean#L93) | [Firma](firmas/Transfer.md#audittransferevery_finite_table) | [P C Q](axiomas.txt#L1277) |
| [`Audit.Transfer.near_both`](../Audit/Transfer/Density.lean#L102) | [Firma](firmas/Transfer.md#audittransfernear_both) | [P C Q](axiomas.txt#L1278) |
| [`Audit.Transfer.neither_forced`](../Audit/Transfer/Density.lean#L109) | [Firma](firmas/Transfer.md#audittransferneither_forced) | [P C Q](axiomas.txt#L1279) |
| [`Audit.Transfer.no_local_invariance`](../Audit/Transfer/Density.lean#L118) | [Firma](firmas/Transfer.md#audittransferno_local_invariance) | [P C Q](axiomas.txt#L1280) |
| [`Audit.Transfer.adaptive_indistinguishability`](../Audit/Transfer/Density.lean#L127) | [Firma](firmas/Transfer.md#audittransferadaptive_indistinguishability) | [P C Q](axiomas.txt#L1281) |

## [Audit/Transfer/Finite.lean](../Audit/Transfer/Finite.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.FiniteChange.refl`](../Audit/Transfer/Finite.lean#L20) | [Firma](firmas/Transfer.md#audittransferfinitechangerefl) | [∅](axiomas.txt#L1282) |
| [`Audit.Transfer.FiniteChange.symm`](../Audit/Transfer/Finite.lean#L22) | [Firma](firmas/Transfer.md#audittransferfinitechangesymm) | [∅](axiomas.txt#L1283) |
| [`Audit.Transfer.FiniteChange.trans`](../Audit/Transfer/Finite.lean#L26) | [Firma](firmas/Transfer.md#audittransferfinitechangetrans) | [P](axiomas.txt#L1284) |
| [`Audit.Transfer.finite_iff_table`](../Audit/Transfer/Finite.lean#L33) | [Firma](firmas/Transfer.md#audittransferfinite_iff_table) | [P C Q](axiomas.txt#L1285) |
| [`Audit.Transfer.splice_finite`](../Audit/Transfer/Finite.lean#L42) | [Firma](firmas/Transfer.md#audittransfersplice_finite) | [∅](axiomas.txt#L1286) |
| [`Audit.Transfer.cut_finite`](../Audit/Transfer/Finite.lean#L45) | [Firma](firmas/Transfer.md#audittransfercut_finite) | [∅](axiomas.txt#L1287) |
| [`Audit.Transfer.can_cut`](../Audit/Transfer/Finite.lean#L49) | [Firma](firmas/Transfer.md#audittransfercan_cut) | [P C Q](axiomas.txt#L1288) |
| [`Audit.Transfer.can_splice`](../Audit/Transfer/Finite.lean#L60) | [Firma](firmas/Transfer.md#audittransfercan_splice) | [P C Q](axiomas.txt#L1289) |
| [`Audit.Transfer.FiniteChange.decidable`](../Audit/Transfer/Finite.lean#L65) | [Firma](firmas/Transfer.md#audittransferfinitechangedecidable) | [P C Q](axiomas.txt#L1290) |
| [`Audit.Transfer.FiniteChange.classes`](../Audit/Transfer/Finite.lean#L73) | [Firma](firmas/Transfer.md#audittransferfinitechangeclasses) | [P C Q](axiomas.txt#L1291) |
| [`Audit.Transfer.SameClasses.comparison`](../Audit/Transfer/Finite.lean#L76) | [Firma](firmas/Transfer.md#audittransfersameclassescomparison) | [P C](axiomas.txt#L1292) |
| [`Audit.Transfer.finite_zero`](../Audit/Transfer/Finite.lean#L80) | [Firma](firmas/Transfer.md#audittransferfinite_zero) | [P C Q](axiomas.txt#L1293) |
| [`Audit.Transfer.splice_classes`](../Audit/Transfer/Finite.lean#L84) | [Firma](firmas/Transfer.md#audittransfersplice_classes) | [P C Q](axiomas.txt#L1294) |
| [`Audit.Transfer.cut_classes`](../Audit/Transfer/Finite.lean#L87) | [Firma](firmas/Transfer.md#audittransfercut_classes) | [P C Q](axiomas.txt#L1295) |
| [`Audit.Transfer.tail_classes`](../Audit/Transfer/Finite.lean#L91) | [Firma](firmas/Transfer.md#audittransfertail_classes) | [P C Q](axiomas.txt#L1296) |
| [`Audit.Transfer.finite_transfer`](../Audit/Transfer/Finite.lean#L96) | [Firma](firmas/Transfer.md#audittransferfinite_transfer) | [P C Q](axiomas.txt#L1297) |
| [`Audit.Transfer.cut_transfer`](../Audit/Transfer/Finite.lean#L101) | [Firma](firmas/Transfer.md#audittransfercut_transfer) | [P C Q](axiomas.txt#L1298) |
| [`Audit.Transfer.tail_transfer`](../Audit/Transfer/Finite.lean#L105) | [Firma](firmas/Transfer.md#audittransfertail_transfer) | [P C Q](axiomas.txt#L1299) |

## [Audit/Transfer/Local.lean](../Audit/Transfer/Local.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.zero_language`](../Audit/Transfer/Local.lean#L39) | [Firma](firmas/Transfer.md#audittransferzero_language) | [∅](axiomas.txt#L1300) |
| [`Audit.Transfer.Agree.refl`](../Audit/Transfer/Local.lean#L41) | [Firma](firmas/Transfer.md#audittransferagreerefl) | [∅](axiomas.txt#L1301) |
| [`Audit.Transfer.Agree.symm`](../Audit/Transfer/Local.lean#L43) | [Firma](firmas/Transfer.md#audittransferagreesymm) | [∅](axiomas.txt#L1302) |
| [`Audit.Transfer.Agree.trans`](../Audit/Transfer/Local.lean#L45) | [Firma](firmas/Transfer.md#audittransferagreetrans) | [∅](axiomas.txt#L1303) |
| [`Audit.Transfer.Agree.mono`](../Audit/Transfer/Local.lean#L48) | [Firma](firmas/Transfer.md#audittransferagreemono) | [∅](axiomas.txt#L1304) |
| [`Audit.Transfer.agree_all`](../Audit/Transfer/Local.lean#L51) | [Firma](firmas/Transfer.md#audittransferagree_all) | [Q](axiomas.txt#L1305) |
| [`Audit.Transfer.agree_splice`](../Audit/Transfer/Local.lean#L54) | [Firma](firmas/Transfer.md#audittransferagree_splice) | [∅](axiomas.txt#L1306) |
| [`Audit.Transfer.splice_zero`](../Audit/Transfer/Local.lean#L57) | [Firma](firmas/Transfer.md#audittransfersplice_zero) | [P Q](axiomas.txt#L1307) |
| [`Audit.Transfer.splice_large`](../Audit/Transfer/Local.lean#L61) | [Firma](firmas/Transfer.md#audittransfersplice_large) | [∅](axiomas.txt#L1308) |
| [`Audit.Transfer.splice_approaches`](../Audit/Transfer/Local.lean#L64) | [Firma](firmas/Transfer.md#audittransfersplice_approaches) | [∅](axiomas.txt#L1309) |
| [`Audit.Transfer.tail_zero`](../Audit/Transfer/Local.lean#L67) | [Firma](firmas/Transfer.md#audittransfertail_zero) | [P Q](axiomas.txt#L1310) |
| [`Audit.Transfer.tail_approaches`](../Audit/Transfer/Local.lean#L69) | [Firma](firmas/Transfer.md#audittransfertail_approaches) | [∅](axiomas.txt#L1311) |
| [`Audit.Transfer.cut_approaches`](../Audit/Transfer/Local.lean#L71) | [Firma](firmas/Transfer.md#audittransfercut_approaches) | [∅](axiomas.txt#L1312) |
| [`Audit.Transfer.unique_limit`](../Audit/Transfer/Local.lean#L73) | [Firma](firmas/Transfer.md#audittransferunique_limit) | [P Q](axiomas.txt#L1313) |
| [`Audit.Transfer.Near.of_center`](../Audit/Transfer/Local.lean#L80) | [Firma](firmas/Transfer.md#audittransfernearof_center) | [∅](axiomas.txt#L1314) |
| [`Audit.Transfer.Near.mono`](../Audit/Transfer/Local.lean#L82) | [Firma](firmas/Transfer.md#audittransfernearmono) | [∅](axiomas.txt#L1315) |
| [`Audit.Transfer.Near.of_often`](../Audit/Transfer/Local.lean#L87) | [Firma](firmas/Transfer.md#audittransfernearof_often) | [∅](axiomas.txt#L1316) |
| [`Audit.Transfer.Interior.center`](../Audit/Transfer/Local.lean#L93) | [Firma](firmas/Transfer.md#audittransferinteriorcenter) | [∅](axiomas.txt#L1317) |
| [`Audit.Transfer.Interior.incompatible`](../Audit/Transfer/Local.lean#L97) | [Firma](firmas/Transfer.md#audittransferinteriorincompatible) | [∅](axiomas.txt#L1318) |
| [`Audit.Transfer.in_words`](../Audit/Transfer/Local.lean#L108) | [Firma](firmas/Transfer.md#audittransferin_words) | [P Q](axiomas.txt#L1319) |
| [`Audit.Transfer.mem_table`](../Audit/Transfer/Local.lean#L116) | [Firma](firmas/Transfer.md#audittransfermem_table) | [P C Q](axiomas.txt#L1320) |
| [`Audit.Transfer.list_bounded`](../Audit/Transfer/Local.lean#L130) | [Firma](firmas/Transfer.md#audittransferlist_bounded) | [P Q](axiomas.txt#L1321) |
| [`Audit.Transfer.near_finite`](../Audit/Transfer/Local.lean#L141) | [Firma](firmas/Transfer.md#audittransfernear_finite) | [P C Q](axiomas.txt#L1322) |
| [`Audit.Transfer.run_agree`](../Audit/Transfer/Local.lean#L154) | [Firma](firmas/Transfer.md#audittransferrun_agree) | [P C Q](axiomas.txt#L1323) |
| [`Audit.Transfer.det_agree_space`](../Audit/Transfer/Local.lean#L166) | [Firma](firmas/Transfer.md#audittransferdet_agree_space) | [P C Q](axiomas.txt#L1324) |

## [Audit/Transfer/Neighborhood.lean](../Audit/Transfer/Neighborhood.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.SameClasses.membership`](../Audit/Transfer/Neighborhood.lean#L14) | [Firma](firmas/Transfer.md#audittransfersameclassesmembership) | [P C](axiomas.txt#L1325) |
| [`Audit.Transfer.time_in`](../Audit/Transfer/Neighborhood.lean#L21) | [Firma](firmas/Transfer.md#audittransfertime_in) | [P C Q](axiomas.txt#L1326) |
| [`Audit.Transfer.in_space`](../Audit/Transfer/Neighborhood.lean#L27) | [Firma](firmas/Transfer.md#audittransferin_space) | [P C Q](axiomas.txt#L1327) |
| [`Audit.Transfer.interior_invariant`](../Audit/Transfer/Neighborhood.lean#L35) | [Firma](firmas/Transfer.md#audittransferinterior_invariant) | [∅](axiomas.txt#L1328) |
| [`Audit.Transfer.near_invariant`](../Audit/Transfer/Neighborhood.lean#L44) | [Firma](firmas/Transfer.md#audittransfernear_invariant) | [∅](axiomas.txt#L1329) |
| [`Audit.Transfer.interior_membership`](../Audit/Transfer/Neighborhood.lean#L56) | [Firma](firmas/Transfer.md#audittransferinterior_membership) | [P C Q](axiomas.txt#L1330) |
| [`Audit.Transfer.interior_inclusion`](../Audit/Transfer/Neighborhood.lean#L63) | [Firma](firmas/Transfer.md#audittransferinterior_inclusion) | [P C Q](axiomas.txt#L1331) |
| [`Audit.Transfer.indicator_spec`](../Audit/Transfer/Neighborhood.lean#L77) | [Firma](firmas/Transfer.md#audittransferindicator_spec) | [P C Q](axiomas.txt#L1332) |
| [`Audit.Transfer.indicator_decides`](../Audit/Transfer/Neighborhood.lean#L82) | [Firma](firmas/Transfer.md#audittransferindicator_decides) | [P C Q](axiomas.txt#L1333) |
| [`Audit.Transfer.near_membership`](../Audit/Transfer/Neighborhood.lean#L87) | [Firma](firmas/Transfer.md#audittransfernear_membership) | [P C Q](axiomas.txt#L1334) |
| [`Audit.Transfer.near_nonmembership`](../Audit/Transfer/Neighborhood.lean#L95) | [Firma](firmas/Transfer.md#audittransfernear_nonmembership) | [P C Q](axiomas.txt#L1335) |
| [`Audit.Transfer.all_finite_fragments`](../Audit/Transfer/Neighborhood.lean#L108) | [Firma](firmas/Transfer.md#audittransferall_finite_fragments) | [P C Q](axiomas.txt#L1336) |
| [`Audit.Transfer.diagonal_outside`](../Audit/Transfer/Neighborhood.lean#L119) | [Firma](firmas/Transfer.md#audittransferdiagonal_outside) | [P C Q](axiomas.txt#L1337) |
| [`Audit.Transfer.nonuniform_counterexample`](../Audit/Transfer/Neighborhood.lean#L127) | [Firma](firmas/Transfer.md#audittransfernonuniform_counterexample) | [P C Q](axiomas.txt#L1338) |
| [`Audit.Transfer.no_quantifier_swap`](../Audit/Transfer/Neighborhood.lean#L140) | [Firma](firmas/Transfer.md#audittransferno_quantifier_swap) | [P C Q](axiomas.txt#L1339) |
| [`Audit.Transfer.failure_at_other_limits`](../Audit/Transfer/Neighborhood.lean#L149) | [Firma](firmas/Transfer.md#audittransferfailure_at_other_limits) | [P C Q](axiomas.txt#L1340) |

## [Audit/Transfer/Preimage.lean](../Audit/Transfer/Preimage.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.fetch_shift`](../Audit/Transfer/Preimage.lean#L26) | [Firma](firmas/Transfer.md#audittransferfetch_shift) | [P C](axiomas.txt#L1341) |
| [`Audit.Transfer.execute_shift`](../Audit/Transfer/Preimage.lean#L32) | [Firma](firmas/Transfer.md#audittransferexecute_shift) | [P](axiomas.txt#L1342) |
| [`Audit.Transfer.step_shift`](../Audit/Transfer/Preimage.lean#L38) | [Firma](firmas/Transfer.md#audittransferstep_shift) | [P C](axiomas.txt#L1343) |
| [`Audit.Transfer.run_shift`](../Audit/Transfer/Preimage.lean#L48) | [Firma](firmas/Transfer.md#audittransferrun_shift) | [P C](axiomas.txt#L1344) |
| [`Audit.Transfer.drop_surjective`](../Audit/Transfer/Preimage.lean#L55) | [Firma](firmas/Transfer.md#audittransferdrop_surjective) | [P Q](axiomas.txt#L1345) |
| [`Audit.Transfer.out_of_code`](../Audit/Transfer/Preimage.lean#L61) | [Firma](firmas/Transfer.md#audittransferout_of_code) | [P C Q](axiomas.txt#L1346) |
| [`Audit.Transfer.prefix_run`](../Audit/Transfer/Preimage.lean#L74) | [Firma](firmas/Transfer.md#audittransferprefix_run) | [P C Q](axiomas.txt#L1347) |
| [`Audit.Transfer.prepare_moves`](../Audit/Transfer/Preimage.lean#L101) | [Firma](firmas/Transfer.md#audittransferprepare_moves) | [P C Q](axiomas.txt#L1348) |
| [`Audit.Transfer.preimage_NP`](../Audit/Transfer/Preimage.lean#L120) | [Firma](firmas/Transfer.md#audittransferpreimage_np) | [P C Q](axiomas.txt#L1349) |

## [Audit/Transfer/Program.lean](../Audit/Transfer/Program.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.lower_expand`](../Audit/Transfer/Program.lean#L12) | [Firma](firmas/Transfer.md#audittransferlower_expand) | [P C Q](axiomas.txt#L1350) |
| [`Audit.Transfer.scope_positive`](../Audit/Transfer/Program.lean#L17) | [Firma](firmas/Transfer.md#audittransferscope_positive) | [∅](axiomas.txt#L1351) |
| [`Audit.Transfer.write_min`](../Audit/Transfer/Program.lean#L23) | [Firma](firmas/Transfer.md#audittransferwrite_min) | [P C Q](axiomas.txt#L1352) |
| [`Audit.Transfer.sat_query_min`](../Audit/Transfer/Program.lean#L30) | [Firma](firmas/Transfer.md#audittransfersat_query_min) | [P C Q](axiomas.txt#L1353) |
| [`Audit.Transfer.sat_tail_answer`](../Audit/Transfer/Program.lean#L37) | [Firma](firmas/Transfer.md#audittransfersat_tail_answer) | [P C Q](axiomas.txt#L1354) |
| [`Audit.Transfer.sat_cut_answer`](../Audit/Transfer/Program.lean#L46) | [Firma](firmas/Transfer.md#audittransfersat_cut_answer) | [P C Q](axiomas.txt#L1355) |
| [`Audit.Transfer.sat_tail_large`](../Audit/Transfer/Program.lean#L53) | [Firma](firmas/Transfer.md#audittransfersat_tail_large) | [P C Q](axiomas.txt#L1356) |
| [`Audit.Transfer.fails_after_six`](../Audit/Transfer/Program.lean#L57) | [Firma](firmas/Transfer.md#audittransferfails_after_six) | [P C Q](axiomas.txt#L1357) |
| [`Audit.Transfer.tail_threshold`](../Audit/Transfer/Program.lean#L67) | [Firma](firmas/Transfer.md#audittransfertail_threshold) | [P C Q](axiomas.txt#L1358) |
| [`Audit.Transfer.A_infinite`](../Audit/Transfer/Program.lean#L76) | [Firma](firmas/Transfer.md#audittransfera_infinite) | [P C Q](axiomas.txt#L1359) |
| [`Audit.Transfer.no_finite_oracle_for_program`](../Audit/Transfer/Program.lean#L83) | [Firma](firmas/Transfer.md#audittransferno_finite_oracle_for_program) | [P C Q](axiomas.txt#L1360) |
| [`Audit.Transfer.cut_local_correct`](../Audit/Transfer/Program.lean#L95) | [Firma](firmas/Transfer.md#audittransfercut_local_correct) | [P C Q](axiomas.txt#L1361) |
| [`Audit.Transfer.cut_never_global`](../Audit/Transfer/Program.lean#L99) | [Firma](firmas/Transfer.md#audittransfercut_never_global) | [P C Q](axiomas.txt#L1362) |
| [`Audit.Transfer.tail_solutions`](../Audit/Transfer/Program.lean#L102) | [Firma](firmas/Transfer.md#audittransfertail_solutions) | [P C Q](axiomas.txt#L1363) |
| [`Audit.Transfer.first_failure`](../Audit/Transfer/Program.lean#L109) | [Firma](firmas/Transfer.md#audittransferfirst_failure) | [P C Q](axiomas.txt#L1364) |
| [`Audit.Transfer.SAT_uniform`](../Audit/Transfer/Program.lean#L116) | [Firma](firmas/Transfer.md#audittransfersat_uniform) | [P C Q](axiomas.txt#L1365) |
| [`Audit.Transfer.TQBF_uniform`](../Audit/Transfer/Program.lean#L120) | [Firma](firmas/Transfer.md#audittransfertqbf_uniform) | [P C Q](axiomas.txt#L1366) |
| [`Audit.Transfer.finite_A_criteria`](../Audit/Transfer/Program.lean#L124) | [Firma](firmas/Transfer.md#audittransferfinite_a_criteria) | [P C Q](axiomas.txt#L1367) |
| [`Audit.Transfer.modal_A_criteria`](../Audit/Transfer/Program.lean#L130) | [Firma](firmas/Transfer.md#audittransfermodal_a_criteria) | [P C Q](axiomas.txt#L1368) |

## [Audit/Transfer/Reports.lean](../Audit/Transfer/Reports.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.nearby_frame`](../Audit/Transfer/Reports.lean#L29) | [Firma](firmas/Transfer.md#audittransfernearby_frame) | [P C Q](axiomas.txt#L1369) |
| [`Audit.Transfer.observed_value`](../Audit/Transfer/Reports.lean#L32) | [Firma](firmas/Transfer.md#audittransferobserved_value) | [P C Q](axiomas.txt#L1370) |
| [`Audit.Transfer.answer_value`](../Audit/Transfer/Reports.lean#L49) | [Firma](firmas/Transfer.md#audittransferanswer_value) | [P C Q](axiomas.txt#L1371) |
| [`Audit.Transfer.check_value`](../Audit/Transfer/Reports.lean#L55) | [Firma](firmas/Transfer.md#audittransfercheck_value) | [P C Q](axiomas.txt#L1372) |
| [`Audit.Transfer.plan_support`](../Audit/Transfer/Reports.lean#L59) | [Firma](firmas/Transfer.md#audittransferplan_support) | [P C Q](axiomas.txt#L1373) |
| [`Audit.Transfer.member_value`](../Audit/Transfer/Reports.lean#L62) | [Firma](firmas/Transfer.md#audittransfermember_value) | [P C Q](axiomas.txt#L1374) |
| [`Audit.Transfer.equality_value`](../Audit/Transfer/Reports.lean#L66) | [Firma](firmas/Transfer.md#audittransferequality_value) | [P C Q](axiomas.txt#L1375) |
| [`Audit.Transfer.nearby_nonexplosion`](../Audit/Transfer/Reports.lean#L69) | [Firma](firmas/Transfer.md#audittransfernearby_nonexplosion) | [P C Q](axiomas.txt#L1376) |
| [`Audit.Transfer.nearby_genuinely_modal`](../Audit/Transfer/Reports.lean#L77) | [Firma](firmas/Transfer.md#audittransfernearby_genuinely_modal) | [P C Q](axiomas.txt#L1377) |
| [`Audit.Transfer.robust_spec`](../Audit/Transfer/Reports.lean#L93) | [Firma](firmas/Transfer.md#audittransferrobust_spec) | [P C Q](axiomas.txt#L1378) |
| [`Audit.Transfer.modal_erasure`](../Audit/Transfer/Reports.lean#L102) | [Firma](firmas/Transfer.md#audittransfermodal_erasure) | [P C Q](axiomas.txt#L1379) |
| [`Audit.Transfer.modal_erasure_iff`](../Audit/Transfer/Reports.lean#L108) | [Firma](firmas/Transfer.md#audittransfermodal_erasure_iff) | [P C Q](axiomas.txt#L1380) |
| [`Audit.Transfer.pointwise_is_weaker`](../Audit/Transfer/Reports.lean#L117) | [Firma](firmas/Transfer.md#audittransferpointwise_is_weaker) | [P C Q](axiomas.txt#L1381) |

## [Audit/Transfer/Robust.lean](../Audit/Transfer/Robust.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.robust_plan`](../Audit/Transfer/Robust.lean#L13) | [Firma](firmas/Transfer.md#audittransferrobust_plan) | [P C Q](axiomas.txt#L1382) |
| [`Audit.Transfer.robust_witness`](../Audit/Transfer/Robust.lean#L21) | [Firma](firmas/Transfer.md#audittransferrobust_witness) | [P C Q](axiomas.txt#L1383) |
| [`Audit.Transfer.pointwise_witness`](../Audit/Transfer/Robust.lean#L30) | [Firma](firmas/Transfer.md#audittransferpointwise_witness) | [P C Q](axiomas.txt#L1384) |
| [`Audit.Transfer.robust_finite`](../Audit/Transfer/Robust.lean#L38) | [Firma](firmas/Transfer.md#audittransferrobust_finite) | [P C Q](axiomas.txt#L1385) |
| [`Audit.Transfer.strict_order`](../Audit/Transfer/Robust.lean#L51) | [Firma](firmas/Transfer.md#audittransferstrict_order) | [P C Q](axiomas.txt#L1386) |
| [`Audit.Transfer.delete_finite`](../Audit/Transfer/Robust.lean#L63) | [Firma](firmas/Transfer.md#audittransferdelete_finite) | [P C Q](axiomas.txt#L1387) |
| [`Audit.Transfer.delete_table`](../Audit/Transfer/Robust.lean#L66) | [Firma](firmas/Transfer.md#audittransferdelete_table) | [P C Q](axiomas.txt#L1388) |
| [`Audit.Transfer.deletion_test`](../Audit/Transfer/Robust.lean#L70) | [Firma](firmas/Transfer.md#audittransferdeletion_test) | [P C Q](axiomas.txt#L1389) |
| [`Audit.Transfer.comparison_inclusion`](../Audit/Transfer/Robust.lean#L89) | [Firma](firmas/Transfer.md#audittransfercomparison_inclusion) | [P C Q](axiomas.txt#L1390) |
| [`Audit.Transfer.stable_inclusion`](../Audit/Transfer/Robust.lean#L97) | [Firma](firmas/Transfer.md#audittransferstable_inclusion) | [P C Q](axiomas.txt#L1391) |
| [`Audit.Transfer.uniform_comparison`](../Audit/Transfer/Robust.lean#L102) | [Firma](firmas/Transfer.md#audittransferuniform_comparison) | [P C Q](axiomas.txt#L1392) |
| [`Audit.Transfer.pointwise_A`](../Audit/Transfer/Robust.lean#L111) | [Firma](firmas/Transfer.md#audittransferpointwise_a) | [P C Q](axiomas.txt#L1393) |

## [Audit/Transfer/Substitute.lean](../Audit/Transfer/Substitute.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.pad_length`](../Audit/Transfer/Substitute.lean#L18) | [Firma](firmas/Transfer.md#audittransferpad_length) | [P C Q](axiomas.txt#L1394) |
| [`Audit.Transfer.can_pad`](../Audit/Transfer/Substitute.lean#L22) | [Firma](firmas/Transfer.md#audittransfercan_pad) | [P C Q](axiomas.txt#L1395) |
| [`Audit.Transfer.unpad_pad`](../Audit/Transfer/Substitute.lean#L27) | [Firma](firmas/Transfer.md#audittransferunpad_pad) | [P C](axiomas.txt#L1396) |
| [`Audit.Transfer.can_unpad`](../Audit/Transfer/Substitute.lean#L31) | [Firma](firmas/Transfer.md#audittransfercan_unpad) | [P C Q](axiomas.txt#L1397) |
| [`Audit.Transfer.long_paths`](../Audit/Transfer/Substitute.lean#L33) | [Firma](firmas/Transfer.md#audittransferlong_paths) | [P C Q](axiomas.txt#L1398) |
| [`Audit.Transfer.simulate_NTime`](../Audit/Transfer/Substitute.lean#L44) | [Firma](firmas/Transfer.md#audittransfersimulate_ntime) | [P C Q](axiomas.txt#L1399) |
| [`Audit.Transfer.substitute_NP`](../Audit/Transfer/Substitute.lean#L59) | [Firma](firmas/Transfer.md#audittransfersubstitute_np) | [P C Q](axiomas.txt#L1400) |
| [`Audit.Transfer.oracle_NP_eq`](../Audit/Transfer/Substitute.lean#L63) | [Firma](firmas/Transfer.md#audittransferoracle_np_eq) | [P C Q](axiomas.txt#L1401) |
| [`Audit.Transfer.SameClasses.refl`](../Audit/Transfer/Substitute.lean#L74) | [Firma](firmas/Transfer.md#audittransfersameclassesrefl) | [P C](axiomas.txt#L1402) |
| [`Audit.Transfer.SameClasses.symm`](../Audit/Transfer/Substitute.lean#L76) | [Firma](firmas/Transfer.md#audittransfersameclassessymm) | [P C](axiomas.txt#L1403) |
| [`Audit.Transfer.SameClasses.trans`](../Audit/Transfer/Substitute.lean#L79) | [Firma](firmas/Transfer.md#audittransfersameclassestrans) | [P C](axiomas.txt#L1404) |
| [`Audit.Transfer.sameClasses_iff`](../Audit/Transfer/Substitute.lean#L83) | [Firma](firmas/Transfer.md#audittransfersameclasses_iff) | [P C Q](axiomas.txt#L1405) |
| [`Audit.Transfer.same_zero_iff`](../Audit/Transfer/Substitute.lean#L94) | [Firma](firmas/Transfer.md#audittransfersame_zero_iff) | [P C Q](axiomas.txt#L1406) |

## [Audit/Transfer/Transcript.lean](../Audit/Transfer/Transcript.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.Transcript.play_first`](../Audit/Transfer/Transcript.lean#L38) | [Firma](firmas/Transfer.md#audittransfertranscriptplay_first) | [P C](axiomas.txt#L1407) |
| [`Audit.Transfer.Transcript.valid_step`](../Audit/Transfer/Transcript.lean#L44) | [Firma](firmas/Transfer.md#audittransfertranscriptvalid_step) | [P C Q](axiomas.txt#L1408) |
| [`Audit.Transfer.Transcript.sound`](../Audit/Transfer/Transcript.lean#L50) | [Firma](firmas/Transfer.md#audittransfertranscriptsound) | [P C Q](axiomas.txt#L1409) |
| [`Audit.Transfer.Transcript.block_bound`](../Audit/Transfer/Transcript.lean#L68) | [Firma](firmas/Transfer.md#audittransfertranscriptblock_bound) | [P C Q](axiomas.txt#L1410) |
| [`Audit.Transfer.Transcript.tick_good`](../Audit/Transfer/Transcript.lean#L73) | [Firma](firmas/Transfer.md#audittransfertranscripttick_good) | [P C Q](axiomas.txt#L1411) |
| [`Audit.Transfer.Transcript.complete`](../Audit/Transfer/Transcript.lean#L83) | [Firma](firmas/Transfer.md#audittransfertranscriptcomplete) | [P C Q](axiomas.txt#L1412) |

## [Audit/Transfer/Witness.lean](../Audit/Transfer/Witness.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Transfer.solves_p`](../Audit/Transfer/Witness.lean#L38) | [Firma](firmas/Transfer.md#audittransfersolves_p) | [P C](axiomas.txt#L1413) |
| [`Audit.Transfer.solves_np`](../Audit/Transfer/Witness.lean#L39) | [Firma](firmas/Transfer.md#audittransfersolves_np) | [P C](axiomas.txt#L1414) |
| [`Audit.Transfer.solves_pspace`](../Audit/Transfer/Witness.lean#L40) | [Firma](firmas/Transfer.md#audittransfersolves_pspace) | [P C](axiomas.txt#L1415) |
| [`Audit.Transfer.membership`](../Audit/Transfer/Witness.lean#L42) | [Firma](firmas/Transfer.md#audittransfermembership) | [P C](axiomas.txt#L1416) |
| [`Audit.Transfer.Checks.transfer`](../Audit/Transfer/Witness.lean#L51) | [Firma](firmas/Transfer.md#audittransfercheckstransfer) | [P C Q](axiomas.txt#L1417) |
| [`Audit.Transfer.local_check`](../Audit/Transfer/Witness.lean#L63) | [Firma](firmas/Transfer.md#audittransferlocal_check) | [P C Q](axiomas.txt#L1418) |
| [`Audit.Transfer.check_near`](../Audit/Transfer/Witness.lean#L69) | [Firma](firmas/Transfer.md#audittransfercheck_near) | [P C Q](axiomas.txt#L1419) |
| [`Audit.Transfer.solves_near`](../Audit/Transfer/Witness.lean#L77) | [Firma](firmas/Transfer.md#audittransfersolves_near) | [P C Q](axiomas.txt#L1420) |
| [`Audit.Transfer.fixed_limit`](../Audit/Transfer/Witness.lean#L83) | [Firma](firmas/Transfer.md#audittransferfixed_limit) | [P C Q](axiomas.txt#L1421) |
| [`Audit.Transfer.inputwise_limit`](../Audit/Transfer/Witness.lean#L88) | [Firma](firmas/Transfer.md#audittransferinputwise_limit) | [P C Q](axiomas.txt#L1422) |
| [`Audit.Transfer.erase_pure`](../Audit/Transfer/Witness.lean#L94) | [Firma](firmas/Transfer.md#audittransfererase_pure) | [P C Q](axiomas.txt#L1423) |
| [`Audit.Transfer.erase_correct`](../Audit/Transfer/Witness.lean#L96) | [Firma](firmas/Transfer.md#audittransfererase_correct) | [P C Q](axiomas.txt#L1424) |
| [`Audit.Transfer.pure_witness`](../Audit/Transfer/Witness.lean#L100) | [Firma](firmas/Transfer.md#audittransferpure_witness) | [P C Q](axiomas.txt#L1425) |
| [`Audit.Transfer.zero_limit`](../Audit/Transfer/Witness.lean#L107) | [Firma](firmas/Transfer.md#audittransferzero_limit) | [P C Q](axiomas.txt#L1426) |
| [`Audit.Transfer.uniform_iff`](../Audit/Transfer/Witness.lean#L112) | [Firma](firmas/Transfer.md#audittransferuniform_iff) | [P C Q](axiomas.txt#L1427) |
| [`Audit.Transfer.intersection_iff`](../Audit/Transfer/Witness.lean#L121) | [Firma](firmas/Transfer.md#audittransferintersection_iff) | [P C Q](axiomas.txt#L1428) |

## [Audit/Universal/Change.lean](../Audit/Universal/Change.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Universal.pack_injective`](../Audit/Universal/Change.lean#L11) | [Firma](firmas/Universal.md#audituniversalpack_injective) | [P C](axiomas.txt#L1429) |
| [`Audit.Universal.config_injective`](../Audit/Universal/Change.lean#L19) | [Firma](firmas/Universal.md#audituniversalconfig_injective) | [P C](axiomas.txt#L1430) |
| [`Audit.Universal.result_config`](../Audit/Universal/Change.lean#L36) | [Firma](firmas/Universal.md#audituniversalresult_config) | [P C](axiomas.txt#L1431) |
| [`Audit.Universal.can_resultBit`](../Audit/Universal/Change.lean#L42) | [Firma](firmas/Universal.md#audituniversalcan_resultbit) | [P C Q](axiomas.txt#L1432) |
| [`Audit.Universal.can_probe`](../Audit/Universal/Change.lean#L47) | [Firma](firmas/Universal.md#audituniversalcan_probe) | [P C Q](axiomas.txt#L1433) |
| [`Audit.Universal.Simulates.unique`](../Audit/Universal/Change.lean#L54) | [Firma](firmas/Universal.md#audituniversalsimulatesunique) | [P C Q](axiomas.txt#L1434) |
| [`Audit.Universal.Simulates.needs`](../Audit/Universal/Change.lean#L59) | [Firma](firmas/Universal.md#audituniversalsimulatesneeds) | [P C Q](axiomas.txt#L1435) |
| [`Audit.Universal.Simulates.change`](../Audit/Universal/Change.lean#L70) | [Firma](firmas/Universal.md#audituniversalsimulateschange) | [P C Q](axiomas.txt#L1436) |
| [`Audit.Universal.simulator_iff`](../Audit/Universal/Change.lean#L81) | [Firma](firmas/Universal.md#audituniversalsimulator_iff) | [P C Q](axiomas.txt#L1437) |
| [`Audit.Universal.Simulates.erase`](../Audit/Universal/Change.lean#L90) | [Firma](firmas/Universal.md#audituniversalsimulateserase) | [P C](axiomas.txt#L1438) |
| [`Audit.Universal.query_free_iff`](../Audit/Universal/Change.lean#L95) | [Firma](firmas/Universal.md#audituniversalquery_free_iff) | [P C Q](axiomas.txt#L1439) |
| [`Audit.Universal.simulator_A_iff`](../Audit/Universal/Change.lean#L104) | [Firma](firmas/Universal.md#audituniversalsimulator_a_iff) | [P C Q](axiomas.txt#L1440) |
| [`Audit.Universal.fixed_simulator_iff`](../Audit/Universal/Change.lean#L108) | [Firma](firmas/Universal.md#audituniversalfixed_simulator_iff) | [P C Q](axiomas.txt#L1441) |
| [`Audit.Universal.shared_simulation_opposite_classes`](../Audit/Universal/Change.lean#L114) | [Firma](firmas/Universal.md#audituniversalshared_simulation_opposite_classes) | [P C Q](axiomas.txt#L1442) |

## [Audit/Universal/Encoding.lean](../Audit/Universal/Encoding.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Universal.instr_row`](../Audit/Universal/Encoding.lean#L38) | [Firma](firmas/Universal.md#audituniversalinstr_row) | [∅](axiomas.txt#L1443) |
| [`Audit.Universal.width_program`](../Audit/Universal/Encoding.lean#L46) | [Firma](firmas/Universal.md#audituniversalwidth_program) | [∅](axiomas.txt#L1444) |
| [`Audit.Universal.code_bound`](../Audit/Universal/Encoding.lean#L48) | [Firma](firmas/Universal.md#audituniversalcode_bound) | [P C Q](axiomas.txt#L1445) |
| [`Audit.Universal.first_pack`](../Audit/Universal/Encoding.lean#L61) | [Firma](firmas/Universal.md#audituniversalfirst_pack) | [P C](axiomas.txt#L1446) |
| [`Audit.Universal.rest_pack`](../Audit/Universal/Encoding.lean#L64) | [Firma](firmas/Universal.md#audituniversalrest_pack) | [P C](axiomas.txt#L1447) |
| [`Audit.Universal.rest_length`](../Audit/Universal/Encoding.lean#L68) | [Firma](firmas/Universal.md#audituniversalrest_length) | [P C Q](axiomas.txt#L1448) |
| [`Audit.Universal.read_row`](../Audit/Universal/Encoding.lean#L88) | [Firma](firmas/Universal.md#audituniversalread_row) | [P C](axiomas.txt#L1449) |
| [`Audit.Universal.pack_nonempty`](../Audit/Universal/Encoding.lean#L101) | [Firma](firmas/Universal.md#audituniversalpack_nonempty) | [∅](axiomas.txt#L1450) |
| [`Audit.Universal.read_code`](../Audit/Universal/Encoding.lean#L103) | [Firma](firmas/Universal.md#audituniversalread_code) | [P C](axiomas.txt#L1451) |
| [`Audit.Universal.decode_code`](../Audit/Universal/Encoding.lean#L116) | [Firma](firmas/Universal.md#audituniversaldecode_code) | [P C Q](axiomas.txt#L1452) |
| [`Audit.Universal.code_injective`](../Audit/Universal/Encoding.lean#L119) | [Firma](firmas/Universal.md#audituniversalcode_injective) | [P C Q](axiomas.txt#L1453) |
| [`Audit.Universal.scan_length`](../Audit/Universal/Encoding.lean#L127) | [Firma](firmas/Universal.md#audituniversalscan_length) | [P C Q](axiomas.txt#L1454) |
| [`Audit.Universal.scan_succ`](../Audit/Universal/Encoding.lean#L132) | [Firma](firmas/Universal.md#audituniversalscan_succ) | [P C](axiomas.txt#L1455) |
| [`Audit.Universal.scan_code`](../Audit/Universal/Encoding.lean#L137) | [Firma](firmas/Universal.md#audituniversalscan_code) | [P C](axiomas.txt#L1456) |
| [`Audit.Universal.lookup_code`](../Audit/Universal/Encoding.lean#L150) | [Firma](firmas/Universal.md#audituniversallookup_code) | [P C](axiomas.txt#L1457) |

## [Audit/Universal/Erase.lean](../Audit/Universal/Erase.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Universal.size_pure`](../Audit/Universal/Erase.lean#L19) | [Firma](firmas/Universal.md#audituniversalsize_pure) | [P C](axiomas.txt#L1458) |
| [`Audit.Universal.addr_pure`](../Audit/Universal/Erase.lean#L25) | [Firma](firmas/Universal.md#audituniversaladdr_pure) | [P C Q](axiomas.txt#L1459) |
| [`Audit.Universal.test0_instr`](../Audit/Universal/Erase.lean#L30) | [Firma](firmas/Universal.md#audituniversaltest0_instr) | [P C](axiomas.txt#L1460) |
| [`Audit.Universal.emit_pure`](../Audit/Universal/Erase.lean#L33) | [Firma](firmas/Universal.md#audituniversalemit_pure) | [P C Q](axiomas.txt#L1461) |
| [`Audit.Universal.isolate_at`](../Audit/Universal/Erase.lean#L46) | [Firma](firmas/Universal.md#audituniversalisolate_at) | [P C](axiomas.txt#L1462) |
| [`Audit.Universal.isolate_else`](../Audit/Universal/Erase.lean#L50) | [Firma](firmas/Universal.md#audituniversalisolate_else) | [P C Q](axiomas.txt#L1463) |
| [`Audit.Universal.isolate_prefix`](../Audit/Universal/Erase.lean#L60) | [Firma](firmas/Universal.md#audituniversalisolate_prefix) | [P C Q](axiomas.txt#L1464) |
| [`Audit.Universal.isolate_run`](../Audit/Universal/Erase.lean#L101) | [Firma](firmas/Universal.md#audituniversalisolate_run) | [P C Q](axiomas.txt#L1465) |
| [`Audit.Universal.pure_exec`](../Audit/Universal/Erase.lean#L107) | [Firma](firmas/Universal.md#audituniversalpure_exec) | [P C Q](axiomas.txt#L1466) |

## [Audit/Universal/Read.lean](../Audit/Universal/Read.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Universal.can_first`](../Audit/Universal/Read.lean#L9) | [Firma](firmas/Universal.md#audituniversalcan_first) | [P C Q](axiomas.txt#L1467) |
| [`Audit.Universal.can_rest`](../Audit/Universal/Read.lean#L10) | [Firma](firmas/Universal.md#audituniversalcan_rest) | [P C Q](axiomas.txt#L1468) |
| [`Audit.Universal.can_readRow`](../Audit/Universal/Read.lean#L12) | [Firma](firmas/Universal.md#audituniversalcan_readrow) | [P C Q](axiomas.txt#L1469) |
| [`Audit.Universal.can_scan`](../Audit/Universal/Read.lean#L20) | [Firma](firmas/Universal.md#audituniversalcan_scan) | [P C Q](axiomas.txt#L1470) |
| [`Audit.Universal.can_lookup`](../Audit/Universal/Read.lean#L25) | [Firma](firmas/Universal.md#audituniversalcan_lookup) | [P C Q](axiomas.txt#L1471) |
| [`Audit.Universal.can_needs`](../Audit/Universal/Read.lean#L39) | [Firma](firmas/Universal.md#audituniversalcan_needs) | [P C Q](axiomas.txt#L1472) |
| [`Audit.Universal.uniform_request`](../Audit/Universal/Read.lean#L43) | [Firma](firmas/Universal.md#audituniversaluniform_request) | [P C Q](axiomas.txt#L1473) |
| [`Audit.Universal.needs_spec`](../Audit/Universal/Read.lean#L46) | [Firma](firmas/Universal.md#audituniversalneeds_spec) | [P C](axiomas.txt#L1474) |
| [`Audit.Universal.can_update`](../Audit/Universal/Read.lean#L71) | [Firma](firmas/Universal.md#audituniversalcan_update) | [P C Q](axiomas.txt#L1475) |
| [`Audit.Universal.uniform_dispatch`](../Audit/Universal/Read.lean#L94) | [Firma](firmas/Universal.md#audituniversaluniform_dispatch) | [P C Q](axiomas.txt#L1476) |
| [`Audit.Universal.dispatch_step`](../Audit/Universal/Read.lean#L97) | [Firma](firmas/Universal.md#audituniversaldispatch_step) | [P C](axiomas.txt#L1477) |

## [Audit/Universal/Run.lean](../Audit/Universal/Run.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Universal.can_instruction`](../Audit/Universal/Run.lean#L21) | [Firma](firmas/Universal.md#audituniversalcan_instruction) | [P C Q](axiomas.txt#L1478) |
| [`Audit.Universal.uniform_tick`](../Audit/Universal/Run.lean#L25) | [Firma](firmas/Universal.md#audituniversaluniform_tick) | [P C Q](axiomas.txt#L1479) |
| [`Audit.Universal.snapshot_step`](../Audit/Universal/Run.lean#L27) | [Firma](firmas/Universal.md#audituniversalsnapshot_step) | [P C Q](axiomas.txt#L1480) |
| [`Audit.Universal.snapshot_width`](../Audit/Universal/Run.lean#L33) | [Firma](firmas/Universal.md#audituniversalsnapshot_width) | [P C Q](axiomas.txt#L1481) |
| [`Audit.Universal.can_init`](../Audit/Universal/Run.lean#L47) | [Firma](firmas/Universal.md#audituniversalcan_init) | [P C Q](axiomas.txt#L1482) |
| [`Audit.Universal.uniform_advance`](../Audit/Universal/Run.lean#L50) | [Firma](firmas/Universal.md#audituniversaluniform_advance) | [P C Q](axiomas.txt#L1483) |
| [`Audit.Universal.uniform_finish`](../Audit/Universal/Run.lean#L56) | [Firma](firmas/Universal.md#audituniversaluniform_finish) | [P C Q](axiomas.txt#L1484) |
| [`Audit.Universal.uniform_snapshot`](../Audit/Universal/Run.lean#L68) | [Firma](firmas/Universal.md#audituniversaluniform_snapshot) | [P C Q](axiomas.txt#L1485) |
| [`Audit.Universal.realize`](../Audit/Universal/Run.lean#L73) | [Firma](firmas/Universal.md#audituniversalrealize) | [P C Q](axiomas.txt#L1486) |
| [`Audit.Universal.transducer`](../Audit/Universal/Run.lean#L101) | [Firma](firmas/Universal.md#audituniversaltransducer) | [P C Q](axiomas.txt#L1487) |
| [`Audit.Universal.input_size`](../Audit/Universal/Run.lean#L112) | [Firma](firmas/Universal.md#audituniversalinput_size) | [P C Q](axiomas.txt#L1488) |
| [`Audit.Universal.universal_simulator`](../Audit/Universal/Run.lean#L123) | [Firma](firmas/Universal.md#audituniversaluniversal_simulator) | [P C Q](axiomas.txt#L1489) |

## [Audit/Universal/Uniform.lean](../Audit/Universal/Uniform.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Universal.lift`](../Audit/Universal/Uniform.lean#L16) | [Firma](firmas/Universal.md#audituniversallift) | [P C Q](axiomas.txt#L1490) |
| [`Audit.Universal.query`](../Audit/Universal/Uniform.lean#L20) | [Firma](firmas/Universal.md#audituniversalquery) | [P C Q](axiomas.txt#L1491) |
| [`Audit.Universal.Uniform.comp`](../Audit/Universal/Uniform.lean#L28) | [Firma](firmas/Universal.md#audituniversaluniformcomp) | [P C Q](axiomas.txt#L1492) |
| [`Audit.Universal.Uniform.map`](../Audit/Universal/Uniform.lean#L35) | [Firma](firmas/Universal.md#audituniversaluniformmap) | [P C Q](axiomas.txt#L1493) |
| [`Audit.Universal.Uniform.pre`](../Audit/Universal/Uniform.lean#L39) | [Firma](firmas/Universal.md#audituniversaluniformpre) | [P C Q](axiomas.txt#L1494) |
| [`Audit.Universal.Uniform.pair`](../Audit/Universal/Uniform.lean#L43) | [Firma](firmas/Universal.md#audituniversaluniformpair) | [P C Q](axiomas.txt#L1495) |
| [`Audit.Universal.select`](../Audit/Universal/Uniform.lean#L60) | [Firma](firmas/Universal.md#audituniversalselect) | [P C Q](axiomas.txt#L1496) |
| [`Audit.Universal.conditional`](../Audit/Universal/Uniform.lean#L76) | [Firma](firmas/Universal.md#audituniversalconditional) | [P C Q](axiomas.txt#L1497) |
| [`Audit.Universal.iterate`](../Audit/Universal/Uniform.lean#L81) | [Firma](firmas/Universal.md#audituniversaliterate) | [P C Q](axiomas.txt#L1498) |

## [Audit/Verdict.lean](../Audit/Verdict.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Verdict.modal_audit`](../Audit/Verdict.lean#L24) | [Firma](firmas/General.md#auditverdictmodal_audit) | [P C Q](axiomas.txt#L1499) |
| [`Audit.Verdict.consistent_premises`](../Audit/Verdict.lean#L39) | [Firma](firmas/General.md#auditverdictconsistent_premises) | [P C Q](axiomas.txt#L1500) |
| [`Audit.Verdict.existential_audit`](../Audit/Verdict.lean#L48) | [Firma](firmas/General.md#auditverdictexistential_audit) | [P C Q](axiomas.txt#L1501) |
| [`Audit.Verdict.designation_is_not_a_decider`](../Audit/Verdict.lean#L59) | [Firma](firmas/General.md#auditverdictdesignation_is_not_a_decider) | [P C Q](axiomas.txt#L1502) |
| [`Audit.Verdict.inference`](../Audit/Verdict.lean#L67) | [Firma](firmas/General.md#auditverdictinference) | [P C Q](axiomas.txt#L1503) |
| [`Audit.Verdict.modal_respects_classical`](../Audit/Verdict.lean#L81) | [Firma](firmas/General.md#auditverdictmodal_respects_classical) | [∅](axiomas.txt#L1504) |
| [`Audit.Verdict.bivalent_obstruction`](../Audit/Verdict.lean#L84) | [Firma](firmas/General.md#auditverdictbivalent_obstruction) | [P C Q](axiomas.txt#L1505) |
| [`Audit.Verdict.implementation_iff_sat`](../Audit/Verdict.lean#L95) | [Firma](firmas/General.md#auditverdictimplementation_iff_sat) | [P C Q](axiomas.txt#L1506) |
| [`Audit.Verdict.implementation_iff_np`](../Audit/Verdict.lean#L111) | [Firma](firmas/General.md#auditverdictimplementation_iff_np) | [P C Q](axiomas.txt#L1507) |
| [`Audit.Verdict.oracle_algorithm`](../Audit/Verdict.lean#L116) | [Firma](firmas/General.md#auditverdictoracle_algorithm) | [P C Q](axiomas.txt#L1508) |
| [`Audit.Verdict.class_invariance_iff`](../Audit/Verdict.lean#L123) | [Firma](firmas/General.md#auditverdictclass_invariance_iff) | [P C Q](axiomas.txt#L1509) |
| [`Audit.Verdict.open_obligations`](../Audit/Verdict.lean#L134) | [Firma](firmas/General.md#auditverdictopen_obligations) | [P C Q](axiomas.txt#L1510) |
| [`Audit.Verdict.relativized_results`](../Audit/Verdict.lean#L144) | [Firma](firmas/General.md#auditverdictrelativized_results) | [P C Q](axiomas.txt#L1511) |

## Declaraciones complementarias de [Audit/Arbitrary.lean](../Audit/Arbitrary.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Arbitrary.Reading.equality`](../Audit/Arbitrary.lean#L33) | [Firma](firmas/Complementos.md#auditarbitraryreadingequality) | [P C Q](axiomas.txt#L1512) |
| [`Audit.Arbitrary.Reading.objection`](../Audit/Arbitrary.lean#L34) | [Firma](firmas/Complementos.md#auditarbitraryreadingobjection) | [P C Q](axiomas.txt#L1513) |
| [`Audit.Arbitrary.Reading.project`](../Audit/Arbitrary.lean#L35) | [Firma](firmas/Complementos.md#auditarbitraryreadingproject) | [P C Q](axiomas.txt#L1514) |
| [`Audit.Arbitrary.Reading.correct`](../Audit/Arbitrary.lean#L36) | [Firma](firmas/Complementos.md#auditarbitraryreadingcorrect) | [P C Q](axiomas.txt#L1515) |

## Declaraciones complementarias de [Audit/Compiler/Bounds.lean](../Audit/Compiler/Bounds.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Compiler.Bound.mono`](../Audit/Compiler/Bounds.lean#L41) | [Firma](firmas/Complementos.md#auditcompilerboundmono) | [∅](axiomas.txt#L1516) |
| [`Audit.Compiler.Bound.poly`](../Audit/Compiler/Bounds.lean#L42) | [Firma](firmas/Complementos.md#auditcompilerboundpoly) | [∅](axiomas.txt#L1517) |

## Declaraciones complementarias de [Audit/Modal/Systems.lean](../Audit/Modal/Systems.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Modal.Tarski.assumption`](../Audit/Modal/Systems.lean#L22) | [Firma](firmas/Complementos.md#auditmodaltarskiassumption) | [∅](axiomas.txt#L1518) |
| [`Audit.Modal.Tarski.weakening`](../Audit/Modal/Systems.lean#L23) | [Firma](firmas/Complementos.md#auditmodaltarskiweakening) | [∅](axiomas.txt#L1519) |
| [`Audit.Modal.Tarski.cut`](../Audit/Modal/Systems.lean#L24) | [Firma](firmas/Complementos.md#auditmodaltarskicut) | [∅](axiomas.txt#L1520) |
| [`Audit.Modal.System.consequence`](../Audit/Modal/Systems.lean#L28) | [Firma](firmas/Complementos.md#auditmodalsystemconsequence) | [∅](axiomas.txt#L1521) |
| [`Audit.Modal.System.substitution`](../Audit/Modal/Systems.lean#L29) | [Firma](firmas/Complementos.md#auditmodalsystemsubstitution) | [∅](axiomas.txt#L1522) |
| [`Audit.Modal.System.extension`](../Audit/Modal/Systems.lean#L30) | [Firma](firmas/Complementos.md#auditmodalsystemextension) | [∅](axiomas.txt#L1523) |
| [`Audit.Modal.System.nonexplosive`](../Audit/Modal/Systems.lean#L31) | [Firma](firmas/Complementos.md#auditmodalsystemnonexplosive) | [∅](axiomas.txt#L1524) |

## Declaraciones complementarias de [Audit/Reduction/Method.lean](../Audit/Reduction/Method.lean)

| Teorema | Alcance | Axiomas |
| --- | --- | --- |
| [`Audit.Reduction.CommonFacts.representation`](../Audit/Reduction/Method.lean#L16) | [Firma](firmas/Complementos.md#auditreductioncommonfactsrepresentation) | [P C](axiomas.txt#L1525) |
| [`Audit.Reduction.CommonFacts.enumeration`](../Audit/Reduction/Method.lean#L17) | [Firma](firmas/Complementos.md#auditreductioncommonfactsenumeration) | [P C](axiomas.txt#L1526) |
| [`Audit.Reduction.CommonFacts.query`](../Audit/Reduction/Method.lean#L18) | [Firma](firmas/Complementos.md#auditreductioncommonfactsquery) | [P C](axiomas.txt#L1527) |
| [`Audit.Reduction.CommonFacts.simulation`](../Audit/Reduction/Method.lean#L19) | [Firma](firmas/Complementos.md#auditreductioncommonfactssimulation) | [P C](axiomas.txt#L1528) |
| [`Audit.Reduction.CommonFacts.lower`](../Audit/Reduction/Method.lean#L20) | [Firma](firmas/Complementos.md#auditreductioncommonfactslower) | [P C](axiomas.txt#L1529) |
| [`Audit.Reduction.CommonFacts.upper`](../Audit/Reduction/Method.lean#L21) | [Firma](firmas/Complementos.md#auditreductioncommonfactsupper) | [P C](axiomas.txt#L1530) |
| [`Audit.Reduction.CommonFacts.guess`](../Audit/Reduction/Method.lean#L22) | [Firma](firmas/Complementos.md#auditreductioncommonfactsguess) | [P C](axiomas.txt#L1531) |
| [`Audit.Reduction.unary_change.zero_unary_false`](../Audit/Reduction/Method.lean#L86) | [Firma](firmas/Complementos.md#auditreductionunary_changezero_unary_false) | [P Q](axiomas.txt#L1532) |

## [Audit/Arbitrary/Atomic.lean](../Audit/Arbitrary/Atomic.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Matches.table`](../Audit/Arbitrary/Atomic.lean#L34) | [Signature](firmas/Arbitrary.md#auditarbitrarymatchestable) | [∅](axiomas.txt#L1533) |
| [`Audit.Arbitrary.sample_covers`](../Audit/Arbitrary/Atomic.lean#L41) | [Signature](firmas/Arbitrary.md#auditarbitrarysample_covers) | [P C Q](axiomas.txt#L1534) |
| [`Audit.Arbitrary.collection_admits`](../Audit/Arbitrary/Atomic.lean#L53) | [Signature](firmas/Arbitrary.md#auditarbitrarycollection_admits) | [P C Q](axiomas.txt#L1535) |
| [`Audit.Arbitrary.collection_spectra`](../Audit/Arbitrary/Atomic.lean#L77) | [Signature](firmas/Arbitrary.md#auditarbitrarycollection_spectra) | [P C Q](axiomas.txt#L1536) |
| [`Audit.Arbitrary.collection_modal`](../Audit/Arbitrary/Atomic.lean#L92) | [Signature](firmas/Arbitrary.md#auditarbitrarycollection_modal) | [Q](axiomas.txt#L1537) |
| [`Audit.Arbitrary.respects_id`](../Audit/Arbitrary/Atomic.lean#L103) | [Signature](firmas/Arbitrary.md#auditarbitraryrespects_id) | [P](axiomas.txt#L1538) |
| [`Audit.Arbitrary.respects_all`](../Audit/Arbitrary/Atomic.lean#L107) | [Signature](firmas/Arbitrary.md#auditarbitraryrespects_all) | [P](axiomas.txt#L1539) |
| [`Audit.Arbitrary.collection_substitution`](../Audit/Arbitrary/Atomic.lean#L125) | [Signature](firmas/Arbitrary.md#auditarbitrarycollection_substitution) | [P Q](axiomas.txt#L1540) |
| [`Audit.Arbitrary.unrestricted_iff`](../Audit/Arbitrary/Atomic.lean#L151) | [Signature](firmas/Arbitrary.md#auditarbitraryunrestricted_iff) | [P C Q](axiomas.txt#L1541) |
| [`Audit.Arbitrary.atomic_iff`](../Audit/Arbitrary/Atomic.lean#L162) | [Signature](firmas/Arbitrary.md#auditarbitraryatomic_iff) | [P C Q](axiomas.txt#L1542) |

## [Audit/Arbitrary/Calculi.lean](../Audit/Arbitrary/Calculi.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Transport.trans_incoming`](../Audit/Arbitrary/Calculi.lean#L23) | [Signature](firmas/Arbitrary.md#auditarbitrarytransporttrans_incoming) | [∅](axiomas.txt#L1543) |
| [`Audit.Arbitrary.Transport.trans_outward`](../Audit/Arbitrary/Calculi.lean#L28) | [Signature](firmas/Arbitrary.md#auditarbitrarytransporttrans_outward) | [∅](axiomas.txt#L1544) |
| [`Audit.Arbitrary.Transport.trans_identified`](../Audit/Arbitrary/Calculi.lean#L33) | [Signature](firmas/Arbitrary.md#auditarbitrarytransporttrans_identified) | [∅](axiomas.txt#L1545) |
| [`Audit.Arbitrary.Transport.fill_common`](../Audit/Arbitrary/Calculi.lean#L39) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportfill_common) | [∅](axiomas.txt#L1546) |
| [`Audit.Arbitrary.Transport.named_incoming`](../Audit/Arbitrary/Calculi.lean#L47) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportnamed_incoming) | [P Q](axiomas.txt#L1547) |
| [`Audit.Arbitrary.Transport.fill_reports`](../Audit/Arbitrary/Calculi.lean#L52) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportfill_reports) | [P Q](axiomas.txt#L1548) |
| [`Audit.Arbitrary.Transport.fill_inbox`](../Audit/Arbitrary/Calculi.lean#L56) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportfill_inbox) | [P Q](axiomas.txt#L1549) |
| [`Audit.Arbitrary.Transport.reports_exact`](../Audit/Arbitrary/Calculi.lean#L59) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportreports_exact) | [P C Q](axiomas.txt#L1550) |
| [`Audit.Arbitrary.Transport.inbox_exact`](../Audit/Arbitrary/Calculi.lean#L63) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportinbox_exact) | [P C Q](axiomas.txt#L1551) |
| [`Audit.Arbitrary.Transport.denial_exact`](../Audit/Arbitrary/Calculi.lean#L67) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportdenial_exact) | [P C Q](axiomas.txt#L1552) |
| [`Audit.Arbitrary.Transport.identified_exact`](../Audit/Arbitrary/Calculi.lean#L79) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportidentified_exact) | [P C Q](axiomas.txt#L1553) |
| [`Audit.Arbitrary.Transport.global_exact`](../Audit/Arbitrary/Calculi.lean#L99) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportglobal_exact) | [P C Q](axiomas.txt#L1554) |
| [`Audit.Arbitrary.Transport.pool_exact`](../Audit/Arbitrary/Calculi.lean#L118) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportpool_exact) | [P Q](axiomas.txt#L1555) |
| [`Audit.Arbitrary.Transport.base_exact`](../Audit/Arbitrary/Calculi.lean#L133) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportbase_exact) | [P Q](axiomas.txt#L1556) |
| [`Audit.Arbitrary.Transport.inbox_rows`](../Audit/Arbitrary/Calculi.lean#L144) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportinbox_rows) | [P C Q](axiomas.txt#L1557) |
| [`Audit.Arbitrary.Transport.inbox_system`](../Audit/Arbitrary/Calculi.lean#L148) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportinbox_system) | [P C Q](axiomas.txt#L1558) |
| [`Audit.Arbitrary.Transport.literal_conservativity`](../Audit/Arbitrary/Calculi.lean#L154) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportliteral_conservativity) | [P C Q](axiomas.txt#L1559) |
| [`Audit.Arbitrary.Transport.disjunction_separates`](../Audit/Arbitrary/Calculi.lean#L169) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportdisjunction_separates) | [P C Q](axiomas.txt#L1560) |

## [Audit/Arbitrary/Catalog.lean](../Audit/Arbitrary/Catalog.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Outputs.catalog_modal`](../Audit/Arbitrary/Catalog.lean#L35) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_modal) | [Q](axiomas.txt#L1561) |
| [`Audit.Arbitrary.Outputs.catalog_substitution`](../Audit/Arbitrary/Catalog.lean#L43) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_substitution) | [P Q](axiomas.txt#L1562) |
| [`Audit.Arbitrary.Outputs.catalog_forces`](../Audit/Arbitrary/Catalog.lean#L70) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_forces) | [∅](axiomas.txt#L1563) |
| [`Audit.Arbitrary.Outputs.catalog_outputs`](../Audit/Arbitrary/Catalog.lean#L79) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_outputs) | [Q](axiomas.txt#L1564) |
| [`Audit.Arbitrary.Outputs.separator_banned`](../Audit/Arbitrary/Catalog.lean#L112) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsseparator_banned) | [∅](axiomas.txt#L1565) |
| [`Audit.Arbitrary.Outputs.control_covers`](../Audit/Arbitrary/Catalog.lean#L115) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscontrol_covers) | [∅](axiomas.txt#L1566) |
| [`Audit.Arbitrary.Outputs.locate_entry`](../Audit/Arbitrary/Catalog.lean#L121) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputslocate_entry) | [P C Q](axiomas.txt#L1567) |
| [`Audit.Arbitrary.Outputs.catalog_weak`](../Audit/Arbitrary/Catalog.lean#L146) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_weak) | [P C Q](axiomas.txt#L1568) |
| [`Audit.Arbitrary.Outputs.catalog_strict`](../Audit/Arbitrary/Catalog.lean#L160) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_strict) | [P C Q](axiomas.txt#L1569) |
| [`Audit.Arbitrary.Outputs.catalog_admits`](../Audit/Arbitrary/Catalog.lean#L177) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_admits) | [P C Q](axiomas.txt#L1570) |
| [`Audit.Arbitrary.Outputs.catalog_fits`](../Audit/Arbitrary/Catalog.lean#L197) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscatalog_fits) | [P C Q](axiomas.txt#L1571) |
| [`Audit.Arbitrary.Outputs.exact_arbitrary_iff`](../Audit/Arbitrary/Catalog.lean#L210) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsexact_arbitrary_iff) | [P C Q](axiomas.txt#L1572) |
| [`Audit.Arbitrary.Outputs.exact_atomic_iff`](../Audit/Arbitrary/Catalog.lean#L218) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsexact_atomic_iff) | [P C Q](axiomas.txt#L1573) |

## [Audit/Arbitrary/Certification.lean](../Audit/Arbitrary/Certification.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.reads_iff`](../Audit/Arbitrary/Certification.lean#L49) | [Signature](firmas/Arbitrary.md#auditarbitraryreads_iff) | [P C Q](axiomas.txt#L1574) |
| [`Audit.Arbitrary.admits_iff`](../Audit/Arbitrary/Certification.lean#L69) | [Signature](firmas/Arbitrary.md#auditarbitraryadmits_iff) | [P C Q](axiomas.txt#L1575) |
| [`Audit.Arbitrary.Reads.contains`](../Audit/Arbitrary/Certification.lean#L73) | [Signature](firmas/Arbitrary.md#auditarbitraryreadscontains) | [P C Q](axiomas.txt#L1576) |
| [`Audit.Arbitrary.least_iff`](../Audit/Arbitrary/Certification.lean#L76) | [Signature](firmas/Arbitrary.md#auditarbitraryleast_iff) | [P C Q](axiomas.txt#L1577) |
| [`Audit.Arbitrary.Admits.weaken`](../Audit/Arbitrary/Certification.lean#L83) | [Signature](firmas/Arbitrary.md#auditarbitraryadmitsweaken) | [∅](axiomas.txt#L1578) |
| [`Audit.Arbitrary.certification_iff`](../Audit/Arbitrary/Certification.lean#L90) | [Signature](firmas/Arbitrary.md#auditarbitrarycertification_iff) | [P C Q](axiomas.txt#L1579) |
| [`Audit.Arbitrary.greatest_policy`](../Audit/Arbitrary/Certification.lean#L105) | [Signature](firmas/Arbitrary.md#auditarbitrarygreatest_policy) | [P C Q](axiomas.txt#L1580) |
| [`Audit.Arbitrary.joint_certification`](../Audit/Arbitrary/Certification.lean#L111) | [Signature](firmas/Arbitrary.md#auditarbitraryjoint_certification) | [P C Q](axiomas.txt#L1581) |
| [`Audit.Arbitrary.finite_test`](../Audit/Arbitrary/Certification.lean#L122) | [Signature](firmas/Arbitrary.md#auditarbitraryfinite_test) | [P C Q](axiomas.txt#L1582) |
| [`Audit.Arbitrary.permissive_iff`](../Audit/Arbitrary/Certification.lean#L134) | [Signature](firmas/Arbitrary.md#auditarbitrarypermissive_iff) | [P C Q](axiomas.txt#L1583) |
| [`Audit.Arbitrary.strict_iff`](../Audit/Arbitrary/Certification.lean#L138) | [Signature](firmas/Arbitrary.md#auditarbitrarystrict_iff) | [P C Q](axiomas.txt#L1584) |
| [`Audit.Arbitrary.positive_hull_iff`](../Audit/Arbitrary/Certification.lean#L144) | [Signature](firmas/Arbitrary.md#auditarbitrarypositive_hull_iff) | [P C Q](axiomas.txt#L1585) |
| [`Audit.Arbitrary.negative_hull_iff`](../Audit/Arbitrary/Certification.lean#L159) | [Signature](firmas/Arbitrary.md#auditarbitrarynegative_hull_iff) | [P C Q](axiomas.txt#L1586) |

## [Audit/Arbitrary/Closure.lean](../Audit/Arbitrary/Closure.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.hull_closed`](../Audit/Arbitrary/Closure.lean#L36) | [Signature](firmas/Arbitrary.md#auditarbitraryhull_closed) | [∅](axiomas.txt#L1587) |
| [`Audit.Arbitrary.Closed.contains`](../Audit/Arbitrary/Closure.lean#L39) | [Signature](firmas/Arbitrary.md#auditarbitraryclosedcontains) | [∅](axiomas.txt#L1588) |
| [`Audit.Arbitrary.hull_iff`](../Audit/Arbitrary/Closure.lean#L47) | [Signature](firmas/Arbitrary.md#auditarbitraryhull_iff) | [∅](axiomas.txt#L1589) |
| [`Audit.Arbitrary.Hull.bind`](../Audit/Arbitrary/Closure.lean#L52) | [Signature](firmas/Arbitrary.md#auditarbitraryhullbind) | [∅](axiomas.txt#L1590) |
| [`Audit.Arbitrary.Hull.mono`](../Audit/Arbitrary/Closure.lean#L55) | [Signature](firmas/Arbitrary.md#auditarbitraryhullmono) | [∅](axiomas.txt#L1591) |
| [`Audit.Arbitrary.hull_idempotent`](../Audit/Arbitrary/Closure.lean#L58) | [Signature](firmas/Arbitrary.md#auditarbitraryhull_idempotent) | [∅](axiomas.txt#L1592) |
| [`Audit.Arbitrary.closed_intersection`](../Audit/Arbitrary/Closure.lean#L63) | [Signature](firmas/Arbitrary.md#auditarbitraryclosed_intersection) | [∅](axiomas.txt#L1593) |
| [`Audit.Arbitrary.compatible_iff`](../Audit/Arbitrary/Closure.lean#L68) | [Signature](firmas/Arbitrary.md#auditarbitrarycompatible_iff) | [∅](axiomas.txt#L1594) |
| [`Audit.Arbitrary.conflict_iff`](../Audit/Arbitrary/Closure.lean#L76) | [Signature](firmas/Arbitrary.md#auditarbitraryconflict_iff) | [P C Q](axiomas.txt#L1595) |

## [Audit/Arbitrary/Compactness.lean](../Audit/Arbitrary/Compactness.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.fragment_mono`](../Audit/Arbitrary/Compactness.lean#L28) | [Signature](firmas/Arbitrary.md#auditarbitraryfragment_mono) | [∅](axiomas.txt#L1596) |
| [`Audit.Arbitrary.fragment_sound`](../Audit/Arbitrary/Compactness.lean#L36) | [Signature](firmas/Arbitrary.md#auditarbitraryfragment_sound) | [∅](axiomas.txt#L1597) |
| [`Audit.Arbitrary.gather_supports`](../Audit/Arbitrary/Compactness.lean#L46) | [Signature](firmas/Arbitrary.md#auditarbitrarygather_supports) | [P Q](axiomas.txt#L1598) |
| [`Audit.Arbitrary.finite_support`](../Audit/Arbitrary/Compactness.lean#L65) | [Signature](firmas/Arbitrary.md#auditarbitraryfinite_support) | [P Q](axiomas.txt#L1599) |
| [`Audit.Arbitrary.compactness`](../Audit/Arbitrary/Compactness.lean#L88) | [Signature](firmas/Arbitrary.md#auditarbitrarycompactness) | [P Q](axiomas.txt#L1600) |
| [`Audit.Arbitrary.finite_obstruction`](../Audit/Arbitrary/Compactness.lean#L100) | [Signature](firmas/Arbitrary.md#auditarbitraryfinite_obstruction) | [P C Q](axiomas.txt#L1601) |

## [Audit/Arbitrary/Disjunction.lean](../Audit/Arbitrary/Disjunction.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.reads_signs`](../Audit/Arbitrary/Disjunction.lean#L18) | [Signature](firmas/Arbitrary.md#auditarbitraryreads_signs) | [P C Q](axiomas.txt#L1602) |
| [`Audit.Arbitrary.Reads.replace`](../Audit/Arbitrary/Disjunction.lean#L32) | [Signature](firmas/Arbitrary.md#auditarbitraryreadsreplace) | [P C Q](axiomas.txt#L1603) |
| [`Audit.Arbitrary.two_models`](../Audit/Arbitrary/Disjunction.lean#L42) | [Signature](firmas/Arbitrary.md#auditarbitrarytwo_models) | [P C Q](axiomas.txt#L1604) |
| [`Audit.Arbitrary.Disjunction.return_to_A`](../Audit/Arbitrary/Disjunction.lean#L84) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionreturn_to_a) | [P C Q](axiomas.txt#L1605) |
| [`Audit.Arbitrary.Disjunction.resolves_iff`](../Audit/Arbitrary/Disjunction.lean#L89) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionresolves_iff) | [P C Q](axiomas.txt#L1606) |
| [`Audit.Arbitrary.Disjunction.doubleSource_model`](../Audit/Arbitrary/Disjunction.lean#L121) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctiondoublesource_model) | [P C Q](axiomas.txt#L1607) |
| [`Audit.Arbitrary.Disjunction.single_of_policy`](../Audit/Arbitrary/Disjunction.lean#L128) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionsingle_of_policy) | [P C Q](axiomas.txt#L1608) |
| [`Audit.Arbitrary.Disjunction.single_prime`](../Audit/Arbitrary/Disjunction.lean#L146) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionsingle_prime) | [∅](axiomas.txt#L1609) |
| [`Audit.Arbitrary.Disjunction.prime_policy`](../Audit/Arbitrary/Disjunction.lean#L150) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionprime_policy) | [P C Q](axiomas.txt#L1610) |
| [`Audit.Arbitrary.Disjunction.single_iff`](../Audit/Arbitrary/Disjunction.lean#L158) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionsingle_iff) | [P C Q](axiomas.txt#L1611) |
| [`Audit.Arbitrary.Disjunction.prime_iff`](../Audit/Arbitrary/Disjunction.lean#L163) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionprime_iff) | [P C Q](axiomas.txt#L1612) |
| [`Audit.Arbitrary.Disjunction.exactly_two_iff`](../Audit/Arbitrary/Disjunction.lean#L171) | [Signature](firmas/Arbitrary.md#auditarbitrarydisjunctionexactly_two_iff) | [P C Q](axiomas.txt#L1613) |

## [Audit/Arbitrary/Interface.lean](../Audit/Arbitrary/Interface.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.visible_iff`](../Audit/Arbitrary/Interface.lean#L46) | [Signature](firmas/Arbitrary.md#auditarbitraryvisible_iff) | [∅](axiomas.txt#L1614) |
| [`Audit.Arbitrary.realizes_iff`](../Audit/Arbitrary/Interface.lean#L58) | [Signature](firmas/Arbitrary.md#auditarbitraryrealizes_iff) | [∅](axiomas.txt#L1615) |
| [`Audit.Arbitrary.realizes_moore`](../Audit/Arbitrary/Interface.lean#L64) | [Signature](firmas/Arbitrary.md#auditarbitraryrealizes_moore) | [∅](axiomas.txt#L1616) |
| [`Audit.Arbitrary.admits_rows`](../Audit/Arbitrary/Interface.lean#L69) | [Signature](firmas/Arbitrary.md#auditarbitraryadmits_rows) | [∅](axiomas.txt#L1617) |
| [`Audit.Arbitrary.admits_congr`](../Audit/Arbitrary/Interface.lean#L83) | [Signature](firmas/Arbitrary.md#auditarbitraryadmits_congr) | [P Q](axiomas.txt#L1618) |
| [`Audit.Arbitrary.regular_iff`](../Audit/Arbitrary/Interface.lean#L92) | [Signature](firmas/Arbitrary.md#auditarbitraryregular_iff) | [P Q](axiomas.txt#L1619) |
| [`Audit.Arbitrary.instance_regular_of`](../Audit/Arbitrary/Interface.lean#L102) | [Signature](firmas/Arbitrary.md#auditarbitraryinstance_regular_of) | [P Q](axiomas.txt#L1620) |
| [`Audit.Arbitrary.instance_regular`](../Audit/Arbitrary/Interface.lean#L123) | [Signature](firmas/Arbitrary.md#auditarbitraryinstance_regular) | [P Q](axiomas.txt#L1621) |
| [`Audit.Arbitrary.literal_iff`](../Audit/Arbitrary/Interface.lean#L129) | [Signature](firmas/Arbitrary.md#auditarbitraryliteral_iff) | [P Q](axiomas.txt#L1622) |
| [`Audit.Arbitrary.literals_complete`](../Audit/Arbitrary/Interface.lean#L151) | [Signature](firmas/Arbitrary.md#auditarbitraryliterals_complete) | [P](axiomas.txt#L1623) |
| [`Audit.Arbitrary.literals_size`](../Audit/Arbitrary/Interface.lean#L155) | [Signature](firmas/Arbitrary.md#auditarbitraryliterals_size) | [∅](axiomas.txt#L1624) |
| [`Audit.Arbitrary.mem_listing`](../Audit/Arbitrary/Interface.lean#L162) | [Signature](firmas/Arbitrary.md#auditarbitrarymem_listing) | [P C Q](axiomas.txt#L1625) |
| [`Audit.Arbitrary.listing_test`](../Audit/Arbitrary/Interface.lean#L165) | [Signature](firmas/Arbitrary.md#auditarbitrarylisting_test) | [P C Q](axiomas.txt#L1626) |
| [`Audit.Arbitrary.literal_equivalence`](../Audit/Arbitrary/Interface.lean#L169) | [Signature](firmas/Arbitrary.md#auditarbitraryliteral_equivalence) | [P C Q](axiomas.txt#L1627) |

## [Audit/Arbitrary/Interpolation.lean](../Audit/Arbitrary/Interpolation.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Interpolation.pull_closed_of`](../Audit/Arbitrary/Interpolation.lean#L32) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationpull_closed_of) | [P Q](axiomas.txt#L1628) |
| [`Audit.Arbitrary.Interpolation.pull_closed`](../Audit/Arbitrary/Interpolation.lean#L47) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationpull_closed) | [P Q](axiomas.txt#L1629) |
| [`Audit.Arbitrary.Interpolation.use_base`](../Audit/Arbitrary/Interpolation.lean#L51) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationuse_base) | [P](axiomas.txt#L1630) |
| [`Audit.Arbitrary.Interpolation.use_one`](../Audit/Arbitrary/Interpolation.lean#L56) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationuse_one) | [P](axiomas.txt#L1631) |
| [`Audit.Arbitrary.Interpolation.use_two`](../Audit/Arbitrary/Interpolation.lean#L60) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationuse_two) | [P](axiomas.txt#L1632) |
| [`Audit.Arbitrary.Interpolation.lift_yes`](../Audit/Arbitrary/Interpolation.lean#L69) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationlift_yes) | [P](axiomas.txt#L1633) |
| [`Audit.Arbitrary.Interpolation.lift_no`](../Audit/Arbitrary/Interpolation.lean#L73) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationlift_no) | [P](axiomas.txt#L1634) |
| [`Audit.Arbitrary.Interpolation.clash_iff`](../Audit/Arbitrary/Interpolation.lean#L77) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationclash_iff) | [P](axiomas.txt#L1635) |
| [`Audit.Arbitrary.Interpolation.against_clash`](../Audit/Arbitrary/Interpolation.lean#L86) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationagainst_clash) | [P](axiomas.txt#L1636) |
| [`Audit.Arbitrary.Interpolation.middle`](../Audit/Arbitrary/Interpolation.lean#L92) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationmiddle) | [∅](axiomas.txt#L1637) |
| [`Audit.Arbitrary.Interpolation.splice`](../Audit/Arbitrary/Interpolation.lean#L124) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationsplice) | [P Q](axiomas.txt#L1638) |
| [`Audit.Arbitrary.Interpolation.split`](../Audit/Arbitrary/Interpolation.lean#L161) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationsplit) | [P Q](axiomas.txt#L1639) |
| [`Audit.Arbitrary.Interpolation.forced_glut`](../Audit/Arbitrary/Interpolation.lean#L191) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolationforced_glut) | [P C Q](axiomas.txt#L1640) |
| [`Audit.Arbitrary.interpolate`](../Audit/Arbitrary/Interpolation.lean#L203) | [Signature](firmas/Arbitrary.md#auditarbitraryinterpolate) | [P C Q](axiomas.txt#L1641) |
| [`Audit.Arbitrary.HasSpectra.structural`](../Audit/Arbitrary/Interpolation.lean#L223) | [Signature](firmas/Arbitrary.md#auditarbitraryhasspectrastructural) | [P C Q](axiomas.txt#L1642) |

## [Audit/Arbitrary/JointPatterns.lean](../Audit/Arbitrary/JointPatterns.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.JointPatterns.all_profiles`](../Audit/Arbitrary/JointPatterns.lean#L25) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsall_profiles) | [P Q](axiomas.txt#L1643) |
| [`Audit.Arbitrary.JointPatterns.profile_complete`](../Audit/Arbitrary/JointPatterns.lean#L30) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsprofile_complete) | [P C Q](axiomas.txt#L1644) |
| [`Audit.Arbitrary.JointPatterns.profile_ext`](../Audit/Arbitrary/JointPatterns.lean#L37) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsprofile_ext) | [P Q](axiomas.txt#L1645) |
| [`Audit.Arbitrary.JointPatterns.limits_spec`](../Audit/Arbitrary/JointPatterns.lean#L62) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternslimits_spec) | [P C Q](axiomas.txt#L1646) |
| [`Audit.Arbitrary.JointPatterns.arbitrary_spec`](../Audit/Arbitrary/JointPatterns.lean#L83) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsarbitrary_spec) | [P C Q](axiomas.txt#L1647) |
| [`Audit.Arbitrary.JointPatterns.reindex_spec`](../Audit/Arbitrary/JointPatterns.lean#L88) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsreindex_spec) | [P C Q](axiomas.txt#L1648) |
| [`Audit.Arbitrary.JointPatterns.modal_spec`](../Audit/Arbitrary/JointPatterns.lean#L94) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsmodal_spec) | [P C Q](axiomas.txt#L1649) |
| [`Audit.Arbitrary.JointPatterns.enumeration`](../Audit/Arbitrary/JointPatterns.lean#L107) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsenumeration) | [∅](axiomas.txt#L1650) |
| [`Audit.Arbitrary.JointPatterns.distinct`](../Audit/Arbitrary/JointPatterns.lean#L109) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsdistinct) | [P](axiomas.txt#L1651) |
| [`Audit.Arbitrary.JointPatterns.counts`](../Audit/Arbitrary/JointPatterns.lean#L115) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternscounts) | [∅](axiomas.txt#L1652) |
| [`Audit.Arbitrary.JointPatterns.by_output`](../Audit/Arbitrary/JointPatterns.lean#L121) | [Signature](firmas/Arbitrary.md#auditarbitraryjointpatternsby_output) | [∅](axiomas.txt#L1653) |

## [Audit/Arbitrary/Outputs.lean](../Audit/Arbitrary/Outputs.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Outputs.limits`](../Audit/Arbitrary/Outputs.lean#L25) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputslimits) | [P](axiomas.txt#L1654) |
| [`Audit.Arbitrary.Outputs.constant_context`](../Audit/Arbitrary/Outputs.lean#L38) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsconstant_context) | [P](axiomas.txt#L1655) |
| [`Audit.Arbitrary.Outputs.positive_rule`](../Audit/Arbitrary/Outputs.lean#L44) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputspositive_rule) | [P Q](axiomas.txt#L1656) |
| [`Audit.Arbitrary.Outputs.negative_rule`](../Audit/Arbitrary/Outputs.lean#L51) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsnegative_rule) | [P Q](axiomas.txt#L1657) |
| [`Audit.Arbitrary.Outputs.from_glut_B`](../Audit/Arbitrary/Outputs.lean#L60) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsfrom_glut_b) | [P Q](axiomas.txt#L1658) |
| [`Audit.Arbitrary.Outputs.from_glut_A`](../Audit/Arbitrary/Outputs.lean#L72) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsfrom_glut_a) | [P Q](axiomas.txt#L1659) |
| [`Audit.Arbitrary.Outputs.lower_of_negative_only`](../Audit/Arbitrary/Outputs.lean#L81) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputslower_of_negative_only) | [P Q](axiomas.txt#L1660) |
| [`Audit.Arbitrary.Outputs.upper_of_positive_only`](../Audit/Arbitrary/Outputs.lean#L111) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsupper_of_positive_only) | [P Q](axiomas.txt#L1661) |
| [`Audit.Arbitrary.Outputs.no_false_source`](../Audit/Arbitrary/Outputs.lean#L140) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsno_false_source) | [P](axiomas.txt#L1662) |
| [`Audit.Arbitrary.Outputs.lower_iff`](../Audit/Arbitrary/Outputs.lean#L148) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputslower_iff) | [P Q](axiomas.txt#L1663) |
| [`Audit.Arbitrary.Outputs.upper_iff`](../Audit/Arbitrary/Outputs.lean#L155) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsupper_iff) | [P Q](axiomas.txt#L1664) |
| [`Audit.Arbitrary.Outputs.constraints`](../Audit/Arbitrary/Outputs.lean#L166) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsconstraints) | [P C Q](axiomas.txt#L1665) |

## [Audit/Arbitrary/Patterns.lean](../Audit/Arbitrary/Patterns.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Patterns.nested`](../Audit/Arbitrary/Patterns.lean#L35) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsnested) | [∅](axiomas.txt#L1666) |
| [`Audit.Arbitrary.Patterns.status_ext`](../Audit/Arbitrary/Patterns.lean#L38) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsstatus_ext) | [P](axiomas.txt#L1667) |
| [`Audit.Arbitrary.Patterns.pattern_ext`](../Audit/Arbitrary/Patterns.lean#L43) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternspattern_ext) | [P Q](axiomas.txt#L1668) |
| [`Audit.Arbitrary.Patterns.pattern_complete`](../Audit/Arbitrary/Patterns.lean#L50) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternspattern_complete) | [P C Q](axiomas.txt#L1669) |
| [`Audit.Arbitrary.Patterns.complete`](../Audit/Arbitrary/Patterns.lean#L71) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternscomplete) | [P Q](axiomas.txt#L1670) |
| [`Audit.Arbitrary.Patterns.atomic_spec`](../Audit/Arbitrary/Patterns.lean#L88) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsatomic_spec) | [P Q](axiomas.txt#L1671) |
| [`Audit.Arbitrary.Patterns.structural_spec`](../Audit/Arbitrary/Patterns.lean#L93) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsstructural_spec) | [P Q](axiomas.txt#L1672) |
| [`Audit.Arbitrary.Patterns.arbitrary_iff`](../Audit/Arbitrary/Patterns.lean#L99) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsarbitrary_iff) | [P C Q](axiomas.txt#L1673) |
| [`Audit.Arbitrary.Patterns.reindex_iff`](../Audit/Arbitrary/Patterns.lean#L103) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsreindex_iff) | [P C Q](axiomas.txt#L1674) |
| [`Audit.Arbitrary.Patterns.modal_iff`](../Audit/Arbitrary/Patterns.lean#L108) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsmodal_iff) | [P C Q](axiomas.txt#L1675) |
| [`Audit.Arbitrary.Patterns.counts`](../Audit/Arbitrary/Patterns.lean#L116) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternscounts) | [∅](axiomas.txt#L1676) |
| [`Audit.Arbitrary.Patterns.unique_exception`](../Audit/Arbitrary/Patterns.lean#L120) | [Signature](firmas/Arbitrary.md#auditarbitrarypatternsunique_exception) | [P](axiomas.txt#L1677) |

## [Audit/Arbitrary/Pinning.lean](../Audit/Arbitrary/Pinning.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Realizes.reindex`](../Audit/Arbitrary/Pinning.lean#L29) | [Signature](firmas/Arbitrary.md#auditarbitraryrealizesreindex) | [P Q](axiomas.txt#L1678) |
| [`Audit.Arbitrary.dirty_row`](../Audit/Arbitrary/Pinning.lean#L48) | [Signature](firmas/Arbitrary.md#auditarbitrarydirty_row) | [P C Q](axiomas.txt#L1679) |
| [`Audit.Arbitrary.Pinning.lower`](../Audit/Arbitrary/Pinning.lean#L62) | [Signature](firmas/Arbitrary.md#auditarbitrarypinninglower) | [P C Q](axiomas.txt#L1680) |
| [`Audit.Arbitrary.Pinning.upper`](../Audit/Arbitrary/Pinning.lean#L78) | [Signature](firmas/Arbitrary.md#auditarbitrarypinningupper) | [P C Q](axiomas.txt#L1681) |
| [`Audit.Arbitrary.pin_interpolation`](../Audit/Arbitrary/Pinning.lean#L102) | [Signature](firmas/Arbitrary.md#auditarbitrarypin_interpolation) | [P C Q](axiomas.txt#L1682) |
| [`Audit.Arbitrary.HasSpectra.pinned`](../Audit/Arbitrary/Pinning.lean#L117) | [Signature](firmas/Arbitrary.md#auditarbitraryhasspectrapinned) | [P C Q](axiomas.txt#L1683) |
| [`Audit.Arbitrary.pins_of_rule`](../Audit/Arbitrary/Pinning.lean#L134) | [Signature](firmas/Arbitrary.md#auditarbitrarypins_of_rule) | [P Q](axiomas.txt#L1684) |
| [`Audit.Arbitrary.system_pins`](../Audit/Arbitrary/Pinning.lean#L154) | [Signature](firmas/Arbitrary.md#auditarbitrarysystem_pins) | [P Q](axiomas.txt#L1685) |
| [`Audit.Arbitrary.pinned_iff`](../Audit/Arbitrary/Pinning.lean#L159) | [Signature](firmas/Arbitrary.md#auditarbitrarypinned_iff) | [P C Q](axiomas.txt#L1686) |

## [Audit/Arbitrary/Policies.lean](../Audit/Arbitrary/Policies.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.scenario_opposed`](../Audit/Arbitrary/Policies.lean#L22) | [Signature](firmas/Arbitrary.md#auditarbitraryscenario_opposed) | [∅](axiomas.txt#L1687) |
| [`Audit.Arbitrary.actual_opposed`](../Audit/Arbitrary/Policies.lean#L24) | [Signature](firmas/Arbitrary.md#auditarbitraryactual_opposed) | [P C Q](axiomas.txt#L1688) |
| [`Audit.Arbitrary.base_policy`](../Audit/Arbitrary/Policies.lean#L26) | [Signature](firmas/Arbitrary.md#auditarbitrarybase_policy) | [P C Q](axiomas.txt#L1689) |
| [`Audit.Arbitrary.pool_policy`](../Audit/Arbitrary/Policies.lean#L31) | [Signature](firmas/Arbitrary.md#auditarbitrarypool_policy) | [P C Q](axiomas.txt#L1690) |
| [`Audit.Arbitrary.incoming_test`](../Audit/Arbitrary/Policies.lean#L39) | [Signature](firmas/Arbitrary.md#auditarbitraryincoming_test) | [∅](axiomas.txt#L1691) |
| [`Audit.Arbitrary.reports_policy`](../Audit/Arbitrary/Policies.lean#L49) | [Signature](firmas/Arbitrary.md#auditarbitraryreports_policy) | [P C Q](axiomas.txt#L1692) |
| [`Audit.Arbitrary.inbox_policy`](../Audit/Arbitrary/Policies.lean#L54) | [Signature](firmas/Arbitrary.md#auditarbitraryinbox_policy) | [P C Q](axiomas.txt#L1693) |
| [`Audit.Arbitrary.denial_policy`](../Audit/Arbitrary/Policies.lean#L59) | [Signature](firmas/Arbitrary.md#auditarbitrarydenial_policy) | [P C Q](axiomas.txt#L1694) |
| [`Audit.Arbitrary.identification_policy`](../Audit/Arbitrary/Policies.lean#L75) | [Signature](firmas/Arbitrary.md#auditarbitraryidentification_policy) | [P C Q](axiomas.txt#L1695) |
| [`Audit.Arbitrary.global_impossible`](../Audit/Arbitrary/Policies.lean#L87) | [Signature](firmas/Arbitrary.md#auditarbitraryglobal_impossible) | [P C Q](axiomas.txt#L1696) |
| [`Audit.Arbitrary.all_ordinary_iff`](../Audit/Arbitrary/Policies.lean#L92) | [Signature](firmas/Arbitrary.md#auditarbitraryall_ordinary_iff) | [P C Q](axiomas.txt#L1697) |
| [`Audit.Arbitrary.none_ordinary_iff`](../Audit/Arbitrary/Policies.lean#L95) | [Signature](firmas/Arbitrary.md#auditarbitrarynone_ordinary_iff) | [P C Q](axiomas.txt#L1698) |
| [`Audit.Arbitrary.fixed_positive_iff`](../Audit/Arbitrary/Policies.lean#L103) | [Signature](firmas/Arbitrary.md#auditarbitraryfixed_positive_iff) | [P C Q](axiomas.txt#L1699) |
| [`Audit.Arbitrary.fixed_negative_iff`](../Audit/Arbitrary/Policies.lean#L110) | [Signature](firmas/Arbitrary.md#auditarbitraryfixed_negative_iff) | [P C Q](axiomas.txt#L1700) |
| [`Audit.Arbitrary.fixed_gap_iff`](../Audit/Arbitrary/Policies.lean#L117) | [Signature](firmas/Arbitrary.md#auditarbitraryfixed_gap_iff) | [P C Q](axiomas.txt#L1701) |

## [Audit/Arbitrary/Realization.lean](../Audit/Arbitrary/Realization.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Outputs.combined_system`](../Audit/Arbitrary/Realization.lean#L23) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscombined_system) | [P C Q](axiomas.txt#L1702) |
| [`Audit.Arbitrary.Outputs.combined_demands`](../Audit/Arbitrary/Realization.lean#L33) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscombined_demands) | [∅](axiomas.txt#L1703) |
| [`Audit.Arbitrary.Outputs.restrict_reading`](../Audit/Arbitrary/Realization.lean#L41) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsrestrict_reading) | [P C Q](axiomas.txt#L1704) |
| [`Audit.Arbitrary.Outputs.joint_clean`](../Audit/Arbitrary/Realization.lean#L49) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsjoint_clean) | [P C Q](axiomas.txt#L1705) |
| [`Audit.Arbitrary.Outputs.joint_weak`](../Audit/Arbitrary/Realization.lean#L66) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsjoint_weak) | [P C Q](axiomas.txt#L1706) |
| [`Audit.Arbitrary.Outputs.combined_spectra`](../Audit/Arbitrary/Realization.lean#L83) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputscombined_spectra) | [P C Q](axiomas.txt#L1707) |
| [`Audit.Arbitrary.Outputs.broadcast_positive`](../Audit/Arbitrary/Realization.lean#L96) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsbroadcast_positive) | [∅](axiomas.txt#L1708) |
| [`Audit.Arbitrary.Outputs.broadcast_block`](../Audit/Arbitrary/Realization.lean#L101) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsbroadcast_block) | [∅](axiomas.txt#L1709) |
| [`Audit.Arbitrary.Outputs.broadcast_negative_fails`](../Audit/Arbitrary/Realization.lean#L105) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsbroadcast_negative_fails) | [∅](axiomas.txt#L1710) |
| [`Audit.Arbitrary.Outputs.broadcast_fits`](../Audit/Arbitrary/Realization.lean#L121) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsbroadcast_fits) | [P Q](axiomas.txt#L1711) |
| [`Audit.Arbitrary.Outputs.exact_modal_iff`](../Audit/Arbitrary/Realization.lean#L135) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsexact_modal_iff) | [P C Q](axiomas.txt#L1712) |

## [Audit/Arbitrary/Representation.lean](../Audit/Arbitrary/Representation.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.form_down`](../Audit/Arbitrary/Representation.lean#L20) | [Signature](firmas/Arbitrary.md#auditarbitraryform_down) | [∅](axiomas.txt#L1713) |
| [`Audit.Arbitrary.signs_iff`](../Audit/Arbitrary/Representation.lean#L26) | [Signature](firmas/Arbitrary.md#auditarbitrarysigns_iff) | [∅](axiomas.txt#L1714) |
| [`Audit.Arbitrary.closed_point`](../Audit/Arbitrary/Representation.lean#L29) | [Signature](firmas/Arbitrary.md#auditarbitraryclosed_point) | [P Q](axiomas.txt#L1715) |
| [`Audit.Arbitrary.realizes_point`](../Audit/Arbitrary/Representation.lean#L38) | [Signature](firmas/Arbitrary.md#auditarbitraryrealizes_point) | [P Q](axiomas.txt#L1716) |
| [`Audit.Arbitrary.signs_display`](../Audit/Arbitrary/Representation.lean#L51) | [Signature](firmas/Arbitrary.md#auditarbitrarysigns_display) | [Q](axiomas.txt#L1717) |
| [`Audit.Arbitrary.canonical_extends`](../Audit/Arbitrary/Representation.lean#L61) | [Signature](firmas/Arbitrary.md#auditarbitrarycanonical_extends) | [∅](axiomas.txt#L1718) |
| [`Audit.Arbitrary.canonical_regular`](../Audit/Arbitrary/Representation.lean#L64) | [Signature](firmas/Arbitrary.md#auditarbitrarycanonical_regular) | [P Q](axiomas.txt#L1719) |
| [`Audit.Arbitrary.Moore.top`](../Audit/Arbitrary/Representation.lean#L67) | [Signature](firmas/Arbitrary.md#auditarbitrarymooretop) | [P Q](axiomas.txt#L1720) |
| [`Audit.Arbitrary.modal_of_test`](../Audit/Arbitrary/Representation.lean#L70) | [Signature](firmas/Arbitrary.md#auditarbitrarymodal_of_test) | [∅](axiomas.txt#L1721) |
| [`Audit.Arbitrary.canonical_modal`](../Audit/Arbitrary/Representation.lean#L80) | [Signature](firmas/Arbitrary.md#auditarbitrarycanonical_modal) | [P Q](axiomas.txt#L1722) |
| [`Audit.Arbitrary.canonical_literal`](../Audit/Arbitrary/Representation.lean#L89) | [Signature](firmas/Arbitrary.md#auditarbitrarycanonical_literal) | [P Q](axiomas.txt#L1723) |
| [`Audit.Arbitrary.canonical_iff`](../Audit/Arbitrary/Representation.lean#L109) | [Signature](firmas/Arbitrary.md#auditarbitrarycanonical_iff) | [P C Q](axiomas.txt#L1724) |
| [`Audit.Arbitrary.representation_iff`](../Audit/Arbitrary/Representation.lean#L136) | [Signature](firmas/Arbitrary.md#auditarbitraryrepresentation_iff) | [P C Q](axiomas.txt#L1725) |
| [`Audit.Arbitrary.eliminate_hidden`](../Audit/Arbitrary/Representation.lean#L150) | [Signature](firmas/Arbitrary.md#auditarbitraryeliminate_hidden) | [P C Q](axiomas.txt#L1726) |

## [Audit/Arbitrary/Requests.lean](../Audit/Arbitrary/Requests.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Requests.context_holds`](../Audit/Arbitrary/Requests.lean#L33) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestscontext_holds) | [P](axiomas.txt#L1727) |
| [`Audit.Arbitrary.Requests.needed`](../Audit/Arbitrary/Requests.lean#L42) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsneeded) | [P](axiomas.txt#L1728) |
| [`Audit.Arbitrary.Requests.needed_all`](../Audit/Arbitrary/Requests.lean#L54) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsneeded_all) | [P Q](axiomas.txt#L1729) |
| [`Audit.Arbitrary.Requests.selective_modal`](../Audit/Arbitrary/Requests.lean#L67) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsselective_modal) | [∅](axiomas.txt#L1730) |
| [`Audit.Arbitrary.Requests.selective_demands`](../Audit/Arbitrary/Requests.lean#L72) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsselective_demands) | [∅](axiomas.txt#L1731) |
| [`Audit.Arbitrary.Requests.selective_iff`](../Audit/Arbitrary/Requests.lean#L80) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsselective_iff) | [P C Q](axiomas.txt#L1732) |
| [`Audit.Arbitrary.Requests.possible_iff`](../Audit/Arbitrary/Requests.lean#L101) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestspossible_iff) | [P C Q](axiomas.txt#L1733) |
| [`Audit.Arbitrary.Requests.routes_trans`](../Audit/Arbitrary/Requests.lean#L114) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsroutes_trans) | [∅](axiomas.txt#L1734) |
| [`Audit.Arbitrary.Requests.uniform_demands`](../Audit/Arbitrary/Requests.lean#L121) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsuniform_demands) | [∅](axiomas.txt#L1735) |
| [`Audit.Arbitrary.Requests.uniform_iff`](../Audit/Arbitrary/Requests.lean#L131) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsuniform_iff) | [P C Q](axiomas.txt#L1736) |
| [`Audit.Arbitrary.Requests.modal_to_letters`](../Audit/Arbitrary/Requests.lean#L146) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsmodal_to_letters) | [P](axiomas.txt#L1737) |
| [`Audit.Arbitrary.Requests.modal_iff`](../Audit/Arbitrary/Requests.lean#L150) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsmodal_iff) | [P C Q](axiomas.txt#L1738) |
| [`Audit.Arbitrary.Requests.letters_iff`](../Audit/Arbitrary/Requests.lean#L161) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsletters_iff) | [P C Q](axiomas.txt#L1739) |
| [`Audit.Arbitrary.Requests.Outputs.demands`](../Audit/Arbitrary/Requests.lean#L173) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsoutputsdemands) | [∅](axiomas.txt#L1740) |
| [`Audit.Arbitrary.Requests.test_no`](../Audit/Arbitrary/Requests.lean#L175) | [Signature](firmas/Arbitrary.md#auditarbitraryrequeststest_no) | [∅](axiomas.txt#L1741) |
| [`Audit.Arbitrary.Requests.test_yes`](../Audit/Arbitrary/Requests.lean#L183) | [Signature](firmas/Arbitrary.md#auditarbitraryrequeststest_yes) | [∅](axiomas.txt#L1742) |
| [`Audit.Arbitrary.Requests.to_selective`](../Audit/Arbitrary/Requests.lean#L191) | [Signature](firmas/Arbitrary.md#auditarbitraryrequeststo_selective) | [∅](axiomas.txt#L1743) |
| [`Audit.Arbitrary.Requests.uniform_outputs`](../Audit/Arbitrary/Requests.lean#L196) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsuniform_outputs) | [P C Q](axiomas.txt#L1744) |
| [`Audit.Arbitrary.Requests.selective_outputs`](../Audit/Arbitrary/Requests.lean#L205) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsselective_outputs) | [P C Q](axiomas.txt#L1745) |
| [`Audit.Arbitrary.Requests.negative_policy`](../Audit/Arbitrary/Requests.lean#L217) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsnegative_policy) | [P C Q](axiomas.txt#L1746) |
| [`Audit.Arbitrary.Requests.positive_policy`](../Audit/Arbitrary/Requests.lean#L222) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestspositive_policy) | [P C Q](axiomas.txt#L1747) |
| [`Audit.Arbitrary.Requests.joint_policy`](../Audit/Arbitrary/Requests.lean#L227) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsjoint_policy) | [P C Q](axiomas.txt#L1748) |
| [`Audit.Arbitrary.Requests.joint_modal_policy`](../Audit/Arbitrary/Requests.lean#L233) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsjoint_modal_policy) | [P C Q](axiomas.txt#L1749) |
| [`Audit.Arbitrary.Requests.space_only`](../Audit/Arbitrary/Requests.lean#L241) | [Signature](firmas/Arbitrary.md#auditarbitraryrequestsspace_only) | [P C Q](axiomas.txt#L1750) |

## [Audit/Arbitrary/Scenarios.lean](../Audit/Arbitrary/Scenarios.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.scenario_ext`](../Audit/Arbitrary/Scenarios.lean#L33) | [Signature](firmas/Arbitrary.md#auditarbitraryscenario_ext) | [P](axiomas.txt#L1751) |
| [`Audit.Arbitrary.actual_case`](../Audit/Arbitrary/Scenarios.lean#L39) | [Signature](firmas/Arbitrary.md#auditarbitraryactual_case) | [P C Q](axiomas.txt#L1752) |
| [`Audit.Arbitrary.actual_neither`](../Audit/Arbitrary/Scenarios.lean#L51) | [Signature](firmas/Arbitrary.md#auditarbitraryactual_neither) | [P C Q](axiomas.txt#L1753) |
| [`Audit.Arbitrary.actual_npOnly`](../Audit/Arbitrary/Scenarios.lean#L61) | [Signature](firmas/Arbitrary.md#auditarbitraryactual_nponly) | [P C Q](axiomas.txt#L1754) |
| [`Audit.Arbitrary.actual_both`](../Audit/Arbitrary/Scenarios.lean#L67) | [Signature](firmas/Arbitrary.md#auditarbitraryactual_both) | [P C Q](axiomas.txt#L1755) |
| [`Audit.Arbitrary.actual_unique`](../Audit/Arbitrary/Scenarios.lean#L73) | [Signature](firmas/Arbitrary.md#auditarbitraryactual_unique) | [P C Q](axiomas.txt#L1756) |
| [`Audit.Arbitrary.gap_iff`](../Audit/Arbitrary/Scenarios.lean#L87) | [Signature](firmas/Arbitrary.md#auditarbitrarygap_iff) | [P C Q](axiomas.txt#L1757) |
| [`Audit.Arbitrary.instance_reindexes`](../Audit/Arbitrary/Scenarios.lean#L124) | [Signature](firmas/Arbitrary.md#auditarbitraryinstance_reindexes) | [P](axiomas.txt#L1758) |
| [`Audit.Arbitrary.system_reindexes`](../Audit/Arbitrary/Scenarios.lean#L135) | [Signature](firmas/Arbitrary.md#auditarbitrarysystem_reindexes) | [P](axiomas.txt#L1759) |
| [`Audit.Arbitrary.Admits.reindex`](../Audit/Arbitrary/Scenarios.lean#L138) | [Signature](firmas/Arbitrary.md#auditarbitraryadmitsreindex) | [P Q](axiomas.txt#L1760) |
| [`Audit.Arbitrary.HasSpectra.nested`](../Audit/Arbitrary/Scenarios.lean#L164) | [Signature](firmas/Arbitrary.md#auditarbitraryhasspectranested) | [P C Q](axiomas.txt#L1761) |
| [`Audit.Arbitrary.endpoints_of_reindex`](../Audit/Arbitrary/Scenarios.lean#L167) | [Signature](firmas/Arbitrary.md#auditarbitraryendpoints_of_reindex) | [P Q](axiomas.txt#L1762) |
| [`Audit.Arbitrary.HasSpectra.atomic`](../Audit/Arbitrary/Scenarios.lean#L182) | [Signature](firmas/Arbitrary.md#auditarbitraryhasspectraatomic) | [P C Q](axiomas.txt#L1763) |

## [Audit/Arbitrary/Separation.lean](../Audit/Arbitrary/Separation.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.required_eq`](../Audit/Arbitrary/Separation.lean#L23) | [Signature](firmas/Arbitrary.md#auditarbitraryrequired_eq) | [P Q](axiomas.txt#L1764) |
| [`Audit.Arbitrary.forbidden_eq`](../Audit/Arbitrary/Separation.lean#L35) | [Signature](firmas/Arbitrary.md#auditarbitraryforbidden_eq) | [P Q](axiomas.txt#L1765) |
| [`Audit.Arbitrary.admits_visible`](../Audit/Arbitrary/Separation.lean#L47) | [Signature](firmas/Arbitrary.md#auditarbitraryadmits_visible) | [P C Q](axiomas.txt#L1766) |
| [`Audit.Arbitrary.visible_listing`](../Audit/Arbitrary/Separation.lean#L55) | [Signature](firmas/Arbitrary.md#auditarbitraryvisible_listing) | [P C Q](axiomas.txt#L1767) |
| [`Audit.Arbitrary.baseline_size`](../Audit/Arbitrary/Separation.lean#L59) | [Signature](firmas/Arbitrary.md#auditarbitrarybaseline_size) | [P C Q](axiomas.txt#L1768) |
| [`Audit.Arbitrary.admits_sequents`](../Audit/Arbitrary/Separation.lean#L68) | [Signature](firmas/Arbitrary.md#auditarbitraryadmits_sequents) | [P C Q](axiomas.txt#L1769) |
| [`Audit.Arbitrary.models_baseline`](../Audit/Arbitrary/Separation.lean#L81) | [Signature](firmas/Arbitrary.md#auditarbitrarymodels_baseline) | [P C Q](axiomas.txt#L1770) |
| [`Audit.Arbitrary.separation_iff`](../Audit/Arbitrary/Separation.lean#L85) | [Signature](firmas/Arbitrary.md#auditarbitraryseparation_iff) | [P C Q](axiomas.txt#L1771) |
| [`Audit.Arbitrary.point_admits`](../Audit/Arbitrary/Separation.lean#L104) | [Signature](firmas/Arbitrary.md#auditarbitrarypoint_admits) | [P C Q](axiomas.txt#L1772) |
| [`Audit.Arbitrary.canonical_admits`](../Audit/Arbitrary/Separation.lean#L109) | [Signature](firmas/Arbitrary.md#auditarbitrarycanonical_admits) | [P C Q](axiomas.txt#L1773) |

## [Audit/Arbitrary/Sharpness.lean](../Audit/Arbitrary/Sharpness.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Sharpness.classical_at_B`](../Audit/Arbitrary/Sharpness.lean#L36) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessclassical_at_b) | [P C Q](axiomas.txt#L1774) |
| [`Audit.Arbitrary.Sharpness.substitutes`](../Audit/Arbitrary/Sharpness.lean#L57) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnesssubstitutes) | [P C Q](axiomas.txt#L1775) |
| [`Audit.Arbitrary.Sharpness.modal`](../Audit/Arbitrary/Sharpness.lean#L72) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessmodal) | [P Q](axiomas.txt#L1776) |
| [`Audit.Arbitrary.Sharpness.excludes_certification`](../Audit/Arbitrary/Sharpness.lean#L76) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessexcludes_certification) | [P C Q](axiomas.txt#L1777) |
| [`Audit.Arbitrary.Sharpness.excludes_middle`](../Audit/Arbitrary/Sharpness.lean#L82) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessexcludes_middle) | [P C Q](axiomas.txt#L1778) |
| [`Audit.Arbitrary.Sharpness.endpoint`](../Audit/Arbitrary/Sharpness.lean#L90) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessendpoint) | [P C Q](axiomas.txt#L1779) |
| [`Audit.Arbitrary.Sharpness.exceptional_spectra`](../Audit/Arbitrary/Sharpness.lean#L104) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessexceptional_spectra) | [P C Q](axiomas.txt#L1780) |
| [`Audit.Arbitrary.Sharpness.extension`](../Audit/Arbitrary/Sharpness.lean#L115) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessextension) | [∅](axiomas.txt#L1781) |
| [`Audit.Arbitrary.Sharpness.reindexes`](../Audit/Arbitrary/Sharpness.lean#L117) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessreindexes) | [P C Q](axiomas.txt#L1782) |
| [`Audit.Arbitrary.Sharpness.pins_iff`](../Audit/Arbitrary/Sharpness.lean#L120) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnesspins_iff) | [P C Q](axiomas.txt#L1783) |
| [`Audit.Arbitrary.Sharpness.exception_of_gap`](../Audit/Arbitrary/Sharpness.lean#L130) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessexception_of_gap) | [P C Q](axiomas.txt#L1784) |
| [`Audit.Arbitrary.Sharpness.away_iff`](../Audit/Arbitrary/Sharpness.lean#L141) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessaway_iff) | [P C Q](axiomas.txt#L1785) |
| [`Audit.Arbitrary.Sharpness.names_iff`](../Audit/Arbitrary/Sharpness.lean#L158) | [Signature](firmas/Arbitrary.md#auditarbitrarysharpnessnames_iff) | [P C Q](axiomas.txt#L1786) |

## [Audit/Arbitrary/Silence.lean](../Audit/Arbitrary/Silence.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Outputs.consistent_eval`](../Audit/Arbitrary/Silence.lean#L20) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsconsistent_eval) | [∅](axiomas.txt#L1787) |
| [`Audit.Arbitrary.Outputs.quiet_stable`](../Audit/Arbitrary/Silence.lean#L41) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsquiet_stable) | [P Q](axiomas.txt#L1788) |
| [`Audit.Arbitrary.Outputs.silent_quiet`](../Audit/Arbitrary/Silence.lean#L49) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputssilent_quiet) | [P Q](axiomas.txt#L1789) |
| [`Audit.Arbitrary.Outputs.quiet_never_covers`](../Audit/Arbitrary/Silence.lean#L60) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputsquiet_never_covers) | [∅](axiomas.txt#L1790) |
| [`Audit.Arbitrary.Outputs.silence_system`](../Audit/Arbitrary/Silence.lean#L68) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputssilence_system) | [P Q](axiomas.txt#L1791) |
| [`Audit.Arbitrary.Outputs.silence_modal`](../Audit/Arbitrary/Silence.lean#L79) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputssilence_modal) | [∅](axiomas.txt#L1792) |
| [`Audit.Arbitrary.Outputs.silence_outputs`](../Audit/Arbitrary/Silence.lean#L84) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputssilence_outputs) | [P Q](axiomas.txt#L1793) |
| [`Audit.Arbitrary.Outputs.silence_iff`](../Audit/Arbitrary/Silence.lean#L92) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputssilence_iff) | [P C Q](axiomas.txt#L1794) |
| [`Audit.Arbitrary.Outputs.silence_spectra`](../Audit/Arbitrary/Silence.lean#L102) | [Signature](firmas/Arbitrary.md#auditarbitraryoutputssilence_spectra) | [P C Q](axiomas.txt#L1795) |

## [Audit/Arbitrary/Structural.lean](../Audit/Arbitrary/Structural.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Structural.anchor_stable`](../Audit/Arbitrary/Structural.lean#L33) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralanchor_stable) | [P Q](axiomas.txt#L1796) |
| [`Audit.Arbitrary.Structural.stable`](../Audit/Arbitrary/Structural.lean#L39) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralstable) | [P C Q](axiomas.txt#L1797) |
| [`Audit.Arbitrary.Structural.system`](../Audit/Arbitrary/Structural.lean#L52) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralsystem) | [P C Q](axiomas.txt#L1798) |
| [`Audit.Arbitrary.Structural.anchored`](../Audit/Arbitrary/Structural.lean#L67) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralanchored) | [P Q](axiomas.txt#L1799) |
| [`Audit.Arbitrary.Structural.clean`](../Audit/Arbitrary/Structural.lean#L81) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralclean) | [P](axiomas.txt#L1800) |
| [`Audit.Arbitrary.Structural.dirty`](../Audit/Arbitrary/Structural.lean#L86) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuraldirty) | [P Q](axiomas.txt#L1801) |
| [`Audit.Arbitrary.Structural.supports`](../Audit/Arbitrary/Structural.lean#L91) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralsupports) | [∅](axiomas.txt#L1802) |
| [`Audit.Arbitrary.Structural.realize_clean`](../Audit/Arbitrary/Structural.lean#L101) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralrealize_clean) | [P C Q](axiomas.txt#L1803) |
| [`Audit.Arbitrary.Structural.realize_weak`](../Audit/Arbitrary/Structural.lean#L111) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralrealize_weak) | [P C Q](axiomas.txt#L1804) |
| [`Audit.Arbitrary.Structural.transfer`](../Audit/Arbitrary/Structural.lean#L123) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuraltransfer) | [P Q](axiomas.txt#L1805) |
| [`Audit.Arbitrary.Structural.common_backward`](../Audit/Arbitrary/Structural.lean#L130) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralcommon_backward) | [P Q](axiomas.txt#L1806) |
| [`Audit.Arbitrary.Structural.upper_support`](../Audit/Arbitrary/Structural.lean#L136) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralupper_support) | [P Q](axiomas.txt#L1807) |
| [`Audit.Arbitrary.Structural.lower_support`](../Audit/Arbitrary/Structural.lean#L140) | [Signature](firmas/Arbitrary.md#auditarbitrarystructurallower_support) | [P Q](axiomas.txt#L1808) |
| [`Audit.Arbitrary.Structural.locate`](../Audit/Arbitrary/Structural.lean#L146) | [Signature](firmas/Arbitrary.md#auditarbitrarystructurallocate) | [P Q](axiomas.txt#L1809) |
| [`Audit.Arbitrary.Structural.certified_only`](../Audit/Arbitrary/Structural.lean#L165) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralcertified_only) | [P C Q](axiomas.txt#L1810) |
| [`Audit.Arbitrary.Structural.lower_test`](../Audit/Arbitrary/Structural.lean#L181) | [Signature](firmas/Arbitrary.md#auditarbitrarystructurallower_test) | [P C Q](axiomas.txt#L1811) |
| [`Audit.Arbitrary.Structural.upper_test`](../Audit/Arbitrary/Structural.lean#L198) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralupper_test) | [P C Q](axiomas.txt#L1812) |
| [`Audit.Arbitrary.Structural.weak_only`](../Audit/Arbitrary/Structural.lean#L213) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralweak_only) | [P C Q](axiomas.txt#L1813) |
| [`Audit.Arbitrary.Structural.spectra`](../Audit/Arbitrary/Structural.lean#L228) | [Signature](firmas/Arbitrary.md#auditarbitrarystructuralspectra) | [P C Q](axiomas.txt#L1814) |
| [`Audit.Arbitrary.structural_iff`](../Audit/Arbitrary/Structural.lean#L242) | [Signature](firmas/Arbitrary.md#auditarbitrarystructural_iff) | [P C Q](axiomas.txt#L1815) |

## [Audit/Arbitrary/Transport.lean](../Audit/Arbitrary/Transport.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Transport.row_iff`](../Audit/Arbitrary/Transport.lean#L37) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportrow_iff) | [∅](axiomas.txt#L1816) |
| [`Audit.Arbitrary.Transport.test_iff`](../Audit/Arbitrary/Transport.lean#L41) | [Signature](firmas/Arbitrary.md#auditarbitrarytransporttest_iff) | [P C Q](axiomas.txt#L1817) |
| [`Audit.Arbitrary.Transport.fill_flows`](../Audit/Arbitrary/Transport.lean#L69) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportfill_flows) | [∅](axiomas.txt#L1818) |
| [`Audit.Arbitrary.Transport.exact_of_models`](../Audit/Arbitrary/Transport.lean#L76) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportexact_of_models) | [P Q](axiomas.txt#L1819) |
| [`Audit.Arbitrary.Transport.reach_trans`](../Audit/Arbitrary/Transport.lean#L111) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportreach_trans) | [∅](axiomas.txt#L1820) |
| [`Audit.Arbitrary.Transport.flows_paths`](../Audit/Arbitrary/Transport.lean#L117) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportflows_paths) | [∅](axiomas.txt#L1821) |
| [`Audit.Arbitrary.Transport.Exact.paths`](../Audit/Arbitrary/Transport.lean#L125) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportexactpaths) | [∅](axiomas.txt#L1822) |
| [`Audit.Arbitrary.Transport.path_test`](../Audit/Arbitrary/Transport.lean#L128) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportpath_test) | [P C Q](axiomas.txt#L1823) |
| [`Audit.Arbitrary.Transport.propagate_flows`](../Audit/Arbitrary/Transport.lean#L135) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportpropagate_flows) | [∅](axiomas.txt#L1824) |
| [`Audit.Arbitrary.Transport.visible_path`](../Audit/Arbitrary/Transport.lean#L140) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportvisible_path) | [P](axiomas.txt#L1825) |
| [`Audit.Arbitrary.Transport.literal_path`](../Audit/Arbitrary/Transport.lean#L157) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportliteral_path) | [P Q](axiomas.txt#L1826) |
| [`Audit.Arbitrary.Transport.generated`](../Audit/Arbitrary/Transport.lean#L166) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportgenerated) | [∅](axiomas.txt#L1827) |
| [`Audit.Arbitrary.Transport.stable`](../Audit/Arbitrary/Transport.lean#L169) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportstable) | [P Q](axiomas.txt#L1828) |
| [`Audit.Arbitrary.Transport.realize`](../Audit/Arbitrary/Transport.lean#L175) | [Signature](firmas/Arbitrary.md#auditarbitrarytransportrealize) | [P Q](axiomas.txt#L1829) |

## [Audit/Arbitrary/Refinement/Probes.lean](../Audit/Arbitrary/Refinement/Probes.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Probes.key_iff`](../Audit/Arbitrary/Refinement/Probes.lean#L44) | [Signature](firmas/Refinement.md#auditarbitraryprobeskey_iff) | [P](axiomas.txt#L1830) |
| [`Audit.Arbitrary.Probes.single_unique`](../Audit/Arbitrary/Refinement/Probes.lean#L54) | [Signature](firmas/Refinement.md#auditarbitraryprobessingle_unique) | [∅](axiomas.txt#L1831) |
| [`Audit.Arbitrary.Probes.distinct_from_empty`](../Audit/Arbitrary/Refinement/Probes.lean#L58) | [Signature](firmas/Refinement.md#auditarbitraryprobesdistinct_from_empty) | [∅](axiomas.txt#L1832) |
| [`Audit.Arbitrary.Probes.query_injective`](../Audit/Arbitrary/Refinement/Probes.lean#L61) | [Signature](firmas/Refinement.md#auditarbitraryprobesquery_injective) | [∅](axiomas.txt#L1833) |
| [`Audit.Arbitrary.Probes.size`](../Audit/Arbitrary/Refinement/Probes.lean#L71) | [Signature](firmas/Refinement.md#auditarbitraryprobessize) | [P Q](axiomas.txt#L1834) |
| [`Audit.Arbitrary.Probes.normalized`](../Audit/Arbitrary/Refinement/Probes.lean#L77) | [Signature](firmas/Refinement.md#auditarbitraryprobesnormalized) | [P Q](axiomas.txt#L1835) |
| [`Audit.Arbitrary.Probes.normalize_iff`](../Audit/Arbitrary/Refinement/Probes.lean#L95) | [Signature](firmas/Refinement.md#auditarbitraryprobesnormalize_iff) | [P C Q](axiomas.txt#L1836) |
| [`Audit.Arbitrary.Probes.inclusion`](../Audit/Arbitrary/Refinement/Probes.lean#L104) | [Signature](firmas/Refinement.md#auditarbitraryprobesinclusion) | [P C Q](axiomas.txt#L1837) |
| [`Audit.Arbitrary.Probes.quiet_arbitrary`](../Audit/Arbitrary/Refinement/Probes.lean#L131) | [Signature](firmas/Refinement.md#auditarbitraryprobesquiet_arbitrary) | [∅](axiomas.txt#L1838) |
| [`Audit.Arbitrary.Probes.sufficient`](../Audit/Arbitrary/Refinement/Probes.lean#L135) | [Signature](firmas/Refinement.md#auditarbitraryprobessufficient) | [P C Q](axiomas.txt#L1839) |
| [`Audit.Arbitrary.Probes.isolated_spec`](../Audit/Arbitrary/Refinement/Probes.lean#L153) | [Signature](firmas/Refinement.md#auditarbitraryprobesisolated_spec) | [P C Q](axiomas.txt#L1840) |
| [`Audit.Arbitrary.Probes.interval_realized`](../Audit/Arbitrary/Refinement/Probes.lean#L185) | [Signature](firmas/Refinement.md#auditarbitraryprobesinterval_realized) | [P C Q](axiomas.txt#L1841) |
| [`Audit.Arbitrary.Probes.neighbors`](../Audit/Arbitrary/Refinement/Probes.lean#L201) | [Signature](firmas/Refinement.md#auditarbitraryprobesneighbors) | [P C Q](axiomas.txt#L1842) |
| [`Audit.Arbitrary.Probes.necessary`](../Audit/Arbitrary/Refinement/Probes.lean#L235) | [Signature](firmas/Refinement.md#auditarbitraryprobesnecessary) | [P C Q](axiomas.txt#L1843) |
| [`Audit.Arbitrary.Probes.optimal_iff`](../Audit/Arbitrary/Refinement/Probes.lean#L245) | [Signature](firmas/Refinement.md#auditarbitraryprobesoptimal_iff) | [P C Q](axiomas.txt#L1844) |
| [`Audit.Arbitrary.Probes.optimal`](../Audit/Arbitrary/Refinement/Probes.lean#L254) | [Signature](firmas/Refinement.md#auditarbitraryprobesoptimal) | [P C Q](axiomas.txt#L1845) |

## [Audit/Arbitrary/Refinement/PolicyMap.lean](../Audit/Arbitrary/Refinement/PolicyMap.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.normal`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L33) | [Signature](firmas/Refinement.md#auditarbitraryrefinementnormal) | [P C Q](axiomas.txt#L1846) |
| [`Audit.Arbitrary.Refinement.plan_spec`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L36) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplan_spec) | [P C Q](axiomas.txt#L1847) |
| [`Audit.Arbitrary.Refinement.Plan.permits`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L49) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplanpermits) | [∅](axiomas.txt#L1848) |
| [`Audit.Arbitrary.Refinement.Plan.one`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L53) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplanone) | [∅](axiomas.txt#L1849) |
| [`Audit.Arbitrary.Refinement.plan_ext`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L59) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplan_ext) | [P Q](axiomas.txt#L1850) |
| [`Audit.Arbitrary.Refinement.plan_eq_iff`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L71) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplan_eq_iff) | [P C Q](axiomas.txt#L1851) |
| [`Audit.Arbitrary.Refinement.record_least`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L80) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecord_least) | [P C Q](axiomas.txt#L1852) |
| [`Audit.Arbitrary.Refinement.forced`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L98) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforced) | [P C Q](axiomas.txt#L1853) |
| [`Audit.Arbitrary.Refinement.identity_maps`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L116) | [Signature](firmas/Refinement.md#auditarbitraryrefinementidentity_maps) | [P Q](axiomas.txt#L1854) |
| [`Audit.Arbitrary.Refinement.all_maps`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L120) | [Signature](firmas/Refinement.md#auditarbitraryrefinementall_maps) | [∅](axiomas.txt#L1855) |
| [`Audit.Arbitrary.Refinement.change_record`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L122) | [Signature](firmas/Refinement.md#auditarbitraryrefinementchange_record) | [P C Q](axiomas.txt#L1856) |
| [`Audit.Arbitrary.Refinement.coherent`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L151) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoherent) | [P C Q](axiomas.txt#L1857) |
| [`Audit.Arbitrary.Refinement.plain_plan`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L160) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_plan) | [P C Q](axiomas.txt#L1858) |
| [`Audit.Arbitrary.Refinement.atomic_plan`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L163) | [Signature](firmas/Refinement.md#auditarbitraryrefinementatomic_plan) | [P C Q](axiomas.txt#L1859) |
| [`Audit.Arbitrary.Refinement.cover_iff`](../Audit/Arbitrary/Refinement/PolicyMap.lean#L166) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcover_iff) | [P C Q](axiomas.txt#L1860) |

## [Audit/Arbitrary/Refinement/Realizers.lean](../Audit/Arbitrary/Refinement/Realizers.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.plain_shape`](../Audit/Arbitrary/Refinement/Realizers.lean#L31) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_shape) | [∅](axiomas.txt#L1861) |
| [`Audit.Arbitrary.Refinement.atomic_shape`](../Audit/Arbitrary/Refinement/Realizers.lean#L34) | [Signature](firmas/Refinement.md#auditarbitraryrefinementatomic_shape) | [∅](axiomas.txt#L1862) |
| [`Audit.Arbitrary.Refinement.plain_guard`](../Audit/Arbitrary/Refinement/Realizers.lean#L37) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_guard) | [∅](axiomas.txt#L1863) |
| [`Audit.Arbitrary.Refinement.demanded`](../Audit/Arbitrary/Refinement/Realizers.lean#L41) | [Signature](firmas/Refinement.md#auditarbitraryrefinementdemanded) | [P C Q](axiomas.txt#L1864) |
| [`Audit.Arbitrary.Refinement.modal_rows`](../Audit/Arbitrary/Refinement/Realizers.lean#L72) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_rows) | [Q](axiomas.txt#L1865) |
| [`Audit.Arbitrary.Refinement.rows_substitution`](../Audit/Arbitrary/Refinement/Realizers.lean#L80) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrows_substitution) | [P Q](axiomas.txt#L1866) |
| [`Audit.Arbitrary.Refinement.rows_demand`](../Audit/Arbitrary/Refinement/Realizers.lean#L107) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrows_demand) | [∅](axiomas.txt#L1867) |
| [`Audit.Arbitrary.Refinement.rows_outputs`](../Audit/Arbitrary/Refinement/Realizers.lean#L126) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrows_outputs) | [Q](axiomas.txt#L1868) |
| [`Audit.Arbitrary.Refinement.rows_live`](../Audit/Arbitrary/Refinement/Realizers.lean#L144) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrows_live) | [P C Q](axiomas.txt#L1869) |
| [`Audit.Arbitrary.Refinement.rows_safe`](../Audit/Arbitrary/Refinement/Realizers.lean#L179) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrows_safe) | [P C Q](axiomas.txt#L1870) |
| [`Audit.Arbitrary.Refinement.rows_plan`](../Audit/Arbitrary/Refinement/Realizers.lean#L201) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrows_plan) | [P C Q](axiomas.txt#L1871) |
| [`Audit.Arbitrary.Refinement.safe_of_regular`](../Audit/Arbitrary/Refinement/Realizers.lean#L224) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsafe_of_regular) | [P C Q](axiomas.txt#L1872) |
| [`Audit.Arbitrary.Refinement.plain_exact`](../Audit/Arbitrary/Refinement/Realizers.lean#L257) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_exact) | [P C Q](axiomas.txt#L1873) |
| [`Audit.Arbitrary.Refinement.atomic_regular_exact`](../Audit/Arbitrary/Refinement/Realizers.lean#L267) | [Signature](firmas/Refinement.md#auditarbitraryrefinementatomic_regular_exact) | [P C Q](axiomas.txt#L1874) |
| [`Audit.Arbitrary.Refinement.quiet_plain`](../Audit/Arbitrary/Refinement/Realizers.lean#L280) | [Signature](firmas/Refinement.md#auditarbitraryrefinementquiet_plain) | [P C Q](axiomas.txt#L1875) |

## [Audit/Arbitrary/Refinement/Regularity.lean](../Audit/Arbitrary/Refinement/Regularity.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.restrict_letters`](../Audit/Arbitrary/Refinement/Regularity.lean#L26) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrestrict_letters) | [P C](axiomas.txt#L1876) |
| [`Audit.Arbitrary.Refinement.restrict_nonexplosive`](../Audit/Arbitrary/Refinement/Regularity.lean#L34) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrestrict_nonexplosive) | [P C](axiomas.txt#L1877) |
| [`Audit.Arbitrary.Refinement.restrict_closed`](../Audit/Arbitrary/Refinement/Regularity.lean#L39) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrestrict_closed) | [P C Q](axiomas.txt#L1878) |
| [`Audit.Arbitrary.Refinement.restrict_admits`](../Audit/Arbitrary/Refinement/Regularity.lean#L57) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrestrict_admits) | [P C Q](axiomas.txt#L1879) |
| [`Audit.Arbitrary.Refinement.restrict_plan`](../Audit/Arbitrary/Refinement/Regularity.lean#L63) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrestrict_plan) | [P C Q](axiomas.txt#L1880) |
| [`Audit.Arbitrary.Refinement.restrict_outputs`](../Audit/Arbitrary/Refinement/Regularity.lean#L68) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrestrict_outputs) | [P C](axiomas.txt#L1881) |
| [`Audit.Arbitrary.Refinement.atomic_exact`](../Audit/Arbitrary/Refinement/Regularity.lean#L73) | [Signature](firmas/Refinement.md#auditarbitraryrefinementatomic_exact) | [P C Q](axiomas.txt#L1882) |
| [`Audit.Arbitrary.Refinement.answers_iff`](../Audit/Arbitrary/Refinement/Regularity.lean#L88) | [Signature](firmas/Refinement.md#auditarbitraryrefinementanswers_iff) | [P C Q](axiomas.txt#L1883) |
| [`Audit.Arbitrary.Refinement.quiet_iff`](../Audit/Arbitrary/Refinement/Regularity.lean#L96) | [Signature](firmas/Refinement.md#auditarbitraryrefinementquiet_iff) | [P C Q](axiomas.txt#L1884) |
| [`Audit.Arbitrary.Refinement.upperOnly_atomic`](../Audit/Arbitrary/Refinement/Regularity.lean#L108) | [Signature](firmas/Refinement.md#auditarbitraryrefinementupperonly_atomic) | [∅](axiomas.txt#L1885) |
| [`Audit.Arbitrary.Refinement.regularity_gap`](../Audit/Arbitrary/Refinement/Regularity.lean#L114) | [Signature](firmas/Refinement.md#auditarbitraryrefinementregularity_gap) | [P C Q](axiomas.txt#L1886) |

## [Audit/Arbitrary/Refinement/Codes.lean](../Audit/Arbitrary/Refinement/Codes.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.Code.normal`](../Audit/Arbitrary/Refinement/Codes.lean#L50) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcodenormal) | [P Q](axiomas.txt#L1887) |
| [`Audit.Arbitrary.Refinement.truthBit_spec`](../Audit/Arbitrary/Refinement/Codes.lean#L67) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtruthbit_spec) | [P C Q](axiomas.txt#L1888) |
| [`Audit.Arbitrary.Refinement.truthBit_bool`](../Audit/Arbitrary/Refinement/Codes.lean#L71) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtruthbit_bool) | [P C Q](axiomas.txt#L1889) |
| [`Audit.Arbitrary.Refinement.encode_decode`](../Audit/Arbitrary/Refinement/Codes.lean#L83) | [Signature](firmas/Refinement.md#auditarbitraryrefinementencode_decode) | [P C Q](axiomas.txt#L1890) |
| [`Audit.Arbitrary.Refinement.decode_encode`](../Audit/Arbitrary/Refinement/Codes.lean#L92) | [Signature](firmas/Refinement.md#auditarbitraryrefinementdecode_encode) | [P C Q](axiomas.txt#L1891) |
| [`Audit.Arbitrary.Refinement.code_ext`](../Audit/Arbitrary/Refinement/Codes.lean#L109) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcode_ext) | [P C Q](axiomas.txt#L1892) |
| [`Audit.Arbitrary.Refinement.encodable`](../Audit/Arbitrary/Refinement/Codes.lean#L114) | [Signature](firmas/Refinement.md#auditarbitraryrefinementencodable) | [P C Q](axiomas.txt#L1893) |
| [`Audit.Arbitrary.Refinement.mem_options₂`](../Audit/Arbitrary/Refinement/Codes.lean#L137) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmem_options₂) | [P](axiomas.txt#L1894) |
| [`Audit.Arbitrary.Refinement.mem_options₃`](../Audit/Arbitrary/Refinement/Codes.lean#L142) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmem_options₃) | [P](axiomas.txt#L1895) |
| [`Audit.Arbitrary.Refinement.mem_options₄`](../Audit/Arbitrary/Refinement/Codes.lean#L147) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmem_options₄) | [P](axiomas.txt#L1896) |
| [`Audit.Arbitrary.Refinement.complete`](../Audit/Arbitrary/Refinement/Codes.lean#L152) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcomplete) | [P Q](axiomas.txt#L1897) |
| [`Audit.Arbitrary.Refinement.code_nodup`](../Audit/Arbitrary/Refinement/Codes.lean#L157) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcode_nodup) | [P Q](axiomas.txt#L1898) |
| [`Audit.Arbitrary.Refinement.code_count`](../Audit/Arbitrary/Refinement/Codes.lean#L183) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcode_count) | [∅](axiomas.txt#L1899) |

## [Audit/Arbitrary/Refinement/Filters.lean](../Audit/Arbitrary/Refinement/Filters.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.imp_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L17) | [Signature](firmas/Refinement.md#auditarbitraryrefinementimp_spec) | [∅](axiomas.txt#L1900) |
| [`Audit.Arbitrary.Refinement.scenarios`](../Audit/Arbitrary/Refinement/Filters.lean#L27) | [Signature](firmas/Refinement.md#auditarbitraryrefinementscenarios) | [P](axiomas.txt#L1901) |
| [`Audit.Arbitrary.Refinement.letters`](../Audit/Arbitrary/Refinement/Filters.lean#L32) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletters) | [P](axiomas.txt#L1902) |
| [`Audit.Arbitrary.Refinement.names`](../Audit/Arbitrary/Refinement/Filters.lean#L36) | [Signature](firmas/Refinement.md#auditarbitraryrefinementnames) | [P](axiomas.txt#L1903) |
| [`Audit.Arbitrary.Refinement.maps`](../Audit/Arbitrary/Refinement/Filters.lean#L51) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmaps) | [P Q](axiomas.txt#L1904) |
| [`Audit.Arbitrary.Refinement.entry_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L68) | [Signature](firmas/Refinement.md#auditarbitraryrefinemententry_spec) | [P](axiomas.txt#L1905) |
| [`Audit.Arbitrary.Refinement.coverage_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L78) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoverage_spec) | [P C Q](axiomas.txt#L1906) |
| [`Audit.Arbitrary.Refinement.coherent_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L89) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoherent_spec) | [P C Q](axiomas.txt#L1907) |
| [`Audit.Arbitrary.Refinement.plain_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L100) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_spec) | [P C Q](axiomas.txt#L1908) |
| [`Audit.Arbitrary.Refinement.atomic_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L104) | [Signature](firmas/Refinement.md#auditarbitraryrefinementatomic_spec) | [P C Q](axiomas.txt#L1909) |
| [`Audit.Arbitrary.Refinement.demand_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L114) | [Signature](firmas/Refinement.md#auditarbitraryrefinementdemand_spec) | [P Q](axiomas.txt#L1910) |
| [`Audit.Arbitrary.Refinement.guard_spec`](../Audit/Arbitrary/Refinement/Filters.lean#L122) | [Signature](firmas/Refinement.md#auditarbitraryrefinementguard_spec) | [P](axiomas.txt#L1911) |
| [`Audit.Arbitrary.Refinement.in_plain`](../Audit/Arbitrary/Refinement/Filters.lean#L129) | [Signature](firmas/Refinement.md#auditarbitraryrefinementin_plain) | [P C Q](axiomas.txt#L1912) |
| [`Audit.Arbitrary.Refinement.in_atomic`](../Audit/Arbitrary/Refinement/Filters.lean#L132) | [Signature](firmas/Refinement.md#auditarbitraryrefinementin_atomic) | [P C Q](axiomas.txt#L1913) |
| [`Audit.Arbitrary.Refinement.plain_answers`](../Audit/Arbitrary/Refinement/Filters.lean#L135) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_answers) | [P C Q](axiomas.txt#L1914) |
| [`Audit.Arbitrary.Refinement.plain_complete`](../Audit/Arbitrary/Refinement/Filters.lean#L143) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_complete) | [P C Q](axiomas.txt#L1915) |
| [`Audit.Arbitrary.Refinement.plain_joint`](../Audit/Arbitrary/Refinement/Filters.lean#L156) | [Signature](firmas/Refinement.md#auditarbitraryrefinementplain_joint) | [P C Q](axiomas.txt#L1916) |
| [`Audit.Arbitrary.Refinement.atomic_joint`](../Audit/Arbitrary/Refinement/Filters.lean#L162) | [Signature](firmas/Refinement.md#auditarbitraryrefinementatomic_joint) | [P C Q](axiomas.txt#L1917) |
| [`Audit.Arbitrary.Refinement.regular_joint`](../Audit/Arbitrary/Refinement/Filters.lean#L168) | [Signature](firmas/Refinement.md#auditarbitraryrefinementregular_joint) | [P C Q](axiomas.txt#L1918) |
| [`Audit.Arbitrary.Refinement.unique_codes`](../Audit/Arbitrary/Refinement/Filters.lean#L175) | [Signature](firmas/Refinement.md#auditarbitraryrefinementunique_codes) | [P Q](axiomas.txt#L1919) |

## [Audit/Arbitrary/Refinement/Counts.lean](../Audit/Arbitrary/Refinement/Counts.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.policy_counts`](../Audit/Arbitrary/Refinement/Counts.lean#L14) | [Signature](firmas/Refinement.md#auditarbitraryrefinementpolicy_counts) | [∅](axiomas.txt#L1920) |
| [`Audit.Arbitrary.Refinement.policy_by_output`](../Audit/Arbitrary/Refinement/Counts.lean#L17) | [Signature](firmas/Refinement.md#auditarbitraryrefinementpolicy_by_output) | [∅](axiomas.txt#L1921) |
| [`Audit.Arbitrary.Refinement.joint_counts`](../Audit/Arbitrary/Refinement/Counts.lean#L22) | [Signature](firmas/Refinement.md#auditarbitraryrefinementjoint_counts) | [∅](axiomas.txt#L1922) |

## [Audit/Arbitrary/Refinement/Questions.lean](../Audit/Arbitrary/Refinement/Questions.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.answer_spec`](../Audit/Arbitrary/Refinement/Questions.lean#L25) | [Signature](firmas/Refinement.md#auditarbitraryrefinementanswer_spec) | [P](axiomas.txt#L1923) |
| [`Audit.Arbitrary.Refinement.pack_entry`](../Audit/Arbitrary/Refinement/Questions.lean#L50) | [Signature](firmas/Refinement.md#auditarbitraryrefinementpack_entry) | [P C Q](axiomas.txt#L1924) |
| [`Audit.Arbitrary.Refinement.pack_spec`](../Audit/Arbitrary/Refinement/Questions.lean#L56) | [Signature](firmas/Refinement.md#auditarbitraryrefinementpack_spec) | [P C Q](axiomas.txt#L1925) |
| [`Audit.Arbitrary.Refinement.mem_masks`](../Audit/Arbitrary/Refinement/Questions.lean#L64) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmem_masks) | [P Q](axiomas.txt#L1926) |
| [`Audit.Arbitrary.Refinement.mem_questions`](../Audit/Arbitrary/Refinement/Questions.lean#L70) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmem_questions) | [P Q](axiomas.txt#L1927) |
| [`Audit.Arbitrary.Refinement.sizes`](../Audit/Arbitrary/Refinement/Questions.lean#L77) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsizes) | [P C Q](axiomas.txt#L1928) |
| [`Audit.Arbitrary.Refinement.Identifies.restrict`](../Audit/Arbitrary/Refinement/Questions.lean#L93) | [Signature](firmas/Refinement.md#auditarbitraryrefinementidentifiesrestrict) | [∅](axiomas.txt#L1929) |
| [`Audit.Arbitrary.Refinement.within_yes`](../Audit/Arbitrary/Refinement/Questions.lean#L103) | [Signature](firmas/Refinement.md#auditarbitraryrefinementwithin_yes) | [P C Q](axiomas.txt#L1930) |
| [`Audit.Arbitrary.Refinement.within_no`](../Audit/Arbitrary/Refinement/Questions.lean#L109) | [Signature](firmas/Refinement.md#auditarbitraryrefinementwithin_no) | [P C Q](axiomas.txt#L1931) |
| [`Audit.Arbitrary.Refinement.leaf_bound`](../Audit/Arbitrary/Refinement/Questions.lean#L115) | [Signature](firmas/Refinement.md#auditarbitraryrefinementleaf_bound) | [P C Q](axiomas.txt#L1932) |
| [`Audit.Arbitrary.Refinement.capacity`](../Audit/Arbitrary/Refinement/Questions.lean#L126) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcapacity) | [P C Q](axiomas.txt#L1933) |

## [Audit/Arbitrary/Refinement/Lower.lean](../Audit/Arbitrary/Refinement/Lower.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.obstructed_spec`](../Audit/Arbitrary/Refinement/Lower.lean#L21) | [Signature](firmas/Refinement.md#auditarbitraryrefinementobstructed_spec) | [P C Q](axiomas.txt#L1934) |
| [`Audit.Arbitrary.Refinement.first_split`](../Audit/Arbitrary/Refinement/Lower.lean#L27) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfirst_split) | [P C Q](axiomas.txt#L1935) |
| [`Audit.Arbitrary.Refinement.Identifies.pad`](../Audit/Arbitrary/Refinement/Lower.lean#L38) | [Signature](firmas/Refinement.md#auditarbitraryrefinementidentifiespad) | [∅](axiomas.txt#L1936) |
| [`Audit.Arbitrary.Refinement.sharp_first`](../Audit/Arbitrary/Refinement/Lower.lean#L48) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsharp_first) | [∅](axiomas.txt#L1937) |
| [`Audit.Arbitrary.Refinement.unbalanced`](../Audit/Arbitrary/Refinement/Lower.lean#L51) | [Signature](firmas/Refinement.md#auditarbitraryrefinementunbalanced) | [P C Q](axiomas.txt#L1938) |
| [`Audit.Arbitrary.Refinement.nine_impossible`](../Audit/Arbitrary/Refinement/Lower.lean#L57) | [Signature](firmas/Refinement.md#auditarbitraryrefinementnine_impossible) | [P C Q](axiomas.txt#L1939) |
| [`Audit.Arbitrary.Refinement.adaptive_lower`](../Audit/Arbitrary/Refinement/Lower.lean#L63) | [Signature](firmas/Refinement.md#auditarbitraryrefinementadaptive_lower) | [P C Q](axiomas.txt#L1940) |

## [Audit/Arbitrary/Refinement/Search.lean](../Audit/Arbitrary/Refinement/Search.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.singleton_tree`](../Audit/Arbitrary/Refinement/Search.lean#L48) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsingleton_tree) | [P](axiomas.txt#L1941) |
| [`Audit.Arbitrary.Refinement.succeeds_sound`](../Audit/Arbitrary/Refinement/Search.lean#L57) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsucceeds_sound) | [P](axiomas.txt#L1942) |
| [`Audit.Arbitrary.Refinement.first_choice`](../Audit/Arbitrary/Refinement/Search.lean#L78) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfirst_choice) | [∅](axiomas.txt#L1943) |
| [`Audit.Arbitrary.Refinement.greedy_ten`](../Audit/Arbitrary/Refinement/Search.lean#L83) | [Signature](firmas/Refinement.md#auditarbitraryrefinementgreedy_ten) | [∅](axiomas.txt#L1944) |
| [`Audit.Arbitrary.Refinement.ten_suffice`](../Audit/Arbitrary/Refinement/Search.lean#L85) | [Signature](firmas/Refinement.md#auditarbitraryrefinementten_suffice) | [P C Q](axiomas.txt#L1945) |
| [`Audit.Arbitrary.Refinement.adaptive_iff`](../Audit/Arbitrary/Refinement/Search.lean#L89) | [Signature](firmas/Refinement.md#auditarbitraryrefinementadaptive_iff) | [P C Q](axiomas.txt#L1946) |

## [Audit/Arbitrary/Refinement/Panel.lean](../Audit/Arbitrary/Refinement/Panel.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.fixed_upper`](../Audit/Arbitrary/Refinement/Panel.lean#L20) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfixed_upper) | [P Q](axiomas.txt#L1947) |
| [`Audit.Arbitrary.Refinement.only_hit`](../Audit/Arbitrary/Refinement/Panel.lean#L45) | [Signature](firmas/Refinement.md#auditarbitraryrefinementonly_hit) | [P C Q](axiomas.txt#L1948) |
| [`Audit.Arbitrary.Refinement.fixed_lower`](../Audit/Arbitrary/Refinement/Panel.lean#L56) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfixed_lower) | [P C Q](axiomas.txt#L1949) |
| [`Audit.Arbitrary.Refinement.adaptive_upper`](../Audit/Arbitrary/Refinement/Panel.lean#L78) | [Signature](firmas/Refinement.md#auditarbitraryrefinementadaptive_upper) | [P](axiomas.txt#L1950) |
| [`Audit.Arbitrary.Refinement.adaptive_size`](../Audit/Arbitrary/Refinement/Panel.lean#L82) | [Signature](firmas/Refinement.md#auditarbitraryrefinementadaptive_size) | [P C Q](axiomas.txt#L1951) |

## [Audit/Arbitrary/Refinement/Letters.lean](../Audit/Arbitrary/Refinement/Letters.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.letter_sub`](../Audit/Arbitrary/Refinement/Letters.lean#L22) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_sub) | [∅](axiomas.txt#L1952) |
| [`Audit.Arbitrary.Refinement.letter_codes`](../Audit/Arbitrary/Refinement/Letters.lean#L26) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_codes) | [P C Q](axiomas.txt#L1953) |
| [`Audit.Arbitrary.Refinement.letter_all`](../Audit/Arbitrary/Refinement/Letters.lean#L34) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_all) | [P C Q](axiomas.txt#L1954) |
| [`Audit.Arbitrary.Refinement.letter_quiet_iff`](../Audit/Arbitrary/Refinement/Letters.lean#L41) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_quiet_iff) | [P C Q](axiomas.txt#L1955) |
| [`Audit.Arbitrary.Refinement.letter_certificate`](../Audit/Arbitrary/Refinement/Letters.lean#L71) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_certificate) | [∅](axiomas.txt#L1956) |
| [`Audit.Arbitrary.Refinement.letter_fixed`](../Audit/Arbitrary/Refinement/Letters.lean#L75) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_fixed) | [P C Q](axiomas.txt#L1957) |
| [`Audit.Arbitrary.Refinement.letter_adaptive`](../Audit/Arbitrary/Refinement/Letters.lean#L81) | [Signature](firmas/Refinement.md#auditarbitraryrefinementletter_adaptive) | [P C Q](axiomas.txt#L1958) |

## [Audit/Arbitrary/Refinement/ModalLimits.lean](../Audit/Arbitrary/Refinement/ModalLimits.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.omission`](../Audit/Arbitrary/Refinement/ModalLimits.lean#L33) | [Signature](firmas/Refinement.md#auditarbitraryrefinementomission) | [P C Q](axiomas.txt#L1959) |
| [`Audit.Arbitrary.Refinement.interpolates`](../Audit/Arbitrary/Refinement/ModalLimits.lean#L40) | [Signature](firmas/Refinement.md#auditarbitraryrefinementinterpolates) | [P C Q](axiomas.txt#L1960) |
| [`Audit.Arbitrary.Refinement.splits`](../Audit/Arbitrary/Refinement/ModalLimits.lean#L49) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsplits) | [P C Q](axiomas.txt#L1961) |
| [`Audit.Arbitrary.Refinement.joins`](../Audit/Arbitrary/Refinement/ModalLimits.lean#L92) | [Signature](firmas/Refinement.md#auditarbitraryrefinementjoins) | [P C Q](axiomas.txt#L1962) |
| [`Audit.Arbitrary.Refinement.modal_necessary`](../Audit/Arbitrary/Refinement/ModalLimits.lean#L126) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_necessary) | [P C Q](axiomas.txt#L1963) |

## [Audit/Arbitrary/Refinement/ModalModels.lean](../Audit/Arbitrary/Refinement/ModalModels.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.family_stable`](../Audit/Arbitrary/Refinement/ModalModels.lean#L49) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfamily_stable) | [P C Q](axiomas.txt#L1964) |
| [`Audit.Arbitrary.Refinement.logic_system`](../Audit/Arbitrary/Refinement/ModalModels.lean#L55) | [Signature](firmas/Refinement.md#auditarbitraryrefinementlogic_system) | [P C Q](axiomas.txt#L1965) |
| [`Audit.Arbitrary.Refinement.witness_component`](../Audit/Arbitrary/Refinement/ModalModels.lean#L61) | [Signature](firmas/Refinement.md#auditarbitraryrefinementwitness_component) | [∅](axiomas.txt#L1966) |
| [`Audit.Arbitrary.Refinement.witness_covers`](../Audit/Arbitrary/Refinement/ModalModels.lean#L66) | [Signature](firmas/Refinement.md#auditarbitraryrefinementwitness_covers) | [∅](axiomas.txt#L1967) |
| [`Audit.Arbitrary.Refinement.witness_admits`](../Audit/Arbitrary/Refinement/ModalModels.lean#L72) | [Signature](firmas/Refinement.md#auditarbitraryrefinementwitness_admits) | [P C Q](axiomas.txt#L1968) |
| [`Audit.Arbitrary.Refinement.candidate_of_cover`](../Audit/Arbitrary/Refinement/ModalModels.lean#L81) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcandidate_of_cover) | [P C Q](axiomas.txt#L1969) |
| [`Audit.Arbitrary.Refinement.forced_pos`](../Audit/Arbitrary/Refinement/ModalModels.lean#L89) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforced_pos) | [P C Q](axiomas.txt#L1970) |
| [`Audit.Arbitrary.Refinement.forced_neg`](../Audit/Arbitrary/Refinement/ModalModels.lean#L96) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforced_neg) | [P C Q](axiomas.txt#L1971) |
| [`Audit.Arbitrary.Refinement.model_plan`](../Audit/Arbitrary/Refinement/ModalModels.lean#L105) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodel_plan) | [P C Q](axiomas.txt#L1972) |

## [Audit/Arbitrary/Refinement/ModalClassification.lean](../Audit/Arbitrary/Refinement/ModalClassification.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.some_name`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L19) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsome_name) | [P](axiomas.txt#L1973) |
| [`Audit.Arbitrary.Refinement.some_letter`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L33) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsome_letter) | [P](axiomas.txt#L1974) |
| [`Audit.Arbitrary.Refinement.minus`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L45) | [Signature](firmas/Refinement.md#auditarbitraryrefinementminus) | [∅](axiomas.txt#L1975) |
| [`Audit.Arbitrary.Refinement.matches_bit`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L47) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmatches_bit) | [P](axiomas.txt#L1976) |
| [`Audit.Arbitrary.Refinement.table_bit`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L55) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtable_bit) | [P](axiomas.txt#L1977) |
| [`Audit.Arbitrary.Refinement.clean_spec`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L84) | [Signature](firmas/Refinement.md#auditarbitraryrefinementclean_spec) | [P Q](axiomas.txt#L1978) |
| [`Audit.Arbitrary.Refinement.edge_spec`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L88) | [Signature](firmas/Refinement.md#auditarbitraryrefinementedge_spec) | [P Q](axiomas.txt#L1979) |
| [`Audit.Arbitrary.Refinement.candidate_spec`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L93) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcandidate_spec) | [P Q](axiomas.txt#L1980) |
| [`Audit.Arbitrary.Refinement.forced_spec`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L98) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforced_spec) | [P Q](axiomas.txt#L1981) |
| [`Audit.Arbitrary.Refinement.adequate_spec`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L104) | [Signature](firmas/Refinement.md#auditarbitraryrefinementadequate_spec) | [P Q](axiomas.txt#L1982) |
| [`Audit.Arbitrary.Refinement.in_modal`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L118) | [Signature](firmas/Refinement.md#auditarbitraryrefinementin_modal) | [P C Q](axiomas.txt#L1983) |
| [`Audit.Arbitrary.Refinement.modal_certificate`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L125) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_certificate) | [∅](axiomas.txt#L1984) |
| [`Audit.Arbitrary.Refinement.modal_adequate`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L128) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_adequate) | [P C Q](axiomas.txt#L1985) |
| [`Audit.Arbitrary.Refinement.modal_exact`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L134) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_exact) | [P C Q](axiomas.txt#L1986) |
| [`Audit.Arbitrary.Refinement.modal_membership`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L143) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_membership) | [P C Q](axiomas.txt#L1987) |
| [`Audit.Arbitrary.Refinement.modal_distinct`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L151) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_distinct) | [P Q](axiomas.txt#L1988) |
| [`Audit.Arbitrary.Refinement.independent`](../Audit/Arbitrary/Refinement/ModalClassification.lean#L156) | [Signature](firmas/Refinement.md#auditarbitraryrefinementindependent) | [P C Q](axiomas.txt#L1989) |

## [Audit/Arbitrary/Refinement/ModalJoint.lean](../Audit/Arbitrary/Refinement/ModalJoint.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.clean_iff`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L25) | [Signature](firmas/Refinement.md#auditarbitraryrefinementclean_iff) | [P C Q](axiomas.txt#L1990) |
| [`Audit.Arbitrary.Refinement.modal_bounds`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L32) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_bounds) | [P C Q](axiomas.txt#L1991) |
| [`Audit.Arbitrary.Refinement.output_arrows`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L43) | [Signature](firmas/Refinement.md#auditarbitraryrefinementoutput_arrows) | [∅](axiomas.txt#L1992) |
| [`Audit.Arbitrary.Refinement.model_demands`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L56) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodel_demands) | [∅](axiomas.txt#L1993) |
| [`Audit.Arbitrary.Refinement.silence_plan`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L71) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsilence_plan) | [P C Q](axiomas.txt#L1994) |
| [`Audit.Arbitrary.Refinement.no_reading_case`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L76) | [Signature](firmas/Refinement.md#auditarbitraryrefinementno_reading_case) | [P C Q](axiomas.txt#L1995) |
| [`Audit.Arbitrary.Refinement.modal_joint_iff`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L86) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_joint_iff) | [P C Q](axiomas.txt#L1996) |
| [`Audit.Arbitrary.Refinement.modal_joint`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L120) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_joint) | [P C Q](axiomas.txt#L1997) |
| [`Audit.Arbitrary.Refinement.modal_unique`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L126) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_unique) | [P Q](axiomas.txt#L1998) |
| [`Audit.Arbitrary.Refinement.modal_by_output`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L131) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_by_output) | [∅](axiomas.txt#L1999) |
| [`Audit.Arbitrary.Refinement.modal_joint_count`](../Audit/Arbitrary/Refinement/ModalJoint.lean#L133) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_joint_count) | [∅](axiomas.txt#L2000) |

## [Audit/Arbitrary/Refinement/Projection.lean](../Audit/Arbitrary/Refinement/Projection.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.coarse_get`](../Audit/Arbitrary/Refinement/Projection.lean#L22) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoarse_get) | [∅](axiomas.txt#L2001) |
| [`Audit.Arbitrary.Refinement.coarse_live`](../Audit/Arbitrary/Refinement/Projection.lean#L25) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoarse_live) | [∅](axiomas.txt#L2002) |
| [`Audit.Arbitrary.Refinement.coarse_clean`](../Audit/Arbitrary/Refinement/Projection.lean#L30) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoarse_clean) | [P Q](axiomas.txt#L2003) |
| [`Audit.Arbitrary.Refinement.coarse_spectra`](../Audit/Arbitrary/Refinement/Projection.lean#L38) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoarse_spectra) | [P C Q](axiomas.txt#L2004) |
| [`Audit.Arbitrary.Refinement.coarse_unique`](../Audit/Arbitrary/Refinement/Projection.lean#L47) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcoarse_unique) | [P C Q](axiomas.txt#L2005) |
| [`Audit.Arbitrary.Refinement.forget_plain`](../Audit/Arbitrary/Refinement/Projection.lean#L53) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforget_plain) | [P C Q](axiomas.txt#L2006) |
| [`Audit.Arbitrary.Refinement.forget_letters`](../Audit/Arbitrary/Refinement/Projection.lean#L65) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforget_letters) | [P C Q](axiomas.txt#L2007) |
| [`Audit.Arbitrary.Refinement.forget_modal`](../Audit/Arbitrary/Refinement/Projection.lean#L77) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforget_modal) | [P C Q](axiomas.txt#L2008) |
| [`Audit.Arbitrary.Refinement.regular_preimages`](../Audit/Arbitrary/Refinement/Projection.lean#L92) | [Signature](firmas/Refinement.md#auditarbitraryrefinementregular_preimages) | [∅](axiomas.txt#L2009) |
| [`Audit.Arbitrary.Refinement.forget_regular`](../Audit/Arbitrary/Refinement/Projection.lean#L97) | [Signature](firmas/Refinement.md#auditarbitraryrefinementforget_regular) | [P C Q](axiomas.txt#L2010) |

## [Audit/Arbitrary/Refinement/ModalTests.lean](../Audit/Arbitrary/Refinement/ModalTests.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.modal_sub`](../Audit/Arbitrary/Refinement/ModalTests.lean#L22) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_sub) | [∅](axiomas.txt#L2011) |
| [`Audit.Arbitrary.Refinement.modal_codes`](../Audit/Arbitrary/Refinement/ModalTests.lean#L26) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_codes) | [P C Q](axiomas.txt#L2012) |
| [`Audit.Arbitrary.Refinement.modal_all`](../Audit/Arbitrary/Refinement/ModalTests.lean#L31) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_all) | [P C Q](axiomas.txt#L2013) |
| [`Audit.Arbitrary.Refinement.modal_quiet_iff`](../Audit/Arbitrary/Refinement/ModalTests.lean#L37) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_quiet_iff) | [P C Q](axiomas.txt#L2014) |
| [`Audit.Arbitrary.Refinement.modal_test_certificate`](../Audit/Arbitrary/Refinement/ModalTests.lean#L62) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_test_certificate) | [∅](axiomas.txt#L2015) |
| [`Audit.Arbitrary.Refinement.modal_fixed`](../Audit/Arbitrary/Refinement/ModalTests.lean#L66) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_fixed) | [P C Q](axiomas.txt#L2016) |
| [`Audit.Arbitrary.Refinement.modal_adaptive`](../Audit/Arbitrary/Refinement/ModalTests.lean#L76) | [Signature](firmas/Refinement.md#auditarbitraryrefinementmodal_adaptive) | [P C Q](axiomas.txt#L2017) |

## [Audit/Arbitrary/Refinement/TwoConclusions.lean](../Audit/Arbitrary/Refinement/TwoConclusions.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.cut_one`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L14) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcut_one) | [P Q](axiomas.txt#L2018) |
| [`Audit.Arbitrary.Refinement.instantiate`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L18) | [Signature](firmas/Refinement.md#auditarbitraryrefinementinstantiate) | [P](axiomas.txt#L2019) |
| [`Audit.Arbitrary.Refinement.positive_schema`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L38) | [Signature](firmas/Refinement.md#auditarbitraryrefinementpositive_schema) | [P](axiomas.txt#L2020) |
| [`Audit.Arbitrary.Refinement.paper_guard`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L43) | [Signature](firmas/Refinement.md#auditarbitraryrefinementpaper_guard) | [P Q](axiomas.txt#L2021) |
| [`Audit.Arbitrary.Refinement.each_iff_goal`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L57) | [Signature](firmas/Refinement.md#auditarbitraryrefinementeach_iff_goal) | [P Q](axiomas.txt#L2022) |
| [`Audit.Arbitrary.Refinement.objection_guard`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L62) | [Signature](firmas/Refinement.md#auditarbitraryrefinementobjection_guard) | [P](axiomas.txt#L2023) |
| [`Audit.Arbitrary.Refinement.second_objection_iff`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L74) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsecond_objection_iff) | [P Q](axiomas.txt#L2024) |
| [`Audit.Arbitrary.Refinement.second_objection_forces`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L87) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsecond_objection_forces) | [P Q](axiomas.txt#L2025) |
| [`Audit.Arbitrary.Refinement.first_assertion_test`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L98) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfirst_assertion_test) | [P Q](axiomas.txt#L2026) |
| [`Audit.Arbitrary.Refinement.first_objection_test`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L105) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfirst_objection_test) | [P](axiomas.txt#L2027) |
| [`Audit.Arbitrary.Refinement.fresh_test`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L113) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfresh_test) | [P Q](axiomas.txt#L2028) |
| [`Audit.Arbitrary.Refinement.universal_test`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L127) | [Signature](firmas/Refinement.md#auditarbitraryrefinementuniversal_test) | [P Q](axiomas.txt#L2029) |
| [`Audit.Arbitrary.Refinement.universal_sees`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L135) | [Signature](firmas/Refinement.md#auditarbitraryrefinementuniversal_sees) | [∅](axiomas.txt#L2030) |
| [`Audit.Arbitrary.Refinement.excludes_opposed`](../Audit/Arbitrary/Refinement/TwoConclusions.lean#L141) | [Signature](firmas/Refinement.md#auditarbitraryrefinementexcludes_opposed) | [P Q](axiomas.txt#L2031) |

## [Audit/Arbitrary/Refinement/NamedTriviality.lean](../Audit/Arbitrary/Refinement/NamedTriviality.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.isolated_eval`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L19) | [Signature](firmas/Refinement.md#auditarbitraryrefinementisolated_eval) | [∅](axiomas.txt#L2032) |
| [`Audit.Arbitrary.Refinement.islands_stable`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L43) | [Signature](firmas/Refinement.md#auditarbitraryrefinementislands_stable) | [P C Q](axiomas.txt#L2033) |
| [`Audit.Arbitrary.Refinement.shore_model`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L52) | [Signature](firmas/Refinement.md#auditarbitraryrefinementshore_model) | [∅](axiomas.txt#L2034) |
| [`Audit.Arbitrary.Refinement.shore_context`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L56) | [Signature](firmas/Refinement.md#auditarbitraryrefinementshore_context) | [P](axiomas.txt#L2035) |
| [`Audit.Arbitrary.Refinement.island_system`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L61) | [Signature](firmas/Refinement.md#auditarbitraryrefinementisland_system) | [P C Q](axiomas.txt#L2036) |
| [`Audit.Arbitrary.Refinement.island_second`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L73) | [Signature](firmas/Refinement.md#auditarbitraryrefinementisland_second) | [∅](axiomas.txt#L2037) |
| [`Audit.Arbitrary.Refinement.island_not_local`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L79) | [Signature](firmas/Refinement.md#auditarbitraryrefinementisland_not_local) | [P](axiomas.txt#L2038) |
| [`Audit.Arbitrary.Refinement.island_not_theorem`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L84) | [Signature](firmas/Refinement.md#auditarbitraryrefinementisland_not_theorem) | [∅](axiomas.txt#L2039) |
| [`Audit.Arbitrary.Refinement.agreement_answers`](../Audit/Arbitrary/Refinement/NamedTriviality.lean#L94) | [Signature](firmas/Refinement.md#auditarbitraryrefinementagreement_answers) | [P Q](axiomas.txt#L2040) |

## [Audit/Arbitrary/Refinement/FourSigns.lean](../Audit/Arbitrary/Refinement/FourSigns.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.inactive_eq`](../Audit/Arbitrary/Refinement/FourSigns.lean#L17) | [Signature](firmas/Refinement.md#auditarbitraryrefinementinactive_eq) | [P Q](axiomas.txt#L2041) |
| [`Audit.Arbitrary.Refinement.inactive_of_source`](../Audit/Arbitrary/Refinement/FourSigns.lean#L22) | [Signature](firmas/Refinement.md#auditarbitraryrefinementinactive_of_source) | [P](axiomas.txt#L2042) |
| [`Audit.Arbitrary.Refinement.extra_of_second`](../Audit/Arbitrary/Refinement/FourSigns.lean#L36) | [Signature](firmas/Refinement.md#auditarbitraryrefinementextra_of_second) | [P Q](axiomas.txt#L2043) |
| [`Audit.Arbitrary.Refinement.both_empty`](../Audit/Arbitrary/Refinement/FourSigns.lean#L42) | [Signature](firmas/Refinement.md#auditarbitraryrefinementboth_empty) | [P C Q](axiomas.txt#L2044) |
| [`Audit.Arbitrary.Refinement.four_signs_iff`](../Audit/Arbitrary/Refinement/FourSigns.lean#L56) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfour_signs_iff) | [P C Q](axiomas.txt#L2045) |
| [`Audit.Arbitrary.Refinement.empty_iff`](../Audit/Arbitrary/Refinement/FourSigns.lean#L72) | [Signature](firmas/Refinement.md#auditarbitraryrefinementempty_iff) | [P C Q](axiomas.txt#L2046) |
| [`Audit.Arbitrary.Refinement.signed_spec`](../Audit/Arbitrary/Refinement/FourSigns.lean#L89) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsigned_spec) | [P C Q](axiomas.txt#L2047) |
| [`Audit.Arbitrary.Refinement.signed_unique`](../Audit/Arbitrary/Refinement/FourSigns.lean#L101) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsigned_unique) | [P Q](axiomas.txt#L2048) |
| [`Audit.Arbitrary.Refinement.signed_count`](../Audit/Arbitrary/Refinement/FourSigns.lean#L112) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsigned_count) | [∅](axiomas.txt#L2049) |

## [Audit/Arbitrary/Refinement/SourceRules.lean](../Audit/Arbitrary/Refinement/SourceRules.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.source_preorder`](../Audit/Arbitrary/Refinement/SourceRules.lean#L21) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_preorder) | [P Q](axiomas.txt#L2050) |
| [`Audit.Arbitrary.Refinement.source_positive`](../Audit/Arbitrary/Refinement/SourceRules.lean#L27) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_positive) | [∅](axiomas.txt#L2051) |
| [`Audit.Arbitrary.Refinement.source_negative`](../Audit/Arbitrary/Refinement/SourceRules.lean#L31) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_negative) | [P Q](axiomas.txt#L2052) |
| [`Audit.Arbitrary.Refinement.from_A`](../Audit/Arbitrary/Refinement/SourceRules.lean#L47) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfrom_a) | [P Q](axiomas.txt#L2053) |
| [`Audit.Arbitrary.Refinement.from_B`](../Audit/Arbitrary/Refinement/SourceRules.lean#L51) | [Signature](firmas/Refinement.md#auditarbitraryrefinementfrom_b) | [P Q](axiomas.txt#L2054) |
| [`Audit.Arbitrary.Refinement.article_disputed`](../Audit/Arbitrary/Refinement/SourceRules.lean#L65) | [Signature](firmas/Refinement.md#auditarbitraryrefinementarticle_disputed) | [∅](axiomas.txt#L2055) |
| [`Audit.Arbitrary.Refinement.barrier_disputed`](../Audit/Arbitrary/Refinement/SourceRules.lean#L68) | [Signature](firmas/Refinement.md#auditarbitraryrefinementbarrier_disputed) | [∅](axiomas.txt#L2056) |
| [`Audit.Arbitrary.Refinement.table_disputed`](../Audit/Arbitrary/Refinement/SourceRules.lean#L70) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtable_disputed) | [P C Q](axiomas.txt#L2057) |
| [`Audit.Arbitrary.Refinement.unopposed_stable`](../Audit/Arbitrary/Refinement/SourceRules.lean#L79) | [Signature](firmas/Refinement.md#auditarbitraryrefinementunopposed_stable) | [P Q](axiomas.txt#L2058) |
| [`Audit.Arbitrary.Refinement.cone_model`](../Audit/Arbitrary/Refinement/SourceRules.lean#L92) | [Signature](firmas/Refinement.md#auditarbitraryrefinementcone_model) | [P Q](axiomas.txt#L2059) |
| [`Audit.Arbitrary.Refinement.transport_formula`](../Audit/Arbitrary/Refinement/SourceRules.lean#L99) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtransport_formula) | [P Q](axiomas.txt#L2060) |
| [`Audit.Arbitrary.Refinement.trim_system`](../Audit/Arbitrary/Refinement/SourceRules.lean#L107) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtrim_system) | [P Q](axiomas.txt#L2061) |
| [`Audit.Arbitrary.Refinement.trim_modal`](../Audit/Arbitrary/Refinement/SourceRules.lean#L118) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtrim_modal) | [∅](axiomas.txt#L2062) |
| [`Audit.Arbitrary.Refinement.trim_source`](../Audit/Arbitrary/Refinement/SourceRules.lean#L123) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtrim_source) | [P Q](axiomas.txt#L2063) |
| [`Audit.Arbitrary.Refinement.trim_disputed`](../Audit/Arbitrary/Refinement/SourceRules.lean#L132) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtrim_disputed) | [∅](axiomas.txt#L2064) |
| [`Audit.Arbitrary.Refinement.trim_admits`](../Audit/Arbitrary/Refinement/SourceRules.lean#L137) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtrim_admits) | [P C Q](axiomas.txt#L2065) |
| [`Audit.Arbitrary.Refinement.trim_plan`](../Audit/Arbitrary/Refinement/SourceRules.lean#L143) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtrim_plan) | [P C Q](axiomas.txt#L2066) |
| [`Audit.Arbitrary.Refinement.selection_iff`](../Audit/Arbitrary/Refinement/SourceRules.lean#L151) | [Signature](firmas/Refinement.md#auditarbitraryrefinementselection_iff) | [P Q](axiomas.txt#L2067) |
| [`Audit.Arbitrary.Refinement.selection_goal`](../Audit/Arbitrary/Refinement/SourceRules.lean#L162) | [Signature](firmas/Refinement.md#auditarbitraryrefinementselection_goal) | [P Q](axiomas.txt#L2068) |
| [`Audit.Arbitrary.Refinement.source_realization`](../Audit/Arbitrary/Refinement/SourceRules.lean#L184) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_realization) | [P C Q](axiomas.txt#L2069) |
| [`Audit.Arbitrary.Refinement.remove_all_sources`](../Audit/Arbitrary/Refinement/SourceRules.lean#L200) | [Signature](firmas/Refinement.md#auditarbitraryrefinementremove_all_sources) | [P C Q](axiomas.txt#L2070) |

## [Audit/Arbitrary/Refinement/Selection.lean](../Audit/Arbitrary/Refinement/Selection.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.Record.exactSigns`](../Audit/Arbitrary/Refinement/Selection.lean#L24) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordexactsigns) | [P Q](axiomas.txt#L2071) |
| [`Audit.Arbitrary.Refinement.record_iff`](../Audit/Arbitrary/Refinement/Selection.lean#L28) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecord_iff) | [P Q](axiomas.txt#L2072) |
| [`Audit.Arbitrary.Refinement.Record.trimmed`](../Audit/Arbitrary/Refinement/Selection.lean#L33) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordtrimmed) | [P C Q](axiomas.txt#L2073) |
| [`Audit.Arbitrary.Refinement.Record.sources`](../Audit/Arbitrary/Refinement/Selection.lean#L40) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordsources) | [P Q](axiomas.txt#L2074) |
| [`Audit.Arbitrary.Refinement.shared_source`](../Audit/Arbitrary/Refinement/Selection.lean#L45) | [Signature](firmas/Refinement.md#auditarbitraryrefinementshared_source) | [P Q](axiomas.txt#L2075) |
| [`Audit.Arbitrary.Refinement.island_source`](../Audit/Arbitrary/Refinement/Selection.lean#L50) | [Signature](firmas/Refinement.md#auditarbitraryrefinementisland_source) | [P Q](axiomas.txt#L2076) |
| [`Audit.Arbitrary.Refinement.unrestricted_source`](../Audit/Arbitrary/Refinement/Selection.lean#L55) | [Signature](firmas/Refinement.md#auditarbitraryrefinementunrestricted_source) | [P Q](axiomas.txt#L2077) |
| [`Audit.Arbitrary.Refinement.live_choice`](../Audit/Arbitrary/Refinement/Selection.lean#L62) | [Signature](firmas/Refinement.md#auditarbitraryrefinementlive_choice) | [P C Q](axiomas.txt#L2078) |
| [`Audit.Arbitrary.Refinement.selectable_live`](../Audit/Arbitrary/Refinement/Selection.lean#L93) | [Signature](firmas/Refinement.md#auditarbitraryrefinementselectable_live) | [P C Q](axiomas.txt#L2079) |
| [`Audit.Arbitrary.Refinement.selectable_inactive`](../Audit/Arbitrary/Refinement/Selection.lean#L97) | [Signature](firmas/Refinement.md#auditarbitraryrefinementselectable_inactive) | [P C Q](axiomas.txt#L2080) |
| [`Audit.Arbitrary.Refinement.selectable_iff`](../Audit/Arbitrary/Refinement/Selection.lean#L117) | [Signature](firmas/Refinement.md#auditarbitraryrefinementselectable_iff) | [P C Q](axiomas.txt#L2081) |
| [`Audit.Arbitrary.Refinement.toZero_preorder`](../Audit/Arbitrary/Refinement/Selection.lean#L133) | [Signature](firmas/Refinement.md#auditarbitraryrefinementtozero_preorder) | [∅](axiomas.txt#L2082) |
| [`Audit.Arbitrary.Refinement.selects_toZero`](../Audit/Arbitrary/Refinement/Selection.lean#L147) | [Signature](firmas/Refinement.md#auditarbitraryrefinementselects_tozero) | [P Q](axiomas.txt#L2083) |
| [`Audit.Arbitrary.Refinement.independent_selection`](../Audit/Arbitrary/Refinement/Selection.lean#L154) | [Signature](firmas/Refinement.md#auditarbitraryrefinementindependent_selection) | [P C Q](axiomas.txt#L2084) |
| [`Audit.Arbitrary.Refinement.source_profiles`](../Audit/Arbitrary/Refinement/Selection.lean#L176) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_profiles) | [P C Q](axiomas.txt#L2085) |
| [`Audit.Arbitrary.Refinement.source_spec`](../Audit/Arbitrary/Refinement/Selection.lean#L190) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_spec) | [P C Q](axiomas.txt#L2086) |
| [`Audit.Arbitrary.Refinement.source_unique`](../Audit/Arbitrary/Refinement/Selection.lean#L201) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_unique) | [P Q](axiomas.txt#L2087) |
| [`Audit.Arbitrary.Refinement.source_count`](../Audit/Arbitrary/Refinement/Selection.lean#L211) | [Signature](firmas/Refinement.md#auditarbitraryrefinementsource_count) | [P C Q](axiomas.txt#L2088) |

## Additional declarations in [Audit/Arbitrary/Refinement/Selection.lean](../Audit/Arbitrary/Refinement/Selection.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Refinement.Record.system`](../Audit/Arbitrary/Refinement/Selection.lean#L17) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordsystem) | [∅](axiomas.txt#L2089) |
| [`Audit.Arbitrary.Refinement.Record.modal`](../Audit/Arbitrary/Refinement/Selection.lean#L18) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordmodal) | [∅](axiomas.txt#L2090) |
| [`Audit.Arbitrary.Refinement.Record.policy`](../Audit/Arbitrary/Refinement/Selection.lean#L19) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordpolicy) | [∅](axiomas.txt#L2091) |
| [`Audit.Arbitrary.Refinement.Record.positive`](../Audit/Arbitrary/Refinement/Selection.lean#L20) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordpositive) | [∅](axiomas.txt#L2092) |
| [`Audit.Arbitrary.Refinement.Record.negative`](../Audit/Arbitrary/Refinement/Selection.lean#L21) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordnegative) | [∅](axiomas.txt#L2093) |
| [`Audit.Arbitrary.Refinement.Record.second`](../Audit/Arbitrary/Refinement/Selection.lean#L22) | [Signature](firmas/Refinement.md#auditarbitraryrefinementrecordsecond) | [∅](axiomas.txt#L2094) |

## [Audit/Arbitrary/Observation/Terms.lean](../Audit/Arbitrary/Observation/Terms.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.view_of_closed`](../Audit/Arbitrary/Observation/Terms.lean#L58) | [Signature](firmas/Observation.md#auditarbitraryobservationview_of_closed) | [∅](axiomas.txt#L2095) |
| [`Audit.Arbitrary.Observation.direct_sound`](../Audit/Arbitrary/Observation/Terms.lean#L62) | [Signature](firmas/Observation.md#auditarbitraryobservationdirect_sound) | [P Q](axiomas.txt#L2096) |
| [`Audit.Arbitrary.Observation.projects_view`](../Audit/Arbitrary/Observation/Terms.lean#L70) | [Signature](firmas/Observation.md#auditarbitraryobservationprojects_view) | [∅](axiomas.txt#L2097) |
| [`Audit.Arbitrary.Observation.lift_inputs`](../Audit/Arbitrary/Observation/Terms.lean#L76) | [Signature](firmas/Observation.md#auditarbitraryobservationlift_inputs) | [P Q](axiomas.txt#L2098) |
| [`Audit.Arbitrary.Observation.finite_visible`](../Audit/Arbitrary/Observation/Terms.lean#L87) | [Signature](firmas/Observation.md#auditarbitraryobservationfinite_visible) | [P Q](axiomas.txt#L2099) |
| [`Audit.Arbitrary.Observation.views_admissible`](../Audit/Arbitrary/Observation/Terms.lean#L105) | [Signature](firmas/Observation.md#auditarbitraryobservationviews_admissible) | [P Q](axiomas.txt#L2100) |
| [`Audit.Arbitrary.Observation.satisfies_all`](../Audit/Arbitrary/Observation/Terms.lean#L113) | [Signature](firmas/Observation.md#auditarbitraryobservationsatisfies_all) | [∅](axiomas.txt#L2101) |
| [`Audit.Arbitrary.Observation.regular_direct`](../Audit/Arbitrary/Observation/Terms.lean#L116) | [Signature](firmas/Observation.md#auditarbitraryobservationregular_direct) | [P Q](axiomas.txt#L2102) |
| [`Audit.Arbitrary.Observation.interpret_literal`](../Audit/Arbitrary/Observation/Terms.lean#L127) | [Signature](firmas/Observation.md#auditarbitraryobservationinterpret_literal) | [∅](axiomas.txt#L2103) |
| [`Audit.Arbitrary.Observation.projects_rows`](../Audit/Arbitrary/Observation/Terms.lean#L130) | [Signature](firmas/Observation.md#auditarbitraryobservationprojects_rows) | [∅](axiomas.txt#L2104) |
| [`Audit.Arbitrary.Observation.views_policies`](../Audit/Arbitrary/Observation/Terms.lean#L138) | [Signature](firmas/Observation.md#auditarbitraryobservationviews_policies) | [P Q](axiomas.txt#L2105) |

## [Audit/Arbitrary/Observation/OneMarker.lean](../Audit/Arbitrary/Observation/OneMarker.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.marked_term`](../Audit/Arbitrary/Observation/OneMarker.lean#L33) | [Signature](firmas/Observation.md#auditarbitraryobservationmarked_term) | [P Q](axiomas.txt#L2106) |
| [`Audit.Arbitrary.Observation.erase_some`](../Audit/Arbitrary/Observation/OneMarker.lean#L43) | [Signature](firmas/Observation.md#auditarbitraryobservationerase_some) | [P](axiomas.txt#L2107) |
| [`Audit.Arbitrary.Observation.no_marker`](../Audit/Arbitrary/Observation/OneMarker.lean#L48) | [Signature](firmas/Observation.md#auditarbitraryobservationno_marker) | [P Q](axiomas.txt#L2108) |
| [`Audit.Arbitrary.Observation.marked_direct`](../Audit/Arbitrary/Observation/OneMarker.lean#L50) | [Signature](firmas/Observation.md#auditarbitraryobservationmarked_direct) | [P Q](axiomas.txt#L2109) |
| [`Audit.Arbitrary.Observation.mark_rule`](../Audit/Arbitrary/Observation/OneMarker.lean#L57) | [Signature](firmas/Observation.md#auditarbitraryobservationmark_rule) | [P](axiomas.txt#L2110) |
| [`Audit.Arbitrary.Observation.marked_closed`](../Audit/Arbitrary/Observation/OneMarker.lean#L70) | [Signature](firmas/Observation.md#auditarbitraryobservationmarked_closed) | [P Q](axiomas.txt#L2111) |
| [`Audit.Arbitrary.Observation.marked_views`](../Audit/Arbitrary/Observation/OneMarker.lean#L95) | [Signature](firmas/Observation.md#auditarbitraryobservationmarked_views) | [P Q](axiomas.txt#L2112) |
| [`Audit.Arbitrary.Observation.marked_nonexplosive`](../Audit/Arbitrary/Observation/OneMarker.lean#L120) | [Signature](firmas/Observation.md#auditarbitraryobservationmarked_nonexplosive) | [P](axiomas.txt#L2113) |
| [`Audit.Arbitrary.Observation.full_representation`](../Audit/Arbitrary/Observation/OneMarker.lean#L125) | [Signature](firmas/Observation.md#auditarbitraryobservationfull_representation) | [P Q](axiomas.txt#L2114) |
| [`Audit.Arbitrary.Observation.compress`](../Audit/Arbitrary/Observation/OneMarker.lean#L134) | [Signature](firmas/Observation.md#auditarbitraryobservationcompress) | [P Q](axiomas.txt#L2115) |

## [Audit/Arbitrary/Observation/NoMarker.lean](../Audit/Arbitrary/Observation/NoMarker.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.bare_term`](../Audit/Arbitrary/Observation/NoMarker.lean#L19) | [Signature](firmas/Observation.md#auditarbitraryobservationbare_term) | [∅](axiomas.txt#L2116) |
| [`Audit.Arbitrary.Observation.bare_direct`](../Audit/Arbitrary/Observation/NoMarker.lean#L27) | [Signature](firmas/Observation.md#auditarbitraryobservationbare_direct) | [P Q](axiomas.txt#L2117) |
| [`Audit.Arbitrary.Observation.bare_views`](../Audit/Arbitrary/Observation/NoMarker.lean#L33) | [Signature](firmas/Observation.md#auditarbitraryobservationbare_views) | [P Q](axiomas.txt#L2118) |
| [`Audit.Arbitrary.Observation.bare_complete`](../Audit/Arbitrary/Observation/NoMarker.lean#L42) | [Signature](firmas/Observation.md#auditarbitraryobservationbare_complete) | [P Q](axiomas.txt#L2119) |
| [`Audit.Arbitrary.Observation.bare_regular`](../Audit/Arbitrary/Observation/NoMarker.lean#L47) | [Signature](firmas/Observation.md#auditarbitraryobservationbare_regular) | [∅](axiomas.txt#L2120) |
| [`Audit.Arbitrary.Observation.regular_representation`](../Audit/Arbitrary/Observation/NoMarker.lean#L56) | [Signature](firmas/Observation.md#auditarbitraryobservationregular_representation) | [P Q](axiomas.txt#L2121) |
| [`Audit.Arbitrary.Observation.visible_failure`](../Audit/Arbitrary/Observation/NoMarker.lean#L72) | [Signature](firmas/Observation.md#auditarbitraryobservationvisible_failure) | [∅](axiomas.txt#L2122) |
| [`Audit.Arbitrary.Observation.failure_of_sound`](../Audit/Arbitrary/Observation/NoMarker.lean#L76) | [Signature](firmas/Observation.md#auditarbitraryobservationfailure_of_sound) | [P Q](axiomas.txt#L2123) |
| [`Audit.Arbitrary.Observation.failure_iff`](../Audit/Arbitrary/Observation/NoMarker.lean#L84) | [Signature](firmas/Observation.md#auditarbitraryobservationfailure_iff) | [P C Q](axiomas.txt#L2124) |
| [`Audit.Arbitrary.Observation.regular_compress`](../Audit/Arbitrary/Observation/NoMarker.lean#L94) | [Signature](firmas/Observation.md#auditarbitraryobservationregular_compress) | [P Q](axiomas.txt#L2125) |
| [`Audit.Arbitrary.Observation.hidden_needed`](../Audit/Arbitrary/Observation/NoMarker.lean#L102) | [Signature](firmas/Observation.md#auditarbitraryobservationhidden_needed) | [P C Q](axiomas.txt#L2126) |
| [`Audit.Arbitrary.Observation.anchored_admissible`](../Audit/Arbitrary/Observation/NoMarker.lean#L121) | [Signature](firmas/Observation.md#auditarbitraryobservationanchored_admissible) | [P Q](axiomas.txt#L2127) |
| [`Audit.Arbitrary.Observation.empty_projected`](../Audit/Arbitrary/Observation/NoMarker.lean#L129) | [Signature](firmas/Observation.md#auditarbitraryobservationempty_projected) | [P Q](axiomas.txt#L2128) |
| [`Audit.Arbitrary.Observation.one_is_sharp`](../Audit/Arbitrary/Observation/NoMarker.lean#L135) | [Signature](firmas/Observation.md#auditarbitraryobservationone_is_sharp) | [P C Q](axiomas.txt#L2129) |

## [Audit/Arbitrary/Observation/Reports.lean](../Audit/Arbitrary/Observation/Reports.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.direct_pair`](../Audit/Arbitrary/Observation/Reports.lean#L29) | [Signature](firmas/Observation.md#auditarbitraryobservationdirect_pair) | [∅](axiomas.txt#L2130) |
| [`Audit.Arbitrary.Observation.pair_sound`](../Audit/Arbitrary/Observation/Reports.lean#L33) | [Signature](firmas/Observation.md#auditarbitraryobservationpair_sound) | [∅](axiomas.txt#L2131) |
| [`Audit.Arbitrary.Observation.disputed_separation`](../Audit/Arbitrary/Observation/Reports.lean#L37) | [Signature](firmas/Observation.md#auditarbitraryobservationdisputed_separation) | [P Q](axiomas.txt#L2132) |
| [`Audit.Arbitrary.Observation.Separates.failure`](../Audit/Arbitrary/Observation/Reports.lean#L49) | [Signature](firmas/Observation.md#auditarbitraryobservationseparatesfailure) | [∅](axiomas.txt#L2133) |
| [`Audit.Arbitrary.Observation.Separates.excludes`](../Audit/Arbitrary/Observation/Reports.lean#L53) | [Signature](firmas/Observation.md#auditarbitraryobservationseparatesexcludes) | [P Q](axiomas.txt#L2134) |
| [`Audit.Arbitrary.Observation.report_completion`](../Audit/Arbitrary/Observation/Reports.lean#L64) | [Signature](firmas/Observation.md#auditarbitraryobservationreport_completion) | [P Q](axiomas.txt#L2135) |
| [`Audit.Arbitrary.Observation.direct_range`](../Audit/Arbitrary/Observation/Reports.lean#L85) | [Signature](firmas/Observation.md#auditarbitraryobservationdirect_range) | [P Q](axiomas.txt#L2136) |
| [`Audit.Arbitrary.Observation.reports_regular_iff`](../Audit/Arbitrary/Observation/Reports.lean#L101) | [Signature](firmas/Observation.md#auditarbitraryobservationreports_regular_iff) | [P Q](axiomas.txt#L2137) |

## [Audit/Arbitrary/Observation/Identities.lean](../Audit/Arbitrary/Observation/Identities.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.views_respect`](../Audit/Arbitrary/Observation/Identities.lean#L26) | [Signature](firmas/Observation.md#auditarbitraryobservationviews_respect) | [P](axiomas.txt#L2138) |
| [`Audit.Arbitrary.Observation.covered_views`](../Audit/Arbitrary/Observation/Identities.lean#L33) | [Signature](firmas/Observation.md#auditarbitraryobservationcovered_views) | [P Q](axiomas.txt#L2139) |
| [`Audit.Arbitrary.Observation.covered_failure`](../Audit/Arbitrary/Observation/Identities.lean#L53) | [Signature](firmas/Observation.md#auditarbitraryobservationcovered_failure) | [∅](axiomas.txt#L2140) |
| [`Audit.Arbitrary.Observation.Position.compose`](../Audit/Arbitrary/Observation/Identities.lean#L67) | [Signature](firmas/Observation.md#auditarbitraryobservationpositioncompose) | [∅](axiomas.txt#L2141) |
| [`Audit.Arbitrary.Observation.Position.equal`](../Audit/Arbitrary/Observation/Identities.lean#L75) | [Signature](firmas/Observation.md#auditarbitraryobservationpositionequal) | [∅](axiomas.txt#L2142) |
| [`Audit.Arbitrary.Observation.Alias.here`](../Audit/Arbitrary/Observation/Identities.lean#L92) | [Signature](firmas/Observation.md#auditarbitraryobservationaliashere) | [∅](axiomas.txt#L2143) |
| [`Audit.Arbitrary.Observation.Alias.symm`](../Audit/Arbitrary/Observation/Identities.lean#L94) | [Signature](firmas/Observation.md#auditarbitraryobservationaliassymm) | [∅](axiomas.txt#L2144) |
| [`Audit.Arbitrary.Observation.Alias.trans`](../Audit/Arbitrary/Observation/Identities.lean#L98) | [Signature](firmas/Observation.md#auditarbitraryobservationaliastrans) | [∅](axiomas.txt#L2145) |
| [`Audit.Arbitrary.Observation.Alias.inside`](../Audit/Arbitrary/Observation/Identities.lean#L103) | [Signature](firmas/Observation.md#auditarbitraryobservationaliasinside) | [∅](axiomas.txt#L2146) |
| [`Audit.Arbitrary.Observation.Alias.conj`](../Audit/Arbitrary/Observation/Identities.lean#L106) | [Signature](firmas/Observation.md#auditarbitraryobservationaliasconj) | [∅](axiomas.txt#L2147) |
| [`Audit.Arbitrary.Observation.kernel_alias`](../Audit/Arbitrary/Observation/Identities.lean#L115) | [Signature](firmas/Observation.md#auditarbitraryobservationkernel_alias) | [P](axiomas.txt#L2148) |

## [Audit/Arbitrary/Observation/Quotient.lean](../Audit/Arbitrary/Observation/Quotient.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.covered_generated`](../Audit/Arbitrary/Observation/Quotient.lean#L18) | [Signature](firmas/Observation.md#auditarbitraryobservationcovered_generated) | [P Q](axiomas.txt#L2149) |
| [`Audit.Arbitrary.Observation.same_image`](../Audit/Arbitrary/Observation/Quotient.lean#L31) | [Signature](firmas/Observation.md#auditarbitraryobservationsame_image) | [P Q](axiomas.txt#L2150) |
| [`Audit.Arbitrary.Observation.replace_premises`](../Audit/Arbitrary/Observation/Quotient.lean#L36) | [Signature](firmas/Observation.md#auditarbitraryobservationreplace_premises) | [P Q](axiomas.txt#L2151) |
| [`Audit.Arbitrary.Observation.factor_interpret`](../Audit/Arbitrary/Observation/Quotient.lean#L59) | [Signature](firmas/Observation.md#auditarbitraryobservationfactor_interpret) | [P Q](axiomas.txt#L2152) |
| [`Audit.Arbitrary.Observation.factor_covered`](../Audit/Arbitrary/Observation/Quotient.lean#L66) | [Signature](firmas/Observation.md#auditarbitraryobservationfactor_covered) | [P Q](axiomas.txt#L2153) |
| [`Audit.Arbitrary.Observation.factor_direct`](../Audit/Arbitrary/Observation/Quotient.lean#L71) | [Signature](firmas/Observation.md#auditarbitraryobservationfactor_direct) | [P Q](axiomas.txt#L2154) |
| [`Audit.Arbitrary.Observation.factor_kernel`](../Audit/Arbitrary/Observation/Quotient.lean#L80) | [Signature](firmas/Observation.md#auditarbitraryobservationfactor_kernel) | [P Q](axiomas.txt#L2155) |
| [`Audit.Arbitrary.Observation.factor_views`](../Audit/Arbitrary/Observation/Quotient.lean#L85) | [Signature](firmas/Observation.md#auditarbitraryobservationfactor_views) | [P Q](axiomas.txt#L2156) |
| [`Audit.Arbitrary.Observation.largest_kernel`](../Audit/Arbitrary/Observation/Quotient.lean#L93) | [Signature](firmas/Observation.md#auditarbitraryobservationlargest_kernel) | [P Q](axiomas.txt#L2157) |
| [`Audit.Arbitrary.Observation.zero_iff`](../Audit/Arbitrary/Observation/Quotient.lean#L98) | [Signature](firmas/Observation.md#auditarbitraryobservationzero_iff) | [P Q](axiomas.txt#L2158) |
| [`Audit.Arbitrary.Observation.zero_nonexplosive_iff`](../Audit/Arbitrary/Observation/Quotient.lean#L106) | [Signature](firmas/Observation.md#auditarbitraryobservationzero_nonexplosive_iff) | [P Q](axiomas.txt#L2159) |
| [`Audit.Arbitrary.Observation.minimum_hidden`](../Audit/Arbitrary/Observation/Quotient.lean#L120) | [Signature](firmas/Observation.md#auditarbitraryobservationminimum_hidden) | [P C Q](axiomas.txt#L2160) |

## [Audit/Arbitrary/Observation/Reduction.lean](../Audit/Arbitrary/Observation/Reduction.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.commutes_iff`](../Audit/Arbitrary/Observation/Reduction.lean#L25) | [Signature](firmas/Observation.md#auditarbitraryobservationcommutes_iff) | [∅](axiomas.txt#L2161) |
| [`Audit.Arbitrary.Observation.Commutes.onto`](../Audit/Arbitrary/Observation/Reduction.lean#L44) | [Signature](firmas/Observation.md#auditarbitraryobservationcommutesonto) | [∅](axiomas.txt#L2162) |
| [`Audit.Arbitrary.Observation.Commutes.unique`](../Audit/Arbitrary/Observation/Reduction.lean#L49) | [Signature](firmas/Observation.md#auditarbitraryobservationcommutesunique) | [Q](axiomas.txt#L2163) |
| [`Audit.Arbitrary.Observation.Commutes.sequents`](../Audit/Arbitrary/Observation/Reduction.lean#L55) | [Signature](firmas/Observation.md#auditarbitraryobservationcommutessequents) | [P Q](axiomas.txt#L2164) |
| [`Audit.Arbitrary.Observation.Commutes.closed`](../Audit/Arbitrary/Observation/Reduction.lean#L64) | [Signature](firmas/Observation.md#auditarbitraryobservationcommutesclosed) | [P Q](axiomas.txt#L2165) |
| [`Audit.Arbitrary.Observation.Commutes.readings`](../Audit/Arbitrary/Observation/Reduction.lean#L85) | [Signature](firmas/Observation.md#auditarbitraryobservationcommutesreadings) | [P Q](axiomas.txt#L2166) |
| [`Audit.Arbitrary.Observation.Onto.inj`](../Audit/Arbitrary/Observation/Reduction.lean#L101) | [Signature](firmas/Observation.md#auditarbitraryobservationontoinj) | [Q](axiomas.txt#L2167) |
| [`Audit.Arbitrary.Observation.comparison_map`](../Audit/Arbitrary/Observation/Reduction.lean#L106) | [Signature](firmas/Observation.md#auditarbitraryobservationcomparison_map) | [C](axiomas.txt#L2168) |
| [`Audit.Arbitrary.Observation.minimal_factor`](../Audit/Arbitrary/Observation/Reduction.lean#L112) | [Signature](firmas/Observation.md#auditarbitraryobservationminimal_factor) | [P C Q](axiomas.txt#L2169) |

## [Audit/Arbitrary/Observation/Replacement.lean](../Audit/Arbitrary/Observation/Replacement.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.agreement_of_views`](../Audit/Arbitrary/Observation/Replacement.lean#L16) | [Signature](firmas/Observation.md#auditarbitraryobservationagreement_of_views) | [P Q](axiomas.txt#L2170) |
| [`Audit.Arbitrary.Observation.consequence_alias`](../Audit/Arbitrary/Observation/Replacement.lean#L31) | [Signature](firmas/Observation.md#auditarbitraryobservationconsequence_alias) | [P Q](axiomas.txt#L2171) |
| [`Audit.Arbitrary.Observation.regular_alias`](../Audit/Arbitrary/Observation/Replacement.lean#L44) | [Signature](firmas/Observation.md#auditarbitraryobservationregular_alias) | [P Q](axiomas.txt#L2172) |
| [`Audit.Arbitrary.Observation.regular_generated`](../Audit/Arbitrary/Observation/Replacement.lean#L48) | [Signature](firmas/Observation.md#auditarbitraryobservationregular_generated) | [P Q](axiomas.txt#L2173) |
| [`Audit.Arbitrary.Observation.regular_image`](../Audit/Arbitrary/Observation/Replacement.lean#L57) | [Signature](firmas/Observation.md#auditarbitraryobservationregular_image) | [P Q](axiomas.txt#L2174) |
| [`Audit.Arbitrary.Observation.merged_covered`](../Audit/Arbitrary/Observation/Replacement.lean#L70) | [Signature](firmas/Observation.md#auditarbitraryobservationmerged_covered) | [∅](axiomas.txt#L2175) |
| [`Audit.Arbitrary.Observation.quotient_matters`](../Audit/Arbitrary/Observation/Replacement.lean#L73) | [Signature](firmas/Observation.md#auditarbitraryobservationquotient_matters) | [P Q](axiomas.txt#L2176) |

## [Audit/Arbitrary/Observation/Names.lean](../Audit/Arbitrary/Observation/Names.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.down`](../Audit/Arbitrary/Observation/Names.lean#L22) | [Signature](firmas/Observation.md#auditarbitraryobservationdown) | [∅](axiomas.txt#L2177) |
| [`Audit.Arbitrary.Observation.at_any`](../Audit/Arbitrary/Observation/Names.lean#L33) | [Signature](firmas/Observation.md#auditarbitraryobservationat_any) | [P](axiomas.txt#L2178) |
| [`Audit.Arbitrary.Observation.place_name`](../Audit/Arbitrary/Observation/Names.lean#L41) | [Signature](firmas/Observation.md#auditarbitraryobservationplace_name) | [P](axiomas.txt#L2179) |
| [`Audit.Arbitrary.Observation.position_transfer`](../Audit/Arbitrary/Observation/Names.lean#L60) | [Signature](firmas/Observation.md#auditarbitraryobservationposition_transfer) | [P Q](axiomas.txt#L2180) |
| [`Audit.Arbitrary.Observation.directional_iff`](../Audit/Arbitrary/Observation/Names.lean#L83) | [Signature](firmas/Observation.md#auditarbitraryobservationdirectional_iff) | [P Q](axiomas.txt#L2181) |
| [`Audit.Arbitrary.Observation.name_alias`](../Audit/Arbitrary/Observation/Names.lean#L88) | [Signature](firmas/Observation.md#auditarbitraryobservationname_alias) | [P Q](axiomas.txt#L2182) |
| [`Audit.Arbitrary.Observation.equality_in_factor`](../Audit/Arbitrary/Observation/Names.lean#L98) | [Signature](firmas/Observation.md#auditarbitraryobservationequality_in_factor) | [P Q](axiomas.txt#L2183) |
| [`Audit.Arbitrary.Observation.choose_vs_identify`](../Audit/Arbitrary/Observation/Names.lean#L104) | [Signature](firmas/Observation.md#auditarbitraryobservationchoose_vs_identify) | [P Q](axiomas.txt#L2184) |
| [`Audit.Arbitrary.Observation.source_of_exact`](../Audit/Arbitrary/Observation/Names.lean#L112) | [Signature](firmas/Observation.md#auditarbitraryobservationsource_of_exact) | [P Q](axiomas.txt#L2185) |
| [`Audit.Arbitrary.Observation.inbox_sources`](../Audit/Arbitrary/Observation/Names.lean#L130) | [Signature](firmas/Observation.md#auditarbitraryobservationinbox_sources) | [P C Q](axiomas.txt#L2186) |
| [`Audit.Arbitrary.Observation.identified_sources`](../Audit/Arbitrary/Observation/Names.lean#L133) | [Signature](firmas/Observation.md#auditarbitraryobservationidentified_sources) | [P C Q](axiomas.txt#L2187) |
| [`Audit.Arbitrary.Observation.two_calculi`](../Audit/Arbitrary/Observation/Names.lean#L143) | [Signature](firmas/Observation.md#auditarbitraryobservationtwo_calculi) | [P C Q](axiomas.txt#L2188) |
| [`Audit.Arbitrary.Observation.exchanged_reading`](../Audit/Arbitrary/Observation/Names.lean#L151) | [Signature](firmas/Observation.md#auditarbitraryobservationexchanged_reading) | [P Q](axiomas.txt#L2189) |

## [Audit/Arbitrary/Observation/Networks.lean](../Audit/Arbitrary/Observation/Networks.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.source_shared`](../Audit/Arbitrary/Observation/Networks.lean#L21) | [Signature](firmas/Observation.md#auditarbitraryobservationsource_shared) | [P C Q](axiomas.txt#L2190) |
| [`Audit.Arbitrary.Observation.backward_objection`](../Audit/Arbitrary/Observation/Networks.lean#L42) | [Signature](firmas/Observation.md#auditarbitraryobservationbackward_objection) | [P Q](axiomas.txt#L2191) |
| [`Audit.Arbitrary.Observation.network_bound`](../Audit/Arbitrary/Observation/Networks.lean#L62) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_bound) | [P C Q](axiomas.txt#L2192) |
| [`Audit.Arbitrary.Observation.oneWay_fails`](../Audit/Arbitrary/Observation/Networks.lean#L76) | [Signature](firmas/Observation.md#auditarbitraryobservationoneway_fails) | [P](axiomas.txt#L2193) |
| [`Audit.Arbitrary.Observation.maximum_idle`](../Audit/Arbitrary/Observation/Networks.lean#L93) | [Signature](firmas/Observation.md#auditarbitraryobservationmaximum_idle) | [P C Q](axiomas.txt#L2194) |
| [`Audit.Arbitrary.Observation.maximum_reports`](../Audit/Arbitrary/Observation/Networks.lean#L117) | [Signature](firmas/Observation.md#auditarbitraryobservationmaximum_reports) | [P C Q](axiomas.txt#L2195) |
| [`Audit.Arbitrary.Observation.network_of_maximum`](../Audit/Arbitrary/Observation/Networks.lean#L129) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_of_maximum) | [P C Q](axiomas.txt#L2196) |
| [`Audit.Arbitrary.Observation.network_reports`](../Audit/Arbitrary/Observation/Networks.lean#L137) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_reports) | [P C Q](axiomas.txt#L2197) |

## [Audit/Arbitrary/Observation/Backward.lean](../Audit/Arbitrary/Observation/Backward.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.check_signs`](../Audit/Arbitrary/Observation/Backward.lean#L26) | [Signature](firmas/Observation.md#auditarbitraryobservationcheck_signs) | [P](axiomas.txt#L2198) |
| [`Audit.Arbitrary.Observation.backward_clear`](../Audit/Arbitrary/Observation/Backward.lean#L43) | [Signature](firmas/Observation.md#auditarbitraryobservationbackward_clear) | [P C Q](axiomas.txt#L2199) |
| [`Audit.Arbitrary.Observation.network_limit`](../Audit/Arbitrary/Observation/Backward.lean#L77) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_limit) | [P C Q](axiomas.txt#L2200) |

## [Audit/Arbitrary/Observation/SilentNetworks.lean](../Audit/Arbitrary/Observation/SilentNetworks.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.gap_model`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L24) | [Signature](firmas/Observation.md#auditarbitraryobservationgap_model) | [P Q](axiomas.txt#L2201) |
| [`Audit.Arbitrary.Observation.gap_structural`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L30) | [Signature](firmas/Observation.md#auditarbitraryobservationgap_structural) | [P C Q](axiomas.txt#L2202) |
| [`Audit.Arbitrary.Observation.gap_plan`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L39) | [Signature](firmas/Observation.md#auditarbitraryobservationgap_plan) | [P C Q](axiomas.txt#L2203) |
| [`Audit.Arbitrary.Observation.no_edge_outward`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L54) | [Signature](firmas/Observation.md#auditarbitraryobservationno_edge_outward) | [∅](axiomas.txt#L2204) |
| [`Audit.Arbitrary.Observation.gap_optimal`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L72) | [Signature](firmas/Observation.md#auditarbitraryobservationgap_optimal) | [P C Q](axiomas.txt#L2205) |
| [`Audit.Arbitrary.Observation.outward_preorder`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L90) | [Signature](firmas/Observation.md#auditarbitraryobservationoutward_preorder) | [∅](axiomas.txt#L2206) |
| [`Audit.Arbitrary.Observation.limit_outward`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L96) | [Signature](firmas/Observation.md#auditarbitraryobservationlimit_outward) | [∅](axiomas.txt#L2207) |
| [`Audit.Arbitrary.Observation.outward_live`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L104) | [Signature](firmas/Observation.md#auditarbitraryobservationoutward_live) | [P C Q](axiomas.txt#L2208) |
| [`Audit.Arbitrary.Observation.outward_policy`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L137) | [Signature](firmas/Observation.md#auditarbitraryobservationoutward_policy) | [P C Q](axiomas.txt#L2209) |
| [`Audit.Arbitrary.Observation.low_model`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L156) | [Signature](firmas/Observation.md#auditarbitraryobservationlow_model) | [∅](axiomas.txt#L2210) |
| [`Audit.Arbitrary.Observation.low_context`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L165) | [Signature](firmas/Observation.md#auditarbitraryobservationlow_context) | [P](axiomas.txt#L2211) |
| [`Audit.Arbitrary.Observation.outward_optimal`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L170) | [Signature](firmas/Observation.md#auditarbitraryobservationoutward_optimal) | [P C Q](axiomas.txt#L2212) |
| [`Audit.Arbitrary.Observation.optimal_exists`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L181) | [Signature](firmas/Observation.md#auditarbitraryobservationoptimal_exists) | [P C Q](axiomas.txt#L2213) |
| [`Audit.Arbitrary.Observation.maximum_network`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L197) | [Signature](firmas/Observation.md#auditarbitraryobservationmaximum_network) | [P C Q](axiomas.txt#L2214) |
| [`Audit.Arbitrary.Observation.network_iff`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L207) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_iff) | [P C Q](axiomas.txt#L2215) |
| [`Audit.Arbitrary.Observation.common_theory`](../Audit/Arbitrary/Observation/SilentNetworks.lean#L220) | [Signature](firmas/Observation.md#auditarbitraryobservationcommon_theory) | [P C Q](axiomas.txt#L2216) |

## [Audit/Arbitrary/Observation/FiniteNetworks.lean](../Audit/Arbitrary/Observation/FiniteNetworks.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Observation.Links.unique`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L35) | [Signature](firmas/Observation.md#auditarbitraryobservationlinksunique) | [P C](axiomas.txt#L2217) |
| [`Audit.Arbitrary.Observation.edges_code`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L46) | [Signature](firmas/Observation.md#auditarbitraryobservationedges_code) | [P C Q](axiomas.txt#L2218) |
| [`Audit.Arbitrary.Observation.represent_edges`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L51) | [Signature](firmas/Observation.md#auditarbitraryobservationrepresent_edges) | [P C Q](axiomas.txt#L2219) |
| [`Audit.Arbitrary.Observation.all_combinations`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L65) | [Signature](firmas/Observation.md#auditarbitraryobservationall_combinations) | [P Q](axiomas.txt#L2220) |
| [`Audit.Arbitrary.Observation.preorders_spec`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L77) | [Signature](firmas/Observation.md#auditarbitraryobservationpreorders_spec) | [P C Q](axiomas.txt#L2221) |
| [`Audit.Arbitrary.Observation.preorder_census`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L82) | [Signature](firmas/Observation.md#auditarbitraryobservationpreorder_census) | [P C](axiomas.txt#L2222) |
| [`Audit.Arbitrary.Observation.clear_bit`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L89) | [Signature](firmas/Observation.md#auditarbitraryobservationclear_bit) | [P Q](axiomas.txt#L2223) |
| [`Audit.Arbitrary.Observation.limit_bit`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L100) | [Signature](firmas/Observation.md#auditarbitraryobservationlimit_bit) | [P Q](axiomas.txt#L2224) |
| [`Audit.Arbitrary.Observation.permitted_spec`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L109) | [Signature](firmas/Observation.md#auditarbitraryobservationpermitted_spec) | [P C Q](axiomas.txt#L2225) |
| [`Audit.Arbitrary.Observation.networks_unique`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L115) | [Signature](firmas/Observation.md#auditarbitraryobservationnetworks_unique) | [P C](axiomas.txt#L2226) |
| [`Audit.Arbitrary.Observation.network_spec`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L118) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_spec) | [P C Q](axiomas.txt#L2227) |
| [`Audit.Arbitrary.Observation.network_covered`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L125) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_covered) | [P C Q](axiomas.txt#L2228) |
| [`Audit.Arbitrary.Observation.network_census`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L146) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_census) | [P C](axiomas.txt#L2229) |
| [`Audit.Arbitrary.Observation.network_count`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L148) | [Signature](firmas/Observation.md#auditarbitraryobservationnetwork_count) | [P C](axiomas.txt#L2230) |
| [`Audit.Arbitrary.Observation.attributes_iff`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L156) | [Signature](firmas/Observation.md#auditarbitraryobservationattributes_iff) | [P](axiomas.txt#L2231) |
| [`Audit.Arbitrary.Observation.profiles_iff`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L167) | [Signature](firmas/Observation.md#auditarbitraryobservationprofiles_iff) | [P C Q](axiomas.txt#L2232) |
| [`Audit.Arbitrary.Observation.unique_encoding`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L179) | [Signature](firmas/Observation.md#auditarbitraryobservationunique_encoding) | [P C Q](axiomas.txt#L2233) |
| [`Audit.Arbitrary.Observation.swap_bits`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L187) | [Signature](firmas/Observation.md#auditarbitraryobservationswap_bits) | [P C Q](axiomas.txt#L2234) |
| [`Audit.Arbitrary.Observation.live_profile`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L201) | [Signature](firmas/Observation.md#auditarbitraryobservationlive_profile) | [P](axiomas.txt#L2235) |
| [`Audit.Arbitrary.Observation.incompatible_exchanges`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L220) | [Signature](firmas/Observation.md#auditarbitraryobservationincompatible_exchanges) | [P Q](axiomas.txt#L2236) |
| [`Audit.Arbitrary.Observation.exact_export`](../Audit/Arbitrary/Observation/FiniteNetworks.lean#L228) | [Signature](firmas/Observation.md#auditarbitraryobservationexact_export) | [P C](axiomas.txt#L2237) |

## [Audit/Arbitrary/Extension/Patterns.lean](../Audit/Arbitrary/Extension/Patterns.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.fill_eval`](../Audit/Arbitrary/Extension/Patterns.lean#L47) | [Signature](firmas/Extension.md#auditarbitraryextensionfill_eval) | [P](axiomas.txt#L2238) |
| [`Audit.Arbitrary.Extension.replace_eval`](../Audit/Arbitrary/Extension/Patterns.lean#L55) | [Signature](firmas/Extension.md#auditarbitraryextensionreplace_eval) | [P](axiomas.txt#L2239) |
| [`Audit.Arbitrary.Extension.read_eval`](../Audit/Arbitrary/Extension/Patterns.lean#L76) | [Signature](firmas/Extension.md#auditarbitraryextensionread_eval) | [P](axiomas.txt#L2240) |
| [`Audit.Arbitrary.Extension.valid_iff`](../Audit/Arbitrary/Extension/Patterns.lean#L85) | [Signature](firmas/Extension.md#auditarbitraryextensionvalid_iff) | [P Q](axiomas.txt#L2241) |
| [`Audit.Arbitrary.Extension.direct_formula`](../Audit/Arbitrary/Extension/Patterns.lean#L105) | [Signature](firmas/Extension.md#auditarbitraryextensiondirect_formula) | [P Q](axiomas.txt#L2242) |
| [`Audit.Arbitrary.Extension.necessary`](../Audit/Arbitrary/Extension/Patterns.lean#L118) | [Signature](firmas/Extension.md#auditarbitraryextensionnecessary) | [P Q](axiomas.txt#L2243) |

## Additional declarations in [Audit/Arbitrary/Extension/Patterns.lean](../Audit/Arbitrary/Extension/Patterns.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.Criterion.base`](../Audit/Arbitrary/Extension/Patterns.lean#L114) | [Signature](firmas/Extension.md#auditarbitraryextensioncriterionbase) | [∅](axiomas.txt#L2244) |
| [`Audit.Arbitrary.Extension.Criterion.cut`](../Audit/Arbitrary/Extension/Patterns.lean#L115) | [Signature](firmas/Extension.md#auditarbitraryextensioncriterioncut) | [∅](axiomas.txt#L2245) |
| [`Audit.Arbitrary.Extension.Criterion.uniform`](../Audit/Arbitrary/Extension/Patterns.lean#L116) | [Signature](firmas/Extension.md#auditarbitraryextensioncriterionuniform) | [∅](axiomas.txt#L2246) |

## [Audit/Arbitrary/Extension/Retraction.lean](../Audit/Arbitrary/Extension/Retraction.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.localize_formula`](../Audit/Arbitrary/Extension/Retraction.lean#L23) | [Signature](firmas/Extension.md#auditarbitraryextensionlocalize_formula) | [∅](axiomas.txt#L2247) |
| [`Audit.Arbitrary.Extension.localize_subst`](../Audit/Arbitrary/Extension/Retraction.lean#L31) | [Signature](firmas/Extension.md#auditarbitraryextensionlocalize_subst) | [P](axiomas.txt#L2248) |
| [`Audit.Arbitrary.Extension.diagonal_box`](../Audit/Arbitrary/Extension/Retraction.lean#L42) | [Signature](firmas/Extension.md#auditarbitraryextensiondiagonal_box) | [P](axiomas.txt#L2249) |
| [`Audit.Arbitrary.Extension.diagonal_dia`](../Audit/Arbitrary/Extension/Retraction.lean#L48) | [Signature](firmas/Extension.md#auditarbitraryextensiondiagonal_dia) | [P](axiomas.txt#L2250) |
| [`Audit.Arbitrary.Extension.localize_eval`](../Audit/Arbitrary/Extension/Retraction.lean#L54) | [Signature](firmas/Extension.md#auditarbitraryextensionlocalize_eval) | [P](axiomas.txt#L2251) |
| [`Audit.Arbitrary.Extension.localize_base`](../Audit/Arbitrary/Extension/Retraction.lean#L68) | [Signature](firmas/Extension.md#auditarbitraryextensionlocalize_base) | [P Q](axiomas.txt#L2252) |

## [Audit/Arbitrary/Extension/ModalLift.lean](../Audit/Arbitrary/Extension/ModalLift.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.Criterion.member`](../Audit/Arbitrary/Extension/ModalLift.lean#L22) | [Signature](firmas/Extension.md#auditarbitraryextensioncriterionmember) | [∅](axiomas.txt#L2253) |
| [`Audit.Arbitrary.Extension.names_tarski`](../Audit/Arbitrary/Extension/ModalLift.lean#L26) | [Signature](firmas/Extension.md#auditarbitraryextensionnames_tarski) | [P Q](axiomas.txt#L2254) |
| [`Audit.Arbitrary.Extension.names_substitution`](../Audit/Arbitrary/Extension/ModalLift.lean#L40) | [Signature](firmas/Extension.md#auditarbitraryextensionnames_substitution) | [P Q](axiomas.txt#L2255) |
| [`Audit.Arbitrary.Extension.isolated_stable`](../Audit/Arbitrary/Extension/ModalLift.lean#L48) | [Signature](firmas/Extension.md#auditarbitraryextensionisolated_stable) | [∅](axiomas.txt#L2256) |
| [`Audit.Arbitrary.Extension.lifted_modal`](../Audit/Arbitrary/Extension/ModalLift.lean#L51) | [Signature](firmas/Extension.md#auditarbitraryextensionlifted_modal) | [P](axiomas.txt#L2257) |
| [`Audit.Arbitrary.Extension.lift_system`](../Audit/Arbitrary/Extension/ModalLift.lean#L66) | [Signature](firmas/Extension.md#auditarbitraryextensionlift_system) | [P Q](axiomas.txt#L2258) |
| [`Audit.Arbitrary.Extension.isolated_visible`](../Audit/Arbitrary/Extension/ModalLift.lean#L77) | [Signature](firmas/Extension.md#auditarbitraryextensionisolated_visible) | [P](axiomas.txt#L2259) |
| [`Audit.Arbitrary.Extension.lift_exact`](../Audit/Arbitrary/Extension/ModalLift.lean#L83) | [Signature](firmas/Extension.md#auditarbitraryextensionlift_exact) | [P Q](axiomas.txt#L2260) |
| [`Audit.Arbitrary.Extension.extension_iff`](../Audit/Arbitrary/Extension/ModalLift.lean#L101) | [Signature](firmas/Extension.md#auditarbitraryextensionextension_iff) | [P Q](axiomas.txt#L2261) |

## [Audit/Arbitrary/Extension/Complete.lean](../Audit/Arbitrary/Extension/Complete.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.collection_ext`](../Audit/Arbitrary/Extension/Complete.lean#L17) | [Signature](firmas/Extension.md#auditarbitraryextensioncollection_ext) | [P Q](axiomas.txt#L2262) |
| [`Audit.Arbitrary.Extension.semantic_cut`](../Audit/Arbitrary/Extension/Complete.lean#L31) | [Signature](firmas/Extension.md#auditarbitraryextensionsemantic_cut) | [∅](axiomas.txt#L2263) |
| [`Audit.Arbitrary.Extension.lift_observations`](../Audit/Arbitrary/Extension/Complete.lean#L42) | [Signature](firmas/Extension.md#auditarbitraryextensionlift_observations) | [P Q](axiomas.txt#L2264) |
| [`Audit.Arbitrary.Extension.match_iff`](../Audit/Arbitrary/Extension/Complete.lean#L47) | [Signature](firmas/Extension.md#auditarbitraryextensionmatch_iff) | [P Q](axiomas.txt#L2265) |
| [`Audit.Arbitrary.Extension.unknown_extension_iff`](../Audit/Arbitrary/Extension/Complete.lean#L59) | [Signature](firmas/Extension.md#auditarbitraryextensionunknown_extension_iff) | [P Q](axiomas.txt#L2266) |
| [`Audit.Arbitrary.Extension.regular_extension`](../Audit/Arbitrary/Extension/Complete.lean#L71) | [Signature](firmas/Extension.md#auditarbitraryextensionregular_extension) | [P Q](axiomas.txt#L2267) |
| [`Audit.Arbitrary.Extension.modal_retraction`](../Audit/Arbitrary/Extension/Complete.lean#L78) | [Signature](firmas/Extension.md#auditarbitraryextensionmodal_retraction) | [P Q](axiomas.txt#L2268) |
| [`Audit.Arbitrary.Extension.reports_survive`](../Audit/Arbitrary/Extension/Complete.lean#L90) | [Signature](firmas/Extension.md#auditarbitraryextensionreports_survive) | [P Q](axiomas.txt#L2269) |

## [Audit/Arbitrary/Extension/FiniteTables.lean](../Audit/Arbitrary/Extension/FiniteTables.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.selections_length`](../Audit/Arbitrary/Extension/FiniteTables.lean#L24) | [Signature](firmas/Extension.md#auditarbitraryextensionselections_length) | [P](axiomas.txt#L2270) |
| [`Audit.Arbitrary.Extension.select_predicate`](../Audit/Arbitrary/Extension/FiniteTables.lean#L29) | [Signature](firmas/Extension.md#auditarbitraryextensionselect_predicate) | [P C Q](axiomas.txt#L2271) |
| [`Audit.Arbitrary.Extension.listed_predicates`](../Audit/Arbitrary/Extension/FiniteTables.lean#L49) | [Signature](firmas/Extension.md#auditarbitraryextensionlisted_predicates) | [P C Q](axiomas.txt#L2272) |
| [`Audit.Arbitrary.Extension.Listed.predicates`](../Audit/Arbitrary/Extension/FiniteTables.lean#L56) | [Signature](firmas/Extension.md#auditarbitraryextensionlistedpredicates) | [P C Q](axiomas.txt#L2273) |
| [`Audit.Arbitrary.Extension.Listed.image`](../Audit/Arbitrary/Extension/FiniteTables.lean#L61) | [Signature](firmas/Extension.md#auditarbitraryextensionlistedimage) | [P Q](axiomas.txt#L2274) |
| [`Audit.Arbitrary.Extension.Listed.subtype`](../Audit/Arbitrary/Extension/FiniteTables.lean#L69) | [Signature](firmas/Extension.md#auditarbitraryextensionlistedsubtype) | [P C Q](axiomas.txt#L2275) |
| [`Audit.Arbitrary.Extension.rows_covered`](../Audit/Arbitrary/Extension/FiniteTables.lean#L77) | [Signature](firmas/Extension.md#auditarbitraryextensionrows_covered) | [P C Q](axiomas.txt#L2276) |
| [`Audit.Arbitrary.Extension.listed_rows`](../Audit/Arbitrary/Extension/FiniteTables.lean#L82) | [Signature](firmas/Extension.md#auditarbitraryextensionlisted_rows) | [P C Q](axiomas.txt#L2277) |
| [`Audit.Arbitrary.Extension.values_bits`](../Audit/Arbitrary/Extension/FiniteTables.lean#L90) | [Signature](firmas/Extension.md#auditarbitraryextensionvalues_bits) | [∅](axiomas.txt#L2278) |
| [`Audit.Arbitrary.Extension.dual_dual`](../Audit/Arbitrary/Extension/FiniteTables.lean#L94) | [Signature](firmas/Extension.md#auditarbitraryextensiondual_dual) | [P C Q](axiomas.txt#L2279) |
| [`Audit.Arbitrary.Extension.duality`](../Audit/Arbitrary/Extension/FiniteTables.lean#L100) | [Signature](firmas/Extension.md#auditarbitraryextensionduality) | [P C Q](axiomas.txt#L2280) |
| [`Audit.Arbitrary.Extension.one_table`](../Audit/Arbitrary/Extension/FiniteTables.lean#L118) | [Signature](firmas/Extension.md#auditarbitraryextensionone_table) | [P C Q](axiomas.txt#L2281) |
| [`Audit.Arbitrary.Extension.table_valid`](../Audit/Arbitrary/Extension/FiniteTables.lean#L131) | [Signature](firmas/Extension.md#auditarbitraryextensiontable_valid) | [∅](axiomas.txt#L2282) |

## [Audit/Arbitrary/Extension/NormalForms.lean](../Audit/Arbitrary/Extension/NormalForms.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.table_space_finite`](../Audit/Arbitrary/Extension/NormalForms.lean#L22) | [Signature](firmas/Extension.md#auditarbitraryextensiontable_space_finite) | [P C Q](axiomas.txt#L2283) |
| [`Audit.Arbitrary.Extension.support_mono`](../Audit/Arbitrary/Extension/NormalForms.lean#L24) | [Signature](firmas/Extension.md#auditarbitraryextensionsupport_mono) | [∅](axiomas.txt#L2284) |
| [`Audit.Arbitrary.Extension.constant_row`](../Audit/Arbitrary/Extension/NormalForms.lean#L34) | [Signature](firmas/Extension.md#auditarbitraryextensionconstant_row) | [∅](axiomas.txt#L2285) |
| [`Audit.Arbitrary.Extension.proper_support`](../Audit/Arbitrary/Extension/NormalForms.lean#L43) | [Signature](firmas/Extension.md#auditarbitraryextensionproper_support) | [∅](axiomas.txt#L2286) |
| [`Audit.Arbitrary.Extension.support_join`](../Audit/Arbitrary/Extension/NormalForms.lean#L51) | [Signature](firmas/Extension.md#auditarbitraryextensionsupport_join) | [∅](axiomas.txt#L2287) |
| [`Audit.Arbitrary.Extension.literal_table`](../Audit/Arbitrary/Extension/NormalForms.lean#L54) | [Signature](firmas/Extension.md#auditarbitraryextensionliteral_table) | [∅](axiomas.txt#L2288) |
| [`Audit.Arbitrary.Extension.monomial`](../Audit/Arbitrary/Extension/NormalForms.lean#L57) | [Signature](firmas/Extension.md#auditarbitraryextensionmonomial) | [P Q](axiomas.txt#L2289) |
| [`Audit.Arbitrary.Extension.principal`](../Audit/Arbitrary/Extension/NormalForms.lean#L71) | [Signature](firmas/Extension.md#auditarbitraryextensionprincipal) | [P C Q](axiomas.txt#L2290) |
| [`Audit.Arbitrary.Extension.join_principals`](../Audit/Arbitrary/Extension/NormalForms.lean#L84) | [Signature](firmas/Extension.md#auditarbitraryextensionjoin_principals) | [P C Q](axiomas.txt#L2291) |
| [`Audit.Arbitrary.Extension.exact_tables`](../Audit/Arbitrary/Extension/NormalForms.lean#L107) | [Signature](firmas/Extension.md#auditarbitraryextensionexact_tables) | [P C Q](axiomas.txt#L2292) |
| [`Audit.Arbitrary.Extension.representative_spec`](../Audit/Arbitrary/Extension/NormalForms.lean#L134) | [Signature](firmas/Extension.md#auditarbitraryextensionrepresentative_spec) | [P C Q](axiomas.txt#L2293) |

## [Audit/Arbitrary/Extension/FiniteQuotient.lean](../Audit/Arbitrary/Extension/FiniteQuotient.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.same_support`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L17) | [Signature](firmas/Extension.md#auditarbitraryextensionsame_support) | [∅](axiomas.txt#L2294) |
| [`Audit.Arbitrary.Extension.signature_inside`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L20) | [Signature](firmas/Extension.md#auditarbitraryextensionsignature_inside) | [P C Q](axiomas.txt#L2295) |
| [`Audit.Arbitrary.Extension.valid_exchange`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L31) | [Signature](firmas/Extension.md#auditarbitraryextensionvalid_exchange) | [P C Q](axiomas.txt#L2296) |
| [`Audit.Arbitrary.Extension.extends_alias`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L45) | [Signature](firmas/Extension.md#auditarbitraryextensionextends_alias) | [P C Q](axiomas.txt#L2297) |
| [`Audit.Arbitrary.Extension.image_signature`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L55) | [Signature](firmas/Extension.md#auditarbitraryextensionimage_signature) | [P C Q](axiomas.txt#L2298) |
| [`Audit.Arbitrary.Extension.table_onto`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L59) | [Signature](firmas/Extension.md#auditarbitraryextensiontable_onto) | [P C Q](axiomas.txt#L2299) |
| [`Audit.Arbitrary.Extension.quotient_finite`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L65) | [Signature](firmas/Extension.md#auditarbitraryextensionquotient_finite) | [P C Q](axiomas.txt#L2300) |
| [`Audit.Arbitrary.Extension.modal_quotient`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L69) | [Signature](firmas/Extension.md#auditarbitraryextensionmodal_quotient) | [P C Q](axiomas.txt#L2301) |
| [`Audit.Arbitrary.Extension.base_direct`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L82) | [Signature](firmas/Extension.md#auditarbitraryextensionbase_direct) | [P Q](axiomas.txt#L2302) |
| [`Audit.Arbitrary.Extension.base_system`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L86) | [Signature](firmas/Extension.md#auditarbitraryextensionbase_system) | [P C Q](axiomas.txt#L2303) |
| [`Audit.Arbitrary.Extension.base_alias`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L89) | [Signature](firmas/Extension.md#auditarbitraryextensionbase_alias) | [P C Q](axiomas.txt#L2304) |
| [`Audit.Arbitrary.Extension.base_sharp`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L94) | [Signature](firmas/Extension.md#auditarbitraryextensionbase_sharp) | [P C Q](axiomas.txt#L2305) |
| [`Audit.Arbitrary.Extension.base_lower`](../Audit/Arbitrary/Extension/FiniteQuotient.lean#L106) | [Signature](firmas/Extension.md#auditarbitraryextensionbase_lower) | [P C Q](axiomas.txt#L2306) |

## [Audit/Arbitrary/Extension/Teams.lean](../Audit/Arbitrary/Extension/Teams.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.respects_signature`](../Audit/Arbitrary/Extension/Teams.lean#L23) | [Signature](firmas/Extension.md#auditarbitraryextensionrespects_signature) | [P C Q](axiomas.txt#L2307) |
| [`Audit.Arbitrary.Extension.finite_basis`](../Audit/Arbitrary/Extension/Teams.lean#L28) | [Signature](firmas/Extension.md#auditarbitraryextensionfinite_basis) | [P C Q](axiomas.txt#L2308) |
| [`Audit.Arbitrary.Extension.theory_valid`](../Audit/Arbitrary/Extension/Teams.lean#L47) | [Signature](firmas/Extension.md#auditarbitraryextensiontheory_valid) | [∅](axiomas.txt#L2309) |
| [`Audit.Arbitrary.Extension.theory_points`](../Audit/Arbitrary/Extension/Teams.lean#L50) | [Signature](firmas/Extension.md#auditarbitraryextensiontheory_points) | [P C Q](axiomas.txt#L2310) |
| [`Audit.Arbitrary.Extension.represented_iff`](../Audit/Arbitrary/Extension/Teams.lean#L59) | [Signature](firmas/Extension.md#auditarbitraryextensionrepresented_iff) | [P C Q](axiomas.txt#L2311) |
| [`Audit.Arbitrary.Extension.finite_theories`](../Audit/Arbitrary/Extension/Teams.lean#L62) | [Signature](firmas/Extension.md#auditarbitraryextensionfinite_theories) | [P C Q](axiomas.txt#L2312) |
| [`Audit.Arbitrary.Extension.change_read`](../Audit/Arbitrary/Extension/Teams.lean#L73) | [Signature](firmas/Extension.md#auditarbitraryextensionchange_read) | [P](axiomas.txt#L2313) |
| [`Audit.Arbitrary.Extension.change_support`](../Audit/Arbitrary/Extension/Teams.lean#L80) | [Signature](firmas/Extension.md#auditarbitraryextensionchange_support) | [P](axiomas.txt#L2314) |
| [`Audit.Arbitrary.Extension.push_theory`](../Audit/Arbitrary/Extension/Teams.lean#L85) | [Signature](firmas/Extension.md#auditarbitraryextensionpush_theory) | [P](axiomas.txt#L2315) |
| [`Audit.Arbitrary.Extension.models_invariant`](../Audit/Arbitrary/Extension/Teams.lean#L100) | [Signature](firmas/Extension.md#auditarbitraryextensionmodels_invariant) | [P Q](axiomas.txt#L2316) |
| [`Audit.Arbitrary.Extension.team_criterion`](../Audit/Arbitrary/Extension/Teams.lean#L108) | [Signature](firmas/Extension.md#auditarbitraryextensionteam_criterion) | [P Q](axiomas.txt#L2317) |
| [`Audit.Arbitrary.Extension.criterion_models`](../Audit/Arbitrary/Extension/Teams.lean#L117) | [Signature](firmas/Extension.md#auditarbitraryextensioncriterion_models) | [P C Q](axiomas.txt#L2318) |
| [`Audit.Arbitrary.Extension.team_extension_iff`](../Audit/Arbitrary/Extension/Teams.lean#L135) | [Signature](firmas/Extension.md#auditarbitraryextensionteam_extension_iff) | [P C Q](axiomas.txt#L2319) |
| [`Audit.Arbitrary.Extension.finitely_many_visible`](../Audit/Arbitrary/Extension/Teams.lean#L143) | [Signature](firmas/Extension.md#auditarbitraryextensionfinitely_many_visible) | [P C Q](axiomas.txt#L2320) |

## [Audit/Arbitrary/Extension/Least.lean](../Audit/Arbitrary/Extension/Least.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.apply_fill`](../Audit/Arbitrary/Extension/Least.lean#L22) | [Signature](firmas/Extension.md#auditarbitraryextensionapply_fill) | [P](axiomas.txt#L2321) |
| [`Audit.Arbitrary.Extension.change_compose`](../Audit/Arbitrary/Extension/Least.lean#L31) | [Signature](firmas/Extension.md#auditarbitraryextensionchange_compose) | [P Q](axiomas.txt#L2322) |
| [`Audit.Arbitrary.Extension.push_identity`](../Audit/Arbitrary/Extension/Least.lean#L39) | [Signature](firmas/Extension.md#auditarbitraryextensionpush_identity) | [P Q](axiomas.txt#L2323) |
| [`Audit.Arbitrary.Extension.push_compose`](../Audit/Arbitrary/Extension/Least.lean#L45) | [Signature](firmas/Extension.md#auditarbitraryextensionpush_compose) | [P Q](axiomas.txt#L2324) |
| [`Audit.Arbitrary.Extension.robust_invariant`](../Audit/Arbitrary/Extension/Least.lean#L63) | [Signature](firmas/Extension.md#auditarbitraryextensionrobust_invariant) | [P Q](axiomas.txt#L2325) |
| [`Audit.Arbitrary.Extension.robust_iff`](../Audit/Arbitrary/Extension/Least.lean#L68) | [Signature](firmas/Extension.md#auditarbitraryextensionrobust_iff) | [P Q](axiomas.txt#L2326) |
| [`Audit.Arbitrary.Extension.generated_modal`](../Audit/Arbitrary/Extension/Least.lean#L73) | [Signature](firmas/Extension.md#auditarbitraryextensiongenerated_modal) | [P Q](axiomas.txt#L2327) |
| [`Audit.Arbitrary.Extension.contains_rules`](../Audit/Arbitrary/Extension/Least.lean#L76) | [Signature](firmas/Extension.md#auditarbitraryextensioncontains_rules) | [P Q](axiomas.txt#L2328) |
| [`Audit.Arbitrary.Extension.generated_least`](../Audit/Arbitrary/Extension/Least.lean#L82) | [Signature](firmas/Extension.md#auditarbitraryextensiongenerated_least) | [P C Q](axiomas.txt#L2329) |
| [`Audit.Arbitrary.Extension.generated_iff`](../Audit/Arbitrary/Extension/Least.lean#L90) | [Signature](firmas/Extension.md#auditarbitraryextensiongenerated_iff) | [P C Q](axiomas.txt#L2330) |
| [`Audit.Arbitrary.Extension.counterteam_iff`](../Audit/Arbitrary/Extension/Least.lean#L103) | [Signature](firmas/Extension.md#auditarbitraryextensioncounterteam_iff) | [P C Q](axiomas.txt#L2331) |
| [`Audit.Arbitrary.Extension.fits_iff`](../Audit/Arbitrary/Extension/Least.lean#L113) | [Signature](firmas/Extension.md#auditarbitraryextensionfits_iff) | [P C Q](axiomas.txt#L2332) |
| [`Audit.Arbitrary.Extension.generated_idempotent`](../Audit/Arbitrary/Extension/Least.lean#L124) | [Signature](firmas/Extension.md#auditarbitraryextensiongenerated_idempotent) | [P C Q](axiomas.txt#L2333) |
| [`Audit.Arbitrary.Extension.least_unique`](../Audit/Arbitrary/Extension/Least.lean#L129) | [Signature](firmas/Extension.md#auditarbitraryextensionleast_unique) | [P C Q](axiomas.txt#L2334) |
| [`Audit.Arbitrary.Extension.generated_views`](../Audit/Arbitrary/Extension/Least.lean#L135) | [Signature](firmas/Extension.md#auditarbitraryextensiongenerated_views) | [P C Q](axiomas.txt#L2335) |
| [`Audit.Arbitrary.Extension.generated_reading`](../Audit/Arbitrary/Extension/Least.lean#L147) | [Signature](firmas/Extension.md#auditarbitraryextensiongenerated_reading) | [P C Q](axiomas.txt#L2336) |
| [`Audit.Arbitrary.Extension.simultaneous`](../Audit/Arbitrary/Extension/Least.lean#L158) | [Signature](firmas/Extension.md#auditarbitraryextensionsimultaneous) | [P C Q](axiomas.txt#L2337) |

## [Audit/Arbitrary/Extension/PolicyConstraints.lean](../Audit/Arbitrary/Extension/PolicyConstraints.lean)

| Theorem | Scope | Axioms |
| --- | --- | --- |
| [`Audit.Arbitrary.Extension.of_literal_formula`](../Audit/Arbitrary/Extension/PolicyConstraints.lean#L20) | [Signature](firmas/Extension.md#auditarbitraryextensionof_literal_formula) | [∅](axiomas.txt#L2338) |
| [`Audit.Arbitrary.Extension.policy_iff`](../Audit/Arbitrary/Extension/PolicyConstraints.lean#L23) | [Signature](firmas/Extension.md#auditarbitraryextensionpolicy_iff) | [P C Q](axiomas.txt#L2339) |
| [`Audit.Arbitrary.Extension.required_teams`](../Audit/Arbitrary/Extension/PolicyConstraints.lean#L30) | [Signature](firmas/Extension.md#auditarbitraryextensionrequired_teams) | [P C Q](axiomas.txt#L2340) |
| [`Audit.Arbitrary.Extension.choose_banned`](../Audit/Arbitrary/Extension/PolicyConstraints.lean#L56) | [Signature](firmas/Extension.md#auditarbitraryextensionchoose_banned) | [P C Q](axiomas.txt#L2341) |
| [`Audit.Arbitrary.Extension.combined_iff`](../Audit/Arbitrary/Extension/PolicyConstraints.lean#L74) | [Signature](firmas/Extension.md#auditarbitraryextensioncombined_iff) | [P C Q](axiomas.txt#L2342) |
