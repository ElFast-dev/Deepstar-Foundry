# Deepstar Foundry

**Deepstar Foundry** es un proyecto de videojuego Android de exploración en primera persona, construcción voxel y automatización industrial.

El jugador explora y modifica un mundo tridimensional, construye fábricas y desarrolla un escáner que desbloquea progresivamente una vista estratégica del mismo mundo. La visión a largo plazo incluye un planeta con profundidades explorables, dos objetivos finales independientes y la posibilidad de ampliar el universo con un sistema solar después de la versión 1.0.0.

## Documentación principal

- [Game Design Document (GDD)](docs/GDD.md) — visión, pilares, mundo, sistemas, progresión y alcance.
- [Registro de decisiones](docs/DECISIONS.md) — acuerdos confirmados y decisiones pendientes.
- [Arquitectura logística](docs/LOGISTICS_ARCHITECTURE.md) — cintas, insertadores, divisores, conexiones y reglas de transporte.
- [Gameplay loop](docs/GAMEPLAY_LOOP.md) — progresión general y primer ciclo industrial.
- [Mapa maestro de desarrollo](docs/DEVELOPMENT_ROADMAP.md) — hitos, orden, prioridades y criterios de entrada/salida.
- [Diseño del inventario y recogida](docs/INVENTORY_DESIGN_PROPOSAL.md) — modelo aprobado D-073, IDs, recogida, persistencia y pruebas para M1-A.
- [Reglas de trabajo](docs/WORKFLOW.md) — cómo mantenemos el foco y cerramos cada entregable.
- [Evaluación del motor](docs/ENGINE_EVALUATION.md) — decisión técnica, riesgos y criterios de validación del primer prototipo.
- [Prueba del primer APK](docs/PROTOTYPE_TESTING.md) — artefacto Android ARM64 y resultados de la prueba física.
- [Controles Android y diagnóstico](docs/ANDROID_CONTROLS_AND_DEBUG.md) — joystick visible, minería mantenida y captura de información del dispositivo.
- [Dirección visual](docs/ART_DIRECTION.md) — guía voxel industrial estilizada aprobada para planeta, robot y maquinaria.
- [Flujo profesional de producción de arte](docs/ASSET_PRODUCTION_PIPELINE.md) — Blender, materiales, modelos voxel, integración Godot, automatización y criterios de calidad.
- [Propuesta de la primera perforadora](docs/FIRST_MINING_DRILL_PROPOSAL.md) — revisión de combustible, minería por columnas, energía, contaminación, logística, datos y simulación.
- [Nomenclatura y localización](docs/TERMINOLOGY_AND_LOCALIZATION.md) — glosario español latinoamericano/inglés, reglas de nombres, IDs estables y configuración de idiomas.
- [Catálogo de recursos y materiales](docs/RESOURCE_AND_MATERIAL_CATALOG.md) — evaluación técnica preliminar de recursos, materiales procesados, componentes y cadenas industriales (R-021); permanece pendiente de aprobación.
- [Prompt de continuidad](docs/CONTINUITY_PROMPT.md) — contexto y estado del proyecto para continuar en otro chat.

## Estado del proyecto

