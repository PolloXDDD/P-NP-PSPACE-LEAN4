# Máquinas, clases de lenguajes y oráculos

[Auditoría del argumento](Auditoria.md) · [Reducción](Reduccion.md) · [Transferencia](Transferencia.md) · [Índice](Indice.md)

## Convenciones y alcance

El artículo identifica A con TQBF y describe B por su efecto sobre P y NP. No fija un alfabeto, una máquina o un convenio de coste. El repositorio concreta esos datos mediante control finito y dos pilas binarias. Las afirmaciones verificadas se refieren a estas definiciones.

Una máquina de dos pilas es una representación habitual de la computación por cinta. La parte situada a la izquierda de la cabeza se puede guardar en orden inverso en una pila y el resto en la otra. En sentido inverso se pueden guardar las pilas en cintas, con un marcador del extremo. Con oráculos importan también la copia de la consulta y el espacio de su representación. La biblioteca no incluye un teorema de equivalencia con otra formalización de máquinas de Turing. Esta observación de contexto queda fuera de las pruebas del kernel.

### Control y coste

[`Machine.lean`](../Audit/Machine.lean) define `Word = List Bool`, `Language = Word → Prop`, `Class = Language → Prop` y `Oracle = Word → Bool`. Las clases se igualan extensionalmente. Un oráculo es una función total sin requisito previo de computabilidad.

* Un programa es una lista finita de instrucciones. La configuración contiene el contador de programa, las pilas `x` e `y` y una salida `Option Bool`. El estado inicial tiene la entrada en `x`, `y` vacía y contador cero.
* Las instrucciones son saltos, escritura o extracción de un bit, elección binaria, consulta y parada. Una dirección inválida produce un bucle. Al alcanzarse una salida, el estado queda fijo. `out_unique` demuestra que dos observaciones de parada en la misma ejecución concuerdan.
* Cada instrucción cuesta un paso. `ask` consulta la palabra actual de `x` sin destruirla y elige una rama. `reply` devuelve directamente el bit del oráculo y se detiene. Escribir o transformar la palabra de consulta cuesta los pasos correspondientes. La entrada ya está disponible en `x` al empezar.
* El espacio es `x.length + y.length`. Incluye la entrada y la consulta. En `Compiler.run_pc` se acota el contador por una constante del programa. `space_run` y `query_length` acotan el crecimiento tras $t$ pasos por $n+t$.
* Una rama es una función de tiempo en bits. Solo `coin` consulta la elección del paso actual. El modo determinista fija todos los bits en cero. [`finite_paths`](../Audit/Compiler/Nondeterminism.lean) demuestra que basta el prefijo finito que cabe en el reloj.

El tiempo de ejecución del intérprete de Lean en un ordenador físico no forma parte del coste abstracto de estas instrucciones.

### Clases y reducciones

[`Classes.lean`](../Audit/Classes.lean) emplea cotas $p(n)=c(n+1)^d$, con $c,d$ naturales independientes de la entrada y de la rama. Este formato da una familia de cotas superiores polinómicas.

| Notación | Definición | Condición sobre el programa y la cota que deben existir |
| --- | --- | --- |
| Pᴼ | `PWith O`, `DTime` | Para cada entrada hay salida al observar el reloj y se acepta exactamente el lenguaje. |
| NPᴼ | `NPWith O`, `NTime` | Todas las ramas se detienen dentro del reloj. Hay una rama aceptante exactamente en las entradas del lenguaje. |
| PSPACEᴼ | `PSPACEWith O`, `DSpace` | El programa determinista se detiene en toda entrada, respeta la cota de espacio en todo instante y acepta exactamente el lenguaje. |

Las clases ordinarias se definen con `empty`, que siempre responde negativamente. En [`Simulation.lean`](../Audit/Simulation.lean), `withoutQueries` sustituye `ask` por su salto negativo y `reply` por `halt false`. `run_withoutQueries` certifica la traza. Las equivalencias `ordinary_P`, `ordinary_NP` y `ordinary_PSPACE` exigen alternativamente una máquina **sin instrucciones de consulta**. Así se justifica el uso del oráculo vacío en el modelo ordinario.

