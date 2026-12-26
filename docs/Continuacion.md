# Recuperar y continuar la auditoría

El historial de Git conserva las etapas de la revisión. La rama `audit/relativization` permite recuperar los puntos guardados durante el trabajo. Para comprobar una revisión concreta, usa su identificador completo y ejecuta la verificación desde una copia limpia.

```sh
git clone https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4.git
cd P-NP-PSPACE-LEAN4
git log --oneline --all
lake build
bash scripts/verify.sh
```

## Puntos de recuperación

| Revisión | Contenido |
| --- | --- |
| [`3ae0adb`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/3ae0adb) | Árboles de derivación en la lógica objeto. |
| [`75fcc85`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/75fcc85) | Premisas exactas y mínimos del fragmento. |
| [`58fd901`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/58fd901) | Procedencia de los signos y cinco cálculos comparados. |
| [`9c2d17c`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/9c2d17c) | Bicondicional material y reglas de intercambio. |
| [`021d78b`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/021d78b) | Identificación de A y 0, prueba de corrección y completitud, y límite de interpretación. |
| [`89e1775`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/89e1775) | Inventario de firmas y dependencias de los 1 511 teoremas. |
| [`f42e331`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/f42e331) | Dictamen de la reducción al oráculo vacío y obligaciones matemáticas. |
| [`bdbd238`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/bdbd238) | Reproducción limpia de los informes, las fichas y el índice con la biblioteca de `021d78b`. |

## Estado del argumento

El [punto de entrada](../Audit/Reduction/Main.lean) contiene los dictámenes. El [índice](Indice.md) vincula la firma, la implementación y el informe de axiomas de cada teorema. La [verificación](Verificacion.md) explica cómo cotejar los registros, y la [auditoría](Auditoria.md) separa los resultados probados, las inferencias refutadas y las cuestiones ordinarias abiertas.

La rama conserva la derivación modal completa. El [modelo de informes](Derivacion.md) y el [modelo de las máquinas](Modelo.md) dan significados diferentes a una afirmación en 0. La [equivalencia](Equivalencia.md) y el [paso al oráculo vacío](Transferencia.md) documentan las condiciones de cada interpretación. Ninguna conclusión ordinaria del artículo queda presumida.
