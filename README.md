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

**Fase:** prototipo Android 0.3.6; CI Linux y Android ARM64 superadas. La versión introduce adaptación a pantallas horizontales anchas y amplía las pruebas de menú y controles. Su validación física en el SM-A035M está pendiente.  
**Versión del GDD:** 1.48.0.  
**Motor base:** Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`); Unity 6.7 LTS queda como respaldo (D-056).  
**Entregable activo:** probar físicamente la APK 0.3.6 en el SM-A035M: menú principal, pausa/reanudación, personalización y persistencia de controles, y adaptación horizontal 16:9/20:9. Después se retoma la primera rebanada visual del planeta y el robot de 2 metros.

D-054 define el arbitraje de carriles; D-055 el desarrollo incremental; D-056 la base tecnológica; D-057 la minería táctil con retención por bloque; D-058 la selección bajo el dedo; D-059 el laboratorio automático; D-060 el menú provisional y la personalización de controles.

**Estado real:** la APK 0.3.4 completó el benchmark físico en SM-A035M (17/17 muestras, deriva +1,02 %, tiempos CPU/GPU disponibles). La 0.3.5 añadió el menú principal provisional y la personalización de controles. La 0.3.6 incorpora `canvas_items + expand` para aprovechar pantallas horizontales más anchas y pruebas adicionales de límites 1280×720/1600×720, persistencia de tamaños/sensibilidad y arrastre de joystick y salto. CI Linux y Android ARM64 superadas en el run 48839651406. La interfaz 0.3.6 aún necesita validación física.

**APK Android ARM64 0.3.6:** [Descargar artefacto de GitHub Actions](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48839651406/artifacts/16553457355).

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
