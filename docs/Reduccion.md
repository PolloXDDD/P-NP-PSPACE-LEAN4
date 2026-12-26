# Auditoría de la reducción al oráculo vacío

[Inicio](../README.md) · [Enunciados principales](../Audit/Reduction/Main.lean) · [Dependencias del kernel](Dependencias.md) · [Derivación modal](Derivacion.md)

## Qué se quiere transferir

El artículo usa A = TQBF y un oráculo B que separa P de NP. Su ampliación propone pasar de un resultado en un solo oráculo a un resultado ordinario mediante una hipótesis de invarianza. [`Reduction.main_reduction`](../Audit/Reduction/Main.lean) conserva el argumento hipotético y lo compara con los hechos comprobados sobre máquinas. El enunciado es cerrado. No recibe como argumentos una ley de invarianza, una separación ordinaria ni una igualdad ordinaria.

Un oráculo es la función característica total de un lenguaje de palabras binarias finitas. `empty` responde `false` en todas las palabras. Esto incluye la palabra vacía $\varepsilon$. El lenguaje vacío y el lenguaje $\{\varepsilon\}$ son distintos. Las clases ordinarias usan `empty`. [`run_withoutQueries`](../Audit/Simulation.lean) y [`ordinary_P`, `ordinary_NP` y `ordinary_PSPACE`](../Audit/Classes.lean) justifican esta convención mediante programas sin instrucciones de consulta.

Sea $F(O)$ la proposición $P^O=NP^O$ y sea $z$ el oráculo vacío. La formalización trabaja asimismo con $P^O=PSPACE^O$. En esta sección $\neg$ es negación en `Prop`. La negación del lenguaje modal se examina después.

## 1. Tres principios con cuantificadores distintos

| Definición de [Quantifiers](../Audit/Reduction/Quantifiers.lean) | Enunciado | Alcance |
| --- | --- | --- |
| `AllIff z F` | $F(z)\iff (\forall O,\ F(O))$ | De la base a todos. El regreso desde todos es especialización. |
| `ReflectOne z F` | $(\exists O,\ F(O))\to F(z)$ | De un testigo a la base. |
| `Invariant z F` | $\forall O,\ (F(O)\iff F(z))$ | Cada mundo y la base se implican en ambos sentidos. |

La primera fila se toma como el bicondicional propuesto por el autor. La palabra «relativizar» también se usa para una técnica de prueba que conserva su argumento al introducir un oráculo arbitrario. Una prueba uniforme entrega la conclusión en todos los oráculos. El mero valor de verdad de un bicondicional no informa sobre cómo se obtuvo una prueba.

[`all_iff_forward` e `invariant_iff`](../Audit/Reduction/Quantifiers.lean) muestran que la segunda fila es precisamente la dirección adicional necesaria para pasar de la primera a la tercera. La distinción existe para predicados sobre cualquier tipo de índices.

### El paso desde B

El texto propone usar

$$
\neg F(z)\iff \forall O,\ \neg F(O),
\qquad \neg F(B)
$$

para inferir $\neg F(z)$. La única instancia que da la primera dirección en B es $\neg F(z)\to\neg F(B)$. La premisa observada está en el consecuente. La dirección inversa del bicondicional exige separación **para todos** los oráculos.

El contramodelo de [`quantifier_countermodel`](../Audit/Reduction/Quantifiers.lean) tiene dos puntos. Es un ejemplo lógico independiente de las clases abiertas.

| Punto | $F$ | $\neg F$ |
| --- | --- | --- |
| $z$ | Verdadero | Falso |
| $B$ | Falso | Verdadero |

El lado izquierdo y el derecho del bicondicional son falsos. El bicondicional es verdadero, la premisa de B es verdadera y la conclusión es falsa. [`machine_countermodel`](../Audit/Reduction/Quantifiers.lean) reproduce la forma lógica con una observación concreta. El programa `[.reply]` rechaza la consulta vacía con `empty` y la acepta con B. Aquí $F$ significa «esta consulta se rechaza». Esta comprobación no elige el valor de $P=NP$.

La contraposición válida que usa la separación en B parte de la **ley positiva**. Si $F(z)$ implicase $\forall O,F(O)$, su instancia en B entraría en conflicto con $\neg F(B)$. [`contra_at`](../Audit/Reduction/Quantifiers.lean) verifica esta deducción sin eliminar dobles negaciones. El argumento dual desde A con la ley negativa da $\neg\neg F(z)$. El paso adicional a $F(z)$ utiliza razonamiento clásico en la metalógica, como indica `separation_law_iff`.

### Al sustituir las clases concretas

Ya se dispone de $F(A)$ y $\neg F(B)$. Por ello, tanto $\forall O,F(O)$ como $\forall O,\neg F(O)$ son falsos. Los tipos [`np_laws` y `space_laws`](../Audit/Reduction/Quantifiers.lean) registran las consecuencias exactas.

