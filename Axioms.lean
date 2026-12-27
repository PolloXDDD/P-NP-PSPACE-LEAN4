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
#print axioms Audit.Compiler.can_simulatePath_using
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

-- Audit/Exp/Bounds.lean
#print axioms Audit.Exponential.SingleExp.polynomial
#print axioms Audit.Exponential.SingleExp.power
#print axioms Audit.Exponential.SingleExp.enlarge
#print axioms Audit.Exponential.SingleExp.mul
#print axioms Audit.Exponential.SingleExp.add
#print axioms Audit.Exponential.SingleExp.after
#print axioms Audit.Exponential.SingleExp.clock
#print axioms Audit.Exponential.space_to_exp

-- Audit/Exp/Complete.lean
#print axioms Audit.Exponential.zero_prefix
#print axioms Audit.Exponential.instance_length
#print axioms Audit.Exponential.can_instance
#print axioms Audit.Exponential.can_rebuild
#print axioms Audit.Exponential.rebuild_spec
#print axioms Audit.Exponential.can_bounded
#print axioms Audit.Exponential.E_in_EXP
#print axioms Audit.Exponential.E_correct
#print axioms Audit.Exponential.E_hard
#print axioms Audit.Exponential.exp_complete_exists
#print axioms Audit.Exponential.exp_lower_TQBF_iff

-- Audit/Exp/Hierarchy.lean
#print axioms Audit.Exponential.can_selfInput
#print axioms Audit.Exponential.self_spec
#print axioms Audit.Exponential.uniform_invert
#print axioms Audit.Exponential.self_word
#print axioms Audit.Exponential.diagonal_outside
#print axioms Audit.Exponential.uniform_time_hierarchy
#print axioms Audit.Exponential.time_hierarchy

-- Audit/Exp/Padding.lean
#print axioms Audit.Exponential.double_trace
#print axioms Audit.Exponential.padding_trace
#print axioms Audit.Exponential.storage_exp
#print axioms Audit.Exponential.padding_machine
#print axioms Audit.Exponential.uniform_padding
#print axioms Audit.Exponential.padding_exp
#print axioms Audit.Exponential.padding_iff

-- Audit/Exp/Substitution.lean
#print axioms Audit.Exponential.approx_agrees
#print axioms Audit.Exponential.can_advance
#print axioms Audit.Exponential.can_traceAt
#print axioms Audit.Exponential.can_answer
#print axioms Audit.Exponential.space_oracle_exp
#print axioms Audit.Exponential.exp_chain
#print axioms Audit.Exponential.exp_complete_collapse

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

-- Audit/Hierarchy/Classes.lean
#print axioms Audit.Hierarchy.initial_bound
#print axioms Audit.Hierarchy.constructible_size
#print axioms Audit.Hierarchy.Constructible.grows
#print axioms Audit.Hierarchy.LittleO.with_constant
#print axioms Audit.Hierarchy.small_prefix
#print axioms Audit.Hierarchy.inclusion
#print axioms Audit.Hierarchy.pure_space
#print axioms Audit.Hierarchy.space_decider

-- Audit/Hierarchy/Cycle.lean
#print axioms Audit.Hierarchy.linear_next
#print axioms Audit.Hierarchy.bounded_trajectory
#print axioms Audit.Hierarchy.repeat_config
#print axioms Audit.Hierarchy.meet_at
#print axioms Audit.Hierarchy.trajectory_meets

-- Audit/Hierarchy/Detector.lean
#print axioms Audit.Hierarchy.linear_init
#print axioms Audit.Hierarchy.linear_check
#print axioms Audit.Hierarchy.linear_move
#print axioms Audit.Hierarchy.check_spec
#print axioms Audit.Hierarchy.move_spec
#print axioms Audit.Hierarchy.state_bound
#print axioms Audit.Hierarchy.stop_trace
#print axioms Audit.Hierarchy.detector
#print axioms Audit.Hierarchy.simulates
#print axioms Audit.Hierarchy.complement

-- Audit/Hierarchy/Examples.lean
#print axioms Audit.Hierarchy.to_square
#print axioms Audit.Hierarchy.linear_constructible
#print axioms Audit.Hierarchy.square_trace
#print axioms Audit.Hierarchy.square_constructible
#print axioms Audit.Hierarchy.linear_little_square
#print axioms Audit.Hierarchy.linear_vs_square
#print axioms Audit.Hierarchy.no_input_room
#print axioms Audit.Hierarchy.sublinear
#print axioms Audit.Hierarchy.pspace_union

-- Audit/Hierarchy/Linear.lean
#print axioms Audit.Hierarchy.fromTime
#print axioms Audit.Hierarchy.Linear.output
#print axioms Audit.Hierarchy.Linear.comp
#print axioms Audit.Hierarchy.Linear.pair
#print axioms Audit.Hierarchy.Linear.congr
#print axioms Audit.Hierarchy.Linear.recode
#print axioms Audit.Hierarchy.lin_id
#print axioms Audit.Hierarchy.lin_bits
#print axioms Audit.Hierarchy.Linear.decode
#print axioms Audit.Hierarchy.lin_const
#print axioms Audit.Hierarchy.lin_fst
#print axioms Audit.Hierarchy.lin_snd
#print axioms Audit.Hierarchy.Linear.fst
#print axioms Audit.Hierarchy.Linear.snd
#print axioms Audit.Hierarchy.lin_select
#print axioms Audit.Hierarchy.Linear.cond
#print axioms Audit.Hierarchy.Linear.not
#print axioms Audit.Hierarchy.Linear.and
#print axioms Audit.Hierarchy.Linear.or

-- Audit/Hierarchy/Loop.lean
#print axioms Audit.Hierarchy.lin_cons
#print axioms Audit.Hierarchy.Linear.cons
#print axioms Audit.Hierarchy.lin_tail
#print axioms Audit.Hierarchy.lin_head
#print axioms Audit.Hierarchy.Linear.tail
#print axioms Audit.Hierarchy.Linear.head
#print axioms Audit.Hierarchy.Linear.isEmpty
#print axioms Audit.Hierarchy.lin_query
#print axioms Audit.Hierarchy.Linear.succ
#print axioms Audit.Hierarchy.Linear.pred
#print axioms Audit.Hierarchy.Linear.isZero
#print axioms Audit.Hierarchy.bounded_loop
#print axioms Audit.Hierarchy.Linear.loop

-- Audit/Hierarchy/Memory.lean
#print axioms Audit.Hierarchy.insert_space
#print axioms Audit.Hierarchy.save_space
#print axioms Audit.Hierarchy.swap_space
#print axioms Audit.Hierarchy.pair_space

-- Audit/Hierarchy/Read.lean
#print axioms Audit.Hierarchy.lin_strip
#print axioms Audit.Hierarchy.lin_first
#print axioms Audit.Hierarchy.lin_rest
#print axioms Audit.Hierarchy.lin_readRow
#print axioms Audit.Hierarchy.lin_scan
#print axioms Audit.Hierarchy.lin_lookup
#print axioms Audit.Hierarchy.Linear.fieldsOf
#print axioms Audit.Hierarchy.Linear.config
#print axioms Audit.Hierarchy.Linear.pc
#print axioms Audit.Hierarchy.Linear.x
#print axioms Audit.Hierarchy.Linear.y
#print axioms Audit.Hierarchy.Linear.stopped
#print axioms Audit.Hierarchy.Linear.result
#print axioms Audit.Hierarchy.lin_running
#print axioms Audit.Hierarchy.lin_stopped
#print axioms Audit.Hierarchy.lin_start
#print axioms Audit.Hierarchy.lin_needs
#print axioms Audit.Hierarchy.lin_request
#print axioms Audit.Hierarchy.lin_update
#print axioms Audit.Hierarchy.lin_dispatch

-- Audit/Hierarchy/Separation.lean
#print axioms Audit.Hierarchy.padded_input
#print axioms Audit.Hierarchy.hierarchy_language
#print axioms Audit.Hierarchy.space_hierarchy
#print axioms Audit.Hierarchy.relativizes
#print axioms Audit.Hierarchy.ordinary_DSPACE

-- Audit/Hierarchy/Words.lean
#print axioms Audit.Hierarchy.grow_trace
#print axioms Audit.Hierarchy.lin_recurse
#print axioms Audit.Hierarchy.Linear.add
#print axioms Audit.Hierarchy.Linear.sub
#print axioms Audit.Hierarchy.Linear.eqNat
#print axioms Audit.Hierarchy.Linear.le
#print axioms Audit.Hierarchy.lin_length
#print axioms Audit.Hierarchy.Linear.length
#print axioms Audit.Hierarchy.Linear.reverse
#print axioms Audit.Hierarchy.Linear.eqBool
#print axioms Audit.Hierarchy.trim_trace
#print axioms Audit.Hierarchy.lin_eq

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
#print axioms Audit.Modal.Reports.below_eval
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

-- Audit/Reduction/Barrier.lean
#print axioms Audit.Reduction.Barrier.external_iff
#print axioms Audit.Reduction.Barrier.actual_mixed
#print axioms Audit.Reduction.Barrier.coexist_iff
#print axioms Audit.Reduction.Barrier.absence_iff
#print axioms Audit.Reduction.Barrier.actual
#print axioms Audit.Reduction.Barrier.forced
#print axioms Audit.Reduction.Barrier.total_formula
#print axioms Audit.Reduction.Barrier.absence_scheme
#print axioms Audit.Reduction.Barrier.both_directions

-- Audit/Reduction/Calculi.lean
#print axioms Audit.Reduction.Inbox.scheme_spec
#print axioms Audit.Reduction.Inbox.adequacy
#print axioms Audit.Reduction.Inbox.calculus_eq
#print axioms Audit.Reduction.Denial.clash_iff
#print axioms Audit.Reduction.Denial.exception_iff
#print axioms Audit.Reduction.Denial.adequacy
#print axioms Audit.Reduction.Denial.calculus_eq

-- Audit/Reduction/Denial.lean
#print axioms Audit.Reduction.Denial.stable
#print axioms Audit.Reduction.Denial.example_models
#print axioms Audit.Reduction.Denial.without_barrier
#print axioms Audit.Reduction.Denial.with_barrier
#print axioms Audit.Reduction.Denial.no_B_transfer
#print axioms Audit.Reduction.Denial.no_A_transfer
#print axioms Audit.Reduction.Denial.not_explosive
#print axioms Audit.Reduction.Denial.system
#print axioms Audit.Reduction.Denial.modality
#print axioms Audit.Reduction.Denial.not_sound
#print axioms Audit.Reduction.Denial.audit

-- Audit/Reduction/Derivation.lean
#print axioms Audit.Reduction.Inbox.leaves
#print axioms Audit.Reduction.Inbox.explicit_derivation
#print axioms Audit.Reduction.Inbox.reception_required
#print axioms Audit.Reduction.Inbox.test_model
#print axioms Audit.Reduction.Inbox.no_explosion_after_delivery
#print axioms Audit.Reduction.Inbox.delivery_price
#print axioms Audit.Reduction.Inbox.no_concrete_delivery

-- Audit/Reduction/Dual.lean
#print axioms Audit.Reduction.Dual.involution
#print axioms Audit.Reduction.Dual.twice
#print axioms Audit.Reduction.Dual.eval_swap
#print axioms Audit.Reduction.Dual.designation
#print axioms Audit.Reduction.Dual.reverse_order
#print axioms Audit.Reduction.Dual.generated_iff

-- Audit/Reduction/Equivalence.lean
#print axioms Audit.Reduction.Equivalence.base_spec
#print axioms Audit.Reduction.Equivalence.context_iff
#print axioms Audit.Reduction.Equivalence.article_iff
#print axioms Audit.Reduction.Equivalence.reports_direction
#print axioms Audit.Reduction.Equivalence.context_matters
#print axioms Audit.Reduction.Equivalence.material_value
#print axioms Audit.Reduction.Equivalence.detachment_iff
#print axioms Audit.Reduction.Equivalence.detach_if_consistent
#print axioms Audit.Reduction.Equivalence.material_all_iff
#print axioms Audit.Reduction.Equivalence.named_of_absence
#print axioms Audit.Reduction.Equivalence.every_named
#print axioms Audit.Reduction.Equivalence.material_without_transfer
#print axioms Audit.Reduction.Equivalence.exchange_without_material
#print axioms Audit.Reduction.Equivalence.independent_readings
#print axioms Audit.Reduction.Equivalence.return_objection

