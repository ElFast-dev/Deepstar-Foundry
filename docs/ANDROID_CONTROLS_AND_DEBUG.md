# Controles Android y diagnóstico — Deepstar Foundry

## 1. Controles táctiles

| Elemento | Acción |
|---|---|
| Joystick visible inferior izquierdo | Movimiento del personaje en el plano horizontal. Es provisional; su diseño final queda abierto. |
| Tocar una zona del mundo 3D | El bloque bajo el punto real del dedo se resalta y comienza la extracción. Los controles de interfaz y el joystick conservan sus zonas y prioridad. |
| Arrastrar manteniendo el mismo dedo | Gira la cámara y actualiza el bloque bajo el dedo sin cancelar la extracción ni levantarlo. |
| Soltar el contacto | Detiene la extracción activa, pero conserva temporalmente el trabajo acumulado de cada bloque. |
| Botón SALTAR | Solicita un salto. |
| Botón DBG | Abre/cierra ajustes técnicos y diagnóstico. |

**No existe botón MINAR ni barra de progreso de minería.** El jugador toca directamente el bloque visible que desea extraer; el contorno debe aparecer sobre el voxel bajo el dedo. Mantener el contacto lo mina. Si arrastra el mismo dedo, la cámara gira y la selección se actualiza con la nueva posición táctil, sin interrumpir la minería.

El rayo de selección se calcula con la coordenada real del dedo dentro del viewport, mediante la proyección de cámara de ese punto de pantalla. No se usa el centro de la cámara como objetivo táctil. Los eventos que reciben el joystick, SALTAR, DBG u otros controles de interfaz se consumen por esos controles y no deben iniciar minería.

## 2. Contorno del bloque apuntado

- Se dibuja un marco cúbico alrededor del voxel bajo el punto de contacto del dedo.
- Al arrastrar, el marco sigue la nueva posición del dedo y la nueva orientación de la cámara.
- En móvil no se muestra un bloque seleccionado cuando no hay contacto táctil activo; en escritorio se conserva la selección central de cámara.
- El control **«Marcar contorno del bloque apuntado»** del panel DBG permite activarlo o desactivarlo.
- La preferencia se guarda localmente y se conserva al cerrar/reabrir.
- Cuando no hay un bloque sólido dentro del alcance, el contorno desaparece.

El contorno no equivale a una selección permanente del mundo: representa el bloque al que se está apuntando en ese momento.

## 3. Progreso de minería por bloque

Cada bloque guarda su propio avance, identificado por posición e ID de voxel. Esto evita perder trabajo cuando el jugador cambia la mirada accidentalmente o decide trabajar en otro bloque.

Reglas actuales:

1. Tocar el mundo 3D coloca el punto de selección bajo el dedo y aplica trabajo al bloque resaltado mientras se mantiene el contacto.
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

La escala seleccionada se guarda localmente. Es un control de diagnóstico y ajuste, no una promesa de FPS concreto. El escalado de resolución puede ayudar cuando el cuello de botella está en la GPU; reduce detalle y no sustituye optimizaciones de geometría, materiales o simulación.

