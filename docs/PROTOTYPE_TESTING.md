# Prueba física y validación Android — Deepstar Foundry

> **Motor:** Godot 4.7.2-stable  
> **Voxel:** Voxel Tools 1.7 GDExtension `v1.7x`  
> **Dispositivo:** teléfono Android ARM64 del propietario; modelo y versión pendientes de recopilar mediante el panel DBG.  
> **Estado:** primera build aprobada en prueba física. Segunda iteración exportada por CI; pendiente de instalar y probar. Se usa un identificador Android independiente para conservar intacta la primera instalación.

---

## 1. APK de la segunda iteración — pendiente de prueba física

- **Versión:** 0.2.0.
- **Paquete Android independiente:** `org.deepstarfoundry.prototype.touchdebug`.
- **Nombre visible:** Deepstar Foundry — Controles.
- **Ejecución CI completa:** [run 48692719610](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48692719610).
- **Descarga del nuevo APK:** [deepstar-foundry-prototype-android-arm64](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48692719610/artifacts/16478160072).
- **Artefacto ID:** `16478160072`.
- **Tamaño del ZIP:** 31.560.954 bytes.
- **SHA-256 del ZIP:** `a672c5f29b33eadffde85a71f1e3be1188567056999c260e34cbc8cd78312045`.
- **Creado:** 10 de diciembre de 2026, 20:46:49 (Panamá).
- **Caduca:** 24 de diciembre de 2026, 20:46:47 (Panamá).

Esta APK se exportó correctamente en CI y contiene la biblioteca nativa Voxel Tools ARM64. El run 48692719610 terminó con los dos trabajos en éxito. Linux validó el arranque de escena, la interfaz, el informe DBG (panel, JSON y archivo guardado), la pulsación derecha para minar, el arrastre derecho para mirar y la integración de terreno/excavación/persistencia SQLite. Android validó la extensión nativa y la exportación ARM64.

### Instalar sin perder la primera prueba

Esta APK utiliza un identificador Android diferente al de la primera build. Aparecerá como una segunda aplicación y puede instalarse junto a la original. **No desinstales la primera aplicación:** conserva su mundo SQLite y sus datos como respaldo. La nueva aplicación tendrá su propio almacenamiento y empezará con un mundo de prueba separado.

## 2. Primera build probada

- **Artefacto:** `deepstar-foundry-prototype-android-arm64`
- **Ejecución CI:** [run 48680882366](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48680882366)
- **Descarga:** [APK ARM64 de depuración](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48680882366/artifacts/16470874562)
- **Artefacto ID:** `16470874562`
- **SHA-256 del ZIP:** `dfbe0955a09faafa63d085e7dd207d5dce98cfb74eda4622f4f1cacddedceca5`
- **Tamaño del ZIP:** 31.534.352 bytes.

Descarga el ZIP de GitHub Actions, extráelo y abre `deepstar-foundry-prototype-arm64.apk`. El artefacto tiene una retención limitada de 14 días; puede volver a generarse desde CI si caduca.

## 3. Resultado comunicado por el propietario

El propietario instaló y ejecutó la build en su teléfono Android. Resultado registrado:

| Prueba | Resultado |
|---|---|
| Instalación del APK | Correcta |
| Arranque sin cierre inesperado | Correcto |
| Cielo y terreno cúbico visibles | Correcto |
| Personaje cae y queda apoyado sobre el suelo | Correcto |
| Desplazamiento táctil | Funciona; necesita controles visibles/mejorables |
| Cámara mediante deslizamiento | Funciona; necesita controles visibles/mejorables |
| Salto y aterrizaje | Funciona; necesita controles visibles/mejorables |
| Excavación del bloque apuntado | Correcta |
| Colisión se actualiza al excavar | Correcto |
| Persistencia tras guardar, cerrar y volver a abrir | Correcta |
| Estabilidad durante varios minutos | Correcta |
| Calentamiento excesivo, bloqueos o caídas graves | No observados |

Esto cierra la validación física inicial de instalación, arranque, terreno, colisiones, excavación, persistencia y estabilidad básica. No constituye todavía una medición de rendimiento cuantitativa ni una certificación para todos los modelos Android.

## 4. Cambios incorporados en la segunda build

La primera build tenía zonas táctiles provisionales poco visibles. La nueva iteración del código introduce:

- Joystick dibujado y visible para mover al personaje.
- En la zona derecha, mantener quieto el dedo para minar; arrastrar mueve la cámara y cancela la minería.
- Botón visible **MINAR** como alternativa; se mantiene pulsado para acumular progreso.
- Botón visible **SALTAR**.
- Botón **DBG** para abrir el panel de depuración.
- Barra de progreso y nombre del bloque al minar.

La nueva build todavía no está exportada. El APK enlazado en la sección 1 es el anterior y no contiene estos cambios.

## 5. Sistema de minería mantenida

La excavación consulta por raycast el bloque al que apunta la cámara. Mientras el jugador mantiene pulsado MINAR, el juego acumula el tiempo de extracción del bloque actual y representa el progreso en pantalla. Si el objetivo cambia o se suelta el botón, se reinicia el progreso provisional.

Los perfiles usan propiedades por ID de voxel, incluyendo nombre, dureza/tiempo base, herramienta requerida y perfil de recurso producido. Los tiempos son valores provisionales de prototipo y no son todavía balance final.

| ID reservado | Perfil | Tiempo provisional |
|---:|---|---:|
| 1 | Piedra | 1,6 s |
| 2 | Tierra | 0,55 s |
| 3 | Grava | 0,9 s |
| 4 | Mena de carbón | 2,0 s |
| 5 | Mena de cobre | 2,2 s |
| 6 | Mena de hierro | 2,6 s |

