import Audit

-- Generado por python3 scripts/axioms.py --write

-- Audit/Arbitrary.lean
#print axioms Audit.Arbitrary.designated_context
#print axioms Audit.Arbitrary.sound_result
#print axioms Audit.Arbitrary.instance_nonexplosive
#print axioms Audit.Arbitrary.unknown_exists
#print axioms Audit.Arbitrary.instance_reading
#print axioms Audit.Arbitrary.unknown_iff
#print axioms Audit.Arbitrary.unknown_iff_tqbf

-- Audit/Argument.lean
#print axioms Audit.Argument.triangle_universal
#print axioms Audit.Argument.three_distinct
#print axioms Audit.Argument.choose_A
#print axioms Audit.Argument.choose_B
#print axioms Audit.Argument.choose_equality
#print axioms Audit.Argument.free_ground
#print axioms Audit.Argument.counter_bivalent
#print axioms Audit.Argument.coexistence
#print axioms Audit.Argument.possibilities
#print axioms Audit.Argument.first_step_fails
#print axioms Audit.Argument.conclusion_fails
#print axioms Audit.Argument.joint_conclusion_fails
#print axioms Audit.Argument.equivalence_fails
#print axioms Audit.Argument.material_equivalence_fails
#print axioms Audit.Argument.even_with_contradiction
#print axioms Audit.Argument.no_negative_transfer
#print axioms Audit.Argument.strong_counter
#print axioms Audit.Argument.strong_failure

-- Audit/Article.lean
#print axioms Audit.Article.concrete_bivalent
#print axioms Audit.Article.concrete_universal
#print axioms Audit.Article.equality_spec
#print axioms Audit.Article.separation_spec
#print axioms Audit.Article.possible_spec
#print axioms Audit.Article.possibleNeg_spec
#print axioms Audit.Article.necessary_spec
#print axioms Audit.Article.distinct_oracles
#print axioms Audit.Article.B_nonempty
#print axioms Audit.Article.named_distinct
#print axioms Audit.Article.concrete_B
#print axioms Audit.Article.no_B_equality
#print axioms Audit.Article.barrier_spec
#print axioms Audit.Article.premises_spec
#print axioms Audit.Article.conclusion_spec
#print axioms Audit.Article.conclusion_chain
#print axioms Audit.Article.independent_results
#print axioms Audit.Article.B_transfer_price
#print axioms Audit.Article.simulation_needs_decider
#print axioms Audit.Article.diagonal_not_decidable
#print axioms Audit.Article.no_uniform_removal

-- Audit/Classes.lean
#print axioms Audit.Machine.Poly.covers
#print axioms Audit.Machine.included_antisymm
#print axioms Audit.Machine.included_trans
#print axioms Audit.Machine.P_subset_NP
#print axioms Audit.Machine.accepts_at_halt
#print axioms Audit.Machine.time_to_space
#print axioms Audit.Machine.P_subset_PSPACE
#print axioms Audit.Machine.P_lift
#print axioms Audit.Machine.NP_lift
#print axioms Audit.Machine.PSPACE_lift
#print axioms Audit.Machine.ordinary_P
#print axioms Audit.Machine.ordinary_NP
#print axioms Audit.Machine.ordinary_PSPACE
#print axioms Audit.Machine.oracle_in_P

-- Audit/Compiler/Basic.lean
#print axioms Audit.Compiler.Can.recode
#print axioms Audit.Compiler.can_bits
#print axioms Audit.Compiler.Can.decode
#print axioms Audit.Compiler.popX_exec
#print axioms Audit.Compiler.popX_nil
#print axioms Audit.Compiler.select_exec
#print axioms Audit.Compiler.can_select
#print axioms Audit.Compiler.Can.cond
#print axioms Audit.Compiler.Can.not
#print axioms Audit.Compiler.Can.and
#print axioms Audit.Compiler.Can.or
#print axioms Audit.Compiler.can_cons
#print axioms Audit.Compiler.Can.cons
#print axioms Audit.Compiler.can_tail
#print axioms Audit.Compiler.can_head
#print axioms Audit.Compiler.Can.tail
#print axioms Audit.Compiler.Can.head
#print axioms Audit.Compiler.Can.isEmpty
#print axioms Audit.Compiler.can_query
#print axioms Audit.Compiler.Can.succ
#print axioms Audit.Compiler.Can.pred
#print axioms Audit.Compiler.Can.isZero

-- Audit/Compiler/Bounds.lean
#print axioms Audit.Machine.Poly.mono
#print axioms Audit.Machine.Poly.add_bound
#print axioms Audit.Machine.Poly.mul_eq
#print axioms Audit.Machine.Poly.comp_bound

-- Audit/Compiler/Code.lean
#print axioms Audit.Compiler.test_step
#print axioms Audit.Compiler.Cmd.emit_length
#print axioms Audit.Compiler.at_self
#print axioms Audit.Compiler.At.head
#print axioms Audit.Compiler.At.tail
#print axioms Audit.Compiler.At.left
#print axioms Audit.Compiler.At.right
#print axioms Audit.Compiler.At.right_emit
#print axioms Audit.Compiler.At.body