-- Audit/Reduction/Experiment.lean
#print axioms Audit.Reduction.Experiment.adequate
#print axioms Audit.Reduction.Experiment.denials
#print axioms Audit.Reduction.Experiment.receives
#print axioms Audit.Reduction.Experiment.common
#print axioms Audit.Reduction.Experiment.atName_spec
#print axioms Audit.Reduction.Experiment.all_selected
#print axioms Audit.Reduction.Experiment.selected_iff
#print axioms Audit.Reduction.Experiment.shrink
#print axioms Audit.Reduction.Experiment.omitted
#print axioms Audit.Reduction.Experiment.isolated_ok
#print axioms Audit.Reduction.Experiment.possibility
#print axioms Audit.Reduction.Experiment.at_zero
#print axioms Audit.Reduction.Experiment.low_model
#print axioms Audit.Reduction.Experiment.at_B
#print axioms Audit.Reduction.Experiment.no_neg_q
#print axioms Audit.Reduction.Experiment.conjunction
#print axioms Audit.Reduction.Experiment.split_model
#print axioms Audit.Reduction.Experiment.uniform_absence
#print axioms Audit.Reduction.Experiment.absence_checked
#print axioms Audit.Reduction.Experiment.modality_checked
#print axioms Audit.Reduction.Experiment.extra_checked
#print axioms Audit.Reduction.Experiment.high_out_model
#print axioms Audit.Reduction.Experiment.against_A
#print axioms Audit.Reduction.Experiment.answer_spec

-- Audit/Reduction/Identification.lean
#print axioms Audit.Reduction.Identification.stable
#print axioms Audit.Reduction.Identification.rename_spec
#print axioms Audit.Reduction.Identification.duplicate_distinct
#print axioms Audit.Reduction.Identification.duplicate_eval
#print axioms Audit.Reduction.Identification.duplicate_models
#print axioms Audit.Reduction.Identification.adequacy
#print axioms Audit.Reduction.Identification.calculus_eq
#print axioms Audit.Reduction.Identification.example_models
#print axioms Audit.Reduction.Identification.system
#print axioms Audit.Reduction.Identification.modal
#print axioms Audit.Reduction.Identification.extends_inbox
#print axioms Audit.Reduction.Identification.exchange
#print axioms Audit.Reduction.Identification.objection_at_A
#print axioms Audit.Reduction.Identification.strict_extension
#print axioms Audit.Reduction.Identification.not_explosive
#print axioms Audit.Reduction.Identification.cost
#print axioms Audit.Reduction.Identification.audit

-- Audit/Reduction/Invariant.lean
#print axioms Audit.Reduction.Global.homogeneous
#print axioms Audit.Reduction.Global.dia_value
#print axioms Audit.Reduction.Global.box_value
#print axioms Audit.Reduction.Global.eval_project
#print axioms Audit.Reduction.Global.constant_models
#print axioms Audit.Reduction.Global.eval_constant
#print axioms Audit.Reduction.Global.adequate
#print axioms Audit.Reduction.Global.proof_eq
#print axioms Audit.Reduction.Global.stable
#print axioms Audit.Reduction.Global.no_explosion
#print axioms Audit.Reduction.Global.system
#print axioms Audit.Reduction.Global.exchange
#print axioms Audit.Reduction.Global.modal_cost
#print axioms Audit.Reduction.Global.transfer_B
#print axioms Audit.Reduction.Global.positive_result
#print axioms Audit.Reduction.Global.negative_result
#print axioms Audit.Reduction.Global.article_nontrivial
#print axioms Audit.Reduction.Global.not_sound_for_machines
#print axioms Audit.Reduction.Global.hypothetical_reduction

-- Audit/Reduction/Main.lean
#print axioms Audit.Reduction.reports_with_sources
#print axioms Audit.Reduction.explicit_report
#print axioms Audit.Reduction.equivalence_audit
#print axioms Audit.Reduction.main_reduction
#print axioms Audit.Reduction.erasure_tasks
#print axioms Audit.Reduction.simulation_audit
#print axioms Audit.Reduction.absence_audit
#print axioms Audit.Reduction.positive_controls

-- Audit/Reduction/Maps.lean
#print axioms Audit.Reduction.Maps.extension_mono
#print axioms Audit.Reduction.Maps.interpolate
#print axioms Audit.Reduction.Maps.endpoints
#print axioms Audit.Reduction.Maps.congruence
#print axioms Audit.Reduction.Maps.transport_iff
#print axioms Audit.Reduction.Maps.mere_function
#print axioms Audit.Reduction.Maps.preserves_separation
#print axioms Audit.Reduction.Maps.roundtrip
#print axioms Audit.Reduction.Maps.maps_iff_law
#print axioms Audit.Reduction.Maps.direction
#print axioms Audit.Reduction.Maps.no_two_way
#print axioms Audit.Reduction.Maps.map_vs_program

-- Audit/Reduction/Method.lean
#print axioms Audit.Reduction.common_facts
#print axioms Audit.Reduction.at_zero
#print axioms Audit.Reduction.uniform_inclusions
#print axioms Audit.Reduction.no_uniform_polarity
#print axioms Audit.Reduction.common_facts_insufficient
#print axioms Audit.Reduction.common_facts_distinguishable
#print axioms Audit.Reduction.unary_bridge_implies
#print axioms Audit.Reduction.unary_zero
#print axioms Audit.Reduction.unary_zero_in_P
#print axioms Audit.Reduction.unary_change
#print axioms Audit.Reduction.if_B_is_easy
#print axioms Audit.Reduction.unary_same_program_fails

-- Audit/Reduction/Polarity.lean
#print axioms Audit.Reduction.box_as_all
#print axioms Audit.Reduction.dia_as_exists
#print axioms Audit.Reduction.box_support_iff
#print axioms Audit.Reduction.homogeneous_iff_atoms
#print axioms Audit.Reduction.box_value_iff
#print axioms Audit.Reduction.concrete_laws
#print axioms Audit.Reduction.oneSided_box
#print axioms Audit.Reduction.oneSided_premises
#print axioms Audit.Reduction.oneSided_total
#print axioms Audit.Reduction.oneSided_not_full
#print axioms Audit.Reduction.object_countermodels
#print axioms Audit.Reduction.no_concrete_box_support
#print axioms Audit.Reduction.no_concrete_box_value

-- Audit/Reduction/PositiveQuery.lean
#print axioms Audit.Reduction.unaryTest_spec
#print axioms Audit.Reduction.can_unaryTest
#print axioms Audit.Reduction.can_nested
#print axioms Audit.Reduction.nested_spec
#print axioms Audit.Reduction.positive_query
#print axioms Audit.Reduction.easier_bridge
#print axioms Audit.Reduction.collapse_cost

-- Audit/Reduction/Provenance.lean
#print axioms Audit.Reduction.Inbox.constant_models
#print axioms Audit.Reduction.Inbox.omit_models
#print axioms Audit.Reduction.Inbox.needs_positive
#print axioms Audit.Reduction.Inbox.needs_negative
#print axioms Audit.Reduction.Inbox.deliver_positive
#print axioms Audit.Reduction.Inbox.deliver_negative
#print axioms Audit.Reduction.Inbox.exact_positive
#print axioms Audit.Reduction.Inbox.exact_negative
#print axioms Audit.Reduction.Inbox.and_iff
#print axioms Audit.Reduction.Inbox.exact_goal
#print axioms Audit.Reduction.Inbox.exact_joint
#print axioms Audit.Reduction.Inbox.premise_cost
#print axioms Audit.Reduction.Inbox.provenance
#print axioms Audit.Reduction.Inbox.optimal

-- Audit/Reduction/Quantifiers.lean
#print axioms Audit.Reduction.specialize_zero
#print axioms Audit.Reduction.all_iff_forward
#print axioms Audit.Reduction.reflect_one_iff
#print axioms Audit.Reduction.invariant_iff
#print axioms Audit.Reduction.contra_at
#print axioms Audit.Reduction.contra_converse
#print axioms Audit.Reduction.opposite_polarity
#print axioms Audit.Reduction.opposite_polarity_neg
#print axioms Audit.Reduction.invariant_both
#print axioms Audit.Reduction.quantifier_countermodel
#print axioms Audit.Reduction.invalid_syllogism
#print axioms Audit.Reduction.machine_countermodel
#print axioms Audit.Reduction.B_reduction
#print axioms Audit.Reduction.A_reduction
#print axioms Audit.Reduction.universal_results_fail
#print axioms Audit.Reduction.equality_law_iff
#print axioms Audit.Reduction.separation_law_iff
#print axioms Audit.Reduction.absolute_impossible
#print axioms Audit.Reduction.incompatible_laws
#print axioms Audit.Reduction.written_step_iff
#print axioms Audit.Reduction.np_laws
#print axioms Audit.Reduction.space_laws

-- Audit/Reduction/Reception.lean
#print axioms Audit.Reduction.Inbox.common_sign
#print axioms Audit.Reduction.Inbox.stable
#print axioms Audit.Reduction.Inbox.example_models
#print axioms Audit.Reduction.Inbox.example_premises
#print axioms Audit.Reduction.Inbox.system
#print axioms Audit.Reduction.Inbox.modality
#print axioms Audit.Reduction.Inbox.without_barrier
#print axioms Audit.Reduction.Inbox.receive
#print axioms Audit.Reduction.Inbox.no_uniform_forward
#print axioms Audit.Reduction.Inbox.audit

-- Audit/Reduction/Repair.lean
#print axioms Audit.Reduction.signed_contra
#print axioms Audit.Reduction.signed_dual
#print axioms Audit.Reduction.repair_from_B
#print axioms Audit.Reduction.repair_from_A
#print axioms Audit.Reduction.forced_gap
#print axioms Audit.Reduction.gap_possible
#print axioms Audit.Reduction.designated_laws
#print axioms Audit.Reduction.material_no_transfer

-- Audit/Reduction/Sources.lean
#print axioms Audit.Reduction.Sources.existential_iff
#print axioms Audit.Reduction.Sources.additional_sign
#print axioms Audit.Reduction.Sources.one_source_both
#print axioms Audit.Reduction.Sources.in_inbox
#print axioms Audit.Reduction.Sources.extra_inbox
#print axioms Audit.Reduction.Sources.high_model
#print axioms Audit.Reduction.Sources.disjunction_only
#print axioms Audit.Reduction.Sources.actual_reports
#print axioms Audit.Reduction.Sources.reception_alone

-- Audit/Reduction/Steps.lean
#print axioms Audit.Reduction.Inbox.delivery_iff
#print axioms Audit.Reduction.Inbox.Tree.sound
#print axioms Audit.Reduction.Inbox.Tree.reports
#print axioms Audit.Reduction.Inbox.Tree.tableau
#print axioms Audit.Reduction.Inbox.Tree.from_mem

-- Audit/Reduction/Unary.lean
#print axioms Audit.Reduction.unary_spec
#print axioms Audit.Reduction.unary_ones
#print axioms Audit.Reduction.unary_empty
#print axioms Audit.Reduction.unary_take
#print axioms Audit.Reduction.unary_collect
#print axioms Audit.Reduction.unary_restore
#print axioms Audit.Reduction.unary_query
#print axioms Audit.Reduction.unary_output
#print axioms Audit.Reduction.unary_only_query
#print axioms Audit.Reduction.reject_nonunary
#print axioms Audit.Reduction.unary_clock
#print axioms Audit.Reduction.unary_machine
#print axioms Audit.Reduction.unary_in_NP
#print axioms Audit.Reduction.unary_stage
#print axioms Audit.Reduction.unary_not_in_P
#print axioms Audit.Reduction.unary_separation

-- Audit/Reduction/Unknown.lean
#print axioms Audit.Reduction.Unknown.from_B
#print axioms Audit.Reduction.Unknown.right_iff
#print axioms Audit.Reduction.Unknown.modal_iff
#print axioms Audit.Reduction.Unknown.unknown_negative_iff
#print axioms Audit.Reduction.Unknown.unknown_bare
#print axioms Audit.Reduction.Unknown.no_pair

-- Audit/Reduction/Variant.lean
#print axioms Audit.Reduction.Variant.accepts_spec
#print axioms Audit.Reduction.Variant.preserves
#print axioms Audit.Reduction.Variant.defeat_other
#print axioms Audit.Reduction.Variant.grows
#print axioms Audit.Reduction.Variant.bound
#print axioms Audit.Reduction.Variant.mono
#print axioms Audit.Reduction.Variant.agrees
#print axioms Audit.Reduction.Variant.relative_failure
#print axioms Audit.Reduction.Variant.base_failure
#print axioms Audit.Reduction.Variant.relative_separation
#print axioms Audit.Reduction.Variant.dense_failure
#print axioms Audit.Reduction.Variant.no_general_transfer
#print axioms Audit.Reduction.Variant.alternative

