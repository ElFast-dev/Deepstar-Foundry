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

**Fase:** prototipo Android 0.3.7; CI Linux y Android ARM64 superadas. La 0.3.6 fue validada físicamente en el SM-A035M. La 0.3.7 mantiene las acciones de navegación y confirmación en una barra fija, fuera del contenido desplazable; su validación física está pendiente.  
**Versión del GDD:** 1.49.0.  
**Motor base:** Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`); Unity 6.7 LTS queda como respaldo (D-056).  
**Entregable activo:** probar físicamente la APK 0.3.7 en el SM-A035M, verificando que salir, volver, restablecer y TERMINAR Y GUARDAR permanezcan siempre visibles sin desplazar el contenido. La 0.3.6 ya confirmó menú, controles, persistencia y pantalla 1600×720. Después se retoma la primera rebanada visual del planeta y el robot de 2 metros.

D-054 define el arbitraje de carriles; D-055 el desarrollo incremental; D-056 la base tecnológica; D-057 la minería táctil con retención por bloque; D-058 la selección bajo el dedo; D-059 el laboratorio automático; D-060 el menú provisional y la personalización de controles; D-061 las acciones fijas fuera del área desplazable.

**Estado real:** la APK 0.3.4 completó el benchmark físico en SM-A035M (17/17 muestras, deriva +1,02 %, tiempos CPU/GPU disponibles). La 0.3.5 incorporó el menú y los controles personalizables. La 0.3.6 fue probada físicamente: menú, pausa/reanudación, tamaños, posiciones, sensibilidad, restablecimiento, pantalla completa 1600×720 y sistemas principales funcionaron; se identificó que algunos botones importantes quedaban debajo del área desplazable. La 0.3.7 mueve salir, volver, restablecer y TERMINAR Y GUARDAR a una barra inferior fija, dejando desplazable únicamente el contenido. CI Linux y Android ARM64 superadas en run 48860585793.

**APK Android ARM64 0.3.7:** [Descargar artefacto de GitHub Actions](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48860585793/artifacts/16560684865).

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
