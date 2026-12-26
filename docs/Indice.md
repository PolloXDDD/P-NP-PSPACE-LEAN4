# Índice de teoremas

Cada uno de los 781 nombres enlaza con su declaración. La segunda columna lleva a la salida de Lean para ese resultado.

**P** equivale a `propext` | **C** equivale a `Classical.choice` | **Q** equivale a `Quot.sound` | **∅** indica que no usa axiomas.

[Dictamen](../Audit/Verdict.lean) · [Auditoría](Auditoria.md) · [Reproducción](Verificacion.md) · [Consultas de Lean](../Axioms.lean)

## [Audit/Arbitrary.lean](../Audit/Arbitrary.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Arbitrary.designated_context`](../Audit/Arbitrary.lean#L41) | [P C Q](axiomas.txt#L1) |
| [`Audit.Arbitrary.sound_result`](../Audit/Arbitrary.lean#L49) | [P C Q](axiomas.txt#L2) |
| [`Audit.Arbitrary.instance_nonexplosive`](../Audit/Arbitrary.lean#L69) | [∅](axiomas.txt#L3) |
| [`Audit.Arbitrary.unknown_exists`](../Audit/Arbitrary.lean#L74) | [P Q](axiomas.txt#L4) |
| [`Audit.Arbitrary.instance_reading`](../Audit/Arbitrary.lean#L78) | [P C Q](axiomas.txt#L5) |
| [`Audit.Arbitrary.unknown_iff`](../Audit/Arbitrary.lean#L90) | [P C Q](axiomas.txt#L6) |
| [`Audit.Arbitrary.unknown_iff_tqbf`](../Audit/Arbitrary.lean#L98) | [P C Q](axiomas.txt#L7) |

## [Audit/Argument.lean](../Audit/Argument.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Argument.triangle_universal`](../Audit/Argument.lean#L34) | [∅](axiomas.txt#L8) |
| [`Audit.Argument.three_distinct`](../Audit/Argument.lean#L35) | [∅](axiomas.txt#L9) |
| [`Audit.Argument.choose_A`](../Audit/Argument.lean#L47) | [∅](axiomas.txt#L10) |
| [`Audit.Argument.choose_B`](../Audit/Argument.lean#L48) | [∅](axiomas.txt#L11) |
| [`Audit.Argument.choose_equality`](../Audit/Argument.lean#L50) | [∅](axiomas.txt#L12) |
| [`Audit.Argument.free_ground`](../Audit/Argument.lean#L55) | [∅](axiomas.txt#L13) |
| [`Audit.Argument.counter_bivalent`](../Audit/Argument.lean#L62) | [P](axiomas.txt#L14) |
| [`Audit.Argument.coexistence`](../Audit/Argument.lean#L66) | [P C Q](axiomas.txt#L15) |
| [`Audit.Argument.possibilities`](../Audit/Argument.lean#L72) | [∅](axiomas.txt#L16) |
| [`Audit.Argument.first_step_fails`](../Audit/Argument.lean#L82) | [P C Q](axiomas.txt#L17) |
| [`Audit.Argument.conclusion_fails`](../Audit/Argument.lean#L85) | [P C Q](axiomas.txt#L18) |
| [`Audit.Argument.joint_conclusion_fails`](../Audit/Argument.lean#L88) | [P C Q](axiomas.txt#L19) |
| [`Audit.Argument.equivalence_fails`](../Audit/Argument.lean#L91) | [P C Q](axiomas.txt#L20) |
| [`Audit.Argument.material_equivalence_fails`](../Audit/Argument.lean#L95) | [P C Q](axiomas.txt#L21) |
| [`Audit.Argument.even_with_contradiction`](../Audit/Argument.lean#L101) | [∅](axiomas.txt#L22) |
| [`Audit.Argument.no_negative_transfer`](../Audit/Argument.lean#L106) | [∅](axiomas.txt#L23) |
| [`Audit.Argument.strong_counter`](../Audit/Argument.lean#L115) | [∅](axiomas.txt#L24) |
| [`Audit.Argument.strong_failure`](../Audit/Argument.lean#L128) | [∅](axiomas.txt#L25) |

## [Audit/Article.lean](../Audit/Article.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Article.concrete_bivalent`](../Audit/Article.lean#L27) | [P C Q](axiomas.txt#L26) |
| [`Audit.Article.concrete_universal`](../Audit/Article.lean#L28) | [P C Q](axiomas.txt#L27) |
| [`Audit.Article.equality_spec`](../Audit/Article.lean#L32) | [P C Q](axiomas.txt#L28) |
| [`Audit.Article.separation_spec`](../Audit/Article.lean#L35) | [P C Q](axiomas.txt#L29) |
| [`Audit.Article.possible_spec`](../Audit/Article.lean#L38) | [P C Q](axiomas.txt#L30) |
| [`Audit.Article.possibleNeg_spec`](../Audit/Article.lean#L42) | [P C Q](axiomas.txt#L31) |
| [`Audit.Article.necessary_spec`](../Audit/Article.lean#L46) | [P C Q](axiomas.txt#L32) |
| [`Audit.Article.distinct_oracles`](../Audit/Article.lean#L50) | [P C Q](axiomas.txt#L33) |
| [`Audit.Article.B_nonempty`](../Audit/Article.lean#L57) | [P C Q](axiomas.txt#L34) |
| [`Audit.Article.named_distinct`](../Audit/Article.lean#L60) | [P C Q](axiomas.txt#L35) |
| [`Audit.Article.concrete_B`](../Audit/Article.lean#L65) | [P C Q](axiomas.txt#L36) |
| [`Audit.Article.no_B_equality`](../Audit/Article.lean#L68) | [P C Q](axiomas.txt#L37) |
| [`Audit.Article.barrier_spec`](../Audit/Article.lean#L86) | [P C Q](axiomas.txt#L38) |
| [`Audit.Article.premises_spec`](../Audit/Article.lean#L90) | [P C Q](axiomas.txt#L39) |
| [`Audit.Article.conclusion_spec`](../Audit/Article.lean#L94) | [P C Q](axiomas.txt#L40) |
| [`Audit.Article.conclusion_chain`](../Audit/Article.lean#L100) | [P C](axiomas.txt#L41) |
| [`Audit.Article.independent_results`](../Audit/Article.lean#L105) | [P C Q](axiomas.txt#L42) |
| [`Audit.Article.B_transfer_price`](../Audit/Article.lean#L112) | [P C Q](axiomas.txt#L43) |
| [`Audit.Article.simulation_needs_decider`](../Audit/Article.lean#L119) | [P C](axiomas.txt#L44) |
| [`Audit.Article.diagonal_not_decidable`](../Audit/Article.lean#L131) | [P C Q](axiomas.txt#L45) |
| [`Audit.Article.no_uniform_removal`](../Audit/Article.lean#L143) | [P C Q](axiomas.txt#L46) |

## [Audit/Classes.lean](../Audit/Classes.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Machine.Poly.covers`](../Audit/Classes.lean#L15) | [P](axiomas.txt#L47) |
| [`Audit.Machine.included_antisymm`](../Audit/Classes.lean#L54) | [P Q](axiomas.txt#L48) |
| [`Audit.Machine.included_trans`](../Audit/Classes.lean#L57) | [∅](axiomas.txt#L49) |
| [`Audit.Machine.P_subset_NP`](../Audit/Classes.lean#L60) | [P C](axiomas.txt#L50) |
| [`Audit.Machine.accepts_at_halt`](../Audit/Classes.lean#L75) | [P C Q](axiomas.txt#L51) |
| [`Audit.Machine.time_to_space`](../Audit/Classes.lean#L85) | [P C Q](axiomas.txt#L52) |
| [`Audit.Machine.P_subset_PSPACE`](../Audit/Classes.lean#L105) | [P C Q](axiomas.txt#L53) |
| [`Audit.Machine.P_lift`](../Audit/Classes.lean#L109) | [P C Q](axiomas.txt#L54) |
| [`Audit.Machine.NP_lift`](../Audit/Classes.lean#L115) | [P C Q](axiomas.txt#L55) |
| [`Audit.Machine.PSPACE_lift`](../Audit/Classes.lean#L121) | [P C Q](axiomas.txt#L56) |
| [`Audit.Machine.ordinary_P`](../Audit/Classes.lean#L127) | [P C Q](axiomas.txt#L57) |
| [`Audit.Machine.ordinary_NP`](../Audit/Classes.lean#L134) | [P C Q](axiomas.txt#L58) |
| [`Audit.Machine.ordinary_PSPACE`](../Audit/Classes.lean#L141) | [P C Q](axiomas.txt#L59) |
| [`Audit.Machine.oracle_in_P`](../Audit/Classes.lean#L148) | [P C](axiomas.txt#L60) |

## [Audit/Compiler/Basic.lean](../Audit/Compiler/Basic.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.Can.recode`](../Audit/Compiler/Basic.lean#L9) | [P C](axiomas.txt#L61) |
| [`Audit.Compiler.can_bits`](../Audit/Compiler/Basic.lean#L19) | [P C Q](axiomas.txt#L62) |
| [`Audit.Compiler.Can.decode`](../Audit/Compiler/Basic.lean#L22) | [P C](axiomas.txt#L63) |
| [`Audit.Compiler.popX_exec`](../Audit/Compiler/Basic.lean#L28) | [P C Q](axiomas.txt#L64) |
| [`Audit.Compiler.popX_nil`](../Audit/Compiler/Basic.lean#L33) | [P C Q](axiomas.txt#L65) |
| [`Audit.Compiler.select_exec`](../Audit/Compiler/Basic.lean#L41) | [P C Q](axiomas.txt#L66) |
| [`Audit.Compiler.can_select`](../Audit/Compiler/Basic.lean#L52) | [P C Q](axiomas.txt#L67) |
| [`Audit.Compiler.Can.cond`](../Audit/Compiler/Basic.lean#L68) | [P C Q](axiomas.txt#L68) |
| [`Audit.Compiler.Can.not`](../Audit/Compiler/Basic.lean#L72) | [P C Q](axiomas.txt#L69) |
| [`Audit.Compiler.Can.and`](../Audit/Compiler/Basic.lean#L75) | [P C Q](axiomas.txt#L70) |
| [`Audit.Compiler.Can.or`](../Audit/Compiler/Basic.lean#L79) | [P C Q](axiomas.txt#L71) |
| [`Audit.Compiler.can_cons`](../Audit/Compiler/Basic.lean#L83) | [P C Q](axiomas.txt#L72) |
| [`Audit.Compiler.Can.cons`](../Audit/Compiler/Basic.lean#L87) | [P C Q](axiomas.txt#L73) |
| [`Audit.Compiler.can_tail`](../Audit/Compiler/Basic.lean#L92) | [P C Q](axiomas.txt#L74) |
| [`Audit.Compiler.can_head`](../Audit/Compiler/Basic.lean#L99) | [P C Q](axiomas.txt#L75) |
| [`Audit.Compiler.Can.tail`](../Audit/Compiler/Basic.lean#L111) | [P C Q](axiomas.txt#L76) |
| [`Audit.Compiler.Can.head`](../Audit/Compiler/Basic.lean#L114) | [P C Q](axiomas.txt#L77) |
| [`Audit.Compiler.Can.isEmpty`](../Audit/Compiler/Basic.lean#L118) | [P C Q](axiomas.txt#L78) |
| [`Audit.Compiler.can_query`](../Audit/Compiler/Basic.lean#L121) | [P C Q](axiomas.txt#L79) |
| [`Audit.Compiler.Can.succ`](../Audit/Compiler/Basic.lean#L130) | [P C Q](axiomas.txt#L80) |
| [`Audit.Compiler.Can.pred`](../Audit/Compiler/Basic.lean#L133) | [P C Q](axiomas.txt#L81) |
| [`Audit.Compiler.Can.isZero`](../Audit/Compiler/Basic.lean#L139) | [P C Q](axiomas.txt#L82) |

## [Audit/Compiler/Bounds.lean](../Audit/Compiler/Bounds.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Machine.Poly.mono`](../Audit/Compiler/Bounds.lean#L12) | [∅](axiomas.txt#L83) |
| [`Audit.Machine.Poly.add_bound`](../Audit/Compiler/Bounds.lean#L15) | [P](axiomas.txt#L84) |
| [`Audit.Machine.Poly.mul_eq`](../Audit/Compiler/Bounds.lean#L22) | [P C](axiomas.txt#L85) |
| [`Audit.Machine.Poly.comp_bound`](../Audit/Compiler/Bounds.lean#L27) | [P](axiomas.txt#L86) |

## [Audit/Compiler/Code.lean](../Audit/Compiler/Code.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.test_step`](../Audit/Compiler/Code.lean#L43) | [∅](axiomas.txt#L87) |
| [`Audit.Compiler.Cmd.emit_length`](../Audit/Compiler/Code.lean#L85) | [P](axiomas.txt#L88) |
| [`Audit.Compiler.at_self`](../Audit/Compiler/Code.lean#L100) | [P C](axiomas.txt#L89) |
| [`Audit.Compiler.At.head`](../Audit/Compiler/Code.lean#L104) | [P C](axiomas.txt#L90) |
| [`Audit.Compiler.At.tail`](../Audit/Compiler/Code.lean#L106) | [P C Q](axiomas.txt#L91) |
| [`Audit.Compiler.At.left`](../Audit/Compiler/Code.lean#L111) | [P C](axiomas.txt#L92) |
| [`Audit.Compiler.At.right`](../Audit/Compiler/Code.lean#L117) | [P C](axiomas.txt#L93) |
| [`Audit.Compiler.At.right_emit`](../Audit/Compiler/Code.lean#L123) | [P C](axiomas.txt#L94) |
| [`Audit.Compiler.At.body`](../Audit/Compiler/Code.lean#L127) | [P C Q](axiomas.txt#L95) |

## [Audit/Compiler/Computable.lean](../Audit/Compiler/Computable.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.bits_word`](../Audit/Compiler/Computable.lean#L26) | [∅](axiomas.txt#L96) |
| [`Audit.Compiler.width_word`](../Audit/Compiler/Computable.lean#L27) | [∅](axiomas.txt#L97) |
| [`Audit.Compiler.width_bool`](../Audit/Compiler/Computable.lean#L28) | [∅](axiomas.txt#L98) |
| [`Audit.Compiler.width_nat`](../Audit/Compiler/Computable.lean#L29) | [P](axiomas.txt#L99) |
| [`Audit.Compiler.width_pair`](../Audit/Compiler/Computable.lean#L30) | [P C Q](axiomas.txt#L100) |
| [`Audit.Compiler.Works.weaken`](../Audit/Compiler/Computable.lean#L41) | [P C](axiomas.txt#L101) |
| [`Audit.Compiler.Works.from_time`](../Audit/Compiler/Computable.lean#L45) | [P C Q](axiomas.txt#L102) |
| [`Audit.Compiler.Works.output`](../Audit/Compiler/Computable.lean#L51) | [P C Q](axiomas.txt#L103) |
| [`Audit.Compiler.Works.seq`](../Audit/Compiler/Computable.lean#L65) | [P C Q](axiomas.txt#L104) |
| [`Audit.Compiler.Can.of_time`](../Audit/Compiler/Computable.lean#L70) | [P C Q](axiomas.txt#L105) |
| [`Audit.Compiler.Can.output`](../Audit/Compiler/Computable.lean#L74) | [P C Q](axiomas.txt#L106) |
| [`Audit.Compiler.Can.comp`](../Audit/Compiler/Computable.lean#L79) | [P C Q](axiomas.txt#L107) |
| [`Audit.Compiler.Can.congr`](../Audit/Compiler/Computable.lean#L86) | [P C Q](axiomas.txt#L108) |
| [`Audit.Compiler.can_id`](../Audit/Compiler/Computable.lean#L89) | [P C Q](axiomas.txt#L109) |
| [`Audit.Compiler.writeWord_exec`](../Audit/Compiler/Computable.lean#L97) | [P C Q](axiomas.txt#L110) |
| [`Audit.Compiler.can_const`](../Audit/Compiler/Computable.lean#L103) | [P C Q](axiomas.txt#L111) |
| [`Audit.Compiler.can_fst`](../Audit/Compiler/Computable.lean#L108) | [P C Q](axiomas.txt#L112) |
| [`Audit.Compiler.can_snd`](../Audit/Compiler/Computable.lean#L118) | [P C Q](axiomas.txt#L113) |
| [`Audit.Compiler.Can.fst`](../Audit/Compiler/Computable.lean#L128) | [P C Q](axiomas.txt#L114) |
| [`Audit.Compiler.Can.snd`](../Audit/Compiler/Computable.lean#L131) | [P C Q](axiomas.txt#L115) |
| [`Audit.Compiler.Works.pair`](../Audit/Compiler/Computable.lean#L137) | [P C Q](axiomas.txt#L116) |
| [`Audit.Compiler.Can.pair`](../Audit/Compiler/Computable.lean#L151) | [P C Q](axiomas.txt#L117) |

## [Audit/Compiler/Copy.lean](../Audit/Compiler/Copy.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.clear_exec`](../Audit/Compiler/Copy.lean#L11) | [P C Q](axiomas.txt#L118) |
| [`Audit.Compiler.discard_exec`](../Audit/Compiler/Copy.lean#L19) | [P C Q](axiomas.txt#L119) |
| [`Audit.Compiler.insert_exec`](../Audit/Compiler/Copy.lean#L33) | [P C Q](axiomas.txt#L120) |
| [`Audit.Compiler.insertAll_exec`](../Audit/Compiler/Copy.lean#L48) | [P C Q](axiomas.txt#L121) |
| [`Audit.Compiler.save_exec`](../Audit/Compiler/Copy.lean#L77) | [P C Q](axiomas.txt#L122) |
| [`Audit.Compiler.swap_exec`](../Audit/Compiler/Copy.lean#L84) | [P C Q](axiomas.txt#L123) |
| [`Audit.Compiler.first_exec`](../Audit/Compiler/Copy.lean#L98) | [P C Q](axiomas.txt#L124) |
| [`Audit.Compiler.finish_pair`](../Audit/Compiler/Copy.lean#L104) | [P C Q](axiomas.txt#L125) |

## [Audit/Compiler/Execution.lean](../Audit/Compiler/Execution.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.Moves.weaken`](../Audit/Compiler/Execution.lean#L27) | [P C](axiomas.txt#L126) |
| [`Audit.Compiler.Moves.thenDo`](../Audit/Compiler/Execution.lean#L32) | [P C Q](axiomas.txt#L127) |
| [`Audit.Compiler.Moves.from_time`](../Audit/Compiler/Execution.lean#L49) | [P C Q](axiomas.txt#L128) |
| [`Audit.Compiler.moves_step`](../Audit/Compiler/Execution.lean#L57) | [P C Q](axiomas.txt#L129) |
| [`Audit.Compiler.Exec.weaken`](../Audit/Compiler/Execution.lean#L64) | [P C](axiomas.txt#L130) |
| [`Audit.Compiler.Exec.from_time`](../Audit/Compiler/Execution.lean#L67) | [P C Q](axiomas.txt#L131) |
| [`Audit.Compiler.Exec.seq`](../Audit/Compiler/Execution.lean#L70) | [P C Q](axiomas.txt#L132) |
| [`Audit.Compiler.skip_exec`](../Audit/Compiler/Execution.lean#L76) | [P C Q](axiomas.txt#L133) |
| [`Audit.Compiler.push_exec`](../Audit/Compiler/Execution.lean#L84) | [P C Q](axiomas.txt#L134) |
| [`Audit.Compiler.move_branch`](../Audit/Compiler/Execution.lean#L93) | [P C Q](axiomas.txt#L135) |
| [`Audit.Compiler.exit_exec`](../Audit/Compiler/Execution.lean#L101) | [P C Q](axiomas.txt#L136) |
| [`Audit.Compiler.repeat_exec`](../Audit/Compiler/Execution.lean#L109) | [P C Q](axiomas.txt#L137) |

## [Audit/Compiler/Loop.lean](../Audit/Compiler/Loop.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.Trace.initial`](../Audit/Compiler/Loop.lean#L18) | [∅](axiomas.txt#L138) |
| [`Audit.Compiler.loop_exec`](../Audit/Compiler/Loop.lean#L32) | [P C Q](axiomas.txt#L139) |
| [`Audit.Compiler.Can.loop`](../Audit/Compiler/Loop.lean#L63) | [P C Q](axiomas.txt#L140) |
| [`Audit.Compiler.Can.spaceLoop`](../Audit/Compiler/Loop.lean#L92) | [P C Q](axiomas.txt#L141) |

## [Audit/Compiler/Nondeterminism.lean](../Audit/Compiler/Nondeterminism.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.pathPrefix_length`](../Audit/Compiler/Nondeterminism.lean#L15) | [P](axiomas.txt#L142) |
| [`Audit.Compiler.prefix_agrees`](../Audit/Compiler/Nondeterminism.lean#L20) | [P C Q](axiomas.txt#L143) |
| [`Audit.Compiler.run_paths`](../Audit/Compiler/Nondeterminism.lean#L32) | [P C Q](axiomas.txt#L144) |
| [`Audit.Compiler.finite_paths`](../Audit/Compiler/Nondeterminism.lean#L39) | [P C Q](axiomas.txt#L145) |
| [`Audit.Compiler.can_simulatePath`](../Audit/Compiler/Nondeterminism.lean#L52) | [P C Q](axiomas.txt#L146) |
| [`Audit.Compiler.NP_subset_PSPACE`](../Audit/Compiler/Nondeterminism.lean#L66) | [P C Q](axiomas.txt#L147) |
| [`Audit.Compiler.complete_collapse`](../Audit/Compiler/Nondeterminism.lean#L77) | [P C Q](axiomas.txt#L148) |
| [`Audit.Compiler.ordinary_chain`](../Audit/Compiler/Nondeterminism.lean#L84) | [P C Q](axiomas.txt#L149) |
| [`Audit.Compiler.ordinary_iff_space`](../Audit/Compiler/Nondeterminism.lean#L87) | [P C Q](axiomas.txt#L150) |

## [Audit/Compiler/Realization.lean](../Audit/Compiler/Realization.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.return_moves`](../Audit/Compiler/Realization.lean#L13) | [P C Q](axiomas.txt#L151) |
| [`Audit.Compiler.decision_moves`](../Audit/Compiler/Realization.lean#L27) | [P C Q](axiomas.txt#L152) |
| [`Audit.Compiler.Can.time_decides`](../Audit/Compiler/Realization.lean#L39) | [P C Q](axiomas.txt#L153) |
| [`Audit.Compiler.Can.space_decides`](../Audit/Compiler/Realization.lean#L51) | [P C Q](axiomas.txt#L154) |
| [`Audit.Compiler.Can.reduces`](../Audit/Compiler/Realization.lean#L72) | [P C Q](axiomas.txt#L155) |

## [Audit/Compiler/Recursion.lean](../Audit/Compiler/Recursion.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.recursion_trace`](../Audit/Compiler/Recursion.lean#L16) | [P C Q](axiomas.txt#L156) |
| [`Audit.Compiler.can_recurse`](../Audit/Compiler/Recursion.lean#L36) | [P C Q](axiomas.txt#L157) |
| [`Audit.Compiler.Can.add`](../Audit/Compiler/Recursion.lean#L65) | [P C Q](axiomas.txt#L158) |
| [`Audit.Compiler.Can.sub`](../Audit/Compiler/Recursion.lean#L72) | [P C Q](axiomas.txt#L159) |
| [`Audit.Compiler.Can.mul`](../Audit/Compiler/Recursion.lean#L79) | [P C Q](axiomas.txt#L160) |
| [`Audit.Compiler.Can.pow`](../Audit/Compiler/Recursion.lean#L89) | [P C Q](axiomas.txt#L161) |
| [`Audit.Compiler.Can.evalPoly`](../Audit/Compiler/Recursion.lean#L95) | [P C Q](axiomas.txt#L162) |
| [`Audit.Compiler.Can.eqNat`](../Audit/Compiler/Recursion.lean#L98) | [P C Q](axiomas.txt#L163) |
| [`Audit.Compiler.Can.lt`](../Audit/Compiler/Recursion.lean#L106) | [P C Q](axiomas.txt#L164) |
| [`Audit.Compiler.can_length`](../Audit/Compiler/Recursion.lean#L114) | [P C Q](axiomas.txt#L165) |

## [Audit/Compiler/Simulation.lean](../Audit/Compiler/Simulation.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.bool_out`](../Audit/Compiler/Simulation.lean#L11) | [P](axiomas.txt#L166) |
| [`Audit.Compiler.det_size`](../Audit/Compiler/Simulation.lean#L15) | [P C Q](axiomas.txt#L167) |
| [`Audit.Compiler.can_det`](../Audit/Compiler/Simulation.lean#L22) | [P C Q](axiomas.txt#L168) |
| [`Audit.Compiler.time_simulation`](../Audit/Compiler/Simulation.lean#L32) | [P C Q](axiomas.txt#L169) |
| [`Audit.Compiler.halting_trace`](../Audit/Compiler/Simulation.lean#L37) | [P C](axiomas.txt#L170) |
| [`Audit.Compiler.space_simulation`](../Audit/Compiler/Simulation.lean#L55) | [P C Q](axiomas.txt#L171) |
| [`Audit.Compiler.can_oracle_of_space`](../Audit/Compiler/Simulation.lean#L74) | [P C Q](axiomas.txt#L172) |
| [`Audit.Compiler.can_oracle_of_time`](../Audit/Compiler/Simulation.lean#L79) | [P C Q](axiomas.txt#L173) |
| [`Audit.Compiler.substitute_space`](../Audit/Compiler/Simulation.lean#L84) | [P C Q](axiomas.txt#L174) |
| [`Audit.Compiler.substitute_time`](../Audit/Compiler/Simulation.lean#L90) | [P C Q](axiomas.txt#L175) |
| [`Audit.Compiler.oracle_space_eq`](../Audit/Compiler/Simulation.lean#L95) | [P C Q](axiomas.txt#L176) |
| [`Audit.Compiler.oracle_time_eq`](../Audit/Compiler/Simulation.lean#L101) | [P C Q](axiomas.txt#L177) |
| [`Audit.Compiler.complete_space_collapse`](../Audit/Compiler/Simulation.lean#L107) | [P C Q](axiomas.txt#L178) |

## [Audit/Compiler/Step.lean](../Audit/Compiler/Step.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.width_config`](../Audit/Compiler/Step.lean#L14) | [P C Q](axiomas.txt#L179) |
| [`Audit.Compiler.Can.fieldsOf`](../Audit/Compiler/Step.lean#L21) | [P C](axiomas.txt#L180) |
| [`Audit.Compiler.Can.config`](../Audit/Compiler/Step.lean#L24) | [P C](axiomas.txt#L181) |
| [`Audit.Compiler.Can.pc`](../Audit/Compiler/Step.lean#L27) | [P C Q](axiomas.txt#L182) |
| [`Audit.Compiler.Can.x`](../Audit/Compiler/Step.lean#L30) | [P C Q](axiomas.txt#L183) |
| [`Audit.Compiler.Can.y`](../Audit/Compiler/Step.lean#L33) | [P C Q](axiomas.txt#L184) |
| [`Audit.Compiler.Can.stopped`](../Audit/Compiler/Step.lean#L36) | [P C Q](axiomas.txt#L185) |
| [`Audit.Compiler.Can.result`](../Audit/Compiler/Step.lean#L39) | [P C Q](axiomas.txt#L186) |
| [`Audit.Compiler.can_running`](../Audit/Compiler/Step.lean#L42) | [P C Q](axiomas.txt#L187) |
| [`Audit.Compiler.can_stopped`](../Audit/Compiler/Step.lean#L47) | [P C Q](axiomas.txt#L188) |
| [`Audit.Compiler.can_start`](../Audit/Compiler/Step.lean#L52) | [P C Q](axiomas.txt#L189) |
| [`Audit.Compiler.can_execute`](../Audit/Compiler/Step.lean#L54) | [P C Q](axiomas.txt#L190) |
| [`Audit.Compiler.can_dispatch`](../Audit/Compiler/Step.lean#L83) | [P C Q](axiomas.txt#L191) |
| [`Audit.Compiler.can_step`](../Audit/Compiler/Step.lean#L94) | [P C Q](axiomas.txt#L192) |
| [`Audit.Compiler.dest_le_cap`](../Audit/Compiler/Step.lean#L112) | [∅](axiomas.txt#L193) |
| [`Audit.Compiler.execute_pc`](../Audit/Compiler/Step.lean#L121) | [P C Q](axiomas.txt#L194) |
| [`Audit.Compiler.step_pc`](../Audit/Compiler/Step.lean#L126) | [P C Q](axiomas.txt#L195) |
| [`Audit.Compiler.run_pc`](../Audit/Compiler/Step.lean#L138) | [P C Q](axiomas.txt#L196) |

## [Audit/Compiler/Transfer.lean](../Audit/Compiler/Transfer.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.pack_length`](../Audit/Compiler/Transfer.lean#L12) | [P C Q](axiomas.txt#L197) |
| [`Audit.Compiler.read_cons`](../Audit/Compiler/Transfer.lean#L44) | [∅](axiomas.txt#L198) |
| [`Audit.Compiler.read_nil`](../Audit/Compiler/Transfer.lean#L47) | [∅](axiomas.txt#L199) |
| [`Audit.Compiler.pop_exec`](../Audit/Compiler/Transfer.lean#L50) | [P C Q](axiomas.txt#L200) |
| [`Audit.Compiler.raw_nil`](../Audit/Compiler/Transfer.lean#L54) | [P C Q](axiomas.txt#L201) |
| [`Audit.Compiler.raw_cons`](../Audit/Compiler/Transfer.lean#L60) | [P C Q](axiomas.txt#L202) |
| [`Audit.Compiler.pack_nil`](../Audit/Compiler/Transfer.lean#L66) | [P C Q](axiomas.txt#L203) |
| [`Audit.Compiler.pack_cons`](../Audit/Compiler/Transfer.lean#L71) | [P C Q](axiomas.txt#L204) |
| [`Audit.Compiler.addBit_exec`](../Audit/Compiler/Transfer.lean#L83) | [P C Q](axiomas.txt#L205) |
| [`Audit.Compiler.moveLoop_exec`](../Audit/Compiler/Transfer.lean#L95) | [P C Q](axiomas.txt#L206) |
| [`Audit.Compiler.move_exec`](../Audit/Compiler/Transfer.lean#L117) | [P C Q](axiomas.txt#L207) |
| [`Audit.Compiler.move_packed`](../Audit/Compiler/Transfer.lean#L128) | [P C Q](axiomas.txt#L208) |
| [`Audit.Compiler.move_raw`](../Audit/Compiler/Transfer.lean#L133) | [P C Q](axiomas.txt#L209) |
| [`Audit.Compiler.move_restore`](../Audit/Compiler/Transfer.lean#L139) | [P C Q](axiomas.txt#L210) |

## [Audit/Compiler/Tree.lean](../Audit/Compiler/Tree.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.Tree.combine_ex`](../Audit/Compiler/Tree.lean#L13) | [∅](axiomas.txt#L211) |
| [`Audit.Compiler.Tree.combine_all`](../Audit/Compiler/Tree.lean#L16) | [∅](axiomas.txt#L212) |
| [`Audit.Compiler.Tree.exists_value`](../Audit/Compiler/Tree.lean#L24) | [P Q](axiomas.txt#L213) |
| [`Audit.Compiler.Tree.can_active`](../Audit/Compiler/Tree.lean#L67) | [P C Q](axiomas.txt#L214) |
| [`Audit.Compiler.Tree.can_next`](../Audit/Compiler/Tree.lean#L70) | [P C Q](axiomas.txt#L215) |
| [`Audit.Compiler.Tree.state_size`](../Audit/Compiler/Tree.lean#L88) | [P C Q](axiomas.txt#L216) |
| [`Audit.Compiler.Tree.traverse`](../Audit/Compiler/Tree.lean#L96) | [P C Q](axiomas.txt#L217) |
| [`Audit.Compiler.Tree.can_value`](../Audit/Compiler/Tree.lean#L141) | [P C Q](axiomas.txt#L218) |

## [Audit/Compiler/Words.lean](../Audit/Compiler/Words.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Compiler.Can.length`](../Audit/Compiler/Words.lean#L9) | [P C Q](axiomas.txt#L219) |
| [`Audit.Compiler.Can.replicate`](../Audit/Compiler/Words.lean#L12) | [P C Q](axiomas.txt#L220) |
| [`Audit.Compiler.Can.drop`](../Audit/Compiler/Words.lean#L20) | [P C Q](axiomas.txt#L221) |
| [`Audit.Compiler.Can.atD`](../Audit/Compiler/Words.lean#L27) | [P C Q](axiomas.txt#L222) |
| [`Audit.Compiler.reverse_trace`](../Audit/Compiler/Words.lean#L37) | [P C Q](axiomas.txt#L223) |
| [`Audit.Compiler.can_reverse_append`](../Audit/Compiler/Words.lean#L46) | [P C Q](axiomas.txt#L224) |
| [`Audit.Compiler.Can.reverse`](../Audit/Compiler/Words.lean#L55) | [P C Q](axiomas.txt#L225) |
| [`Audit.Compiler.Can.append`](../Audit/Compiler/Words.lean#L59) | [P C Q](axiomas.txt#L226) |
| [`Audit.Compiler.Can.eqBool`](../Audit/Compiler/Words.lean#L63) | [P C Q](axiomas.txt#L227) |
| [`Audit.Compiler.Can.take`](../Audit/Compiler/Words.lean#L67) | [P C Q](axiomas.txt#L228) |

## [Audit/Cook/Complete.lean](../Audit/Cook/Complete.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Cook.parse_unary`](../Audit/Cook/Complete.lean#L13) | [P C Q](axiomas.txt#L229) |
| [`Audit.Cook.parse_inv`](../Audit/Cook/Complete.lean#L22) | [P C Q](axiomas.txt#L230) |
| [`Audit.Cook.unary_length`](../Audit/Cook/Complete.lean#L35) | [P C Q](axiomas.txt#L231) |
| [`Audit.Cook.parse_trace`](../Audit/Cook/Complete.lean#L43) | [P C Q](axiomas.txt#L232) |
| [`Audit.Cook.can_parse`](../Audit/Cook/Complete.lean#L55) | [P C Q](axiomas.txt#L233) |
| [`Audit.Cook.can_verify`](../Audit/Cook/Complete.lean#L67) | [P C Q](axiomas.txt#L234) |
| [`Audit.Cook.verify_spec`](../Audit/Cook/Complete.lean#L71) | [P C Q](axiomas.txt#L235) |
| [`Audit.Cook.sat_in_NP`](../Audit/Cook/Complete.lean#L104) | [P C Q](axiomas.txt#L236) |
| [`Audit.Cook.sat_complete`](../Audit/Cook/Complete.lean#L106) | [P C Q](axiomas.txt#L237) |
| [`Audit.Cook.hard_to_P`](../Audit/Cook/Complete.lean#L108) | [P C Q](axiomas.txt#L238) |
| [`Audit.Cook.ordinary_iff_sat`](../Audit/Cook/Complete.lean#L117) | [P C Q](axiomas.txt#L239) |

## [Audit/Cook/Guess.lean](../Audit/Cook/Guess.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Cook.weave_length`](../Audit/Cook/Guess.lean#L12) | [P C Q](axiomas.txt#L240) |
| [`Audit.Cook.gather_weave`](../Audit/Cook/Guess.lean#L29) | [P C](axiomas.txt#L241) |
| [`Audit.Cook.split_weave`](../Audit/Cook/Guess.lean#L40) | [P C](axiomas.txt#L242) |
| [`Audit.Cook.gather_trace`](../Audit/Cook/Guess.lean#L48) | [P C Q](axiomas.txt#L243) |
| [`Audit.Cook.can_splitWord`](../Audit/Cook/Guess.lean#L59) | [P C Q](axiomas.txt#L244) |
| [`Audit.Cook.choices_length`](../Audit/Cook/Guess.lean#L80) | [P](axiomas.txt#L245) |
| [`Audit.Cook.choices_cover`](../Audit/Cook/Guess.lean#L85) | [P Q](axiomas.txt#L246) |
| [`Audit.Cook.guess_one`](../Audit/Cook/Guess.lean#L98) | [P C](axiomas.txt#L247) |
| [`Audit.Cook.collect_bits`](../Audit/Cook/Guess.lean#L106) | [P C Q](axiomas.txt#L248) |
| [`Audit.Cook.restore_bits`](../Audit/Cook/Guess.lean#L117) | [P C](axiomas.txt#L249) |
| [`Audit.Cook.after_guess`](../Audit/Cook/Guess.lean#L125) | [P C Q](axiomas.txt#L250) |

## [Audit/Cook/Hard.lean](../Audit/Cook/Hard.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Cook.build_row`](../Audit/Cook/Hard.lean#L10) | [P C Q](axiomas.txt#L251) |
| [`Audit.Cook.build_eitherStep`](../Audit/Cook/Hard.lean#L13) | [P C Q](axiomas.txt#L252) |
| [`Audit.Cook.build_tableau`](../Audit/Cook/Hard.lean#L19) | [P C Q](axiomas.txt#L253) |
| [`Audit.Cook.build_formula`](../Audit/Cook/Hard.lean#L30) | [P C Q](axiomas.txt#L254) |
| [`Audit.Cook.build_sat`](../Audit/Cook/Hard.lean#L34) | [P C Q](axiomas.txt#L255) |
| [`Audit.Cook.build_reduction`](../Audit/Cook/Hard.lean#L44) | [P C Q](axiomas.txt#L256) |
| [`Audit.Cook.sat_hard`](../Audit/Cook/Hard.lean#L49) | [P C Q](axiomas.txt#L257) |

## [Audit/Cook/Tableau.lean](../Audit/Cook/Tableau.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Cook.alternate_step`](../Audit/Cook/Tableau.lean#L17) | [P C](axiomas.txt#L258) |
| [`Audit.Cook.header_alt`](../Audit/Cook/Tableau.lean#L21) | [P C](axiomas.txt#L259) |
| [`Audit.Cook.rep_alt`](../Audit/Cook/Tableau.lean#L24) | [P C](axiomas.txt#L260) |
| [`Audit.Cook.eval_either`](../Audit/Cook/Tableau.lean#L33) | [P C Q](axiomas.txt#L261) |
| [`Audit.Cook.scope_either`](../Audit/Cook/Tableau.lean#L46) | [P C Q](axiomas.txt#L262) |
| [`Audit.Cook.row_succ`](../Audit/Cook/Tableau.lean#L60) | [∅](axiomas.txt#L263) |
| [`Audit.Cook.row_zero`](../Audit/Cook/Tableau.lean#L63) | [∅](axiomas.txt#L264) |
| [`Audit.Cook.initial_row`](../Audit/Cook/Tableau.lean#L65) | [P C Q](axiomas.txt#L265) |
| [`Audit.Cook.scope_tableau`](../Audit/Cook/Tableau.lean#L69) | [P C Q](axiomas.txt#L266) |
| [`Audit.Cook.extend_path`](../Audit/Cook/Tableau.lean#L82) | [P C Q](axiomas.txt#L267) |
| [`Audit.Cook.tableau_sound`](../Audit/Cook/Tableau.lean#L88) | [P C Q](axiomas.txt#L268) |
| [`Audit.Cook.tableau_complete`](../Audit/Cook/Tableau.lean#L103) | [P C Q](axiomas.txt#L269) |
| [`Audit.Cook.sat_tableau`](../Audit/Cook/Tableau.lean#L134) | [P C Q](axiomas.txt#L270) |
| [`Audit.Cook.reduce_correct`](../Audit/Cook/Tableau.lean#L163) | [P C Q](axiomas.txt#L271) |

## [Audit/Cook/Verifier.lean](../Audit/Cook/Verifier.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Cook.safe_test`](../Audit/Cook/Verifier.lean#L18) | [∅](axiomas.txt#L272) |
| [`Audit.Cook.Clean.append`](../Audit/Cook/Verifier.lean#L25) | [P](axiomas.txt#L273) |
| [`Audit.Cook.clean_emit`](../Audit/Cook/Verifier.lean#L30) | [P C Q](axiomas.txt#L274) |
| [`Audit.Cook.safe_execute`](../Audit/Cook/Verifier.lean#L55) | [P C Q](axiomas.txt#L275) |
| [`Audit.Cook.safe_step`](../Audit/Cook/Verifier.lean#L61) | [P C Q](axiomas.txt#L276) |
| [`Audit.Cook.safe_run`](../Audit/Cook/Verifier.lean#L75) | [P C Q](axiomas.txt#L277) |
| [`Audit.Cook.clean_verifier`](../Audit/Cook/Verifier.lean#L87) | [P C Q](axiomas.txt#L278) |
| [`Audit.Cook.verify_moves`](../Audit/Cook/Verifier.lean#L93) | [P C Q](axiomas.txt#L279) |
| [`Audit.Cook.guess_verify`](../Audit/Cook/Verifier.lean#L102) | [P C Q](axiomas.txt#L280) |
| [`Audit.Cook.certificate_NP`](../Audit/Cook/Verifier.lean#L116) | [P C Q](axiomas.txt#L281) |

## [Audit/Examples.lean](../Audit/Examples.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Examples.designated_contradiction`](../Audit/Examples.lean#L8) | [∅](axiomas.txt#L282) |
| [`Audit.Examples.absent_supports`](../Audit/Examples.lean#L12) | [∅](axiomas.txt#L283) |
| [`Audit.Examples.possibilities_without_actuality`](../Audit/Examples.lean#L16) | [∅](axiomas.txt#L284) |
| [`Audit.Examples.sample_bits`](../Audit/Examples.lean#L24) | [∅](axiomas.txt#L285) |
| [`Audit.Examples.concrete_difference`](../Audit/Examples.lean#L27) | [P C Q](axiomas.txt#L286) |
| [`Audit.Examples.negative_sat`](../Audit/Examples.lean#L34) | [P C](axiomas.txt#L287) |
| [`Audit.Examples.empty_word_rejected`](../Audit/Examples.lean#L39) | [P C Q](axiomas.txt#L288) |
| [`Audit.Examples.free_variable_rejected`](../Audit/Examples.lean#L42) | [P C](axiomas.txt#L289) |
| [`Audit.Examples.quantifier_order`](../Audit/Examples.lean#L49) | [P C](axiomas.txt#L290) |

## [Audit/Executable.lean](../Audit/Executable.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Executable.treeCheck_eq_A`](../Audit/Executable.lean#L14) | [P C Q](axiomas.txt#L291) |
| [`Audit.Executable.runSAT_eq`](../Audit/Executable.lean#L21) | [P C Q](axiomas.txt#L292) |
| [`Audit.Executable.runSAT_spec`](../Audit/Executable.lean#L24) | [P C Q](axiomas.txt#L293) |
| [`Audit.Executable.visit_spec`](../Audit/Executable.lean#L36) | [∅](axiomas.txt#L294) |
| [`Audit.Executable.measured_spec`](../Audit/Executable.lean#L47) | [P C](axiomas.txt#L295) |
| [`Audit.Executable.measured_correct`](../Audit/Executable.lean#L52) | [P C Q](axiomas.txt#L296) |
| [`Audit.Executable.exact_leaves`](../Audit/Executable.lean#L57) | [P C](axiomas.txt#L297) |
| [`Audit.Executable.family_size`](../Audit/Executable.lean#L66) | [P C Q](axiomas.txt#L298) |
| [`Audit.Executable.family_yes`](../Audit/Executable.lean#L71) | [P C](axiomas.txt#L299) |
| [`Audit.Executable.shift_clock`](../Audit/Executable.lean#L75) | [P C Q](axiomas.txt#L300) |
| [`Audit.Executable.exhaustive_cost`](../Audit/Executable.lean#L83) | [P C Q](axiomas.txt#L301) |
| [`Audit.Executable.no_leaf_clock`](../Audit/Executable.lean#L91) | [P C Q](axiomas.txt#L302) |

## [Audit/Existence.lean](../Audit/Existence.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Existence.steps_iff`](../Audit/Existence.lean#L30) | [P Q](axiomas.txt#L303) |
| [`Audit.Existence.combined_derivation`](../Audit/Existence.lean#L55) | [P Q](axiomas.txt#L304) |
| [`Audit.Existence.positive_witness`](../Audit/Existence.lean#L64) | [P Q](axiomas.txt#L305) |
| [`Audit.Existence.some_system`](../Audit/Existence.lean#L75) | [P Q](axiomas.txt#L306) |
| [`Audit.Existence.negative_witness`](../Audit/Existence.lean#L81) | [P C Q](axiomas.txt#L307) |
| [`Audit.Existence.all_sources_unsound`](../Audit/Existence.lean#L90) | [P C Q](axiomas.txt#L308) |
| [`Audit.Existence.no_faithful_all_names`](../Audit/Existence.lean#L96) | [P C Q](axiomas.txt#L309) |
| [`Audit.Existence.sound_derivation`](../Audit/Existence.lean#L103) | [P C Q](axiomas.txt#L310) |
| [`Audit.Existence.faithful_pool_iff`](../Audit/Existence.lean#L107) | [P C Q](axiomas.txt#L311) |
| [`Audit.Existence.left_iff`](../Audit/Existence.lean#L125) | [P C Q](axiomas.txt#L312) |
| [`Audit.Existence.faithful_existence_iff`](../Audit/Existence.lean#L141) | [P C Q](axiomas.txt#L313) |
| [`Audit.Existence.minimal_faithful_iff`](../Audit/Existence.lean#L149) | [P C Q](axiomas.txt#L314) |
| [`Audit.Existence.faithful_iff_tqbf`](../Audit/Existence.lean#L158) | [P C Q](axiomas.txt#L315) |

## [Audit/Hardness/Actions.lean](../Audit/Hardness/Actions.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.eval_assign`](../Audit/Hardness/Actions.lean#L15) | [P C Q](axiomas.txt#L316) |
| [`Audit.Hardness.eval_copy`](../Audit/Hardness/Actions.lean#L21) | [P C Q](axiomas.txt#L317) |
| [`Audit.Hardness.eval_setBits`](../Audit/Hardness/Actions.lean#L23) | [P C Q](axiomas.txt#L318) |
| [`Audit.Hardness.scope_assign`](../Audit/Hardness/Actions.lean#L28) | [P C Q](axiomas.txt#L319) |
| [`Audit.Hardness.scope_copy`](../Audit/Hardness/Actions.lean#L32) | [P C Q](axiomas.txt#L320) |
| [`Audit.Hardness.scope_setBits`](../Audit/Hardness/Actions.lean#L36) | [P C Q](axiomas.txt#L321) |
| [`Audit.Hardness.field_end`](../Audit/Hardness/Actions.lean#L60) | [P C](axiomas.txt#L322) |
| [`Audit.Hardness.field_pop`](../Audit/Hardness/Actions.lean#L63) | [P C](axiomas.txt#L323) |
| [`Audit.Hardness.field_push`](../Audit/Hardness/Actions.lean#L67) | [P C](axiomas.txt#L324) |
| [`Audit.Hardness.eval_shifted`](../Audit/Hardness/Actions.lean#L71) | [P C Q](axiomas.txt#L325) |
| [`Audit.Hardness.scope_shifted`](../Audit/Hardness/Actions.lean#L91) | [P C Q](axiomas.txt#L326) |
| [`Audit.Hardness.eval_action`](../Audit/Hardness/Actions.lean#L100) | [P C Q](axiomas.txt#L327) |
| [`Audit.Hardness.scope_action`](../Audit/Hardness/Actions.lean#L113) | [P C Q](axiomas.txt#L328) |
| [`Audit.Hardness.eval_update`](../Audit/Hardness/Actions.lean#L123) | [P C Q](axiomas.txt#L329) |
| [`Audit.Hardness.scope_update`](../Audit/Hardness/Actions.lean#L132) | [P C Q](axiomas.txt#L330) |

## [Audit/Hardness/Blocks.lean](../Audit/Hardness/Blocks.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.tab_length`](../Audit/Hardness/Blocks.lean#L9) | [P](axiomas.txt#L331) |
| [`Audit.Hardness.tab_bit`](../Audit/Hardness/Blocks.lean#L11) | [P C](axiomas.txt#L332) |
| [`Audit.Hardness.bit_append_left`](../Audit/Hardness/Blocks.lean#L23) | [P C](axiomas.txt#L333) |
| [`Audit.Hardness.bit_append_right`](../Audit/Hardness/Blocks.lean#L26) | [P C](axiomas.txt#L334) |
| [`Audit.Hardness.contains_tab`](../Audit/Hardness/Blocks.lean#L30) | [P C](axiomas.txt#L335) |
| [`Audit.Hardness.contains_append`](../Audit/Hardness/Blocks.lean#L37) | [P C Q](axiomas.txt#L336) |
| [`Audit.Hardness.Contains.extend`](../Audit/Hardness/Blocks.lean#L56) | [P C Q](axiomas.txt#L337) |
| [`Audit.Hardness.contains_new`](../Audit/Hardness/Blocks.lean#L60) | [P C](axiomas.txt#L338) |
| [`Audit.Hardness.contains_extension`](../Audit/Hardness/Blocks.lean#L64) | [P C](axiomas.txt#L339) |
| [`Audit.Hardness.same_of_contains`](../Audit/Hardness/Blocks.lean#L67) | [P C Q](axiomas.txt#L340) |
| [`Audit.Hardness.Same.transfer`](../Audit/Hardness/Blocks.lean#L71) | [P C Q](axiomas.txt#L341) |
| [`Audit.Hardness.block_pos`](../Audit/Hardness/Blocks.lean#L79) | [P C Q](axiomas.txt#L342) |
| [`Audit.Hardness.stack_length`](../Audit/Hardness/Blocks.lean#L97) | [P C](axiomas.txt#L343) |
| [`Audit.Hardness.serial_length`](../Audit/Hardness/Blocks.lean#L100) | [P C Q](axiomas.txt#L344) |
| [`Audit.Hardness.rep_iff`](../Audit/Hardness/Blocks.lean#L111) | [P C Q](axiomas.txt#L345) |
| [`Audit.Hardness.stack_iff`](../Audit/Hardness/Blocks.lean#L118) | [P C Q](axiomas.txt#L346) |
| [`Audit.Hardness.out_bit`](../Audit/Hardness/Blocks.lean#L124) | [P C Q](axiomas.txt#L347) |

## [Audit/Hardness/Build.lean](../Audit/Hardness/Build.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.write_append`](../Audit/Hardness/Build.lean#L11) | [P](axiomas.txt#L348) |
| [`Audit.Hardness.write_front`](../Audit/Hardness/Build.lean#L22) | [P](axiomas.txt#L349) |
| [`Audit.Hardness.write_var`](../Audit/Hardness/Build.lean#L25) | [P](axiomas.txt#L350) |
| [`Audit.Hardness.conj_width`](../Audit/Hardness/Build.lean#L32) | [P](axiomas.txt#L351) |
| [`Audit.Hardness.build_var`](../Audit/Hardness/Build.lean#L41) | [P C Q](axiomas.txt#L352) |
| [`Audit.Hardness.build_literal`](../Audit/Hardness/Build.lean#L48) | [P C Q](axiomas.txt#L353) |
| [`Audit.Hardness.build_neg`](../Audit/Hardness/Build.lean#L52) | [P C Q](axiomas.txt#L354) |
| [`Audit.Hardness.build_conj`](../Audit/Hardness/Build.lean#L55) | [P C Q](axiomas.txt#L355) |
| [`Audit.Hardness.build_disj`](../Audit/Hardness/Build.lean#L63) | [P C Q](axiomas.txt#L356) |
| [`Audit.Hardness.build_equalBit`](../Audit/Hardness/Build.lean#L71) | [P C Q](axiomas.txt#L357) |
| [`Audit.Hardness.build_mux`](../Audit/Hardness/Build.lean#L75) | [P C Q](axiomas.txt#L358) |
| [`Audit.Hardness.chain_width`](../Audit/Hardness/Build.lean#L83) | [P C Q](axiomas.txt#L359) |
| [`Audit.Hardness.build_chain`](../Audit/Hardness/Build.lean#L94) | [P C Q](axiomas.txt#L360) |
| [`Audit.Hardness.build_every`](../Audit/Hardness/Build.lean#L118) | [P C Q](axiomas.txt#L361) |

## [Audit/Hardness/BuildReach.lean](../Audit/Hardness/BuildReach.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.build_link`](../Audit/Hardness/BuildReach.lean#L12) | [P C Q](axiomas.txt#L362) |
| [`Audit.Hardness.next_eq`](../Audit/Hardness/BuildReach.lean#L23) | [P C Q](axiomas.txt#L363) |
| [`Audit.Hardness.bottomUp_eq`](../Audit/Hardness/BuildReach.lean#L33) | [P C Q](axiomas.txt#L364) |
| [`Audit.Hardness.build_reach`](../Audit/Hardness/BuildReach.lean#L44) | [P C Q](axiomas.txt#L365) |
| [`Audit.Hardness.build_tab`](../Audit/Hardness/BuildReach.lean#L58) | [P C Q](axiomas.txt#L366) |
| [`Audit.Hardness.build_stack`](../Audit/Hardness/BuildReach.lean#L70) | [P C Q](axiomas.txt#L367) |
| [`Audit.Hardness.build_start`](../Audit/Hardness/BuildReach.lean#L75) | [P C Q](axiomas.txt#L368) |
| [`Audit.Hardness.build_matrix`](../Audit/Hardness/BuildReach.lean#L80) | [P C Q](axiomas.txt#L369) |
| [`Audit.Hardness.build_rounds`](../Audit/Hardness/BuildReach.lean#L89) | [P C Q](axiomas.txt#L370) |
| [`Audit.Hardness.build_quantifiers`](../Audit/Hardness/BuildReach.lean#L111) | [P C Q](axiomas.txt#L371) |
| [`Audit.Hardness.build_instance`](../Audit/Hardness/BuildReach.lean#L117) | [P C Q](axiomas.txt#L372) |
| [`Audit.Hardness.build_reduce`](../Audit/Hardness/BuildReach.lean#L126) | [P C Q](axiomas.txt#L373) |

## [Audit/Hardness/BuildStep.lean](../Audit/Hardness/BuildStep.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.build_assign`](../Audit/Hardness/BuildStep.lean#L11) | [P C Q](axiomas.txt#L374) |
| [`Audit.Hardness.build_copy`](../Audit/Hardness/BuildStep.lean#L15) | [P C Q](axiomas.txt#L375) |
| [`Audit.Hardness.build_setBits`](../Audit/Hardness/BuildStep.lean#L19) | [P C Q](axiomas.txt#L376) |
| [`Audit.Hardness.build_shift`](../Audit/Hardness/BuildStep.lean#L23) | [P C Q](axiomas.txt#L377) |
| [`Audit.Hardness.build_action`](../Audit/Hardness/BuildStep.lean#L36) | [P C Q](axiomas.txt#L378) |
| [`Audit.Hardness.build_control`](../Audit/Hardness/BuildStep.lean#L41) | [P C Q](axiomas.txt#L379) |
| [`Audit.Hardness.build_update`](../Audit/Hardness/BuildStep.lean#L50) | [P C Q](axiomas.txt#L380) |
| [`Audit.Hardness.build_pop`](../Audit/Hardness/BuildStep.lean#L60) | [P C Q](axiomas.txt#L381) |
| [`Audit.Hardness.build_instruction`](../Audit/Hardness/BuildStep.lean#L65) | [P C Q](axiomas.txt#L382) |
| [`Audit.Hardness.build_blockSize`](../Audit/Hardness/BuildStep.lean#L75) | [P C Q](axiomas.txt#L383) |
| [`Audit.Hardness.build_dispatch`](../Audit/Hardness/BuildStep.lean#L79) | [P C Q](axiomas.txt#L384) |
| [`Audit.Hardness.build_transition`](../Audit/Hardness/BuildStep.lean#L88) | [P C Q](axiomas.txt#L385) |

## [Audit/Hardness/Clock.lean](../Audit/Hardness/Clock.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.mem_words`](../Audit/Hardness/Clock.lean#L15) | [P Q](axiomas.txt#L386) |
| [`Audit.Hardness.mem_shortWords`](../Audit/Hardness/Clock.lean#L24) | [P C Q](axiomas.txt#L387) |
| [`Audit.Hardness.short_count`](../Audit/Hardness/Clock.lean#L36) | [P C Q](axiomas.txt#L388) |
| [`Audit.Hardness.flat_count`](../Audit/Hardness/Clock.lean#L51) | [P](axiomas.txt#L389) |
| [`Audit.Hardness.live_bound`](../Audit/Hardness/Clock.lean#L57) | [P C Q](axiomas.txt#L390) |
| [`Audit.Hardness.mem_live`](../Audit/Hardness/Clock.lean#L64) | [P C Q](axiomas.txt#L391) |
| [`Audit.Hardness.later_halts`](../Audit/Hardness/Clock.lean#L76) | [P C Q](axiomas.txt#L392) |
| [`Audit.Hardness.cycle_halts`](../Audit/Hardness/Clock.lean#L81) | [P C Q](axiomas.txt#L393) |
| [`Audit.Hardness.space_clock`](../Audit/Hardness/Clock.lean#L96) | [P C Q](axiomas.txt#L394) |

## [Audit/Hardness/Link.lean](../Audit/Hardness/Link.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.Contains.unique`](../Audit/Hardness/Link.lean#L26) | [P C Q](axiomas.txt#L395) |
| [`Audit.Hardness.scope_link`](../Audit/Hardness/Link.lean#L33) | [P C Q](axiomas.txt#L396) |
| [`Audit.Hardness.extended_size`](../Audit/Hardness/Link.lean#L41) | [P C Q](axiomas.txt#L397) |
| [`Audit.Hardness.flag_value`](../Audit/Hardness/Link.lean#L48) | [P C](axiomas.txt#L398) |
| [`Audit.Hardness.copy_from`](../Audit/Hardness/Link.lean#L55) | [P C Q](axiomas.txt#L399) |
| [`Audit.Hardness.link_spec`](../Audit/Hardness/Link.lean#L60) | [P C Q](axiomas.txt#L400) |
| [`Audit.Hardness.fill_pair`](../Audit/Hardness/Link.lean#L82) | [P C Q](axiomas.txt#L401) |
| [`Audit.Hardness.link_realizable`](../Audit/Hardness/Link.lean#L89) | [P C Q](axiomas.txt#L402) |

## [Audit/Hardness/Logic.lean](../Audit/Hardness/Logic.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.eval_lit`](../Audit/Hardness/Logic.lean#L26) | [P C](axiomas.txt#L403) |
| [`Audit.Hardness.eval_conj`](../Audit/Hardness/Logic.lean#L29) | [P C](axiomas.txt#L404) |
| [`Audit.Hardness.eval_equal`](../Audit/Hardness/Logic.lean#L32) | [P C](axiomas.txt#L405) |
| [`Audit.Hardness.eval_mux`](../Audit/Hardness/Logic.lean#L36) | [P C](axiomas.txt#L406) |
| [`Audit.Hardness.eval_every`](../Audit/Hardness/Logic.lean#L40) | [P C Q](axiomas.txt#L407) |
| [`Audit.Hardness.scope_lit`](../Audit/Hardness/Logic.lean#L52) | [∅](axiomas.txt#L408) |
| [`Audit.Hardness.scope_equal`](../Audit/Hardness/Logic.lean#L55) | [∅](axiomas.txt#L409) |
| [`Audit.Hardness.scope_mux`](../Audit/Hardness/Logic.lean#L58) | [∅](axiomas.txt#L410) |
| [`Audit.Hardness.scope_every`](../Audit/Hardness/Logic.lean#L61) | [P C Q](axiomas.txt#L411) |
| [`Audit.Hardness.scope_mono`](../Audit/Hardness/Logic.lean#L67) | [∅](axiomas.txt#L412) |
| [`Audit.Hardness.eval_append`](../Audit/Hardness/Logic.lean#L73) | [P C](axiomas.txt#L413) |
| [`Audit.Hardness.pull_conj`](../Audit/Hardness/Logic.lean#L80) | [P C](axiomas.txt#L414) |
| [`Audit.Hardness.exBlock_spec`](../Audit/Hardness/Logic.lean#L104) | [P C Q](axiomas.txt#L415) |

## [Audit/Hardness/Reach.lean](../Audit/Hardness/Reach.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.round_length`](../Audit/Hardness/Reach.lean#L21) | [P C Q](axiomas.txt#L416) |
| [`Audit.Hardness.scope_reach`](../Audit/Hardness/Reach.lean#L26) | [P C Q](axiomas.txt#L417) |
| [`Audit.Hardness.checks_more`](../Audit/Hardness/Reach.lean#L40) | [P C Q](axiomas.txt#L418) |
| [`Audit.Hardness.checks_iff`](../Audit/Hardness/Reach.lean#L66) | [P C Q](axiomas.txt#L419) |

## [Audit/Hardness/Reduction.lean](../Audit/Hardness/Reduction.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.scope_conditions`](../Audit/Hardness/Reduction.lean#L28) | [P C Q](axiomas.txt#L420) |
| [`Audit.Hardness.scope_matrix`](../Audit/Hardness/Reduction.lean#L33) | [P C Q](axiomas.txt#L421) |
| [`Audit.Hardness.eval_conditions`](../Audit/Hardness/Reduction.lean#L40) | [P C Q](axiomas.txt#L422) |
| [`Audit.Hardness.instance_iff`](../Audit/Hardness/Reduction.lean#L46) | [P C Q](axiomas.txt#L423) |
| [`Audit.Hardness.instance_correct`](../Audit/Hardness/Reduction.lean#L60) | [P C Q](axiomas.txt#L424) |
| [`Audit.Hardness.reduce_correct`](../Audit/Hardness/Reduction.lean#L87) | [P C Q](axiomas.txt#L425) |

## [Audit/Hardness/Transition.lean](../Audit/Hardness/Transition.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Hardness.eval_pop`](../Audit/Hardness/Transition.lean#L35) | [P C Q](axiomas.txt#L426) |
| [`Audit.Hardness.eval_instruction`](../Audit/Hardness/Transition.lean#L44) | [P C Q](axiomas.txt#L427) |
| [`Audit.Hardness.eval_stay`](../Audit/Hardness/Transition.lean#L61) | [P C Q](axiomas.txt#L428) |
| [`Audit.Hardness.eval_dispatch`](../Audit/Hardness/Transition.lean#L67) | [P C Q](axiomas.txt#L429) |
| [`Audit.Hardness.eval_transition`](../Audit/Hardness/Transition.lean#L89) | [P C Q](axiomas.txt#L430) |
| [`Audit.Hardness.scope_pop`](../Audit/Hardness/Transition.lean#L103) | [P C Q](axiomas.txt#L431) |
| [`Audit.Hardness.scope_instruction`](../Audit/Hardness/Transition.lean#L108) | [P C Q](axiomas.txt#L432) |
| [`Audit.Hardness.scope_dispatch`](../Audit/Hardness/Transition.lean#L119) | [P C Q](axiomas.txt#L433) |
| [`Audit.Hardness.scope_transition`](../Audit/Hardness/Transition.lean#L129) | [P C Q](axiomas.txt#L434) |

## [Audit/Logic/Adequacy.lean](../Audit/Logic/Adequacy.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.adequacy`](../Audit/Logic/Adequacy.lean#L17) | [P C Q](axiomas.txt#L435) |
| [`Audit.Modal.finite_countermodel`](../Audit/Logic/Adequacy.lean#L29) | [P C Q](axiomas.txt#L436) |
| [`Audit.Modal.no_derivation_of_explosion`](../Audit/Logic/Adequacy.lean#L41) | [P C Q](axiomas.txt#L437) |
| [`Audit.Modal.no_derivation_modal_explosion`](../Audit/Logic/Adequacy.lean#L45) | [P C Q](axiomas.txt#L438) |
| [`Audit.Modal.selection_derivable`](../Audit/Logic/Adequacy.lean#L51) | [P C Q](axiomas.txt#L439) |
| [`Audit.Modal.transfer_underivable`](../Audit/Logic/Adequacy.lean#L54) | [P C Q](axiomas.txt#L440) |
| [`Audit.Modal.contradiction_insufficient`](../Audit/Logic/Adequacy.lean#L57) | [P C Q](axiomas.txt#L441) |
| [`Audit.Modal.strengthened_underivable`](../Audit/Logic/Adequacy.lean#L61) | [P C Q](axiomas.txt#L442) |

## [Audit/Logic/Completeness.lean](../Audit/Logic/Completeness.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Complete.left`](../Audit/Logic/Completeness.lean#L13) | [P Q](axiomas.txt#L443) |
| [`Audit.Modal.Complete.right`](../Audit/Logic/Completeness.lean#L46) | [P Q](axiomas.txt#L444) |
| [`Audit.Modal.tableaux_complete`](../Audit/Logic/Completeness.lean#L79) | [P C Q](axiomas.txt#L445) |
| [`Audit.Modal.designated_norms`](../Audit/Logic/Completeness.lean#L92) | [P Q](axiomas.txt#L446) |
| [`Audit.Modal.local_adequacy`](../Audit/Logic/Completeness.lean#L98) | [P C Q](axiomas.txt#L447) |

## [Audit/Logic/Evaluate.lean](../Audit/Logic/Evaluate.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Finite.compute_spec`](../Audit/Logic/Evaluate.lean#L31) | [P](axiomas.txt#L448) |
| [`Audit.Modal.Finite.evaluate_spec`](../Audit/Logic/Evaluate.lean#L41) | [P Q](axiomas.txt#L449) |
| [`Audit.Modal.Finite.raw_spec`](../Audit/Logic/Evaluate.lean#L55) | [∅](axiomas.txt#L450) |
| [`Audit.Modal.Finite.direct`](../Audit/Logic/Evaluate.lean#L60) | [P Q](axiomas.txt#L451) |
| [`Audit.Modal.Finite.reports_spec`](../Audit/Logic/Evaluate.lean#L67) | [P Q](axiomas.txt#L452) |
| [`Audit.Modal.Finite.three_universal`](../Audit/Logic/Evaluate.lean#L77) | [P](axiomas.txt#L453) |
| [`Audit.Modal.Finite.sample_values`](../Audit/Logic/Evaluate.lean#L89) | [∅](axiomas.txt#L454) |

## [Audit/Logic/Filtration.lean](../Audit/Logic/Filtration.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Filtration.edge`](../Audit/Logic/Filtration.lean#L20) | [P C Q](axiomas.txt#L455) |
| [`Audit.Modal.Filtration.all_edges`](../Audit/Logic/Filtration.lean#L28) | [P C Q](axiomas.txt#L456) |
| [`Audit.Modal.Filtration.some_edge`](../Audit/Logic/Filtration.lean#L37) | [P C Q](axiomas.txt#L457) |
| [`Audit.Modal.Filtration.truth`](../Audit/Logic/Filtration.lean#L46) | [P C Q](axiomas.txt#L458) |
| [`Audit.Modal.Filtration.premises_preserved`](../Audit/Logic/Filtration.lean#L78) | [P C Q](axiomas.txt#L459) |
| [`Audit.Modal.Filtration.goal_preserved`](../Audit/Logic/Filtration.lean#L86) | [P C Q](axiomas.txt#L460) |

## [Audit/Logic/Normal.lean](../Audit/Logic/Normal.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Normal.every_spec`](../Audit/Logic/Normal.lean#L41) | [P Q](axiomas.txt#L461) |
| [`Audit.Modal.Normal.any_spec`](../Audit/Logic/Normal.lean#L47) | [P Q](axiomas.txt#L462) |
| [`Audit.Modal.normalize_correct`](../Audit/Logic/Normal.lean#L84) | [P Q](axiomas.txt#L463) |
| [`Audit.Modal.normalize_positive`](../Audit/Logic/Normal.lean#L95) | [P Q](axiomas.txt#L464) |
| [`Audit.Modal.read_surjective`](../Audit/Logic/Normal.lean#L100) | [Q](axiomas.txt#L465) |

## [Audit/Logic/Profiles.lean](../Audit/Logic/Profiles.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Filtration.mem_parts`](../Audit/Logic/Profiles.lean#L21) | [∅](axiomas.txt#L466) |
| [`Audit.Modal.Filtration.basis_contains`](../Audit/Logic/Profiles.lean#L25) | [P Q](axiomas.txt#L467) |
| [`Audit.Modal.Filtration.profiles_length`](../Audit/Logic/Profiles.lean#L38) | [P C Q](axiomas.txt#L468) |
| [`Audit.Modal.Filtration.mem_profiles`](../Audit/Logic/Profiles.lean#L45) | [P Q](axiomas.txt#L469) |
| [`Audit.Modal.Filtration.states_length`](../Audit/Logic/Profiles.lean#L59) | [P C Q](axiomas.txt#L470) |
| [`Audit.Modal.Filtration.states_all`](../Audit/Logic/Profiles.lean#L62) | [P Q](axiomas.txt#L471) |
| [`Audit.Modal.Filtration.Table.adjacent`](../Audit/Logic/Profiles.lean#L72) | [P Q](axiomas.txt#L472) |
| [`Audit.Modal.Filtration.mark_injective`](../Audit/Logic/Profiles.lean#L80) | [P C Q](axiomas.txt#L473) |
| [`Audit.Modal.Filtration.agrees`](../Audit/Logic/Profiles.lean#L94) | [P C Q](axiomas.txt#L474) |
| [`Audit.Modal.Filtration.pick_project`](../Audit/Logic/Profiles.lean#L104) | [P C Q](axiomas.txt#L475) |
| [`Audit.Modal.Filtration.selected`](../Audit/Logic/Profiles.lean#L109) | [P C Q](axiomas.txt#L476) |

## [Audit/Logic/ReportAdequacy.lean](../Audit/Logic/ReportAdequacy.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Reports.adequacy`](../Audit/Logic/ReportAdequacy.lean#L19) | [P C Q](axiomas.txt#L477) |
| [`Audit.Modal.Reports.calculus_eq`](../Audit/Logic/ReportAdequacy.lean#L34) | [P C Q](axiomas.txt#L478) |
| [`Audit.Modal.Reports.syntactic_witness`](../Audit/Logic/ReportAdequacy.lean#L39) | [P C Q](axiomas.txt#L479) |

## [Audit/Logic/ReportFrames.lean](../Audit/Logic/ReportFrames.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Reports.points_length`](../Audit/Logic/ReportFrames.lean#L16) | [P C Q](axiomas.txt#L480) |
| [`Audit.Modal.Reports.universal`](../Audit/Logic/ReportFrames.lean#L22) | [P Q](axiomas.txt#L481) |
| [`Audit.Modal.Reports.distinct`](../Audit/Logic/ReportFrames.lean#L29) | [∅](axiomas.txt#L482) |
| [`Audit.Modal.Reports.small_generated`](../Audit/Logic/ReportFrames.lean#L41) | [P C Q](axiomas.txt#L483) |
| [`Audit.Modal.Reports.all_points`](../Audit/Logic/ReportFrames.lean#L45) | [P C Q](axiomas.txt#L484) |
| [`Audit.Modal.Reports.some_point`](../Audit/Logic/ReportFrames.lean#L53) | [P C Q](axiomas.txt#L485) |
| [`Audit.Modal.Reports.truth`](../Audit/Logic/ReportFrames.lean#L61) | [P C Q](axiomas.txt#L486) |
| [`Audit.Modal.Reports.holds_small`](../Audit/Logic/ReportFrames.lean#L88) | [P C Q](axiomas.txt#L487) |

## [Audit/Logic/ReportNormal.lean](../Audit/Logic/ReportNormal.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Normal.replace_spec`](../Audit/Logic/ReportNormal.lean#L20) | [∅](axiomas.txt#L488) |
| [`Audit.Modal.Reports.expand_spec`](../Audit/Logic/ReportNormal.lean#L37) | [P Q](axiomas.txt#L489) |
| [`Audit.Modal.Reports.unroll_spec`](../Audit/Logic/ReportNormal.lean#L58) | [P Q](axiomas.txt#L490) |
| [`Audit.Modal.Reports.local_adequacy`](../Audit/Logic/ReportNormal.lean#L65) | [P C Q](axiomas.txt#L491) |

## [Audit/Logic/Tableau.lean](../Audit/Logic/Tableau.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.all_cons`](../Audit/Logic/Tableau.lean#L29) | [P Q](axiomas.txt#L492) |
| [`Audit.Modal.all_nil`](../Audit/Logic/Tableau.lean#L32) | [P Q](axiomas.txt#L493) |
| [`Audit.Modal.Closed.sound`](../Audit/Logic/Tableau.lean#L40) | [P C Q](axiomas.txt#L494) |
| [`Audit.Modal.saturated`](../Audit/Logic/Tableau.lean#L77) | [P C Q](axiomas.txt#L495) |

## [Audit/Machine.lean](../Audit/Machine.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Machine.run_add`](../Audit/Machine.lean#L84) | [P C Q](axiomas.txt#L496) |
| [`Audit.Machine.run_succ`](../Audit/Machine.lean#L95) | [P C Q](axiomas.txt#L497) |
| [`Audit.Machine.run_stopped`](../Audit/Machine.lean#L99) | [P C](axiomas.txt#L498) |
| [`Audit.Machine.run_stable`](../Audit/Machine.lean#L104) | [P C Q](axiomas.txt#L499) |
| [`Audit.Machine.out_unique`](../Audit/Machine.lean#L109) | [P C Q](axiomas.txt#L500) |
| [`Audit.Machine.space_execute`](../Audit/Machine.lean#L115) | [P C Q](axiomas.txt#L501) |
| [`Audit.Machine.space_step`](../Audit/Machine.lean#L121) | [P C Q](axiomas.txt#L502) |
| [`Audit.Machine.space_run`](../Audit/Machine.lean#L127) | [P C Q](axiomas.txt#L503) |
| [`Audit.Machine.query_length`](../Audit/Machine.lean#L134) | [P C Q](axiomas.txt#L504) |
| [`Audit.Machine.reply_spec`](../Audit/Machine.lean#L140) | [P C](axiomas.txt#L505) |
| [`Audit.Machine.different_runs`](../Audit/Machine.lean#L143) | [P C](axiomas.txt#L506) |

## [Audit/Modal/Frames.lean](../Audit/Modal/Frames.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Argument.frame_iff`](../Audit/Modal/Frames.lean#L17) | [∅](axiomas.txt#L507) |
| [`Audit.Argument.bivalent_on_distinct`](../Audit/Modal/Frames.lean#L33) | [∅](axiomas.txt#L508) |
| [`Audit.Argument.any_accessibility`](../Audit/Modal/Frames.lean#L44) | [∅](axiomas.txt#L509) |

## [Audit/Modal/Laws.lean](../Audit/Modal/Laws.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.universal_equivalence`](../Audit/Modal/Laws.lean#L18) | [∅](axiomas.txt#L510) |
| [`Audit.Modal.box_T`](../Audit/Modal/Laws.lean#L23) | [∅](axiomas.txt#L511) |
| [`Audit.Modal.box_four`](../Audit/Modal/Laws.lean#L26) | [∅](axiomas.txt#L512) |
| [`Audit.Modal.dia_five`](../Audit/Modal/Laws.lean#L31) | [∅](axiomas.txt#L513) |
| [`Audit.Modal.name_to_dia`](../Audit/Modal/Laws.lean#L37) | [∅](axiomas.txt#L514) |
| [`Audit.Modal.box_to_actual_iff`](../Audit/Modal/Laws.lean#L45) | [∅](axiomas.txt#L515) |
| [`Audit.Modal.possible_to_actual_iff`](../Audit/Modal/Laws.lean#L53) | [∅](axiomas.txt#L516) |
| [`Audit.Modal.name_to_actual_iff`](../Audit/Modal/Laws.lean#L63) | [∅](axiomas.txt#L517) |
| [`Audit.Modal.classical_fragment`](../Audit/Modal/Laws.lean#L75) | [P C Q](axiomas.txt#L518) |
| [`Audit.Modal.no_glut`](../Audit/Modal/Laws.lean#L92) | [P C Q](axiomas.txt#L519) |
| [`Audit.Modal.inconsistency_possible`](../Audit/Modal/Laws.lean#L100) | [∅](axiomas.txt#L520) |
| [`Audit.Modal.non_explosion`](../Audit/Modal/Laws.lean#L105) | [∅](axiomas.txt#L521) |
| [`Audit.Modal.modal_non_explosion`](../Audit/Modal/Laws.lean#L109) | [∅](axiomas.txt#L522) |
| [`Audit.Modal.material_detachment_fails`](../Audit/Modal/Laws.lean#L118) | [∅](axiomas.txt#L523) |

## [Audit/Modal/Pooling.lean](../Audit/Modal/Pooling.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Pool.source_at`](../Audit/Modal/Pooling.lean#L35) | [∅](axiomas.txt#L524) |
| [`Audit.Modal.Pool.same_sources`](../Audit/Modal/Pooling.lean#L44) | [P Q](axiomas.txt#L525) |
| [`Audit.Modal.Pool.collect_eq`](../Audit/Modal/Pooling.lean#L50) | [P Q](axiomas.txt#L526) |
| [`Audit.Modal.Pool.collect_fixed`](../Audit/Modal/Pooling.lean#L55) | [P Q](axiomas.txt#L527) |
| [`Audit.Modal.Pool.generated_iff`](../Audit/Modal/Pooling.lean#L67) | [P Q](axiomas.txt#L528) |
| [`Audit.Modal.Pool.same_eval`](../Audit/Modal/Pooling.lean#L77) | [P Q](axiomas.txt#L529) |
| [`Audit.Modal.Pool.stable`](../Audit/Modal/Pooling.lean#L89) | [P Q](axiomas.txt#L530) |
| [`Audit.Modal.Pool.transfer`](../Audit/Modal/Pooling.lean#L94) | [P Q](axiomas.txt#L531) |
| [`Audit.Modal.Pool.transfer_in`](../Audit/Modal/Pooling.lean#L102) | [P Q](axiomas.txt#L532) |

## [Audit/Modal/Reports.lean](../Audit/Modal/Reports.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Reports.below_refl`](../Audit/Modal/Reports.lean#L27) | [∅](axiomas.txt#L533) |
| [`Audit.Modal.Reports.other`](../Audit/Modal/Reports.lean#L29) | [P](axiomas.txt#L534) |
| [`Audit.Modal.Reports.at_summary`](../Audit/Modal/Reports.lean#L37) | [P](axiomas.txt#L535) |
| [`Audit.Modal.Reports.generated_iff`](../Audit/Modal/Reports.lean#L46) | [P Q](axiomas.txt#L536) |
| [`Audit.Modal.Reports.upwards`](../Audit/Modal/Reports.lean#L64) | [P Q](axiomas.txt#L537) |
| [`Audit.Modal.Reports.stable`](../Audit/Modal/Reports.lean#L79) | [P Q](axiomas.txt#L538) |
| [`Audit.Modal.Reports.transfer`](../Audit/Modal/Reports.lean#L84) | [P Q](axiomas.txt#L539) |
| [`Audit.Modal.Reports.possible_to_report`](../Audit/Modal/Reports.lean#L89) | [P Q](axiomas.txt#L540) |
| [`Audit.Modal.Reports.test_generated`](../Audit/Modal/Reports.lean#L95) | [P Q](axiomas.txt#L541) |
| [`Audit.Modal.Reports.is_system`](../Audit/Modal/Reports.lean#L99) | [P Q](axiomas.txt#L542) |
| [`Audit.Modal.Reports.genuinely_modal`](../Audit/Modal/Reports.lean#L106) | [P Q](axiomas.txt#L543) |

## [Audit/Modal/Systems.lean](../Audit/Modal/Systems.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.semantic_tarski`](../Audit/Modal/Systems.lean#L47) | [∅](axiomas.txt#L544) |
| [`Audit.Modal.semantic_subst`](../Audit/Modal/Systems.lean#L52) | [P Q](axiomas.txt#L545) |
| [`Audit.Modal.semantic_system`](../Audit/Modal/Systems.lean#L58) | [P Q](axiomas.txt#L546) |
| [`Audit.Modal.system_paraconsistent`](../Audit/Modal/Systems.lean#L62) | [∅](axiomas.txt#L547) |
| [`Audit.Modal.entailment_system`](../Audit/Modal/Systems.lean#L65) | [P C Q](axiomas.txt#L548) |

## [Audit/Modal/Witness.lean](../Audit/Modal/Witness.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Pool.four_universal`](../Audit/Modal/Witness.lean#L13) | [∅](axiomas.txt#L549) |
| [`Audit.Modal.Pool.four_distinct`](../Audit/Modal/Witness.lean#L14) | [∅](axiomas.txt#L550) |
| [`Audit.Modal.Pool.test_generated`](../Audit/Modal/Witness.lean#L21) | [P Q](axiomas.txt#L551) |
| [`Audit.Modal.Pool.non_explosive`](../Audit/Modal/Witness.lean#L24) | [P Q](axiomas.txt#L552) |
| [`Audit.Modal.Pool.genuinely_modal`](../Audit/Modal/Witness.lean#L31) | [P Q](axiomas.txt#L553) |
| [`Audit.Modal.Pool.is_system`](../Audit/Modal/Witness.lean#L38) | [P Q](axiomas.txt#L554) |
| [`Audit.Modal.Pool.transfer_iff`](../Audit/Modal/Witness.lean#L43) | [P Q](axiomas.txt#L555) |

## [Audit/Modal.lean](../Audit/Modal.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Modal.Value.ext`](../Audit/Modal.lean#L32) | [P](axiomas.txt#L556) |
| [`Audit.Modal.Value.double_flip`](../Audit/Modal.lean#L37) | [∅](axiomas.txt#L557) |
| [`Audit.Modal.Value.both_iff`](../Audit/Modal.lean#L39) | [P](axiomas.txt#L558) |
| [`Audit.Modal.Value.neither_iff`](../Audit/Modal.lean#L43) | [P](axiomas.txt#L559) |
| [`Audit.Modal.models_nil`](../Audit/Modal.lean#L100) | [∅](axiomas.txt#L560) |
| [`Audit.Modal.models_cons`](../Audit/Modal.lean#L102) | [∅](axiomas.txt#L561) |
| [`Audit.Modal.holds_neg`](../Audit/Modal.lean#L111) | [∅](axiomas.txt#L562) |
| [`Audit.Modal.holds_conj`](../Audit/Modal.lean#L112) | [∅](axiomas.txt#L563) |
| [`Audit.Modal.holds_disj`](../Audit/Modal.lean#L113) | [∅](axiomas.txt#L564) |
| [`Audit.Modal.holds_at`](../Audit/Modal.lean#L114) | [∅](axiomas.txt#L565) |
| [`Audit.Modal.holds_box`](../Audit/Modal.lean#L115) | [∅](axiomas.txt#L566) |
| [`Audit.Modal.holds_dia`](../Audit/Modal.lean#L116) | [∅](axiomas.txt#L567) |
| [`Audit.Modal.holds_both`](../Audit/Modal.lean#L118) | [P](axiomas.txt#L568) |
| [`Audit.Modal.box_duality`](../Audit/Modal.lean#L121) | [∅](axiomas.txt#L569) |
| [`Audit.Modal.dia_duality`](../Audit/Modal.lean#L122) | [∅](axiomas.txt#L570) |
| [`Audit.Modal.eval_subst`](../Audit/Modal.lean#L137) | [P Q](axiomas.txt#L571) |
| [`Audit.Modal.models_subst`](../Audit/Modal.lean#L145) | [P Q](axiomas.txt#L572) |

## [Audit/Operational.lean](../Audit/Operational.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Operational.embedding`](../Audit/Operational.lean#L25) | [P C Q](axiomas.txt#L573) |
| [`Audit.Operational.diagnostic_spec`](../Audit/Operational.lean#L36) | [P C Q](axiomas.txt#L574) |
| [`Audit.Operational.diagnostic_yes`](../Audit/Operational.lean#L43) | [P C Q](axiomas.txt#L575) |
| [`Audit.Operational.diagnostic_empty`](../Audit/Operational.lean#L50) | [P C Q](axiomas.txt#L576) |
| [`Audit.Operational.diagnostic_B`](../Audit/Operational.lean#L53) | [P C Q](axiomas.txt#L577) |
| [`Audit.Operational.reported_answer`](../Audit/Operational.lean#L58) | [P C Q](axiomas.txt#L578) |
| [`Audit.Operational.diagnostic_premises`](../Audit/Operational.lean#L75) | [P C Q](axiomas.txt#L579) |
| [`Audit.Operational.substitution_obstruction`](../Audit/Operational.lean#L85) | [P C Q](axiomas.txt#L580) |
| [`Audit.Operational.no_structural_extension`](../Audit/Operational.lean#L95) | [P C Q](axiomas.txt#L581) |
| [`Audit.Operational.single_step_price`](../Audit/Operational.lean#L103) | [P C Q](axiomas.txt#L582) |

## [Audit/OracleWorlds.lean](../Audit/OracleWorlds.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.OracleWorlds.distinct`](../Audit/OracleWorlds.lean#L12) | [P C Q](axiomas.txt#L583) |
| [`Audit.OracleWorlds.consistent_premises`](../Audit/OracleWorlds.lean#L14) | [P C Q](axiomas.txt#L584) |
| [`Audit.OracleWorlds.two_possibilities`](../Audit/OracleWorlds.lean#L19) | [P C Q](axiomas.txt#L585) |
| [`Audit.OracleWorlds.neither_necessary`](../Audit/OracleWorlds.lean#L23) | [P C Q](axiomas.txt#L586) |
| [`Audit.OracleWorlds.not_a_possible_contradiction`](../Audit/OracleWorlds.lean#L27) | [P C Q](axiomas.txt#L587) |
| [`Audit.OracleWorlds.modal_profile`](../Audit/OracleWorlds.lean#L35) | [P C Q](axiomas.txt#L588) |
| [`Audit.OracleWorlds.no_oracle_invariance`](../Audit/OracleWorlds.lean#L44) | [P C Q](axiomas.txt#L589) |
| [`Audit.OracleWorlds.modal_step_iff`](../Audit/OracleWorlds.lean#L48) | [P C Q](axiomas.txt#L590) |
| [`Audit.OracleWorlds.combined_generated`](../Audit/OracleWorlds.lean#L58) | [P C Q](axiomas.txt#L591) |
| [`Audit.OracleWorlds.combined_both`](../Audit/OracleWorlds.lean#L61) | [P C Q](axiomas.txt#L592) |
| [`Audit.OracleWorlds.designation_is_not_a_decider`](../Audit/OracleWorlds.lean#L67) | [P C Q](axiomas.txt#L593) |

## [Audit/Positive.lean](../Audit/Positive.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Positive.positive_necessity`](../Audit/Positive.lean#L30) | [P C Q](axiomas.txt#L594) |
| [`Audit.Positive.contested_premises`](../Audit/Positive.lean#L41) | [P C Q](axiomas.txt#L595) |
| [`Audit.Positive.contested_both`](../Audit/Positive.lean#L45) | [P C Q](axiomas.txt#L596) |
| [`Audit.Positive.contested_reflects`](../Audit/Positive.lean#L49) | [P C Q](axiomas.txt#L597) |
| [`Audit.Positive.glut_to_positive`](../Audit/Positive.lean#L51) | [P C Q](axiomas.txt#L598) |
| [`Audit.Positive.glut_iff`](../Audit/Positive.lean#L59) | [P C Q](axiomas.txt#L599) |
| [`Audit.Positive.positive_iff`](../Audit/Positive.lean#L73) | [P C Q](axiomas.txt#L600) |
| [`Audit.Positive.combined_fails_positive`](../Audit/Positive.lean#L80) | [P C Q](axiomas.txt#L601) |

## [Audit/QBF/MatrixSpace.lean](../Audit/QBF/MatrixSpace.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.Reader.stack_bound`](../Audit/QBF/MatrixSpace.lean#L19) | [P C Q](axiomas.txt#L602) |
| [`Audit.QBF.Reader.rank_decreases`](../Audit/QBF/MatrixSpace.lean#L24) | [P C Q](axiomas.txt#L603) |
| [`Audit.QBF.Reader.width_bound`](../Audit/QBF/MatrixSpace.lean#L41) | [P C Q](axiomas.txt#L604) |
| [`Audit.QBF.Reader.terminates`](../Audit/QBF/MatrixSpace.lean#L53) | [P C Q](axiomas.txt#L605) |
| [`Audit.QBF.Reader.drive_spec`](../Audit/QBF/MatrixSpace.lean#L81) | [P C Q](axiomas.txt#L606) |
| [`Audit.QBF.Reader.check_spec`](../Audit/QBF/MatrixSpace.lean#L101) | [P C Q](axiomas.txt#L607) |
| [`Audit.QBF.Reader.can_check`](../Audit/QBF/MatrixSpace.lean#L104) | [P C Q](axiomas.txt#L608) |

## [Audit/QBF/Prefix.lean](../Audit/QBF/Prefix.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.bits_roundtrip`](../Audit/QBF/Prefix.lean#L15) | [P](axiomas.txt#L609) |
| [`Audit.QBF.put_eq_pack`](../Audit/QBF/Prefix.lean#L20) | [P](axiomas.txt#L610) |
| [`Audit.QBF.strip_pack`](../Audit/QBF/Prefix.lean#L29) | [P C](axiomas.txt#L611) |
| [`Audit.QBF.strip_inv`](../Audit/QBF/Prefix.lean#L37) | [P C](axiomas.txt#L612) |
| [`Audit.QBF.strip_trace`](../Audit/QBF/Prefix.lean#L53) | [P C Q](axiomas.txt#L613) |
| [`Audit.QBF.can_strip`](../Audit/QBF/Prefix.lean#L63) | [P C Q](axiomas.txt#L614) |
| [`Audit.QBF.prefix_valid`](../Audit/QBF/Prefix.lean#L75) | [P C](axiomas.txt#L615) |
| [`Audit.QBF.prefix_recover`](../Audit/QBF/Prefix.lean#L80) | [P C](axiomas.txt#L616) |

## [Audit/QBF/Reader.lean](../Audit/QBF/Reader.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.Reader.initial`](../Audit/QBF/Reader.lean#L66) | [P C](axiomas.txt#L617) |
| [`Audit.QBF.Reader.terminal`](../Audit/QBF/Reader.lean#L74) | [P C](axiomas.txt#L618) |
| [`Audit.QBF.Reader.need_var`](../Audit/QBF/Reader.lean#L80) | [P C](axiomas.txt#L619) |
| [`Audit.QBF.Reader.need_neg`](../Audit/QBF/Reader.lean#L90) | [P C](axiomas.txt#L620) |
| [`Audit.QBF.Reader.need_binary`](../Audit/QBF/Reader.lean#L99) | [P C](axiomas.txt#L621) |
| [`Audit.QBF.Reader.index_more`](../Audit/QBF/Reader.lean#L111) | [P C Q](axiomas.txt#L622) |
| [`Audit.QBF.Reader.index_end`](../Audit/QBF/Reader.lean#L122) | [P C](axiomas.txt#L623) |
| [`Audit.QBF.Reader.invariant`](../Audit/QBF/Reader.lean#L137) | [P C Q](axiomas.txt#L624) |

## [Audit/QBF/ReaderCode.lean](../Audit/QBF/ReaderCode.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.Reader.stack_width`](../Audit/QBF/ReaderCode.lean#L15) | [P C Q](axiomas.txt#L625) |
| [`Audit.QBF.Reader.can_parts`](../Audit/QBF/ReaderCode.lean#L36) | [P C](axiomas.txt#L626) |
| [`Audit.QBF.Reader.can_cursor`](../Audit/QBF/ReaderCode.lean#L40) | [P C](axiomas.txt#L627) |
| [`Audit.QBF.Reader.can_need`](../Audit/QBF/ReaderCode.lean#L43) | [P C Q](axiomas.txt#L628) |
| [`Audit.QBF.Reader.can_index`](../Audit/QBF/ReaderCode.lean#L47) | [P C Q](axiomas.txt#L629) |
| [`Audit.QBF.Reader.can_give`](../Audit/QBF/ReaderCode.lean#L52) | [P C Q](axiomas.txt#L630) |
| [`Audit.QBF.Reader.can_stack_empty`](../Audit/QBF/ReaderCode.lean#L57) | [P C Q](axiomas.txt#L631) |
| [`Audit.QBF.Reader.can_stack_tail`](../Audit/QBF/ReaderCode.lean#L65) | [P C Q](axiomas.txt#L632) |
| [`Audit.QBF.Reader.can_neg`](../Audit/QBF/ReaderCode.lean#L73) | [P C Q](axiomas.txt#L633) |
| [`Audit.QBF.Reader.can_left`](../Audit/QBF/ReaderCode.lean#L78) | [P C Q](axiomas.txt#L634) |
| [`Audit.QBF.Reader.can_right`](../Audit/QBF/ReaderCode.lean#L83) | [P C Q](axiomas.txt#L635) |
| [`Audit.QBF.Reader.can_read_need`](../Audit/QBF/ReaderCode.lean#L88) | [P C Q](axiomas.txt#L636) |
| [`Audit.QBF.Reader.can_read_index`](../Audit/QBF/ReaderCode.lean#L98) | [P C Q](axiomas.txt#L637) |
| [`Audit.QBF.Reader.can_read_give`](../Audit/QBF/ReaderCode.lean#L108) | [P C Q](axiomas.txt#L638) |
| [`Audit.QBF.Reader.can_read`](../Audit/QBF/ReaderCode.lean#L123) | [P C Q](axiomas.txt#L639) |
| [`Audit.QBF.Reader.can_active`](../Audit/QBF/ReaderCode.lean#L137) | [P C Q](axiomas.txt#L640) |
| [`Audit.QBF.Reader.can_result`](../Audit/QBF/ReaderCode.lean#L144) | [P C Q](axiomas.txt#L641) |

## [Audit/QBF/Space.lean](../Audit/QBF/Space.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.truthTree_spec`](../Audit/QBF/Space.lean#L12) | [P C Q](axiomas.txt#L642) |
| [`Audit.QBF.treeCheck_spec`](../Audit/QBF/Space.lean#L45) | [P C Q](axiomas.txt#L643) |
| [`Audit.QBF.treeCheck_space`](../Audit/QBF/Space.lean#L61) | [P C Q](axiomas.txt#L644) |
| [`Audit.QBF.tqbf_in_PSPACE`](../Audit/QBF/Space.lean#L65) | [P C Q](axiomas.txt#L645) |
| [`Audit.QBF.space_oracle_closed`](../Audit/QBF/Space.lean#L67) | [P C Q](axiomas.txt#L646) |
| [`Audit.QBF.np_A_upper`](../Audit/QBF/Space.lean#L70) | [P C Q](axiomas.txt#L647) |

## [Audit/QBF.lean](../Audit/QBF.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.oracle_spec`](../Audit/QBF.lean#L76) | [P C Q](axiomas.txt#L648) |
| [`Audit.QBF.nil_not_tqbf`](../Audit/QBF.lean#L80) | [P C](axiomas.txt#L649) |
| [`Audit.QBF.oracle_language`](../Audit/QBF.lean#L85) | [P C Q](axiomas.txt#L650) |
| [`Audit.QBF.unary_unique`](../Audit/QBF.lean#L88) | [P](axiomas.txt#L651) |
| [`Audit.QBF.write_unique`](../Audit/QBF.lean#L99) | [P](axiomas.txt#L652) |
| [`Audit.QBF.put_unique`](../Audit/QBF.lean#L116) | [P](axiomas.txt#L653) |
| [`Audit.QBF.sat_spec`](../Audit/QBF.lean#L132) | [P C](axiomas.txt#L654) |
| [`Audit.QBF.tqbf_spec`](../Audit/QBF.lean#L141) | [P C](axiomas.txt#L655) |
| [`Audit.QBF.exists_prefix`](../Audit/QBF.lean#L150) | [P C Q](axiomas.txt#L656) |
| [`Audit.QBF.existential_closure`](../Audit/QBF.lean#L165) | [P C Q](axiomas.txt#L657) |
| [`Audit.QBF.expand_unary`](../Audit/QBF.lean#L176) | [P](axiomas.txt#L658) |
| [`Audit.QBF.expand_length`](../Audit/QBF.lean#L182) | [P C Q](axiomas.txt#L659) |
| [`Audit.QBF.expand_reflects`](../Audit/QBF.lean#L189) | [P](axiomas.txt#L660) |
| [`Audit.QBF.sat_iff_tqbf`](../Audit/QBF.lean#L207) | [P C Q](axiomas.txt#L661) |

## [Audit/Query.lean](../Audit/Query.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.query_code`](../Audit/Query.lean#L12) | [P C](axiomas.txt#L662) |
| [`Audit.QBF.fetched`](../Audit/Query.lean#L16) | [P C](axiomas.txt#L663) |
| [`Audit.QBF.instruction_cases`](../Audit/Query.lean#L23) | [P C](axiomas.txt#L664) |
| [`Audit.QBF.query_stops`](../Audit/Query.lean#L42) | [P C Q](axiomas.txt#L665) |
| [`Audit.QBF.query_before_halt`](../Audit/Query.lean#L58) | [P C Q](axiomas.txt#L666) |
| [`Audit.QBF.no_second_query`](../Audit/Query.lean#L78) | [P C Q](axiomas.txt#L667) |
| [`Audit.QBF.exactly_one_query`](../Audit/Query.lean#L87) | [P C Q](axiomas.txt#L668) |

## [Audit/Reception.lean](../Audit/Reception.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Reception.generated`](../Audit/Reception.lean#L14) | [P C Q](axiomas.txt#L669) |
| [`Audit.Reception.keeps_sources`](../Audit/Reception.lean#L17) | [P C Q](axiomas.txt#L670) |
| [`Audit.Reception.received_both`](../Audit/Reception.lean#L21) | [P C Q](axiomas.txt#L671) |
| [`Audit.Reception.sources`](../Audit/Reception.lean#L28) | [P C Q](axiomas.txt#L672) |
| [`Audit.Reception.premises_received`](../Audit/Reception.lean#L34) | [P C Q](axiomas.txt#L673) |
| [`Audit.Reception.article_received`](../Audit/Reception.lean#L38) | [P Q](axiomas.txt#L674) |
| [`Audit.Reception.objection_received`](../Audit/Reception.lean#L43) | [P Q](axiomas.txt#L675) |
| [`Audit.Reception.neither_source_replaced`](../Audit/Reception.lean#L47) | [P C Q](axiomas.txt#L676) |
| [`Audit.Reception.no_faithfulness`](../Audit/Reception.lean#L62) | [P C Q](axiomas.txt#L677) |
| [`Audit.Reception.positive_price`](../Audit/Reception.lean#L66) | [P C Q](axiomas.txt#L678) |
| [`Audit.Reception.directed_witness`](../Audit/Reception.lean#L81) | [P C Q](axiomas.txt#L679) |

## [Audit/Reduction.lean](../Audit/Reduction.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Machine.execute_endQuery`](../Audit/Reduction.lean#L31) | [P C](axiomas.txt#L680) |
| [`Audit.Machine.step_endQuery`](../Audit/Reduction.lean#L36) | [P C](axiomas.txt#L681) |
| [`Audit.Machine.run_endQuery`](../Audit/Reduction.lean#L45) | [P C Q](axiomas.txt#L682) |
| [`Audit.Machine.det_endQuery`](../Audit/Reduction.lean#L52) | [P C Q](axiomas.txt#L683) |
| [`Audit.Machine.transducer_query`](../Audit/Reduction.lean#L56) | [P C Q](axiomas.txt#L684) |
| [`Audit.Machine.reduction_in_P`](../Audit/Reduction.lean#L63) | [P C Q](axiomas.txt#L685) |
| [`Audit.Machine.hard_lower`](../Audit/Reduction.lean#L72) | [P C Q](axiomas.txt#L686) |
| [`Audit.Machine.complete_lower`](../Audit/Reduction.lean#L77) | [P C Q](axiomas.txt#L687) |

## [Audit/Results.lean](../Audit/Results.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Results.tqbf_hard`](../Audit/Results.lean#L13) | [P C Q](axiomas.txt#L688) |
| [`Audit.Results.tqbf_complete`](../Audit/Results.lean#L17) | [P C Q](axiomas.txt#L689) |
| [`Audit.Results.A_complete`](../Audit/Results.lean#L19) | [P C Q](axiomas.txt#L690) |
| [`Audit.Results.hardness_direction`](../Audit/Results.lean#L23) | [P C Q](axiomas.txt#L691) |
| [`Audit.Results.A_collapse`](../Audit/Results.lean#L26) | [P C Q](axiomas.txt#L692) |
| [`Audit.Results.A_chain`](../Audit/Results.lean#L29) | [P C Q](axiomas.txt#L693) |
| [`Audit.Results.relativized_barrier`](../Audit/Results.lean#L32) | [P C Q](axiomas.txt#L694) |
| [`Audit.Results.B_space_separates`](../Audit/Results.lean#L35) | [P C Q](axiomas.txt#L695) |
| [`Audit.Results.all_premises`](../Audit/Results.lean#L39) | [P C Q](axiomas.txt#L696) |
| [`Audit.Results.canonical_barrier`](../Audit/Results.lean#L41) | [P C Q](axiomas.txt#L697) |
| [`Audit.Results.positive_A`](../Audit/Results.lean#L43) | [P C Q](axiomas.txt#L698) |
| [`Audit.Results.negative_B`](../Audit/Results.lean#L48) | [P C Q](axiomas.txt#L699) |
| [`Audit.Results.no_uniform_transfer`](../Audit/Results.lean#L55) | [P C Q](axiomas.txt#L700) |
| [`Audit.Results.fixed_bridge_iff`](../Audit/Results.lean#L60) | [P C Q](axiomas.txt#L701) |
| [`Audit.Results.np_bridge_iff`](../Audit/Results.lean#L64) | [P C Q](axiomas.txt#L702) |
| [`Audit.Results.space_bridge_iff`](../Audit/Results.lean#L66) | [P C Q](axiomas.txt#L703) |
| [`Audit.Results.simulation_iff`](../Audit/Results.lean#L74) | [P C Q](axiomas.txt#L704) |
| [`Audit.Results.ordinary_iff_tqbf`](../Audit/Results.lean#L82) | [P C Q](axiomas.txt#L705) |
| [`Audit.Results.simulation_A_iff`](../Audit/Results.lean#L92) | [P C Q](axiomas.txt#L706) |
| [`Audit.Results.concrete_goals_iff`](../Audit/Results.lean#L95) | [P C Q](axiomas.txt#L707) |

## [Audit/SAT.lean](../Audit/SAT.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.QBF.drain`](../Audit/SAT.lean#L23) | [P C](axiomas.txt#L708) |
| [`Audit.QBF.scan`](../Audit/SAT.lean#L32) | [P C Q](axiomas.txt#L709) |
| [`Audit.QBF.transducer_run`](../Audit/SAT.lean#L48) | [P C Q](axiomas.txt#L710) |
| [`Audit.QBF.transducer_correct`](../Audit/SAT.lean#L58) | [P C Q](axiomas.txt#L711) |
| [`Audit.QBF.transducer_pure`](../Audit/SAT.lean#L63) | [P C](axiomas.txt#L712) |
| [`Audit.QBF.sat_reduces_tqbf`](../Audit/SAT.lean#L68) | [P C Q](axiomas.txt#L713) |
| [`Audit.QBF.program_output`](../Audit/SAT.lean#L73) | [P C Q](axiomas.txt#L714) |
| [`Audit.QBF.sat_with_tqbf`](../Audit/SAT.lean#L77) | [P C Q](axiomas.txt#L715) |
| [`Audit.QBF.sat_in_P_A`](../Audit/SAT.lean#L82) | [P C Q](axiomas.txt#L716) |
| [`Audit.QBF.tqbf_in_P_A`](../Audit/SAT.lean#L84) | [P C Q](axiomas.txt#L717) |
| [`Audit.QBF.exists_yes`](../Audit/SAT.lean#L89) | [P C](axiomas.txt#L718) |
| [`Audit.QBF.forall_no`](../Audit/SAT.lean#L92) | [P C](axiomas.txt#L719) |
| [`Audit.QBF.A_nonempty`](../Audit/SAT.lean#L97) | [P C Q](axiomas.txt#L720) |
| [`Audit.QBF.behavior_changes`](../Audit/SAT.lean#L103) | [P C Q](axiomas.txt#L721) |
| [`Audit.QBF.acceptance_changes`](../Audit/SAT.lean#L106) | [P C Q](axiomas.txt#L722) |
| [`Audit.QBF.yes_instance`](../Audit/SAT.lean#L109) | [P C](axiomas.txt#L723) |
| [`Audit.QBF.same_program_fails`](../Audit/SAT.lean#L114) | [P C Q](axiomas.txt#L724) |

## [Audit/Separation/Counting.lean](../Audit/Separation/Counting.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Separation.square_le_power`](../Audit/Separation/Counting.lean#L8) | [P C Q](axiomas.txt#L725) |
| [`Audit.Separation.fresh_length`](../Audit/Separation/Counting.lean#L21) | [P C Q](axiomas.txt#L726) |
| [`Audit.Separation.words_count`](../Audit/Separation/Counting.lean#L46) | [P](axiomas.txt#L727) |
| [`Audit.Separation.words_length`](../Audit/Separation/Counting.lean#L51) | [P Q](axiomas.txt#L728) |
| [`Audit.Separation.words_unique`](../Audit/Separation/Counting.lean#L58) | [P Q](axiomas.txt#L729) |
| [`Audit.Separation.missing_word`](../Audit/Separation/Counting.lean#L71) | [P C Q](axiomas.txt#L730) |

## [Audit/Separation/Diagonal.lean](../Audit/Separation/Diagonal.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Separation.step_agrees`](../Audit/Separation/Diagonal.lean#L18) | [P C Q](axiomas.txt#L731) |
| [`Audit.Separation.det_agrees`](../Audit/Separation/Diagonal.lean#L23) | [P C Q](axiomas.txt#L732) |
| [`Audit.Separation.seen_size`](../Audit/Separation/Diagonal.lean#L39) | [P C](axiomas.txt#L733) |
| [`Audit.Separation.seen_bound`](../Audit/Separation/Diagonal.lean#L42) | [P C Q](axiomas.txt#L734) |
| [`Audit.Separation.extend`](../Audit/Separation/Diagonal.lean#L63) | [P C Q](axiomas.txt#L735) |
| [`Audit.Separation.stage_step`](../Audit/Separation/Diagonal.lean#L113) | [P C Q](axiomas.txt#L736) |
| [`Audit.Separation.stage_bound`](../Audit/Separation/Diagonal.lean#L117) | [P C Q](axiomas.txt#L737) |
| [`Audit.Separation.stage_mono`](../Audit/Separation/Diagonal.lean#L122) | [P C Q](axiomas.txt#L738) |
| [`Audit.Separation.B_nil`](../Audit/Separation/Diagonal.lean#L134) | [P C Q](axiomas.txt#L739) |
| [`Audit.Separation.B_agrees`](../Audit/Separation/Diagonal.lean#L136) | [P C Q](axiomas.txt#L740) |
| [`Audit.Separation.witness_not_in_P`](../Audit/Separation/Diagonal.lean#L142) | [P C Q](axiomas.txt#L741) |
| [`Audit.Separation.B_separates`](../Audit/Separation/Diagonal.lean#L149) | [P C Q](axiomas.txt#L742) |
| [`Audit.Separation.separating_oracle`](../Audit/Separation/Diagonal.lean#L155) | [P C Q](axiomas.txt#L743) |

## [Audit/Separation/Enumeration.lean](../Audit/Separation/Enumeration.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Separation.pair_lt`](../Audit/Separation/Enumeration.lean#L14) | [P C Q](axiomas.txt#L744) |
| [`Audit.Separation.pair_eq`](../Audit/Separation/Enumeration.lean#L20) | [P C Q](axiomas.txt#L745) |
| [`Audit.Separation.bit_eq`](../Audit/Separation/Enumeration.lean#L44) | [∅](axiomas.txt#L746) |
| [`Audit.Separation.instr_eq`](../Audit/Separation/Enumeration.lean#L47) | [P C Q](axiomas.txt#L747) |
| [`Audit.Separation.program_eq`](../Audit/Separation/Enumeration.lean#L54) | [P C Q](axiomas.txt#L748) |
| [`Audit.Separation.index_injective`](../Audit/Separation/Enumeration.lean#L61) | [P C Q](axiomas.txt#L749) |
| [`Audit.Separation.enumerate_index`](../Audit/Separation/Enumeration.lean#L71) | [P C Q](axiomas.txt#L750) |
| [`Audit.Separation.all_plans`](../Audit/Separation/Enumeration.lean#L77) | [P C Q](axiomas.txt#L751) |

## [Audit/Separation/Guess.lean](../Audit/Separation/Guess.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Separation.guesses_length`](../Audit/Separation/Guess.lean#L28) | [P](axiomas.txt#L752) |
| [`Audit.Separation.guesses_surj`](../Audit/Separation/Guess.lean#L33) | [P Q](axiomas.txt#L753) |
| [`Audit.Separation.guess_one`](../Audit/Separation/Guess.lean#L50) | [P C](axiomas.txt#L754) |
| [`Audit.Separation.guess_phase`](../Audit/Separation/Guess.lean#L56) | [P C Q](axiomas.txt#L755) |
| [`Audit.Separation.restore_phase`](../Audit/Separation/Guess.lean#L66) | [P C](axiomas.txt#L756) |
| [`Audit.Separation.guesser_run`](../Audit/Separation/Guess.lean#L75) | [P C Q](axiomas.txt#L757) |
| [`Audit.Separation.guesser_clock`](../Audit/Separation/Guess.lean#L84) | [P C Q](axiomas.txt#L758) |
| [`Audit.Separation.witness_in_NP`](../Audit/Separation/Guess.lean#L91) | [P C Q](axiomas.txt#L759) |

## [Audit/Simulation.lean](../Audit/Simulation.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Machine.withoutQueries_pure`](../Audit/Simulation.lean#L22) | [P C Q](axiomas.txt#L760) |
| [`Audit.Machine.fetch_map`](../Audit/Simulation.lean#L27) | [P C](axiomas.txt#L761) |
| [`Audit.Machine.step_map`](../Audit/Simulation.lean#L34) | [P C](axiomas.txt#L762) |
| [`Audit.Machine.run_withoutQueries`](../Audit/Simulation.lean#L41) | [P C](axiomas.txt#L763) |
| [`Audit.Machine.run_withoutCoins`](../Audit/Simulation.lean#L49) | [P C](axiomas.txt#L764) |
| [`Audit.Machine.pure_fixed`](../Audit/Simulation.lean#L58) | [P C Q](axiomas.txt#L765) |
| [`Audit.Machine.pure_invariant`](../Audit/Simulation.lean#L64) | [P C Q](axiomas.txt#L766) |
| [`Audit.Machine.sameBehavior_iff`](../Audit/Simulation.lean#L74) | [P C Q](axiomas.txt#L767) |
| [`Audit.Machine.sameAcceptance_iff`](../Audit/Simulation.lean#L88) | [P C Q](axiomas.txt#L768) |

## [Audit/Verdict.lean](../Audit/Verdict.lean)

| Teorema | Axiomas |
| --- | --- |
| [`Audit.Verdict.modal_audit`](../Audit/Verdict.lean#L24) | [P C Q](axiomas.txt#L769) |
| [`Audit.Verdict.consistent_premises`](../Audit/Verdict.lean#L39) | [P C Q](axiomas.txt#L770) |
| [`Audit.Verdict.existential_audit`](../Audit/Verdict.lean#L48) | [P C Q](axiomas.txt#L771) |
| [`Audit.Verdict.designation_is_not_a_decider`](../Audit/Verdict.lean#L59) | [P C Q](axiomas.txt#L772) |
| [`Audit.Verdict.inference`](../Audit/Verdict.lean#L67) | [P C Q](axiomas.txt#L773) |
| [`Audit.Verdict.modal_respects_classical`](../Audit/Verdict.lean#L81) | [∅](axiomas.txt#L774) |
| [`Audit.Verdict.bivalent_obstruction`](../Audit/Verdict.lean#L84) | [P C Q](axiomas.txt#L775) |
| [`Audit.Verdict.implementation_iff_sat`](../Audit/Verdict.lean#L95) | [P C Q](axiomas.txt#L776) |
| [`Audit.Verdict.implementation_iff_np`](../Audit/Verdict.lean#L111) | [P C Q](axiomas.txt#L777) |
| [`Audit.Verdict.oracle_algorithm`](../Audit/Verdict.lean#L116) | [P C Q](axiomas.txt#L778) |
| [`Audit.Verdict.class_invariance_iff`](../Audit/Verdict.lean#L123) | [P C Q](axiomas.txt#L779) |
| [`Audit.Verdict.open_obligations`](../Audit/Verdict.lean#L134) | [P C Q](axiomas.txt#L780) |
| [`Audit.Verdict.relativized_results`](../Audit/Verdict.lean#L144) | [P C Q](axiomas.txt#L781) |