-- Audit/Compiler/Computable.lean
#print axioms Audit.Compiler.bits_word
#print axioms Audit.Compiler.width_word
#print axioms Audit.Compiler.width_bool
#print axioms Audit.Compiler.width_nat
#print axioms Audit.Compiler.width_pair
#print axioms Audit.Compiler.Works.weaken
#print axioms Audit.Compiler.Works.from_time
#print axioms Audit.Compiler.Works.output
#print axioms Audit.Compiler.Works.seq
#print axioms Audit.Compiler.Can.of_time
#print axioms Audit.Compiler.Can.output
#print axioms Audit.Compiler.Can.comp
#print axioms Audit.Compiler.Can.congr
#print axioms Audit.Compiler.can_id
#print axioms Audit.Compiler.writeWord_exec
#print axioms Audit.Compiler.can_const
#print axioms Audit.Compiler.can_fst
#print axioms Audit.Compiler.can_snd
#print axioms Audit.Compiler.Can.fst
#print axioms Audit.Compiler.Can.snd
#print axioms Audit.Compiler.Works.pair
#print axioms Audit.Compiler.Can.pair

-- Audit/Compiler/Copy.lean
#print axioms Audit.Compiler.clear_exec
#print axioms Audit.Compiler.discard_exec
#print axioms Audit.Compiler.insert_exec
#print axioms Audit.Compiler.insertAll_exec
#print axioms Audit.Compiler.save_exec
#print axioms Audit.Compiler.swap_exec
#print axioms Audit.Compiler.first_exec
#print axioms Audit.Compiler.finish_pair

-- Audit/Compiler/Execution.lean
#print axioms Audit.Compiler.Moves.weaken
#print axioms Audit.Compiler.Moves.thenDo
#print axioms Audit.Compiler.Moves.from_time
#print axioms Audit.Compiler.moves_step
#print axioms Audit.Compiler.Exec.weaken
#print axioms Audit.Compiler.Exec.from_time
#print axioms Audit.Compiler.Exec.seq
#print axioms Audit.Compiler.skip_exec
#print axioms Audit.Compiler.push_exec
#print axioms Audit.Compiler.move_branch
#print axioms Audit.Compiler.exit_exec
#print axioms Audit.Compiler.repeat_exec

-- Audit/Compiler/Loop.lean
#print axioms Audit.Compiler.Trace.initial
#print axioms Audit.Compiler.loop_exec
#print axioms Audit.Compiler.Can.loop
#print axioms Audit.Compiler.Can.spaceLoop

-- Audit/Compiler/Nondeterminism.lean
#print axioms Audit.Compiler.pathPrefix_length
#print axioms Audit.Compiler.prefix_agrees
#print axioms Audit.Compiler.run_paths
#print axioms Audit.Compiler.finite_paths
#print axioms Audit.Compiler.can_simulatePath
#print axioms Audit.Compiler.NP_subset_PSPACE
#print axioms Audit.Compiler.complete_collapse
#print axioms Audit.Compiler.ordinary_chain
#print axioms Audit.Compiler.ordinary_iff_space

-- Audit/Compiler/Realization.lean
#print axioms Audit.Compiler.return_moves
#print axioms Audit.Compiler.decision_moves
#print axioms Audit.Compiler.Can.time_decides
#print axioms Audit.Compiler.Can.space_decides
#print axioms Audit.Compiler.Can.reduces

-- Audit/Compiler/Recursion.lean
#print axioms Audit.Compiler.recursion_trace
#print axioms Audit.Compiler.can_recurse
#print axioms Audit.Compiler.Can.add
#print axioms Audit.Compiler.Can.sub
#print axioms Audit.Compiler.Can.mul
#print axioms Audit.Compiler.Can.pow
#print axioms Audit.Compiler.Can.evalPoly
#print axioms Audit.Compiler.Can.eqNat
#print axioms Audit.Compiler.Can.lt
#print axioms Audit.Compiler.can_length

-- Audit/Compiler/Simulation.lean
#print axioms Audit.Compiler.bool_out
#print axioms Audit.Compiler.det_size
#print axioms Audit.Compiler.can_det
#print axioms Audit.Compiler.time_simulation
#print axioms Audit.Compiler.halting_trace
#print axioms Audit.Compiler.space_simulation
#print axioms Audit.Compiler.can_oracle_of_space
#print axioms Audit.Compiler.can_oracle_of_time
#print axioms Audit.Compiler.substitute_space
#print axioms Audit.Compiler.substitute_time
#print axioms Audit.Compiler.oracle_space_eq
#print axioms Audit.Compiler.oracle_time_eq
#print axioms Audit.Compiler.complete_space_collapse

-- Audit/Compiler/Step.lean
#print axioms Audit.Compiler.width_config
#print axioms Audit.Compiler.Can.fieldsOf
#print axioms Audit.Compiler.Can.config
#print axioms Audit.Compiler.Can.pc
#print axioms Audit.Compiler.Can.x
#print axioms Audit.Compiler.Can.y
#print axioms Audit.Compiler.Can.stopped
#print axioms Audit.Compiler.Can.result
#print axioms Audit.Compiler.can_running
#print axioms Audit.Compiler.can_stopped
#print axioms Audit.Compiler.can_start
#print axioms Audit.Compiler.can_execute
#print axioms Audit.Compiler.can_dispatch
#print axioms Audit.Compiler.can_step
#print axioms Audit.Compiler.dest_le_cap
#print axioms Audit.Compiler.execute_pc
#print axioms Audit.Compiler.step_pc
#print axioms Audit.Compiler.run_pc