**Limitación actual:** la escena solo genera y registra piedra (ID 1). Los perfiles restantes están preparados en el sistema de datos, pero esos materiales aún no se generan en el mundo y sus tiempos no se han podido validar en juego. Todavía no se implementan drops, inventario, herramientas desbloqueables, niveles de herramienta, bonificaciones ni penalizaciones; los campos de perfil dejan preparada su ampliación posterior.

La extracción debe seguir eliminando el voxel real, actualizando su colisión y guardando la edición en SQLite. La nueva build debe volver a comprobar esos tres comportamientos usando la pulsación mantenida.

## 6. Panel DBG e informe copiable

El panel DBG incluye opciones para:

- Mostrar u ocultar un HUD de FPS, tiempo de fotograma, memoria gráfica y memoria del proceso.
- Activar o desactivar el historial de eventos relevantes del juego.
- Copiar el informe técnico completo como texto JSON al portapapeles de Android.
- Guardar el mismo informe en el almacenamiento privado del juego como `user://deepstar_debug_report.json`.

El informe recopila, cuando la plataforma los ofrece:

- Modelo del dispositivo, Android/versión/compilación reportada y nombre del procesador.
- Cantidad de núcleos lógicos, idioma del dispositivo, resolución, DPI, escala, orientación y frecuencia de pantalla.
- Nombre del adaptador gráfico, método y controlador de renderizado.
- Versión exacta de Godot, tipo de build y configuración técnica del prototipo.
- FPS, tiempo de fotograma y de física, memoria del proceso, memoria gráfica, objetos, nodos, llamadas de dibujo y estadísticas disponibles.
- Posición, velocidad y estado de suelo del personaje; estado de la minería; estadísticas del terreno y últimos eventos registrados por el propio juego.

El informe **no** recopila IMEI, número de serie, identificadores publicitarios, contactos, archivos personales ni ubicación. No requiere permisos de ubicación.

### Límites de las métricas

No todas las características del hardware son accesibles desde la API portable del motor. Esta iteración no obtiene la RAM física total del teléfono, temperatura de batería/SoC ni todos los sensores térmicos. La memoria estática de Godot puede aparecer como 0 en builds de lanzamiento. El historial incluido registra eventos creados por el juego; no equivale al registro completo del sistema Android (`logcat`) ni captura por sí mismo un cierre fatal del proceso.

Por tanto, el informe ofrecerá información técnica detallada y útil para diagnosticar el prototipo, pero no debe describirse como una lectura absoluta de cada dato interno del teléfono.

## 7. Cómo entregar el informe

Cuando esté instalada la siguiente build:

1. Abre **DBG** dentro del juego.
2. Activa **Mostrar FPS y memoria** y deja el juego funcionando durante una sesión donde aparezca el problema o la caída de rendimiento.
3. Abre de nuevo DBG y pulsa **COPIAR INFORME DEL TELÉFONO**.
4. Vuelve al chat y pega el contenido completo.

Si el portapapeles falla, pulsa **GUARDAR INFORME EN EL JUEGO**. El archivo quedará en el almacenamiento privado de Deepstar Foundry; ese botón no lo envía automáticamente. Podremos añadir una vía de exportación/compartir del archivo en una iteración posterior si hace falta.

## 8. Verificación automática de esta iteración

GitHub Actions comprobó en el run 48692719610:

1. Que Godot 4.7.2 carga el proyecto y la escena real sin errores.
2. Que el joystick, los controles HUD y el panel DBG se inicializan.
3. Que mantener el dedo a la derecha activa minería y arrastrar cancela minería para controlar la cámara.
4. Que el informe DBG se serializa como JSON válido y se guarda en `user://`.
5. Que la integración de Voxel Tools sigue generando, excavando y conservando bloques en SQLite.
6. Que el APK Android ARM64 se exporta e incluye la biblioteca nativa bajo `lib/arm64-v8a/`.

El CI no puede demostrar la calidad táctil, la legibilidad de los botones, el funcionamiento real del portapapeles Android, la temperatura ni el rendimiento en tu teléfono. Eso requiere una segunda prueba física con el nuevo APK.

## 9. Criterios para la próxima prueba física

- [ ] Los botones MINAR, SALTAR y DBG se ven claramente en Android.
- [ ] El joystick visible responde y permite mover al personaje en todas las direcciones.
- [ ] Deslizar por la zona derecha cambia la cámara de forma fluida.
- [ ] Mantener MINAR muestra el progreso y rompe la piedra al completarse.
- [ ] Mantener quieto el dedo en la zona derecha inicia minería; arrastrar desde esa zona cancela la minería y mueve la cámara.
- [ ] Mantener quieto el dedo en el área derecha inicia la minería; arrastrar en esa área cancela la minería y mueve la cámara.
- [ ] Soltar MINAR cancela el progreso provisional.
- [ ] Apuntar a otro bloque reinicia el progreso para el nuevo objetivo.
- [ ] La colisión desaparece al romper el bloque.
- [ ] El bloque excavado sigue ausente después de cerrar y volver a abrir.
- [ ] Saltar funciona mientras se usa el resto de los controles táctiles.
- [ ] El panel DBG abre, se cierra y no bloquea los controles al estar oculto.
- [ ] El botón de copiar deja el informe JSON en el portapapeles y se puede pegar en el chat.
- [ ] El botón de guardar crea el archivo JSON.
- [ ] El HUD de rendimiento puede activarse y desactivarse.
- [ ] El juego continúa estable durante una sesión más larga, sin calentamiento excesivo ni caídas graves.

No se fijará todavía el hardware mínimo ni el objetivo final de FPS. Primero recopilaremos la información real de tu dispositivo y mediremos el comportamiento de esta iteración.
