# Verificación con Lean 4

[Inicio](../README.md) · [Índice por teorema](Indice.md) · [Alcance](Dependencias.md) · [Enunciados](enunciados.txt) · [Axiomas](axiomas.txt) · [Recuperación](Continuacion.md)

## Resultados registrados

| Comprobación | Resultado |
| --- | --- |
| Versión | Lean 4.37.1 para Linux x86-64, compilación oficial `6be762c4573d467cf3159beda61a8e74cc269a36` |
| Dependencias de Lake | Ninguna adicional. [Manifiesto](../lake-manifest.json) |
| `lake build` | [Compilación limpia](compilacion.txt) correcta, 279 tareas |
| `#print axioms` | [1 532 consultas](../Axioms.lean) y [1 532 respuestas](axiomas.txt) |
| Inspección del entorno | 5 673 declaraciones de 137 módulos con declaraciones propias |
| Axiomas personalizados | Ninguno |
| `leanchecker` | Comprobación por módulos y repetición con `--fresh` correctas |
| `lake check --paranoid --json` | [Informe completo](lake-check.json) con aislamiento habilitado y dictamen `accepted` |
| Alcance de los teoremas | [1 532 firmas, parámetros y dependencias](Dependencias.md) agrupados en 14 archivos |
| Prueba modal | [Árbol tipado](arbol.txt) y [40 casos en cinco cálculos](calculos.tsv), con 14 fórmulas por caso |
| Ejemplos | [Salida reproducible](ejemplos.txt), [visor de pruebas](Prueba.html) y [tabla de 4 096 valuaciones](Explorador.html) |

El archivo oficial usado fue `lean-4.37.1-linux.tar.zst`. Su suma SHA-256 es `dd354d8f12414de3ca9c53290c70c38f4272bd6d6c9b659da24fd3438873bea1`.

El control aislado se realizó sobre la biblioteca de [`021d78b40f37534fa7a460972df064d90f61c7e4`](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/021d78b40f37534fa7a460972df064d90f61c7e4). El [registro inicial](https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4/commit/d6293c1cc1108ff80bcf98be88c73da2cb0f7eb8) incluye la reproducción de las primeras 1 511 consultas. Las 21 consultas complementarias se añadieron fuera de la biblioteca. Se mantiene el mismo código matemático en `Audit/` y `Audit.lean`, con los mismos `lean-toolchain`, `lakefile.toml` y `lake-manifest.json`.

## Reproducir desde una copia limpia

Se necesita la versión fijada en [`lean-toolchain`](../lean-toolchain). Con `elan` instalado, Lake selecciona esa versión al ejecutarse en el repositorio. El script de comprobación usa Bash, Python 3.8 o posterior y `diff`. Las pruebas matemáticas se elaboran en Lean.

```sh
git clone https://github.com/PolloXDDD/P-NP-PSPACE-LEAN4.git
cd P-NP-PSPACE-LEAN4
lean --version
lake build
bash scripts/verify.sh
lake env leanchecker --fresh --verbose Audit
```

[`verify.sh`](../scripts/verify.sh) compila, verifica el inventario y ejecuta las consultas de [`Axioms.lean`](../Axioms.lean). Compara la salida con el informe versionado, recorre las declaraciones importadas, comprueba las firmas y sus dependencias, coteja los enunciados y los ejemplos, valida los enlaces internos y el bloque Lean del README, reproduce los datos de ambos visores y ejecuta `leanchecker --verbose Audit`. El script se detiene ante cualquier discrepancia. Para examinar cada parte por separado se pueden usar estos comandos.

```sh
lake env lean Axioms.lean
lake env lean scripts/Check.lean
lake env lean scripts/Scope.lean
python3 scripts/axioms.py
python3 scripts/axioms.py --index
python3 scripts/scope.py
lake env lean scripts/Statements.lean
lake env lean --run scripts/Demo.lean
lake env lean --run scripts/Proof.lean > .lake/arbol.txt
python3 scripts/links.py
lake env lean .lake/Readme.lean
lake env lean --run scripts/Compare.lean > .lake/calculos.tsv
python3 scripts/compare.py
lake env lean --run scripts/Models.lean > .lake/modelos.txt
python3 scripts/table.py
```

