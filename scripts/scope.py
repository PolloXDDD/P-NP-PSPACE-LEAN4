"""Reconstruye las firmas y el grafo local a partir del entorno que leyó Scope.lean."""

import argparse
from collections import defaultdict
from itertools import groupby
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from axioms import ROOT, entries, signature_target


DOC = ROOT / 'docs'
MAIN = [
    'Reduction.main_reduction', 'Reduction.reports_with_sources', 'Reduction.explicit_report',
    'Reduction.equivalence_audit', 'Reduction.absence_audit', 'Reduction.simulation_audit',
    'Reduction.erasure_tasks', 'Reduction.positive_controls', 'Reduction.Identification.audit',
    'Verdict.modal_audit', 'Verdict.relativized_results', 'Verdict.open_obligations',
]
LOGIC = [
    'Modal.non_explosion', 'Modal.adequacy', 'Modal.Reports.adequacy',
    'Arbitrary.finite_obstruction', 'Arbitrary.certification_iff', 'Arbitrary.joint_certification',
    'Arbitrary.literal_equivalence', 'Arbitrary.representation_iff', 'Arbitrary.eliminate_hidden',
    'Arbitrary.separation_iff', 'Arbitrary.unrestricted_iff', 'Arbitrary.atomic_iff',
    'Arbitrary.interpolate', 'Arbitrary.structural_iff', 'Arbitrary.Patterns.counts',
    'Arbitrary.pin_interpolation', 'Arbitrary.Sharpness.names_iff',
    'Arbitrary.Transport.literal_path', 'Arbitrary.Transport.literal_conservativity',
    'Arbitrary.Transport.disjunction_separates', 'Arbitrary.Disjunction.exactly_two_iff',
    'Arbitrary.Requests.possible_iff', 'Arbitrary.Requests.modal_iff',
    'Arbitrary.Outputs.lower_iff', 'Arbitrary.Outputs.upper_iff', 'Arbitrary.Outputs.silence_iff',
    'Arbitrary.Outputs.exact_modal_iff',
    'Arbitrary.Outputs.exact_arbitrary_iff', 'Arbitrary.Outputs.exact_atomic_iff',
    'Arbitrary.Refinement.plain_exact',
    'Arbitrary.Refinement.atomic_exact',
    'Arbitrary.Refinement.atomic_regular_exact',
    'Arbitrary.Refinement.regularity_gap',
    'Arbitrary.Refinement.quiet_iff',
    'Arbitrary.Refinement.plain_complete',
    'Arbitrary.Refinement.plain_joint',
    'Arbitrary.Refinement.atomic_joint',
    'Arbitrary.Refinement.regular_joint',
    'Arbitrary.Refinement.policy_counts',
    'Arbitrary.Refinement.policy_by_output',
    'Arbitrary.Refinement.sharp_first',
    'Arbitrary.Refinement.greedy_ten',
    'Arbitrary.Refinement.adaptive_iff',
    'Arbitrary.Refinement.letter_quiet_iff',
    'Arbitrary.Refinement.letter_fixed',
    'Arbitrary.Refinement.letter_adaptive',
    'Arbitrary.Refinement.modal_necessary',
    'Arbitrary.Refinement.modal_certificate',
    'Arbitrary.Refinement.modal_exact',
    'Arbitrary.Refinement.independent',
    'Arbitrary.Refinement.modal_joint_iff',
    'Arbitrary.Refinement.modal_joint_count',
    'Arbitrary.Refinement.forget_modal',
    'Arbitrary.Refinement.modal_fixed',
    'Arbitrary.Refinement.modal_adaptive',
    'Arbitrary.Refinement.paper_guard',
    'Arbitrary.Refinement.each_iff_goal',
    'Arbitrary.Refinement.objection_guard',
    'Arbitrary.Refinement.second_objection_iff',
    'Arbitrary.Refinement.first_assertion_test',
    'Arbitrary.Refinement.first_objection_test',
    'Arbitrary.Refinement.fresh_test',
    'Arbitrary.Refinement.universal_test',
    'Arbitrary.Refinement.excludes_opposed',
    'Arbitrary.Refinement.island_system',
    'Arbitrary.Refinement.island_not_local',
    'Arbitrary.Refinement.island_not_theorem',
    'Arbitrary.Refinement.four_signs_iff',
    'Arbitrary.Refinement.signed_spec',
    'Arbitrary.Refinement.signed_count',
    'Arbitrary.Refinement.source_preorder',
    'Arbitrary.Refinement.source_positive',
    'Arbitrary.Refinement.source_negative',
    'Arbitrary.Refinement.selection_iff',
    'Arbitrary.Refinement.selection_goal',
    'Arbitrary.Refinement.source_realization',
    'Arbitrary.Refinement.remove_all_sources',
    'Arbitrary.Refinement.selectable_iff',
    'Arbitrary.Refinement.independent_selection',
    'Arbitrary.Refinement.source_profiles',
    'Arbitrary.Refinement.source_spec',
    'Arbitrary.Refinement.source_count',
    'Arbitrary.Observation.finite_visible',
    'Arbitrary.Observation.views_admissible',
    'Arbitrary.Observation.regular_direct',
    'Arbitrary.Observation.views_policies',
    'Arbitrary.Observation.full_representation',
    'Arbitrary.Observation.compress',
    'Arbitrary.Observation.regular_representation',
    'Arbitrary.Observation.failure_iff',
    'Arbitrary.Observation.regular_compress',
    'Arbitrary.Observation.hidden_needed',
    'Arbitrary.Observation.one_is_sharp',
    'Arbitrary.Observation.disputed_separation',
    'Arbitrary.Observation.report_completion',
    'Arbitrary.Observation.direct_range',
    'Arbitrary.Observation.reports_regular_iff',
    'Arbitrary.Observation.covered_views',
    'Arbitrary.Observation.covered_failure',
    'Arbitrary.Observation.kernel_alias',
    'Arbitrary.Observation.factor_views',
    'Arbitrary.Observation.largest_kernel',
    'Arbitrary.Observation.zero_iff',
    'Arbitrary.Observation.zero_nonexplosive_iff',
    'Arbitrary.Observation.minimum_hidden',
    'Arbitrary.Observation.minimal_factor',
    'Arbitrary.Observation.regular_alias',
    'Arbitrary.Observation.regular_image',
    'Arbitrary.Observation.quotient_matters',
    'Arbitrary.Observation.place_name',
    'Arbitrary.Observation.directional_iff',
    'Arbitrary.Observation.name_alias',
    'Arbitrary.Observation.equality_in_factor',
    'Arbitrary.Observation.choose_vs_identify',
    'Arbitrary.Observation.two_calculi',
    'Arbitrary.Observation.exchanged_reading',
    'Arbitrary.Observation.network_reports',
    'Arbitrary.Observation.backward_clear',
    'Arbitrary.Observation.network_limit',
    'Arbitrary.Observation.gap_optimal',
    'Arbitrary.Observation.outward_optimal',
    'Arbitrary.Observation.optimal_exists',
    'Arbitrary.Observation.maximum_network',
    'Arbitrary.Observation.network_iff',
    'Arbitrary.Observation.common_theory',
    'Arbitrary.Observation.preorder_census',
    'Arbitrary.Observation.network_spec',
    'Arbitrary.Observation.network_covered',
    'Arbitrary.Observation.network_count',
    'Arbitrary.Observation.profiles_iff',
    'Arbitrary.Observation.unique_encoding',
    'Arbitrary.Observation.swap_bits',
    'Arbitrary.Observation.incompatible_exchanges',
    'Arbitrary.Observation.exact_export',
    'Arbitrary.Extension.fill_eval',
    'Arbitrary.Extension.replace_eval',
    'Arbitrary.Extension.valid_iff',
    'Arbitrary.Extension.necessary',
    'Arbitrary.Extension.localize_subst',
    'Arbitrary.Extension.localize_eval',
    'Arbitrary.Extension.names_substitution',
    'Arbitrary.Extension.lift_system',
    'Arbitrary.Extension.lift_exact',
    'Arbitrary.Extension.extension_iff',
    'Arbitrary.Extension.match_iff',
    'Arbitrary.Extension.unknown_extension_iff',
    'Arbitrary.Extension.regular_extension',
    'Arbitrary.Extension.modal_retraction',
    'Arbitrary.Extension.reports_survive',
    'Arbitrary.Extension.rows_covered',
    'Arbitrary.Extension.duality',
    'Arbitrary.Extension.one_table',
    'Arbitrary.Extension.table_valid',
    'Arbitrary.Extension.proper_support',
    'Arbitrary.Extension.exact_tables',
    'Arbitrary.Extension.table_space_finite',
    'Arbitrary.Extension.valid_exchange',
    'Arbitrary.Extension.quotient_finite',
    'Arbitrary.Extension.modal_quotient',
    'Arbitrary.Extension.base_sharp',
    'Arbitrary.Extension.base_lower',
    'Arbitrary.Extension.finite_basis',
    'Arbitrary.Extension.represented_iff',
    'Arbitrary.Extension.finite_theories',
    'Arbitrary.Extension.models_invariant',
    'Arbitrary.Extension.team_criterion',
    'Arbitrary.Extension.team_extension_iff',
    'Arbitrary.Extension.finitely_many_visible',
    'Arbitrary.Extension.generated_iff',
    'Arbitrary.Extension.counterteam_iff',
    'Arbitrary.Extension.fits_iff',
    'Arbitrary.Extension.least_unique',
    'Arbitrary.Extension.generated_reading',
    'Arbitrary.Extension.simultaneous',
    'Arbitrary.Extension.policy_iff',
    'Arbitrary.Extension.required_teams',
    'Arbitrary.Extension.combined_iff',
    'Arbitrary.Probes.optimal', 'Arbitrary.Probes.optimal_iff',
    'Arbitrary.JointPatterns.modal_spec', 'Arbitrary.JointPatterns.counts',
    'Reduction.Inbox.explicit_derivation', 'Reduction.Inbox.no_explosion_after_delivery',
    'Reduction.Inbox.optimal', 'Reduction.Inbox.exact_joint',
    'Reduction.Equivalence.independent_readings', 'Reduction.Equivalence.return_objection',
    'Reduction.Identification.adequacy', 'Reduction.Identification.exchange',
    'Reduction.Identification.not_explosive', 'Reduction.Experiment.answer_spec',
]
MACHINES = [
    'QBF.exactly_one_query', 'QBF.sat_with_tqbf', 'Cook.sat_complete',
    'Results.tqbf_complete', 'Results.A_chain', 'Separation.B_separates',
    'Reduction.unary_separation', 'Reduction.unary_outside_P', 'Universal.universal_simulator',
    'Exponential.exp_complete_exists', 'Hierarchy.space_hierarchy', 'Reduction.np_laws',
]
MIXED = [
    'Article.conclusion_spec', 'Results.all_premises', 'Reception.received_both',
    'Reduction.Inbox.delivery_price', 'Reduction.Sources.actual_reports',
    'Reduction.Identification.cost', 'Existence.sound_derivation',
    'Arbitrary.unknown_iff', 'Reduction.Unknown.unknown_negative_iff',
    'Arbitrary.positive_hull_iff', 'Arbitrary.negative_hull_iff', 'Arbitrary.gap_iff',
    'Arbitrary.fixed_positive_iff', 'Arbitrary.fixed_negative_iff', 'Arbitrary.fixed_gap_iff',
    'Arbitrary.Requests.joint_policy', 'Arbitrary.Requests.joint_modal_policy',
    'Operational.no_structural_extension', 'Reduction.written_step_iff',
]


