# Deepstar Foundry

**Deepstar Foundry** es un proyecto de videojuego Android de exploración en primera persona, construcción voxel y automatización industrial.

El jugador explora y modifica un mundo tridimensional, construye fábricas y desarrolla un escáner que desbloquea progresivamente una vista estratégica del mismo mundo. La visión a largo plazo incluye un planeta con profundidades explorables, dos objetivos finales independientes y la posibilidad de ampliar el universo con un sistema solar después de la versión 1.0.0.

## Documentación principal

- [Game Design Document (GDD)](docs/GDD.md) — visión, pilares, mundo, sistemas, progresión y alcance.
- [Registro de decisiones](docs/DECISIONS.md) — acuerdos confirmados y decisiones pendientes.
- [Arquitectura logística](docs/LOGISTICS_ARCHITECTURE.md) — cintas, insertadores, divisores, conexiones y reglas de transporte.
- [Gameplay loop](docs/GAMEPLAY_LOOP.md) — progresión general y primer ciclo industrial.
- [Reglas de trabajo](docs/WORKFLOW.md) — cómo mantenemos el foco y cerramos cada entregable.
- [Prompt de continuidad](docs/CONTINUITY_PROMPT.md) — contexto y estado del proyecto para continuar en otro chat.

## Estado del proyecto

**Fase:** preproducción técnica y prototipado iterativo.  
**Versión del GDD:** 1.37.0.  
**Entregable activo:** comparar y seleccionar el motor, y validar en Android una primera base técnica para el personaje en primera persona y el terreno voxel cúbico editable. La visión global del juego seguirá guiando el trabajo, pero no se exigirá diseñar todos los sistemas en detalle antes de crear prototipos.

D-054 define el arbitraje rotativo inteligente de los dos carriles en los puertos de máquina. D-055 establece el desarrollo incremental mediante prototipos, pruebas y resultados verificables. La arquitectura logística continúa documentada, con su siguiente trabajo pendiente centrado en la capacidad de los puertos, la competencia entre puertos directos e insertadores y el transporte tridimensional.

**Estado real:** aún no se ha seleccionado un motor, no existe un prototipo jugable ni hay código fuente de producción del videojuego. La siguiente prueba debe comparar el motor y demostrar la viabilidad del terreno voxel en Android antes de comprometer la arquitectura técnica.

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