En [`Reduction.lean`](../Audit/Reduction.lean), `Reduces L K` requiere un programa sin oráculo que se detenga dentro de un reloj polinómico y escriba una palabra $f(x)$ en `x` con $L(x)\leftrightarrow K(f(x))$. `CompleteFor C K` exige pertenencia a C y una reducción de cada lenguaje de C. El programa `endQuery` transforma la parada del transductor en una consulta final. De aquí sale `hard_lower`.

### Realización de operaciones auxiliares

Las construcciones de complejidad deben escribir fórmulas, copiar datos, recorrer árboles y simular programas. Para controlar estos costes, [`Compiler/Code`](../Audit/Compiler/Code.lean) compila un lenguaje auxiliar a las mismas instrucciones de las dos pilas. [`Execution`](../Audit/Compiler/Execution.lean) justifica los desplazamientos del código y el uso de tiempo o de espacio. La composición secuencial suma tiempos y puede tomar el máximo para espacio.

[`Can`](../Audit/Compiler/Computable.lean) exige un fragmento fijo y una cota polinómica para toda entrada codificada. `Works` exige que el sufijo de trabajo de quien llama se preserve. La codificación de un par precede cada bit del primer componente por `0`, escribe `1` como delimitador y a continuación el segundo componente. [`Trace`](../Audit/Compiler/Loop.lean) registra las iteraciones, la terminación y la cota de los estados intermedios. [`Realization`](../Audit/Compiler/Realization.lean) convierte estas pruebas en testigos de pertenencia a clases y de reducciones.

## SAT con una consulta a TQBF

[`QBF.lean`](../Audit/QBF.lean) define las matrices booleanas, el alcance de las variables y los cuantificadores. La evaluación booleana de estas fórmulas pertenece al problema computacional SAT o TQBF. La lógica modal del artículo opera en otro nivel, sobre las afirmaciones de igualdad entre clases.

| Construcción | Codificación binaria prefija |
| --- | --- |
| Número $i$ | $0^i1$ |
| Variable $x_i$ | `00` y el número $i$ |
| Negación, conjunción y disyunción | `01`, `10` y `11` seguidos de los operandos |
| SAT | Número de variables y matriz |
| TQBF | Un bloque `00` por existencial o `01` por universal, luego `1` y la matriz |

Se comprueba el alcance de todos los índices. SAT requiere una asignación de la longitud declarada. TQBF requiere una fórmula cerrada en forma prenexa. Los cuantificadores se aplican en el orden del prefijo. Se demuestra la unicidad de las codificaciones. La palabra vacía, los índices libres y las codificaciones inválidas se excluyen de los lenguajes.

`expand` duplica los ceros iniciales de cualquier palabra. En una instancia válida convierte el número de variables en una sucesión de cuantificadores existenciales y preserva la matriz. [`sat_iff_tqbf`](../Audit/QBF.lean) demuestra la equivalencia en **todas** las palabras, incluidas las mal formadas. El tamaño de la imagen es a lo sumo el doble del original.

El [transductor](../Audit/SAT.lean) tiene siete instrucciones. Cuenta los ceros en la pila auxiliar, restaura el delimitador si existe y devuelve dos ceros por cada marca. [`exactly_one_query`](../Audit/Query.lean) prueba que, con cualquier oráculo, hay un único instante de consulta, la palabra en ese instante es `expand x` y la consulta ocurre antes de $5(n+1)$ pasos. La siguiente transición devuelve la respuesta.

En [`Examples.concrete_difference`](../Audit/Examples.lean), $x_0$ se codifica como `01001`. La pregunta `001001` expresa $\exists x_0\,x_0$. Al observarlo tras 30 pasos, el programa ya ha aceptado con TQBF y ha rechazado con `empty`. El estado de parada es absorbente. [`same_program_fails`](../Audit/SAT.lean) demuestra que cambiar solo el reloj no repara ese programa.

