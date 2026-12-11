# Controles Android y diagnóstico — Deepstar Foundry

## 1. Controles táctiles

| Elemento | Acción |
|---|---|
| Joystick visible inferior izquierdo | Movimiento del personaje en el plano horizontal. Es provisional; su diseño final queda abierto. |
| Contacto en la zona derecha | Al apoyar el dedo comienza la extracción del bloque que esté resaltado. |
| Arrastrar mientras se mantiene el contacto derecho | Gira la cámara y cambia el bloque objetivo sin cancelar la extracción ni levantar el dedo. |
| Soltar el contacto derecho | Detiene la extracción activa, pero conserva temporalmente el trabajo acumulado de cada bloque. |
| Botón SALTAR | Solicita un salto. |
| Botón DBG | Abre/cierra ajustes técnicos y diagnóstico. |

**No existe botón MINAR ni barra de progreso de minería.** La intención es que el jugador apunte con el dedo, vea el contorno del bloque y mantenga el contacto para extraerlo. El dedo puede desplazarse para mirar a otro bloque y comenzar a trabajar ese nuevo objetivo sin soltarlo.

El raycast parte del centro de la cámara; el contorno identifica el bloque que el jugador está mirando. La zona táctil derecha funciona como contacto de extracción y gesto de cámara. El joystick izquierdo y el botón SALTAR se mantienen separados para evitar que sus controles se confundan con la cámara.

## 2. Contorno del bloque apuntado

- Se dibuja un marco cúbico alrededor del voxel señalado por el raycast.
- El marco se actualiza al cambiar la orientación de la cámara.
- El control **«Marcar contorno del bloque apuntado»** del panel DBG permite activarlo o desactivarlo.
- La preferencia se guarda localmente y se conserva al cerrar/reabrir.
- Cuando no hay un bloque sólido dentro del alcance, el contorno desaparece.

El contorno no equivale a una selección permanente del mundo: representa el bloque al que se está apuntando en ese momento.

## 3. Progreso de minería por bloque

Cada bloque guarda su propio avance, identificado por posición e ID de voxel. Esto evita perder trabajo cuando el jugador cambia la mirada accidentalmente o decide trabajar en otro bloque.

Reglas actuales:

1. Mantener contacto derecho aplica trabajo al bloque resaltado.
2. Al cambiar de objetivo, el bloque anterior conserva su avance.
3. Si el jugador vuelve al mismo bloque antes de que transcurran **5 segundos desde su última extracción**, continúa desde el avance guardado.
4. Si pasan más de cinco segundos sin volver a trabajarlo, su avance se reinicia.
5. Soltar el dedo detiene la extracción, pero **no elimina inmediatamente** el avance guardado.
6. Si el bloque llega al tiempo requerido, se elimina del terreno, se actualiza la colisión y se solicita el guardado en SQLite.

Los tiempos actuales son valores provisionales del prototipo:

| ID | Perfil | Tiempo base |
|---:|---|---:|
| 1 | Piedra | 1,6 s |
| 2 | Tierra | 0,55 s |
| 3 | Grava | 0,9 s |
| 4 | Mena de carbón | 2,0 s |
| 5 | Mena de cobre | 2,2 s |
| 6 | Mena de hierro | 2,6 s |

Solo aparece piedra ID 1 en el terreno actual. Los otros perfiles están preparados como datos, pero sus bloques no se generan todavía. Tampoco se implementan drops, inventario, herramientas, niveles de herramienta o modificadores. El diseño futuro podrá hacer que la herramienta y las mejoras modifiquen el tiempo requerido, pero no se simulará hasta integrar esos sistemas.

## 4. Ajuste de rendimiento: resolución 3D

El panel DBG permite seleccionar:

- **100 % — nativa:** calidad 3D completa.
- **85 % — equilibrada:** reduce el buffer de renderizado 3D; la interfaz 2D permanece en resolución nativa.
- **70 % — rendimiento:** reduce aún más la resolución 3D, con mayor suavizado/pérdida de detalle.