-- Audit/Reduction/Witness.lean
#print axioms Audit.Reduction.negative_down
#print axioms Audit.Reduction.unary_outside_P
#print axioms Audit.Reduction.unary_bridge_iff
#print axioms Audit.Reduction.unary_remaining
#print axioms Audit.Reduction.unary_fixed_language
#print axioms Audit.Reduction.unary_uniform_iff
#print axioms Audit.Reduction.unary_finite_iff
#print axioms Audit.Reduction.unary_modal_iff
#print axioms Audit.Reduction.unary_modal_reduction
#print axioms Audit.Reduction.original_not_robust
#print axioms Audit.Reduction.fixed_vs_replaced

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
#print axioms Audit.Separation.fresh_spec
#print axioms Audit.Separation.fresh_length
#print axioms Audit.Separation.words_count
#print axioms Audit.Separation.words_length
#print axioms Audit.Separation.words_unique
#print axioms Audit.Separation.missing_spec
#print axioms Audit.Separation.missing_word

-- Audit/Separation/Diagonal.lean
#print axioms Audit.Separation.step_agrees
#print axioms Audit.Separation.det_agrees
#print axioms Audit.Separation.seen_size
#print axioms Audit.Separation.seen_bound
#print axioms Audit.Separation.ones_length
#print axioms Audit.Separation.advance_spec
#print axioms Audit.Separation.advances
#print axioms Audit.Separation.extend
#print axioms Audit.Separation.stage_step
#print axioms Audit.Separation.stage_bound
#print axioms Audit.Separation.stage_mono
#print axioms Audit.Separation.readAt_spec
#print axioms Audit.Separation.B_spec
#print axioms Audit.Separation.B_nil
#print axioms Audit.Separation.B_agrees
#print axioms Audit.Separation.stage_failure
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
#print axioms Audit.Separation.sqrt_pair
#print axioms Audit.Separation.unpair_pair
#print axioms Audit.Separation.decodeInstr_encode
#print axioms Audit.Separation.readProgram_encode
#print axioms Audit.Separation.length_le_code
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

-- Audit/Transfer/Accessible.lean
#print axioms Audit.Transfer.accessible_iff
#print axioms Audit.Transfer.accessible_zero
#print axioms Audit.Transfer.accessible_A
#print axioms Audit.Transfer.accessible_B
#print axioms Audit.Transfer.accessible_finite
#print axioms Audit.Transfer.accessible_comparison
#print axioms Audit.Transfer.not_accessible_pair
#print axioms Audit.Transfer.similarity_frame
#print axioms Audit.Transfer.similarity_not_universal
#print axioms Audit.Transfer.certified_iff
#print axioms Audit.Transfer.checked_facts
#print axioms Audit.Transfer.checked_premises
#print axioms Audit.Transfer.checked_nonexplosion
#print axioms Audit.Transfer.checked_possibility
#print axioms Audit.Transfer.checked_zero
#print axioms Audit.Transfer.checked_objection_not_separation

-- Audit/Transfer/Certificate.lean
#print axioms Audit.Transfer.extend_word
#print axioms Audit.Transfer.certificate_length
#print axioms Audit.Transfer.can_testPath
#print axioms Audit.Transfer.testPath_spec
#print axioms Audit.Transfer.NP_certificates

-- Audit/Transfer/Certified.lean
#print axioms Audit.Transfer.Transcript.can_bit
#print axioms Audit.Transfer.Transcript.can_coin
#print axioms Audit.Transfer.Transcript.can_payload
#print axioms Audit.Transfer.Transcript.can_need
#print axioms Audit.Transfer.Transcript.can_valid
#print axioms Audit.Transfer.Transcript.can_tick
#print axioms Audit.Transfer.Transcript.replay_size
#print axioms Audit.Transfer.Transcript.can_replay
#print axioms Audit.Transfer.Transcript.can_cost
#print axioms Audit.Transfer.Transcript.can_check
#print axioms Audit.Transfer.Transcript.check_spec
#print axioms Audit.Transfer.Transcript.substitute
#print axioms Audit.Transfer.negative_iff
#print axioms Audit.Transfer.NP_inclusion_iff
#print axioms Audit.Transfer.NP_zero_iff

-- Audit/Transfer/Compact.lean
#print axioms Audit.Transfer.Often.mono
#print axioms Audit.Transfer.Often.disj
#print axioms Audit.Transfer.Often.finite
#print axioms Audit.Transfer.fragment_limit
#print axioms Audit.Transfer.finite_limit
#print axioms Audit.Transfer.finite_zero_limit
#print axioms Audit.Transfer.finite_candidates_iff
#print axioms Audit.Transfer.bounded_codes_iff
#print axioms Audit.Transfer.eventually_fails

-- Audit/Transfer/Criteria.lean
#print axioms Audit.Transfer.time_inclusion_iff
#print axioms Audit.Transfer.space_inclusion_iff
#print axioms Audit.Transfer.time_zero_iff
#print axioms Audit.Transfer.space_zero_iff
#print axioms Audit.Transfer.per_class
#print axioms Audit.Transfer.transfer_from_collapse
#print axioms Audit.Transfer.transfer_from_separation
#print axioms Audit.Transfer.A_per_class
#print axioms Audit.Transfer.B_per_class
#print axioms Audit.Transfer.exp_obstruction
#print axioms Audit.Transfer.collapse_without_erasure

-- Audit/Transfer/Density.lean
#print axioms Audit.Transfer.SameClasses.collapse
#print axioms Audit.Transfer.SameClasses.separate
#print axioms Audit.Transfer.tail_A
#print axioms Audit.Transfer.tail_B
#print axioms Audit.Transfer.tail_decreases
#print axioms Audit.Transfer.tail_intersection
#print axioms Audit.Transfer.cut_union
#print axioms Audit.Transfer.opposite_limits
#print axioms Audit.Transfer.puncture_spec
#print axioms Audit.Transfer.dense_orbit
#print axioms Audit.Transfer.dense_opposites
#print axioms Audit.Transfer.every_finite_table
#print axioms Audit.Transfer.near_both
#print axioms Audit.Transfer.neither_forced
#print axioms Audit.Transfer.no_local_invariance
#print axioms Audit.Transfer.adaptive_indistinguishability

-- Audit/Transfer/Finite.lean
#print axioms Audit.Transfer.FiniteChange.refl
#print axioms Audit.Transfer.FiniteChange.symm
#print axioms Audit.Transfer.FiniteChange.trans
#print axioms Audit.Transfer.finite_iff_table
#print axioms Audit.Transfer.splice_finite
#print axioms Audit.Transfer.cut_finite
#print axioms Audit.Transfer.can_cut
#print axioms Audit.Transfer.can_splice
#print axioms Audit.Transfer.FiniteChange.decidable
#print axioms Audit.Transfer.FiniteChange.classes
#print axioms Audit.Transfer.SameClasses.comparison
#print axioms Audit.Transfer.finite_zero
#print axioms Audit.Transfer.splice_classes
#print axioms Audit.Transfer.cut_classes
#print axioms Audit.Transfer.tail_classes
#print axioms Audit.Transfer.finite_transfer
#print axioms Audit.Transfer.cut_transfer
#print axioms Audit.Transfer.tail_transfer

-- Audit/Transfer/Local.lean
#print axioms Audit.Transfer.zero_language
#print axioms Audit.Transfer.Agree.refl
#print axioms Audit.Transfer.Agree.symm
#print axioms Audit.Transfer.Agree.trans
#print axioms Audit.Transfer.Agree.mono
#print axioms Audit.Transfer.agree_all
#print axioms Audit.Transfer.agree_splice
#print axioms Audit.Transfer.splice_zero
#print axioms Audit.Transfer.splice_large
#print axioms Audit.Transfer.splice_approaches
#print axioms Audit.Transfer.tail_zero
#print axioms Audit.Transfer.tail_approaches
#print axioms Audit.Transfer.cut_approaches
#print axioms Audit.Transfer.unique_limit
#print axioms Audit.Transfer.Near.of_center
#print axioms Audit.Transfer.Near.mono
#print axioms Audit.Transfer.Near.of_often
#print axioms Audit.Transfer.Interior.center
#print axioms Audit.Transfer.Interior.incompatible
#print axioms Audit.Transfer.in_words
#print axioms Audit.Transfer.mem_table
#print axioms Audit.Transfer.list_bounded
#print axioms Audit.Transfer.near_finite
#print axioms Audit.Transfer.run_agree
#print axioms Audit.Transfer.det_agree_space

-- Audit/Transfer/Neighborhood.lean
#print axioms Audit.Transfer.SameClasses.membership
#print axioms Audit.Transfer.time_in
#print axioms Audit.Transfer.in_space
#print axioms Audit.Transfer.interior_invariant
#print axioms Audit.Transfer.near_invariant
#print axioms Audit.Transfer.interior_membership
#print axioms Audit.Transfer.interior_inclusion
#print axioms Audit.Transfer.indicator_spec
#print axioms Audit.Transfer.indicator_decides
#print axioms Audit.Transfer.near_membership
#print axioms Audit.Transfer.near_nonmembership
#print axioms Audit.Transfer.all_finite_fragments
#print axioms Audit.Transfer.diagonal_outside
#print axioms Audit.Transfer.nonuniform_counterexample
#print axioms Audit.Transfer.no_quantifier_swap
#print axioms Audit.Transfer.failure_at_other_limits

-- Audit/Transfer/Preimage.lean
#print axioms Audit.Transfer.fetch_shift
#print axioms Audit.Transfer.execute_shift
#print axioms Audit.Transfer.step_shift
#print axioms Audit.Transfer.run_shift
#print axioms Audit.Transfer.drop_surjective
#print axioms Audit.Transfer.out_of_code
#print axioms Audit.Transfer.prefix_run
#print axioms Audit.Transfer.prepare_moves
#print axioms Audit.Transfer.preimage_NP

-- Audit/Transfer/Program.lean
#print axioms Audit.Transfer.lower_expand
#print axioms Audit.Transfer.scope_positive
#print axioms Audit.Transfer.write_min
#print axioms Audit.Transfer.sat_query_min
#print axioms Audit.Transfer.sat_tail_answer
#print axioms Audit.Transfer.sat_cut_answer
#print axioms Audit.Transfer.sat_tail_large
#print axioms Audit.Transfer.fails_after_six
#print axioms Audit.Transfer.tail_threshold
#print axioms Audit.Transfer.A_infinite
#print axioms Audit.Transfer.no_finite_oracle_for_program
#print axioms Audit.Transfer.cut_local_correct
#print axioms Audit.Transfer.cut_never_global
#print axioms Audit.Transfer.tail_solutions
#print axioms Audit.Transfer.first_failure
#print axioms Audit.Transfer.SAT_uniform
#print axioms Audit.Transfer.TQBF_uniform
#print axioms Audit.Transfer.finite_A_criteria
#print axioms Audit.Transfer.modal_A_criteria

-- Audit/Transfer/Reports.lean
#print axioms Audit.Transfer.nearby_frame
#print axioms Audit.Transfer.observed_value
#print axioms Audit.Transfer.answer_value
#print axioms Audit.Transfer.check_value
#print axioms Audit.Transfer.plan_support
#print axioms Audit.Transfer.member_value
#print axioms Audit.Transfer.equality_value
#print axioms Audit.Transfer.nearby_nonexplosion
#print axioms Audit.Transfer.nearby_genuinely_modal
#print axioms Audit.Transfer.robust_spec
#print axioms Audit.Transfer.modal_erasure
#print axioms Audit.Transfer.modal_erasure_iff
#print axioms Audit.Transfer.pointwise_is_weaker

-- Audit/Transfer/Robust.lean
#print axioms Audit.Transfer.robust_plan
#print axioms Audit.Transfer.robust_witness
#print axioms Audit.Transfer.pointwise_witness
#print axioms Audit.Transfer.robust_finite
#print axioms Audit.Transfer.strict_order
#print axioms Audit.Transfer.delete_finite
#print axioms Audit.Transfer.delete_table
#print axioms Audit.Transfer.deletion_test
#print axioms Audit.Transfer.comparison_inclusion
#print axioms Audit.Transfer.stable_inclusion
#print axioms Audit.Transfer.uniform_comparison
#print axioms Audit.Transfer.pointwise_A