### Evaluación ordinaria de la consulta

A se define en la metateoría como función característica de TQBF. [`Executable.treeCheck_eq_A`](../Audit/Executable.lean) demuestra su igualdad extensional con un evaluador ejecutable. El [lector de matriz](../Audit/QBF/Reader.lean) consume texto y conserva un invariante sobre los operadores pendientes. [`drive_spec`](../Audit/QBF/MatrixSpace.lean) demuestra que un rango decreciente basta para ejecutar el lector. El [lector del prefijo](../Audit/QBF/Prefix.lean) y la [evaluación del árbol](../Audit/QBF/Space.lean) tratan los cuantificadores.

`Executable.measured` cuenta las hojas de una evaluación que visita completos ambos subárboles. Para una matriz codificada con $m$ variables en SAT, `exact_leaves` obtiene $2^m$. En la familia $x_0$ con $m\ge 1$ variables declaradas, la longitud de entrada es $m+4$. `exhaustive_cost` demuestra que el número de hojas de ese recorrido supera cualquier reloj polinómico en entradas satisfacibles arbitrariamente grandes.

| Variables | Bits de entrada | Cota de pasos con oráculo | Hojas del recorrido completo |
| --- | --- | --- | --- |
| 1 | 5 | 30 | 2 |
| 4 | 8 | 45 | 16 |
| 8 | 12 | 65 | 256 |
| 16 | 20 | 105 | 65 536 |

La última columna cuenta hojas de un procedimiento específico. No es una medición en segundos ni una cota inferior para todo algoritmo de SAT. Las variables adicionales de esta familia pueden quedar sin usar. El ejemplo ilustra precisamente el coste del recorrido elegido.

## Pruebas de completitud

### SAT es NP-completo

* **Pertenencia.** [`Cook/Guess`](../Audit/Cook/Guess.lean) y [`Verifier`](../Audit/Cook/Verifier.lean) construyen una máquina que adivina un certificado de longitud igual a la entrada y verifica la pareja preservando los datos. [`Cook.verify_spec`](../Audit/Cook/Complete.lean) usa los primeros bits necesarios de ese certificado. Se comprueba el coste polinómico de la lectura y la parada de todas las ramas.
* **Dureza.** Para una máquina y un reloj $t=p(n)$, [`Cook/Tableau`](../Audit/Cook/Tableau.lean) escribe $t+1$ filas de configuraciones con capacidad $n+t+1$ por pila. Una disyunción expresa las dos elecciones de cada paso. Se comprueban la fila inicial, las transiciones y el bit de aceptación final. El estado absorbente permite rellenar el historial después de la parada.
* **Uniformidad.** [`build_reduction` y `sat_hard`](../Audit/Cook/Hard.lean) producen la reducción por el compilador y justifican su coste. [`sat_complete` y `ordinary_iff_sat`](../Audit/Cook/Complete.lean) cierran la prueba y la equivalencia con la cuestión ordinaria.

### TQBF es PSPACE-completo

