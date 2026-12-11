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
- En la APK 0.3.7, salir, volver, restablecer y terminar la edición de controles aparecen en una barra inferior fija, separada del contenido desplazable.
- Contorno del bloque bajo el punto táctil real, configurable desde DBG; durante el arrastre sigue al dedo mientras la cámara gira.
- Tocar un bloque del mundo 3D inicia minería; arrastrar el mismo dedo actualiza el bloque bajo el toque y gira la cámara sin detener la minería ni perder la continuidad del contacto.
- Avance de minería independiente por voxel, conservado 5 segundos desde la última interacción.
- No hay botón MINAR ni barra de progreso permanente.
- Joystick táctil configurable: tamaño 144–240 unidades de interfaz y posición libre mediante arrastre.
- Botón SALTAR cuadrado, 144 × 144 unidades de interfaz por defecto, ajustable entre 120–200 y movible en pantalla.
- Ajuste de sensibilidad de cámara. Tamaños, posiciones y sensibilidad se guardan en `user://deepstar_settings.cfg`; hay una opción para restaurar los controles.
- La base de interfaz es 1280×720 con `canvas_items + expand` para ocupar pantallas horizontales anchas; DBG informa el modo y aspecto de escala de contenido.
- Panel DBG con HUD de rendimiento, resolución 3D 100/85/70 %, eventos, informe JSON y comparación de AA: MSAA 2×/4×, SMAA 1×, FXAA y desactivado.
- MSAA 2× en 3D para reducir dientes de sierra; validar su coste visual y de rendimiento en el dispositivo.

La escena solo genera piedra ID 1. Los perfiles de tierra, grava, carbón, cobre y hierro son datos preparados, pero no aparecen todavía como bloques del mundo. Tampoco están implementados drops, herramientas, inventario o mejoras. La cápsula sigue siendo un marcador visual, no el robot artístico definitivo.

## Comprobaciones

El workflow CI verifica las clases nativas, el arranque, el menú principal, pausa/reanudación, el tamaño cuadrado mínimo del botón SALTAR, deslizadores, arrastre táctil de los controles y persistencia de sus preferencias; también simula un toque del mundo, comprueba que la selección parte de la posición del dedo y sigue el arrastre sin soltar la minería, verifica MSAA 2×, serialización/guardado JSON DBG y generación, excavación y persistencia SQLite.

La APK 0.3.0 confirmó físicamente minería, progreso por bloque, retención, colisión, persistencia, salto, DBG y estabilidad. La 0.3.1 confirmó selección bajo el dedo, arrastre y controles sin regresiones. La 0.3.2 añadió respuesta táctil inmediata y cinco modos AA. La APK 0.3.3 incorporó el laboratorio automático. La [APK 0.3.4](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275/artifacts/16540506613) corrigió y validó físicamente el benchmark (17/17 muestras; deriva +1,02 %; tiempos CPU/GPU disponibles). La 0.3.5 introdujo el menú principal y los controles configurables. La [APK 0.3.6](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48839651406/artifacts/16553457355) añade `canvas_items + expand`, pruebas CI de 1280×720/1600×720, persistencia de tamaños/sensibilidad y arrastre de joystick/SALTAR; el propietario la validó físicamente en el SM-A035M. La [APK 0.3.7](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48860585793/artifacts/16560684865) mantiene las acciones de navegación/confirmación en una barra fija, prueba por CI que el footer no se desplaza con el contenido, y se encuentra pendiente de validación física. Conserva `org.deepstarfoundry.prototype.touchdebug031` y la firma estable para actualizar sin borrar datos.

## Estado

Los archivos de este prototipo constituyen el código fuente del prototipo Android. La APK 0.3.6 fue probada físicamente en el SM-A035M. La APK 0.3.7 está exportada y pasó CI Linux/Android ARM64; ahora debe probarse físicamente para confirmar que las acciones del menú permanecen siempre visibles mientras el contenido se desplaza cuando sea necesario. El siguiente gran bloque después de cerrar esta prueba será el planeta y el robot.
