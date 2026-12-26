# Lógica modal paraconsistente y existencia de sistemas

[Auditoría del argumento](Auditoria.md) · [Derivación](Derivacion.md) · [Equivalencia](Equivalencia.md) · [Índice](Indice.md)

## Dos niveles lógicos

La metateoría es la teoría de tipos de Lean. Allí se definen estructuras, se cuantifica sobre modelos, se comparan lenguajes y se comprueban demostraciones con el kernel. La lógica objeto es el lenguaje inductivo [`Modal.Formula`](../Audit/Modal.lean). El artículo permite que una fórmula y su negación estén simultáneamente apoyadas. La implementación lo representa mediante información sobre las fórmulas.

| Expresión en Lean | Lectura |
| --- | --- |
| `Formula.neg p` | Negación de la lógica objeto. Es un dato sintáctico. |
| `Holds M w p` | El valor de $p$ en $w$ tiene soporte positivo. |
| `Against M w p` | El valor de $p$ en $w$ tiene soporte negativo. Equivale a `Holds M w (.neg p)`. |
| `¬ Holds M w p` | Se demuestra en Lean que falta el soporte positivo. |
| `Holds M w p ∧ Holds M w (.neg p)` | Ambos soportes están presentes. Equivale a `eval M w p = .both`. |

La última fila es compatible con la metateoría. La proposición de Lean `Holds M w p ∧ ¬ Holds M w p` sería una contradicción de otro nivel. La prueba [`classical_fragment`](../Audit/Modal/Laws.lean) recupera la coincidencia entre soporte negativo y ausencia de soporte positivo cuando cada átomo se interpreta bivalentemente.

## Semántica de Kripke bilateral

Se usa una variante explícita de la semántica modal de cuatro valores de Dunn y Belnap con operadores de satisfacción de la lógica híbrida. Un marco contiene puntos $W$, una relación de accesibilidad $R$ y una interpretación $\eta$ de los tres nombres. Un modelo añade dos soportes independientes para cada par de punto y átomo. Son posibles los estados solo positivo, solo negativo, ambos y ninguno.

Sean $T_w(p)$ y $F_w(p)$ los dos soportes. Una fórmula está designada cuando se cumple $T_w(p)$. Las operaciones de [`eval`](../Audit/Modal.lean) son las siguientes.

| Fórmula | Soporte positivo | Soporte negativo |
| --- | --- | --- |
| $\neg p$ | $F_w(p)$ | $T_w(p)$ |
| $p\land q$ | $T_w(p)\land T_w(q)$ | $F_w(p)\lor F_w(q)$ |
| $p\lor q$ | $T_w(p)\lor T_w(q)$ | $F_w(p)\land F_w(q)$ |
| $\Box p$ | $\forall u\,(Rwu\to T_u(p))$ | $\exists u\,(Rwu\land F_u(p))$ |
| $\Diamond p$ | $\exists u\,(Rwu\land T_u(p))$ | $\forall u\,(Rwu\to F_u(p))$ |
| $@_i p$ | $T_{\eta(i)}(p)$ | $F_{\eta(i)}(p)$ |

El operador $@_i$ fija un testigo concreto. La modalidad $\Diamond$ deja libre la elección del testigo accesible. Si no hay sucesores, la condición universal se cumple vacíamente y la existencial falla. Se verifican ambas dualidades modales, con igualdad de los dos soportes.

`Models M w Γ` exige designación de todas las premisas en el punto $w$. `Entails Γ p` cuantifica sobre todo tipo de puntos, todo modelo y todo punto que designe las premisas. La equivalencia contextual `Equivalent Γ p q` exige preservación de la designación en ambas direcciones. El artículo no especifica una implicación. Se estudia también la lectura material $\neg p\lor q$. [`material_detachment_fails`](../Audit/Modal/Laws.lean) demuestra que, incluso con $p$ y el bicondicional material designados, $q$ puede carecer de apoyo. [`material_equivalence_fails`](../Audit/Argument.lean) aplica el análisis al texto.

### No explosión y accesibilidad