def reach(data, name):
    """Cierre sobre tipos y cuerpos, incluidas las constantes generadas por Lean."""
    seen = {name}
    stack = list(data[name]['refs'])
    while stack:
        key = stack.pop()
        if key not in seen:
            seen.add(key)
            stack.extend(data[key]['refs'])
    return seen - {name}


def read_graph(records):
    rows = (ROOT / '.lake/alcance.jsonl').read_text(encoding='utf-8').splitlines()
    data = {r['name']: r for r in map(json.loads, rows)}
    if not data or len(data) != len(rows):
        raise SystemExit('Grafo vacío o identificadores repetidos')
    if {n for n, r in data.items() if r['statement']} != set(records):
        raise SystemExit('Los teoremas consultados no coinciden con el entorno de Lean')
    for n, r in data.items():
        if any(k not in data for k in r['refs']):
            raise SystemExit(f'Falta una referencia local de {n}')
        if not (set(r['inValue']) | set(r['inType'])) <= set(r['refs']):
            raise SystemExit(f'Grafo incompleto en {n}')
        if r['statement'] and (not r['statement']['type'].startswith(n)
                               or '⋯' in r['statement']['type']):
            raise SystemExit(f'Firma truncada o incorrecta en {n}')
    return data


def validate(data, closures):
    """Estos controles fallan si cambia la frontera documentada entre los resultados."""
    for name in MAIN:
        if data['Audit.' + name]['statement']['binders']:
            raise SystemExit(f'El resultado principal {name} ahora tiene parámetros externos')
    for name in LOGIC:
        for dep in closures['Audit.' + name]:
            if dep.startswith(('Audit.Machine.', 'Audit.Separation.', 'Audit.QBF.',
                               'Audit.Article.', 'Audit.Results.')):
                raise SystemExit(f'Nueva dependencia computacional en {name} mediante {dep}')
    for name in MACHINES:
        if 'Audit.Modal.Formula' in closures['Audit.' + name]:
            raise SystemExit(f'Nueva dependencia de la sintaxis modal en {name}')
    # Controles positivos para detectar una extracción que omita los cuerpos de las pruebas.
    for root, target in [('Reduction.main_reduction', 'Results.A_chain'),
                         ('Reduction.Inbox.explicit_derivation', 'Reduction.Inbox.jointTree'),
                         ('Reduction.Inbox.explicit_derivation', 'Modal.Reports.adequacy'),
                         ('Reduction.Identification.cost', 'Results.positive_A'),
                         ('Arbitrary.Refinement.atomic_regular_exact', 'Arbitrary.Refinement.safe_of_regular'),
                         ('Arbitrary.Refinement.atomic_exact', 'Arbitrary.Refinement.restrict_closed'),
                         ('Arbitrary.Refinement.plain_complete', 'Arbitrary.Refinement.quiet_plain'),
                         ('Arbitrary.Refinement.atomic_joint', 'Arbitrary.Refinement.atomic_exact'),
                         ('Arbitrary.Refinement.regular_joint', 'Arbitrary.Refinement.atomic_regular_exact'),
                         ('Arbitrary.Refinement.adaptive_iff', 'Arbitrary.Refinement.succeeds_sound'),
                         ('Arbitrary.Refinement.adaptive_iff', 'Arbitrary.Refinement.capacity'),
                         ('Arbitrary.Refinement.letter_fixed', 'Arbitrary.Refinement.fixed_lower'),
                         ('Arbitrary.Refinement.letter_adaptive', 'Arbitrary.Refinement.letter_all'),
                         ('Arbitrary.Refinement.modal_exact', 'Arbitrary.Refinement.joins'),
                         ('Arbitrary.Refinement.modal_exact', 'Arbitrary.Refinement.model_plan'),
                         ('Arbitrary.Refinement.modal_exact', 'Arbitrary.Refinement.splits'),
                         ('Arbitrary.Refinement.forget_modal', 'Arbitrary.Refinement.modal_joint'),
                         ('Arbitrary.Refinement.modal_fixed', 'Arbitrary.Refinement.fixed_lower'),
                         ('Arbitrary.Refinement.modal_necessary', 'Arbitrary.Refinement.joins'),
                         ('Arbitrary.Refinement.each_iff_goal', 'Arbitrary.Refinement.positive_schema'),
                         ('Arbitrary.Refinement.four_signs_iff', 'Arbitrary.Refinement.island_second'),
                         ('Arbitrary.Refinement.signed_spec', 'Arbitrary.Refinement.second_objection_iff'),
                         ('Arbitrary.Refinement.remove_all_sources', 'Arbitrary.Refinement.cone_model'),
                         ('Arbitrary.Refinement.independent_selection', 'Arbitrary.Refinement.trim_disputed'),
                         ('Arbitrary.Refinement.source_profiles', 'Arbitrary.Refinement.selectable_live'),
                         ('Arbitrary.Observation.full_representation', 'Arbitrary.Observation.finite_visible'),
                         ('Arbitrary.Observation.compress', 'Arbitrary.Observation.marked_closed'),
                         ('Arbitrary.Observation.one_is_sharp', 'Arbitrary.Observation.hidden_needed'),
                         ('Arbitrary.Observation.report_completion', 'Arbitrary.Observation.disputed_separation'),
                         ('Arbitrary.Observation.direct_range', 'Arbitrary.Observation.visible_failure'),
                         ('Arbitrary.Observation.minimum_hidden', 'Arbitrary.Observation.covered_generated'),
                         ('Arbitrary.Observation.zero_iff', 'Arbitrary.Observation.factor_views'),
                         ('Arbitrary.Observation.minimal_factor', 'Arbitrary.Observation.Commutes.readings'),
                         ('Arbitrary.Observation.regular_image', 'Arbitrary.Observation.consequence_alias'),
                         ('Arbitrary.Observation.name_alias', 'Arbitrary.Observation.place_name'),
                         ('Arbitrary.Observation.choose_vs_identify', 'Arbitrary.Observation.regular_alias'),
                         ('Arbitrary.Observation.network_reports', 'Arbitrary.Observation.source_shared'),
                         ('Arbitrary.Observation.backward_clear', 'Arbitrary.Refinement.forced'),
                         ('Arbitrary.Observation.network_iff', 'Arbitrary.Observation.backward_clear'),
                         ('Arbitrary.Observation.maximum_network', 'Arbitrary.Observation.gap_optimal'),
                         ('Arbitrary.Observation.common_theory', 'Arbitrary.Observation.outward_optimal'),
                         ('Arbitrary.Observation.profiles_iff', 'Arbitrary.Observation.network_iff'),
                         ('Arbitrary.Observation.swap_bits', 'Arbitrary.Observation.place_name'),
                         ('Arbitrary.Extension.extension_iff', 'Arbitrary.Extension.replace_eval'),
                         ('Arbitrary.Extension.extension_iff', 'Arbitrary.Extension.localize_subst'),
                         ('Arbitrary.Extension.extension_iff', 'Arbitrary.Extension.localize_eval'),
                         ('Arbitrary.Extension.unknown_extension_iff', 'Arbitrary.Observation.finite_visible'),
                         ('Arbitrary.Extension.unknown_extension_iff', 'Arbitrary.Extension.lift_observations'),
                         ('Arbitrary.Extension.reports_survive', 'Arbitrary.Observation.disputed_separation'),
                         ('Arbitrary.Extension.exact_tables', 'Arbitrary.Extension.join_principals'),
                         ('Arbitrary.Extension.modal_quotient', 'Arbitrary.Extension.duality'),
                         ('Arbitrary.Extension.base_lower', 'Arbitrary.Observation.kernel_alias'),
                         ('Arbitrary.Extension.base_sharp', 'Arbitrary.Extension.exact_tables'),
                         ('Arbitrary.Extension.team_extension_iff', 'Arbitrary.Extension.finite_basis'),
                         ('Arbitrary.Extension.finitely_many_visible', 'Arbitrary.Extension.team_criterion'),
                         ('Arbitrary.Extension.fits_iff', 'Arbitrary.Extension.generated_least'),
                         ('Arbitrary.Extension.combined_iff', 'Arbitrary.Extension.choose_banned'),
                         ('Arbitrary.Extension.combined_iff', 'Arbitrary.Extension.counterteam_iff'),
                         ('Arbitrary.Probes.optimal', 'Arbitrary.Probes.neighbors'),
                         ('Arbitrary.structural_iff', 'Arbitrary.interpolate'),
                         ('Arbitrary.structural_iff', 'Arbitrary.Structural.spectra'),
                         ('Reduction.reports_with_sources', 'Separation.B_separates')]:
        if 'Audit.' + target not in closures['Audit.' + root]:
            raise SystemExit(f'No se encontró la dependencia esperada {root} → {target}')