* **Pertenencia.** La evaluación de [`Compiler/Tree`](../Audit/Compiler/Tree.lean) recorre el árbol en profundidad y reutiliza espacio. [`truthTree_spec`](../Audit/QBF/Space.lean) relaciona el árbol con los cuantificadores. `treeCheck_space` y `tqbf_in_PSPACE` aportan la cota y la máquina.
* **Reloj para espacio acotado.** Para $s=p(n)+1$, [`space_clock`](../Audit/Hardness/Clock.lean) cuenta configuraciones en ejecución. Si una máquina determinista que termina repitiese un estado antes de parar, se produciría un ciclo. El número de estados se acota por $2^k$ con $k=\operatorname{cap}(M)+1+2(s+1)$.
* **Transiciones.** [`Blocks`](../Audit/Hardness/Blocks.lean) codifica cada configuración con dos bits de salida, indicadores de control y, para cada pila, máscaras de presencia y datos. El ancho es la longitud del programa más $2+4s$. [`eval_transition`](../Audit/Hardness/Transition.lean) identifica una transición real a partir de una configuración representada.
* **Alcanzabilidad.** Para verificar $2^{j+1}$ pasos se cuantifica existencialmente un punto medio. Un bit universal selecciona la primera o la segunda mitad. Unos bloques existenciales copian los extremos elegidos y una sola copia del comprobador de nivel $j$ verifica la mitad. [`checks_iff`](../Audit/Hardness/Reach.lean) prueba por inducción la correspondencia con la trayectoria de la máquina. Esta organización evita duplicar el texto recursivo.
* **Reducción.** [`reduce_correct`](../Audit/Hardness/Reduction.lean) prueba la equivalencia semántica y [`build_reduce`](../Audit/Hardness/BuildReach.lean) certifica por separado la construcción en tiempo polinómico de la palabra de salida. [`tqbf_complete`](../Audit/Results.lean) une los resultados.

## Qué se obtiene con A

Para todo oráculo $O$ se verifican las inclusiones

$$
\mathrm P^O\subseteq\mathrm{NP}^O\subseteq\mathrm{PSPACE}^O.
$$

La primera usa el modo determinista en todas las ramas. La segunda [simula los prefijos de elecciones](../Audit/Compiler/Nondeterminism.lean) con un recorrido en profundidad. Para $A=\mathrm{TQBF}$ la dureza de TQBF y una consulta al final de la reducción dan $\mathrm{PSPACE}\subseteq\mathrm P^A$.

En la otra dirección, las consultas de una máquina de espacio polinómico tienen longitud polinómica. La [sustitución de consultas](../Audit/Compiler/Simulation.lean) implementa el decisor de TQBF reutilizando espacio entre llamadas. Levantar un programa ordinario es inmediato eliminando sus consultas al oráculo vacío. Así se obtiene $\mathrm{PSPACE}^A=\mathrm{PSPACE}$. [`Results.A_chain`](../Audit/Results.lean) cierra la cadena

$$
\mathrm P^A=\mathrm{NP}^A=\mathrm{PSPACE}^A=\mathrm{PSPACE}.
$$

Decidir TQBF con una única consulta al propio oráculo solo prueba TQBF ∈ Pᴬ. Los pasos adicionales anteriores son los que justifican la igualdad entre clases.

## Construcción de B

La [máquina no determinista](../Audit/Separation/Guess.lean) para `ExistsLength O` acepta $x$ cuando existe una palabra de longitud $|x|$ a la que $O$ responde sí. Adivina sus bits y consulta. El reloj es lineal. Para construir un B que derrote a todo candidato determinista polinómico se utiliza [diagonalización por extensiones finitas](../Audit/Separation/Diagonal.lean).

1. Se [enumeran](../Audit/Separation/Enumeration.lean) los pares de programa y reloj. La primera tabla fija la respuesta positiva a la palabra vacía, que TQBF rechaza.
2. En cada etapa se elige una [longitud nueva](../Audit/Separation/Counting.lean) $n$ con $t=p(n)<2^n$. Se ejecuta el candidato sobre $1^n$ con respuestas negativas para las palabras aún libres.
3. En los primeros $t$ instantes se observan a lo sumo $t$ palabras en la pila de consulta. Se elige una palabra $u$ de longitud $n$ ausente de la traza. Si el candidato acepta, se mantienen negativas todas las de longitud $n$. En otro caso se hace positiva $u$.
4. Se fijan todas las respuestas hasta longitud $n+t$, incluidas las negativas. `det_agrees` garantiza que las consultas adaptativas conservan la traza. Esto preserva cada derrota en las etapas posteriores.
5. `B_agrees` demuestra que el oráculo límite concuerda con cada segmento. `witness_not_in_P` y `witness_in_NP` dan un lenguaje concreto de NPᴮ fuera de Pᴮ. La inclusión en PSPACEᴮ da también Pᴮ ≠ PSPACEᴮ.

