# Prueba física y validación Android — Deepstar Foundry

> **Motor:** Godot 4.7.2-stable  
> **Voxel:** Voxel Tools 1.7 GDExtension `v1.7x`  
> **Dispositivo físico probado:** Samsung SM-A035M, Android 13, Mali-G57, Vulkan/Mobile, pantalla 1600 × 720 a 60 Hz.  
> **Estado:** APK 0.1.0–0.3.7 con validaciones físicas descritas en este documento. El propietario confirmó la 0.3.6 en SM-A035M y aceptó físicamente la 0.3.7 el 11 de diciembre de 2026. La 0.3.7 mantiene las acciones críticas en un footer fijo fuera del contenido desplazable; CI Linux y Android ARM64 superadas en run 48860585793.

---

## 1. Resultados de las dos primeras pruebas físicas

### Build 0.1.0 — base del mundo y personaje

El propietario confirmó que la instalación, arranque, cielo/terreno, colisiones, desplazamiento, cámara, salto, excavación, guardado y persistencia funcionaban. No observó calentamiento excesivo, bloqueos ni caídas graves durante varios minutos.

### Build 0.2.0 — controles visibles y panel DBG

El propietario confirmó:
- Los botones MINAR, SALTAR y DBG se veían claramente.
- El joystick funcionaba bien, aunque su diseño no es definitivo.
- El deslizamiento de cámara era fluido.
- Mantener MINAR rompía la piedra con el tiempo previsto.
- La interacción derecha permitía minar y cambiar de mirada.
- Colisión, persistencia, salto, panel DBG, portapapeles y guardado del JSON funcionaban.
- La sesión seguía estable, sin calentamiento excesivo ni caídas graves.

El feedback de uso dio lugar a D-057: quitar el botón MINAR y la barra, seleccionar el bloque con contorno y conservar el progreso individual por bloque durante cinco segundos.

## 2. Perfil físico y rendimiento de referencia

