# Punto de recuperación

La rama `audit/relativization` conserva el avance de la auditoría. El README principal de `main` ya está en inglés.

- Para recuperar el código, clona el repositorio y ejecuta `git switch audit/relativization`.
- Con Lean 4.37.1 ejecuta `lake build`, `lake env lean Axioms.lean` y `lake env lean scripts/Check.lean`.
- El punto de entrada actual es [Reduction/Main](../Audit/Reduction/Main.lean). El inventario y las respuestas de Lean reflejan esta compilación.
- Se verificaron las leyes de cuantificación, el lenguaje unario, el simulador universal, las transferencias con oráculo vacío, los dos ensayos modales sobre la ausencia de barrera, los oráculos completos y los ejemplos de jerarquía.
- Sigue pendiente completar los cálculos sintácticos para esos dos ensayos, las tablas, la documentación y los informes de comprobación desde una copia limpia. Los registros antiguos de `compilacion.txt` y `lake-check.json` corresponden a la versión anterior.
- Las afirmaciones ordinarias P frente a NP y P frente a PSPACE siguen abiertas.
