# Deepstar Foundry — prototipo técnico Godot

Este proyecto es el prototipo jugable incremental de Deepstar Foundry. La versión 0.4.0 incorpora la primera rebanada visual según D-063; sus assets son placeholders de prueba, no arte final.

## Versiones fijadas

- Godot Engine **4.7.2-stable**, edición estándar (sin .NET).
- Voxel Tools **1.7 GDExtension**, tag **`v1.7x`**.
- Plataforma de primera validación: Android ARM64.
- Unity 6.7 LTS permanece como alternativa si se detecta un bloqueo técnico real.

No actualizar el motor ni el plugin automáticamente. Los cambios de versión deben superar las pruebas de regresión.

## Preparar el proyecto

El plugin nativo se instala desde el release oficial fijado en `v1.7x`. Cuando no existe una instalación válida, el instalador contrasta el digest SHA-256 publicado en la metadata oficial y calcula de nuevo el hash del archivo descargado antes de extraerlo. La caché de CI conserva el plugin y un marcador con el SHA completo; si ese marcador no coincide, se descarga y verifica otra vez. Así se evita consultar la API pública en cada ejecución sin perder la comprobación criptográfica de una instalación nueva. No se versiona el binario en el repositorio; CI comprueba que Git ignore el directorio del addon.

Desde la raíz del repositorio, ejecuta:

```bash
python tools/setup_voxel_tools.py --project prototypes/godot_android
```

Después, abre `prototypes/godot_android/project.godot` con Godot 4.7.2.

El mismo paso de instalación se ejecuta automáticamente en GitHub Actions para comprobar el registro de las clases nativas.

## Localización

- Idiomas iniciales: Español (Latinoamérica) y English.
- La preferencia del juego se guarda como `auto`, `es-419` o `en`; para cargar las traducciones en Godot 4.7.2 se utiliza el locale interno `es` o `en`.
- El archivo fuente está en `translations/game.csv`, con columnas `keys,es,en`; las traducciones importadas se registran en `project.godot`.
- El idioma se puede cambiar desde Ajustes sin reiniciar la partida y la preferencia se conserva en `user://deepstar_settings.cfg`.
- La cobertura inicial incluye menús, controles, gráficos, HUD, diagnóstico/benchmark, informes y nombres de los bloques minables. Los textos de máquinas, recetas, inventario, tutoriales y lore se añadirán al integrar esos sistemas.

## Qué contiene la escena actual

- Terreno plano de bloques cúbicos mediante `VoxelTerrain` y `VoxelMesherBlocky`, con catálogo visual de piedra, tierra, grava, carbón, cobre e hierro (IDs 1–6).
- Primera rebanada visual: muestra escalonada de roca/cobre, parche de tierra, vegetación estilizada, referencia procedural del robot de 1,85 m y una silueta industrial de prueba. Los meshes de muestra son decorativos; los bloques semillados en el terreno sí conservan la interacción y persistencia voxel.
- Generación CPU, colisiones y persistencia en SQLite.
- Personaje provisional en primera persona con cápsula de colisión de 1,85 m y cámara a 1,68 m.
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

La generación base sigue produciendo piedra ID 1; los IDs 2–6 están registrados en la biblioteca y la primera entrada al mundo añade una pequeña muestra superficial de tierra, grava y cobre solo donde detecta bloques base intactos o aire, guardándola en SQLite. Esto no implementa todavía drops, inventario, mejoras ni la cadena industrial. El robot visible en la escena es una referencia procedural de arte, no el modelo final ni el cuerpo 3D del jugador.

## Comprobaciones

El workflow CI importa las traducciones CSV y comprueba claves duplicadas o vacías, IDs usados en todos los scripts GDScript del proyecto sin traducción, locales español/inglés y nombres aprobados. La búsqueda recorre las subcarpetas de `res://scripts`. La prueba de UI cambia el idioma desde Ajustes durante la sesión y comprueba que la preferencia se conserva. El workflow CI verifica las clases nativas, el arranque, el menú principal, pausa/reanudación, el tamaño cuadrado mínimo del botón SALTAR, deslizadores, arrastre táctil de los controles y persistencia de sus preferencias; también simula un toque del mundo, comprueba que la selección parte de la posición del dedo y sigue el arrastre sin soltar la minería, verifica MSAA 2×, serialización/guardado JSON DBG y generación, excavación y persistencia SQLite.

La APK 0.3.0 confirmó físicamente minería, progreso por bloque, retención, colisión, persistencia, salto, DBG y estabilidad. La 0.3.1 confirmó selección bajo el dedo, arrastre y controles sin regresiones. La 0.3.2 añadió respuesta táctil inmediata y cinco modos AA. La APK 0.3.3 incorporó el laboratorio automático. La [APK 0.3.4](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275/artifacts/16540506613) corrigió y validó físicamente el benchmark (17/17 muestras; deriva +1,02 %; tiempos CPU/GPU disponibles). La 0.3.5 introdujo el menú principal y los controles configurables. La [APK 0.3.6](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48839651406/artifacts/16553457355) añade `canvas_items + expand`, pruebas CI de 1280×720/1600×720, persistencia de tamaños/sensibilidad y arrastre de joystick/SALTAR; el propietario la validó físicamente en el SM-A035M. La [APK 0.3.7](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48860585793/artifacts/16560684865) mantiene las acciones de navegación/confirmación en una barra fija; el propietario la aceptó físicamente el 11 de diciembre de 2026. La 0.4.0 incrementa versionCode a 11 y conserva `org.deepstarfoundry.prototype.touchdebug031` y la firma estable para instalarse como actualización.

**APK Android ARM64 0.4.0 bilingüe (versión aceptada):** [Artefacto CI asociado](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48918284273/artifacts/16592347461). CI Linux y Android ARM64 superadas en run `48918284273`, commit `0e238e1`; artefacto `16592347461` (31.665.642 bytes), SHA-256 `3f095dec02649c649ca8155ea1f60efe28f25805b8d7c081d3d5d37516e3e5e6`. El propietario confirmó que la versión 0.4.0 está bien el 11 de diciembre de 2026; el hito se considera aceptado.

## Estado

Los archivos de este prototipo constituyen el código fuente del prototipo Android. La APK 0.3.7 fue aceptada físicamente por el propietario. La primera rebanada visual 0.4.0 pasó CI Linux/Android ARM64 en el run `48914465769` y generó el artefacto `16589498643`. El propietario confirmó que la versión está bien; no se mantiene como validación pendiente. La referencia del robot mide 1,85 m; su modelo procedural es provisional. El export aún informa que no hay icono de aplicación configurado; debe añadirse cuando exista un diseño aprobado.
