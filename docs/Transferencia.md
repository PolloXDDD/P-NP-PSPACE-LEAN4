# Qué se conserva al retirar un oráculo

[Reducción principal](Reduccion.md) · [Modelo de máquinas](Modelo.md) · [Equivalencia lógica](Equivalencia.md) · [Firmas](Dependencias.md)

[`Reduction.erasure_tasks`](../Audit/Reduction/Main.lean) reúne los resultados con A y B. En todos ellos es esencial especificar si se conserva el programa, el lenguaje o únicamente el valor de verdad de una comparación.

## La especialización a 0

`empty` es el oráculo que rechaza toda palabra. El [compilador de consultas vacías](../Audit/Simulation.lean) reemplaza `ask` por su salto negativo y `reply` por la parada negativa. La configuración resultante en cada paso coincide con la de la ejecución original con el oráculo vacío. Se conservan las ramas, el tiempo y el espacio. Eso da las equivalencias con programas sin consultas para las tres clases.

La existencia de otra implementación tiene condiciones distintas. Para un oráculo $O$, sea $L_O$ el lenguaje de sus respuestas positivas. [`Transfer.per_class`](../Audit/Transfer/Criteria.lean) demuestra las siguientes equivalencias, cada una en ambas direcciones.

| Afirmación | Condición equivalente |
| --- | --- |
| $P^O=P$ | $L_O\in P$ |
| $NP^O=NP$ | $L_O\in NP$ y $\overline{L_O}\in NP$ |
| $PSPACE^O=PSPACE$ | $L_O\in PSPACE$ |

Para NP hay que justificar tanto respuestas positivas como negativas a las consultas adaptativas. [`NP_inclusion_iff`](../Audit/Transfer/Certified.lean) da la versión con otro oráculo de destino. La cadena de ambas inclusiones está verificada en el modelo de dos pilas.

La coincidencia de las tres clases con sus respectivas versiones ordinarias equivale a $L_O\in P$. Esta propiedad difiere de la coincidencia de las tres clases **entre sí dentro de O**. [`collapse_without_erasure`](../Audit/Transfer/Criteria.lean) exhibe un oráculo para el que se verifican las igualdades relativas y $P^O\ne P$. En ese caso tampoco existe simulación universal ordinaria en tiempo polinómico. El testigo procede de EXP. El resultado no afirma que TQBF esté fuera de P.

## El lenguaje de B

[`Reduction.U`](../Audit/Reduction/Unary.lean) es exactamente

$$
U_O=\{1^n\mid \exists w\in\{0,1\}^n,\ O(w)=1\}.
$$

Se incluye $1^0=\varepsilon$. El programa tiene nueve instrucciones. Sobre una entrada unaria pregunta una sola vez, en el instante $5n+2$, y produce salida en $5n+3$. Cada palabra de longitud $n$ puede ser la conjetura de alguna rama. Las entradas no unarias se rechazan. `unary_machine` prueba la especificación completa con reloj $5(n+1)$.

[`unary_stage` y `unary_not_in_P`](../Audit/Reduction/Unary.lean) garantizan que cada candidato determinista con reloj polinómico falla en una entrada de la forma $1^n$. Junto con la pertenencia relativa se obtienen los dos primeros resultados de la tabla.

| Enunciado para el B construido | Estado | Motivo |
| --- | --- | --- |
| $U_B\in NP^B$ | Probado | Conjetura y consulta del programa unario. |
| $U_B\notin P^B$ | Probado | Diagonalización por etapas para todas las máquinas con reloj. |
| $U_B\notin P$ | Probado | Una máquina ordinaria podría ignorar B. La inclusión $P\subseteq P^B$ conserva el lenguaje. |
| $U_B\in NP$ | Pendiente | El programa unario depende de la respuesta de B. |
| $U_0\in P$ y $U_0\ne U_B$ | Probado | $U_0$ es vacío y B acepta $\varepsilon$. |

[`fixed_vs_replaced`](../Audit/Reduction/Witness.lean) separa quitar B de la máquina de quitar B de la definición de $U_B$. [`unary_same_program_fails`](../Audit/Reduction/Method.lean) prueba que, con 0, ese programa no reconoce $U_B$ con ningún reloj polinómico. Ese fallo particular no descarta otras máquinas.

La condición $U_B\in NP$ bastaría para $P\ne NP$ junto con la cota inferior probada. [`easier_bridge`](../Audit/Reduction/PositiveQuery.lean) identifica otra condición suficiente, $L_B\in NP$. No se ha establecido ninguna de esas dos pertenencias. Tampoco se afirma que una separación ordinaria implique alguna de ellas.

[`Variant.dense_failure`](../Audit/Reduction/Variant.lean) descarta la regla general que transferiría el testigo unario de cualquier oráculo separador. Para cualquier oráculo de referencia R y cualquier tabla inicial finita compatible con un oráculo dado, hay una extensión O para la que el testigo de $NP^O\setminus P^O$ cae fuera de $NP^R$. `Variant.alternative` da un ejemplo cuyo testigo queda incluso fuera de PSPACE ordinaria. **Ese O puede ser distinto de B**. Estos resultados no asignan esa cota inferior al B original.