El candidato de cada etapa se obtiene con `enumerate`, que invierte un emparejamiento de naturales mediante raíz cuadrada. La [longitud elegida](../Audit/Separation/Counting.lean) es $2^{\ell+c+d+4}$, con $\ell$ el límite anterior y $c,d$ los parámetros del reloj. `missing` busca en una lista finita de palabras. [`readAt`](../Audit/Separation/Diagonal.lean) devuelve la respuesta de la primera tabla que ya cubre la entrada. La longitud de la entrada acota el número de avances necesarios, pues el límite de la etapa $i$ es al menos $i$. `B_spec` y `B_agrees` justifican el oráculo resultante. Estas definiciones son ejecutables en Lean. El [ejemplo](ejemplos.txt) evalúa la etapa 0, con longitud nueva 16 y reloj cero.

El [programa unario](../Audit/Reduction/Unary.lean) comprueba además que la entrada sea de la forma $1^n$. A diferencia de `ExistsLength`, rechaza cualquier palabra que contenga un cero. Ambos predicados coinciden en las entradas de la diagonalización. `unary_separation` verifica el testigo exacto del artículo y [`fixed_vs_replaced`](../Audit/Reduction/Witness.lean) mantiene separado el papel del oráculo en el lenguaje y en la ejecución.

La existencia del código de B en Lean no certifica un coste polinómico para B en las máquinas del artículo. El [oráculo diagonal de `Article`](../Audit/Article.lean) es un ejemplo independiente que refuta una eliminación de todos los oráculos incluso con espacio polinómico. El [oráculo de `Variant`](../Audit/Reduction/Variant.lean) también es distinto en su construcción y en las garantías que se prueban. No se transfiere su cota inferior al B original.

## Cuatro significados de simular

| Requisito | Teorema comprobado |
| --- | --- |
| Mantener la misma ejecución de cada programa, o solo su aceptación | [`sameBehavior_iff` y `sameAcceptance_iff`](../Audit/Simulation.lean) caracterizan exactamente al oráculo vacío. |
| Reproducir en tiempo polinómico las respuestas de este programa de SAT con algún programa ordinario | [`implementation_iff_np`](../Audit/Verdict.lean) equivale a P = NP. |
| Para cada decisor polinómico con O, encontrar algún decisor ordinario polinómico para el mismo lenguaje | [`simulation_iff`](../Audit/Results.lean) equivale a que el lenguaje del oráculo esté en P. Para A equivale a la cadena ordinaria completa. |
| Simular cada configuración de toda máquina durante un número arbitrario de pasos, con un programa y un polinomio comunes | [`Universal.simulator_iff`](../Audit/Universal/Change.lean) caracteriza la existencia de ese simulador. [`Universal.universal_simulator`](../Audit/Universal/Run.lean) lo verifica cuando conserva el oráculo de la máquina simulada. |

La tercera fila tiene cuantificadores «para cada programa, reloj y lenguaje, existen un programa y un reloj». No exige un compilador efectivo que devuelva esos dos testigos a partir del primero. La última fila sí cuantifica primero sobre un único simulador. La [auditoría de las garantías comunes](Reduccion.md) especifica la codificación de la entrada y la cota comprobada.

## Referencias conceptuales

* S. A. Cook, [*The complexity of theorem-proving procedures*](https://doi.org/10.1145/800157.805047), 1971.
* L. J. Stockmeyer y A. R. Meyer, [*Word problems requiring exponential time*](https://doi.org/10.1145/800125.804029), 1973.
* T. Baker, J. Gill y R. Solovay, [*Relativizations of the P =? NP Question*](https://doi.org/10.1137/0204037), 1975.

Las citas orientan la lectura histórica. Las reducciones, los testigos y las cotas utilizados por el kernel están demostrados en Lean.