-- Audit/Transfer/Substitute.lean
#print axioms Audit.Transfer.pad_length
#print axioms Audit.Transfer.can_pad
#print axioms Audit.Transfer.unpad_pad
#print axioms Audit.Transfer.can_unpad
#print axioms Audit.Transfer.long_paths
#print axioms Audit.Transfer.simulate_NTime
#print axioms Audit.Transfer.substitute_NP
#print axioms Audit.Transfer.oracle_NP_eq
#print axioms Audit.Transfer.SameClasses.refl
#print axioms Audit.Transfer.SameClasses.symm
#print axioms Audit.Transfer.SameClasses.trans
#print axioms Audit.Transfer.sameClasses_iff
#print axioms Audit.Transfer.same_zero_iff

-- Audit/Transfer/Transcript.lean
#print axioms Audit.Transfer.Transcript.play_first
#print axioms Audit.Transfer.Transcript.valid_step
#print axioms Audit.Transfer.Transcript.sound
#print axioms Audit.Transfer.Transcript.block_bound
#print axioms Audit.Transfer.Transcript.tick_good
#print axioms Audit.Transfer.Transcript.complete

-- Audit/Transfer/Witness.lean
#print axioms Audit.Transfer.solves_p
#print axioms Audit.Transfer.solves_np
#print axioms Audit.Transfer.solves_pspace
#print axioms Audit.Transfer.membership
#print axioms Audit.Transfer.Checks.transfer
#print axioms Audit.Transfer.local_check
#print axioms Audit.Transfer.check_near
#print axioms Audit.Transfer.solves_near
#print axioms Audit.Transfer.fixed_limit
#print axioms Audit.Transfer.inputwise_limit
#print axioms Audit.Transfer.erase_pure
#print axioms Audit.Transfer.erase_correct
#print axioms Audit.Transfer.pure_witness
#print axioms Audit.Transfer.zero_limit
#print axioms Audit.Transfer.uniform_iff
#print axioms Audit.Transfer.intersection_iff

-- Audit/Universal/Change.lean
#print axioms Audit.Universal.pack_injective
#print axioms Audit.Universal.config_injective
#print axioms Audit.Universal.result_config
#print axioms Audit.Universal.can_resultBit
#print axioms Audit.Universal.can_probe
#print axioms Audit.Universal.Simulates.unique
#print axioms Audit.Universal.Simulates.needs
#print axioms Audit.Universal.Simulates.change
#print axioms Audit.Universal.simulator_iff
#print axioms Audit.Universal.Simulates.erase
#print axioms Audit.Universal.query_free_iff
#print axioms Audit.Universal.simulator_A_iff
#print axioms Audit.Universal.fixed_simulator_iff
#print axioms Audit.Universal.shared_simulation_opposite_classes

-- Audit/Universal/Encoding.lean
#print axioms Audit.Universal.instr_row
#print axioms Audit.Universal.width_program
#print axioms Audit.Universal.code_bound
#print axioms Audit.Universal.first_pack
#print axioms Audit.Universal.rest_pack
#print axioms Audit.Universal.rest_length
#print axioms Audit.Universal.read_row
#print axioms Audit.Universal.pack_nonempty
#print axioms Audit.Universal.read_code
#print axioms Audit.Universal.decode_code
#print axioms Audit.Universal.code_injective
#print axioms Audit.Universal.scan_length
#print axioms Audit.Universal.scan_succ
#print axioms Audit.Universal.scan_code
#print axioms Audit.Universal.lookup_code

-- Audit/Universal/Erase.lean
#print axioms Audit.Universal.size_pure
#print axioms Audit.Universal.addr_pure
#print axioms Audit.Universal.test0_instr
#print axioms Audit.Universal.emit_pure
#print axioms Audit.Universal.isolate_at
#print axioms Audit.Universal.isolate_else
#print axioms Audit.Universal.isolate_prefix
#print axioms Audit.Universal.isolate_run
#print axioms Audit.Universal.pure_exec

-- Audit/Universal/Read.lean
#print axioms Audit.Universal.can_first
#print axioms Audit.Universal.can_rest
#print axioms Audit.Universal.can_readRow
#print axioms Audit.Universal.can_scan
#print axioms Audit.Universal.can_lookup
#print axioms Audit.Universal.can_needs
#print axioms Audit.Universal.uniform_request
#print axioms Audit.Universal.needs_spec
#print axioms Audit.Universal.can_update
#print axioms Audit.Universal.uniform_dispatch
#print axioms Audit.Universal.dispatch_step

-- Audit/Universal/Run.lean
#print axioms Audit.Universal.can_instruction
#print axioms Audit.Universal.uniform_tick
#print axioms Audit.Universal.snapshot_step
#print axioms Audit.Universal.snapshot_width
#print axioms Audit.Universal.can_init
#print axioms Audit.Universal.uniform_advance
#print axioms Audit.Universal.uniform_finish
#print axioms Audit.Universal.uniform_snapshot
#print axioms Audit.Universal.realize
#print axioms Audit.Universal.transducer
#print axioms Audit.Universal.input_size
#print axioms Audit.Universal.universal_simulator

-- Audit/Universal/Uniform.lean
#print axioms Audit.Universal.lift
#print axioms Audit.Universal.query
#print axioms Audit.Universal.Uniform.comp
#print axioms Audit.Universal.Uniform.map
#print axioms Audit.Universal.Uniform.pre
#print axioms Audit.Universal.Uniform.pair
#print axioms Audit.Universal.select
#print axioms Audit.Universal.conditional
#print axioms Audit.Universal.iterate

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

-- Otras declaraciones de teorema con ubicación propia en Lean

-- Audit/Arbitrary.lean
#print axioms Audit.Arbitrary.Reading.equality
#print axioms Audit.Arbitrary.Reading.objection
#print axioms Audit.Arbitrary.Reading.project
#print axioms Audit.Arbitrary.Reading.correct

-- Audit/Compiler/Bounds.lean
#print axioms Audit.Compiler.Bound.mono
#print axioms Audit.Compiler.Bound.poly

-- Audit/Modal/Systems.lean
#print axioms Audit.Modal.Tarski.assumption
#print axioms Audit.Modal.Tarski.weakening
#print axioms Audit.Modal.Tarski.cut
#print axioms Audit.Modal.System.consequence
#print axioms Audit.Modal.System.substitution
#print axioms Audit.Modal.System.extension
#print axioms Audit.Modal.System.nonexplosive

-- Audit/Reduction/Method.lean
#print axioms Audit.Reduction.CommonFacts.representation
#print axioms Audit.Reduction.CommonFacts.enumeration
#print axioms Audit.Reduction.CommonFacts.query
#print axioms Audit.Reduction.CommonFacts.simulation
#print axioms Audit.Reduction.CommonFacts.lower
#print axioms Audit.Reduction.CommonFacts.upper
#print axioms Audit.Reduction.CommonFacts.guess
#print axioms Audit.Reduction.unary_change.zero_unary_false

-- Audit/Arbitrary/Atomic.lean
#print axioms Audit.Arbitrary.Matches.table
#print axioms Audit.Arbitrary.sample_covers
#print axioms Audit.Arbitrary.collection_admits
#print axioms Audit.Arbitrary.collection_spectra
#print axioms Audit.Arbitrary.collection_modal
#print axioms Audit.Arbitrary.respects_id
#print axioms Audit.Arbitrary.respects_all
#print axioms Audit.Arbitrary.collection_substitution
#print axioms Audit.Arbitrary.unrestricted_iff
#print axioms Audit.Arbitrary.atomic_iff

-- Audit/Arbitrary/Calculi.lean
#print axioms Audit.Arbitrary.Transport.trans_incoming
#print axioms Audit.Arbitrary.Transport.trans_outward
#print axioms Audit.Arbitrary.Transport.trans_identified
#print axioms Audit.Arbitrary.Transport.fill_common
#print axioms Audit.Arbitrary.Transport.named_incoming
#print axioms Audit.Arbitrary.Transport.fill_reports
#print axioms Audit.Arbitrary.Transport.fill_inbox
#print axioms Audit.Arbitrary.Transport.reports_exact
#print axioms Audit.Arbitrary.Transport.inbox_exact
#print axioms Audit.Arbitrary.Transport.denial_exact
#print axioms Audit.Arbitrary.Transport.identified_exact
#print axioms Audit.Arbitrary.Transport.global_exact
#print axioms Audit.Arbitrary.Transport.pool_exact
#print axioms Audit.Arbitrary.Transport.base_exact
#print axioms Audit.Arbitrary.Transport.inbox_rows
#print axioms Audit.Arbitrary.Transport.inbox_system
#print axioms Audit.Arbitrary.Transport.literal_conservativity
#print axioms Audit.Arbitrary.Transport.disjunction_separates

-- Audit/Arbitrary/Catalog.lean
#print axioms Audit.Arbitrary.Outputs.catalog_modal
#print axioms Audit.Arbitrary.Outputs.catalog_substitution
#print axioms Audit.Arbitrary.Outputs.catalog_forces
#print axioms Audit.Arbitrary.Outputs.catalog_outputs
#print axioms Audit.Arbitrary.Outputs.separator_banned
#print axioms Audit.Arbitrary.Outputs.control_covers
#print axioms Audit.Arbitrary.Outputs.locate_entry
#print axioms Audit.Arbitrary.Outputs.catalog_weak
#print axioms Audit.Arbitrary.Outputs.catalog_strict
#print axioms Audit.Arbitrary.Outputs.catalog_admits
#print axioms Audit.Arbitrary.Outputs.catalog_fits
#print axioms Audit.Arbitrary.Outputs.exact_arbitrary_iff
#print axioms Audit.Arbitrary.Outputs.exact_atomic_iff

-- Audit/Arbitrary/Certification.lean
#print axioms Audit.Arbitrary.reads_iff
#print axioms Audit.Arbitrary.admits_iff
#print axioms Audit.Arbitrary.Reads.contains
#print axioms Audit.Arbitrary.least_iff
#print axioms Audit.Arbitrary.Admits.weaken
#print axioms Audit.Arbitrary.certification_iff
#print axioms Audit.Arbitrary.greatest_policy
#print axioms Audit.Arbitrary.joint_certification
#print axioms Audit.Arbitrary.finite_test
#print axioms Audit.Arbitrary.permissive_iff
#print axioms Audit.Arbitrary.strict_iff
#print axioms Audit.Arbitrary.positive_hull_iff
#print axioms Audit.Arbitrary.negative_hull_iff

-- Audit/Arbitrary/Closure.lean
#print axioms Audit.Arbitrary.hull_closed
#print axioms Audit.Arbitrary.Closed.contains
#print axioms Audit.Arbitrary.hull_iff
#print axioms Audit.Arbitrary.Hull.bind
#print axioms Audit.Arbitrary.Hull.mono
#print axioms Audit.Arbitrary.hull_idempotent
#print axioms Audit.Arbitrary.closed_intersection
#print axioms Audit.Arbitrary.compatible_iff
#print axioms Audit.Arbitrary.conflict_iff

-- Audit/Arbitrary/Compactness.lean
#print axioms Audit.Arbitrary.fragment_mono
#print axioms Audit.Arbitrary.fragment_sound
#print axioms Audit.Arbitrary.gather_supports
#print axioms Audit.Arbitrary.finite_support
#print axioms Audit.Arbitrary.compactness
#print axioms Audit.Arbitrary.finite_obstruction

-- Audit/Arbitrary/Disjunction.lean
#print axioms Audit.Arbitrary.reads_signs
#print axioms Audit.Arbitrary.Reads.replace
#print axioms Audit.Arbitrary.two_models
#print axioms Audit.Arbitrary.Disjunction.return_to_A
#print axioms Audit.Arbitrary.Disjunction.resolves_iff
#print axioms Audit.Arbitrary.Disjunction.doubleSource_model
#print axioms Audit.Arbitrary.Disjunction.single_of_policy
#print axioms Audit.Arbitrary.Disjunction.single_prime
#print axioms Audit.Arbitrary.Disjunction.prime_policy
#print axioms Audit.Arbitrary.Disjunction.single_iff
#print axioms Audit.Arbitrary.Disjunction.prime_iff
#print axioms Audit.Arbitrary.Disjunction.exactly_two_iff

-- Audit/Arbitrary/Interface.lean
#print axioms Audit.Arbitrary.visible_iff
#print axioms Audit.Arbitrary.realizes_iff
#print axioms Audit.Arbitrary.realizes_moore
#print axioms Audit.Arbitrary.admits_rows
#print axioms Audit.Arbitrary.admits_congr
#print axioms Audit.Arbitrary.regular_iff
#print axioms Audit.Arbitrary.instance_regular_of
#print axioms Audit.Arbitrary.instance_regular
#print axioms Audit.Arbitrary.literal_iff
#print axioms Audit.Arbitrary.literals_complete
#print axioms Audit.Arbitrary.literals_size
#print axioms Audit.Arbitrary.mem_listing
#print axioms Audit.Arbitrary.listing_test
#print axioms Audit.Arbitrary.literal_equivalence