## Tablas finitas y límites

[`Agree T U k`](../Audit/Transfer/Local.lean) significa que las respuestas coinciden en todas las palabras de longitud menor que $k$. Una sucesión se aproxima a T si para cada $k$ hay una etapa a partir de la que se da esa coincidencia. No se exige que alguna etapa coincida con T en todas las palabras simultáneamente.

| Sucesión | Longitud menor que $k$ | Longitud al menos $k$ | Clases en la etapa $k$ | Límite |
| --- | --- | --- | --- | --- |
| `cut O k` | O | 0 | Las de 0 | O |
| `tail O k` | 0 | O | Las de O | 0 |

[Cambios finitos](../Audit/Transfer/Finite.lean) prueba que modificar un número finito de respuestas conserva P, NP y PSPACE relativas. Los programas pueden cambiar con la tabla. [`opposite_limits`](../Audit/Transfer/Density.lean) da dos sucesiones decrecientes con intersección vacía. En `tail A` persisten las igualdades y en `tail B` persisten las separaciones. Ambas convergen al mismo punto 0. `every_finite_table` permite fijar previamente una lista finita de respuestas. El resultado se extiende a [observaciones adaptativas](../Audit/Transfer/Density.lean).

El fenómeno se aprecia en el programa del artículo con la entrada `01001`. La consulta `001001` tiene longitud seis. Estos resultados proceden de [la ejecución de Lean](ejemplos.txt).

| $k$ | `tail A k` | `cut A k` |
| --- | --- | --- |
| 0 | Acepta | Rechaza |
| 6 | Acepta | Rechaza |
| 7 | Rechaza | Acepta |

[`tail_threshold`](../Audit/Transfer/Program.lean) caracteriza la corrección de ese programa sobre **todas las entradas** por $k\le 6$. `first_failure` prueba además que SAT sigue en P relativa a `tail A 7`. Por tanto, el primer fallo de un programa concreto y el fracaso de una clase son cuestiones diferentes. El umbral seis depende de la codificación binaria de este repositorio.

### Orden de cuantificadores

Un testigo `a` contiene el programa y su cota. `Solves m O L a` expresa que ese testigo decide el lenguaje fijo L en el modo de recursos indicado. [`fixed_limit`](../Audit/Transfer/Witness.lean) comprueba el paso al límite cuando **un mismo testigo** funciona en etapas arbitrariamente tardías. Para cada entrada, la verificación depende de una tabla finita. El caso espacial controla las longitudes de las consultas con la cota de espacio, sin imponer un reloj temporal nuevo.

[`finite_zero_limit`](../Audit/Transfer/Compact.lean) permite una lista fija y finita de testigos. Basta que en etapas arbitrariamente tardías $i$ alguno de ellos sea correcto en todas las entradas de longitud menor que $i$. Una misma alternativa de la lista funciona arbitrariamente tarde. En contraste, [`nonuniform_counterexample`](../Audit/Transfer/Neighborhood.lean) proporciona un lenguaje fijo con algún testigo en cada etapa que no pertenece a la clase en el límite. Utiliza otro oráculo diagonal. El mero permiso para cambiar de programa y cota en cada etapa altera la inferencia.

## Dos interpretaciones modales de los oráculos

1. En [`checked`](../Audit/Transfer/Accessible.lean) la accesibilidad exige simulaciones polinómicas en ambas direcciones. Coincide con conservar las tres clases. El apoyo positivo de una comparación certifica la igualdad en ese mundo. El negativo registra separaciones arbitrariamente próximas. `checked_objection_not_separation` prueba que hay objeción en A a pesar de su igualdad verificada. `accessible_A` demuestra que hacer accesible A desde 0 ya equivale al objetivo ordinario completo.
2. En [`nearby`](../Audit/Transfer/Reports.lean) la accesibilidad relaciona oráculos que difieren en un conjunto finito. La valuación registra informes positivos y negativos de puntos arbitrariamente próximos. Una respuesta a una palabra concreta es bivalente. Para una comparación de clases hay ambos signos en todo punto. Para un programa y una cota fijos, el apoyo positivo certifica que ese testigo funciona en el punto considerado.

[`modal_erasure`](../Audit/Transfer/Reports.lean) comprueba una regla condicional para este segundo modelo. Su premisa es la necesidad de que **el mismo** programa y la misma cota resuelvan el mismo lenguaje. `robust_spec` muestra que tal premisa equivale a que ese testigo funcione con todos los oráculos. `modal_A_criteria` y `unary_modal_iff` calculan la fuerza exacta de pedir que exista el testigo correspondiente. Son equivalencias verificadas. La auditoría deja abierta la existencia de esos testigos para las preguntas ordinarias del artículo.