-- Audit/Compiler/Transfer.lean
#print axioms Audit.Compiler.pack_length
#print axioms Audit.Compiler.read_cons
#print axioms Audit.Compiler.read_nil
#print axioms Audit.Compiler.pop_exec
#print axioms Audit.Compiler.raw_nil
#print axioms Audit.Compiler.raw_cons
#print axioms Audit.Compiler.pack_nil
#print axioms Audit.Compiler.pack_cons
#print axioms Audit.Compiler.addBit_exec
#print axioms Audit.Compiler.moveLoop_exec
#print axioms Audit.Compiler.move_exec
#print axioms Audit.Compiler.move_packed
#print axioms Audit.Compiler.move_raw
#print axioms Audit.Compiler.move_restore

-- Audit/Compiler/Tree.lean
#print axioms Audit.Compiler.Tree.combine_ex
#print axioms Audit.Compiler.Tree.combine_all
#print axioms Audit.Compiler.Tree.exists_value
#print axioms Audit.Compiler.Tree.can_active
#print axioms Audit.Compiler.Tree.can_next
#print axioms Audit.Compiler.Tree.state_size
#print axioms Audit.Compiler.Tree.traverse
#print axioms Audit.Compiler.Tree.can_value

-- Audit/Compiler/Words.lean
#print axioms Audit.Compiler.Can.length
#print axioms Audit.Compiler.Can.replicate
#print axioms Audit.Compiler.Can.drop
#print axioms Audit.Compiler.Can.atD
#print axioms Audit.Compiler.reverse_trace
#print axioms Audit.Compiler.can_reverse_append
#print axioms Audit.Compiler.Can.reverse
#print axioms Audit.Compiler.Can.append
#print axioms Audit.Compiler.Can.eqBool
#print axioms Audit.Compiler.Can.take

-- Audit/Cook/Complete.lean
#print axioms Audit.Cook.parse_unary
#print axioms Audit.Cook.parse_inv
#print axioms Audit.Cook.unary_length
#print axioms Audit.Cook.parse_trace
#print axioms Audit.Cook.can_parse
#print axioms Audit.Cook.can_verify
#print axioms Audit.Cook.verify_spec
#print axioms Audit.Cook.sat_in_NP
#print axioms Audit.Cook.sat_complete
#print axioms Audit.Cook.hard_to_P
#print axioms Audit.Cook.ordinary_iff_sat

-- Audit/Cook/Guess.lean
#print axioms Audit.Cook.weave_length
#print axioms Audit.Cook.gather_weave
#print axioms Audit.Cook.split_weave
#print axioms Audit.Cook.gather_trace
#print axioms Audit.Cook.can_splitWord
#print axioms Audit.Cook.choices_length
#print axioms Audit.Cook.choices_cover
#print axioms Audit.Cook.guess_one
#print axioms Audit.Cook.collect_bits
#print axioms Audit.Cook.restore_bits
#print axioms Audit.Cook.after_guess

-- Audit/Cook/Hard.lean
#print axioms Audit.Cook.build_row
#print axioms Audit.Cook.build_eitherStep
#print axioms Audit.Cook.build_tableau
#print axioms Audit.Cook.build_formula
#print axioms Audit.Cook.build_sat
#print axioms Audit.Cook.build_reduction
#print axioms Audit.Cook.sat_hard

-- Audit/Cook/Tableau.lean
#print axioms Audit.Cook.alternate_step
#print axioms Audit.Cook.header_alt
#print axioms Audit.Cook.rep_alt
#print axioms Audit.Cook.eval_either
#print axioms Audit.Cook.scope_either
#print axioms Audit.Cook.row_succ
#print axioms Audit.Cook.row_zero
#print axioms Audit.Cook.initial_row
#print axioms Audit.Cook.scope_tableau
#print axioms Audit.Cook.extend_path
#print axioms Audit.Cook.tableau_sound
#print axioms Audit.Cook.tableau_complete
#print axioms Audit.Cook.sat_tableau
#print axioms Audit.Cook.reduce_correct

-- Audit/Cook/Verifier.lean
#print axioms Audit.Cook.safe_test
#print axioms Audit.Cook.Clean.append
#print axioms Audit.Cook.clean_emit
#print axioms Audit.Cook.safe_execute
#print axioms Audit.Cook.safe_step
#print axioms Audit.Cook.safe_run
#print axioms Audit.Cook.clean_verifier
#print axioms Audit.Cook.verify_moves
#print axioms Audit.Cook.guess_verify
#print axioms Audit.Cook.certificate_NP

-- Audit/Examples.lean
#print axioms Audit.Examples.designated_contradiction
#print axioms Audit.Examples.absent_supports
#print axioms Audit.Examples.possibilities_without_actuality
#print axioms Audit.Examples.sample_bits
#print axioms Audit.Examples.concrete_difference
#print axioms Audit.Examples.negative_sat
#print axioms Audit.Examples.empty_word_rejected
#print axioms Audit.Examples.free_variable_rejected
#print axioms Audit.Examples.quantifier_order

-- Audit/Executable.lean
#print axioms Audit.Executable.treeCheck_eq_A
#print axioms Audit.Executable.runSAT_eq
#print axioms Audit.Executable.runSAT_spec
#print axioms Audit.Executable.visit_spec
#print axioms Audit.Executable.measured_spec
#print axioms Audit.Executable.measured_correct
#print axioms Audit.Executable.exact_leaves
#print axioms Audit.Executable.family_size
#print axioms Audit.Executable.family_yes
#print axioms Audit.Executable.shift_clock
#print axioms Audit.Executable.exhaustive_cost
#print axioms Audit.Executable.no_leaf_clock

