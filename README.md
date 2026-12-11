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

**Fase:** prototipo Android validado hasta 0.3.4. El benchmark 0.3.4 completó 17/17 muestras en SM-A035M, con tiempos CPU/GPU disponibles y deriva de referencia +1,02 %. El siguiente entregable es la primera rebanada visual jugable del mundo y el robot.  
**Versión del GDD:** 1.47.0.  
**Motor base:** Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`); Unity 6.7 LTS queda como respaldo (D-056).  
**Entregable activo:** diseñar y construir la primera rebanada visual jugable del planeta inicial y el robot humanoide de 2 metros, manteniendo controles/minería validados y el presupuesto de rendimiento del SM-A035M.

D-054 define el arbitraje de carriles; D-055 el desarrollo incremental; D-056 la base tecnológica; D-057 la minería táctil con retención por bloque; D-058 la selección bajo el dedo; D-059 el laboratorio automático de benchmarks.

**Estado real:** la APK 0.3.3 completó el primer benchmark físico. La 0.3.4 corrigió el método y también se probó físicamente: 17/17 muestras, controles 59,05→59,66 FPS (+1,02 %), cinco PNG y tiempos CPU/GPU disponibles. CI Linux y Android ARM64 pasó en el run 48817461275. En el SM-A035M, el candidato de rendimiento es 70 % + MSAA 2× (60,26 FPS; GPU 10,48 ms); 70 % + MSAA 4× también rondó 60 FPS, con mayor uso de memoria gráfica. Ningún ajuste queda fijado todavía: la escena de prueba es sencilla y la captura de MSAA 2× fue idéntica a la de AA desactivado.

**APK Android ARM64 0.3.4:** [Descargar artefacto de GitHub Actions](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275/artifacts/16540506613).

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