def thm_link(rec, from_folder=False):
    target = signature_target(rec)
    if from_folder:
        target = target.split('/', 1)[1]
    return f'[`{rec.name[6:]}`]({target})'


def signature_intro(group):
    if group == 'Extension':
        yield '# Modal extensions of arbitrary systems in Lean'
        yield ''
        yield '[Research note](../Extensions.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)'
        yield ''
        yield ('Each signature includes its hypotheses. The dependency count follows types, '
               'definitions, proof terms and generated declarations.')
        return
    if group == 'Observation':
        yield '# Observations of arbitrary systems in Lean'
        yield ''
        yield '[Research note](../Observations.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)'
        yield ''
        yield ('Each signature includes its hypotheses. The dependency count follows types, '
               'definitions, proof terms and generated declarations.')
        return
    if group == 'Refinement':
        yield '# Individual certification policies in Lean'
        yield ''
        yield '[Research note](../Certification.md) · [Theorem index](../Indice.md) · [Dependencies](../Dependencias.md)'
        yield ''
        yield ('The signatures include all hypotheses. The transitive count follows types and '
               'proof terms through local definitions and generated declarations.')
        return
    if group == 'Arbitrary':
        yield '# Arbitrary systems in Lean'
        yield ''
        yield '[Research note](../Arbitrary.md) · [Full index](../Indice.md) · [Dependencies](../Dependencias.md)'
        yield ''
        yield ('Each entry gives the elaborated type. Direct references come from the proof term. '
               'The transitive count also follows types, definitions and auxiliary declarations.')
        return
    yield f'# Firmas de {group}'
    yield ''
    yield ('[Guía de lectura](../Dependencias.md) · [Índice general](../Indice.md) · '
           '[Reproducción](../Verificacion.md)')
    yield ''
    if group == 'Complementos':
        yield ('Lean registra estas declaraciones como teoremas con ubicación propia. Una '
               'proyección recupera un campo ya incluido en una estructura. Su tipo indica qué '
               'instancia hace falta. El lema local se declara dentro de otra prueba.')
        yield ''
    yield ('El bloque de Lean muestra el tipo elaborado. La lista de citas directas recoge los '
           'teoremas del inventario mencionados en el cuerpo del término. El recuento transitivo '
           'sigue también definiciones, tipos y auxiliares. No mide el número mínimo de lemas.')