El informe identifica el dispositivo como **SM-A035M**, familia Samsung Galaxy A03, Android 13 (SDK 33), 8 núcleos lógicos, GPU Mali-G57, renderer Mobile sobre Vulkan y pantalla de 1600 × 720 a 60 Hz. El nombre del procesador reportado por Godot está vacío. La familia SM-A035M corresponde al Galaxy A03; Samsung publica variantes con 3 GB de RAM, pero no podemos deducir la capacidad exacta de este teléfono únicamente del código de modelo. Referencias: [ficha oficial Samsung Galaxy A03 SM-A035M](https://www.samsung.com/mx/smartphones/galaxy-a/galaxy-a03-black-32gb-sm-a035mzkaltm/) y [base de dispositivos SM-A035M](https://www.deviceinfo.app/devices/samsung/galaxy-a03/).

Dos muestras comunicadas mediante DBG:

| Métrica | Informe 1 | Informe 2 |
|---|---:|---:|
| FPS | 31 | 37 |
| Tiempo de proceso/fotograma reportado | 36,993 ms | 34,033 ms |
| Tiempo de física | 5,650 ms | 7,151 ms |
| Draw calls | 55 | 52 |
| Objetos renderizados | 881 | 878 |
| Nodos | 40 | 40 |
| Objetos Godot | 1.901 | 1.900 |
| Memoria estática del juego | 49,2 MiB | 49,2 MiB |
| Pico de memoria estática | 54,0 MiB | 49,4 MiB |
| Memoria de vídeo reportada | 47,3 MiB | 47,3 MiB |

Son dos instantáneas, no un promedio de una sesión sostenida ni una medición aislada de CPU y GPU. En Godot, FPS cuenta los fotogramas renderizados durante el último segundo (actualizado una vez por segundo), mientras que TIME_PROCESS es el tiempo de un fotograma concreto; por eso sus valores no tienen que ser recíprocos exactos cuando la carga varía. No se observó sobrecalentamiento según el propietario. Los valores de FPS quedan por debajo de 60 Hz, por lo que la siguiente iteración permite comparar escalas 3D de 100 %, 85 % y 70 % sin cambiar la resolución de la interfaz 2D. El escalado puede ayudar si el límite está en la GPU, pero hay que comprobarlo en el mismo dispositivo y en la misma escena. Referencia: [Godot 4.7 — Performance monitors](https://docs.godotengine.org/en/4.7/classes/class_performance.html).

La temperatura física y la RAM total del dispositivo no están disponibles mediante la API portable usada. La cantidad de RAM exacta de la unidad todavía no está confirmada.

## 3. APK 0.3.0 — artefacto Android ARM64

La ficha del artefacto 0.3.0 se conserva como registro histórico. La prueba física posterior está documentada en la sección 7.

- **Versión:** 0.3.0.
- **Paquete:** `org.deepstarfoundry.prototype.touchdebug` (actualiza la aplicación de pruebas 0.2.0).
- **Nombre:** Deepstar Foundry — Minería.
- **Ejecución CI completa:** [run 48716651901](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48716651901).
- **Descarga del artefacto ZIP:** [deepstar-foundry-prototype-android-arm64](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48716651901/artifacts/16488742482).
- **Artefacto ID:** `16488742482`.
- **Tamaño del ZIP:** 31.567.390 bytes.
- **SHA-256 del ZIP:** `f19d2f80d4cb1ba0dd4364885402b14ca40089b1e0b656934f3eba1db05cfe07`.
- **Creado:** 10 de diciembre de 2026, 23:55:34 (Panamá).
- **Caduca:** 24 de diciembre de 2026, 23:55:32 (Panamá).

Los dos trabajos del workflow terminaron en éxito. Linux validó la escena, gestos, memoria de minería por bloque, contorno, ausencia del botón/barra, ajustes de diagnóstico, JSON y persistencia voxel. Android exportó el APK e incluyó la biblioteca nativa Voxel Tools en `lib/arm64-v8a/`.

**Problema de firma identificado:** la APK 0.3.0 se generó con una clave de depuración temporal diferente de la usada en builds anteriores, por lo que Android no permitió actualizar la 0.2.0 y fue necesario desinstalar la app de pruebas. El workflow usa una clave de depuración estable para 0.3.1 y las builds posteriores. Para evitar pedir al propietario que desinstale la 0.3.0 y pierda su mundo, la APK 0.3.1 se distribuye con un identificador de aplicación separado; se instala en paralelo y no sustituye ni borra 0.3.0 ni la original 0.1.0. La siguiente versión de pruebas deberá mantener el nuevo ID para actualizar esta app. La clave publicada en el repositorio es exclusivamente de depuración; nunca se utilizará para una versión de producción.

## 4. APK 0.3.0 — nueva interacción de minería (comportamiento probado)

La 0.3.0 resaltaba el bloque desde el centro de la cámara. Ese comportamiento era diferente de la selección directa bajo el dedo que el propietario esperaba; D-058 corrige esta especificación en la 0.3.1.

La tercera iteración contiene:

- Joystick visible a la izquierda, todavía provisional.
- Contorno alrededor del voxel al que apunta la cámara.
- Opción DBG para activar/desactivar el contorno.
- Mantener el contacto derecho inicia minería.
- Arrastrar el dedo mientras se mantiene el contacto mueve la cámara y cambia el objetivo sin detener la minería.
- No hay botón MINAR ni barra de progreso permanente.
- Cada voxel mantiene su propio trabajo acumulado.
- El avance vuelve a utilizarse al apuntar otra vez al mismo bloque dentro de cinco segundos.
- Soltar el dedo detiene la acción, pero mantiene el avance durante esos cinco segundos.
- Pasado el plazo sin trabajar el bloque, el avance se reinicia.
- La rotura sigue modificando el voxel real, su colisión y el guardado SQLite.
- DBG ofrece escalas de resolución 3D 100/85/70 %.

El joystick se conserva porque el propietario lo considera funcional, pero no se ha aprobado como diseño definitivo.

### Perfiles de extracción preparados

| ID | Perfil | Tiempo base provisional |
|---:|---|---:|
| 1 | Roca común (produce Piedra) | 1,6 s |
| 2 | Tierra | 0,55 s |
| 3 | Grava | 0,9 s |
| 4 | Carbón | 2,0 s |
| 5 | Mineral de cobre | 2,2 s |
| 6 | Mineral de hierro | 2,6 s |

La escena sigue generando únicamente **Roca común** (ID 1); el objeto que produce al agotarse se denomina **Piedra**. Los demás perfiles son datos preparados, no materiales ya disponibles en el mundo. Drops, inventario, herramientas, mejoras y modificadores todavía no están implementados.

## 5. Panel DBG

El informe copiable contiene datos de modelo/sistema, pantalla, GPU/renderer, métricas de rendimiento, memoria consultable, estado del jugador, terreno, ajustes de diagnóstico y eventos recientes del propio juego.

También permite:
- Mostrar/ocultar el HUD de rendimiento.
- Activar/desactivar el historial de eventos.
- Activar/desactivar el contorno.
- Cambiar la escala de resolución 3D a 100 %, 85 % o 70 %.
- Copiar el informe JSON al portapapeles.
- Guardarlo en `user://deepstar_debug_report.json`.

El informe no incluye IMEI, número de serie, ubicación, contactos, archivos personales ni identificadores publicitarios. No es un volcado completo de Android ni sustituye `logcat`.

## 6. Verificación automática de la tercera iteración

GitHub Actions comprueba:
1. Inicio del proyecto y ausencia de errores de script.
2. Ausencia del botón MINAR y de la barra de progreso.
3. Creación y visibilidad del contorno para un voxel apuntado.
4. Contacto derecho que inicia minería y arrastre que mueve la cámara sin liberar la minería.
5. Conservación del avance al cambiar de bloque, volver dentro de cinco segundos y soltar el contacto.
6. Reinicio del avance después de cinco segundos.
7. Activación/desactivación del contorno y cambio de la escala 3D.
8. Serialización JSON, actualización del panel y guardado del informe.
9. Generación voxel, excavación, persistencia SQLite y exportación Android ARM64 con biblioteca nativa.

En la ejecución final 48722868112, ambos trabajos (Linux y Android ARM64) terminaron en éxito. La exportación utilizó la clave estable de depuración y generó el artefacto 16490852901 de la APK 0.3.1 con package ID independiente.

## 7. Resultado de la prueba física de la APK 0.3.0

El propietario confirmó que funcionaron el joystick, cámara, minería mantenida, cambio de objetivo sin levantar el dedo, progreso independiente por voxel, reanudación dentro de cinco segundos, reinicio tras expirar el plazo, colisión al romper bloques, persistencia tras cerrar/reabrir, salto, panel DBG, copia/guardado JSON y estabilidad sin calentamiento excesivo.

El contorno y su opción DBG funcionaban, pero la selección se resolvía desde el centro de la cámara. El propietario aclaró que la selección debe corresponder al píxel bajo su dedo para que la minería táctil sea cómoda. También observó dientes de sierra en todas las escalas 3D, aunque la interfaz 2D permanecía nítida. Estos dos hallazgos originaron D-058 y la APK 0.3.1.

### Mediciones recibidas

| Escala 3D | FPS | TIME_PROCESS (ms) | Física (ms) | Draw calls | Objetos renderizados | Memoria de vídeo (bytes) | Hora Panamá |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 70 % | 60 | 21,154 | 6,723 | 55 | 866 | 56.220.608 | 00:04:30 |
| 85 % | 56 | 30,864 | 4,615 | 49 | 841 | 59.288.864 | 00:07:17 |
| 100 % | 40 | 34,246 | 9,880 | 54 | 860 | 61.027.136 | 00:08:54 |

Los tres reportes fueron generados el 11 de diciembre de 2026 en el Samsung SM-A035M, con Mali-G57, Vulkan/Mobile y pantalla de 60 Hz. Las capturas se realizaron en posiciones/orientaciones distintas y no representan un benchmark repetible; sugieren que 70 % rindió mejor en esas sesiones, pero no aíslan causalmente el efecto de la resolución. FPS es el recuento del último segundo y TIME_PROCESS es el tiempo de un fotograma concreto. La memoria estática del juego fue aproximadamente 49,6–49,7 MiB. No hubo calentamiento excesivo ni inestabilidad reportados.

## 8. APK 0.3.1 — corrección de selección y antialiasing (validada físicamente)

- **Versión:** 0.3.1; `versionCode=4`.
- **Paquete:** `org.deepstarfoundry.prototype.touchdebug031` (instalación paralela, no reemplaza 0.3.0).
- **Nombre visible:** `Deepstar Foundry — Prueba 0.3.1`.
- **CI completa con este paquete:** [run 48722868112](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48722868112).
- **Artefacto ZIP Android ARM64:** [deepstar-foundry-prototype-android-arm64](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48722868112/artifacts/16490852901).
- **Artefacto ID:** `16490852901`; ZIP de 31.569.443 bytes.
- **Creación:** 11 de diciembre de 2026, 00:45:04 hora de Panamá.
- **Caducidad:** 25 de diciembre de 2026, 00:45:02 hora de Panamá.
- **Compatibilidad de datos:** instala en paralelo para conservar el mundo privado de la app 0.3.0 y la app original 0.1.0.
- **Firma:** clave estable de depuración del prototipo. Solo sirve para builds de prueba; no es una credencial de publicación.

El cambio de selección utiliza `Camera3D.project_ray_origin()` y `project_ray_normal()` con la coordenada real del dedo. El mismo dedo actualiza la selección mientras arrastra y gira la cámara; los controles GUI y joystick mantienen prioridad. En móvil no se resalta un voxel sin contacto activo; escritorio mantiene el objetivo central. Se añade MSAA 2× para suavizar las aristas geométricas 3D, independientemente de la escala 100/85/70 %. La nueva build también incluye en DBG el valor de MSAA.

CI confirmó que la prueba de contacto se inicia fuera de la antigua zona fija derecha, que el rayo táctil difiere del rayo central, que el arrastre actualiza el punto objetivo sin liberar minería, que el contorno/DBG y MSAA 2× se reportan correctamente, y que continúan pasando la integración voxel/SQLite y la exportación ARM64 con biblioteca nativa. Esto no sustituye la prueba visual y táctil en el teléfono.

### Resultado de la prueba física — APK 0.3.1

- [x] Tocar bloques en distintas posiciones: el contorno aparece bajo el dedo; el propietario considera que puede mejorarse.
- [x] Arrastrar el mismo dedo: el contorno sigue la selección, la cámara gira y la minería continúa; la respuesta todavía puede pulirse.
- [x] Joystick, salto, DBG, guardado JSON y minería siguen funcionando sin regresiones reportadas.
- [x] Los tres informes confirman MSAA 2× activo.
- [ ] Elegir el método de antialiasing más adecuado; las capturas todavía muestran algo de escalonado en el horizonte.
- [x] La app original 0.1.0 y la app de pruebas 0.3.0 se mantienen separadas; la 0.3.1 se instaló como una segunda app.

**Instalación de 0.3.1:** instalar la APK como una segunda app. No es necesario desinstalar 0.3.0 ni perder su mundo; tampoco desinstalar la aplicación 0.1.0. Mantener el package ID `org.deepstarfoundry.prototype.touchdebug031` para que las próximas builds de pruebas se actualicen sobre esta nueva instalación.

## 9. Resultado físico de la APK 0.3.1 y siguiente iteración

El propietario confirmó en el Samsung SM-A035M:
- La selección desde distintas posiciones de pantalla funciona y el contorno aparece bajo el dedo, aunque se considera mejorable.
- El arrastre del mismo dedo actualiza el objetivo y gira la cámara sin interrumpir la minería; también se considera mejorable.
- Joystick, salto, DBG, guardado, minería y las demás funciones probadas no presentan regresiones reportadas.

### Capturas y métricas

Las tres capturas muestran **56, 58 y 59 FPS**, tiempos de fotograma de **32,3; 32,4 y 30,4 ms**, VRAM de **57,9; 62,3 y 66,1 MiB**, y RAM del proceso cercana a **49,5 MiB**. Por la VRAM, el orden parece corresponder a escalas 70 %, 85 % y 100 %, pero las imágenes no muestran el ajuste activo; se conserva como inferencia, no como dato confirmado.

Los informes JSON registran las escalas 3D en orden 100 %, 85 % y 70 %:

| Escala 3D | FPS | TIME_PROCESS (ms) | Física (ms) | VRAM (bytes) |
|---:|---:|---:|---:|---:|
| 100 % | 54 | 32,451 | 2,766 | 68.509.424 |
| 85 % | 60 | 15,888 | 2,609 | 64.777.456 |
| 70 % | 59 | 32,264 | 2,763 | 60.221.680 |

Los informes y capturas muestran un comportamiento cercano a 60 FPS, pero las muestras no son un benchmark controlado. FPS cuenta el último segundo y TIME_PROCESS mide un fotograma concreto; sus valores no tienen que coincidir de forma recíproca. El uso de memoria gráfica crece al subir la escala. La memoria estática del proceso se mantiene alrededor de 49,5 MiB.

Los tres informes confirman MSAA 2× (valor msaa_3d=1). Las imágenes aún muestran un escalonado leve en el horizonte. Sin una captura equivalente con antialiasing desactivado no se puede cuantificar cuánto suavizó MSAA 2×.

## 10. APK 0.3.2 — refinamiento del tacto y comparación de antialiasing

**CI Linux y Android ARM64 superadas** en el run 48741809855.

- El jugador emite un evento de objetivo al tocar, arrastrar y soltar.
- El contorno se recalcula inmediatamente en respuesta a esos eventos, en lugar de esperar el temporizador de 0,06 segundos. El refresco temporizado permanece como respaldo para escritorio.
- DBG ofrece cinco métodos: MSAA 2×, MSAA 4×, SMAA 1×, FXAA y desactivado.
- El ajuste se guarda localmente y el JSON registra MSAA, Screen-space AA y la opción elegida.
- Versión del paquete: 0.3.2 (versionCode=5); mantiene el package ID org.deepstarfoundry.prototype.touchdebug031.
- CI completa: [run 48741809855](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48741809855).
- Artefacto Android ARM64: [deepstar-foundry-prototype-android-arm64](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48741809855/artifacts/16499032861).
- Artefacto ID: 16499032861; tamaño ZIP 31.573.486 bytes.
- Creación: 11 de diciembre de 2026, 03:08:46 hora de Panamá.
- Caducidad: 25 de diciembre de 2026, 03:08:42 hora de Panamá.
- Ambos trabajos CI terminaron correctamente: Linux validó la escena, DBG, selección y persistencia; Android ARM64 exportó el APK y verificó la biblioteca nativa Voxel Tools.

El propietario había confirmado en la 0.3.1 que la selección bajo el dedo y el arrastre funcionaban, aunque la respuesta del contorno todavía era mejorable. No consta una prueba física separada de la 0.3.2.

## 11. APK 0.3.3 — primer benchmark físico

**CI Linux y Android ARM64 superadas** en el run 48751485250; posteriormente, el propietario ejecutó el benchmark en el Samsung SM-A035M.

La APK 0.3.3 añade el botón INICIAR PRUEBA AUTOMÁTICA en DBG. El primer benchmark físico completó correctamente las 17 muestras (15 combinaciones + 2 controles), generó cinco capturas JPG y exportó el ZIP. El archivo recibido fue Deepstar_Benchmark_20261211_152906.zip.

### Datos de la primera ejecución

- Dispositivo: SM-A035M, Mali-G57, Android 13, Vulkan/Mobile, 1280×720 de viewport.
- Control inicial: 60,07 FPS a 85 % + MSAA 2×.
- Control final: 54,09 FPS con la misma configuración.
- Deriva entre controles: −9,96 %. El indicador original no marcó warning porque el valor exacto quedó ligeramente por debajo del 10 %, aunque el texto redondeado mostró −10,0 %.
- La ejecución completó 15 combinaciones y cinco capturas; el paquete contenía results.json, results.csv, captures/ y README.txt.

| Escala 3D | AA | FPS promedio informado | p95 de TIME_PROCESS (ms) |
|---:|---|---:|---:|
| 70 % | Desactivado | 60,1 | 17,86 |
| 70 % | MSAA 2× | 59,9 | 18,80 |
| 70 % | MSAA 4× | 59,5 | 31,55 |
| 70 % | FXAA | 59,9 | 32,62 |
| 70 % | SMAA 1× | 50,1 | 34,67 |
| 85 % | Desactivado | 59,7 | 18,60 |
| 85 % | MSAA 2× | 52,7 | 33,29 |
| 85 % | MSAA 4× | 59,7 | 33,62 |
| 85 % | FXAA | 43,1 | 36,85 |
| 85 % | SMAA 1× | 40,0 | 34,56 |
| 100 % | Desactivado | 39,9 | 33,91 |
| 100 % | MSAA 2× | 57,9 | 33,49 |
| 100 % | MSAA 4× | 42,5 | 36,57 |
| 100 % | FXAA | 39,9 | 39,09 |
| 100 % | SMAA 1× | 39,9 | 35,92 |

Las cifras muestran variación irregular. La escala 70 % quedó cerca de 60 FPS con cuatro de los cinco métodos, mientras SMAA registró 50,1 FPS. Sin embargo, el 85 % y el 100 % presentan combinaciones con promedios de FPS que no concuerdan bien con los percentiles/medias de TIME_PROCESS. La deriva de −9,96 % además indica que la referencia cambió de forma relevante durante la misma sesión.

### Revisión de las cinco capturas

Las capturas se tomaron con escala 85 %. Las imágenes MSAA 2× y desactivado son idénticas píxel por píxel en los JPG recibidos. MSAA 4× modifica una pequeña parte de los bordes; SMAA/FXAA modifican algo más de píxeles y muestran una transición ligeramente más suave/borrosa en el horizonte. La escena es una superficie muy plana con pocos bordes geométricos; además, JPEG puede ocultar diferencias pequeñas. No es suficiente para determinar qué método produce el mejor resultado en el juego real.

### Conclusión de la primera ejecución

El benchmark 0.3.3 demuestra que el flujo automático, el informe y la exportación funcionan. No permite elegir todavía una escala ni un antialiasing definitivos. El cálculo de FPS se basaba en callbacks process_frame en vez del contador explícito de fotogramas dibujados, y el sistema no había habilitado la medición CPU/GPU del viewport disponible en Godot 4.7. La deriva quedó justo por debajo del umbral del 10 % y no se advirtió por el redondeo mostrado.

Estos hallazgos originan R-015 y la corrección técnica de la APK 0.3.4. No se debe tomar la tabla anterior como selección definitiva de ajustes.

## 12. APK 0.3.4 — corrección del benchmark

**CI Linux y Android ARM64 superadas** en el run 48817461275; la prueba física también se completó el 11 de diciembre de 2026.

- Versión del paquete: 0.3.4 (versionCode=7).
- Mantiene el package ID org.deepstarfoundry.prototype.touchdebug031 y la firma estable; actualiza la aplicación de prueba 0.3.3 sin borrar sus datos.
- Nombre visible: Deepstar Foundry — Prueba 0.3.4.
- CI completa: [run 48817461275](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275).
- Artefacto Android ARM64: [deepstar-foundry-prototype-android-arm64](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275/artifacts/16540506613).
- Artefacto ID: 16540506613; ZIP de 31.612.604 bytes.
- Creación: 11 de diciembre de 2026 a las 10:48:34 hora de Panamá.
- Caducidad: 25 de diciembre de 2026 a las 10:48:31 hora de Panamá.

### Correcciones

1. FPS promedio calculado con Engine.get_frames_drawn() delta / tiempo monotónico.
2. Conteo y tasa de callbacks SceneTree.process_frame registrados por separado.
3. Activación de RenderingServer.viewport_set_measure_render_time() para recopilar tiempo de renderizado CPU/GPU cuando el controlador lo admite. Si el valor GPU es cero, se declara no disponible.
4. Se mantienen separados TIME_PROCESS y los tiempos específicos de renderizado CPU/GPU.
5. Capturas PNG sin pérdida, en lugar de JPG.
6. Se añade una advertencia cuando la deriva se aproxima al umbral (8–10 %), además de la advertencia al alcanzar el 10 %.

CI Linux comprobó la matriz, estadísticas, CSV, generación del ZIP y capturas PNG; también pasó el arranque, DBG y la integración voxel/SQLite. Android ARM64 se exportó correctamente y verificó Voxel Tools. La disponibilidad efectiva del temporizador GPU en el Mali-G57 solo puede confirmarse en el teléfono.

### Siguiente prueba física — APK 0.3.4

1. Instalar la APK 0.3.4 como actualización de la aplicación de prueba 0.3.3. No desinstalar ni borrar datos.
2. Abrir la misma zona representativa y dejar el teléfono estable.
3. Abrir DBG y pulsar INICIAR PRUEBA AUTOMÁTICA una sola vez. No cambiar manualmente escalas ni AA.
4. Al terminar, guardar el ZIP en Descargas con el selector nativo de Android y adjuntarlo al chat.
5. Comprobar que el CSV incluye rendered_frames, process_frame_callbacks, GPU/CPU rendering times y que results.json indica si GPU timing estuvo disponible.
6. Revisar las cinco capturas PNG y confirmar que las preferencias originales y el mundo SQLite permanecen intactos.

**No desinstalar:** la 0.3.4 actualiza org.deepstarfoundry.prototype.touchdebug031, la aplicación paralela de pruebas. Mantener la original 0.1.0 y las apps históricas; no borrar sus datos.

## 13. Resultados físicos de APK 0.3.4 — ejecución 20261211_160824

**Resultado:** prueba completada correctamente. El propietario compartió `Deepstar_Benchmark_20261211_160824.zip`.

### Integridad y dispositivo

- 17/17 muestras: 15 combinaciones gráficas y 2 controles 85 % + MSAA 2×.
- Cinco capturas PNG sin pérdida, 1280×720. El ZIP contiene `results.json`, `results.csv`, `README.txt` y `captures/`.
- Samsung SM-A035M, Android 13, Mali-G57, Vulkan/Mobile, pantalla 1600×720, viewport 1280×720, 60 Hz; Godot 4.7.2-stable.
- Tiempo CPU y GPU del viewport disponibles en las 17 muestras.
- Posición del jugador (0, 0.000798, 0) y cámara (0,0,0) registradas; el reporte indica que el terreno/SQLite no fue modificado.

### Estabilidad de la sesión

| Control | FPS promedio |
|---|---:|
| Antes | 59,05 |
| Después | 59,66 |

Deriva: **+1,02 %**. La primera ejecución 0.3.3 había registrado −9,96 %; esta 0.3.4 permaneció estable entre controles y no emitió advertencia. No equivale a medir temperatura del SoC.

### Matriz de resultados

| Escala 3D | AA | FPS | GPU media (ms) | GPU p95 (ms) | VRAM media (MiB) |
|---:|---|---:|---:|---:|---:|
| 70 % | Desactivado | 54,09 | 11,84 | 17,11 | 63,78 |
| 70 % | FXAA | 59,24 | 12,85 | 13,84 | 65,54 |
| 70 % | MSAA 2× | 60,26 | 10,48 | 10,91 | 67,35 |
| 70 % | MSAA 4× | 60,07 | 11,70 | 12,10 | 77,78 |
| 70 % | SMAA 1× | 56,07 | 14,61 | 15,11 | 71,79 |
| 85 % | Desactivado | 60,06 | 12,45 | 12,86 | 65,95 |
| 85 % | FXAA | 40,18 | 17,19 | 21,00 | 68,57 |
| 85 % | MSAA 2× | 50,08 | 13,77 | 17,24 | 71,69 |
| 85 % | MSAA 4× | 56,86 | 13,96 | 15,47 | 86,67 |
| 85 % | SMAA 1× | 40,17 | 18,40 | 19,91 | 78,39 |
| 100 % | Desactivado | 40,11 | 21,96 | 23,99 | 67,86 |
| 100 % | FXAA | 40,11 | 18,99 | 21,03 | 67,86 |
| 100 % | MSAA 2× | 55,27 | 14,71 | 16,10 | 75,50 |
| 100 % | MSAA 4× | 43,11 | 16,14 | 17,47 | 95,98 |
| 100 % | SMAA 1× | 39,81 | 22,08 | 24,16 | 81,01 |

### Lectura técnica

- 70 % + MSAA 2× fue el mejor resultado de rendimiento: 60,26 FPS, GPU media 10,48 ms y p95 10,91 ms.
- 70 % + MSAA 4× también mantuvo 60,07 FPS; su GPU p95 fue 12,10 ms y su VRAM media 77,78 MiB, frente a 67,35 MiB con MSAA 2×.
- A 85 %, sin AA alcanzó 60,06 FPS. MSAA 4× alcanzó 56,86 FPS. SMAA y FXAA bajaron a unos 40 FPS.
- A 100 %, los modos sin AA, SMAA y FXAA quedaron cerca de 40 FPS. MSAA 2× alcanzó 55,27 FPS; MSAA 4×, 43,11 FPS.
- Tiempo de renderizado CPU: aproximadamente 0,90–1,43 ms. GPU: 10,48–22,08 ms. La carga más costosa aparece del lado GPU; la métrica CPU de RenderingServer solo cubre operaciones de renderizado, no todos los scripts ni la simulación.

### Revisión objetiva de las imágenes

- Los PNG de MSAA 2× y antialiasing desactivado son idénticos byte por byte (0 píxeles diferentes). El informe, sin embargo, registra MSAA 2× (`msaa_3d=1`) y desactivado (`msaa_3d=0`) correctamente.
- MSAA 4× difiere de la imagen sin AA en 9.157 píxeles de 921.600 (0,994 %), concentrados en los bordes de la geometría/horizonte.
- SMAA cambia 81.937 píxeles (8,89 %) y FXAA 90.090 (9,78 %), con cambios de postprocesado más extendidos.
- Una diferencia de píxeles no equivale por sí sola a una medida de calidad. La escena es muy sencilla y no permite concluir que MSAA 2× no funcione en otras geometrías; hay que evaluarlo con un robot, árboles y estructuras de mundo representativas.

### Limitación del monitor TIME_PROCESS

El p95 de `Performance.TIME_PROCESS` permaneció entre 18 y 43 ms incluso en algunas muestras que generaron cerca de 60 FPS. La documentación de Godot avisa de que algunos monitores de Performance pueden retrasarse hasta un segundo; muestrear repetidamente un monitor retrasado y tratar cada lectura como un intervalo independiente puede distorsionar su distribución. El FPS basado en fotogramas realmente dibujados (`Engine.get_frames_drawn`) y el tiempo GPU de RenderingServer son los indicadores principales de esta ejecución. El campo TIME_PROCESS se conserva como monitor del motor, pero su p95 no se emplea para clasificar las configuraciones.

### Conclusión y siguiente etapa

El benchmark 0.3.4 queda validado. No se fijará todavía un ajuste gráfico definitivo: 70 % + MSAA 2× es el mejor candidato de rendimiento, y 70 % + MSAA 4× es un candidato de mayor suavizado geométrico, pero las capturas disponibles son solo a 85 %. Se conserva el selector DBG y no se requiere repetir inmediatamente la misma escena.

El siguiente hito es construir una escena visualmente representativa con el planeta inicial y el robot humanoide de 1,85 m, siguiendo la dirección voxel industrial estilizada D-063. Se reevaluará el perfil gráfico cuando exista geometría real de mundo/personaje, sin repetir benchmarks idénticos cada vez que se cambie un detalle menor.

## 14. APK 0.3.5 — menú principal y controles táctiles personalizables

**CI Linux y Android ARM64 superadas** en el run 48836290566.

- Versión: `0.3.5`, versionCode `8`.
- Package ID: `org.deepstarfoundry.prototype.touchdebug031`, conserva la firma estable de las builds de prueba.
- Artefacto Android ARM64: [APK 0.3.5](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48836290566/artifacts/16551407262).
- Artefacto ID `16551407262`, tamaño 31.627.453 bytes.
- Creado el 11 de diciembre de 2026 a las 12:28:17 y caduca el 25 de diciembre de 2026 a las 12:28:14, hora de Panamá.

La 0.3.5 introduce el menú principal provisional al iniciar, AJUSTES, pausa/reanudación mediante MENÚ, tamaños configurables para joystick y botón SALTAR, sensibilidad de cámara, arrastre para cambiar posiciones y restauración de controles. El botón SALTAR es cuadrado, 144×144 por defecto y con rango 120–200.

CI Linux comprobó arranque, menú, pausa/reanudación, tamaño cuadrado mínimo, controles, edición por arrastre y persistencia. Android ARM64 exportó el APK y verificó la biblioteca nativa Voxel Tools. No se ha registrado una prueba física de la 0.3.5; la versión 0.3.6 la sustituye para la prueba del propietario.

## 15. APK 0.3.6 — adaptación a pantallas horizontales anchas y pruebas ampliadas

**CI Linux y Android ARM64 superadas** en el run 48839651406.

- Versión: `0.3.6`, versionCode `9`.
- Package ID: `org.deepstarfoundry.prototype.touchdebug031`; actualiza la app 0.3.5 con la misma firma estable, sin desinstalar ni borrar datos.
- Artefacto Android ARM64: [APK 0.3.6](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48839651406/artifacts/16553457355).
- Artefacto ID `16553457355`, tamaño 31.630.558 bytes.
- Creado el 11 de diciembre de 2026 a las 12:46:29 y caduca el 25 de diciembre de 2026 a las 12:46:27, hora de Panamá.

### Cambios técnicos

1. `window/stretch/aspect=expand` con base 1280×720 y `canvas_items`, para que pantallas horizontales panorámicas usen más ancho sin estirar el contenido ni mantener franjas 16:9.
2. El informe DBG añade `content_scale_mode` y `content_scale_aspect`.
3. Los valores de tamaño de controles se presentan como unidades de interfaz, no como píxeles físicos del dispositivo.
4. El cargador de preferencias vuelve a aplicar la sensibilidad al jugador y el layout a los controles si se invoca después de crear la interfaz.
5. CI comprueba el layout simulado en 1280×720 y 1600×720, límites de joystick/SALTAR y del menú, persistencia y recarga de tamaños/sensibilidad, arrastre independiente de ambos controles y valores restaurados.

Linux pasó arranque sin errores, menú/pausa, pruebas de UI ampliadas, DBG/JSON, benchmark y generación/excavación/persistencia voxel en SQLite. Android ARM64 exportó correctamente y comprobó que el APK contiene la biblioteca nativa Voxel Tools.

### Resultado de prueba física — Samsung SM-A035M, 0.3.6

**Validación física completada por el propietario.** Confirmó que el menú aparece al iniciar; entrar al mundo funciona; MENÚ pausa y reanuda sin perder el mundo; joystick y SALTAR pueden redimensionarse y moverse por separado; SALTAR permanece cuadrado; tamaños y posiciones se conservan al reiniciar; la sensibilidad funciona y persiste; RESTABLECER CONTROLES devuelve los valores iniciales; en 1600×720 desaparecen las franjas negras laterales; minería, salto, cámara, guardado y DBG funcionan; y Atrás de Android no deja controles atascados.

**Observación pendiente de mejora:** algunos submenús requieren desplazamiento para llegar a acciones importantes. En especial, en EDITAR POSICIONES EN PANTALLA el propietario tenía que deslizar para encontrar TERMINAR Y GUARDAR. Los ajustes funcionales de 0.3.6 quedan validados; esta observación originó D-061 y la corrección de barra fija de 0.3.7.


## 16. APK 0.3.7 — barra fija de acciones del menú

**CI Linux y Android ARM64 superadas** en el run 48860585793.

- Versión: `0.3.7`, versionCode `10`.
- Package ID: `org.deepstarfoundry.prototype.touchdebug031`; actualiza la 0.3.6 con la misma identidad de aplicación y firma estable.
- Artefacto Android ARM64: [APK 0.3.7](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48860585793/artifacts/16560684865).
- Artefacto ID `16560684865`, tamaño 31.632.562 bytes.
- Creado el 11 de diciembre de 2026 a las 14:41:15 y caduca el 25 de diciembre de 2026 a las 14:41:13, hora de Panamá.

### Cambios

1. Se añade una barra inferior fija como hermana del `ScrollContainer`, no dentro del contenido que se desplaza.
2. Menú principal: SALIR DEL PROTOTIPO queda fijo.
3. Ajustes: VOLVER AL MENÚ PRINCIPAL queda fijo.
4. Controles táctiles: RESTABLECER CONTROLES y VOLVER A AJUSTES quedan fijos.
5. Pantalla y gráficos: VOLVER A AJUSTES queda fijo.
6. Editor de posiciones: TERMINAR Y GUARDAR queda fijo; se oculta el ScrollContainer mientras se mueven los controles.
7. Las páginas nuevas reinician el desplazamiento a la parte superior.
8. La barra fija incluye una separación visual del contenido y botones de 52 unidades de interfaz como mínimo.

### Pruebas CI

Linux pasó el arranque sin errores, las pruebas de menús/footer, pausa/reanudación, controles táctiles, tamaños, sensibilidad, persistencia, DBG/JSON, benchmark y generación/excavación/guardado voxel en SQLite. Android ARM64 exportó correctamente el APK y verificó que contiene la biblioteca nativa de Voxel Tools.

Las pruebas UI comprueban que los botones de salida/navegación/restauración/confirmación estén en el footer fijo, que el botón TERMINAR Y GUARDAR esté dentro del panel visible y que desplazar el contenido no mueva el footer.

### Validación física completada — Samsung SM-A035M

El propietario confirmó el 11 de diciembre de 2026 que la APK 0.3.7 está bien. Se da por aceptada la corrección de la barra fija de acciones del menú y se cierra este entregable. Esta anotación conserva el alcance de la confirmación recibida; no agrega métricas de rendimiento ni resultados detallados que no se hayan comunicado.

**La versión 0.3.7 está exportada, ha superado CI Linux/Android ARM64 y ha sido aceptada físicamente por el propietario.**


## 17. Primera rebanada visual — APK 0.4.0

**Estado y aceptación:** la primera rebanada visual 0.4.0 y la localización inicial superaron CI Linux y Android ARM64 en la ejecución `48918284273`, asociada al commit `0e238e11732016a06e21b2e93096de9acfee79a0`. La sincronización documental posterior también pasó en el run `48918537768`, sobre el HEAD `6679eb82b326bfa6432a16fde5f20fc49d7d0966`. El propietario confirmó el 11 de diciembre de 2026 que la versión 0.4.0 está bien; el hito se considera **aceptado y cerrado**. No se debe volver a solicitar esta validación ni repetir el checklist como condición para avanzar. Esta anotación no inventa métricas ni resultados detallados no comunicados.

- Versión propuesta: `0.4.0`, versionCode `11`; se conserva el package ID y la firma de depuración de CI para permitir la actualización sin borrar preferencias o partidas.
- Escala del jugador: cápsula de colisión de 1,85 m, centro a 0,925 m y cámara a 1,68 m. La altura de cámara es un parámetro inicial del prototipo, no una decisión definitiva sobre la anatomía del robot.
- Biblioteca voxel: IDs 1–6 corresponden a piedra, tierra, grava, carbón, cobre e hierro. La generación base sigue siendo plana y determinista.
- Al entrar por primera vez al mundo en una sesión, se espera a que la región cercana esté editable. Se añade una muestra pequeña de tierra, grava, un afloramiento de roca y cobre reemplazando únicamente piedra base intacta o aire; después se guarda por el flujo SQLite existente. Si el jugador ya excavó o cambió esas posiciones, no se restaura ni se sobrescribe su trabajo.
- Referencias visuales decorativas y provisionales: formación rocosa/cobre, árbol estilizado, robot procedural de 1,85 m y silueta industrial. Son meshes de muestra sin colisión ni gameplay; no son los assets finales ni el modelo 3D que controla al jugador.
- CI Linux pasó la prueba de composición visual, midió el robot procedural en 1,85 m (50 meshes) y comprobó la cápsula del jugador, su centro y la cámara. También pasaron los tests existentes de menú/controles, DBG/JSON, benchmark y generación/excavación/persistencia SQLite.
- El afloramiento solo se siembra cuando todos sus bloques de soporte siguen siendo piedra base intacta; si el jugador ya modificó esa huella en un mundo anterior, se omite para no colocar roca sobre terreno excavado.
- CI Android ARM64 exportó el APK y verificó que contiene la biblioteca nativa Voxel Tools.
- Artefacto Android ARM64 asociado a la versión aceptada: [APK 0.4.0 bilingüe del run `48918284273`](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48918284273/artifacts/16592347461), artefacto ID `16592347461`, tamaño 31.665.642 bytes, SHA-256 `3f095dec02649c649ca8155ea1f60efe28f25805b8d7c081d3d5d37516e3e5e6`. Creado el 11 de diciembre de 2026 a las 21:19:18 y caduca el 25 de diciembre de 2026 a las 21:19:16, hora de Panamá. La ejecución terminó con éxito en Linux y Android ARM64.


### Localización bilingüe incluida en 0.4.0

- La build incorpora `translations/game.csv` con 118 claves y dos columnas de traducción (`es` para español latinoamericano y `en` para inglés).
- La preferencia del juego conserva `auto`, `es-419` o `en` en `user://deepstar_settings.cfg`. Godot 4.7.2 carga los recursos internos `es` y `en`; la preferencia semántica `es-419` se mapea al locale interno `es` sin cambiar el contenido, que está redactado en español latinoamericano neutral.
- El selector de idioma está en Ajustes y permite cambiar entre Automático, Español (Latinoamérica) e English sin reiniciar la partida.
- Están localizados el menú, ajustes, controles, gráficos, HUD, panel DBG, estados de benchmark, informes y nombres de bloques minables. D-068 mantiene localizados los nombres de módulo/máquina; D-070 alinea las etiquetas existentes de los bloques Roca común, Carbón, Mineral de cobre y Mineral de hierro. «Piedra / Stone» y «Madera / Wood» son nombres aprobados, pero sus claves de inventario se incorporarán cuando exista esa interfaz.
- CI importó el CSV en Linux y en la preparación Android; la prueba verificó 118 entradas únicas, ausencia de claves duplicadas/vacías, recursos de traducción cargados, nombres de D-068 y etiquetas de recursos de D-070 en ambos idiomas, selector de Ajustes, cambio de idioma y persistencia de `es-419`.
- La cobertura no representa todavía la localización completa de todos los sistemas futuros: máquinas, inventario, recetas, tecnologías, tutoriales y lore deberán incorporar claves cuando se implementen.

### Checklist preparado antes de la aceptación (referencia histórica)

El siguiente checklist se preparó para la prueba de 0.4.0. El propietario ya confirmó que la versión está bien y el hito se cierra; no se mantiene como tarea pendiente ni se debe pedir repetirlo. Se conserva como historial de los aspectos que se consideraron al evaluar esta versión. No se atribuye a cada punto un resultado individual que no haya sido comunicado.

1. **Actualización e instalación:** instalar la APK 0.4.0 sobre la 0.3.7. Android debe reconocerla como actualización de la misma aplicación, no como una aplicación paralela. Confirmar que se instala, inicia y muestra el menú sin errores.
2. **Conservación de datos anteriores:** entrar al mundo existente y comprobar que se conservan la partida, el terreno previamente modificado, los ajustes gráficos, la sensibilidad y el tamaño/posición de los controles. No aceptar como válida una prueba en la que haya sido necesario borrar los datos para instalar.
3. **Escala y control del personaje:** entrar al mundo y comprobar que la cápsula ya no corresponde a los antiguos 2 m; revisar movimiento, colisión contra el terreno, salto, cámara y altura visual. La cámara de 1,68 m es provisional, por lo que se evalúa su comodidad y lectura, no se declara definitiva por esta prueba.
4. **Composición visual:** localizar el afloramiento, la muestra de cobre, el parche de suelo, el árbol, el robot de referencia y la silueta industrial. Evaluar sus proporciones, contraste y lectura desde primera persona, a corta y media distancia. Recordar que son placeholders de validación, no assets finales ni objetos con gameplay.
5. **Cambio de idioma en la sesión:** desde Ajustes, seleccionar Español (Latinoamérica), después English y finalmente Automático. Comprobar que el cambio se aplica sin reiniciar y que menú, ajustes, HUD, DBG y nombres de bloques visibles cambian de forma coherente. En Automático debe utilizarse el idioma del dispositivo.
6. **Persistencia del idioma:** cerrar completamente la aplicación y abrirla de nuevo. Confirmar que la preferencia explícita elegida (Español o English) permanece. Probar también Automático y verificar que respeta el idioma configurado en Android.
7. **Minería y persistencia SQLite:** extraer algunos bloques del área de muestra, salir del mundo y volver a entrar. Confirmar que las modificaciones se conservan y que la generación inicial no vuelve a colocar tierra, grava o afloramiento sobre posiciones que el jugador ya excavó o modificó.
8. **Rendimiento y estabilidad:** utilizar DBG para registrar FPS, tiempos de CPU/GPU y memoria; observar tirones, cierres, artefactos visuales o calentamiento anormal durante la prueba. No fijar todavía un preset gráfico ni declarar aceptado el benchmark con esta pequeña escena.
9. **Evidencia de fallos:** si algo no coincide, anotar el paso, el resultado esperado y el observado; adjuntar una captura o el informe DBG cuando sea posible. No borrar datos ni reinstalar desde cero como primer intento de resolver un fallo de actualización.

El checklist queda archivado como referencia del hito 0.4.0. La aceptación comunicada por el propietario prevalece sobre el estado pendiente que tenía este checklist antes de la confirmación.


## 18. Endurecimiento de repositorio y CI — 0.4.0

La base de mantenimiento se probó en el commit `831cfb9f62332cde4fd7970e6deef58d87863a20` (run `48914465769`). La corrección posterior para respetar la caché de Voxel Tools se incluyó en el workflow mediante el commit `915f8e49ec09918bfa5ee39906c0aee7ad593f08` y pasó los dos trabajos en el run `48917909636`; la sincronización documental completa también volvió a superar Linux y Android ARM64 en el run `48918284273` (HEAD `0e238e11732016a06e21b2e93096de9acfee79a0`).

- Los disparadores `push` y `pull_request` incluyen el importador de traducciones, las claves de depuración CI y el workflow.
- La concurrencia se agrupa por rama; cuando `push` y `pull_request` disparan ejecuciones equivalentes, se cancelan las obsoletas y se conserva una comprobación actual.
- Se actualizaron las acciones oficiales: checkout v7, cache v6, setup-python v7, setup-java v6, setup-android v4.0.4 y upload-artifact v7.
- El instalador de Voxel Tools v1.7x compara el digest SHA-256 publicado en la metadata oficial de la release y el hash calculado sobre los bytes descargados antes de instalar. Linux y Android utilizan la caché con una clave que identifica versión y hash esperado; si el marcador de la caché no coincide con el SHA completo fijado, el instalador vuelve a resolver y verificar la release. En una caché válida evita repetir el acceso a la API pública y la descarga. Se elimina `--force` del paso Linux: la ejecución `48917455034` demostró que forzar una descarga en cada job podía fallar con HTTP 403 por límite de solicitudes de GitHub aun cuando la caché correcta ya estaba restaurada. El fallo ocurrió antes de instalar Godot y no ejecutó las pruebas; Android quedó omitido por dependencia. La validación íntegra de la descarga se conserva en cada cache miss o marcador incorrecto.
- `.gitignore` excluye `prototypes/godot_android/addons/zylann.voxel/`; CI ejecuta `git check-ignore` sobre el descriptor de la extensión para confirmar que el plugin descargado no se versiona.
- La prueba de localización recorre todos los archivos GDScript dentro de `res://scripts`, incluidas subcarpetas, en vez de limitarse a `main.gd`. En la ejecución final verificó las 118 claves, los recursos `es`/`en` y los nombres aprobados.
- Los logs finales ya no muestran el aviso de deprecación de Node 20 para las acciones migradas.

### Observaciones no bloqueantes que permanecen

- Godot informó que no hay un icono de aplicación configurado. El APK se exportó correctamente, pero no se añadirá un icono improvisado: debe diseñarse y aprobarse como asset del juego.
- La documentación oficial de Android marca `sdkmanager` como deprecado y recomienda usar Android CLI (`android sdk`). Las notas de versión de Android CLI 1.0.15498356 (mayo de 2026) confirman que las licencias aceptadas por `android sdk` se guardan en un formato compatible con las herramientas antiguas del SDK y los complementos de Gradle. Sin embargo, la página oficial consultada para CI sin interfaz sigue indicando `sdkmanager --licenses`, y la referencia del subcomando `android sdk install` no especifica una forma no interactiva de aceptar licencias. Por tanto, no se debe sustituir el flujo actual hasta fijar una versión de CLI y probar en un job aislado la instalación completa, la aceptación de licencias y la exportación Godot sin interacción. Fuentes: [Android Developers — sdkmanager](https://developer.android.com/tools/sdkmanager), [Android CLI — sdk install](https://developer.android.com/tools/agents/android-cli/commands/sdk_install) y [Android CLI — notas de versión](https://developer.android.com/tools/agents/android-cli/release-notes).
- Las pruebas de interfaz todavía muestran un aviso de Godot sobre anclas opuestas no equivalentes en `_layout_hud`. No ha hecho fallar CI; debe revisarse sin alterar la geometría que ya se validó físicamente en 0.3.7.

Estas observaciones no invalidan la exportación ni la aceptación de 0.4.0. Los puntos no bloqueantes (icono de aplicación, posible migración de Android CLI y aviso de anclas HUD) se mantienen en el backlog y solo se abordarán cuando tengan prioridad y criterios propios. La PR #1 permanece en borrador hasta recibir autorización explícita para cambiar su estado o integrarla.


---

## CI de infraestructura M1 — 12 de diciembre de 2026

**Run:** [48935906661 — SUCCESS](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48935906661)  
**HEAD probado:** `13abacc5fabbba3c2a2816aba8fc194fcac53b20`.

- Linux: todos los pasos pasaron, incluidas metadata voxel en aire, snapshots y recuperación, catálogo, inventario, ciclos de reserva, planificación de recompensa y diario transaccional. La prueba del diario verifica preparación, recuperación, serialización de una operación pendiente, confirmación una sola vez y estado de voxel agotado.
- Android ARM64: exportación de APK completada; se comprobó que el paquete contiene la biblioteca nativa Voxel Tools.
- El workflow aplica un timeout individual de **60 segundos** a cada comando headless de prueba de Godot, con 5 segundos de gracia para terminar el proceso. El timeout por test evita que una regresión de script deje el job esperando su límite global.
- Esta ejecución valida infraestructura, modelos y exportación. **No es una nueva versión de juego aceptada ni una prueba física Android**. La 0.4.0 sigue siendo el último hito visual aceptado.

La capa de minería real permanece fuera del alcance de esta validación: el diario todavía no llama a `VoxelTerrain.save_modified_blocks()`, no espera el tracker desde un servicio del juego y no instancia recogibles físicos ni muestra el inventario.
