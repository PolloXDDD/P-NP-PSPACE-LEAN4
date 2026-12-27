# Alcance y dependencias de las pruebas

[Índice](Indice.md) · [Auditoría](Auditoria.md) · [Derivación](Derivacion.md) · [Verificación](Verificacion.md)

Lean extrajo 2342 firmas y examinó 7980 declaraciones locales. En 1307 firmas no hay argumentos externos de tipo proposición. Un teorema sin argumentos puede expresar una equivalencia o contener condiciones dentro de una conjunción. Su alcance lo determina el tipo completo.

El inventario incluye 2312 enunciados declarados con `theorem` o `lemma`, 29 proyecciones de campos de prueba y el [resultado local de `unary_change`](firmas/Complementos.md#auditreductionunary_changezero_unary_false). Lean identifica las declaraciones por sus ubicaciones propias, antes de leer las consultas. Las otras 2754 constantes de teorema carecen de ubicación propia. Se revisan junto con las definiciones en el control global de axiomas.

## Cómo leer las fichas

- **Parámetros externos** cuenta los argumentos, explícitos e implícitos, obtenidos al recorrer los productos dependientes iniciales del tipo con `forallTelescope`. Incluye los antecedentes de flechas en esa posición. Se excluyen los niveles de universo.
- **De prueba** cuenta los argumentos anteriores cuyo tipo es una proposición, según `Meta.isProp`. No descompone fórmulas internas ni las hipótesis de una estructura.
- **Citas directas** enumera los teoremas con nombre de este inventario que aparecen en el cuerpo elaborado. Las definiciones y los auxiliares generados no son citas directas a los teoremas que puedan usar internamente.
- **Cierre** sigue las constantes locales del tipo y del cuerpo mediante `ConstantInfo.getUsedConstantsAsSet`, incluidas las referencias estructurales de inductivos y recursores. Se cuenta una vez cada teorema alcanzado y se excluye el propio resultado. La ausencia de una referencia describe esta prueba concreta, sin afirmar independencia semántica o necesidad de todas las referencias presentes.
- Los axiomas estándar se comprueban por separado mediante [`#print axioms`](axiomas.txt) y [`collectAxioms`](../scripts/Check.lean). El recorrido local no incluye la biblioteca estándar.

## Controles de separación

[Scope.lean](../scripts/Scope.lean) extrae los datos del entorno del kernel. [scope.py](../scripts/scope.py) exige que los resultados principales listados abajo no acepten argumentos externos. Para el bloque de lógica, rechaza cualquier ruta local hacia los espacios de nombres `Machine`, `Separation`, `QBF`, `Article` y `Results` de `Audit`. Para el bloque de máquinas, rechaza cualquier ruta hacia `Audit.Modal.Formula`. También exige rutas conocidas, entre ellas la de la derivación explícita al árbol y a la completitud de los informes. Estos controles se ejecutan en `scripts/verify.sh`.

La columna **fórmulas** detecta `Audit.Modal.Formula`. **Pᴼ** detecta `Audit.Machine.PWith`. **A** y **B** detectan las definiciones concretas `Audit.QBF.A` y `Audit.Separation.B`. Un nombre de mundo en una fórmula no identifica por sí mismo un oráculo concreto. La presencia de una definición no implica la verdad del enunciado definido.

### Resultados principales

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`Reduction.main_reduction`](firmas/Reduction.md#auditreductionmain_reduction) | 0 | 495 | Sí | Sí | Sí | Sí |
| [`Reduction.reports_with_sources`](firmas/Reduction.md#auditreductionreports_with_sources) | 0 | 501 | Sí | Sí | Sí | Sí |
| [`Reduction.explicit_report`](firmas/Reduction.md#auditreductionexplicit_report) | 0 | 489 | Sí | Sí | Sí | Sí |
| [`Reduction.equivalence_audit`](firmas/Reduction.md#auditreductionequivalence_audit) | 0 | 557 | Sí | Sí | Sí | Sí |
| [`Reduction.absence_audit`](firmas/Reduction.md#auditreductionabsence_audit) | 0 | 520 | Sí | Sí | Sí | Sí |
| [`Reduction.simulation_audit`](firmas/Reduction.md#auditreductionsimulation_audit) | 0 | 533 | — | Sí | Sí | Sí |
| [`Reduction.erasure_tasks`](firmas/Reduction.md#auditreductionerasure_tasks) | 0 | 540 | Sí | Sí | Sí | Sí |
| [`Reduction.positive_controls`](firmas/Reduction.md#auditreductionpositive_controls) | 0 | 354 | — | Sí | — | — |
| [`Reduction.Identification.audit`](firmas/Reduction.md#auditreductionidentificationaudit) | 0 | 517 | Sí | Sí | Sí | Sí |
| [`Verdict.modal_audit`](firmas/General.md#auditverdictmodal_audit) | 0 | 535 | Sí | Sí | Sí | Sí |
| [`Verdict.relativized_results`](firmas/General.md#auditverdictrelativized_results) | 0 | 456 | — | Sí | Sí | Sí |
| [`Verdict.open_obligations`](firmas/General.md#auditverdictopen_obligations) | 0 | 436 | — | Sí | Sí | — |

### Lógica objeto

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`Modal.non_explosion`](firmas/Modal.md#auditmodalnon_explosion) | 0 | 3 | Sí | — | — | — |
| [`Modal.adequacy`](firmas/Logic.md#auditmodaladequacy) | 0 | 30 | Sí | — | — | — |
| [`Modal.Reports.adequacy`](firmas/Logic.md#auditmodalreportsadequacy) | 0 | 36 | Sí | — | — | — |
| [`Arbitrary.finite_obstruction`](firmas/Arbitrary.md#auditarbitraryfinite_obstruction) | 0 | 8 | — | — | — | — |
| [`Arbitrary.certification_iff`](firmas/Arbitrary.md#auditarbitrarycertification_iff) | 0 | 6 | — | — | — | — |
| [`Arbitrary.joint_certification`](firmas/Arbitrary.md#auditarbitraryjoint_certification) | 0 | 9 | — | — | — | — |
| [`Arbitrary.literal_equivalence`](firmas/Arbitrary.md#auditarbitraryliteral_equivalence) | 2 | 8 | — | — | — | — |
| [`Arbitrary.representation_iff`](firmas/Arbitrary.md#auditarbitraryrepresentation_iff) | 0 | 29 | Sí | — | — | — |
| [`Arbitrary.eliminate_hidden`](firmas/Arbitrary.md#auditarbitraryeliminate_hidden) | 0 | 32 | Sí | — | — | — |
| [`Arbitrary.separation_iff`](firmas/Arbitrary.md#auditarbitraryseparation_iff) | 0 | 22 | Sí | — | — | — |
| [`Arbitrary.unrestricted_iff`](firmas/Arbitrary.md#auditarbitraryunrestricted_iff) | 0 | 41 | Sí | — | — | — |
| [`Arbitrary.atomic_iff`](firmas/Arbitrary.md#auditarbitraryatomic_iff) | 0 | 48 | Sí | — | — | — |
| [`Arbitrary.interpolate`](firmas/Arbitrary.md#auditarbitraryinterpolate) | 5 | 15 | Sí | — | — | — |
| [`Arbitrary.structural_iff`](firmas/Arbitrary.md#auditarbitrarystructural_iff) | 0 | 92 | Sí | — | — | — |
| [`Arbitrary.Patterns.counts`](firmas/Arbitrary.md#auditarbitrarypatternscounts) | 0 | 0 | — | — | — | — |
| [`Arbitrary.pin_interpolation`](firmas/Arbitrary.md#auditarbitrarypin_interpolation) | 6 | 14 | — | — | — | — |
| [`Arbitrary.Sharpness.names_iff`](firmas/Arbitrary.md#auditarbitrarysharpnessnames_iff) | 0 | 121 | Sí | — | — | — |
| [`Arbitrary.Transport.literal_path`](firmas/Arbitrary.md#auditarbitrarytransportliteral_path) | 2 | 8 | — | — | — | — |
| [`Arbitrary.Transport.literal_conservativity`](firmas/Arbitrary.md#auditarbitrarytransportliteral_conservativity) | 0 | 92 | Sí | — | — | — |
| [`Arbitrary.Transport.disjunction_separates`](firmas/Arbitrary.md#auditarbitrarytransportdisjunction_separates) | 0 | 46 | Sí | — | — | — |
| [`Arbitrary.Disjunction.exactly_two_iff`](firmas/Arbitrary.md#auditarbitrarydisjunctionexactly_two_iff) | 1 | 87 | Sí | — | — | — |
| [`Arbitrary.Requests.possible_iff`](firmas/Arbitrary.md#auditarbitraryrequestspossible_iff) | 1 | 34 | Sí | — | — | — |
| [`Arbitrary.Requests.modal_iff`](firmas/Arbitrary.md#auditarbitraryrequestsmodal_iff) | 1 | 39 | Sí | — | — | — |
| [`Arbitrary.Outputs.lower_iff`](firmas/Arbitrary.md#auditarbitraryoutputslower_iff) | 2 | 20 | Sí | — | — | — |
| [`Arbitrary.Outputs.upper_iff`](firmas/Arbitrary.md#auditarbitraryoutputsupper_iff) | 2 | 23 | Sí | — | — | — |
| [`Arbitrary.Outputs.silence_iff`](firmas/Arbitrary.md#auditarbitraryoutputssilence_iff) | 2 | 34 | Sí | — | — | — |
| [`Arbitrary.Outputs.exact_modal_iff`](firmas/Arbitrary.md#auditarbitraryoutputsexact_modal_iff) | 0 | 139 | Sí | — | — | — |
| [`Arbitrary.Outputs.exact_arbitrary_iff`](firmas/Arbitrary.md#auditarbitraryoutputsexact_arbitrary_iff) | 0 | 51 | Sí | — | — | — |
| [`Arbitrary.Outputs.exact_atomic_iff`](firmas/Arbitrary.md#auditarbitraryoutputsexact_atomic_iff) | 0 | 58 | Sí | — | — | — |
| [`Arbitrary.Refinement.plain_exact`](firmas/Refinement.md#auditarbitraryrefinementplain_exact) | 0 | 62 | Sí | — | — | — |
| [`Arbitrary.Refinement.atomic_exact`](firmas/Refinement.md#auditarbitraryrefinementatomic_exact) | 0 | 73 | Sí | — | — | — |
| [`Arbitrary.Refinement.atomic_regular_exact`](firmas/Refinement.md#auditarbitraryrefinementatomic_regular_exact) | 0 | 70 | Sí | — | — | — |
| [`Arbitrary.Refinement.regularity_gap`](firmas/Refinement.md#auditarbitraryrefinementregularity_gap) | 0 | 80 | Sí | — | — | — |
| [`Arbitrary.Refinement.quiet_iff`](firmas/Refinement.md#auditarbitraryrefinementquiet_iff) | 0 | 62 | Sí | — | — | — |
| [`Arbitrary.Refinement.plain_complete`](firmas/Refinement.md#auditarbitraryrefinementplain_complete) | 0 | 84 | Sí | — | — | — |
| [`Arbitrary.Refinement.plain_joint`](firmas/Refinement.md#auditarbitraryrefinementplain_joint) | 0 | 79 | Sí | — | — | — |
| [`Arbitrary.Refinement.atomic_joint`](firmas/Refinement.md#auditarbitraryrefinementatomic_joint) | 0 | 90 | Sí | — | — | — |
| [`Arbitrary.Refinement.regular_joint`](firmas/Refinement.md#auditarbitraryrefinementregular_joint) | 0 | 88 | Sí | — | — | — |
| [`Arbitrary.Refinement.policy_counts`](firmas/Refinement.md#auditarbitraryrefinementpolicy_counts) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Refinement.policy_by_output`](firmas/Refinement.md#auditarbitraryrefinementpolicy_by_output) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Refinement.sharp_first`](firmas/Refinement.md#auditarbitraryrefinementsharp_first) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Refinement.greedy_ten`](firmas/Refinement.md#auditarbitraryrefinementgreedy_ten) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Refinement.adaptive_iff`](firmas/Refinement.md#auditarbitraryrefinementadaptive_iff) | 0 | 111 | Sí | — | — | — |
| [`Arbitrary.Refinement.letter_quiet_iff`](firmas/Refinement.md#auditarbitraryrefinementletter_quiet_iff) | 0 | 91 | Sí | — | — | — |
| [`Arbitrary.Refinement.letter_fixed`](firmas/Refinement.md#auditarbitraryrefinementletter_fixed) | 0 | 102 | Sí | — | — | — |
| [`Arbitrary.Refinement.letter_adaptive`](firmas/Refinement.md#auditarbitraryrefinementletter_adaptive) | 0 | 112 | Sí | — | — | — |
| [`Arbitrary.Refinement.modal_necessary`](firmas/Refinement.md#auditarbitraryrefinementmodal_necessary) | 1 | 41 | Sí | — | — | — |
| [`Arbitrary.Refinement.modal_certificate`](firmas/Refinement.md#auditarbitraryrefinementmodal_certificate) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Refinement.modal_exact`](firmas/Refinement.md#auditarbitraryrefinementmodal_exact) | 0 | 120 | Sí | — | — | — |
| [`Arbitrary.Refinement.independent`](firmas/Refinement.md#auditarbitraryrefinementindependent) | 0 | 11 | — | — | — | — |
| [`Arbitrary.Refinement.modal_joint_iff`](firmas/Refinement.md#auditarbitraryrefinementmodal_joint_iff) | 0 | 163 | Sí | — | — | — |
| [`Arbitrary.Refinement.modal_joint_count`](firmas/Refinement.md#auditarbitraryrefinementmodal_joint_count) | 0 | 1 | — | — | — | — |
| [`Arbitrary.Refinement.forget_modal`](firmas/Refinement.md#auditarbitraryrefinementforget_modal) | 0 | 222 | Sí | — | — | — |
| [`Arbitrary.Refinement.modal_fixed`](firmas/Refinement.md#auditarbitraryrefinementmodal_fixed) | 0 | 175 | Sí | — | — | — |
| [`Arbitrary.Refinement.modal_adaptive`](firmas/Refinement.md#auditarbitraryrefinementmodal_adaptive) | 0 | 162 | Sí | — | — | — |
| [`Arbitrary.Refinement.paper_guard`](firmas/Refinement.md#auditarbitraryrefinementpaper_guard) | 1 | 9 | Sí | — | — | — |
| [`Arbitrary.Refinement.each_iff_goal`](firmas/Refinement.md#auditarbitraryrefinementeach_iff_goal) | 1 | 10 | Sí | — | — | — |
| [`Arbitrary.Refinement.objection_guard`](firmas/Refinement.md#auditarbitraryrefinementobjection_guard) | 1 | 7 | Sí | — | — | — |
| [`Arbitrary.Refinement.second_objection_iff`](firmas/Refinement.md#auditarbitraryrefinementsecond_objection_iff) | 1 | 8 | Sí | — | — | — |
| [`Arbitrary.Refinement.first_assertion_test`](firmas/Refinement.md#auditarbitraryrefinementfirst_assertion_test) | 1 | 14 | Sí | — | — | — |
| [`Arbitrary.Refinement.first_objection_test`](firmas/Refinement.md#auditarbitraryrefinementfirst_objection_test) | 1 | 11 | Sí | — | — | — |
| [`Arbitrary.Refinement.fresh_test`](firmas/Refinement.md#auditarbitraryrefinementfresh_test) | 1 | 12 | Sí | — | — | — |
| [`Arbitrary.Refinement.universal_test`](firmas/Refinement.md#auditarbitraryrefinementuniversal_test) | 2 | 13 | Sí | — | — | — |
| [`Arbitrary.Refinement.excludes_opposed`](firmas/Refinement.md#auditarbitraryrefinementexcludes_opposed) | 3 | 16 | Sí | — | — | — |
| [`Arbitrary.Refinement.island_system`](firmas/Refinement.md#auditarbitraryrefinementisland_system) | 0 | 12 | Sí | — | — | — |
| [`Arbitrary.Refinement.island_not_local`](firmas/Refinement.md#auditarbitraryrefinementisland_not_local) | 0 | 2 | Sí | — | — | — |
| [`Arbitrary.Refinement.island_not_theorem`](firmas/Refinement.md#auditarbitraryrefinementisland_not_theorem) | 0 | 1 | Sí | — | — | — |
| [`Arbitrary.Refinement.four_signs_iff`](firmas/Refinement.md#auditarbitraryrefinementfour_signs_iff) | 0 | 65 | Sí | — | — | — |
| [`Arbitrary.Refinement.signed_spec`](firmas/Refinement.md#auditarbitraryrefinementsigned_spec) | 0 | 191 | Sí | — | — | — |
| [`Arbitrary.Refinement.signed_count`](firmas/Refinement.md#auditarbitraryrefinementsigned_count) | 0 | 1 | — | — | — | — |
| [`Arbitrary.Refinement.source_preorder`](firmas/Refinement.md#auditarbitraryrefinementsource_preorder) | 1 | 3 | Sí | — | — | — |
| [`Arbitrary.Refinement.source_positive`](firmas/Refinement.md#auditarbitraryrefinementsource_positive) | 1 | 1 | Sí | — | — | — |
| [`Arbitrary.Refinement.source_negative`](firmas/Refinement.md#auditarbitraryrefinementsource_negative) | 1 | 5 | Sí | — | — | — |
| [`Arbitrary.Refinement.selection_iff`](firmas/Refinement.md#auditarbitraryrefinementselection_iff) | 1 | 4 | Sí | — | — | — |
| [`Arbitrary.Refinement.selection_goal`](firmas/Refinement.md#auditarbitraryrefinementselection_goal) | 1 | 8 | Sí | — | — | — |
| [`Arbitrary.Refinement.source_realization`](firmas/Refinement.md#auditarbitraryrefinementsource_realization) | 2 | 46 | Sí | — | — | — |
| [`Arbitrary.Refinement.remove_all_sources`](firmas/Refinement.md#auditarbitraryrefinementremove_all_sources) | 2 | 56 | Sí | — | — | — |
| [`Arbitrary.Refinement.selectable_iff`](firmas/Refinement.md#auditarbitraryrefinementselectable_iff) | 0 | 207 | Sí | — | — | — |
| [`Arbitrary.Refinement.independent_selection`](firmas/Refinement.md#auditarbitraryrefinementindependent_selection) | 1 | 225 | Sí | — | — | — |
| [`Arbitrary.Refinement.source_profiles`](firmas/Refinement.md#auditarbitraryrefinementsource_profiles) | 0 | 227 | Sí | — | — | — |
| [`Arbitrary.Refinement.source_spec`](firmas/Refinement.md#auditarbitraryrefinementsource_spec) | 0 | 235 | Sí | — | — | — |
| [`Arbitrary.Refinement.source_count`](firmas/Refinement.md#auditarbitraryrefinementsource_count) | 0 | 1 | — | — | — | — |
| [`Arbitrary.Observation.finite_visible`](firmas/Observation.md#auditarbitraryobservationfinite_visible) | 0 | 8 | — | — | — | — |
| [`Arbitrary.Observation.views_admissible`](firmas/Observation.md#auditarbitraryobservationviews_admissible) | 0 | 10 | — | — | — | — |
| [`Arbitrary.Observation.regular_direct`](firmas/Observation.md#auditarbitraryobservationregular_direct) | 1 | 2 | — | — | — | — |
| [`Arbitrary.Observation.views_policies`](firmas/Observation.md#auditarbitraryobservationviews_policies) | 1 | 5 | — | — | — | — |
| [`Arbitrary.Observation.full_representation`](firmas/Observation.md#auditarbitraryobservationfull_representation) | 0 | 20 | — | — | — | — |
| [`Arbitrary.Observation.compress`](firmas/Observation.md#auditarbitraryobservationcompress) | 0 | 26 | — | — | — | — |
| [`Arbitrary.Observation.regular_representation`](firmas/Observation.md#auditarbitraryobservationregular_representation) | 0 | 19 | — | — | — | — |
| [`Arbitrary.Observation.failure_iff`](firmas/Observation.md#auditarbitraryobservationfailure_iff) | 0 | 1 | — | — | — | — |
| [`Arbitrary.Observation.regular_compress`](firmas/Observation.md#auditarbitraryobservationregular_compress) | 2 | 26 | — | — | — | — |
| [`Arbitrary.Observation.hidden_needed`](firmas/Observation.md#auditarbitraryobservationhidden_needed) | 2 | 1 | — | — | — | — |
| [`Arbitrary.Observation.one_is_sharp`](firmas/Observation.md#auditarbitraryobservationone_is_sharp) | 0 | 24 | — | — | — | — |
| [`Arbitrary.Observation.disputed_separation`](firmas/Observation.md#auditarbitraryobservationdisputed_separation) | 3 | 2 | — | — | — | — |
| [`Arbitrary.Observation.report_completion`](firmas/Observation.md#auditarbitraryobservationreport_completion) | 3 | 26 | — | — | — | — |
| [`Arbitrary.Observation.direct_range`](firmas/Observation.md#auditarbitraryobservationdirect_range) | 1 | 26 | — | — | — | — |
| [`Arbitrary.Observation.reports_regular_iff`](firmas/Observation.md#auditarbitraryobservationreports_regular_iff) | 3 | 29 | — | — | — | — |
| [`Arbitrary.Observation.covered_views`](firmas/Observation.md#auditarbitraryobservationcovered_views) | 1 | 4 | — | — | — | — |
| [`Arbitrary.Observation.covered_failure`](firmas/Observation.md#auditarbitraryobservationcovered_failure) | 1 | 1 | — | — | — | — |
| [`Arbitrary.Observation.kernel_alias`](firmas/Observation.md#auditarbitraryobservationkernel_alias) | 1 | 2 | — | — | — | — |
| [`Arbitrary.Observation.factor_views`](firmas/Observation.md#auditarbitraryobservationfactor_views) | 1 | 17 | — | — | — | — |
| [`Arbitrary.Observation.largest_kernel`](firmas/Observation.md#auditarbitraryobservationlargest_kernel) | 3 | 11 | — | — | — | — |
| [`Arbitrary.Observation.zero_iff`](firmas/Observation.md#auditarbitraryobservationzero_iff) | 0 | 21 | — | — | — | — |
| [`Arbitrary.Observation.zero_nonexplosive_iff`](firmas/Observation.md#auditarbitraryobservationzero_nonexplosive_iff) | 0 | 23 | — | — | — | — |
| [`Arbitrary.Observation.minimum_hidden`](firmas/Observation.md#auditarbitraryobservationminimum_hidden) | 0 | 41 | — | — | — | — |
| [`Arbitrary.Observation.minimal_factor`](firmas/Observation.md#auditarbitraryobservationminimal_factor) | 1 | 31 | — | — | — | — |
| [`Arbitrary.Observation.regular_alias`](firmas/Observation.md#auditarbitraryobservationregular_alias) | 1 | 5 | — | — | — | — |
| [`Arbitrary.Observation.regular_image`](firmas/Observation.md#auditarbitraryobservationregular_image) | 1 | 32 | — | — | — | — |
| [`Arbitrary.Observation.quotient_matters`](firmas/Observation.md#auditarbitraryobservationquotient_matters) | 0 | 13 | — | — | — | — |
| [`Arbitrary.Observation.place_name`](firmas/Observation.md#auditarbitraryobservationplace_name) | 1 | 1 | Sí | — | — | — |
| [`Arbitrary.Observation.directional_iff`](firmas/Observation.md#auditarbitraryobservationdirectional_iff) | 1 | 10 | Sí | — | — | — |
| [`Arbitrary.Observation.name_alias`](firmas/Observation.md#auditarbitraryobservationname_alias) | 1 | 20 | Sí | — | — | — |
| [`Arbitrary.Observation.equality_in_factor`](firmas/Observation.md#auditarbitraryobservationequality_in_factor) | 1 | 27 | Sí | — | — | — |
| [`Arbitrary.Observation.choose_vs_identify`](firmas/Observation.md#auditarbitraryobservationchoose_vs_identify) | 1 | 24 | Sí | — | — | — |
| [`Arbitrary.Observation.two_calculi`](firmas/Observation.md#auditarbitraryobservationtwo_calculi) | 0 | 122 | Sí | — | — | — |
| [`Arbitrary.Observation.exchanged_reading`](firmas/Observation.md#auditarbitraryobservationexchanged_reading) | 3 | 22 | Sí | — | — | — |
| [`Arbitrary.Observation.network_reports`](firmas/Observation.md#auditarbitraryobservationnetwork_reports) | 1 | 225 | Sí | — | — | — |
| [`Arbitrary.Observation.backward_clear`](firmas/Observation.md#auditarbitraryobservationbackward_clear) | 3 | 27 | Sí | — | — | — |
| [`Arbitrary.Observation.network_limit`](firmas/Observation.md#auditarbitraryobservationnetwork_limit) | 2 | 50 | Sí | — | — | — |
| [`Arbitrary.Observation.gap_optimal`](firmas/Observation.md#auditarbitraryobservationgap_optimal) | 2 | 104 | Sí | — | — | — |
| [`Arbitrary.Observation.outward_optimal`](firmas/Observation.md#auditarbitraryobservationoutward_optimal) | 2 | 49 | Sí | — | — | — |
| [`Arbitrary.Observation.optimal_exists`](firmas/Observation.md#auditarbitraryobservationoptimal_exists) | 1 | 216 | Sí | — | — | — |
| [`Arbitrary.Observation.maximum_network`](firmas/Observation.md#auditarbitraryobservationmaximum_network) | 1 | 229 | Sí | — | — | — |
| [`Arbitrary.Observation.network_iff`](firmas/Observation.md#auditarbitraryobservationnetwork_iff) | 0 | 243 | Sí | — | — | — |
| [`Arbitrary.Observation.common_theory`](firmas/Observation.md#auditarbitraryobservationcommon_theory) | 1 | 245 | Sí | — | — | — |
| [`Arbitrary.Observation.preorder_census`](firmas/Observation.md#auditarbitraryobservationpreorder_census) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Observation.network_spec`](firmas/Observation.md#auditarbitraryobservationnetwork_spec) | 0 | 256 | Sí | — | — | — |
| [`Arbitrary.Observation.network_covered`](firmas/Observation.md#auditarbitraryobservationnetwork_covered) | 1 | 259 | Sí | — | — | — |
| [`Arbitrary.Observation.network_count`](firmas/Observation.md#auditarbitraryobservationnetwork_count) | 0 | 1 | — | — | — | — |
| [`Arbitrary.Observation.profiles_iff`](firmas/Observation.md#auditarbitraryobservationprofiles_iff) | 0 | 258 | Sí | — | — | — |
| [`Arbitrary.Observation.unique_encoding`](firmas/Observation.md#auditarbitraryobservationunique_encoding) | 2 | 4 | — | — | — | — |
| [`Arbitrary.Observation.swap_bits`](firmas/Observation.md#auditarbitraryobservationswap_bits) | 2 | 22 | Sí | — | — | — |
| [`Arbitrary.Observation.incompatible_exchanges`](firmas/Observation.md#auditarbitraryobservationincompatible_exchanges) | 5 | 23 | Sí | — | — | — |
| [`Arbitrary.Observation.exact_export`](firmas/Observation.md#auditarbitraryobservationexact_export) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Extension.fill_eval`](firmas/Extension.md#auditarbitraryextensionfill_eval) | 0 | 1 | Sí | — | — | — |
| [`Arbitrary.Extension.replace_eval`](firmas/Extension.md#auditarbitraryextensionreplace_eval) | 0 | 2 | Sí | — | — | — |
| [`Arbitrary.Extension.valid_iff`](firmas/Extension.md#auditarbitraryextensionvalid_iff) | 0 | 1 | Sí | — | — | — |
| [`Arbitrary.Extension.necessary`](firmas/Extension.md#auditarbitraryextensionnecessary) | 1 | 12 | Sí | — | — | — |
| [`Arbitrary.Extension.localize_subst`](firmas/Extension.md#auditarbitraryextensionlocalize_subst) | 0 | 0 | Sí | — | — | — |
| [`Arbitrary.Extension.localize_eval`](firmas/Extension.md#auditarbitraryextensionlocalize_eval) | 0 | 3 | Sí | — | — | — |
| [`Arbitrary.Extension.names_substitution`](firmas/Extension.md#auditarbitraryextensionnames_substitution) | 1 | 2 | Sí | — | — | — |
| [`Arbitrary.Extension.lift_system`](firmas/Extension.md#auditarbitraryextensionlift_system) | 1 | 22 | Sí | — | — | — |
| [`Arbitrary.Extension.lift_exact`](firmas/Extension.md#auditarbitraryextensionlift_exact) | 0 | 6 | Sí | — | — | — |
| [`Arbitrary.Extension.extension_iff`](firmas/Extension.md#auditarbitraryextensionextension_iff) | 0 | 38 | Sí | — | — | — |
| [`Arbitrary.Extension.match_iff`](firmas/Extension.md#auditarbitraryextensionmatch_iff) | 0 | 58 | Sí | — | — | — |
| [`Arbitrary.Extension.unknown_extension_iff`](firmas/Extension.md#auditarbitraryextensionunknown_extension_iff) | 0 | 64 | Sí | — | — | — |
| [`Arbitrary.Extension.regular_extension`](firmas/Extension.md#auditarbitraryextensionregular_extension) | 1 | 59 | Sí | — | — | — |
| [`Arbitrary.Extension.modal_retraction`](firmas/Extension.md#auditarbitraryextensionmodal_retraction) | 1 | 62 | Sí | — | — | — |
| [`Arbitrary.Extension.reports_survive`](firmas/Extension.md#auditarbitraryextensionreports_survive) | 4 | 35 | Sí | — | — | — |
| [`Arbitrary.Extension.rows_covered`](firmas/Extension.md#auditarbitraryextensionrows_covered) | 0 | 5 | — | — | — | — |
| [`Arbitrary.Extension.duality`](firmas/Extension.md#auditarbitraryextensionduality) | 0 | 1 | — | — | — | — |
| [`Arbitrary.Extension.one_table`](firmas/Extension.md#auditarbitraryextensionone_table) | 0 | 4 | — | — | — | — |
| [`Arbitrary.Extension.table_valid`](firmas/Extension.md#auditarbitraryextensiontable_valid) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Extension.proper_support`](firmas/Extension.md#auditarbitraryextensionproper_support) | 0 | 2 | — | — | — | — |
| [`Arbitrary.Extension.exact_tables`](firmas/Extension.md#auditarbitraryextensionexact_tables) | 0 | 16 | — | — | — | — |
| [`Arbitrary.Extension.table_space_finite`](firmas/Extension.md#auditarbitraryextensiontable_space_finite) | 0 | 9 | — | — | — | — |
| [`Arbitrary.Extension.valid_exchange`](firmas/Extension.md#auditarbitraryextensionvalid_exchange) | 0 | 11 | — | — | — | — |
| [`Arbitrary.Extension.quotient_finite`](firmas/Extension.md#auditarbitraryextensionquotient_finite) | 2 | 39 | — | — | — | — |
| [`Arbitrary.Extension.modal_quotient`](firmas/Extension.md#auditarbitraryextensionmodal_quotient) | 1 | 89 | Sí | — | — | — |
| [`Arbitrary.Extension.base_sharp`](firmas/Extension.md#auditarbitraryextensionbase_sharp) | 0 | 102 | Sí | — | — | — |
| [`Arbitrary.Extension.base_lower`](firmas/Extension.md#auditarbitraryextensionbase_lower) | 2 | 30 | — | — | — | — |
| [`Arbitrary.Extension.finite_basis`](firmas/Extension.md#auditarbitraryextensionfinite_basis) | 1 | 31 | — | — | — | — |
| [`Arbitrary.Extension.represented_iff`](firmas/Extension.md#auditarbitraryextensionrepresented_iff) | 0 | 34 | — | — | — | — |
| [`Arbitrary.Extension.finite_theories`](firmas/Extension.md#auditarbitraryextensionfinite_theories) | 0 | 35 | — | — | — | — |
| [`Arbitrary.Extension.models_invariant`](firmas/Extension.md#auditarbitraryextensionmodels_invariant) | 1 | 3 | — | — | — | — |
| [`Arbitrary.Extension.team_criterion`](firmas/Extension.md#auditarbitraryextensionteam_criterion) | 1 | 5 | — | — | — | — |
| [`Arbitrary.Extension.team_extension_iff`](firmas/Extension.md#auditarbitraryextensionteam_extension_iff) | 0 | 78 | Sí | — | — | — |
| [`Arbitrary.Extension.finitely_many_visible`](firmas/Extension.md#auditarbitraryextensionfinitely_many_visible) | 0 | 80 | Sí | — | — | — |
| [`Arbitrary.Extension.generated_iff`](firmas/Extension.md#auditarbitraryextensiongenerated_iff) | 0 | 86 | Sí | — | — | — |
| [`Arbitrary.Extension.counterteam_iff`](firmas/Extension.md#auditarbitraryextensioncounterteam_iff) | 0 | 0 | — | — | — | — |
| [`Arbitrary.Extension.fits_iff`](firmas/Extension.md#auditarbitraryextensionfits_iff) | 0 | 87 | Sí | — | — | — |
| [`Arbitrary.Extension.least_unique`](firmas/Extension.md#auditarbitraryextensionleast_unique) | 3 | 52 | — | — | — | — |
| [`Arbitrary.Extension.generated_reading`](firmas/Extension.md#auditarbitraryextensiongenerated_reading) | 3 | 103 | Sí | — | — | — |
| [`Arbitrary.Extension.simultaneous`](firmas/Extension.md#auditarbitraryextensionsimultaneous) | 0 | 109 | Sí | — | — | — |
| [`Arbitrary.Extension.policy_iff`](firmas/Extension.md#auditarbitraryextensionpolicy_iff) | 1 | 25 | Sí | — | — | — |
| [`Arbitrary.Extension.required_teams`](firmas/Extension.md#auditarbitraryextensionrequired_teams) | 0 | 63 | Sí | — | — | — |
| [`Arbitrary.Extension.combined_iff`](firmas/Extension.md#auditarbitraryextensioncombined_iff) | 0 | 107 | Sí | — | — | — |
| [`Arbitrary.Probes.optimal`](firmas/Refinement.md#auditarbitraryprobesoptimal) | 0 | 57 | Sí | — | — | — |
| [`Arbitrary.Probes.optimal_iff`](firmas/Refinement.md#auditarbitraryprobesoptimal_iff) | 0 | 54 | Sí | — | — | — |
| [`Arbitrary.JointPatterns.modal_spec`](firmas/Arbitrary.md#auditarbitraryjointpatternsmodal_spec) | 0 | 146 | Sí | — | — | — |
| [`Arbitrary.JointPatterns.counts`](firmas/Arbitrary.md#auditarbitraryjointpatternscounts) | 0 | 0 | — | — | — | — |
| [`Reduction.Inbox.explicit_derivation`](firmas/Reduction.md#auditreductioninboxexplicit_derivation) | 0 | 52 | Sí | — | — | — |
| [`Reduction.Inbox.no_explosion_after_delivery`](firmas/Reduction.md#auditreductioninboxno_explosion_after_delivery) | 0 | 56 | Sí | — | — | — |
| [`Reduction.Inbox.optimal`](firmas/Reduction.md#auditreductioninboxoptimal) | 0 | 2 | Sí | — | — | — |
| [`Reduction.Inbox.exact_joint`](firmas/Reduction.md#auditreductioninboxexact_joint) | 1 | 70 | Sí | — | — | — |
| [`Reduction.Equivalence.independent_readings`](firmas/Reduction.md#auditreductionequivalenceindependent_readings) | 0 | 106 | Sí | — | — | — |
| [`Reduction.Equivalence.return_objection`](firmas/Reduction.md#auditreductionequivalencereturn_objection) | 3 | 3 | Sí | — | — | — |
| [`Reduction.Identification.adequacy`](firmas/Reduction.md#auditreductionidentificationadequacy) | 0 | 47 | Sí | — | — | — |
| [`Reduction.Identification.exchange`](firmas/Reduction.md#auditreductionidentificationexchange) | 0 | 71 | Sí | — | — | — |
| [`Reduction.Identification.not_explosive`](firmas/Reduction.md#auditreductionidentificationnot_explosive) | 0 | 68 | Sí | — | — | — |
| [`Reduction.Experiment.answer_spec`](firmas/Reduction.md#auditreductionexperimentanswer_spec) | 0 | 112 | Sí | — | — | — |

### Máquinas y clases

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`QBF.exactly_one_query`](firmas/General.md#auditqbfexactly_one_query) | 0 | 21 | — | — | — | — |
| [`QBF.sat_with_tqbf`](firmas/General.md#auditqbfsat_with_tqbf) | 0 | 21 | — | — | Sí | — |
| [`Cook.sat_complete`](firmas/Cook.md#auditcooksat_complete) | 0 | 292 | — | — | — | — |
| [`Results.tqbf_complete`](firmas/General.md#auditresultstqbf_complete) | 0 | 310 | — | — | — | — |
| [`Results.A_chain`](firmas/General.md#auditresultsa_chain) | 0 | 361 | — | Sí | Sí | — |
| [`Separation.B_separates`](firmas/Separation.md#auditseparationb_separates) | 0 | 43 | — | Sí | — | Sí |
| [`Reduction.unary_separation`](firmas/Reduction.md#auditreductionunary_separation) | 0 | 49 | — | Sí | — | Sí |
| [`Reduction.unary_outside_P`](firmas/Reduction.md#auditreductionunary_outside_p) | 0 | 45 | — | Sí | — | Sí |
| [`Universal.universal_simulator`](firmas/Universal.md#audituniversaluniversal_simulator) | 0 | 178 | — | — | — | — |
| [`Exponential.exp_complete_exists`](firmas/Exp.md#auditexponentialexp_complete_exists) | 0 | 273 | — | Sí | — | — |
| [`Hierarchy.space_hierarchy`](firmas/Hierarchy.md#audithierarchyspace_hierarchy) | 2 | 193 | — | — | — | — |
| [`Reduction.np_laws`](firmas/Reduction.md#auditreductionnp_laws) | 0 | 407 | — | Sí | Sí | Sí |

### Interpretaciones y condiciones

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`Article.conclusion_spec`](firmas/General.md#auditarticleconclusion_spec) | 0 | 2 | Sí | Sí | Sí | Sí |
| [`Results.all_premises`](firmas/General.md#auditresultsall_premises) | 0 | 402 | Sí | Sí | Sí | Sí |
| [`Reception.received_both`](firmas/General.md#auditreceptionreceived_both) | 0 | 403 | — | Sí | Sí | Sí |
| [`Reduction.Inbox.delivery_price`](firmas/Reduction.md#auditreductioninboxdelivery_price) | 0 | 403 | Sí | Sí | Sí | Sí |
| [`Reduction.Sources.actual_reports`](firmas/Reduction.md#auditreductionsourcesactual_reports) | 0 | 465 | Sí | Sí | Sí | Sí |
| [`Reduction.Identification.cost`](firmas/Reduction.md#auditreductionidentificationcost) | 0 | 495 | Sí | Sí | Sí | Sí |
| [`Existence.sound_derivation`](firmas/General.md#auditexistencesound_derivation) | 2 | 405 | Sí | Sí | Sí | Sí |
| [`Arbitrary.unknown_iff`](firmas/General.md#auditarbitraryunknown_iff) | 0 | 462 | Sí | Sí | Sí | Sí |
| [`Reduction.Unknown.unknown_negative_iff`](firmas/Reduction.md#auditreductionunknownunknown_negative_iff) | 0 | 451 | Sí | Sí | Sí | Sí |
| [`Arbitrary.positive_hull_iff`](firmas/Arbitrary.md#auditarbitrarypositive_hull_iff) | 0 | 471 | Sí | Sí | Sí | Sí |
| [`Arbitrary.negative_hull_iff`](firmas/Arbitrary.md#auditarbitrarynegative_hull_iff) | 0 | 461 | Sí | Sí | Sí | Sí |
| [`Arbitrary.gap_iff`](firmas/Arbitrary.md#auditarbitrarygap_iff) | 0 | 471 | Sí | Sí | Sí | Sí |
| [`Arbitrary.fixed_positive_iff`](firmas/Arbitrary.md#auditarbitraryfixed_positive_iff) | 0 | 524 | Sí | Sí | Sí | Sí |
| [`Arbitrary.fixed_negative_iff`](firmas/Arbitrary.md#auditarbitraryfixed_negative_iff) | 0 | 526 | Sí | Sí | Sí | Sí |
| [`Arbitrary.fixed_gap_iff`](firmas/Arbitrary.md#auditarbitraryfixed_gap_iff) | 0 | 552 | Sí | Sí | Sí | Sí |
| [`Arbitrary.Requests.joint_policy`](firmas/Arbitrary.md#auditarbitraryrequestsjoint_policy) | 0 | 436 | Sí | Sí | Sí | Sí |
| [`Arbitrary.Requests.joint_modal_policy`](firmas/Arbitrary.md#auditarbitraryrequestsjoint_modal_policy) | 0 | 441 | Sí | Sí | Sí | Sí |
| [`Operational.no_structural_extension`](firmas/General.md#auditoperationalno_structural_extension) | 0 | 42 | Sí | Sí | Sí | Sí |
| [`Reduction.written_step_iff`](firmas/Reduction.md#auditreductionwritten_step_iff) | 0 | 402 | — | Sí | Sí | Sí |

## Todas las firmas por carpeta de código

- [Arbitrary](firmas/Arbitrary.md) · 297
- [Compiler](firmas/Compiler.md) · 169
- [Complementos](firmas/Complementos.md) · 21
- [Cook](firmas/Cook.md) · 53
- [Exp](firmas/Exp.md) · 40
- [Extension](firmas/Extension.md) · 105
- [General](firmas/General.md) · 250
- [Hardness](firmas/Hardness.md) · 119
- [Hierarchy](firmas/Hierarchy.md) · 105
- [Logic](firmas/Logic.md) · 61
- [Modal](firmas/Modal.md) · 50
- [Observation](firmas/Observation.md) · 143
- [QBF](firmas/QBF.md) · 46
- [Reduction](firmas/Reduction.md) · 281
- [Refinement](firmas/Refinement.md) · 265
- [Separation](firmas/Separation.md) · 48
- [Transfer](firmas/Transfer.md) · 219
- [Universal](firmas/Universal.md) · 70

Cada ficha enlaza con la declaración y el informe individual. Los tipos usan la impresión normal de Lean con nombres completos. Para obtener el grafo intermedio en `.lake/alcance.jsonl`, ejecuta `lake env lean scripts/Scope.lean` después de `lake build`.