-- Audit/Arbitrary/Interpolation.lean
#print axioms Audit.Arbitrary.Interpolation.pull_closed_of
#print axioms Audit.Arbitrary.Interpolation.pull_closed
#print axioms Audit.Arbitrary.Interpolation.use_base
#print axioms Audit.Arbitrary.Interpolation.use_one
#print axioms Audit.Arbitrary.Interpolation.use_two
#print axioms Audit.Arbitrary.Interpolation.lift_yes
#print axioms Audit.Arbitrary.Interpolation.lift_no
#print axioms Audit.Arbitrary.Interpolation.clash_iff
#print axioms Audit.Arbitrary.Interpolation.against_clash
#print axioms Audit.Arbitrary.Interpolation.middle
#print axioms Audit.Arbitrary.Interpolation.splice
#print axioms Audit.Arbitrary.Interpolation.split
#print axioms Audit.Arbitrary.Interpolation.forced_glut
#print axioms Audit.Arbitrary.interpolate
#print axioms Audit.Arbitrary.HasSpectra.structural

-- Audit/Arbitrary/JointPatterns.lean
#print axioms Audit.Arbitrary.JointPatterns.all_profiles
#print axioms Audit.Arbitrary.JointPatterns.profile_complete
#print axioms Audit.Arbitrary.JointPatterns.profile_ext
#print axioms Audit.Arbitrary.JointPatterns.limits_spec
#print axioms Audit.Arbitrary.JointPatterns.arbitrary_spec
#print axioms Audit.Arbitrary.JointPatterns.reindex_spec
#print axioms Audit.Arbitrary.JointPatterns.modal_spec
#print axioms Audit.Arbitrary.JointPatterns.enumeration
#print axioms Audit.Arbitrary.JointPatterns.distinct
#print axioms Audit.Arbitrary.JointPatterns.counts
#print axioms Audit.Arbitrary.JointPatterns.by_output

-- Audit/Arbitrary/Outputs.lean
#print axioms Audit.Arbitrary.Outputs.limits
#print axioms Audit.Arbitrary.Outputs.constant_context
#print axioms Audit.Arbitrary.Outputs.positive_rule
#print axioms Audit.Arbitrary.Outputs.negative_rule
#print axioms Audit.Arbitrary.Outputs.from_glut_B
#print axioms Audit.Arbitrary.Outputs.from_glut_A
#print axioms Audit.Arbitrary.Outputs.lower_of_negative_only
#print axioms Audit.Arbitrary.Outputs.upper_of_positive_only
#print axioms Audit.Arbitrary.Outputs.no_false_source
#print axioms Audit.Arbitrary.Outputs.lower_iff
#print axioms Audit.Arbitrary.Outputs.upper_iff
#print axioms Audit.Arbitrary.Outputs.constraints

-- Audit/Arbitrary/Patterns.lean
#print axioms Audit.Arbitrary.Patterns.nested
#print axioms Audit.Arbitrary.Patterns.status_ext
#print axioms Audit.Arbitrary.Patterns.pattern_ext
#print axioms Audit.Arbitrary.Patterns.pattern_complete
#print axioms Audit.Arbitrary.Patterns.complete
#print axioms Audit.Arbitrary.Patterns.atomic_spec
#print axioms Audit.Arbitrary.Patterns.structural_spec
#print axioms Audit.Arbitrary.Patterns.arbitrary_iff
#print axioms Audit.Arbitrary.Patterns.reindex_iff
#print axioms Audit.Arbitrary.Patterns.modal_iff
#print axioms Audit.Arbitrary.Patterns.counts
#print axioms Audit.Arbitrary.Patterns.unique_exception

-- Audit/Arbitrary/Pinning.lean
#print axioms Audit.Arbitrary.Realizes.reindex
#print axioms Audit.Arbitrary.dirty_row
#print axioms Audit.Arbitrary.Pinning.lower
#print axioms Audit.Arbitrary.Pinning.upper
#print axioms Audit.Arbitrary.pin_interpolation
#print axioms Audit.Arbitrary.HasSpectra.pinned
#print axioms Audit.Arbitrary.pins_of_rule
#print axioms Audit.Arbitrary.system_pins
#print axioms Audit.Arbitrary.pinned_iff

-- Audit/Arbitrary/Policies.lean
#print axioms Audit.Arbitrary.scenario_opposed
#print axioms Audit.Arbitrary.actual_opposed
#print axioms Audit.Arbitrary.base_policy
#print axioms Audit.Arbitrary.pool_policy
#print axioms Audit.Arbitrary.incoming_test
#print axioms Audit.Arbitrary.reports_policy
#print axioms Audit.Arbitrary.inbox_policy
#print axioms Audit.Arbitrary.denial_policy
#print axioms Audit.Arbitrary.identification_policy
#print axioms Audit.Arbitrary.global_impossible
#print axioms Audit.Arbitrary.all_ordinary_iff
#print axioms Audit.Arbitrary.none_ordinary_iff
#print axioms Audit.Arbitrary.fixed_positive_iff
#print axioms Audit.Arbitrary.fixed_negative_iff
#print axioms Audit.Arbitrary.fixed_gap_iff

-- Audit/Arbitrary/Realization.lean
#print axioms Audit.Arbitrary.Outputs.combined_system
#print axioms Audit.Arbitrary.Outputs.combined_demands
#print axioms Audit.Arbitrary.Outputs.restrict_reading
#print axioms Audit.Arbitrary.Outputs.joint_clean
#print axioms Audit.Arbitrary.Outputs.joint_weak
#print axioms Audit.Arbitrary.Outputs.combined_spectra
#print axioms Audit.Arbitrary.Outputs.broadcast_positive
#print axioms Audit.Arbitrary.Outputs.broadcast_block
#print axioms Audit.Arbitrary.Outputs.broadcast_negative_fails
#print axioms Audit.Arbitrary.Outputs.broadcast_fits
#print axioms Audit.Arbitrary.Outputs.exact_modal_iff

-- Audit/Arbitrary/Representation.lean
#print axioms Audit.Arbitrary.form_down
#print axioms Audit.Arbitrary.signs_iff
#print axioms Audit.Arbitrary.closed_point
#print axioms Audit.Arbitrary.realizes_point
#print axioms Audit.Arbitrary.signs_display
#print axioms Audit.Arbitrary.canonical_extends
#print axioms Audit.Arbitrary.canonical_regular
#print axioms Audit.Arbitrary.Moore.top
#print axioms Audit.Arbitrary.modal_of_test
#print axioms Audit.Arbitrary.canonical_modal
#print axioms Audit.Arbitrary.canonical_literal
#print axioms Audit.Arbitrary.canonical_iff
#print axioms Audit.Arbitrary.representation_iff
#print axioms Audit.Arbitrary.eliminate_hidden

-- Audit/Arbitrary/Requests.lean
#print axioms Audit.Arbitrary.Requests.context_holds
#print axioms Audit.Arbitrary.Requests.needed
#print axioms Audit.Arbitrary.Requests.needed_all
#print axioms Audit.Arbitrary.Requests.selective_modal
#print axioms Audit.Arbitrary.Requests.selective_demands
#print axioms Audit.Arbitrary.Requests.selective_iff
#print axioms Audit.Arbitrary.Requests.possible_iff
#print axioms Audit.Arbitrary.Requests.routes_trans
#print axioms Audit.Arbitrary.Requests.uniform_demands
#print axioms Audit.Arbitrary.Requests.uniform_iff
#print axioms Audit.Arbitrary.Requests.modal_to_letters
#print axioms Audit.Arbitrary.Requests.modal_iff
#print axioms Audit.Arbitrary.Requests.letters_iff
#print axioms Audit.Arbitrary.Requests.Outputs.demands
#print axioms Audit.Arbitrary.Requests.test_no
#print axioms Audit.Arbitrary.Requests.test_yes
#print axioms Audit.Arbitrary.Requests.to_selective
#print axioms Audit.Arbitrary.Requests.uniform_outputs
#print axioms Audit.Arbitrary.Requests.selective_outputs
#print axioms Audit.Arbitrary.Requests.negative_policy
#print axioms Audit.Arbitrary.Requests.positive_policy
#print axioms Audit.Arbitrary.Requests.joint_policy
#print axioms Audit.Arbitrary.Requests.joint_modal_policy
#print axioms Audit.Arbitrary.Requests.space_only

-- Audit/Arbitrary/Scenarios.lean
#print axioms Audit.Arbitrary.scenario_ext
#print axioms Audit.Arbitrary.actual_case
#print axioms Audit.Arbitrary.actual_neither
#print axioms Audit.Arbitrary.actual_npOnly
#print axioms Audit.Arbitrary.actual_both
#print axioms Audit.Arbitrary.actual_unique
#print axioms Audit.Arbitrary.gap_iff
#print axioms Audit.Arbitrary.instance_reindexes
#print axioms Audit.Arbitrary.system_reindexes
#print axioms Audit.Arbitrary.Admits.reindex
#print axioms Audit.Arbitrary.HasSpectra.nested
#print axioms Audit.Arbitrary.endpoints_of_reindex
#print axioms Audit.Arbitrary.HasSpectra.atomic

-- Audit/Arbitrary/Separation.lean
#print axioms Audit.Arbitrary.required_eq
#print axioms Audit.Arbitrary.forbidden_eq
#print axioms Audit.Arbitrary.admits_visible
#print axioms Audit.Arbitrary.visible_listing
#print axioms Audit.Arbitrary.baseline_size
#print axioms Audit.Arbitrary.admits_sequents
#print axioms Audit.Arbitrary.models_baseline
#print axioms Audit.Arbitrary.separation_iff
#print axioms Audit.Arbitrary.point_admits
#print axioms Audit.Arbitrary.canonical_admits

-- Audit/Arbitrary/Sharpness.lean
#print axioms Audit.Arbitrary.Sharpness.classical_at_B
#print axioms Audit.Arbitrary.Sharpness.substitutes
#print axioms Audit.Arbitrary.Sharpness.modal
#print axioms Audit.Arbitrary.Sharpness.excludes_certification
#print axioms Audit.Arbitrary.Sharpness.excludes_middle
#print axioms Audit.Arbitrary.Sharpness.endpoint
#print axioms Audit.Arbitrary.Sharpness.exceptional_spectra
#print axioms Audit.Arbitrary.Sharpness.extension
#print axioms Audit.Arbitrary.Sharpness.reindexes
#print axioms Audit.Arbitrary.Sharpness.pins_iff
#print axioms Audit.Arbitrary.Sharpness.exception_of_gap
#print axioms Audit.Arbitrary.Sharpness.away_iff
#print axioms Audit.Arbitrary.Sharpness.names_iff

-- Audit/Arbitrary/Silence.lean
#print axioms Audit.Arbitrary.Outputs.consistent_eval
#print axioms Audit.Arbitrary.Outputs.quiet_stable
#print axioms Audit.Arbitrary.Outputs.silent_quiet
#print axioms Audit.Arbitrary.Outputs.quiet_never_covers
#print axioms Audit.Arbitrary.Outputs.silence_system
#print axioms Audit.Arbitrary.Outputs.silence_modal
#print axioms Audit.Arbitrary.Outputs.silence_outputs
#print axioms Audit.Arbitrary.Outputs.silence_iff
#print axioms Audit.Arbitrary.Outputs.silence_spectra

-- Audit/Arbitrary/Structural.lean
#print axioms Audit.Arbitrary.Structural.anchor_stable
#print axioms Audit.Arbitrary.Structural.stable
#print axioms Audit.Arbitrary.Structural.system
#print axioms Audit.Arbitrary.Structural.anchored
#print axioms Audit.Arbitrary.Structural.clean
#print axioms Audit.Arbitrary.Structural.dirty
#print axioms Audit.Arbitrary.Structural.supports
#print axioms Audit.Arbitrary.Structural.realize_clean
#print axioms Audit.Arbitrary.Structural.realize_weak
#print axioms Audit.Arbitrary.Structural.transfer
#print axioms Audit.Arbitrary.Structural.common_backward
#print axioms Audit.Arbitrary.Structural.upper_support
#print axioms Audit.Arbitrary.Structural.lower_support
#print axioms Audit.Arbitrary.Structural.locate
#print axioms Audit.Arbitrary.Structural.certified_only
#print axioms Audit.Arbitrary.Structural.lower_test
#print axioms Audit.Arbitrary.Structural.upper_test
#print axioms Audit.Arbitrary.Structural.weak_only
#print axioms Audit.Arbitrary.Structural.spectra
#print axioms Audit.Arbitrary.structural_iff