-- Audit/Existence.lean
#print axioms Audit.Existence.steps_iff
#print axioms Audit.Existence.combined_derivation
#print axioms Audit.Existence.positive_witness
#print axioms Audit.Existence.some_system
#print axioms Audit.Existence.negative_witness
#print axioms Audit.Existence.all_sources_unsound
#print axioms Audit.Existence.no_faithful_all_names
#print axioms Audit.Existence.sound_derivation
#print axioms Audit.Existence.faithful_pool_iff
#print axioms Audit.Existence.left_iff
#print axioms Audit.Existence.faithful_existence_iff
#print axioms Audit.Existence.minimal_faithful_iff
#print axioms Audit.Existence.faithful_iff_tqbf

-- Audit/Hardness/Actions.lean
#print axioms Audit.Hardness.eval_assign
#print axioms Audit.Hardness.eval_copy
#print axioms Audit.Hardness.eval_setBits
#print axioms Audit.Hardness.scope_assign
#print axioms Audit.Hardness.scope_copy
#print axioms Audit.Hardness.scope_setBits
#print axioms Audit.Hardness.field_end
#print axioms Audit.Hardness.field_pop
#print axioms Audit.Hardness.field_push
#print axioms Audit.Hardness.eval_shifted
#print axioms Audit.Hardness.scope_shifted
#print axioms Audit.Hardness.eval_action
#print axioms Audit.Hardness.scope_action
#print axioms Audit.Hardness.eval_update
#print axioms Audit.Hardness.scope_update

-- Audit/Hardness/Blocks.lean
#print axioms Audit.Hardness.tab_length
#print axioms Audit.Hardness.tab_bit
#print axioms Audit.Hardness.bit_append_left
#print axioms Audit.Hardness.bit_append_right
#print axioms Audit.Hardness.contains_tab
#print axioms Audit.Hardness.contains_append
#print axioms Audit.Hardness.Contains.extend
#print axioms Audit.Hardness.contains_new
#print axioms Audit.Hardness.contains_extension
#print axioms Audit.Hardness.same_of_contains
#print axioms Audit.Hardness.Same.transfer
#print axioms Audit.Hardness.block_pos
#print axioms Audit.Hardness.stack_length
#print axioms Audit.Hardness.serial_length
#print axioms Audit.Hardness.rep_iff
#print axioms Audit.Hardness.stack_iff
#print axioms Audit.Hardness.out_bit

-- Audit/Hardness/Build.lean
#print axioms Audit.Hardness.write_append
#print axioms Audit.Hardness.write_front
#print axioms Audit.Hardness.write_var
#print axioms Audit.Hardness.conj_width
#print axioms Audit.Hardness.build_var
#print axioms Audit.Hardness.build_literal
#print axioms Audit.Hardness.build_neg
#print axioms Audit.Hardness.build_conj
#print axioms Audit.Hardness.build_disj
#print axioms Audit.Hardness.build_equalBit
#print axioms Audit.Hardness.build_mux
#print axioms Audit.Hardness.chain_width
#print axioms Audit.Hardness.build_chain
#print axioms Audit.Hardness.build_every

-- Audit/Hardness/BuildReach.lean
#print axioms Audit.Hardness.build_link
#print axioms Audit.Hardness.next_eq
#print axioms Audit.Hardness.bottomUp_eq
#print axioms Audit.Hardness.build_reach
#print axioms Audit.Hardness.build_tab
#print axioms Audit.Hardness.build_stack
#print axioms Audit.Hardness.build_start
#print axioms Audit.Hardness.build_matrix
#print axioms Audit.Hardness.build_rounds
#print axioms Audit.Hardness.build_quantifiers
#print axioms Audit.Hardness.build_instance
#print axioms Audit.Hardness.build_reduce

-- Audit/Hardness/BuildStep.lean
#print axioms Audit.Hardness.build_assign
#print axioms Audit.Hardness.build_copy
#print axioms Audit.Hardness.build_setBits
#print axioms Audit.Hardness.build_shift
#print axioms Audit.Hardness.build_action
#print axioms Audit.Hardness.build_control
#print axioms Audit.Hardness.build_update
#print axioms Audit.Hardness.build_pop
#print axioms Audit.Hardness.build_instruction
#print axioms Audit.Hardness.build_blockSize
#print axioms Audit.Hardness.build_dispatch
#print axioms Audit.Hardness.build_transition

-- Audit/Hardness/Clock.lean
#print axioms Audit.Hardness.mem_words
#print axioms Audit.Hardness.mem_shortWords
#print axioms Audit.Hardness.short_count
#print axioms Audit.Hardness.flat_count
#print axioms Audit.Hardness.live_bound
#print axioms Audit.Hardness.mem_live
#print axioms Audit.Hardness.later_halts
#print axioms Audit.Hardness.cycle_halts
#print axioms Audit.Hardness.space_clock

-- Audit/Hardness/Link.lean
#print axioms Audit.Hardness.Contains.unique
#print axioms Audit.Hardness.scope_link
#print axioms Audit.Hardness.extended_size
#print axioms Audit.Hardness.flag_value
#print axioms Audit.Hardness.copy_from
#print axioms Audit.Hardness.link_spec
#print axioms Audit.Hardness.fill_pair
#print axioms Audit.Hardness.link_realizable

