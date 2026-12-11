# Controles Android y diagnóstico — Deepstar Foundry

## Objetivo

Convertir los controles provisionales invisibles de la primera prueba en una interfaz táctil explícita y proporcionar un informe técnico copiable para investigar problemas reales del dispositivo.

## Disposición de controles

| Elemento | Acción |
|---|---|
| Joystick visible inferior izquierdo | Movimiento del personaje en el plano horizontal |
| Mantener quieto el dedo en la zona derecha | Extraer el bloque apuntado; el progreso se reinicia al soltar |
| Arrastrar el dedo por la zona derecha | Rotación horizontal y vertical de la cámara; al iniciar el arrastre se cancela la minería |
| Botón MINAR inferior derecho | Alternativa visible para mantener la minería |
| Botón SALTAR | Solicitar un salto |
| Botón DBG superior derecho | Abrir/cerrar las opciones y métricas de depuración |

Los botones visibles capturan su propia entrada para que una pulsación sobre MINAR o SALTAR no se interprete a la vez como un gesto de cámara. El joystick se dibuja en el propio proyecto y emite un vector normalizado. El controlador de cámara usa el desplazamiento táctil de pantalla sin escalar, reduciendo la variación provocada por el modo de estiramiento del viewport.

## Minería mantenida

El jugador debe apuntar a un bloque a distancia válida. En Android, mantener quieto el dedo en la zona derecha activa la minería; arrastrar por esa zona cambia a control de cámara y cancela la minería. El botón MINAR visible ofrece una segunda forma explícita de mantener la acción. En escritorio se mantiene el clic izquierdo presionado. El objetivo se obtiene con un raycast voxel sobre el canal de tipo. El sistema detecta la posición y el ID del voxel, consulta el perfil de minería y acumula el tiempo requerido. Si el objetivo cambia, se reinicia el progreso para evitar transferir daño de un bloque a otro. Al alcanzar el tiempo requerido, el voxel se elimina del terreno real y se solicita el guardado de la modificación.

### Datos de perfil

Cada perfil contiene:

- Nombre visible.
- Tiempo base de extracción.
- Dureza nominal.
- Herramienta requerida (etiqueta extensible).
- Perfil de recurso que produciría el bloque.

Los tiempos actualmente registrados son valores provisionales. Los perfiles de tierra, grava, carbón, cobre y hierro están reservados para ampliar el catálogo; la escena actual solamente crea piedra. La existencia de un perfil no significa que el bloque o su drop ya estén implementados.

La siguiente evolución del sistema podrá incorporar potencia de herramienta, nivel mínimo, velocidad de minería, efectos de estado, mejoras, bonificaciones, penalizaciones, desgaste, drops y cantidades. Esas reglas deben implementarse junto al inventario y al catálogo real de recursos, no simularse en esta prueba técnica.

## Opciones del panel DBG

### HUD de rendimiento

Se puede activar y desactivar una pequeña superposición con FPS, milisegundos de fotograma, memoria gráfica y memoria estática del proceso.

### Registro de eventos

El prototipo conserva hasta 80 eventos recientes del propio juego, por ejemplo:

- Inicio de sesión.
- Inicialización del terreno y personaje.
- Inicio/final de minería.
- Cambio del bloque objetivo.
- Bloque excavado y coordenadas.

No es un interceptor general de todos los mensajes de Godot o Android.

### Informe JSON

**Copiar informe del teléfono** genera un documento JSON y lo copia al portapapeles si el DisplayServer ofrece esa capacidad. **Guardar informe en el juego** escribe exactamente el mismo contenido en:

`user://deepstar_debug_report.json`

El informe agrupa:

- **Juego:** versión de prototipo, build de depuración, duración de sesión, objetivo y progreso de minería.
- **Motor:** versión exacta de Godot.
- **Dispositivo:** modelo, sistema y versión, procesador, núcleos lógicos, idioma, resolución, DPI, escala, orientación, frecuencia de pantalla, soporte táctil y teclado físico.
- **Gráficos:** adaptador, método de renderizado, controlador y datos del driver.
- **Rendimiento:** FPS, tiempo de fotograma/física, memoria del proceso, memoria gráfica, objetos/nodos, llamadas de dibujo y contadores de física disponibles.
- **Jugador:** posición, velocidad, si está apoyado en el suelo y rotación de cámara.
- **Terreno:** configuración y estadísticas disponibles del streaming voxel.
- **Depuración:** opciones activas y los últimos eventos propios del juego.

### Privacidad y límites

El informe evita IMEI, número de serie, identificadores publicitarios, contactos, archivos personales y ubicación. No solicita permisos de ubicación.

Las interfaces portables de Godot no exponen en esta iteración toda la información interna del teléfono. No se recopilan RAM física total, temperaturas de batería/SoC ni un inventario completo de sensores. Las métricas de memoria estática pueden no estar disponibles en builds de lanzamiento. Los datos de GPU y procesador pueden depender de la versión de Android y del driver.

El informe es información diagnóstica detallada de lo que el juego y el motor pueden consultar, no un informe exhaustivo del sistema Android ni una captura de `logcat`.

## Estado de implementación

- [x] Joystick virtual dibujado.
- [x] Deslizamiento de cámara en la zona derecha; mantener quieto el dedo en esa misma zona inicia minería.
- [x] Botón de minería mantenida con barra de progreso.
- [x] Perfiles por ID de voxel con distintos tiempos base.
- [x] Botón de salto.
- [x] Panel DBG, HUD de rendimiento y registro propio de eventos.
- [x] Prueba CI de entrada que verifica que una pulsación derecha inicia minería y que un arrastre cambia a cámara.
- [x] Generación de informe JSON, copia al portapapeles y guardado local.
- [ ] CI de la nueva iteración completado.
- [ ] Nueva APK instalada y probada en Android físico.
- [ ] Perfiles de distintos bloques probados cuando esos bloques estén presentes en el mundo.
- [ ] Drops, herramientas, inventario, modificadores y balance de minería implementados.

La lista de pruebas físicas y los resultados comunicados por el propietario se mantienen en [PROTOTYPE_TESTING.md](PROTOTYPE_TESTING.md).