[`Proof.lean`](../scripts/Proof.lean) imprime el árbol tipado. [`Compare.lean`](../scripts/Compare.lean) produce una fila por cálculo y selección de premisas. [`compare.py`](../scripts/compare.py) comprueba las 40 combinaciones y la coincidencia del árbol y los datos incrustados en el visor. La justificación lógica se encuentra en [`answer_spec` y `modality_checked`](../Audit/Reduction/Experiment.lean). Los datos se cotejan sin introducir una decisión de JavaScript en ninguna prueba.

Los dos últimos comandos vuelven a producir las 4 096 filas y las cotejan con el archivo HTML. La cifra de contraejemplos concierne exclusivamente al marco universal de tres puntos. Los enunciados generales en [`Logic/Adequacy`](../Audit/Logic/Adequacy.lean) y [`Logic/ReportAdequacy`](../Audit/Logic/ReportAdequacy.lean) se prueban sin confiar en la interfaz, el intérprete de ejemplos ni el recuento.

### Verificación adicional con aislamiento

La distribución de Lean utilizada incluye `lake check`. En Linux requiere `bubblewrap` y un entorno que permita crear sus espacios de nombres. El comando siguiente vuelve a construir, exportar y comprobar la biblioteca.

```sh
lake check --paranoid --json > .lake/informe.json
```

En la máquina de auditoría faltaba el directorio `/run/user` en un montaje de solo lectura. Se utilizó un espacio de nombres exterior con ese directorio temporal. Se mantuvo la protección interna de Lake. El comando reproducible para ese entorno fue el siguiente.

```sh
bwrap --ro-bind / / --dev /dev --proc /proc --tmpfs /run \
  --dir /run/user --tmpfs /tmp --bind "$PWD" "$PWD" \
  --unshare-all --die-with-parent -- \
  lake check --paranoid --json > .lake/informe.json
```

En [el JSON original](lake-check.json) figuran `sandboxed = true` y seis resultados `success` para Lean default, Lean paranoid, lean4lean, nanoda, con-leche y con-ron. El informe de nanoda menciona que descartó la primitiva estándar reservada para pruebas incompletas presente en la exportación del entorno. El identificador `sorryAx` procede de ese mensaje del verificador. Ninguna declaración de la biblioteca depende de esa primitiva. Lo confirman el control de axiomas de Lake, la inspección de dependencias y las consultas individuales.

Los números de declaraciones del informe externo incluyen el entorno estándar exportado. Por ello superan las 5 673 declaraciones del proyecto y dependen de cómo cada verificador cuente los registros auxiliares.

## Base de confianza y trazabilidad

La biblioteca [`Audit.lean`](../Audit.lean) importa todos los resultados. La configuración [`lakefile.toml`](../lakefile.toml) desactiva la introducción automática de parámetros implícitos e impone errores ante advertencias. No se declaran axiomas propios ni se utilizan mecanismos de prueba incompleta. Las tácticas producen términos que comprueba el kernel. Los ejemplos ejecutados mediante `--run` ilustran los resultados.

[`scripts/Check.lean`](../scripts/Check.lean) utiliza la API de Lean fuera de la biblioteca matemática. Recorre las constantes de los módulos `Audit`, rechaza declaraciones axiomáticas propias y llama a `collectAxioms` para cada declaración, incluidas definiciones y auxiliares generadas. Las únicas dependencias axiomáticas aceptadas son las tres estándar siguientes.

| Axioma estándar | Función |
| --- | --- |
| `propext` | Extensionalidad de proposiciones equivalentes |
| `Classical.choice` | Elección clásica y razonamiento clásico derivado |
| `Quot.sound` | Igualdad de clases de equivalencia en cocientes |