| Ley para la igualdad $F$ | Estado con A y B |
| --- | --- |
| `AllIff z F` | Equivale a $\neg F(z)$. |
| `AllIff z (fun O => ¬ F O)` | Equivale a $F(z)$. |
| `Invariant z F` | Refutada. |
| Las dos leyes `AllIff` juntas | Refutadas por `incompatible_laws`. |

[`invalid_syllogism`](../Audit/Reduction/Quantifiers.lean) descarta el esquema con predicado arbitrario. [`written_step_iff`](../Audit/Reduction/Quantifiers.lean) distingue de él el condicional particular de las clases. Con los datos concretos, la validez de ese condicional tendría exactamente la fuerza de la separación ordinaria. El contramodelo de dos puntos por sí solo no decide ese caso particular.

## 2. Qué significa el supuesto homomorfismo

La relativización del repositorio recibe la descripción de una máquina y un oráculo. La clase es el conjunto de lenguajes resultante tras imponer recursos. Para estudiar una posible operación **sobre las clases ya formadas**, [Maps](../Audit/Reduction/Maps.lean) fija explícitamente la estructura que se pretende preservar, el orden por inclusión.

`Transport S T c` pide que una misma función monótona lleve las dos clases de la comparación `c` en S a las respectivas clases en T. `interpolate` caracteriza la extensión monótona para familias de clases. Para los dos extremos de una inclusión, `transport_iff` reduce la existencia del mapa a $F(S)\to F(T)$. `mere_function` muestra que incluso omitir monotonía da la misma condición en este problema de dos extremos.

- De A a 0 la existencia de ese mapa equivale a $F(0)$.
- De 0 a B equivale a $\neg F(0)$.
- De A a B es imposible. Una función tendría que enviar una misma clase a dos clases distintas.
- De B a 0 siempre existe un mapa de este tipo, pues el antecedente $F(B)$ es falso. Su existencia no demuestra una simulación de B.

[`roundtrip`](../Audit/Reduction/Maps.lean) se limita a los dos extremos especificados. No afirma que las funciones sean inversas en todas las clases ni que actúen computablemente sobre descripciones de programas. `no_two_way` descarta el transporte en ambas direcciones para todos los oráculos.

## 3. Representación y simulación

[`CommonFacts`](../Audit/Reduction/Method.lean) recoge propiedades comunes que se demuestran dentro de Lean. La identidad de los códigos y la posibilidad de simular tienen alcances distintos.

| Resultado | Cuantificadores y límites |
| --- | --- |
| [`Universal.decode_code`](../Audit/Universal/Encoding.lean) | Todo programa finito se recupera de su código binario. El oráculo es externo al código. |
| [`Separation.enumerate_index`](../Audit/Separation/Enumeration.lean) | Todo par de programa y reloj aparece en la enumeración. Se permiten índices redundantes. |
| [`Universal.universal_simulator`](../Audit/Universal/Run.lean) | Existen un solo programa D y un solo reloj polinómico que sirven para todo O cuando el simulador y el simulado usan O. Para cada programa, entrada, rama y número de pasos se reproduce la configuración completa. |
| [`fixed_simulator_iff`](../Audit/Universal/Change.lean) | Para D y su reloj con esa garantía uniforme, simular O usando R funciona para todos esos datos exactamente cuando $O=R$. |
| [`simulator_iff`](../Audit/Universal/Change.lean) | Si se puede cambiar de programa y reloj, la existencia de un simulador de O con R equivale a que el lenguaje de O esté en $P^R$. |

El simulador recibe el código de M, la entrada $x$, los primeros $t$ bits de rama y el tiempo $t$ codificado en unario. [`input_size`](../Audit/Universal/Run.lean) da la longitud $4\lvert\operatorname{code}(M)\rvert+4\lvert x\rvert+3t+5$. El teorema certifica un polinomio en esa longitud. **No se ha formalizado aquí la cota más fina $O(t\log t)$** mencionada en el argumento, ni una equivalencia de costes con otra convención de máquina universal.

[`common_facts_insufficient`](../Audit/Reduction/Method.lean) comprueba que estas propiedades, aun acompañadas de las inclusiones entre clases y del programa unario, valen en los dos mundos que dan resultados opuestos. Se estudian consecuencias que funcionan para todo O. No se sostiene que toda demostración matemática sea de ese tipo. [`common_facts_distinguishable`](../Audit/Reduction/Method.lean) muestra que basta una consulta para distinguir dos mundos que satisfacen esas mismas garantías.

## 4. Qué hechos relativizados sí se prueban

**A es TQBF.** [`Results.A_chain`](../Audit/Results.lean) demuestra $P^A=NP^A=PSPACE^A=PSPACE$. La cota inferior usa la completitud de TQBF. La cota superior usa la simulación de las consultas con reutilización de espacio. Los [detalles de la máquina](Modelo.md) distinguen el coste de preparar una consulta y el del oráculo.

