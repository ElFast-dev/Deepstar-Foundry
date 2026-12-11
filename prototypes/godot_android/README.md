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
- Iteración táctil: joystick visible; mantener quieto el dedo a la derecha para minar; arrastrar a la derecha para mirar; botones MINAR/SALTAR y etiqueta visible de ayuda.
- Panel DBG con HUD de rendimiento, eventos del juego y exportación de informe JSON por portapapeles o archivo local.

La cápsula representa la escala de prueba del robot de 2 metros; no es su modelo artístico definitivo.

## Comprobaciones

El workflow CI verifica las clases nativas, el arranque y el HUD, simula la pulsación derecha para minar y el arrastre para mirar, valida la serialización/guardado del informe JSON DBG y prueba la generación, excavación y persistencia SQLite.

El workflow CI 48716432628 pasó la batería ampliada en Linux y Android ARM64, incluyendo la ausencia de botón/barra, contorno del voxel, gesto derecho continuo, avance de minería por bloque y el informe DBG. La versión 0.3.0 se está exportando en el [run 48716651901](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48716651901). Mantiene el package ID `org.deepstarfoundry.prototype.touchdebug`, por lo que actualiza la aplicación de prueba 0.2.0 sin reemplazar la primera instalación 0.1.0.

## Estado

Los archivos de este prototipo constituyen el primer código fuente del proyecto. El propietario ya validó físicamente la base y la APK 0.2.0. La nueva versión 0.3.0 incorpora la selección visual del voxel y memoria de minería individual por bloque; su exportación está completada y la prueba táctil en el mismo Samsung SM-A035M queda pendiente. El joystick sigue marcado como provisional.