El inventario de consultas individuales incluye las 1 532 constantes de teorema con ubicación propia en el entorno de Lean. El grupo principal contiene 1 511 enunciados explícitos. El [complemento](firmas/Complementos.md) añade 20 proyecciones de campos de prueba y el resultado local `unary_change.zero_unary_false`. Una proyección exige una estructura que contenga el campo. Por ejemplo, `CommonFacts.simulation` extrae una simulación de una instancia particular. La existencia de la instancia se comprueba en [Method.lean](../Audit/Reduction/Method.lean). No se cuenta cada proyección como un resultado independiente del artículo.

Hay otras 2 133 constantes de teorema sin ubicación propia, entre ellas ecuaciones auxiliares. El recorrido con `collectAxioms` abarca las 3 665 constantes de teorema y las 2 008 declaraciones restantes. Una línea puede registrar dependencias indirectas. El recuento exacto de [`axiomas.txt`](axiomas.txt) es el siguiente.

| Conjunto de dependencias | Teoremas |
| --- | ---: |
| Ninguna | 148 |
| `propext` | 58 |
| `Quot.sound` | 2 |
| `propext` y `Classical.choice` | 144 |
| `propext` y `Quot.sound` | 101 |
| Las tres | 1 079 |
| **Total** | **1 532** |

[`scripts/axioms.py`](../scripts/axioms.py) cruza los nombres y las líneas de las declaraciones explícitas con las posiciones aportadas por Lean. Añade las demás firmas localizadas al final, de modo que se conservan las líneas de las 1 511 respuestas iniciales. La lectura del entorno no toma como entrada el archivo de consultas. Por ello una omisión en las consultas se detecta al cotejar ambas listas.

[`Scope.lean`](../scripts/Scope.lean) extrae los tipos elaborados y las constantes utilizadas en el entorno del kernel. [`scope.py`](../scripts/scope.py) sigue también referencias a través de definiciones y auxiliares. Comprueba que los doce resultados de entrada seleccionados no tienen parámetros externos y coteja las rutas que distinguen la lógica objeto de los hechos sobre máquinas. Las [fichas de alcance](Dependencias.md) indican el significado de cada recuento. Este análisis de dependencias describe los términos elaborados. La validez de los términos se verifica independientemente mediante el kernel.

Una igualdad en el tipo de una definición de `Prop` expresa el enunciado que se quiere examinar. Para obtener una demostración hace falta un término de ese tipo. En particular, `Article.ordinaryConclusion` es una definición de la meta. [`Verdict.modal_audit`](../Audit/Verdict.lean#L24) demuestra una caracterización de su relación con la derivabilidad. El kernel comprueba ese tipo preciso. La pertinencia de las convenciones de modelización se discute por separado en [la auditoría](Auditoria.md) y en [el modelo de máquinas](Modelo.md).

## Mantener los informes tras cambios deliberados

La comprobación normal nunca reescribe los resultados de referencia. Al modificar la biblioteca, primero se deben revisar los cambios en los tipos y dependencias. Estos comandos permiten actualizar los archivos generados.

```sh
set -e
lake build
lake env lean scripts/Scope.lean
python3 scripts/axioms.py --write
lake env lean Axioms.lean > .lake/axiomas.txt
lake env lean scripts/Check.lean
cp .lake/axiomas.txt docs/axiomas.txt
python3 scripts/axioms.py --index --write
python3 scripts/scope.py --write
lake env lean scripts/Statements.lean > docs/enunciados.txt
lake env lean --run scripts/Demo.lean > docs/ejemplos.txt
lake env lean --run scripts/Proof.lean > .lake/arbol.txt
cp .lake/arbol.txt docs/arbol.txt
lake env lean --run scripts/Compare.lean > .lake/calculos.tsv
cp .lake/calculos.tsv docs/calculos.tsv
python3 scripts/compare.py --write
lake env lean --run scripts/Models.lean > .lake/modelos.txt
python3 scripts/table.py --write
bash scripts/verify.sh
```

Si cambia la impresión del árbol, hay que actualizar también el bloque correspondiente en [Derivacion.md](Derivacion.md). Si cambian las fuentes matemáticas, los informes de compilación y de los verificadores adicionales deben identificarse con la nueva versión comprobada.