**Un segundo ejemplo usa un oráculo E completo para EXP.** [`exp_chain`](../Audit/Exp/Substitution.lean) justifica $EXP\subseteq P^E\subseteq NP^E\subseteq EXP$. [`exp_complete_exists`](../Audit/Exp/Complete.lean) construye un testigo y obtiene también $PSPACE^E=EXP$. Sustituir ese E por TQBF en el primer extremo requeriría $PSPACE=EXP$, según `exp_lower_TQBF_iff`. La auditoría no afirma que las clases PSPACE y EXP sean distintas.

**B separa.** [`unary_separation`](../Audit/Reduction/Unary.lean) usa literalmente el lenguaje de entradas $1^n$ propuesto por el autor. Todas las consultas adaptativas de cada etapa quedan fijadas en el límite. [`unary_outside_P`](../Audit/Reduction/Witness.lean) conserva la cota inferior al quitar B de la máquina determinista. El [análisis de la transferencia](Transferencia.md) precisa qué ocurre con la pertenencia no determinista.

**Ejemplos de especialización correcta.** [`uniform_time_hierarchy`](../Audit/Exp/Hierarchy.lean) suministra un programa y un reloj comunes, con un lenguaje que puede depender de O, para $P^O\subsetneq EXP^O$. [`space_hierarchy` y `relativizes`](../Audit/Hierarchy/Separation.lean) prueban la inclusión estricta de los espacios para todo O bajo `LittleO S T` y `Constructible T`. Se obtiene la instancia de 0 por especialización.

Aquí [`DSPACE`](../Audit/Hierarchy/Classes.lean) contabiliza la entrada y la consulta. La constructibilidad exige producir $T(n)$ en unario con oráculo vacío y coste espacial a lo sumo $k(T(n)+1)$. [`linear_vs_square`](../Audit/Hierarchy/Examples.lean) comprueba el ejemplo $n$ frente a $n^2$. En el mismo convenio, `sublinear` muestra que el pequeño orden por sí solo no basta. Las cotas $1$ y $\lfloor\sqrt n\rfloor$ no dejan espacio para todas las entradas y definen clases vacías.

## 5. Lectura modal y obligaciones

La [derivación con recepción](Derivacion.md) prueba la conclusión del artículo y su objeción para $p$ en 0. La [auditoría del bicondicional](Equivalencia.md) distingue la validez de una fórmula, el intercambio por reglas y la identificación completa de dos puntos. [`Reduction.absence_audit`](../Audit/Reduction/Main.lean) muestra que dos sistemas que designan la misma negación interna de la barrera pueden discrepar en la transferencia.

Ninguno de esos dictámenes sustituye la interpretación de $F(0)$ por un hecho ordinario ya demostrado. En particular, `Arbitrary.unknown_iff` se refiere a la **existencia de una derivación con lectura fiel**. La condición de interpretación se exige a la lógica considerada y no se deduce de la mera no explosión. La lista consolidada de resultados y obligaciones está en [Auditoria](Auditoria.md).

## Referencias y correspondencia con el texto

Las referencias permiten contrastar definiciones y variantes. El kernel comprueba los términos del repositorio sin importar estos textos como premisas.

1. T. Baker, J. Gill y R. Solovay, [*Relativizations of the P =? NP Question*](https://doi.org/10.1137/0204037), SIAM Journal on Computing 4(4), 431–442, 1975. Resultado de los dos oráculos.
2. L. Trevisan, [Stanford CS254, Notes for Lecture 4](https://theory.stanford.edu/~trevisan/cs254-14/lecture04.pdf), 2014, p. 1 y nota 1. La relativización afecta a una definición por máquinas. La nota trata explícitamente la inferencia desde B. En la p. 2 aparece el caso de un oráculo completo para PSPACE.
3. R. de Haan, [University of Amsterdam, Lecture 5](https://staff.science.uva.nl/r.dehaan/complexity2023/files/lecture5.pdf), 2023, diapositivas 6–14. Máquinas con oráculo, representación, simulación, jerarquía de tiempo y los dos testigos.
4. J.-Y. Cai, [Wisconsin CS 810, Lecture 8](https://pages.cs.wisc.edu/~jyc/02-810notes/lecture08.pdf), 2003, secciones 1–2. Jerarquía de espacio con hipótesis de regularidad, QBF y diagonalización por etapas.
5. [Yale, The Baker–Gill–Solovay Theorem](https://zoo.cs.yale.edu/classes/cs468/previous-years/spr15/lectures/BGS.pdf), 2015, pp. 1–2. Variante con un oráculo para computaciones exponenciales y el lenguaje unario.
6. D. Moshkovitz y D. Liu, [MIT 6.841, Lecture 2](https://people.csail.mit.edu/dmoshkov/courses/adv-comp/scribe2.pdf), 2012, pp. 2–4. Alcance de un método de prueba relativizante y ejemplos de oráculos.
