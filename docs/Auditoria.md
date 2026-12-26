# Auditoría del argumento

[Inicio](../README.md) · [Reducción principal](Reduccion.md) · [Árbol modal](Derivacion.md) · [Máquinas](Modelo.md) · [Dependencias](Dependencias.md)

## Qué se ha comprobado

El artículo *Proving P=NP=PSPACE Through Relativization in Paraconsistent Logic* propone seleccionar un oráculo que produzca una igualdad y trasladar esa igualdad al caso ordinario. La cuestión lógica es si esa selección y ese traslado son inferencias válidas. La cuestión matemática es qué habría que probar para que la fórmula resultante exprese una igualdad extensional de clases de lenguajes.

La auditoría parte del texto facilitado por su autor. El texto no especifica reglas, conectivos modales, marcos ni codificación de máquinas. Se comparan varios cálculos modales paraconsistentes y se analiza la cuantificación sobre **al menos un sistema**, incluso con otro lenguaje. Estas elecciones de formalización se distinguen de las afirmaciones del texto.

El dictamen sobre el artículo original es [`Audit.Verdict.modal_audit`](../Audit/Verdict.lean#L24). La [reducción ampliada](Reduccion.md) tiene como punto de entrada [`Audit.Reduction.main_reduction`](../Audit/Reduction/Main.lean). Se pueden consultar las [firmas y dependencias de todos los resultados](Dependencias.md). Los dictámenes principales tienen tipos cerrados y no reciben como hipótesis las igualdades ordinarias.

## Reconstrucción

En [`Argument`](../Audit/Argument.lean), $p$ designa la comparación de P con NP y $q$ la comparación de P con PSPACE. Ambas se evalúan en un punto. El operador $@_i$ cambia el punto de evaluación al nombre $i$. El nombre $o$, también escrito 0, denota el mundo ordinario, $A$ el de TQBF y $B$ el del oráculo que separa las clases. La negación $¬$ en las fórmulas siguientes es la conectiva de la lógica objeto.

| Parte | Fórmula | Definición |
| --- | --- | --- |
| Primer argumento | $@_A p,\, ¬@_B p$ | `barrier` |
| Las tres premisas del artículo | $\Gamma = \{ @_A q,\, @_A p,\, ¬@_B p \}$ | `premises` |
| Conclusión conjunta | $G = @_o p \land @_o q$ | `goal` |

En [`Article.comparisonAt`](../Audit/Article.lean), la interpretación de $p$ en un oráculo $O$ es `PWith O = NPWith O`. La de $q$ es `PWith O = PSPACEWith O`. [`Article.conclusion_chain`](../Audit/Article.lean) prueba que la conjunción ordinaria equivale a P = NP y NP = PSPACE.

## Seguimiento del texto

| Paso del artículo | Dictamen | Comprobación en Lean |
| --- | --- | --- |
| Una proposición puede sostenerse junto con su negación. | Posible en la lógica objeto. La contradicción local no permite derivar cualquier otra fórmula. | [`Modal.non_explosion` y `modal_non_explosion`](../Audit/Modal/Laws.lean) |
| Existen A y B con resultados opuestos. | Verificado para dos oráculos distintos construidos en el repositorio. | [`Results.relativized_barrier`](../Audit/Results.lean), [`Article.distinct_oracles`](../Audit/Article.lean) |
| La coexistencia de esos resultados produce una contradicción clásica. | Los índices difieren. Los dos resultados se cumplen en una misma interpretación bivalente y ninguna fórmula tiene allí los dos soportes. | [`Verdict.consistent_premises`](../Audit/Verdict.lean), [`OracleWorlds.modal_profile`](../Audit/OracleWorlds.lean#L35) |
| Se selecciona Pᴬ = NPᴬ. | La proyección es válida y conserva el índice A. También puede seleccionarse la otra premisa. | [`Argument.choose_A` y `choose_B`](../Audit/Argument.lean), [`Modal.selection_derivable`](../Audit/Logic/Adequacy.lean) |
| La posibilidad de verdades opuestas justifica quitar A. | La inferencia falla en el cálculo base. También falla si se añade la negación de la igualdad **en A** y si se refuerzan las posibilidades. | [`Argument.even_with_contradiction`](../Audit/Argument.lean), [`Modal.strengthened_underivable`](../Audit/Logic/Adequacy.lean) |
| «The algorithm is SAT with a TQBF oracle.» | Se verifican un transductor ordinario, una consulta exacta, el reloj y la respuesta para toda palabra. | [`QBF.sat_with_tqbf`](../Audit/SAT.lean), [`QBF.exactly_one_query`](../Audit/Query.lean) |
| La completitud de TQBF da Pᴬ = PSPACEᴬ. | Resultado verificado. La prueba incluye la reducción desde PSPACE y la simulación de consultas en espacio polinómico. | [`Results.tqbf_complete`, `hardness_direction` y `A_chain`](../Audit/Results.lean) |
| «The behavior of machines with oracles would be exactly the same as in the world without oracles.» | La invariancia del mismo programa y la de su aceptación fallan para A. Permitir cambiar de programa conduce a otra obligación. | [`Verdict.oracle_algorithm`](../Audit/Verdict.lean#L116), [`Results.simulation_A_iff`](../Audit/Results.lean) |
| Se concluye P = NP = PSPACE. | Existe un cálculo paraconsistente que deriva la fórmula. La corrección del paso hacia las clases ordinarias sigue pendiente. | [`Reports.syntactic_witness`](../Audit/Logic/ReportAdequacy.lean#L39), [`Arbitrary.unknown_iff`](../Audit/Arbitrary.lean#L90) |

## El papel exacto de la equivalencia

El artículo puede entender la equivalencia como un bicondicional material, como dos reglas con las premisas ya disponibles o como una identificación válida para cualquier fórmula. [Equivalencia](Equivalencia.md) muestra que las tres lecturas tienen consecuencias diferentes.

* Con el bicondicional material, una objeción al antecedente puede sostener el condicional aunque falte apoyo a la conclusión. [`detachment_iff`](../Audit/Reduction/Equivalence.lean) da la condición exacta para poder separar el consecuente para todo valor de destino.
* En un cálculo con identidad, debilitamiento y corte, el intercambio con contexto entre una premisa ya demostrada y la meta tiene la fuerza de la meta. [`article_iff`](../Audit/Reduction/Equivalence.lean) aplica esta observación a las dos comparaciones.
* Se verificó un [cálculo con identificación de A y 0](../Audit/Reduction/Identification.lean). Intercambiar también las fórmulas negativas obliga a devolver a A la objeción recibida en 0. En la interpretación de las máquinas, la igualdad en A ya está probada. Así se localiza un fallo de corrección en una fuente conocida.

## Dos posibilidades y una contradicción

En el modelo concreto todos los oráculos son accesibles. Para $c=p$ y para $c=q$ están verificadas las fórmulas

$$
\Box\Diamond c,\qquad \Box\Diamond\neg c.
$$

En cada caso A proporciona el primer testigo y B el segundo. La fórmula $\Diamond(c\land\neg c)$ pediría **un mismo oráculo** con los dos signos. [`not_a_possible_contradiction`](../Audit/OracleWorlds.lean) demuestra que esa fórmula carece de soporte positivo en el modelo concreto. La prueba usa solo la bivalencia de la interpretación matemática canónica de la igualdad. Más adelante se permite que la propia interpretación tenga contradicciones.

La barrera de relativización concierne a los métodos que conservarían su conclusión al añadir un mismo oráculo arbitrario a las clases comparadas. B impide que una prueba uniforme de la igualdad funcione para todo oráculo y A impide lo mismo para una prueba uniforme de la separación. Esto deja abierta la investigación mediante métodos que usen otras propiedades de la computación ordinaria.

## Un mismo ejemplo en dos cálculos

Se puede comprobar la forma proposicional de la inferencia sin decidir las preguntas abiertas. Considérese esta **valuación de prueba**, con acceso universal. Los pares codifican «apoyo positivo, apoyo negativo». Así, `10` significa solo verdadero, `01` solo falso, `11` ambos y `00` ninguno.

| Punto | $p$ local | $q$ local | $p$ con recepción | $q$ con recepción |
| --- | --- | --- | --- | --- |
| A | `10` | `10` | `10` | `10` |
| B | `01` | `01` | `01` | `01` |
| Ordinario | `01` | `01` | `11` | `11` |

* En el cálculo base las tres premisas están designadas y la conclusión conjunta carece de apoyo positivo. Cambiar los dos valores ordinarios a `10` conserva las premisas e impide inferir las separaciones ordinarias. [`free_ground`](../Audit/Argument.lean) permite elegirlos libremente.
* En el cálculo de recepción, el punto ordinario reúne por separado los dos signos de los informes accesibles. La conclusión pasa a tener apoyo positivo y conserva el negativo. Los valores de A y B siguen siendo distintos. [`Reception.directed_witness`](../Audit/Reception.lean#L81) y [`Reports.syntactic_witness`](../Audit/Logic/ReportAdequacy.lean#L39) verifican esta conducta para el sistema, además del ejemplo.

La fila ordinaria local pertenece al contraejemplo proposicional. **No establece P ≠ NP ni P ≠ PSPACE.** Se puede reproducir la tabla con `lake env lean --run scripts/Demo.lean` y comparar [la salida guardada](ejemplos.txt).

El [explorador interactivo](Explorador.html) ofrece las cuatro opciones de cada una de las seis entradas. En el marco fijo de tres mundos hay 4 096 valuaciones. El evaluador encuentra 512 que designan las tres premisas. Entre ellas hay 384 contraejemplos a la inferencia local y ninguno en recepción. Estos recuentos son resultados del programa de ejemplos. La prueba para marcos arbitrarios se hace por separado.

El caso con recepción permite precisar el coste de «elegir» la respuesta favorable. [`Operational.reported_answer`](../Audit/Operational.lean#L58) exhibe una observación de una ejecución real, de duración acotada. Su aceptación recibe los dos signos en la semántica de informes. Al ejecutar el programa con el oráculo vacío, la salida es `some false`. Seleccionar el signo positivo en el registro de informes no modifica la ejecución.

El [árbol completo](Derivacion.md) especifica los pasos y la procedencia de las hojas. [`Inbox.exact_goal` e `Inbox.exact_joint`](../Audit/Reduction/Provenance.lean) distinguen qué premisas hacen falta para la conclusión positiva y para la conjunción con la objeción. La cota mínima de tres recepciones se demuestra solo para el fragmento tipado. Las condiciones sobre las premisas se prueban para el cálculo reforzado completo.

## «Aunque sea un sistema conocido o desconocido»

Lean verifica la existencia literal mediante [`Arbitrary.unknown_exists`](../Audit/Arbitrary.lean#L74). El testigo modal más informativo es el de recepción. Su regla se aplica a cada literal con independencia del nombre del problema. El cálculo no contiene una regla que mencione P, NP, PSPACE, SAT o TQBF.

La interpretación matemática añade una condición verificable. Si un sistema designa que dos clases son iguales, ¿se sigue que contienen exactamente los mismos lenguajes? La interfaz [`Arbitrary.Reading`](../Audit/Arbitrary.lean) fija el significado de cada comparación, permite expresar separaciones, proyecta conjunciones y exige que las derivaciones preserven la designación. Admite objeciones simultáneas a igualdades verdaderas. El sistema puede tener cualquier tipo de fórmulas representable en Lean.

Con esas condiciones se demuestra

$$
\text{Existe un sistema paraconsistente con lectura fiel que deriva }G\text{ desde }\Gamma
\quad\Longleftrightarrow\quad
(\mathrm P=\mathrm{NP})\land(\mathrm P=\mathrm{PSPACE}).
$$

La dirección hacia la derecha aplica corrección a premisas ya verificadas sobre las máquinas. Para la otra dirección se construye una semántica por agrupación de fuentes. El [detalle de la prueba](Modal.md) explica el papel de cada hipótesis. [`Positive.positive_necessity`](../Audit/Positive.lean) obtiene la dirección necesaria con una exigencia más débil, limitada al soporte positivo de las igualdades. [`Positive.glut_iff`](../Audit/Positive.lean) admite expresamente una contradicción sobre cada comparación en A.

Esta equivalencia localiza la obligación pendiente. Demostrar solo el lado existencial sin condición de corrección acredita una propiedad del cálculo elegido. La lectura fiel requiere además una justificación que conecte los informes con los lenguajes decididos.

La dirección negativa necesita otra distinción. Designar una objeción no basta para afirmar una separación extensional. [`Unknown.unknown_negative_iff`](../Audit/Reduction/Unknown.lean) exige certificación de las objeciones y caracteriza la existencia correspondiente por P ≠ NP. `unknown_bare` permite derivar ambos signos sin ese contrato. `no_pair` demuestra que las dos lecturas certificadas opuestas son incompatibles, incluso permitiendo sistemas diferentes.

## Obligaciones matemáticas pendientes

| Lo que se quiere obtener | Caracterización probada | Qué queda por establecer |
| --- | --- | --- |
| P = NP | `P SAT` | Un decisor ordinario de SAT con tiempo polinómico para toda entrada, o una prueba de su existencia. |
| P = PSPACE y, por inclusión, la cadena completa | `P TQBF` | Un decisor ordinario de TQBF con tiempo polinómico, o una prueba de su existencia. |
| Trasladar la comparación de A al mundo ordinario con A fijo | `concreteTransfer c ↔ comparisonAt empty c` | Justificar la comparación ordinaria correspondiente. |
| Reproducir todas las respuestas del programa de SAT con otro programa ordinario | `OrdinarySATImplementation ↔ P = NP` | Permitir cambiar el programa no proporciona la prueba de la cota. |
| Obtener P ≠ NP usando el testigo unario de B | [`UnaryBridge ↔ NP (U B)`](../Audit/Reduction/Witness.lean) | La cota `¬P (U B)` ya está probada. La pertenencia a NP ordinaria sigue abierta. |
| Justificar la contraposición desde B por la ley positiva | [`EqualityLaw .np ↔ P ≠ NP`](../Audit/Reduction/Quantifiers.lean) | El paso lógico es válido bajo esa ley. Falta la ley para la comparación ordinaria. |
| Simular en tiempo polinómico todos los lenguajes de Pᴬ | `PolynomialSimulation A ↔ ordinaryConclusion` | Construir o demostrar las simulaciones en el modelo ordinario. |

Las equivalencias anteriores están en [`Verdict.open_obligations`](../Audit/Verdict.lean#L134) y [`Verdict.oracle_algorithm`](../Audit/Verdict.lean#L116). El transporte para **todo** oráculo sí se refuta en [`Results.no_uniform_transfer`](../Audit/Results.lean). El caso fijo de B da [`Article.B_transfer_price`](../Audit/Article.lean), que equivale a la separación ordinaria para P frente a NP.

Los resultados son sobre existencia matemática. Una demostración teórica de pertenencia a P podría bastar sin entregar un ejecutable. La llamada a una caja negra con coste unitario requiere su propia justificación cuando se cambia al modelo ordinario.
