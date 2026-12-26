# Verificación con Lean 4

[Inicio](../README.md) · [Índice por teorema](Indice.md) · [Enunciados](enunciados.txt) · [Axiomas](axiomas.txt)

## Resultados registrados

| Comprobación | Resultado |
| --- | --- |
| Versión | Lean 4.37.1 para Linux x86-64, compilación oficial `6be762c4573d467cf3159beda61a8e74cc269a36` |
| Dependencias de Lake | Ninguna adicional. [Manifiesto](../lake-manifest.json) |
| `lake build` | [Compilación limpia](compilacion.txt) correcta, 157 tareas |
| `#print axioms` | [781 consultas](../Axioms.lean) y [781 respuestas](axiomas.txt) |
| Inspección del entorno | 3 663 declaraciones de 76 módulos con declaraciones propias |
| Axiomas personalizados | Ninguno |
| `leanchecker` | Comprobación por módulos y repetición con `--fresh` correctas |
| `lake check --paranoid --json` | [Informe completo](lake-check.json) con aislamiento habilitado y dictamen `accepted` |
| Ejemplos | [Salida reproducible](ejemplos.txt) y [tabla de 4 096 valuaciones](Explorador.html) |

El archivo oficial usado fue `lean-4.37.1-linux.tar.zst`. Su suma SHA-256 es `dd354d8f12414de3ca9c53290c70c38f4272bd6d6c9b659da24fd3438873bea1`.

La revisión adicional se realizó sobre la biblioteca del commit `cc3ffc57e501985946f7e3decf43770d9f24f0d3`. La reproducción con el explorador se hizo desde `d34d0f639464865ebe8b1de1fef38df794ad5c47`. Los archivos matemáticos, el inventario, la versión de Lean y la configuración de Lake coinciden entre ambas ejecuciones. Los informes se añaden después de comprobar las fuentes.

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

[`verify.sh`](../scripts/verify.sh) compila, verifica el inventario y ejecuta las consultas de [`Axioms.lean`](../Axioms.lean). Compara la salida con el informe versionado, recorre las declaraciones importadas, comprueba los enunciados y los ejemplos, valida los datos del explorador y ejecuta `leanchecker --verbose Audit`. El script se detiene ante cualquier discrepancia. Para examinar cada parte por separado se pueden usar estos comandos.

```sh
lake env lean Axioms.lean
lake env lean scripts/Check.lean
lake env lean scripts/Statements.lean
lake env lean --run scripts/Demo.lean
lake env lean --run scripts/Models.lean > .lake/modelos.txt
python3 scripts/table.py
```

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

En [el JSON original](lake-check.json) figuran `sandboxed = true` y seis resultados `success` para Lean default, Lean paranoid, lean4lean, nanoda, con-leche y con-ron. El informe de nanoda menciona que descartó la primitiva estándar reservada para pruebas incompletas presente en la exportación del entorno. Ninguna declaración de la biblioteca depende de esa primitiva. Lo confirman el control de axiomas de Lake, la inspección de dependencias y las consultas individuales.

Los números de declaraciones del informe externo incluyen el entorno estándar exportado. Por ello superan las 3 663 declaraciones del proyecto y dependen de cómo cada verificador cuente los registros auxiliares.

## Base de confianza y trazabilidad

La biblioteca [`Audit.lean`](../Audit.lean) importa todos los resultados. La configuración [`lakefile.toml`](../lakefile.toml) desactiva la introducción automática de parámetros implícitos e impone errores ante advertencias. No se declaran axiomas propios ni se utilizan mecanismos de prueba incompleta. Las tácticas producen términos que comprueba el kernel. Los ejemplos ejecutados mediante `--run` ilustran los resultados.

[`scripts/Check.lean`](../scripts/Check.lean) utiliza la API de Lean fuera de la biblioteca matemática. Recorre las constantes de los módulos `Audit`, rechaza declaraciones axiomáticas propias y llama a `collectAxioms` para cada declaración, incluidas definiciones y auxiliares generadas. Las únicas dependencias axiomáticas aceptadas son las tres estándar siguientes.

| Axioma estándar | Función |
| --- | --- |
| `propext` | Extensionalidad de proposiciones equivalentes |
| `Classical.choice` | Elección clásica y razonamiento clásico derivado |
| `Quot.sound` | Igualdad de clases de equivalencia en cocientes |

El inventario de consultas individuales incluye los teoremas con nombre escritos en los archivos de la biblioteca. Una línea puede registrar dependencias indirectas. El recuento exacto de [`axiomas.txt`](axiomas.txt) es el siguiente.

| Conjunto de dependencias | Teoremas |
| --- | ---: |
| Ninguna | 75 |
| `propext` | 33 |
| `Quot.sound` | 1 |
| `propext` y `Classical.choice` | 83 |
| `propext` y `Quot.sound` | 58 |
| Las tres | 531 |
| **Total** | **781** |

[`scripts/axioms.py`](../scripts/axioms.py) genera las consultas siguiendo los espacios de nombres de la biblioteca y vincula cada teorema con la línea de su declaración y con la respuesta de Lean. El script facilita la revisión humana. El control de todas las declaraciones es independiente del reconocimiento textual de nombres.

Una igualdad en el tipo de una definición de `Prop` expresa el enunciado que se quiere examinar. Para obtener una demostración hace falta un término de ese tipo. En particular, `Article.ordinaryConclusion` es una definición de la meta. [`Verdict.modal_audit`](../Audit/Verdict.lean#L24) demuestra una caracterización de su relación con la derivabilidad. El kernel comprueba ese tipo preciso. La pertinencia de las convenciones de modelización se discute por separado en [la auditoría](Auditoria.md) y en [el modelo de máquinas](Modelo.md).

## Mantener los informes tras cambios deliberados

La comprobación normal nunca reescribe los resultados de referencia. Al modificar la biblioteca, primero se deben revisar los cambios en los tipos y dependencias. Estos comandos permiten actualizar los archivos generados.

```sh
set -e
lake build
python3 scripts/axioms.py --write
lake env lean Axioms.lean > .lake/axiomas.txt
lake env lean scripts/Check.lean
cp .lake/axiomas.txt docs/axiomas.txt
python3 scripts/axioms.py --index --write
lake env lean scripts/Statements.lean > docs/enunciados.txt
lake env lean --run scripts/Demo.lean > docs/ejemplos.txt
lake env lean --run scripts/Models.lean > .lake/modelos.txt
python3 scripts/table.py --write
bash scripts/verify.sh
```

Si cambian las fuentes matemáticas, los informes de compilación y de los verificadores adicionales deben identificarse con la nueva versión comprobada.