-- Audit/Arbitrary/Transport.lean
#print axioms Audit.Arbitrary.Transport.row_iff
#print axioms Audit.Arbitrary.Transport.test_iff
#print axioms Audit.Arbitrary.Transport.fill_flows
#print axioms Audit.Arbitrary.Transport.exact_of_models
#print axioms Audit.Arbitrary.Transport.reach_trans
#print axioms Audit.Arbitrary.Transport.flows_paths
#print axioms Audit.Arbitrary.Transport.Exact.paths
#print axioms Audit.Arbitrary.Transport.path_test
#print axioms Audit.Arbitrary.Transport.propagate_flows
#print axioms Audit.Arbitrary.Transport.visible_path
#print axioms Audit.Arbitrary.Transport.literal_path
#print axioms Audit.Arbitrary.Transport.generated
#print axioms Audit.Arbitrary.Transport.stable
#print axioms Audit.Arbitrary.Transport.realize

-- Audit/Arbitrary/Refinement/Probes.lean
#print axioms Audit.Arbitrary.Probes.key_iff
#print axioms Audit.Arbitrary.Probes.single_unique
#print axioms Audit.Arbitrary.Probes.distinct_from_empty
#print axioms Audit.Arbitrary.Probes.query_injective
#print axioms Audit.Arbitrary.Probes.size
#print axioms Audit.Arbitrary.Probes.normalized
#print axioms Audit.Arbitrary.Probes.normalize_iff
#print axioms Audit.Arbitrary.Probes.inclusion
#print axioms Audit.Arbitrary.Probes.quiet_arbitrary
#print axioms Audit.Arbitrary.Probes.sufficient
#print axioms Audit.Arbitrary.Probes.isolated_spec
#print axioms Audit.Arbitrary.Probes.interval_realized
#print axioms Audit.Arbitrary.Probes.neighbors
#print axioms Audit.Arbitrary.Probes.necessary
#print axioms Audit.Arbitrary.Probes.optimal_iff
#print axioms Audit.Arbitrary.Probes.optimal

-- Audit/Arbitrary/Refinement/PolicyMap.lean
#print axioms Audit.Arbitrary.Refinement.normal
#print axioms Audit.Arbitrary.Refinement.plan_spec
#print axioms Audit.Arbitrary.Refinement.Plan.permits
#print axioms Audit.Arbitrary.Refinement.Plan.one
#print axioms Audit.Arbitrary.Refinement.plan_ext
#print axioms Audit.Arbitrary.Refinement.plan_eq_iff
#print axioms Audit.Arbitrary.Refinement.record_least
#print axioms Audit.Arbitrary.Refinement.forced
#print axioms Audit.Arbitrary.Refinement.identity_maps
#print axioms Audit.Arbitrary.Refinement.all_maps
#print axioms Audit.Arbitrary.Refinement.change_record
#print axioms Audit.Arbitrary.Refinement.coherent
#print axioms Audit.Arbitrary.Refinement.plain_plan
#print axioms Audit.Arbitrary.Refinement.atomic_plan
#print axioms Audit.Arbitrary.Refinement.cover_iff

-- Audit/Arbitrary/Refinement/Realizers.lean
#print axioms Audit.Arbitrary.Refinement.plain_shape
#print axioms Audit.Arbitrary.Refinement.atomic_shape
#print axioms Audit.Arbitrary.Refinement.plain_guard
#print axioms Audit.Arbitrary.Refinement.demanded
#print axioms Audit.Arbitrary.Refinement.modal_rows
#print axioms Audit.Arbitrary.Refinement.rows_substitution
#print axioms Audit.Arbitrary.Refinement.rows_demand
#print axioms Audit.Arbitrary.Refinement.rows_outputs
#print axioms Audit.Arbitrary.Refinement.rows_live
#print axioms Audit.Arbitrary.Refinement.rows_safe
#print axioms Audit.Arbitrary.Refinement.rows_plan
#print axioms Audit.Arbitrary.Refinement.safe_of_regular
#print axioms Audit.Arbitrary.Refinement.plain_exact
#print axioms Audit.Arbitrary.Refinement.atomic_regular_exact
#print axioms Audit.Arbitrary.Refinement.quiet_plain

-- Audit/Arbitrary/Refinement/Regularity.lean
#print axioms Audit.Arbitrary.Refinement.restrict_letters
#print axioms Audit.Arbitrary.Refinement.restrict_nonexplosive
#print axioms Audit.Arbitrary.Refinement.restrict_closed
#print axioms Audit.Arbitrary.Refinement.restrict_admits
#print axioms Audit.Arbitrary.Refinement.restrict_plan
#print axioms Audit.Arbitrary.Refinement.restrict_outputs
#print axioms Audit.Arbitrary.Refinement.atomic_exact
#print axioms Audit.Arbitrary.Refinement.answers_iff
#print axioms Audit.Arbitrary.Refinement.quiet_iff
#print axioms Audit.Arbitrary.Refinement.upperOnly_atomic
#print axioms Audit.Arbitrary.Refinement.regularity_gap

-- Audit/Arbitrary/Refinement/Codes.lean
#print axioms Audit.Arbitrary.Refinement.Code.normal
#print axioms Audit.Arbitrary.Refinement.truthBit_spec
#print axioms Audit.Arbitrary.Refinement.truthBit_bool
#print axioms Audit.Arbitrary.Refinement.encode_decode
#print axioms Audit.Arbitrary.Refinement.decode_encode
#print axioms Audit.Arbitrary.Refinement.code_ext
#print axioms Audit.Arbitrary.Refinement.encodable
#print axioms Audit.Arbitrary.Refinement.mem_options₂
#print axioms Audit.Arbitrary.Refinement.mem_options₃
#print axioms Audit.Arbitrary.Refinement.mem_options₄
#print axioms Audit.Arbitrary.Refinement.complete
#print axioms Audit.Arbitrary.Refinement.code_nodup
#print axioms Audit.Arbitrary.Refinement.code_count

-- Audit/Arbitrary/Refinement/Filters.lean
#print axioms Audit.Arbitrary.Refinement.imp_spec
#print axioms Audit.Arbitrary.Refinement.scenarios
#print axioms Audit.Arbitrary.Refinement.letters
#print axioms Audit.Arbitrary.Refinement.names
#print axioms Audit.Arbitrary.Refinement.maps
#print axioms Audit.Arbitrary.Refinement.entry_spec
#print axioms Audit.Arbitrary.Refinement.coverage_spec
#print axioms Audit.Arbitrary.Refinement.coherent_spec
#print axioms Audit.Arbitrary.Refinement.plain_spec
#print axioms Audit.Arbitrary.Refinement.atomic_spec
#print axioms Audit.Arbitrary.Refinement.demand_spec
#print axioms Audit.Arbitrary.Refinement.guard_spec
#print axioms Audit.Arbitrary.Refinement.in_plain
#print axioms Audit.Arbitrary.Refinement.in_atomic
#print axioms Audit.Arbitrary.Refinement.plain_answers
#print axioms Audit.Arbitrary.Refinement.plain_complete
#print axioms Audit.Arbitrary.Refinement.plain_joint
#print axioms Audit.Arbitrary.Refinement.atomic_joint
#print axioms Audit.Arbitrary.Refinement.regular_joint
#print axioms Audit.Arbitrary.Refinement.unique_codes

-- Audit/Arbitrary/Refinement/Counts.lean
#print axioms Audit.Arbitrary.Refinement.policy_counts
#print axioms Audit.Arbitrary.Refinement.policy_by_output
#print axioms Audit.Arbitrary.Refinement.joint_counts

-- Audit/Arbitrary/Refinement/Questions.lean
#print axioms Audit.Arbitrary.Refinement.answer_spec
#print axioms Audit.Arbitrary.Refinement.pack_entry
#print axioms Audit.Arbitrary.Refinement.pack_spec
#print axioms Audit.Arbitrary.Refinement.mem_masks
#print axioms Audit.Arbitrary.Refinement.mem_questions
#print axioms Audit.Arbitrary.Refinement.sizes
#print axioms Audit.Arbitrary.Refinement.Identifies.restrict
#print axioms Audit.Arbitrary.Refinement.within_yes
#print axioms Audit.Arbitrary.Refinement.within_no
#print axioms Audit.Arbitrary.Refinement.leaf_bound
#print axioms Audit.Arbitrary.Refinement.capacity

-- Audit/Arbitrary/Refinement/Lower.lean
#print axioms Audit.Arbitrary.Refinement.obstructed_spec
#print axioms Audit.Arbitrary.Refinement.first_split
#print axioms Audit.Arbitrary.Refinement.Identifies.pad
#print axioms Audit.Arbitrary.Refinement.sharp_first
#print axioms Audit.Arbitrary.Refinement.unbalanced
#print axioms Audit.Arbitrary.Refinement.nine_impossible
#print axioms Audit.Arbitrary.Refinement.adaptive_lower

-- Audit/Arbitrary/Refinement/Search.lean
#print axioms Audit.Arbitrary.Refinement.singleton_tree
#print axioms Audit.Arbitrary.Refinement.succeeds_sound
#print axioms Audit.Arbitrary.Refinement.first_choice
#print axioms Audit.Arbitrary.Refinement.greedy_ten
#print axioms Audit.Arbitrary.Refinement.ten_suffice
#print axioms Audit.Arbitrary.Refinement.adaptive_iff

-- Audit/Arbitrary/Refinement/Panel.lean
#print axioms Audit.Arbitrary.Refinement.fixed_upper
#print axioms Audit.Arbitrary.Refinement.only_hit
#print axioms Audit.Arbitrary.Refinement.fixed_lower
#print axioms Audit.Arbitrary.Refinement.adaptive_upper
#print axioms Audit.Arbitrary.Refinement.adaptive_size

-- Audit/Arbitrary/Refinement/Letters.lean
#print axioms Audit.Arbitrary.Refinement.letter_sub
#print axioms Audit.Arbitrary.Refinement.letter_codes
#print axioms Audit.Arbitrary.Refinement.letter_all
#print axioms Audit.Arbitrary.Refinement.letter_quiet_iff
#print axioms Audit.Arbitrary.Refinement.letter_certificate
#print axioms Audit.Arbitrary.Refinement.letter_fixed
#print axioms Audit.Arbitrary.Refinement.letter_adaptive

-- Audit/Arbitrary/Refinement/ModalLimits.lean
#print axioms Audit.Arbitrary.Refinement.omission
#print axioms Audit.Arbitrary.Refinement.interpolates
#print axioms Audit.Arbitrary.Refinement.splits
#print axioms Audit.Arbitrary.Refinement.joins
#print axioms Audit.Arbitrary.Refinement.modal_necessary

-- Audit/Arbitrary/Refinement/ModalModels.lean
#print axioms Audit.Arbitrary.Refinement.family_stable
#print axioms Audit.Arbitrary.Refinement.logic_system
#print axioms Audit.Arbitrary.Refinement.witness_component
#print axioms Audit.Arbitrary.Refinement.witness_covers
#print axioms Audit.Arbitrary.Refinement.witness_admits
#print axioms Audit.Arbitrary.Refinement.candidate_of_cover
#print axioms Audit.Arbitrary.Refinement.forced_pos
#print axioms Audit.Arbitrary.Refinement.forced_neg
#print axioms Audit.Arbitrary.Refinement.model_plan

-- Audit/Arbitrary/Refinement/ModalClassification.lean
#print axioms Audit.Arbitrary.Refinement.some_name
#print axioms Audit.Arbitrary.Refinement.some_letter
#print axioms Audit.Arbitrary.Refinement.minus
#print axioms Audit.Arbitrary.Refinement.matches_bit
#print axioms Audit.Arbitrary.Refinement.table_bit
#print axioms Audit.Arbitrary.Refinement.clean_spec
#print axioms Audit.Arbitrary.Refinement.edge_spec
#print axioms Audit.Arbitrary.Refinement.candidate_spec
#print axioms Audit.Arbitrary.Refinement.forced_spec
#print axioms Audit.Arbitrary.Refinement.adequate_spec
#print axioms Audit.Arbitrary.Refinement.in_modal
#print axioms Audit.Arbitrary.Refinement.modal_certificate
#print axioms Audit.Arbitrary.Refinement.modal_adequate
#print axioms Audit.Arbitrary.Refinement.modal_exact
#print axioms Audit.Arbitrary.Refinement.modal_membership
#print axioms Audit.Arbitrary.Refinement.modal_distinct
#print axioms Audit.Arbitrary.Refinement.independent

