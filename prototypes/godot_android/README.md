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
- Excavación por raycast con el ratón o mediante botón táctil MINAR mantenido.
- Perfiles de dureza y tiempo base de extracción por ID de voxel.
- Guardado de bloques modificados en SQLite y autosalvado.
- Iteración táctil: joystick visible, deslizamiento derecho de cámara y botones visibles MINAR/SALTAR.
- Panel DBG con HUD de rendimiento, eventos del juego y exportación de informe JSON por portapapeles o archivo local.

La cápsula representa la escala de prueba del robot de 2 metros; no es su modelo artístico definitivo.

## Comprobaciones

El smoke test de CI verifica que la extensión registra las clases necesarias, arranca la escena, inicializa los controles visibles y el panel DBG, y ejecuta una prueba independiente de generación, excavación y persistencia SQLite.

GitHub Actions verifica la carga de las clases nativas en Linux, el arranque de la escena principal sin errores y la exportación de un APK Android ARM64 de depuración. El último artefacto correcto es [deepstar-foundry-prototype-android-arm64](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48680882366/artifacts/16470874562), de 31.534.352 bytes, con la biblioteca nativa bajo `lib/arm64-v8a/`. El artefacto se conserva 14 días. La exportación confirma el empaquetado, no el rendimiento ni la ejecución en un teléfono; esas pruebas físicas siguen pendientes.

## Estado

Los archivos de este prototipo constituyen el primer código fuente del proyecto. GitHub Actions ha verificado la instalación de Voxel Tools 1.7x, el registro de sus clases, el arranque de la escena principal, la generación de terreno, excavación, persistencia SQLite, exportación del APK Android ARM64 y la inclusión de la biblioteca nativa. Sigue pendiente instalarlo y probarlo en un teléfono real, especialmente controles táctiles, visualización del terreno, excavación, colisiones y guardado/carga.
