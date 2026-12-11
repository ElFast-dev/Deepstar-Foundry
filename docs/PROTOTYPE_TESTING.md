# Prueba física y validación Android — Deepstar Foundry

> **Motor:** Godot 4.7.2-stable  
> **Voxel:** Voxel Tools 1.7 GDExtension `v1.7x`  
> **Dispositivo físico probado:** Samsung SM-A035M, Android 13, Mali-G57, Vulkan/Mobile, pantalla 1600 × 720 a 60 Hz.  
> **Estado:** las builds 0.1.0, 0.2.0 y 0.3.0 fueron probadas físicamente. La 0.3.0 validó minería, gestos, retención, colisión y persistencia; el propietario señaló dos mejoras pendientes: selección exactamente bajo el dedo y bordes dentados en 3D. La 0.3.1 corrige ambas mediante rayo táctil y MSAA 2×; CI Linux y Android ARM64 pasaron, y queda la prueba física de esta build.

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
| 1 | Piedra | 1,6 s |
| 2 | Tierra | 0,55 s |
| 3 | Grava | 0,9 s |
| 4 | Mena de carbón | 2,0 s |
| 5 | Mena de cobre | 2,2 s |
| 6 | Mena de hierro | 2,6 s |

La escena sigue generando únicamente piedra ID 1. Los demás perfiles son datos preparados, no materiales ya disponibles en el mundo. Drops, inventario, herramientas, mejoras y modificadores todavía no están implementados.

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

## 8. APK 0.3.1 — corrección de selección y antialiasing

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

### Próxima verificación física — APK 0.3.1

- [ ] Tocar un bloque visible en distintas posiciones de pantalla y confirmar que el contorno rodea el bloque bajo el dedo, no el centro.
- [ ] Arrastrar sin levantar el mismo dedo: el contorno debe seguir el dedo, la cámara debe girar y la minería no debe detenerse.
- [ ] Confirmar que el joystick, SALTAR, DBG y demás controles no inician minería al tocarse.
- [ ] Comparar MSAA 2× encendido con el resultado visual anterior: deben reducirse los dientes de sierra en las aristas 3D.
- [ ] Observar FPS, frame time, estabilidad y temperatura percibida con MSAA 2×; no asumir que no tiene coste.
- [ ] Repetir 70/85/100 % en la misma posición, orientación y actividad durante períodos iguales para obtener una comparación más controlada.
- [ ] Reconfirmar controles, colisión, SQLite, DBG y JSON sin regresiones.

**Instalación de 0.3.1:** instalar la APK como una segunda app. No es necesario desinstalar 0.3.0 ni perder su mundo; tampoco desinstalar la aplicación 0.1.0. Mantener el package ID `org.deepstarfoundry.prototype.touchdebug031` para que las próximas builds de pruebas se actualicen sobre esta nueva instalación.