-- Audit/Hardness/Logic.lean
#print axioms Audit.Hardness.eval_lit
#print axioms Audit.Hardness.eval_conj
#print axioms Audit.Hardness.eval_equal
#print axioms Audit.Hardness.eval_mux
#print axioms Audit.Hardness.eval_every
#print axioms Audit.Hardness.scope_lit
#print axioms Audit.Hardness.scope_equal
#print axioms Audit.Hardness.scope_mux
#print axioms Audit.Hardness.scope_every
#print axioms Audit.Hardness.scope_mono
#print axioms Audit.Hardness.eval_append
#print axioms Audit.Hardness.pull_conj
#print axioms Audit.Hardness.exBlock_spec

-- Audit/Hardness/Reach.lean
#print axioms Audit.Hardness.round_length
#print axioms Audit.Hardness.scope_reach
#print axioms Audit.Hardness.checks_more
#print axioms Audit.Hardness.checks_iff

-- Audit/Hardness/Reduction.lean
#print axioms Audit.Hardness.scope_conditions
#print axioms Audit.Hardness.scope_matrix
#print axioms Audit.Hardness.eval_conditions
#print axioms Audit.Hardness.instance_iff
#print axioms Audit.Hardness.instance_correct
#print axioms Audit.Hardness.reduce_correct

-- Audit/Hardness/Transition.lean
#print axioms Audit.Hardness.eval_pop
#print axioms Audit.Hardness.eval_instruction
#print axioms Audit.Hardness.eval_stay
#print axioms Audit.Hardness.eval_dispatch
#print axioms Audit.Hardness.eval_transition
#print axioms Audit.Hardness.scope_pop
#print axioms Audit.Hardness.scope_instruction
#print axioms Audit.Hardness.scope_dispatch
#print axioms Audit.Hardness.scope_transition

-- Audit/Logic/Adequacy.lean
#print axioms Audit.Modal.adequacy
#print axioms Audit.Modal.finite_countermodel
#print axioms Audit.Modal.no_derivation_of_explosion
#print axioms Audit.Modal.no_derivation_modal_explosion
#print axioms Audit.Modal.selection_derivable
#print axioms Audit.Modal.transfer_underivable
#print axioms Audit.Modal.contradiction_insufficient
#print axioms Audit.Modal.strengthened_underivable

-- Audit/Logic/Completeness.lean
#print axioms Audit.Modal.Complete.left
#print axioms Audit.Modal.Complete.right
#print axioms Audit.Modal.tableaux_complete
#print axioms Audit.Modal.designated_norms
#print axioms Audit.Modal.local_adequacy

-- Audit/Logic/Evaluate.lean
#print axioms Audit.Modal.Finite.compute_spec
#print axioms Audit.Modal.Finite.evaluate_spec
#print axioms Audit.Modal.Finite.raw_spec
#print axioms Audit.Modal.Finite.direct
#print axioms Audit.Modal.Finite.reports_spec
#print axioms Audit.Modal.Finite.three_universal
#print axioms Audit.Modal.Finite.sample_values

-- Audit/Logic/Filtration.lean
#print axioms Audit.Modal.Filtration.edge
#print axioms Audit.Modal.Filtration.all_edges
#print axioms Audit.Modal.Filtration.some_edge
#print axioms Audit.Modal.Filtration.truth
#print axioms Audit.Modal.Filtration.premises_preserved
#print axioms Audit.Modal.Filtration.goal_preserved

-- Audit/Logic/Normal.lean
#print axioms Audit.Modal.Normal.every_spec
#print axioms Audit.Modal.Normal.any_spec
#print axioms Audit.Modal.normalize_correct
#print axioms Audit.Modal.normalize_positive
#print axioms Audit.Modal.read_surjective

-- Audit/Logic/Profiles.lean
#print axioms Audit.Modal.Filtration.mem_parts
#print axioms Audit.Modal.Filtration.basis_contains
#print axioms Audit.Modal.Filtration.profiles_length
#print axioms Audit.Modal.Filtration.mem_profiles
#print axioms Audit.Modal.Filtration.states_length
#print axioms Audit.Modal.Filtration.states_all
#print axioms Audit.Modal.Filtration.Table.adjacent
#print axioms Audit.Modal.Filtration.mark_injective
#print axioms Audit.Modal.Filtration.agrees
#print axioms Audit.Modal.Filtration.pick_project
#print axioms Audit.Modal.Filtration.selected

-- Audit/Logic/ReportAdequacy.lean
#print axioms Audit.Modal.Reports.adequacy
#print axioms Audit.Modal.Reports.calculus_eq
#print axioms Audit.Modal.Reports.syntactic_witness

-- Audit/Logic/ReportFrames.lean
#print axioms Audit.Modal.Reports.points_length
#print axioms Audit.Modal.Reports.universal
#print axioms Audit.Modal.Reports.distinct
#print axioms Audit.Modal.Reports.small_generated
#print axioms Audit.Modal.Reports.all_points
#print axioms Audit.Modal.Reports.some_point
#print axioms Audit.Modal.Reports.truth
#print axioms Audit.Modal.Reports.holds_small