El modelo `inconsistent` tiene un punto reflexivo. Un átomo recibe ambos signos y otro solo el negativo. Por eso fallan tanto la explosión ordinaria como la inferencia modal de $\Box p,\Box\neg p$ a $\Diamond q$. Las pruebas [`non_explosion` y `modal_non_explosion`](../Audit/Modal/Laws.lean) usan dos nombres de átomos de tipo `Bool`, sin interpretar esos nombres como constantes de verdad.

Para todo marco fijo y cualquier punto $w$ se demuestran tres caracterizaciones. Las reglas en la primera columna deben valer para **toda** valuación y para cualquier fórmula de un lenguaje con un átomo.

| Regla en $w$ | Condición necesaria y suficiente | Teorema |
| --- | --- | --- |
| $\Box p\Rightarrow p$ | $Rww$ | `box_to_actual_iff` |
| $\Diamond p\Rightarrow p$ | $\forall u\,(Rwu\to u=w)$ | `possible_to_actual_iff` |
| $@_i p\Rightarrow p$ | $\eta(i)=w$ | `name_to_actual_iff` |

Una prueba de necesidad elige una valuación que distingue los puntos relevantes. Para la posibilidad, si hay un sucesor $u$, se interpreta el átomo como «el punto es $u$». Pasar de posibilidad a actualidad obliga a que $w=u$. Esto explica por qué en un marco reflexivo se puede eliminar la caja y en general no se puede eliminar el rombo.

