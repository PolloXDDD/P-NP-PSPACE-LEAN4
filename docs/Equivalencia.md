# Qué quiere decir «equivalente» en la prueba

[Reducción al oráculo vacío](Reduccion.md) · [Árbol de prueba](Derivacion.md) · [Firmas y dependencias](Dependencias.md)

El artículo afirma que $P^A=NP^A$ equivale a $P=NP$ y elige la primera igualdad para concluir la segunda. Para examinar el paso se precisa qué operación autoriza esa equivalencia. En esta página $a$ abrevia `@A p` y $z$ abrevia `@0 p`. También se ha comprobado la comparación con PSPACE. El teorema [`equivalence_audit`](../Audit/Reduction/Main.lean) resume el resultado de comparar las lecturas sin suponer la tesis ordinaria.

## 1. Una fórmula en la lógica objeto

El artículo no elige un condicional. Para esta primera lectura se estudia el material. La fórmula [`bicond a z`](../Audit/Modal.lean) se define como

$$
(\neg a\lor z)\land(\neg z\lor a).
$$

Sea $a^+$ el apoyo a $a$ y $a^-$ la objeción. El bicondicional tiene apoyo si se cumplen $(a^-\lor z^+)$ y $(z^-\lor a^+)$. Cuando $a$ recibe ambos signos, las dos disyunciones se satisfacen con independencia del valor de $z$. Por ejemplo, $a$ puede recibir ambos y $z$ solo una objeción. Tanto $a$ como el bicondicional están entonces designados y $z$ carece de apoyo.

[`detachment_iff`](../Audit/Reduction/Equivalence.lean) caracteriza la condición exacta sobre el valor de origen que permite despejar el segundo miembro para **todo** valor de destino. No puede haber apoyo y objeción simultáneos en el origen. Si además se conoce apoyo en $a$, basta que falte la objeción. `detach_if_consistent` lo aplica a fórmulas de un modelo.

El vínculo con la propuesta «sin barrera» es preciso. En un marco de acceso universal, designar $\neg(\Diamond p\land\Diamond\neg p)$ equivale a que el bicondicional material entre los valores de $p$ esté designado **para cada par de mundos**, incluidos los que no tienen nombre. Es [`material_all_iff`](../Audit/Reduction/Equivalence.lean). El argumento examina si existe un mundo sin objeción. Si existe, su primera disyunción fuerza apoyo en todos. En otro caso hay objeciones en todos. Un signo común basta para la dirección inversa.

Por tanto, se puede conceder el bicondicional literal del artículo en un sistema en que la inferencia buscada falla. `material_without_transfer` lo demuestra en `Denial`. El resultado se limita a esta interpretación de «si y solo si».

## 2. Dos reglas de inferencia

Para una relación de consecuencia $R$, [`Exchange R Γ a z`](../Audit/Reduction/Equivalence.lean) significa que se dispone de ambos secuentes

$$
\Gamma,a\vdash_R z
\qquad\text{y}\qquad
\Gamma,z\vdash_R a.
$$

La diferencia entre el contexto del artículo y el contexto vacío es sustantiva.

- Si $\Gamma\vdash_R a$, el secuente de regreso se obtiene por debilitamiento. El de ida, combinado con esa prueba de $a$ mediante corte, da $\Gamma\vdash_R z$.
- En sentido inverso, si ya se dispone de $\Gamma\vdash_R z$ y $\Gamma\vdash_R a$, ambos secuentes siguen por debilitamiento.

[`context_iff`](../Audit/Reduction/Equivalence.lean) verifica el argumento usando únicamente las propiedades estructurales de `Tarski`. Con las premisas del artículo, `article_iff` demuestra que pedir ambos intercambios, para $p$ y $q$, equivale exactamente a pedir la conclusión conjunta en ese cálculo. El enunciado no suministra una prueba independiente de los intercambios.

En `Reports` existe el paso de A a 0. El regreso fracasa en general. Considérese un modelo donde 0 reúne los dos signos y A solo la objeción. Allí `@0 p` tiene apoyo y `@A p` carece de él. [`context_matters`](../Audit/Reduction/Equivalence.lean) demuestra el intercambio con las premisas originales y su fallo sin ellas.