def signature_page(group, members, records, data, closures):
    yield from signature_intro(group)
    english = group in ('Arbitrary', 'Refinement', 'Observation', 'Extension')
    for path, block in groupby(members, key=lambda pair: pair[1].path):
        yield ''
        yield f'## [{path}](../../{path})'
        for number, rec in block:
            row = data[rec.name]
            info = row['statement']
            direct = sorted(set(row['inValue']).intersection(records))
            total = len(closures[rec.name].intersection(records))
            yield ''
            yield f'### `{rec.name}`'
            yield ''
            if english:
                label = {'projection': 'Projection', 'explicit': 'Proof', 'other': 'Local theorem'}[rec.kind]
                yield (f'[{label}](../../{rec.path}#L{rec.line}) · [Axioms](../axiomas.txt#L{number}) · '
                       f'Parameters {info["binders"]} · Proof parameters {info["proofBinders"]} · '
                       f'Transitive theorems {total}')
            else:
                label = {'projection': 'Proyección', 'explicit': 'Prueba', 'other': 'Resultado local'}[rec.kind]
                yield (f'[{label}](../../{rec.path}#L{rec.line}) · [Axiomas](../axiomas.txt#L{number}) · '
                       f'Parámetros externos {info["binders"]} · De prueba {info["proofBinders"]} · '
                       f'Teoremas en el cierre {total}')
            yield ''
            yield '```lean'
            yield info['type']
            yield '```'
            yield ''
            if direct:
                yield ('**Direct references** ' if english else '**Citas directas** ') + ' · '.join(
                    thm_link(records[k], True) for k in direct)
            else:
                yield ('No direct references to other indexed theorems.' if english else
                       'Sin citas directas a otros teoremas del inventario.')


