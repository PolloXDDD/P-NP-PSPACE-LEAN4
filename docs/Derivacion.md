# Una derivación con modalidad genuina

**Sí existe un cálculo modal paraconsistente que da los dos resultados en el punto 0.** En la interpretación de informes se obtienen tanto el apoyo a $P=NP=PSPACE$ como la objeción $P\ne NP$. La igualdad $P^B=NP^B$ sigue sin derivarse. El teorema [`Reduction.explicit_report`](../Audit/Reduction/Main.lean) reúne estos resultados sin hipótesis.

El artículo deja abierta la elección de la lógica. El cálculo `Inbox` es una construcción para esta auditoría. La siguiente lectura da contenido preciso a la idea de conservar los testimonios de oráculos distintos.

## Cómo leer cada línea

- $p$ compara P con NP y $q$ compara P con PSPACE. `@i` evalúa una fórmula en el punto nombrado por $i$. Las premisas de la [lista de Lean](../Audit/Argument.lean) son `@A q`, `@A p` y `¬@B p`, en ese orden y con índices desde cero.
- La negación intercambia apoyo y objeción. Por eso `¬@B p` y `@B ¬p` tienen exactamente el mismo valor. Lean razona sobre estos dos soportes mediante su lógica habitual.
- En un marco de acceso universal, `@i φ` permite inferir `◇φ`. El propio punto nombrado sirve de testigo. Hasta aquí basta la semántica modal.
- **Recepción en 0**. El cálculo permite pasar de `◇φ` a `@0 φ`. El punto 0 reúne testimonios, incluidas las objeciones. La regla es uniforme en la fórmula y no menciona clases de complejidad. La dirección importa. Enviar un dato a 0 no autoriza a enviarlo a B.

## El árbol comprobado

Se lee desde las hojas hasta la raíz. El [programa de impresión](../scripts/Proof.lean) recorre [`jointTree`](../Audit/Reduction/Derivation.lean). Cada fórmula se obtiene del tipo del paso que la produce. [Salida de Lean](arbol.txt).

```text
((@0 p ∧ @0 q) ∧ ¬@0 p)  [conjunción]
├─ (@0 p ∧ @0 q)  [conjunción]
│  ├─ @0 p  [recepción en 0]
│  │  └─ ◇p  [posibilidad]
│  │     └─ @A p  [premisa 1]
│  └─ @0 q  [recepción en 0]
│     └─ ◇q  [posibilidad]
│        └─ @A q  [premisa 0]
└─ ¬@0 p  [sacar ¬ de @]
   └─ @0 ¬p  [recepción en 0]
      └─ ◇¬p  [posibilidad]
         └─ @B ¬p  [introducir ¬ tras @]
            └─ ¬@B p  [premisa 2]

Índices de las hojas [1, 0, 2]
Recepciones en 0 por la conclusión del artículo  2
Recepciones en 0 por la objeción                 1
```

1. La premisa 1 produce la posibilidad de $p$. La primera recepción entrega $p$ en 0.
2. La premisa 0 produce la posibilidad de $q$. La segunda recepción entrega $q$ en 0. La conjunción de ambas entregas es la conclusión del artículo.
3. La premisa 2 produce la posibilidad de $\neg p$. La misma regla entrega esa objeción en 0. La negación puede volver a salir del operador de mundo.
4. Una última conjunción conserva los tres informes. La conclusión positiva se construye sin usar la objeción como premisa.

Los únicos constructores de [`Tree`](../Audit/Reduction/Steps.lean) son la lectura de una premisa existente, la conjunción, los dos movimientos de la negación, la posibilidad y la recepción. `Tree.sound` demuestra la validez de cada árbol por inducción. `Tree.reports` y `Tree.tableau` lo llevan a los cálculos sintácticos completos. La prueba funciona incluso en `Reports`, antes de añadir el esquema interno «sin barrera».

## Qué parte es indispensable

[`Inbox.optimal` y `Inbox.provenance`](../Audit/Reduction/Provenance.lean) cubren **todos los árboles del fragmento** con estas premisas. Cada recepción puede añadir una aparición de `@0`. Los otros pasos no pueden aumentarlas. El árbol alcanza el mínimo de dos para la conclusión, una para la objeción y tres para el conjunto. Las hojas y su orden también están determinados. Esta cota no se refiere al tamaño de un tableau arbitrario.

Hay otro resultado para el **cálculo completo**. Para cualquier lista $\Gamma$ formada con las premisas del artículo, incluso si hay repeticiones o se cambia el orden, las condiciones siguientes son necesarias y suficientes.

| Se deriva de $\Gamma$ | Premisas que tienen que estar en $\Gamma$ | Prueba |
| --- | --- | --- |
| `@0 p` | `@A p` | `exact_positive` |
| `@0 q` | `@A q` | `exact_positive` |
| `¬@0 p` | `¬@B p` | `exact_negative` |
| `@0 p ∧ @0 q` | Las dos de A | `exact_goal` |
| `(@0 p ∧ @0 q) ∧ ¬@0 p` | Las tres | `exact_joint` |

La suficiencia usa constructores. Para la necesidad, la prueba construye un modelo que satisface las premisas restantes y en el que falta el signo solicitado. Eso excluye cualquier derivación del cálculo, incluso por reglas que el árbol no utiliza.

## Un contramodelo para la explosión

Esta tabla describe un modelo de `Inbox`. «Ambos» significa que hay apoyo y objeción. «Sí» y «No» indican que solo se da el signo correspondiente.

| Mundo | $p$ | $q$ |
| --- | --- | --- |
| 0 | Ambos | Sí |
| A | Ambos | Sí |
| B | No | Sí |

Los tres nombres designan puntos diferentes. En B hay apoyo para $\Diamond p$ gracias a A y falta apoyo para $p$. Así se ve que **la modalidad sigue distinguiendo posibilidad y actualidad**. El modelo satisface las tres premisas y la raíz del árbol. Falla la igualdad en B. Por corrección del cálculo, ni siquiera agregar la raíz a las premisas permite deducir esa igualdad. Véanse [`test_model` y `no_explosion_after_delivery`](../Audit/Reduction/Derivation.lean). La tabla sirve como contramodelo lógico y no pretende calcular las clases reales en esos tres oráculos.

## Qué significa quitar el oráculo

En el [modelo de las máquinas](../Audit/Article.lean) el punto 0 usa el oráculo vacío, que contesta siempre que no. [`delivery_price`](../Audit/Reduction/Derivation.lean) calcula lo necesario para trasladar a esa interpretación cada instancia de la regla. Para $p$, la validez de `◇p ⊢ @0 p` equivale a $P=NP$, y la de `◇¬p ⊢ ¬@0 p` equivale a $P\ne NP$. Las posibilidades ya tienen testigos comprobados, A y B. Las mismas equivalencias se prueban para $q$.

Las dos reglas para $p$ no pueden ser simultáneamente correctas bajo esa lectura. `no_concrete_delivery` lo prueba sin decidir cuál de los dos resultados ordinarios vale. El alcance matemático que sigue abierto es obtener una simulación o un argumento independiente que justifique la transferencia elegida con los costes requeridos.

## Reproducir

```sh
lake build
lake env lean --run scripts/Proof.lean
lake env lean scripts/Statements.lean
lake env lean Axioms.lean
```

[Texto de las pruebas](../Audit/Reduction/Derivation.lean) · [Semántica de informes](../Audit/Modal/Reports.lean) · [Cálculos completos](../Audit/Reduction/Calculi.lean) · [Índice de teoremas](Indice.md)
