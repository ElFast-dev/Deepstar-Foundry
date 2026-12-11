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

## Qué contiene la primera escena

- Un terreno plano de bloques cúbicos con `VoxelTerrain` y `VoxelMesherBlocky`.
- Generación CPU para no depender inicialmente de compute shaders.
- Un personaje provisional con cápsula de colisión y cámara en primera persona.
- `VoxelViewer` para solicitar las regiones cercanas.
- Excavación por raycast con el ratón o mediante toque en la zona derecha.
- Guardado de bloques modificados en SQLite y autosalvado.
- Controles táctiles provisionales: arrastrar a la izquierda para moverse, deslizar a la derecha para mirar, tocar a la derecha para excavar y usar la esquina inferior derecha para saltar.

La cápsula representa la escala de prueba del robot de 2 metros; no es su modelo artístico definitivo.

## Comprobaciones

El smoke test de CI verifica que la extensión registra las clases necesarias. La escena también debe abrirse y ejecutarse en el editor para validar generación, colisiones, excavación y persistencia.

GitHub Actions tiene dos comprobaciones: carga de las clases nativas en Linux y exportación de un APK Android ARM64 de depuración. El APK generado se publica como artefacto de CI durante 14 días. Una exportación correcta confirma el empaquetado, no el rendimiento ni la ejecución real en un teléfono; esas dos cosas requieren pruebas físicas.

## Estado

Los archivos de este prototipo constituyen el primer código fuente del proyecto. GitHub Actions ya ha verificado en Linux la instalación de Voxel Tools 1.7x, la carga de la GDExtension y el registro de sus clases. La exportación Android ARM64 y la ejecución de la escena en un dispositivo real siguen pendientes de confirmación.