-- Audit/Arbitrary/Refinement/ModalJoint.lean
#print axioms Audit.Arbitrary.Refinement.clean_iff
#print axioms Audit.Arbitrary.Refinement.modal_bounds
#print axioms Audit.Arbitrary.Refinement.output_arrows
#print axioms Audit.Arbitrary.Refinement.model_demands
#print axioms Audit.Arbitrary.Refinement.silence_plan
#print axioms Audit.Arbitrary.Refinement.no_reading_case
#print axioms Audit.Arbitrary.Refinement.modal_joint_iff
#print axioms Audit.Arbitrary.Refinement.modal_joint
#print axioms Audit.Arbitrary.Refinement.modal_unique
#print axioms Audit.Arbitrary.Refinement.modal_by_output
#print axioms Audit.Arbitrary.Refinement.modal_joint_count

-- Audit/Arbitrary/Refinement/Projection.lean
#print axioms Audit.Arbitrary.Refinement.coarse_get
#print axioms Audit.Arbitrary.Refinement.coarse_live
#print axioms Audit.Arbitrary.Refinement.coarse_clean
#print axioms Audit.Arbitrary.Refinement.coarse_spectra
#print axioms Audit.Arbitrary.Refinement.coarse_unique
#print axioms Audit.Arbitrary.Refinement.forget_plain
#print axioms Audit.Arbitrary.Refinement.forget_letters
#print axioms Audit.Arbitrary.Refinement.forget_modal
#print axioms Audit.Arbitrary.Refinement.regular_preimages
#print axioms Audit.Arbitrary.Refinement.forget_regular

-- Audit/Arbitrary/Refinement/ModalTests.lean
#print axioms Audit.Arbitrary.Refinement.modal_sub
#print axioms Audit.Arbitrary.Refinement.modal_codes
#print axioms Audit.Arbitrary.Refinement.modal_all
#print axioms Audit.Arbitrary.Refinement.modal_quiet_iff
#print axioms Audit.Arbitrary.Refinement.modal_test_certificate
#print axioms Audit.Arbitrary.Refinement.modal_fixed
#print axioms Audit.Arbitrary.Refinement.modal_adaptive

-- Audit/Arbitrary/Refinement/TwoConclusions.lean
#print axioms Audit.Arbitrary.Refinement.cut_one
#print axioms Audit.Arbitrary.Refinement.instantiate
#print axioms Audit.Arbitrary.Refinement.positive_schema
#print axioms Audit.Arbitrary.Refinement.paper_guard
#print axioms Audit.Arbitrary.Refinement.each_iff_goal
#print axioms Audit.Arbitrary.Refinement.objection_guard
#print axioms Audit.Arbitrary.Refinement.second_objection_iff
#print axioms Audit.Arbitrary.Refinement.second_objection_forces
#print axioms Audit.Arbitrary.Refinement.first_assertion_test
#print axioms Audit.Arbitrary.Refinement.first_objection_test
#print axioms Audit.Arbitrary.Refinement.fresh_test
#print axioms Audit.Arbitrary.Refinement.universal_test
#print axioms Audit.Arbitrary.Refinement.universal_sees
#print axioms Audit.Arbitrary.Refinement.excludes_opposed

-- Audit/Arbitrary/Refinement/NamedTriviality.lean
#print axioms Audit.Arbitrary.Refinement.isolated_eval
#print axioms Audit.Arbitrary.Refinement.islands_stable
#print axioms Audit.Arbitrary.Refinement.shore_model
#print axioms Audit.Arbitrary.Refinement.shore_context
#print axioms Audit.Arbitrary.Refinement.island_system
#print axioms Audit.Arbitrary.Refinement.island_second
#print axioms Audit.Arbitrary.Refinement.island_not_local
#print axioms Audit.Arbitrary.Refinement.island_not_theorem
#print axioms Audit.Arbitrary.Refinement.agreement_answers

-- Audit/Arbitrary/Refinement/FourSigns.lean
#print axioms Audit.Arbitrary.Refinement.inactive_eq
#print axioms Audit.Arbitrary.Refinement.inactive_of_source
#print axioms Audit.Arbitrary.Refinement.extra_of_second
#print axioms Audit.Arbitrary.Refinement.both_empty
#print axioms Audit.Arbitrary.Refinement.four_signs_iff
#print axioms Audit.Arbitrary.Refinement.empty_iff
#print axioms Audit.Arbitrary.Refinement.signed_spec
#print axioms Audit.Arbitrary.Refinement.signed_unique
#print axioms Audit.Arbitrary.Refinement.signed_count

-- Audit/Arbitrary/Refinement/SourceRules.lean
#print axioms Audit.Arbitrary.Refinement.source_preorder
#print axioms Audit.Arbitrary.Refinement.source_positive
#print axioms Audit.Arbitrary.Refinement.source_negative
#print axioms Audit.Arbitrary.Refinement.from_A
#print axioms Audit.Arbitrary.Refinement.from_B
#print axioms Audit.Arbitrary.Refinement.article_disputed
#print axioms Audit.Arbitrary.Refinement.barrier_disputed
#print axioms Audit.Arbitrary.Refinement.table_disputed
#print axioms Audit.Arbitrary.Refinement.unopposed_stable
#print axioms Audit.Arbitrary.Refinement.cone_model
#print axioms Audit.Arbitrary.Refinement.transport_formula
#print axioms Audit.Arbitrary.Refinement.trim_system
#print axioms Audit.Arbitrary.Refinement.trim_modal
#print axioms Audit.Arbitrary.Refinement.trim_source
#print axioms Audit.Arbitrary.Refinement.trim_disputed
#print axioms Audit.Arbitrary.Refinement.trim_admits
#print axioms Audit.Arbitrary.Refinement.trim_plan
#print axioms Audit.Arbitrary.Refinement.selection_iff
#print axioms Audit.Arbitrary.Refinement.selection_goal
#print axioms Audit.Arbitrary.Refinement.source_realization
#print axioms Audit.Arbitrary.Refinement.remove_all_sources

-- Audit/Arbitrary/Refinement/Selection.lean
#print axioms Audit.Arbitrary.Refinement.Record.exactSigns
#print axioms Audit.Arbitrary.Refinement.record_iff
#print axioms Audit.Arbitrary.Refinement.Record.trimmed
#print axioms Audit.Arbitrary.Refinement.Record.sources
#print axioms Audit.Arbitrary.Refinement.shared_source
#print axioms Audit.Arbitrary.Refinement.island_source
#print axioms Audit.Arbitrary.Refinement.unrestricted_source
#print axioms Audit.Arbitrary.Refinement.live_choice
#print axioms Audit.Arbitrary.Refinement.selectable_live
#print axioms Audit.Arbitrary.Refinement.selectable_inactive
#print axioms Audit.Arbitrary.Refinement.selectable_iff
#print axioms Audit.Arbitrary.Refinement.toZero_preorder
#print axioms Audit.Arbitrary.Refinement.selects_toZero
#print axioms Audit.Arbitrary.Refinement.independent_selection
#print axioms Audit.Arbitrary.Refinement.source_profiles
#print axioms Audit.Arbitrary.Refinement.source_spec
#print axioms Audit.Arbitrary.Refinement.source_unique
#print axioms Audit.Arbitrary.Refinement.source_count

-- Otras declaraciones de teorema con ubicación propia en Lean

-- Audit/Arbitrary/Refinement/Selection.lean
#print axioms Audit.Arbitrary.Refinement.Record.system
#print axioms Audit.Arbitrary.Refinement.Record.modal
#print axioms Audit.Arbitrary.Refinement.Record.policy
#print axioms Audit.Arbitrary.Refinement.Record.positive
#print axioms Audit.Arbitrary.Refinement.Record.negative
#print axioms Audit.Arbitrary.Refinement.Record.second

-- Audit/Arbitrary/Observation/Terms.lean
#print axioms Audit.Arbitrary.Observation.view_of_closed
#print axioms Audit.Arbitrary.Observation.direct_sound
#print axioms Audit.Arbitrary.Observation.projects_view
#print axioms Audit.Arbitrary.Observation.lift_inputs
#print axioms Audit.Arbitrary.Observation.finite_visible
#print axioms Audit.Arbitrary.Observation.views_admissible
#print axioms Audit.Arbitrary.Observation.satisfies_all
#print axioms Audit.Arbitrary.Observation.regular_direct
#print axioms Audit.Arbitrary.Observation.interpret_literal
#print axioms Audit.Arbitrary.Observation.projects_rows
#print axioms Audit.Arbitrary.Observation.views_policies

-- Audit/Arbitrary/Observation/OneMarker.lean
#print axioms Audit.Arbitrary.Observation.marked_term
#print axioms Audit.Arbitrary.Observation.erase_some
#print axioms Audit.Arbitrary.Observation.no_marker
#print axioms Audit.Arbitrary.Observation.marked_direct
#print axioms Audit.Arbitrary.Observation.mark_rule
#print axioms Audit.Arbitrary.Observation.marked_closed
#print axioms Audit.Arbitrary.Observation.marked_views
#print axioms Audit.Arbitrary.Observation.marked_nonexplosive
#print axioms Audit.Arbitrary.Observation.full_representation
#print axioms Audit.Arbitrary.Observation.compress

-- Audit/Arbitrary/Observation/NoMarker.lean
#print axioms Audit.Arbitrary.Observation.bare_term
#print axioms Audit.Arbitrary.Observation.bare_direct
#print axioms Audit.Arbitrary.Observation.bare_views
#print axioms Audit.Arbitrary.Observation.bare_complete
#print axioms Audit.Arbitrary.Observation.bare_regular
#print axioms Audit.Arbitrary.Observation.regular_representation
#print axioms Audit.Arbitrary.Observation.visible_failure
#print axioms Audit.Arbitrary.Observation.failure_of_sound
#print axioms Audit.Arbitrary.Observation.failure_iff
#print axioms Audit.Arbitrary.Observation.regular_compress
#print axioms Audit.Arbitrary.Observation.hidden_needed
#print axioms Audit.Arbitrary.Observation.anchored_admissible
#print axioms Audit.Arbitrary.Observation.empty_projected
#print axioms Audit.Arbitrary.Observation.one_is_sharp

-- Audit/Arbitrary/Observation/Reports.lean
#print axioms Audit.Arbitrary.Observation.direct_pair
#print axioms Audit.Arbitrary.Observation.pair_sound
#print axioms Audit.Arbitrary.Observation.disputed_separation
#print axioms Audit.Arbitrary.Observation.Separates.failure
#print axioms Audit.Arbitrary.Observation.Separates.excludes
#print axioms Audit.Arbitrary.Observation.report_completion
#print axioms Audit.Arbitrary.Observation.direct_range
#print axioms Audit.Arbitrary.Observation.reports_regular_iff

-- Audit/Arbitrary/Observation/Identities.lean
#print axioms Audit.Arbitrary.Observation.views_respect
#print axioms Audit.Arbitrary.Observation.covered_views
#print axioms Audit.Arbitrary.Observation.covered_failure
#print axioms Audit.Arbitrary.Observation.Position.compose
#print axioms Audit.Arbitrary.Observation.Position.equal
#print axioms Audit.Arbitrary.Observation.Alias.here
#print axioms Audit.Arbitrary.Observation.Alias.symm
#print axioms Audit.Arbitrary.Observation.Alias.trans
#print axioms Audit.Arbitrary.Observation.Alias.inside
#print axioms Audit.Arbitrary.Observation.Alias.conj
#print axioms Audit.Arbitrary.Observation.kernel_alias

-- Audit/Arbitrary/Observation/Quotient.lean
#print axioms Audit.Arbitrary.Observation.covered_generated
#print axioms Audit.Arbitrary.Observation.same_image
#print axioms Audit.Arbitrary.Observation.replace_premises
#print axioms Audit.Arbitrary.Observation.factor_interpret
#print axioms Audit.Arbitrary.Observation.factor_covered
#print axioms Audit.Arbitrary.Observation.factor_direct
#print axioms Audit.Arbitrary.Observation.factor_kernel
#print axioms Audit.Arbitrary.Observation.factor_views
#print axioms Audit.Arbitrary.Observation.largest_kernel
#print axioms Audit.Arbitrary.Observation.zero_iff
#print axioms Audit.Arbitrary.Observation.zero_nonexplosive_iff
#print axioms Audit.Arbitrary.Observation.minimum_hidden

