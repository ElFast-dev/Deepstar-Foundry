# Deepstar Foundry

**Deepstar Foundry** es un proyecto de videojuego Android de exploración en primera persona, construcción voxel y automatización industrial.

El jugador explora y modifica un mundo tridimensional, construye fábricas y desarrolla un escáner que desbloquea progresivamente una vista estratégica del mismo mundo. La visión a largo plazo incluye un planeta con profundidades explorables, dos objetivos finales independientes y la posibilidad de ampliar el universo con un sistema solar después de la versión 1.0.0.

## Documentación principal

- [Game Design Document (GDD)](docs/GDD.md) — visión, pilares, mundo, sistemas, progresión y alcance.
- [Registro de decisiones](docs/DECISIONS.md) — acuerdos confirmados y decisiones pendientes.
- [Arquitectura logística](docs/LOGISTICS_ARCHITECTURE.md) — cintas, insertadores, divisores, conexiones y reglas de transporte.
- [Gameplay loop](docs/GAMEPLAY_LOOP.md) — progresión general y primer ciclo industrial.
- [Reglas de trabajo](docs/WORKFLOW.md) — cómo mantenemos el foco y cerramos cada entregable.
- [Evaluación del motor](docs/ENGINE_EVALUATION.md) — decisión técnica, riesgos y criterios de validación del primer prototipo.
- [Prueba del primer APK](docs/PROTOTYPE_TESTING.md) — artefacto Android ARM64 y resultados de la prueba física.
- [Controles Android y diagnóstico](docs/ANDROID_CONTROLS_AND_DEBUG.md) — joystick visible, minería mantenida y captura de información del dispositivo.
- [Prompt de continuidad](docs/CONTINUITY_PROMPT.md) — contexto y estado del proyecto para continuar en otro chat.

## Estado del proyecto

**Fase:** primer prototipo técnico; validación física pendiente.  
**Versión del GDD:** 1.39.0.  
**Motor base del primer prototipo:** Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`), con Unity 6.7 LTS como respaldo (D-056).  
**Entregable activo:** instalar y probar el primer APK de depuración Android ARM64 en un dispositivo real. Comprobar arranque, terreno cúbico, movimiento, cámara táctil, excavación, colisiones y persistencia. La visión global guía el desarrollo, pero no se exige diseñar todos los sistemas antes de construir.

D-054 define el arbitraje rotativo inteligente de los dos carriles; D-055 establece el desarrollo incremental. D-056 aprueba Godot + Voxel Tools como base del primer prototipo. La evaluación técnica está en `docs/ENGINE_EVALUATION.md` y las instrucciones de prueba del APK en `docs/PROTOTYPE_TESTING.md`. La arquitectura logística sigue documentada y se retomará conforme haga falta para integrar la primera cadena industrial.

**Estado real:** el proyecto y sus scripts están en `prototypes/godot_android/`. GitHub Actions ha confirmado que Godot arranca la escena principal sin errores, que la integración voxel genera suelo, excava un bloque y conserva la edición en SQLite tras recargar el terreno, y que se exportó un APK Android ARM64 con la biblioteca nativa. La primera versión fue probada físicamente por el propietario. La APK 0.2.0 añade controles visibles, minería mantenida y DBG; su segunda prueba en el teléfono sigue pendiente.

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