-- Audit/Logic/ReportNormal.lean
#print axioms Audit.Modal.Normal.replace_spec
#print axioms Audit.Modal.Reports.expand_spec
#print axioms Audit.Modal.Reports.unroll_spec
#print axioms Audit.Modal.Reports.local_adequacy

-- Audit/Logic/Tableau.lean
#print axioms Audit.Modal.all_cons
#print axioms Audit.Modal.all_nil
#print axioms Audit.Modal.Closed.sound
#print axioms Audit.Modal.saturated

-- Audit/Machine.lean
#print axioms Audit.Machine.run_add
#print axioms Audit.Machine.run_succ
#print axioms Audit.Machine.run_stopped
#print axioms Audit.Machine.run_stable
#print axioms Audit.Machine.out_unique
#print axioms Audit.Machine.space_execute
#print axioms Audit.Machine.space_step
#print axioms Audit.Machine.space_run
#print axioms Audit.Machine.query_length
#print axioms Audit.Machine.reply_spec
#print axioms Audit.Machine.different_runs

-- Audit/Modal/Frames.lean
#print axioms Audit.Argument.frame_iff
#print axioms Audit.Argument.bivalent_on_distinct
#print axioms Audit.Argument.any_accessibility

-- Audit/Modal/Laws.lean
#print axioms Audit.Modal.universal_equivalence
#print axioms Audit.Modal.box_T
#print axioms Audit.Modal.box_four
#print axioms Audit.Modal.dia_five
#print axioms Audit.Modal.name_to_dia
#print axioms Audit.Modal.box_to_actual_iff
#print axioms Audit.Modal.possible_to_actual_iff
#print axioms Audit.Modal.name_to_actual_iff
#print axioms Audit.Modal.classical_fragment
#print axioms Audit.Modal.no_glut
#print axioms Audit.Modal.inconsistency_possible
#print axioms Audit.Modal.non_explosion
#print axioms Audit.Modal.modal_non_explosion
#print axioms Audit.Modal.material_detachment_fails

-- Audit/Modal/Pooling.lean
#print axioms Audit.Modal.Pool.source_at
#print axioms Audit.Modal.Pool.same_sources
#print axioms Audit.Modal.Pool.collect_eq
#print axioms Audit.Modal.Pool.collect_fixed
#print axioms Audit.Modal.Pool.generated_iff
#print axioms Audit.Modal.Pool.same_eval
#print axioms Audit.Modal.Pool.stable
#print axioms Audit.Modal.Pool.transfer
#print axioms Audit.Modal.Pool.transfer_in

-- Audit/Modal/Reports.lean
#print axioms Audit.Modal.Reports.below_refl
#print axioms Audit.Modal.Reports.other
#print axioms Audit.Modal.Reports.at_summary
#print axioms Audit.Modal.Reports.generated_iff
#print axioms Audit.Modal.Reports.upwards
#print axioms Audit.Modal.Reports.stable
#print axioms Audit.Modal.Reports.transfer
#print axioms Audit.Modal.Reports.possible_to_report
#print axioms Audit.Modal.Reports.test_generated
#print axioms Audit.Modal.Reports.is_system
#print axioms Audit.Modal.Reports.genuinely_modal

-- Audit/Modal/Systems.lean
#print axioms Audit.Modal.semantic_tarski
#print axioms Audit.Modal.semantic_subst
#print axioms Audit.Modal.semantic_system
#print axioms Audit.Modal.system_paraconsistent
#print axioms Audit.Modal.entailment_system

-- Audit/Modal/Witness.lean
#print axioms Audit.Modal.Pool.four_universal
#print axioms Audit.Modal.Pool.four_distinct
#print axioms Audit.Modal.Pool.test_generated
#print axioms Audit.Modal.Pool.non_explosive
#print axioms Audit.Modal.Pool.genuinely_modal
#print axioms Audit.Modal.Pool.is_system
#print axioms Audit.Modal.Pool.transfer_iff

-- Audit/Modal.lean
#print axioms Audit.Modal.Value.ext
#print axioms Audit.Modal.Value.double_flip
#print axioms Audit.Modal.Value.both_iff
#print axioms Audit.Modal.Value.neither_iff
#print axioms Audit.Modal.models_nil
#print axioms Audit.Modal.models_cons
#print axioms Audit.Modal.holds_neg
#print axioms Audit.Modal.holds_conj
#print axioms Audit.Modal.holds_disj
#print axioms Audit.Modal.holds_at
#print axioms Audit.Modal.holds_box
#print axioms Audit.Modal.holds_dia
#print axioms Audit.Modal.holds_both
#print axioms Audit.Modal.box_duality
#print axioms Audit.Modal.dia_duality
#print axioms Audit.Modal.eval_subst
#print axioms Audit.Modal.models_subst

-- Audit/Operational.lean
#print axioms Audit.Operational.embedding
#print axioms Audit.Operational.diagnostic_spec
#print axioms Audit.Operational.diagnostic_yes
#print axioms Audit.Operational.diagnostic_empty
#print axioms Audit.Operational.diagnostic_B
#print axioms Audit.Operational.reported_answer
#print axioms Audit.Operational.diagnostic_premises
#print axioms Audit.Operational.substitution_obstruction
#print axioms Audit.Operational.no_structural_extension
#print axioms Audit.Operational.single_step_price