def summary(groups, records, data, closures):
    counts = [r['statement'] for r in data.values() if r['statement']]
    yield '# Alcance y dependencias de las pruebas'
    yield ''
    yield '[Índice](Indice.md) · [Auditoría](Auditoria.md) · [Derivación](Derivacion.md) · [Verificación](Verificacion.md)'
    yield ''
    yield (f'Lean extrajo {len(counts)} firmas y examinó {len(data)} declaraciones locales. '
           f'En {sum(not t["proofBinders"] for t in counts)} firmas no hay argumentos externos '
           'de tipo proposición. Un teorema sin argumentos puede expresar una equivalencia o '
           'contener condiciones dentro de una conjunción. Su alcance lo determina el tipo completo.')
    yield ''
    explicit = sum(r.kind == 'explicit' for r in records.values())
    projections = sum(r.kind == 'projection' for r in records.values())
    unlocated = sum(r['isTheorem'] and not r['sourceLine'] for r in data.values())
    yield (f'El inventario incluye {explicit} enunciados declarados con `theorem` o `lemma`, '
           f'{projections} proyecciones de campos de prueba y el '
           '[resultado local de `unary_change`](firmas/Complementos.md#auditreductionunary_changezero_unary_false). '
           'Lean identifica las declaraciones por sus ubicaciones propias, antes de leer las consultas. '
           f'Las otras {unlocated} constantes de teorema carecen de ubicación propia. Se revisan '
           'junto con las definiciones en el control global de axiomas.')
    yield ''
    yield '## Cómo leer las fichas'
    yield ''
    yield ('- **Parámetros externos** cuenta los argumentos, explícitos e implícitos, obtenidos '
           'al recorrer los productos dependientes iniciales del tipo con `forallTelescope`. '
           'Incluye los antecedentes de flechas en esa posición. Se excluyen los niveles de universo.')
    yield ('- **De prueba** cuenta los argumentos anteriores cuyo tipo es una proposición, '
           'según `Meta.isProp`. No descompone fórmulas internas ni las hipótesis de una estructura.')
    yield ('- **Citas directas** enumera los teoremas con nombre de este inventario que aparecen '
           'en el cuerpo elaborado. Las definiciones y los auxiliares generados no son citas directas '
           'a los teoremas que puedan usar internamente.')
    yield ('- **Cierre** sigue las constantes locales del tipo y del cuerpo mediante '
           '`ConstantInfo.getUsedConstantsAsSet`, incluidas las referencias estructurales de '
           'inductivos y recursores. Se cuenta una vez cada teorema alcanzado y se excluye el propio '
           'resultado. La ausencia de una referencia describe esta prueba concreta, sin afirmar '
           'independencia semántica o necesidad de todas las referencias presentes.')
    yield ('- Los axiomas estándar se comprueban por separado mediante [`#print axioms`](axiomas.txt) '
           'y [`collectAxioms`](../scripts/Check.lean). El recorrido local no incluye la biblioteca estándar.')
    yield ''
    yield '## Controles de separación'
    yield ''
    yield ('[Scope.lean](../scripts/Scope.lean) extrae los datos del entorno del kernel. '
           '[scope.py](../scripts/scope.py) exige que los resultados principales listados abajo '
           'no acepten argumentos externos. Para el bloque de lógica, rechaza cualquier ruta local '
           'hacia los espacios de nombres `Machine`, `Separation`, `QBF`, `Article` y `Results` de '
           '`Audit`. Para el bloque de máquinas, rechaza cualquier ruta hacia `Audit.Modal.Formula`. '
           'También exige rutas conocidas, entre ellas la de la derivación explícita al árbol y a '
           'la completitud de los informes. Estos controles se ejecutan en `scripts/verify.sh`.')
    yield ''
    yield ('La columna **fórmulas** detecta `Audit.Modal.Formula`. **Pᴼ** detecta '
           '`Audit.Machine.PWith`. **A** y **B** detectan las definiciones concretas `Audit.QBF.A` '
           'y `Audit.Separation.B`. Un nombre de mundo en una fórmula no identifica por sí mismo '
           'un oráculo concreto. La presencia de una definición no implica la verdad del enunciado definido.')
    for title, names in [('Resultados principales', MAIN), ('Lógica objeto', LOGIC),
                         ('Máquinas y clases', MACHINES), ('Interpretaciones y condiciones', MIXED)]:
        yield ''
        yield f'### {title}'
        yield ''
        yield '| Resultado | De prueba | Cierre | Fórmulas | Pᴼ | A | B |'
        yield '| --- | ---: | ---: | --- | --- | --- | --- |'
        for name in names:
            n = 'Audit.' + name
            c = closures[n]
            marks = ['Sí' if 'Audit.' + dep in c else '—' for dep in
                     ['Modal.Formula', 'Machine.PWith', 'QBF.A', 'Separation.B']]
            yield (f'| {thm_link(records[n])} | {data[n]["statement"]["proofBinders"]} | '
                   f'{len(c.intersection(records))} | ' + ' | '.join(marks) + ' |')
    yield ''
    yield '## Todas las firmas por carpeta de código'
    yield ''
    for group, members in sorted(groups.items()):
        yield f'- [{group}](firmas/{group}.md) · {len(members)}'
    yield ''
    yield ('Cada ficha enlaza con la declaración y el informe individual. Los tipos usan la '
           'impresión normal de Lean con nombres completos. Para obtener el grafo intermedio en '
           '`.lake/alcance.jsonl`, ejecuta `lake env lean scripts/Scope.lean` después de `lake build`.')


