# Deepstar Foundry — prototipo técnico Godot

Este proyecto es la primera prueba ejecutable de la base tecnológica del juego. No es todavía una versión jugable completa ni representa el arte final.

## Versiones fijadas

- Godot Engine **4.7.2-stable**, edición estándar (sin .NET).
- Voxel Tools **1.7 GDExtension**, tag **`v1.7x`**.
- Plataforma de primera validación: Android ARM64.
- Unity 6.7 LTS permanece como alternativa si se detecta un bloqueo técnico real.

No actualizar el motor ni el plugin automáticamente. Los cambios de versión deben superar las pruebas de regresión.

## Preparar el proyecto

El plugin nativo se descarga desde el release oficial fijado en `v1.7x`; no se copia su binario dentro del repositorio.

Desde la raíz del repositorio, ejecuta:

```bash
python tools/setup_voxel_tools.py --project prototypes/godot_android
```

Después, abre `prototypes/godot_android/project.godot` con Godot 4.7.2.

El mismo paso de instalación se ejecuta automáticamente en GitHub Actions para comprobar el registro de las clases nativas.

## Qué contiene la escena actual

- Terreno plano de bloques cúbicos mediante `VoxelTerrain` y `VoxelMesherBlocky`.
- Generación CPU, colisiones y persistencia en SQLite.
- Personaje provisional con cápsula de 2 m y cámara en primera persona.
- `VoxelViewer` para solicitar las regiones cercanas.
- Joystick táctil visible a la izquierda; el diseño final queda abierto.
- Contorno del bloque bajo el punto táctil real, configurable desde DBG; durante el arrastre sigue al dedo mientras la cámara gira.
- Tocar un bloque del mundo 3D inicia minería; arrastrar el mismo dedo actualiza el bloque bajo el toque y gira la cámara sin detener la minería ni perder la continuidad del contacto.
- Avance de minería independiente por voxel, conservado 5 segundos desde la última interacción.
- No hay botón MINAR ni barra de progreso permanente.
- Botón SALTAR.
- Panel DBG con HUD de rendimiento, resolución 3D 100/85/70 %, eventos y exportación de informe JSON por portapapeles/archivo.
- MSAA 2× en 3D para reducir dientes de sierra; validar su coste visual y de rendimiento en el dispositivo.

La escena solo genera piedra ID 1. Los perfiles de tierra, grava, carbón, cobre y hierro son datos preparados, pero no aparecen todavía como bloques del mundo. Tampoco están implementados drops, herramientas, inventario o mejoras. La cápsula sigue siendo un marcador visual, no el robot artístico definitivo.

## Comprobaciones

El workflow CI verifica las clases nativas, el arranque y el HUD, simula un toque del mundo fuera de la antigua zona fija derecha, comprueba que la selección parte de la posición del dedo y sigue el arrastre sin soltar la minería, verifica MSAA 2×, serialización/guardado JSON DBG y generación, excavación y persistencia SQLite.

La APK 0.3.0 fue probada físicamente y confirmó minería táctil, progreso por bloque, retención, colisión, persistencia, salto, DBG y estabilidad; su selección estaba centrada en cámara. El propietario aclaró que la selección debe seguir el punto del dedo y reportó dientes de sierra. La APK correctiva [0.3.1](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48722868112/artifacts/16490852901) usa rayo desde la coordenada táctil, MSAA 2× y firma de depuración estable. CI Linux y Android ARM64 pasó en run 48722868112. Se instala como segunda app con package ID `org.deepstarfoundry.prototype.touchdebug031` para preservar el mundo de 0.3.0.

## Estado

Los archivos de este prototipo constituyen el código fuente del prototipo Android. Las builds 0.1.0, 0.2.0 y 0.3.0 fueron validadas físicamente. La APK 0.3.1 está exportada, pasó CI y se instala en paralelo a 0.3.0; falta validarla en el Samsung SM-A035M para confirmar selección bajo el dedo y antialiasing. El joystick continúa provisional.