-- Audit/OracleWorlds.lean
#print axioms Audit.OracleWorlds.distinct
#print axioms Audit.OracleWorlds.consistent_premises
#print axioms Audit.OracleWorlds.two_possibilities
#print axioms Audit.OracleWorlds.neither_necessary
#print axioms Audit.OracleWorlds.not_a_possible_contradiction
#print axioms Audit.OracleWorlds.modal_profile
#print axioms Audit.OracleWorlds.no_oracle_invariance
#print axioms Audit.OracleWorlds.modal_step_iff
#print axioms Audit.OracleWorlds.combined_generated
#print axioms Audit.OracleWorlds.combined_both
#print axioms Audit.OracleWorlds.designation_is_not_a_decider

-- Audit/Positive.lean
#print axioms Audit.Positive.positive_necessity
#print axioms Audit.Positive.contested_premises
#print axioms Audit.Positive.contested_both
#print axioms Audit.Positive.contested_reflects
#print axioms Audit.Positive.glut_to_positive
#print axioms Audit.Positive.glut_iff
#print axioms Audit.Positive.positive_iff
#print axioms Audit.Positive.combined_fails_positive

-- Audit/QBF/MatrixSpace.lean
#print axioms Audit.QBF.Reader.stack_bound
#print axioms Audit.QBF.Reader.rank_decreases
#print axioms Audit.QBF.Reader.width_bound
#print axioms Audit.QBF.Reader.terminates
#print axioms Audit.QBF.Reader.drive_spec
#print axioms Audit.QBF.Reader.check_spec
#print axioms Audit.QBF.Reader.can_check

-- Audit/QBF/Prefix.lean
#print axioms Audit.QBF.bits_roundtrip
#print axioms Audit.QBF.put_eq_pack
#print axioms Audit.QBF.strip_pack
#print axioms Audit.QBF.strip_inv
#print axioms Audit.QBF.strip_trace
#print axioms Audit.QBF.can_strip
#print axioms Audit.QBF.prefix_valid
#print axioms Audit.QBF.prefix_recover

-- Audit/QBF/Reader.lean
#print axioms Audit.QBF.Reader.initial
#print axioms Audit.QBF.Reader.terminal
#print axioms Audit.QBF.Reader.need_var
#print axioms Audit.QBF.Reader.need_neg
#print axioms Audit.QBF.Reader.need_binary
#print axioms Audit.QBF.Reader.index_more
#print axioms Audit.QBF.Reader.index_end
#print axioms Audit.QBF.Reader.invariant

-- Audit/QBF/ReaderCode.lean
#print axioms Audit.QBF.Reader.stack_width
#print axioms Audit.QBF.Reader.can_parts
#print axioms Audit.QBF.Reader.can_cursor
#print axioms Audit.QBF.Reader.can_need
#print axioms Audit.QBF.Reader.can_index
#print axioms Audit.QBF.Reader.can_give
#print axioms Audit.QBF.Reader.can_stack_empty
#print axioms Audit.QBF.Reader.can_stack_tail
#print axioms Audit.QBF.Reader.can_neg
#print axioms Audit.QBF.Reader.can_left
#print axioms Audit.QBF.Reader.can_right
#print axioms Audit.QBF.Reader.can_read_need
#print axioms Audit.QBF.Reader.can_read_index
#print axioms Audit.QBF.Reader.can_read_give
#print axioms Audit.QBF.Reader.can_read
#print axioms Audit.QBF.Reader.can_active
#print axioms Audit.QBF.Reader.can_result

-- Audit/QBF/Space.lean
#print axioms Audit.QBF.truthTree_spec
#print axioms Audit.QBF.treeCheck_spec
#print axioms Audit.QBF.treeCheck_space
#print axioms Audit.QBF.tqbf_in_PSPACE
#print axioms Audit.QBF.space_oracle_closed
#print axioms Audit.QBF.np_A_upper

-- Audit/QBF.lean
#print axioms Audit.QBF.oracle_spec
#print axioms Audit.QBF.nil_not_tqbf
#print axioms Audit.QBF.oracle_language
#print axioms Audit.QBF.unary_unique
#print axioms Audit.QBF.write_unique
#print axioms Audit.QBF.put_unique
#print axioms Audit.QBF.sat_spec
#print axioms Audit.QBF.tqbf_spec
#print axioms Audit.QBF.exists_prefix
#print axioms Audit.QBF.existential_closure
#print axioms Audit.QBF.expand_unary
#print axioms Audit.QBF.expand_length
#print axioms Audit.QBF.expand_reflects
#print axioms Audit.QBF.sat_iff_tqbf

-- Audit/Query.lean
#print axioms Audit.QBF.query_code
#print axioms Audit.QBF.fetched
#print axioms Audit.QBF.instruction_cases
#print axioms Audit.QBF.query_stops
#print axioms Audit.QBF.query_before_halt
#print axioms Audit.QBF.no_second_query
#print axioms Audit.QBF.exactly_one_query

-- Audit/Reception.lean
#print axioms Audit.Reception.generated
#print axioms Audit.Reception.keeps_sources
#print axioms Audit.Reception.received_both
#print axioms Audit.Reception.sources
#print axioms Audit.Reception.premises_received
#print axioms Audit.Reception.article_received
#print axioms Audit.Reception.objection_received
#print axioms Audit.Reception.neither_source_replaced
#print axioms Audit.Reception.no_faithfulness
#print axioms Audit.Reception.positive_price
#print axioms Audit.Reception.directed_witness

