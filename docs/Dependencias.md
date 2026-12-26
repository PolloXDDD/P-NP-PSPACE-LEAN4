# Alcance y dependencias de las pruebas

[Índice](Indice.md) · [Auditoría](Auditoria.md) · [Derivación](Derivacion.md) · [Verificación](Verificacion.md)

Lean extrajo 1511 firmas y examinó 5673 declaraciones locales. En 904 firmas no hay argumentos externos de tipo proposición. Un teorema sin argumentos puede expresar una equivalencia o contener condiciones dentro de una conjunción. Su alcance lo determina el tipo completo.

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
| [`Reduction.main_reduction`](firmas/Reduction.md#auditreductionmain_reduction) | 0 | 491 | Sí | Sí | Sí | Sí |
| [`Reduction.reports_with_sources`](firmas/Reduction.md#auditreductionreports_with_sources) | 0 | 496 | Sí | Sí | Sí | Sí |
| [`Reduction.explicit_report`](firmas/Reduction.md#auditreductionexplicit_report) | 0 | 484 | Sí | Sí | Sí | Sí |
| [`Reduction.equivalence_audit`](firmas/Reduction.md#auditreductionequivalence_audit) | 0 | 550 | Sí | Sí | Sí | Sí |
| [`Reduction.absence_audit`](firmas/Reduction.md#auditreductionabsence_audit) | 0 | 514 | Sí | Sí | Sí | Sí |
| [`Reduction.simulation_audit`](firmas/Reduction.md#auditreductionsimulation_audit) | 0 | 531 | — | Sí | Sí | Sí |
| [`Reduction.erasure_tasks`](firmas/Reduction.md#auditreductionerasure_tasks) | 0 | 538 | Sí | Sí | Sí | Sí |
| [`Reduction.positive_controls`](firmas/Reduction.md#auditreductionpositive_controls) | 0 | 352 | — | Sí | — | — |
| [`Reduction.Identification.audit`](firmas/Reduction.md#auditreductionidentificationaudit) | 0 | 511 | Sí | Sí | Sí | Sí |
| [`Verdict.modal_audit`](firmas/General.md#auditverdictmodal_audit) | 0 | 524 | Sí | Sí | Sí | Sí |
| [`Verdict.relativized_results`](firmas/General.md#auditverdictrelativized_results) | 0 | 454 | — | Sí | Sí | Sí |
| [`Verdict.open_obligations`](firmas/General.md#auditverdictopen_obligations) | 0 | 434 | — | Sí | Sí | — |

### Lógica objeto

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`Modal.non_explosion`](firmas/Modal.md#auditmodalnon_explosion) | 0 | 3 | Sí | — | — | — |
| [`Modal.adequacy`](firmas/Logic.md#auditmodaladequacy) | 0 | 30 | Sí | — | — | — |
| [`Modal.Reports.adequacy`](firmas/Logic.md#auditmodalreportsadequacy) | 0 | 36 | Sí | — | — | — |
| [`Reduction.Inbox.explicit_derivation`](firmas/Reduction.md#auditreductioninboxexplicit_derivation) | 0 | 52 | Sí | — | — | — |
| [`Reduction.Inbox.no_explosion_after_delivery`](firmas/Reduction.md#auditreductioninboxno_explosion_after_delivery) | 0 | 56 | Sí | — | — | — |
| [`Reduction.Inbox.optimal`](firmas/Reduction.md#auditreductioninboxoptimal) | 0 | 2 | Sí | — | — | — |
| [`Reduction.Inbox.exact_joint`](firmas/Reduction.md#auditreductioninboxexact_joint) | 1 | 70 | Sí | — | — | — |
| [`Reduction.Equivalence.independent_readings`](firmas/Reduction.md#auditreductionequivalenceindependent_readings) | 0 | 101 | Sí | — | — | — |
| [`Reduction.Equivalence.return_objection`](firmas/Reduction.md#auditreductionequivalencereturn_objection) | 3 | 0 | Sí | — | — | — |
| [`Reduction.Identification.adequacy`](firmas/Reduction.md#auditreductionidentificationadequacy) | 0 | 47 | Sí | — | — | — |
| [`Reduction.Identification.exchange`](firmas/Reduction.md#auditreductionidentificationexchange) | 0 | 69 | Sí | — | — | — |
| [`Reduction.Identification.not_explosive`](firmas/Reduction.md#auditreductionidentificationnot_explosive) | 0 | 68 | Sí | — | — | — |
| [`Reduction.Experiment.answer_spec`](firmas/Reduction.md#auditreductionexperimentanswer_spec) | 0 | 112 | Sí | — | — | — |

### Máquinas y clases

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`QBF.exactly_one_query`](firmas/General.md#auditqbfexactly_one_query) | 0 | 21 | — | — | — | — |
| [`QBF.sat_with_tqbf`](firmas/General.md#auditqbfsat_with_tqbf) | 0 | 21 | — | — | Sí | — |
| [`Cook.sat_complete`](firmas/Cook.md#auditcooksat_complete) | 0 | 290 | — | — | — | — |
| [`Results.tqbf_complete`](firmas/General.md#auditresultstqbf_complete) | 0 | 308 | — | — | — | — |
| [`Results.A_chain`](firmas/General.md#auditresultsa_chain) | 0 | 359 | — | Sí | Sí | — |
| [`Separation.B_separates`](firmas/Separation.md#auditseparationb_separates) | 0 | 43 | — | Sí | — | Sí |
| [`Reduction.unary_separation`](firmas/Reduction.md#auditreductionunary_separation) | 0 | 49 | — | Sí | — | Sí |
| [`Reduction.unary_outside_P`](firmas/Reduction.md#auditreductionunary_outside_p) | 0 | 45 | — | Sí | — | Sí |
| [`Universal.universal_simulator`](firmas/Universal.md#audituniversaluniversal_simulator) | 0 | 176 | — | — | — | — |
| [`Exponential.exp_complete_exists`](firmas/Exp.md#auditexponentialexp_complete_exists) | 0 | 271 | — | Sí | — | — |
| [`Hierarchy.space_hierarchy`](firmas/Hierarchy.md#audithierarchyspace_hierarchy) | 2 | 191 | — | — | — | — |
| [`Reduction.np_laws`](firmas/Reduction.md#auditreductionnp_laws) | 0 | 405 | — | Sí | Sí | Sí |

### Interpretaciones y condiciones

| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |
| --- | ---: | ---: | --- | --- | --- | --- |
| [`Article.conclusion_spec`](firmas/General.md#auditarticleconclusion_spec) | 0 | 2 | Sí | Sí | Sí | Sí |
| [`Results.all_premises`](firmas/General.md#auditresultsall_premises) | 0 | 400 | Sí | Sí | Sí | Sí |
| [`Reception.received_both`](firmas/General.md#auditreceptionreceived_both) | 0 | 401 | — | Sí | Sí | Sí |
| [`Reduction.Inbox.delivery_price`](firmas/Reduction.md#auditreductioninboxdelivery_price) | 0 | 401 | Sí | Sí | Sí | Sí |
| [`Reduction.Sources.actual_reports`](firmas/Reduction.md#auditreductionsourcesactual_reports) | 0 | 463 | Sí | Sí | Sí | Sí |
| [`Reduction.Identification.cost`](firmas/Reduction.md#auditreductionidentificationcost) | 0 | 489 | Sí | Sí | Sí | Sí |
| [`Existence.sound_derivation`](firmas/General.md#auditexistencesound_derivation) | 2 | 403 | Sí | Sí | Sí | Sí |
| [`Arbitrary.unknown_iff`](firmas/General.md#auditarbitraryunknown_iff) | 0 | 451 | Sí | Sí | Sí | Sí |
| [`Reduction.Unknown.unknown_negative_iff`](firmas/Reduction.md#auditreductionunknownunknown_negative_iff) | 0 | 445 | Sí | Sí | Sí | Sí |
| [`Operational.no_structural_extension`](firmas/General.md#auditoperationalno_structural_extension) | 0 | 39 | Sí | Sí | Sí | Sí |
| [`Reduction.written_step_iff`](firmas/Reduction.md#auditreductionwritten_step_iff) | 0 | 400 | — | Sí | Sí | Sí |

## Todas las firmas por carpeta de código

- [Compiler](firmas/Compiler.md) · 169
- [Cook](firmas/Cook.md) · 53
- [Exp](firmas/Exp.md) · 40
- [General](firmas/General.md) · 250
- [Hardness](firmas/Hardness.md) · 119
- [Hierarchy](firmas/Hierarchy.md) · 105
- [Logic](firmas/Logic.md) · 61
- [Modal](firmas/Modal.md) · 50
- [QBF](firmas/QBF.md) · 46
- [Reduction](firmas/Reduction.md) · 281
- [Separation](firmas/Separation.md) · 48
- [Transfer](firmas/Transfer.md) · 219
- [Universal](firmas/Universal.md) · 70

Cada ficha enlaza con la declaración y el informe individual. Los tipos usan la impresión normal de Lean con nombres completos. Para obtener el grafo intermedio en `.lake/alcance.jsonl`, ejecuta `lake env lean scripts/Scope.lean` después de `lake build`.