**Las dos lecturas son independientes.** [`independent_readings`](../Audit/Reduction/Equivalence.lean) exhibe dos relaciones estructurales, paraconsistentes y genuinamente modales. Una designa el bicondicional sin permitir el intercambio. Otra permite el intercambio vacío entre A y 0 para el átomo y no demuestra el bicondicional. En la segunda, ambos mundos pueden compartir un valor sin ningún signo. La igualdad de esos valores es compatible con la ausencia de apoyo al bicondicional.

## 3. Identificación para todo el lenguaje

Se puede tomar la frase del artículo en un sentido más fuerte y exigir que las dos reglas valgan para toda fórmula, incluidas sus negaciones. La auditoría estudia una extensión hipotética llamada [`Identification`](../Audit/Reduction/Identification.lean). Se traduce cada aparición del nombre A al nombre 0 y se ejecuta el cálculo reforzado `Inbox` sobre la traducción. Los átomos y los operadores modales se conservan. El nombre B queda intacto.

Este convenio es una decisión sobre la lógica objeto. No se añade a Lean una identidad de oráculos ni un axioma sobre las clases. [`Identification.adequacy`](../Audit/Reduction/Identification.lean) caracteriza la traducción sintáctica por los modelos de `Inbox` en los que A y 0 comparten el valor de toda fórmula.

1. La corrección procede por inducción sobre fórmulas. El paso de `@A` usa que los valores de A y 0 coinciden.
2. Para la completitud se duplica 0 y se da a la copia el nombre A. Los puntos antiguos, incluido el antiguo A, siguen disponibles al evaluar las modalidades. Se conservan los tres nombres distintos.
3. `duplicate_eval` relaciona la evaluación en el marco ampliado con la de la fórmula traducida en el original. Así se transporta cualquier contramodelo a la traducción.

[`Identification.audit`](../Audit/Reduction/Identification.lean) verifica simultáneamente la no explosión, la modalidad genuina, los dos secuentes sin premisas, el bicondicional material, el esquema interno de ausencia de barrera, la conclusión del artículo y la objeción en 0. La igualdad en B no se sigue. [`not_explosive`](../Audit/Reduction/Identification.lean) mantiene esta última afirmación aun añadiendo como premisa la conclusión contradictoria completa.

### Una consecuencia inevitable en A

La exigencia de intercambio tiene un efecto que no depende de la construcción concreta. Si un sistema estructural recibe `¬@0 p`, puede reescribirla como `@0 ¬p`. El regreso para la fórmula `¬p` da `@A ¬p`. Se obtiene `¬@A p`. La prueba general es [`return_objection`](../Audit/Reduction/Equivalence.lean).

| Resultado con las tres premisas | `Reports` | `Inbox` | `Identification` |
| --- | --- | --- | --- |
| Apoyo a las dos igualdades en 0 | Sí | Sí | Sí |
| Objeción a la igualdad P = NP en 0 | Sí | Sí | Sí |
| `¬@A p ∨ @B p` | No | Sí | Sí |
| Objeción a la igualdad Pᴬ = NPᴬ | No | No | Sí |
| Igualdad Pᴮ = NPᴮ | No | No | No |
| Corrección en `Reception.received`, con A y B intactos | Sí | No | No |

En las primeras cinco filas «Sí» denota derivabilidad y «No» denota no derivabilidad demostrada. La última fila se refiere a la corrección de **todas** las inferencias del sistema en un modelo fijo. [`Sources.reception_alone`](../Audit/Reduction/Sources.lean), [`strict_extension` y `cost`](../Audit/Reduction/Identification.lean) justifican la diferencia. El [visor](Prueba.html) cubre el conjunto de cinco cálculos de `Experiment`. Esta extensión se audita en el código y en la presente tabla.

## 4. La igualdad de clases como proposición de Lean

En [`Article.concrete`](../Audit/Article.lean) los átomos se interpretan como igualdades extensionales de clases. Por [`Results.positive_A`](../Audit/Results.lean), la igualdad en A ya está probada. Su objeción carece de apoyo en esta interpretación. Por ello la lectura fuerte del apartado anterior falla en A con independencia de qué ocurra en 0.

Para A fijo, [`Results.fixed_bridge_iff`](../Audit/Results.lean) caracteriza el bicondicional de la metalógica. Como el término de A es verdadero, su equivalencia con la comparación ordinaria tiene exactamente la fuerza de esa comparación ordinaria. Para B el coste es la separación correspondiente. Esta distinción explica cómo puede existir una derivación completa de la fórmula del artículo sin que el repositorio tenga una prueba de las igualdades ordinarias.