-- Audit/Reduction.lean
#print axioms Audit.Machine.execute_endQuery
#print axioms Audit.Machine.step_endQuery
#print axioms Audit.Machine.run_endQuery
#print axioms Audit.Machine.det_endQuery
#print axioms Audit.Machine.transducer_query
#print axioms Audit.Machine.reduction_in_P
#print axioms Audit.Machine.hard_lower
#print axioms Audit.Machine.complete_lower

-- Audit/Results.lean
#print axioms Audit.Results.tqbf_hard
#print axioms Audit.Results.tqbf_complete
#print axioms Audit.Results.A_complete
#print axioms Audit.Results.hardness_direction
#print axioms Audit.Results.A_collapse
#print axioms Audit.Results.A_chain
#print axioms Audit.Results.relativized_barrier
#print axioms Audit.Results.B_space_separates
#print axioms Audit.Results.all_premises
#print axioms Audit.Results.canonical_barrier
#print axioms Audit.Results.positive_A
#print axioms Audit.Results.negative_B
#print axioms Audit.Results.no_uniform_transfer
#print axioms Audit.Results.fixed_bridge_iff
#print axioms Audit.Results.np_bridge_iff
#print axioms Audit.Results.space_bridge_iff
#print axioms Audit.Results.simulation_iff
#print axioms Audit.Results.ordinary_iff_tqbf
#print axioms Audit.Results.simulation_A_iff
#print axioms Audit.Results.concrete_goals_iff

-- Audit/SAT.lean
#print axioms Audit.QBF.drain
#print axioms Audit.QBF.scan
#print axioms Audit.QBF.transducer_run
#print axioms Audit.QBF.transducer_correct
#print axioms Audit.QBF.transducer_pure
#print axioms Audit.QBF.sat_reduces_tqbf
#print axioms Audit.QBF.program_output
#print axioms Audit.QBF.sat_with_tqbf
#print axioms Audit.QBF.sat_in_P_A
#print axioms Audit.QBF.tqbf_in_P_A
#print axioms Audit.QBF.exists_yes
#print axioms Audit.QBF.forall_no
#print axioms Audit.QBF.A_nonempty
#print axioms Audit.QBF.behavior_changes
#print axioms Audit.QBF.acceptance_changes
#print axioms Audit.QBF.yes_instance
#print axioms Audit.QBF.same_program_fails

-- Audit/Separation/Counting.lean
#print axioms Audit.Separation.square_le_power
#print axioms Audit.Separation.fresh_length
#print axioms Audit.Separation.words_count
#print axioms Audit.Separation.words_length
#print axioms Audit.Separation.words_unique
#print axioms Audit.Separation.missing_word

-- Audit/Separation/Diagonal.lean
#print axioms Audit.Separation.step_agrees
#print axioms Audit.Separation.det_agrees
#print axioms Audit.Separation.seen_size
#print axioms Audit.Separation.seen_bound
#print axioms Audit.Separation.extend
#print axioms Audit.Separation.stage_step
#print axioms Audit.Separation.stage_bound
#print axioms Audit.Separation.stage_mono
#print axioms Audit.Separation.B_nil
#print axioms Audit.Separation.B_agrees
#print axioms Audit.Separation.witness_not_in_P
#print axioms Audit.Separation.B_separates
#print axioms Audit.Separation.separating_oracle

-- Audit/Separation/Enumeration.lean
#print axioms Audit.Separation.pair_lt
#print axioms Audit.Separation.pair_eq
#print axioms Audit.Separation.bit_eq
#print axioms Audit.Separation.instr_eq
#print axioms Audit.Separation.program_eq
#print axioms Audit.Separation.index_injective
#print axioms Audit.Separation.enumerate_index
#print axioms Audit.Separation.all_plans

-- Audit/Separation/Guess.lean
#print axioms Audit.Separation.guesses_length
#print axioms Audit.Separation.guesses_surj
#print axioms Audit.Separation.guess_one
#print axioms Audit.Separation.guess_phase
#print axioms Audit.Separation.restore_phase
#print axioms Audit.Separation.guesser_run
#print axioms Audit.Separation.guesser_clock
#print axioms Audit.Separation.witness_in_NP

-- Audit/Simulation.lean
#print axioms Audit.Machine.withoutQueries_pure
#print axioms Audit.Machine.fetch_map
#print axioms Audit.Machine.step_map
#print axioms Audit.Machine.run_withoutQueries
#print axioms Audit.Machine.run_withoutCoins
#print axioms Audit.Machine.pure_fixed
#print axioms Audit.Machine.pure_invariant
#print axioms Audit.Machine.sameBehavior_iff
#print axioms Audit.Machine.sameAcceptance_iff

-- Audit/Verdict.lean
#print axioms Audit.Verdict.modal_audit
#print axioms Audit.Verdict.consistent_premises
#print axioms Audit.Verdict.existential_audit
#print axioms Audit.Verdict.designation_is_not_a_decider
#print axioms Audit.Verdict.inference
#print axioms Audit.Verdict.modal_respects_classical
#print axioms Audit.Verdict.bivalent_obstruction
#print axioms Audit.Verdict.implementation_iff_sat
#print axioms Audit.Verdict.implementation_iff_np
#print axioms Audit.Verdict.oracle_algorithm
#print axioms Audit.Verdict.class_invariance_iff
#print axioms Audit.Verdict.open_obligations
#print axioms Audit.Verdict.relativized_results
