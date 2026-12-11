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
- Menú principal provisional al iniciar, con entrada al mundo, ajustes y salida; botón MENÚ para pausar durante la partida y reanudar sin perder el mundo. El botón Atrás de Android abre el menú de pausa.
- Contorno del bloque bajo el punto táctil real, configurable desde DBG; durante el arrastre sigue al dedo mientras la cámara gira.
- Tocar un bloque del mundo 3D inicia minería; arrastrar el mismo dedo actualiza el bloque bajo el toque y gira la cámara sin detener la minería ni perder la continuidad del contacto.
- Avance de minería independiente por voxel, conservado 5 segundos desde la última interacción.
- No hay botón MINAR ni barra de progreso permanente.
- Joystick táctil configurable: tamaño 144–240 px lógicos y posición libre mediante arrastre.\n- Botón SALTAR cuadrado, 144 × 144 px lógicos por defecto, ajustable entre 120–200 px y movible en pantalla.\n- Ajuste de sensibilidad de cámara. Tamaños, posiciones y sensibilidad se guardan en `user://deepstar_settings.cfg`; hay una opción para restaurar los controles.
- Panel DBG con HUD de rendimiento, resolución 3D 100/85/70 %, eventos, informe JSON y comparación de AA: MSAA 2×/4×, SMAA 1×, FXAA y desactivado.
- MSAA 2× en 3D para reducir dientes de sierra; validar su coste visual y de rendimiento en el dispositivo.

La escena solo genera piedra ID 1. Los perfiles de tierra, grava, carbón, cobre y hierro son datos preparados, pero no aparecen todavía como bloques del mundo. Tampoco están implementados drops, herramientas, inventario o mejoras. La cápsula sigue siendo un marcador visual, no el robot artístico definitivo.

## Comprobaciones

El workflow CI verifica las clases nativas, el arranque, el menú principal, pausa/reanudación, el tamaño cuadrado mínimo del botón SALTAR, deslizadores, arrastre táctil de los controles y persistencia de sus preferencias; también simula un toque del mundo, comprueba que la selección parte de la posición del dedo y sigue el arrastre sin soltar la minería, verifica MSAA 2×, serialización/guardado JSON DBG y generación, excavación y persistencia SQLite.

La APK 0.3.0 confirmó físicamente minería, progreso por bloque, retención, colisión, persistencia, salto, DBG y estabilidad. La 0.3.1 confirmó selección bajo el dedo, arrastre y controles sin regresiones. La 0.3.2 añadió respuesta táctil inmediata y cinco modos AA. La APK 0.3.3 incorporó el laboratorio automático. La [APK 0.3.4](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275/artifacts/16540506613) corrigió el benchmark con fotogramas realmente dibujados, tiempos CPU/GPU disponibles y PNG sin pérdida. CI Linux y Android ARM64 pasó en run 48817461275. El propietario ejecutó físicamente la 0.3.4 en SM-A035M: 17/17 muestras, controles +1,02 %, cinco capturas PNG y ZIP completo. El candidato de rendimiento inicial es 70 % + MSAA 2×; aún no se fija preset final. La 0.3.5 añade el menú y la personalización de controles: la validación CI cubre el flujo de interfaz y la exportación ARM64, pero la nueva interfaz aún requiere comprobación física en teléfono. Conserva `org.deepstarfoundry.prototype.touchdebug031` y la firma estable para actualizar sin borrar datos.

## Estado

Los archivos de este prototipo constituyen el código fuente del prototipo Android. Las builds 0.1.0–0.3.1 fueron validadas físicamente. La APK 0.3.4 está exportada, pasó CI Linux/Android ARM64 y completó el benchmark físico en SM-A035M. La 0.3.5 añade el menú principal/pausa y los controles táctiles personalizables; está pendiente de validación física antes de considerarla confirmada en el teléfono. El arte del planeta y el robot sigue siendo el siguiente gran bloque visual.
