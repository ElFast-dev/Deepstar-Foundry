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
- Contorno del bloque al que apunta la cámara, configurable desde DBG.
- Mantener el dedo en la zona derecha inicia minería; arrastrar el mismo dedo gira la cámara sin detener la minería ni perder la continuidad del contacto.
- Avance de minería independiente por voxel, conservado 5 segundos desde la última interacción.
- No hay botón MINAR ni barra de progreso permanente.
- Botón SALTAR.
- Panel DBG con HUD de rendimiento, resolución 3D 100/85/70 %, eventos y exportación de informe JSON por portapapeles/archivo.

La escena solo genera piedra ID 1. Los perfiles de tierra, grava, carbón, cobre y hierro son datos preparados, pero no aparecen todavía como bloques del mundo. Tampoco están implementados drops, herramientas, inventario o mejoras. La cápsula sigue siendo un marcador visual, no el robot artístico definitivo.

## Comprobaciones

El workflow CI verifica las clases nativas, el arranque y el HUD, simula la pulsación derecha para minar y el arrastre para mirar, valida la serialización/guardado del informe JSON DBG y prueba la generación, excavación y persistencia SQLite.

El workflow CI 48716651901 pasó la batería ampliada en Linux y Android ARM64. Incluye la ausencia de botón/barra, el contorno del voxel, el gesto derecho continuo, el avance de minería por bloque y su ventana de retención, las opciones DBG, la persistencia y la exportación. El artefacto [APK 0.3.0](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48716651901/artifacts/16488742482) tiene 31.567.390 bytes comprimidos. Mantiene el package ID `org.deepstarfoundry.prototype.touchdebug`, por lo que actualiza la aplicación de prueba 0.2.0 sin reemplazar la primera instalación 0.1.0.

## Estado

Los archivos de este prototipo constituyen el primer código fuente del proyecto. El propietario ya validó físicamente la base y la APK 0.2.0. La nueva versión 0.3.0 incorpora selección visual del voxel, minería por contacto continuo y memoria de avance de cinco segundos por bloque; está exportada y pasó CI. Sigue pendiente la prueba táctil en el Samsung SM-A035M. El joystick sigue marcado como provisional.