La APK 0.3.1 aplicó **MSAA 2× en 3D**. El propietario confirmó que está activo, pero las capturas aún muestran escalonado residual en el horizonte; falta comparar contra un método alternativo en la misma escena. La APK 0.3.2 añade modos DBG MSAA 2×, MSAA 4×, SMAA 1×, FXAA y desactivado. Es independiente del escalado de resolución. Godot documenta que MSAA suaviza bordes geométricos; SMAA/FXAA son postprocesos con otras características y posible desenfoque. Referencias: [Godot 4.7 — antialiasing 3D](https://docs.godotengine.org/en/4.7/tutorials/3d/3d_antialiasing.html) y [Viewport](https://docs.godotengine.org/en/4.7/classes/class_viewport.html).

### Perfil inicial físico y comparación de escalas — APK 0.3.0

Dispositivo: **Samsung SM-A035M**, Android 13, GPU Mali-G57, Vulkan con renderer Mobile, pantalla 1600 × 720 y refresco de 60 Hz. Los informes se generaron el 11 de diciembre de 2026 a las 00:04:30, 00:07:17 y 00:08:54, hora de Panamá.

| Escala 3D | FPS | TIME_PROCESS (ms) | Física (ms) | Draw calls | Objetos renderizados | Memoria de vídeo (MiB) |
|---:|---:|---:|---:|---:|---:|---:|
| 70 % | 60 | 21,154 | 6,723 | 55 | 866 | 53,6 |
| 85 % | 56 | 30,864 | 4,615 | 49 | 841 | 56,5 |
| 100 % | 40 | 34,246 | 9,880 | 54 | 860 | 58,2 |

La tendencia de estas capturas favorece el 70 % y sitúa 100 % como la opción más costosa, pero los informes no corresponden a posiciones/orientaciones idénticas ni a un benchmark repetido en una escena congelada. Por ello no son promedios ni permiten atribuir toda la diferencia a la resolución. La métrica TIME_PROCESS registra el tiempo de un fotograma concreto, mientras FPS cuenta fotogramas durante el último segundo; no se deben tratar como medidas recíprocas de la misma ventana. En las tres escalas, el propietario observó dientes de sierra en los bordes 3D; por eso la APK 0.3.1 introduce MSAA 2×. El propietario no reportó calentamiento excesivo ni inestabilidad.

La memoria estática del juego estuvo alrededor de 49,6–49,7 MiB en las tres muestras. El informe identifica el renderer y la GPU, pero no permite conocer la RAM física total ni la temperatura física del SoC/batería. La RAM exacta del teléfono sigue sin confirmarse.
### Validación gráfica de APK 0.3.1 — 11 de diciembre de 2026

El propietario compartió tres capturas con 56, 58 y 59 FPS; 32,3, 32,4 y 30,4 ms de fotograma; VRAM de 57,9, 62,3 y 66,1 MiB; RAM estática de la app cercana a 49,5 MiB. Por la VRAM, el orden parece corresponder a escalas 70 %, 85 % y 100 %, pero las capturas no muestran el ajuste activo. Esta correspondencia es una inferencia y no se usa como benchmark confirmado.

Los informes JSON registran en orden 100 %, 85 % y 70 %:

| Escala 3D | FPS | TIME_PROCESS (ms) | Física (ms) | VRAM (bytes) |
|---:|---:|---:|---:|---:|
| 100 % | 54 | 32,451 | 2,766 | 68.509.424 |
| 85 % | 60 | 15,888 | 2,609 | 64.777.456 |
| 70 % | 59 | 32,264 | 2,763 | 60.221.680 |

Los tres informes confirman MSAA 2× activo (`msaa_3d=1`). El usuario confirmó que selección bajo el dedo, arrastre, minería y controles funcionan, aunque la respuesta del contorno puede mejorar. Las imágenes todavía muestran algo de escalonado en el horizonte. Sin una captura equivalente con AA desactivado no se puede cuantificar cuánto suavizó MSAA 2×.

La APK 0.3.2 permite comparar desde DBG MSAA 2×/4×, SMAA 1×, FXAA y desactivado. La comparación física de estos métodos en una misma escena queda pendiente.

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

## 6. Laboratorio automático de rendimiento

El panel DBG incluye una herramienta para ejecutar las pruebas gráficas sin cambiar manualmente escalas y métodos.

**Uso:** abre DBG y pulsa **INICIAR PRUEBA AUTOMÁTICA**. El juego congela temporalmente el personaje y la cámara, ejecuta los 15 ajustes únicos (3 escalas × 5 métodos AA), añade un control 85 % + MSAA 2× antes y después, y muestra el progreso. La ejecución nominal tarda aproximadamente 2 minutos más las capturas y el empaquetado. Puedes cancelarla; los datos parciales quedan identificados como tales. La APK 0.3.4 es la versión con el método de medición corregido y ya fue validada físicamente en el SM-A035M. No es necesario repetir la misma escena hasta que haya nuevo contenido gráfico relevante.

Las 15 combinaciones se recorren en orden aleatorio registrado. Cada una tiene 2 segundos de estabilización y 5 segundos de medida. La herramienta toma cinco capturas PNG sin pérdida de antialiasing al 85 % y mide:
- FPS promedio con fotogramas realmente dibujados (delta de Engine.get_frames_drawn / tiempo monotónico).
- Frecuencia de callbacks process_frame por separado; no se confunde con FPS mostrados.
- FPS mínimo por intervalos aproximados de un segundo.
- Monitor TIME_PROCESS del motor: media, mediana, p95, p99 y máximo. En la prueba física su p95 no coincidió de forma consistente con los FPS dibujados; no usarlo como único criterio de clasificación.
- Tiempo de renderizado CPU/GPU del viewport cuando RenderingServer/driver lo proporcionan.
- Tiempo de física, draw calls, objetos renderizados y memoria gráfica/estática disponible.

La herramienta activa la medición CPU/GPU del viewport; si el driver devuelve cero, el informe lo declara no disponible. Tampoco mide la temperatura física ni la RAM total del teléfono. La diferencia entre los controles inicial y final sirve como advertencia de deriva, no como termómetro. En la 0.3.4 se avisa al acercarse al 10 % de deriva (8–10 %) y al alcanzarlo. El personaje, la cámara y la base SQLite no se modifican.

Al terminar, el selector de archivos nativo permite guardar el ZIP en Descargas u otra carpeta elegida. El paquete incluye `results.json`, `results.csv`, cinco capturas PNG sin pérdida y `README.txt`. También se puede copiar un resumen textual al portapapeles para pegarlo en el chat.

La primera prueba física 0.3.4 (run 20261211_160824) completó 17/17 muestras y tuvo deriva de referencia +1,02 %. Los resultados muestran 70 % + MSAA 2× en 60,26 FPS / GPU p95 10,91 ms y 70 % + MSAA 4× en 60,07 FPS / GPU p95 12,10 ms. 100 % no mantuvo 60 FPS con los métodos probados. MSAA 2× y desactivado generaron imágenes idénticas en la escena sencilla; por ello no se ha fijado aún un preset final. Ver tabla completa y análisis en PROTOTYPE_TESTING.md. Repetir benchmark solo cuando exista un mundo/personaje con geometría representativa.
## 7. Estado técnico y pruebas

- [x] Joystick virtual visible (diseño aún provisional).
- [x] Tocar el bloque del mundo inicia la extracción desde la coordenada real del dedo.
- [x] Arrastre derecho cambia la cámara sin soltar el contacto de minería.
- [x] Avance independiente por bloque.
- [x] Retención de cinco segundos y reinicio por expiración.
- [x] Botón MINAR y barra de progreso eliminados.
- [x] El contorno se activa/desactiva desde DBG.
- [x] La extracción, el gesto continuo, el cambio de bloque y la retención por cinco segundos pasaron la prueba física 0.3.0.
- [x] Los controles, la colisión, la persistencia, el salto y el panel/JSON DBG pasaron la prueba física 0.3.0.
- [x] Las escalas 3D 100/85/70 aplican el cambio y la interfaz 2D permanece nítida.
- [x] La comparación inicial registró 60/56/40 FPS, respectivamente, en capturas no idénticas.
- [x] Selección bajo el dedo y arrastre probados físicamente en 0.3.1; el propietario solicita mejorar la inmediatez del contorno.
- [x] MSAA 2× activo en los tres informes 0.3.1; las capturas aún muestran escalonado residual.
- [x] CI Linux y exportación Android ARM64 0.3.2 (run 48741809855).
- [x] Laboratorio automático 0.3.3: matriz de 15 combinaciones, métricas, CSV y ZIP pasaron CI Linux; exportación Android ARM64 superada (run 48751485250). Primer benchmark físico recibido: 17/17 muestras y cinco JPG, pero deriva −9,96 % y método de FPS necesita corrección.
- [x] Corrección del benchmark 0.3.4: fotogramas dibujados, callbacks separados, métricas CPU/GPU cuando están disponibles y capturas PNG; CI Linux y Android ARM64 superada (run 48817461275).
- [x] Prueba física 0.3.4: 17/17 muestras, ZIP y PNG revisados; deriva +1,02 %; tiempos CPU/GPU disponibles.
- [x] Comparación inicial de MSAA 2×/4×, SMAA, FXAA y desactivado; preset definitivo pendiente de una escena con mundo/personaje representativos.
- [x] DBG 0.3.2 ofrece MSAA 2×/4×, SMAA 1×, FXAA y desactivado; la opción se guarda y se registra en JSON.
- [x] Menú principal/pausa, tamaños configurables, sensibilidad de cámara, edición de posiciones y restauración implementados en 0.3.5.
- [x] CI de 0.3.6: aspecto expandido, pruebas 1280×720/1600×720, límites de controles/menú, persistencia de ambos controles y sensibilidad, y arrastre independiente; run 48839651406.
- [ ] Validación física de 0.3.6 en SM-A035M: menú, personalización, reinicio, sensibilidad y ausencia de franjas/recortes en 1600×720.
- [ ] Prueba física de la respuesta táctil inmediata y comparación visual/rendimiento de los cinco métodos en 0.3.2.
- [x] Informe JSON, guardado local y copia al portapapeles.
- [ ] Drops, inventario, herramientas y balance final de minería.

Los resultados de las pruebas del teléfono y el artefacto de la siguiente APK se registran en [PROTOTYPE_TESTING.md](PROTOTYPE_TESTING.md).

## 8. Menú provisional y personalización de controles — APK 0.3.5/0.3.6/0.3.7

El prototipo abre un menú principal provisional al iniciar. Incluye ENTRAR AL MUNDO/CONTINUAR, AJUSTES y SALIR DEL PROTOTIPO. Durante la partida, el botón MENÚ abre la pausa; desde ella se puede continuar. El botón Atrás de Android navega hacia atrás entre páginas del menú y, desde el menú principal, solicita salir guardando el mundo.

En AJUSTES > CONTROLES TÁCTILES se puede cambiar:

| Control | Rango del prototipo | Valor inicial |
|---|---:|---:|
| Joystick | 144–240 unidades de interfaz | 188 |
| Botón SALTAR cuadrado | 120–200 unidades de interfaz | 144 × 144 |
| Sensibilidad de cámara | 0,0010–0,0050 | 0,0025 |

EDITAR POSICIONES EN PANTALLA crea tiradores para mover joystick y SALTAR. TERMINAR Y GUARDAR conserva las posiciones normalizadas respecto al viewport. RESTABLECER CONTROLES devuelve tamaños, posiciones y sensibilidad predeterminados. Las preferencias se almacenan en `user://deepstar_settings.cfg`; no forman un sistema de ranuras de partida. El menú y sus valores son provisionales.

En AJUSTES > PANTALLA Y GRÁFICOS siguen disponibles las escalas 3D 100/85/70 % y los cinco métodos de antialiasing.

### Adaptación horizontal — APK 0.3.6

El proyecto usa una base de 1280×720, `window/stretch/mode=canvas_items` y `window/stretch/aspect=expand`. `expand` amplía el área lógica visible para relaciones de aspecto más anchas en lugar de mantener un marco 16:9 con franjas laterales. El HUD, menú, joystick y botón de salto se reposicionan respecto al tamaño de viewport; la interfaz 2D conserva `canvas_items`.

El informe DBG añade `content_scale_mode` y `content_scale_aspect` para diagnosticar el ajuste activo. CI simula los tamaños 1280×720 y 1600×720 y verifica que controles y panel de menú se mantengan dentro del área. La ausencia real de franjas y cualquier recorte solo se confirma en el teléfono.

### Validación física de 0.3.6 — completada

El propietario confirmó el funcionamiento del menú inicial, entrada al mundo, pausa/reanudación, tamaños y posiciones de ambos controles, persistencia, sensibilidad, restauración, pantalla 1600×720, ausencia de controles cortados, minería, salto, cámara, guardado, DBG y Atrás de Android. La única mejora solicitada fue evitar que los botones de acción quedaran debajo del contenido desplazable.

### Barra fija de acciones — APK 0.3.7

Las acciones principales se separan del `ScrollContainer` y se colocan en una barra inferior fija. En cada página:

| Página | Acciones fijas |
|---|---|
| Menú principal | SALIR DEL PROTOTIPO |
| Ajustes | VOLVER AL MENÚ PRINCIPAL |
| Controles táctiles | RESTABLECER CONTROLES · VOLVER A AJUSTES |
| Pantalla y gráficos | VOLVER A AJUSTES |
| Editor de posiciones | TERMINAR Y GUARDAR |

Solo el contenido central puede desplazarse. El editor oculta su ScrollContainer y muestra directamente TERMINAR Y GUARDAR. Cambiar de página restablece el desplazamiento al inicio. La barra inferior tiene botones de al menos 52 unidades de interfaz.

### Validación física pendiente — APK 0.3.7

1. Actualizar 0.3.6 a 0.3.7 sin desinstalar ni borrar datos.
2. Comprobar que SALIR DEL PROTOTIPO está siempre visible en el menú principal.
3. Abrir AJUSTES y confirmar que VOLVER AL MENÚ PRINCIPAL está fijo.
4. Abrir CONTROLES TÁCTILES y comprobar que RESTABLECER CONTROLES y VOLVER A AJUSTES están visibles sin desplazarse al final.
5. Abrir EDITAR POSICIONES EN PANTALLA y confirmar que TERMINAR Y GUARDAR aparece sin deslizar, se puede pulsar y sale del modo de edición.
6. Mover joystick y SALTAR; terminar y comprobar que las posiciones se guardan.
7. Abrir PANTALLA Y GRÁFICOS y comprobar que VOLVER A AJUSTES está fijo.
8. Cuando el contenido central necesite desplazarse, verificar que sigue respondiendo al gesto táctil y que el footer permanece inmóvil.
9. Cambiar entre páginas y confirmar que cada una empieza arriba.
10. Repetir cámara, joystick, salto, minería, pausa, persistencia y botón Atrás de Android.