def main():
    opts = argparse.ArgumentParser(description=__doc__)
    opts.add_argument('--write', action='store_true')
    args = opts.parse_args()
    records = {rec.name: rec for rec in entries()}
    if len(records) != len({signature_target(r) for r in records.values()}):
        raise SystemExit('Colisión de anclas de teoremas')
    data = read_graph(records)
    closures = {n: reach(data, n) for n in records}
    validate(data, closures)
    groups = defaultdict(list)
    for i, rec in enumerate(records.values(), 1):
        groups[Path(signature_target(rec).split('#')[0]).stem].append((i, rec))

    def emit(path, lines):
        content = '\n'.join(lines) + '\n'
        if args.write:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding='utf-8')
        elif not path.is_file() or path.read_text(encoding='utf-8') != content:
            raise SystemExit(f'Actualizar {path.name} con python3 scripts/scope.py --write')

    emit(DOC / 'Dependencias.md', summary(groups, records, data, closures))
    for group, members in groups.items():
        emit(DOC / 'firmas' / f'{group}.md',
             signature_page(group, members, records, data, closures))
    if {p.stem for p in (DOC / 'firmas').glob('*.md')} != set(groups):
        raise SystemExit('Hay archivos de firmas sin correspondencia en la biblioteca')
    print(f'{len(records)} fichas de alcance y dependencias en {len(groups)} grupos')


if __name__ == '__main__':
    main()