La escala seleccionada se guarda localmente. Es un control de diagnóstico y ajuste, no una promesa de FPS concreto. El escalado de resolución puede ayudar cuando el cuello de botella está en la GPU; reduce detalle y no sustituye optimizaciones de geometría, materiales o simulación. Referencia: [Godot 4.7 — resolución 3D](https://docs.godotengine.org/en/4.7/tutorials/3d/resolution_scaling.html).

### Primer perfil físico comunicado

Dispositivo: **Samsung SM-A035M**, Android 13, Mali-G57, Vulkan con renderer Mobile, pantalla 1600 × 720 y refresco de 60 Hz. El modelo corresponde a la familia Galaxy A03. Samsung documenta variantes de 3 GB de RAM; otras variantes de A03 se comercializaron con diferentes capacidades, por lo que el informe del juego no permite identificar la RAM física de este teléfono solo por el código de modelo. Véase [Samsung Galaxy A03 SM-A035M](https://www.samsung.com/mx/smartphones/galaxy-a/galaxy-a03-black-32gb-sm-a035mzkaltm/).

Dos muestras de los informes DBG (FPS se refiere a la ventana del último segundo; TIME_PROCESS es el tiempo del último fotograma concreto, por lo que ambos valores pueden diferir cuando la carga cambia):

| Métrica | Muestra 1 | Muestra 2 |
|---|---:|---:|
| FPS | 31 | 37 |
| Tiempo de proceso/fotograma reportado | 36,99 ms | 34,03 ms |
| Tiempo de física | 5,65 ms | 7,15 ms |
| Draw calls | 55 | 52 |
| Objetos renderizados | 881 | 878 |
| Memoria estática del juego | 49,2 MiB | 49,2 MiB |
| Memoria de vídeo reportada | 47,3 MiB | 47,3 MiB |

Son capturas puntuales, no un promedio de una sesión prolongada ni una medición separada de CPU/GPU. Godot define TIME_FPS como los fotogramas del último segundo y TIME_PROCESS como el tiempo necesario para completar un fotograma; el primero se actualiza una vez por segundo, así que no se debe exigir que ambos sean recíprocos exactos. El propietario informó que el juego permanece estable y que no observa calentamiento excesivo. Aun así, las muestras quedan por debajo de 60 FPS y se usarán para comparar las escalas 100/85/70 y optimizar el escenario antes de aumentar su complejidad. Referencia: [Godot 4.7 — Performance](https://docs.godotengine.org/en/4.7/classes/class_performance.html). La variante exacta de RAM sigue sin confirmarse.

## 5. Panel DBG e informe copiable

El panel permite:

- Activar/desactivar un HUD de FPS, tiempo de proceso/física y memoria consultable.
- Activar/desactivar el historial de eventos recientes del juego.
- Activar/desactivar el contorno del bloque.
- Cambiar la resolución 3D y guardar la preferencia.
- Copiar el informe técnico como JSON al portapapeles.
- Guardar el informe como `user://deepstar_debug_report.json`.

El JSON incluye:

- Modelo del dispositivo, versión del sistema, procesador reportado y cantidad de núcleos lógicos.
- Idioma, resolución, DPI, escala, orientación, frecuencia de pantalla y soporte táctil.
- Adaptador gráfico, renderer, controlador y datos del driver cuando estén disponibles.
- Versión de Godot, build del prototipo y ajustes de diagnóstico.
- FPS, tiempo de proceso/física, memoria estática consultable, memoria gráfica, objetos, nodos, llamadas de dibujo y contadores disponibles.
- Posición/velocidad del personaje, estado de suelo, bloque objetivo, cantidad de avances conservados y tiempo de retención.
- Estadísticas de streaming del terreno y eventos recientes generados por el propio juego.

El informe no recopila IMEI, número de serie, identificadores publicitarios, contactos, archivos personales ni ubicación. No requiere permiso de ubicación.

### Límites

La API portable usada no expone la RAM física total ni la temperatura de la batería/SoC. La memoria estática puede valer 0 en builds de lanzamiento. El nombre del procesador puede estar vacío en Android aunque el modelo permita identificar la familia de dispositivo; los detalles del driver también pueden no estar disponibles. El historial es de eventos del propio juego, no un registro completo de Android (`logcat`).

## 6. Estado técnico y pruebas

- [x] Joystick virtual visible (diseño aún provisional).
- [x] Contacto derecho inicia la extracción.
- [x] Arrastre derecho cambia la cámara sin soltar el contacto de minería.
- [x] Avance independiente por bloque.
- [x] Retención de cinco segundos y reinicio por expiración.
- [x] Botón MINAR y barra de progreso eliminados.
- [x] Contorno del voxel y ajuste activable/desactivable.
- [x] Ajustes de resolución 3D 100/85/70 %.
- [x] Informe JSON, guardado local y copia al portapapeles.
- [x] Pruebas CI de gestos, retención temporal, visibilidad del contorno y opciones de diagnóstico.
- [x] CI de Linux y exportación Android ARM64 0.3.0 (run 48716651901).
- [ ] Segunda prueba física de contorno, minería al mantener, cambio de objetivo sin soltar y ajuste de resolución.
- [ ] Drops, inventario, herramientas y balance final de minería.

Los resultados de las pruebas del teléfono y el artefacto de la siguiente APK se registran en [PROTOTYPE_TESTING.md](PROTOTYPE_TESTING.md).
