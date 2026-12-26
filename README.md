# P, NP y PSPACE en lógica modal paraconsistente

Auditoría en Lean 4 de *Proving P=NP=PSPACE Through Relativization in Paraconsistent Logic*.

**¿Existe al menos un sistema paraconsistente donde se derive la conclusión del artículo? Sí.** La biblioteca construye un cálculo modal de recepción de informes, prueba su corrección y completitud respecto de su semántica y obtiene en él tanto la conclusión conjunta como la objeción a P = NP. El cálculo sigue sin derivar Pᴮ = NPᴮ.

**¿Establece eso la igualdad de las clases ordinarias?** Sigue pendiente. El cálculo permite que el punto ordinario reúna testimonios de otros mundos. En ese punto «hay apoyo para la igualdad» puede significar que la igualdad vale con *algún* oráculo. Para obtener la afirmación matemática hace falta justificar que ese apoyo implica la igualdad de las clases definidas por las máquinas sin oráculo.

El artículo no fija una lógica particular. Esta auditoría utiliza una semántica modal de Kripke con dos soportes independientes, considera dos cálculos con reglas distintas y cuantifica también sobre lenguajes arbitrarios. LP no se presupone.

[**Explorador interactivo de tres mundos**](docs/Explorador.html) · [Dictamen formal](Audit/Verdict.lean#L24) · [Enunciados completos de los resultados centrales](docs/enunciados.txt)

El explorador es un archivo HTML autónomo. Desde GitHub se puede descargar y abrir en un navegador. Contiene las 4 096 valuaciones del ejemplo finito evaluadas por Lean.

## Resultados centrales

| Lectura | Resultado verificado | Entrada en Lean |
| --- | --- | --- |
| Lógica modal con valuaciones libres | Las premisas permiten seleccionar la igualdad en A. No implican la igualdad ni la separación ordinarias. | [`Verdict.inference`](Audit/Verdict.lean), [`Argument.no_negative_transfer`](Audit/Argument.lean) |
| Existe un sistema paraconsistente | Hay un testigo sintáctico con modalidad no trivial y tres nombres distintos. | [`Reports.syntactic_witness`](Audit/Logic/ReportAdequacy.lean) |
| Existe un sistema con lectura matemática fiel | Con las condiciones explícitas de `Reading`, su existencia equivale a P = NP ∧ P = PSPACE. Se permite sintaxis propia. | [`Arbitrary.unknown_iff`](Audit/Arbitrary.lean) |
| Se permiten contradicciones en la interpretación | Exigir solo que el soporte positivo de una igualdad sea correcto ya impone la misma obligación. | [`Positive.positive_iff`](Audit/Positive.lean) |
| Oráculos concretos | Para A = TQBF se prueba Pᴬ = NPᴬ = PSPACEᴬ = PSPACE. Se construye B con Pᴮ ≠ NPᴮ y Pᴮ ≠ PSPACEᴮ. | [`Verdict.relativized_results`](Audit/Verdict.lean) |
| Programa del artículo | Una consulta a TQBF decide SAT dentro del reloj `5(n+1)`. El mismo programa falla con el oráculo vacío. | [`QBF.exactly_one_query`](Audit/Query.lean), [`Verdict.oracle_algorithm`](Audit/Verdict.lean) |

Las proposiciones de complejidad se refieren al [modelo formal de dos pilas](docs/Modelo.md). Lean también verifica allí la completitud de SAT para NP y de TQBF para PSPACE mediante reducciones muchos a uno en tiempo polinómico. **Quedan abiertas las dos igualdades ordinarias y sus negaciones.**

## Leer y reproducir

1. [Auditoría del argumento y obligaciones pendientes](docs/Auditoria.md)
2. [Semántica modal, cálculos y sistemas arbitrarios](docs/Modal.md)
3. [Máquinas, reducciones, oráculos y costes](docs/Modelo.md)
4. [Verificación y alcance del kernel](docs/Verificacion.md)
5. [Índice de los 781 teoremas](docs/Indice.md) y [salida de `#print axioms`](docs/axiomas.txt)

La versión fijada en [`lean-toolchain`](lean-toolchain) es Lean 4.37.1. La biblioteca matemática utiliza `Init` de Lean. No hay dependencias externas de Lake. Con esa versión disponible, desde la raíz del repositorio se puede ejecutar lo siguiente.

```sh
lake build
lake env lean scripts/Statements.lean
lake env lean Axioms.lean
lake env lean --run scripts/Demo.lean
bash scripts/verify.sh
```

El último comando compara las salidas registradas, revisa las declaraciones de la biblioteca y repite la comprobación con `leanchecker`. Los únicos axiomas detectados son `propext`, `Classical.choice` y `Quot.sound`.

Para una primera inspección basta importar [`Audit`](Audit.lean) y consultar los dictámenes.

```lean
import Audit

#check Audit.Verdict.modal_audit
#print axioms Audit.Verdict.modal_audit
#check Audit.Arbitrary.unknown_iff
#check Audit.Verdict.relativized_results
#print axioms Audit.Verdict.relativized_results
#check Audit.Verdict.open_obligations
```

La [demostración ejecutable](docs/ejemplos.txt) incluye tablas de cuatro valores y una evaluación exhaustiva de TQBF. Para la familia de SAT con 16 variables se cuentan 65 536 hojas de búsqueda. La cota de 105 pasos para esa entrada pertenece a la máquina **con** oráculo.
