# Prueba física y validación Android — Deepstar Foundry

> **Motor:** Godot 4.7.2-stable  
> **Voxel:** Voxel Tools 1.7 GDExtension `v1.7x`  
> **Dispositivo físico probado:** Samsung SM-A035M, Android 13, Mali-G57, Vulkan/Mobile, pantalla 1600 × 720 a 60 Hz.  
> **Estado:** las builds 0.1.0 y 0.2.0 fueron probadas por el propietario. La tercera iteración 0.3.0 fue exportada y pasó CI en Linux y Android ARM64; su prueba física queda pendiente.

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

**Instalación:** abre el ZIP y ejecuta el APK que contiene. Android debería actualizar la app de pruebas 0.2.0 porque mantiene el mismo identificador. No desinstales la app 0.1.0 original: usa un identificador diferente y conserva su mundo/datos como respaldo.

## 4. APK 0.3.0 — nueva interacción de minería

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

El run Linux/Android anterior de la misma iteración pasó esta batería ampliada en la parte Linux y exportó Android. El flujo dedicado a la versión del paquete 0.3.0 debe completar también la exportación y el artefacto antes de declarar la build entregable.

## 7. Lista de comprobación física para la APK 0.3.0

- [ ] La APK 0.3.0 instala/actualiza la aplicación de pruebas sin borrar la app original 0.1.0.
- [ ] El joystick visible permite moverse; su diseño sigue siendo provisional.
- [ ] El contorno aparece en el bloque al que apunta la cámara.
- [ ] La opción DBG permite desactivar y reactivar el contorno.
- [ ] No aparece botón MINAR ni barra de progreso.
- [ ] Mantener el dedo en la zona derecha rompe el bloque señalado al completar el tiempo.
- [ ] Mientras se mantiene el dedo, arrastrar cambia la cámara sin detener la minería.
- [ ] Cambiar de bloque no borra el avance del bloque anterior.
- [ ] Volver al bloque anterior antes de cinco segundos reanuda el avance.
- [ ] Soltar el dedo conserva el avance durante cinco segundos.
- [ ] Tras más de cinco segundos sin trabajarlo, el bloque empieza de cero.
- [ ] Mantener el dedo y mirar hacia un bloque distinto permite trabajar el nuevo objetivo sin soltarlo.
- [ ] La colisión desaparece al romper el bloque.
- [ ] El bloque excavado permanece ausente después de cerrar y abrir de nuevo.
- [ ] Saltar funciona junto con el joystick y la cámara.
- [ ] El panel DBG continúa abriendo/cerrando sin bloquear controles cuando está oculto.
- [ ] Copiar/guardar JSON continúa funcionando.
- [ ] Escala 3D 100/85/70 aplica el cambio y la interfaz 2D se mantiene nítida.
- [ ] Se anotan FPS y tiempos tras dejar estabilizar cada escala durante la misma escena.
- [ ] La sesión continúa estable y sin calentamiento excesivo.

**Importante:** instala la APK 0.3.0 sobre la aplicación 0.2.0 de pruebas (mismo package ID). No desinstales la aplicación original 0.1.0 ni borres sus datos. La versión de pruebas conserva su propio almacenamiento.

