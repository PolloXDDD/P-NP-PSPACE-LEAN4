import Audit

-- Generado por python3 scripts/axioms.py --write

-- Audit/Argument.lean
#print axioms Audit.Argument.different_atoms
#print axioms Audit.Argument.choose_A
#print axioms Audit.Argument.choose_B
#print axioms Audit.Argument.choose_equality
#print axioms Audit.Argument.free_ground
#print axioms Audit.Argument.coexistence
#print axioms Audit.Argument.first_step_fails
#print axioms Audit.Argument.conclusion_fails
#print axioms Audit.Argument.joint_conclusion_fails
#print axioms Audit.Argument.equivalence_fails
#print axioms Audit.Argument.material_equivalence_fails
#print axioms Audit.Argument.even_with_contradiction
#print axioms Audit.Argument.no_negative_transfer

-- Audit/Article.lean
#print axioms Audit.Article.equality_spec
#print axioms Audit.Article.separation_spec
#print axioms Audit.Article.distinct_oracles
#print axioms Audit.Article.concrete_B
#print axioms Audit.Article.no_B_equality
#print axioms Audit.Article.barrier_spec
#print axioms Audit.Article.premises_spec
#print axioms Audit.Article.conclusion_spec
#print axioms Audit.Article.conclusion_chain
#print axioms Audit.Article.independent_results
#print axioms Audit.Article.hardness_direction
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

-- Audit/LP.lean
#print axioms Audit.LP.Value.supports
#print axioms Audit.LP.Value.flip_supports
#print axioms Audit.LP.Value.meet_supports
#print axioms Audit.LP.Value.join_supports
#print axioms Audit.LP.Value.double_flip
#print axioms Audit.LP.models_nil
#print axioms Audit.LP.models_cons
#print axioms Audit.LP.holds_neg
#print axioms Audit.LP.holds_conj
#print axioms Audit.LP.holds_disj
#print axioms Audit.LP.holds_both
#print axioms Audit.LP.equivalent_iff
#print axioms Audit.LP.project_left
#print axioms Audit.LP.classical_embedding
#print axioms Audit.LP.classical_holds
#print axioms Audit.LP.entails_classically
#print axioms Audit.LP.non_explosion
#print axioms Audit.LP.material_detachment_fails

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

-- Audit/Reduction.lean
#print axioms Audit.Machine.execute_endQuery
#print axioms Audit.Machine.step_endQuery
#print axioms Audit.Machine.run_endQuery
#print axioms Audit.Machine.det_endQuery
#print axioms Audit.Machine.transducer_query
#print axioms Audit.Machine.reduction_in_P
#print axioms Audit.Machine.hard_lower
#print axioms Audit.Machine.complete_lower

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