**Fase:** hito 0.4.0 (rebanada visual y base bilingüe inicial) aceptado por el propietario el 11 de diciembre de 2026.  
**Versión del GDD:** 1.68.0.  
**Motor base del prototipo:** Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`); Unity 6.7 LTS queda como respaldo (D-056).  
**Dirección visual:** voxel industrial estilizado, aprobada por D-063. Las reglas están en docs/ART_DIRECTION.md; los tonos exactos y los assets finales se ajustarán con pruebas.
**Entregable activo:** M1 — recolección manual e inventario persistente. El orden y sus criterios están en [docs/DEVELOPMENT_ROADMAP.md](docs/DEVELOPMENT_ROADMAP.md).

D-054 define el arbitraje de carriles; D-055 el desarrollo incremental; D-056 la base tecnológica; D-057 la minería táctil con retención por bloque; D-058 la selección bajo el dedo; D-059 el laboratorio automático; D-060 el menú provisional y la personalización de controles; D-061 las acciones fijas fuera del área desplazable; D-062 fija la altura de referencia del robot en 1,85 m; D-063 aprueba la dirección voxel industrial estilizada; D-064 establece la cuadrícula universal de colocación de 1 m; D-065 la rotación normal en pasos de 90 grados; D-066 el reparto rotativo de extracción de la perforadora; D-067 los idiomas español latinoamericano e inglés; D-068 los tres primeros nombres canónicos bilingües; D-069 cinco nombres canónicos de logística; D-070 seis nombres canónicos de recursos y materiales; R-019 registra la nomenclatura por capas, D-071 aprueba la convención geológica; D-072 establece la calidad antes que la cantidad como principio rector; D-073 aprueba el inventario inicial por ranuras y pilas, con recogida parcial y sobrantes en el mundo; R-021, aún pendiente de aprobación, organiza la taxonomía industrial de materiales y componentes.

**Localización inicial:** Español (Latinoamérica) / English, 118 claves CSV, selector en Ajustes y preferencia persistente; cobertura actual de menú, controles, gráficos, HUD, DBG/benchmark/informes y nombres de bloques minables. D-070 actualiza las etiquetas Roca común y Carbón sin modificar las 118 claves ni sus IDs. Los catorce nombres iniciales de D-068/D-069/D-070 y los términos geológicos aprobados por D-071 están en el glosario; las claves de logística se incorporarán cuando sus máquinas e interfaces entren en el juego.

**Estado histórico:** la APK 0.3.4 completó el benchmark físico en SM-A035M (17/17 muestras, deriva +1,02 %, tiempos CPU/GPU disponibles). La 0.3.5 incorporó el menú y los controles personalizables. La 0.3.6 fue probada físicamente: menú, pausa/reanudación, tamaños, posiciones, sensibilidad, restablecimiento, pantalla completa 1600×720 y sistemas principales funcionaron; se identificó que algunos botones importantes quedaban debajo del área desplazable. La 0.3.7 mueve salir, volver, restablecer y TERMINAR Y GUARDAR a una barra inferior fija, dejando desplazable únicamente el contenido. CI Linux y Android ARM64 superadas en run 48860585793; el propietario confirmó que la versión está bien y se cierra su validación física.

**APK Android ARM64 0.4.0 bilingüe (versión aceptada):** [Artefacto CI de la versión aceptada](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48918284273/artifacts/16592347461). La ejecución `48918284273` pasó Linux y Android ARM64 para el commit `0e238e11732016a06e21b2e93096de9acfee79a0`; artefacto `16592347461`, 31.665.642 bytes, SHA-256 `3f095dec02649c649ca8155ea1f60efe28f25805b8d7c081d3d5d37516e3e5e6`. Incluye las 118 claves y las etiquetas Roca común / Common rock y Carbón / Coal aprobadas por D-070. El propietario confirmó que la versión 0.4.0 está bien; el hito visual y de localización inicial se considera cerrado.

## Regla central de desarrollo

Trabajamos con un único entregable activo y priorizamos la calidad antes que la cantidad (D-072). Cada sistema o contenido nuevo debe aportar valor claro, integrarse con coherencia y cumplir criterios verificables. Preferimos ampliar el juego con menos elementos bien diseñados y terminados que con un catálogo extenso de contenido superficial o repetitivo. Los prototipos pueden ser provisionales cuando prueban una hipótesis; no se confunden con contenido final. El entregable activo se termina, comprueba y documenta antes de abrir trabajo nuevo. Las ideas nuevas se registran y no desplazan esa prioridad salvo que sean necesarias para desbloquearla.

## Plataforma

Android es la plataforma de lanzamiento definida. El diseño del juego no se reducirá artificialmente por esa decisión; la viabilidad y el rendimiento se comprobarán mediante prototipos y pruebas en dispositivos reales.
