# Punto de recuperación

La rama `audit/relativization` conserva el avance de la auditoría. El README principal de `main` ya está en inglés.

- Para recuperar el código, clona el repositorio y ejecuta `git switch audit/relativization`.
- Con Lean 4.37.1 ejecuta `lake build`, `lake env lean Axioms.lean` y `lake env lean scripts/Check.lean`.
- El punto de entrada actual es [Reduction/Main](../Audit/Reduction/Main.lean). El inventario y las respuestas de Lean reflejan esta compilación.
- Se verificaron las leyes de cuantificación, el lenguaje unario, el simulador universal, las transferencias con oráculo vacío, los dos ensayos modales sobre la ausencia de barrera, los oráculos completos y los ejemplos de jerarquía.
- Los dos cálculos sintácticos, su corrección y completitud, el análisis de sistemas desconocidos, los criterios por clase y los enunciados también se han verificado.
- El [árbol tipado](../Audit/Reduction/Derivation.lean) exhibe las derivaciones de los dos signos y demuestra que no se obtiene la igualdad en B, aun con la contradicción explícita.
- La [derivación](Derivacion.md) se reproduce con `lake env lean --run scripts/Proof.lean`. Se verificaron los mínimos del árbol y las premisas necesarias y suficientes en el cálculo completo.
- La [tabla de cinco cálculos y ocho subconjuntos](calculos.tsv) se imprime con `lake env lean --run scripts/Compare.lean`. La corrección de 14 respuestas en cada caso se prueba en [Experiment](../Audit/Reduction/Experiment.lean). [Sources](../Audit/Reduction/Sources.lean) estudia las consecuencias de conservar intactas las dos fuentes.
- El [visor interactivo](Prueba.html) permite retirar cada premisa y cambiar de cálculo. Los [ejemplos ejecutables](ejemplos.txt) incluyen la primera etapa de B y el corte de la consulta de SAT.
- [Equivalence](../Audit/Reduction/Equivalence.lean) distingue el bicondicional material y el intercambio por secuentes. El control aislado del commit `58fd901` aceptó la biblioteca en los seis verificadores antes de esta ampliación.
- La [lectura fuerte de la equivalencia](../Audit/Reduction/Identification.lean) admite ambas reglas y el bicondicional material. La objeción regresa a A y falla la corrección en las fuentes originales. La rama incluye las 1 511 consultas de axiomas actualizadas.
- Ya se puede revisar la [firma y las dependencias](Dependencias.md) de cada teorema desde el [índice](Indice.md). La última comprobación aislada se está ejecutando en la biblioteca de `021d78b`.
- Se documentaron la [reducción](Reduccion.md), las [tres lecturas de la equivalencia](Equivalencia.md) y los [límites de la transferencia](Transferencia.md). Quedan pendientes los informes desde una copia limpia. Los registros antiguos de `compilacion.txt` y `lake-check.json` corresponden a la versión anterior.
- Las afirmaciones ordinarias P frente a NP y P frente a PSPACE siguen abiertas.
