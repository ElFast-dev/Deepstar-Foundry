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

**Fase:** diseño integral de sistemas y arquitectura del juego completo, antes de delimitar las primeras versiones.  
**Versión del GDD:** 1.37.0.  
**Entregable activo:** definir la arquitectura de los sistemas previstos para Deepstar Foundry y sus interacciones. La planificación de versiones comenzará después de establecer esta visión integral. La primera máquina elegida es la perforadora minera de combustión (D-043), con perforación vertical descendente (D-044) y capacidad para atravesar roca normal (D-045); su receta, dimensiones y sistema de buffer mixto siguen en definición. El modelo geológico de vetas por tamaño y distancia está aprobado (D-046), y la prospección híbrida mediante indicios físicos y sensor progresivo también está aprobada (D-047). Siguen pendientes sus parámetros y detalles funcionales, además de la receta y geometría de la perforadora. Se ha registrado R-007 como propuesta pendiente para disponer de hornos de piedra, cintas e insertadores de combustión desde el inicio; D-048 ya confirma que las cintas básicas no consumen energía. La alimentación de los insertadores está definida en D-049; sus valores de capacidad y consumo siguen pendientes. R-009 recoge el requisito del divisor de cintas con división, unión, reparto 1:1, filtros y prioridades; D-050 confirma dos carriles independientes por cinta. D-051 establece conexiones híbridas: puertos directos de máquina e insertadores comparten los mismos buffers lógicos. D-052 confirma puertos fijos y específicos por modelo de máquina; el número y la posición exacta de cada uno siguen pendientes. D-053 confirma que cada puerto conecta la cinta completa y ambos carriles transfieren al mismo inventario lógico, conservando tipo y cantidad de cada artículo, pero no su identidad de carril. La arquitectura logística está documentada en `docs/LOGISTICS_ARCHITECTURE.md`. No hay todavía un prototipo jugable ni una decisión definitiva de motor gráfico.

## Regla central de desarrollo

Trabajamos con un único entregable activo. Se termina, se comprueba y se documenta antes de abrir trabajo nuevo. Las ideas que aparezcan durante el trabajo se registran en el backlog y no desplazan la prioridad activa, salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
