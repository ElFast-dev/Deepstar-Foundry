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

**Fase:** prototipo Android; primera y segunda pruebas físicas aprobadas por el propietario, tercera iteración en CI.  
**Versión del GDD:** 1.41.0.  
**Motor base:** Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`); Unity 6.7 LTS como respaldo (D-056).  
**Entregable activo:** APK 0.3.0 con contorno opcional del bloque, minería al mantener contacto, continuidad al mover la cámara y retención de avance por bloque durante cinco segundos.

D-054 define el arbitraje de los dos carriles; D-055 establece el desarrollo incremental; D-056 fija la base del prototipo; D-057 define la minería táctil por contorno y memoria de progreso por voxel.

**Estado real:** el propietario probó físicamente la primera APK y la iteración 0.2.0. En su Samsung SM-A035M, las funciones de controles, minería y DBG funcionaron; el joystick sigue siendo provisional. Dos informes reportaron 31 y 37 FPS, por debajo de los 60 Hz de pantalla; por eso DBG incorpora escalas 3D para medir 100/85/70 %. La tercera iteración ya pasó la prueba ampliada de Linux (gestos, contorno, memoria de minería y JSON); el workflow de Android ARM64 está exportando la APK 0.3.0.

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