-- Audit/Arbitrary/Observation/Reduction.lean
#print axioms Audit.Arbitrary.Observation.commutes_iff
#print axioms Audit.Arbitrary.Observation.Commutes.onto
#print axioms Audit.Arbitrary.Observation.Commutes.unique
#print axioms Audit.Arbitrary.Observation.Commutes.sequents
#print axioms Audit.Arbitrary.Observation.Commutes.closed
#print axioms Audit.Arbitrary.Observation.Commutes.readings
#print axioms Audit.Arbitrary.Observation.Onto.inj
#print axioms Audit.Arbitrary.Observation.comparison_map
#print axioms Audit.Arbitrary.Observation.minimal_factor

-- Audit/Arbitrary/Observation/Replacement.lean
#print axioms Audit.Arbitrary.Observation.agreement_of_views
#print axioms Audit.Arbitrary.Observation.consequence_alias
#print axioms Audit.Arbitrary.Observation.regular_alias
#print axioms Audit.Arbitrary.Observation.regular_generated
#print axioms Audit.Arbitrary.Observation.regular_image
#print axioms Audit.Arbitrary.Observation.merged_covered
#print axioms Audit.Arbitrary.Observation.quotient_matters

-- Audit/Arbitrary/Observation/Names.lean
#print axioms Audit.Arbitrary.Observation.down
#print axioms Audit.Arbitrary.Observation.at_any
#print axioms Audit.Arbitrary.Observation.place_name
#print axioms Audit.Arbitrary.Observation.position_transfer
#print axioms Audit.Arbitrary.Observation.directional_iff
#print axioms Audit.Arbitrary.Observation.name_alias
#print axioms Audit.Arbitrary.Observation.equality_in_factor
#print axioms Audit.Arbitrary.Observation.choose_vs_identify
#print axioms Audit.Arbitrary.Observation.source_of_exact
#print axioms Audit.Arbitrary.Observation.inbox_sources
#print axioms Audit.Arbitrary.Observation.identified_sources
#print axioms Audit.Arbitrary.Observation.two_calculi
#print axioms Audit.Arbitrary.Observation.exchanged_reading

-- Audit/Arbitrary/Observation/Networks.lean
#print axioms Audit.Arbitrary.Observation.source_shared
#print axioms Audit.Arbitrary.Observation.backward_objection
#print axioms Audit.Arbitrary.Observation.network_bound
#print axioms Audit.Arbitrary.Observation.oneWay_fails
#print axioms Audit.Arbitrary.Observation.maximum_idle
#print axioms Audit.Arbitrary.Observation.maximum_reports
#print axioms Audit.Arbitrary.Observation.network_of_maximum
#print axioms Audit.Arbitrary.Observation.network_reports

-- Audit/Arbitrary/Observation/Backward.lean
#print axioms Audit.Arbitrary.Observation.check_signs
#print axioms Audit.Arbitrary.Observation.backward_clear
#print axioms Audit.Arbitrary.Observation.network_limit

-- Audit/Arbitrary/Observation/SilentNetworks.lean
#print axioms Audit.Arbitrary.Observation.gap_model
#print axioms Audit.Arbitrary.Observation.gap_structural
#print axioms Audit.Arbitrary.Observation.gap_plan
#print axioms Audit.Arbitrary.Observation.no_edge_outward
#print axioms Audit.Arbitrary.Observation.gap_optimal
#print axioms Audit.Arbitrary.Observation.outward_preorder
#print axioms Audit.Arbitrary.Observation.limit_outward
#print axioms Audit.Arbitrary.Observation.outward_live
#print axioms Audit.Arbitrary.Observation.outward_policy
#print axioms Audit.Arbitrary.Observation.low_model
#print axioms Audit.Arbitrary.Observation.low_context
#print axioms Audit.Arbitrary.Observation.outward_optimal
#print axioms Audit.Arbitrary.Observation.optimal_exists
#print axioms Audit.Arbitrary.Observation.maximum_network
#print axioms Audit.Arbitrary.Observation.network_iff
#print axioms Audit.Arbitrary.Observation.common_theory

-- Audit/Arbitrary/Observation/FiniteNetworks.lean
#print axioms Audit.Arbitrary.Observation.Links.unique
#print axioms Audit.Arbitrary.Observation.edges_code
#print axioms Audit.Arbitrary.Observation.represent_edges
#print axioms Audit.Arbitrary.Observation.all_combinations
#print axioms Audit.Arbitrary.Observation.preorders_spec
#print axioms Audit.Arbitrary.Observation.preorder_census
#print axioms Audit.Arbitrary.Observation.clear_bit
#print axioms Audit.Arbitrary.Observation.limit_bit
#print axioms Audit.Arbitrary.Observation.permitted_spec
#print axioms Audit.Arbitrary.Observation.networks_unique
#print axioms Audit.Arbitrary.Observation.network_spec
#print axioms Audit.Arbitrary.Observation.network_covered
#print axioms Audit.Arbitrary.Observation.network_census
#print axioms Audit.Arbitrary.Observation.network_count
#print axioms Audit.Arbitrary.Observation.attributes_iff
#print axioms Audit.Arbitrary.Observation.profiles_iff
#print axioms Audit.Arbitrary.Observation.unique_encoding
#print axioms Audit.Arbitrary.Observation.swap_bits
#print axioms Audit.Arbitrary.Observation.live_profile
#print axioms Audit.Arbitrary.Observation.incompatible_exchanges
#print axioms Audit.Arbitrary.Observation.exact_export

-- Audit/Arbitrary/Extension/Patterns.lean
#print axioms Audit.Arbitrary.Extension.fill_eval
#print axioms Audit.Arbitrary.Extension.replace_eval
#print axioms Audit.Arbitrary.Extension.read_eval
#print axioms Audit.Arbitrary.Extension.valid_iff
#print axioms Audit.Arbitrary.Extension.direct_formula
#print axioms Audit.Arbitrary.Extension.necessary

-- Otras declaraciones de teorema con ubicación propia en Lean

-- Audit/Arbitrary/Extension/Patterns.lean
#print axioms Audit.Arbitrary.Extension.Criterion.base
#print axioms Audit.Arbitrary.Extension.Criterion.cut
#print axioms Audit.Arbitrary.Extension.Criterion.uniform

-- Audit/Arbitrary/Extension/Retraction.lean
#print axioms Audit.Arbitrary.Extension.localize_formula
#print axioms Audit.Arbitrary.Extension.localize_subst
#print axioms Audit.Arbitrary.Extension.diagonal_box
#print axioms Audit.Arbitrary.Extension.diagonal_dia
#print axioms Audit.Arbitrary.Extension.localize_eval
#print axioms Audit.Arbitrary.Extension.localize_base

-- Audit/Arbitrary/Extension/ModalLift.lean
#print axioms Audit.Arbitrary.Extension.Criterion.member
#print axioms Audit.Arbitrary.Extension.names_tarski
#print axioms Audit.Arbitrary.Extension.names_substitution
#print axioms Audit.Arbitrary.Extension.isolated_stable
#print axioms Audit.Arbitrary.Extension.lifted_modal
#print axioms Audit.Arbitrary.Extension.lift_system
#print axioms Audit.Arbitrary.Extension.isolated_visible
#print axioms Audit.Arbitrary.Extension.lift_exact
#print axioms Audit.Arbitrary.Extension.extension_iff

-- Audit/Arbitrary/Extension/Complete.lean
#print axioms Audit.Arbitrary.Extension.collection_ext
#print axioms Audit.Arbitrary.Extension.semantic_cut
#print axioms Audit.Arbitrary.Extension.lift_observations
#print axioms Audit.Arbitrary.Extension.match_iff
#print axioms Audit.Arbitrary.Extension.unknown_extension_iff
#print axioms Audit.Arbitrary.Extension.regular_extension
#print axioms Audit.Arbitrary.Extension.modal_retraction
#print axioms Audit.Arbitrary.Extension.reports_survive

-- Audit/Arbitrary/Extension/FiniteTables.lean
#print axioms Audit.Arbitrary.Extension.selections_length
#print axioms Audit.Arbitrary.Extension.select_predicate
#print axioms Audit.Arbitrary.Extension.listed_predicates
#print axioms Audit.Arbitrary.Extension.Listed.predicates
#print axioms Audit.Arbitrary.Extension.Listed.image
#print axioms Audit.Arbitrary.Extension.Listed.subtype
#print axioms Audit.Arbitrary.Extension.rows_covered
#print axioms Audit.Arbitrary.Extension.listed_rows
#print axioms Audit.Arbitrary.Extension.values_bits
#print axioms Audit.Arbitrary.Extension.dual_dual
#print axioms Audit.Arbitrary.Extension.duality
#print axioms Audit.Arbitrary.Extension.one_table
#print axioms Audit.Arbitrary.Extension.table_valid

-- Audit/Arbitrary/Extension/NormalForms.lean
#print axioms Audit.Arbitrary.Extension.table_space_finite
#print axioms Audit.Arbitrary.Extension.support_mono
#print axioms Audit.Arbitrary.Extension.constant_row
#print axioms Audit.Arbitrary.Extension.proper_support
#print axioms Audit.Arbitrary.Extension.support_join
#print axioms Audit.Arbitrary.Extension.literal_table
#print axioms Audit.Arbitrary.Extension.monomial
#print axioms Audit.Arbitrary.Extension.principal
#print axioms Audit.Arbitrary.Extension.join_principals
#print axioms Audit.Arbitrary.Extension.exact_tables
#print axioms Audit.Arbitrary.Extension.representative_spec

-- Audit/Arbitrary/Extension/FiniteQuotient.lean
#print axioms Audit.Arbitrary.Extension.same_support
#print axioms Audit.Arbitrary.Extension.signature_inside
#print axioms Audit.Arbitrary.Extension.valid_exchange
#print axioms Audit.Arbitrary.Extension.extends_alias
#print axioms Audit.Arbitrary.Extension.image_signature
#print axioms Audit.Arbitrary.Extension.table_onto
#print axioms Audit.Arbitrary.Extension.quotient_finite
#print axioms Audit.Arbitrary.Extension.modal_quotient
#print axioms Audit.Arbitrary.Extension.base_direct
#print axioms Audit.Arbitrary.Extension.base_system
#print axioms Audit.Arbitrary.Extension.base_alias
#print axioms Audit.Arbitrary.Extension.base_sharp
#print axioms Audit.Arbitrary.Extension.base_lower

-- Audit/Arbitrary/Extension/Teams.lean
#print axioms Audit.Arbitrary.Extension.respects_signature
#print axioms Audit.Arbitrary.Extension.finite_basis
#print axioms Audit.Arbitrary.Extension.theory_valid
#print axioms Audit.Arbitrary.Extension.theory_points
#print axioms Audit.Arbitrary.Extension.represented_iff
#print axioms Audit.Arbitrary.Extension.finite_theories
#print axioms Audit.Arbitrary.Extension.change_read
#print axioms Audit.Arbitrary.Extension.change_support
#print axioms Audit.Arbitrary.Extension.push_theory
#print axioms Audit.Arbitrary.Extension.models_invariant
#print axioms Audit.Arbitrary.Extension.team_criterion
#print axioms Audit.Arbitrary.Extension.criterion_models
#print axioms Audit.Arbitrary.Extension.team_extension_iff
#print axioms Audit.Arbitrary.Extension.finitely_many_visible

-- Audit/Arbitrary/Extension/Least.lean
#print axioms Audit.Arbitrary.Extension.apply_fill
#print axioms Audit.Arbitrary.Extension.change_compose
#print axioms Audit.Arbitrary.Extension.push_identity
#print axioms Audit.Arbitrary.Extension.push_compose
#print axioms Audit.Arbitrary.Extension.robust_invariant
#print axioms Audit.Arbitrary.Extension.robust_iff
#print axioms Audit.Arbitrary.Extension.generated_modal
#print axioms Audit.Arbitrary.Extension.contains_rules
#print axioms Audit.Arbitrary.Extension.generated_least
#print axioms Audit.Arbitrary.Extension.generated_iff
#print axioms Audit.Arbitrary.Extension.counterteam_iff
#print axioms Audit.Arbitrary.Extension.fits_iff
#print axioms Audit.Arbitrary.Extension.generated_idempotent
#print axioms Audit.Arbitrary.Extension.least_unique
#print axioms Audit.Arbitrary.Extension.generated_views
#print axioms Audit.Arbitrary.Extension.generated_reading
#print axioms Audit.Arbitrary.Extension.simultaneous

-- Audit/Arbitrary/Extension/PolicyConstraints.lean
#print axioms Audit.Arbitrary.Extension.of_literal_formula
#print axioms Audit.Arbitrary.Extension.policy_iff
#print axioms Audit.Arbitrary.Extension.required_teams
#print axioms Audit.Arbitrary.Extension.choose_banned
#print axioms Audit.Arbitrary.Extension.combined_iff