[`Argument.frame_iff`](../Audit/Modal/Frames.lean#L17) hace la prueba con las premisas exactas del artículo. Al variar libremente los dos soportes, el traslado de cualquiera de las dos comparaciones vale en el marco si y solo si $\eta(A)=\eta(o)$. [`any_accessibility`](../Audit/Modal/Frames.lean) generaliza la obstrucción a cualquier relación de consecuencia correcta para todas las valuaciones bivalentes de al menos un marco con los tres nombres distintos.

## Los dos cálculos de partida

### Cálculo local

[`Logic/Normal`](../Audit/Logic/Normal.lean) desarrolla una fórmula sobre un diagrama de sucesores finitos. Cada literal indica punto, átomo y signo. Una caja positiva se desarrolla como conjunción sobre sucesores y una negativa como disyunción. El rombo invierte esas operaciones. El operador de nombre salta al punto indicado.

Los [tableaux bilaterales](../Audit/Logic/Tableau.lean) mantienen listas de literales exigidos y prohibidos, además de las fórmulas pendientes. Una rama saturada se cierra si el **mismo literal con el mismo signo** se exige y se prohíbe. Exigir los dos signos es admisible. También es admisible prohibir los dos. La prueba de [completitud local](../Audit/Logic/Completeness.lean) recupera una asignación de signos de cualquier rama saturada sin choque.

Para tratar marcos arbitrarios, [`Profiles`](../Audit/Logic/Profiles.lean) reúne las subfórmulas de las premisas y la meta. Con $n$ entradas, incluidas repeticiones, hay una lista de $4^n$ perfiles de ambos signos. La [filtración](../Audit/Logic/Filtration.lean#L46) escoge un representante de cada perfil realizado, proyecta los nombres y proyecta los sucesores del representante. El lema de verdad conserva los dos soportes de cada subfórmula relevante. Los perfiles no realizados se completan con un punto por defecto.

`Modal.Derives Γ p` exige tableaux cerrados para cada tabla finita de aristas y nombres de ese tamaño y cada punto. [`Modal.adequacy`](../Audit/Logic/Adequacy.lean#L17) demuestra

$$
\text{Derives}(\Gamma,p)\ \longleftrightarrow\ \text{Entails}(\Gamma,p).
$$

Es una cota de existencia de contraejemplos finitos. No se enumeran esas tablas para demostrar los teoremas del artículo.

### Cálculo de recepción

Se construye aquí una alternativa paraconsistente para evaluar la condición existencial. La regla semántica es una **decisión adicional**. No se atribuye al autor ni se presenta como propiedad obligatoria de toda lógica modal.

Los marcos tienen nombres distintos y acceso universal. Los datos originales en A, B y todos los puntos distintos del ordinario permanecen intactos. El punto ordinario recoge por separado los apoyos positivos y negativos de los datos originales de todos los puntos. Para cada átomo $a$,

$$
T'_o(a)\ \longleftrightarrow\ \exists u\,T_u(a),
\qquad
F'_o(a)\ \longleftrightarrow\ \exists u\,F_u(a).
$$

Las fórmulas compuestas se evalúan **después** de reunir esa información. [`Reports.upwards`](../Audit/Modal/Reports.lean) demuestra por inducción que el punto ordinario conserva ambos signos presentes en cualquier otro punto. Para las modalidades se usa que todos los puntos tienen los mismos sucesores. La regla es uniforme en los átomos y no identifica los nombres de A y B.

El cálculo sintáctico [`ReportNormal`](../Audit/Logic/ReportNormal.lean) sustituye cada literal del punto ordinario por una disyunción de literales del mismo signo. [`ReportFrames`](../Audit/Logic/ReportFrames.lean) reserva tres puntos para los nombres y añade los $4^n$ perfiles. [`Reports.adequacy`](../Audit/Logic/ReportAdequacy.lean#L19) prueba la coincidencia exacta entre los tableaux y esa semántica.

El [testigo sintáctico](../Audit/Logic/ReportAdequacy.lean#L39) cumple reflexividad de las premisas, monotonía, corte, sustitución uniforme, extensión de la consecuencia base y no explosión. Hay una fórmula cuya posibilidad no basta para afirmarla en el punto local arbitrario. El traslado al **registro distinguido** sí es válido. En particular se obtienen $G$ y $¬@_o p$ desde $\Gamma$, mientras $@_B p$ sigue sin derivarse. El [evaluador booleano](../Audit/Logic/Evaluate.lean) y el [explorador de tres mundos](Explorador.html) permiten inspeccionar ambos signos.

## Esquemas y cálculos adicionales

El artículo permite más de una lectura de «sin barrera». [`Barrier.external_iff`](../Audit/Reduction/Barrier.lean) trata la ausencia externa de mundos con hechos opuestos. La fórmula del lenguaje objeto `absence p` expresa la negación de la coexistencia de los dos signos posibles. En una lógica con dos soportes, que esta negación esté designada es compatible con que la propia coexistencia esté designada.

- [`BoxSupport` y `BoxValue`](../Audit/Reduction/Polarity.lean) distinguen conservar el apoyo positivo para todas las fórmulas y conservar el valor bilateral íntegro al comparar 0 con la caja. Con acceso universal, el primer esquema exige que los signos de 0 se propaguen a todos los mundos. El segundo fuerza homogeneidad.
- [`Denial` e `Inbox`](../Audit/Reduction/Calculi.lean) validan el esquema interno de ausencia. El primero propaga desde 0 y el segundo recibe en 0. Las dos relaciones se definen por traducción a tableaux. Los correspondientes teoremas `adequacy` prueban la coincidencia exacta con cada semántica.
- [`Global`](../Audit/Reduction/Invariant.lean) identifica valores en todos los mundos. Es paraconsistente y la posibilidad se reduce a la actualidad. [`Identification`](../Audit/Reduction/Identification.lean) solo exige que A y 0 compartan contenido además de las condiciones de `Inbox`. En este caso la modalidad sigue siendo genuina.
- La [prueba con tres recepciones](Derivacion.md) se valida en `Reports`, `Inbox` e `Identification`. El [alcance de la equivalencia](Equivalencia.md) detalla lo que recibe cada fuente en las tres lecturas.

## Cuantificar sobre sistemas

[`Modal.Systems`](../Audit/Modal/Systems.lean) define una relación de consecuencia sobre listas finitas de premisas. `Paraconsistent R` exige que existan $p,q$ para los que $p,\neg p$ no produzcan $q$. `System R` reúne las propiedades estructurales anteriores. `SoundIn R M` significa que toda derivación preserva la designación en el modelo $M$.

[`Arbitrary.Language`](../Audit/Arbitrary.lean) va más allá del lenguaje modal. El tipo de fórmulas puede pertenecer a cualquier universo de Lean. La interfaz necesita representar las comparaciones con nombre, la negación, la conjunción y una relación de derivación. No exige una axiomatización publicada ni un procedimiento para enumerar sistemas. La afirmación se restringe a sistemas en los que ese fragmento pueda expresarse.

| Enunciado | Resultado |
| --- | --- |
| `Arbitrary.ExistsBare` | Tiene un testigo. Basta no explosión y una derivación de la conclusión desde las tres premisas. |
| `Existence.SomeFaithfulSystem` | Equivale al objetivo ordinario para sistemas estructurales del lenguaje modal correctos en `Article.concrete`. |
| `Arbitrary.ExistsFaithful` | Equivale al mismo objetivo con cualquier lenguaje que cumpla `Reading`. |
| `Positive.PositiveWitness` | Equivale al mismo objetivo con reflexión positiva, premisas designadas y corrección en un modelo. |
| `Positive.GlutWitness` | La equivalencia persiste permitiendo y exigiendo que las dos comparaciones tengan los dos signos en A. |

**Dirección necesaria.** La interpretación `Reading` designa exactamente las igualdades verdaderas, autoriza objeciones a las igualdades falsas, proyecta conjunciones y conserva designación bajo derivaciones. No exige que una igualdad verdadera carezca de objeciones. [`designated_context`](../Audit/Arbitrary.lean#L41) construye la designación de las premisas a partir de los teoremas sobre máquinas. [`sound_result`](../Audit/Arbitrary.lean#L49) proyecta las dos igualdades ordinarias. [`Positive.positive_necessity`](../Audit/Positive.lean) reduce el requisito sobre los átomos a una implicación, desde el apoyo positivo hasta la igualdad real.

**Dirección recíproca.** Se emplea una segunda construcción general, la [agrupación de fuentes](../Audit/Modal/Pooling.lean). Una función $g$ indica qué nombres comparten informes. Se reúnen los soportes de cada signo dentro de cada grupo en un marco universal. [`Pool.transfer_iff`](../Audit/Modal/Witness.lean) caracteriza qué nombres se pueden intercambiar. [`faithful_pool_iff`](../Audit/Existence.lean) prueba que la agrupación es correcta en el modelo matemático exactamente cuando los nombres del mismo grupo coinciden en el valor matemático de las dos comparaciones.

Agrupar A con el punto ordinario y dejar B aparte permite probar la dirección recíproca de [`faithful_existence_iff`](../Audit/Existence.lean). En esa dirección, la igualdad ordinaria es el antecedente de la implicación que se está probando. **El bicondicional no proporciona una prueba independiente de ese antecedente.** Agrupar todos los nombres permite incluso intercambiar A y B, lo que contradice el teorema de separación. Esa variante queda descartada como lectura fiel.

## Límites de la sustitución

[`Operational.no_structural_extension`](../Audit/Operational.lean#L95) estudia una exigencia más fuerte. Se amplía el vocabulario con observaciones de una máquina, una palabra, un tiempo y un resultado booleano. Se sustituyen ambas letras del argumento por la conjunción de dos pruebas finitas.

1. El programa de SAT acepta la entrada que codifica $x_0$ al observarlo en el paso 30.
2. Una consulta a la palabra vacía responde negativamente.

La conjunción es verdadera con A. Falla con B por la segunda observación y falla con el oráculo vacío por la primera. Se conservan las tres premisas sustituidas y falla la meta. Por ello una regla estable bajo **esas sustituciones** no puede derivar el paso y conservar todas las observaciones reales. Quedan fuera de este resultado los razonamientos que utilicen propiedades matemáticas específicas de las clases.

## Referencias conceptuales

* N. D. Belnap, [*A Useful Four-Valued Logic*](https://doi.org/10.1007/978-94-010-1161-7_2), 1977.
* S. Odintsov y H. Wansing, [*Modal logics with Belnapian truth values*](https://doi.org/10.3166/jancl.20.279-304), 2010.

Las definiciones exactas y las pruebas de los cálculos estudiados están en el repositorio. Las referencias sitúan la semántica de cuatro valores en su contexto.
