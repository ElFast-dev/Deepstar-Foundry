# Propuesta de diseño — inventario y recogida de recursos

> **Estado:** propuesta técnica para M1-A; recomendación presentada, no aprobada como decisión de juego.  
> **Fecha:** 11 de diciembre de 2026 (hora de Panamá).  
> **Hito:** M1 — recolección manual e inventario persistente.  
> **Decisiones que gobiernan el diseño:** D-021, D-023, D-035, D-039, D-068, D-070 y D-072.

## 1. Propósito y límites

Este documento define el problema del primer inventario y recomienda una arquitectura inicial. No fija cantidades de extracción, tamaño de inventario, tamaños de pila, recetas, balance ni apariencia final de la interfaz.

El primer objetivo jugable es:

`bloque con contenido restante → ciclo de extracción → lote de recurso → inventario o recogible del mundo → guardado → carga`

El inventario debe servir primero para recoger recursos y, después, como fuente común para fabricación manual (D-035), módulos del robot, combustible y suministro de máquinas. No se va a construir todavía un sistema de almacenamiento industrial completo.

### Lo que ya está aprobado

- D-021: los bloques mineralizados tienen contenido restante; la extracción manual funciona por ciclos/lotes. No está aprobado que romper cada bloque equivalga siempre a una unidad.
- D-023: si hay espacio, los recursos entran directamente al inventario. Si no, quedan como objetos sueltos en el mundo y se recogen automáticamente al acercarse cuando haya espacio.
- D-035: el robot podrá fabricar componentes básicos desde un menú usando recursos del inventario, sin estación física obligatoria.
- D-039: el Módulo de minería inicial puede extraer Mineral de hierro, Mineral de cobre, Carbón y Roca común.
- D-070: Roca común es el bloque natural y produce Piedra; los minerales metálicos y el carbón conservan sus nombres canónicos.
- D-072: el inventario no debe introducir objetos, pantallas o reglas que no aporten una función real.

### Lo que todavía no está decidido

Número de ranuras, tamaño máximo de cada pila, mejoras de capacidad, división exacta de lotes, interfaz definitiva, clasificación de objetos, categorías, si habrá peso/volumen, persistencia de los objetos sueltos y estrategia final de almacenamiento unificado.

---

## 2. Alternativas de capacidad

### A. Inventario por ranuras con pilas — recomendado

Cada ranura contiene un solo tipo de objeto y una cantidad. Los objetos compatibles ocupan primero el espacio libre en pilas existentes; si no queda ninguna, utilizan una ranura vacía. Cada tipo de objeto declara su máximo de pila.

**Ventajas**
- El jugador entiende visualmente cuánto espacio tiene y qué ocupa cada recurso.
- La capacidad crea una decisión sencilla sin exigir cálculos de peso o volumen.
- El mismo modelo se puede reutilizar en inventario del robot, cofres, buffers, hornos, máquinas y almacenamiento.
- Las operaciones de fabricar, insertar, transferir y recoger pueden compartir reglas.
- No requiere física por objeto individual ni una simulación de masa.

**Desventajas**
- La cantidad de ranuras y el límite de pila requieren balance.
- La interfaz debe mostrar con claridad pilas parciales y espacio restante.
- Si se añaden muchas categorías demasiado pronto, el inventario puede llenarse de objetos que no sirven al ciclo actual.

### B. Inventario por peso o volumen

Cada objeto añade peso o volumen y la capacidad total limita lo que el robot puede cargar.

**Ventajas**
- Puede representar diferencias físicas entre materiales.
- Permite una progresión basada en capacidad de carga y módulos del robot.

**Desventajas**
- Añade valores de masa/volumen a cada objeto, cálculos, interfaz y decisiones de balance.
- El jugador necesita entender por qué una cantidad concreta no cabe.
- Se superpone con el problema de ordenar y encontrar recursos.
- No existe ahora mismo una decisión de diseño que haga necesario simular peso o volumen.

No recomiendo esta alternativa para el primer inventario. Solo tendría sentido si más adelante el peso del robot se convierte en una decisión jugable central.

### C. Almacenamiento prácticamente ilimitado

Los recursos se guardan sin un límite práctico o se separan de la mochila en una reserva abstracta.

**Ventajas**
- Es muy fácil recoger materiales y mantener la interfaz simple.
- Reduce la fricción de gestión inicial.

**Desventajas**
- Elimina la tensión de capacidad prevista en D-023.
- Debilita la diferencia entre inventario del robot, recogibles del mundo y almacenes de fábrica.
- Facilita acumular materiales sin tener que preparar almacenamiento o transporte.

No recomiendo esta alternativa para el inventario principal. Puede existir en el futuro un sistema especial de almacenamiento remoto o de red, pero debe ser una tecnología independiente y no reemplazar el inventario inicial.

### Recomendación

Adoptar un **inventario por ranuras con pilas**, sin peso ni volumen en el primer ciclo. Mantener configurables los límites para que el balance se decida después de probar el primer arco. Esta es una recomendación, no una decisión aprobada del propietario.

La elección sigue el patrón habitual de los juegos de construcción y automatización: Factorio modela cada ranura como una pila; Minecraft mantiene un inventario principal y pilas por objeto; Satisfactory usa ranuras apilables y amplía su capacidad mediante progresión. Estos referentes prueban que el patrón es familiar, no que debamos copiar sus cantidades o interfaz:
- [Factorio Wiki — Stack](https://wiki.factorio.com/Stack)
- [Minecraft Wiki — Inventory](https://minecraft.wiki/w/Inventory)
- [Official Satisfactory Wiki — Inventory](https://satisfactory.wiki.gg/wiki/Inventory)

---

## 3. Contrato de datos recomendado

Separar tres cosas que no deben confundirse:

1. **ID de voxel:** identifica el material en la biblioteca del terreno.
2. **ID de objeto:** identifica qué recurso guarda el inventario.
3. **Nombre localizado:** etiqueta visible en español o inglés.

Un cambio de traducción nunca cambia el ID técnico. Los IDs de objeto tampoco deben reutilizar los IDs numéricos actuales de Voxel Tools.

### Definición de objeto

Cada objeto registrado debe tener, como mínimo:
- `item_id`: identificador estable e independiente del idioma.
- `name_key`: clave de traducción.
- `max_stack`: máximo de unidades que puede contener una pila, una vez que se apruebe su valor.
- `category`: clasificación funcional solo si la interfaz o las recetas realmente la necesitan.

No añadir todavía masa, volumen, rareza, durabilidad, calidad, temperatura o metadatos genéricos que el primer ciclo no utiliza.

### Pila de inventario

Una pila guarda:
- `item_id`
- `quantity`

Una ranura vacía no tiene pila. Una pila ocupada contiene un único `item_id`; nunca mezcla objetos diferentes.

Las futuras diferencias de estado (calidad, desgaste, variantes) podrán ampliar la clave de apilamiento cuando exista una mecánica que las use. No se debe anticipar un sistema de variantes ahora.

### Mapeo inicial de minería

| Bloque voxel | Objeto producido | ID de objeto candidato |
|---|---|---|
| Roca común | Piedra | `stone` |
| Mineral de hierro | Mineral de hierro | `iron_ore` |
| Mineral de cobre | Mineral de cobre | `copper_ore` |
| Carbón | Carbón | `coal` |

Los IDs de la tabla son candidatos técnicos legibles, no nombres visibles. Sus nombres de interfaz deben obtenerse de claves localizadas. Tierra y grava de la rebanada visual 0.4.0 siguen siendo muestras técnicas; no se añaden al catálogo jugable sin una función aprobada. La Madera se incorpora cuando se implemente la tala en M2.

---

## 4. Reglas de recogida recomendadas

El inventario debe ofrecer una operación única y reutilizable: intentar añadir un lote `(item_id, quantity)` y devolver cuánto entró y cuánto quedó fuera.

Orden recomendado:
1. Buscar pilas del mismo objeto con espacio disponible y completarlas.
2. Usar ranuras vacías para crear pilas nuevas.
3. Si queda cantidad sin espacio, conservar ese sobrante como un recogible del mundo.

**Recogida parcial:** si al jugador le cabe una parte del lote, se recomienda añadir esa parte y dejar únicamente el sobrante en el mundo. No descartar el lote completo ni destruir el excedente. Así el espacio disponible nunca se desperdicia y D-023 sigue respetándose.

**Recogida automática del mundo:**
- Al acercarse el robot, intentar transferir el objeto al inventario.
- Si solo cabe una parte, el recogible conserva la cantidad restante.
- Si no cabe nada, permanece en el mundo sin repetidos avisos invasivos.
- Nunca eliminar un recogible hasta confirmar que toda su cantidad fue transferida.
- Los recogibles del mismo objeto que queden próximos pueden fusionarse en una pila lógica para evitar una entidad física por unidad.

La representación visual del recogible (modelo, bolsa, fragmentos, contenedor o efecto) se diseña más adelante; en M1 prima que la cantidad y el estado sean correctos.

### Cantidad extraída y reservas del bloque

El inventario recibe lotes y no decide cuánto material existe. **La extracción debe respetar D-021:** cada bloque mineralizado tiene contenido restante; la minería manual trabaja por ciclos/lotes; cada ciclo completado consume contenido y entrega el lote correspondiente; el voxel permanece mientras tenga contenido y desaparece al agotarse.

El avance parcial de un ciclo debe seguir respetando D-057: se conserva por bloque durante cinco segundos desde la última interacción. Al completar un lote, la operación empieza el siguiente ciclo sin conceder de nuevo el lote anterior. No se implementa la regla simplista «un bloque roto = un objeto» como balance definitivo.

Los valores de contenido restante, tamaño del lote, tiempo de ciclo y cantidad de objetos por lote siguen pendientes. Se podrán utilizar fixtures numéricos exclusivamente en pruebas automatizadas; no deben presentarse al jugador ni incorporarse al balance como valores aprobados.

**Roca común requiere tratamiento explícito separado:** D-045 confirma que produce Piedra, pero no autoriza a copiar sin análisis el modelo de reserva mineral de D-021. La cantidad de Piedra por extracción debe quedar especificada en M1-A. Los tiempos actuales de `MINING_PROFILES` son datos provisionales del prototipo y no sustituyen esa especificación.

---

## 5. Persistencia y protección contra pérdidas/duplicados

Esta es la mayor incertidumbre técnica de M1 y debe tratarse como una tarea específica, no resolverse con una escritura improvisada.

### Estado actual comprobado

- El terreno utiliza `VoxelStreamSQLite` con `database_path = "user://deepstar_prototype_world.sqlite"`.
- El código guarda bloques modificados mediante `VoxelTerrain.save_modified_blocks()`, incluido un temporizador de autoguardado.
- Los ajustes de idioma, gráficos y controles usan `user://deepstar_settings.cfg`.
- Ese archivo es de preferencias del dispositivo, no un guardado de inventario por partida.
- La documentación de Voxel Tools indica que `VoxelStreamSQLite` administra un archivo SQLite para datos voxel e instanciación. Los bloques modificados se guardan al descargarse o cuando se invoca `save_modified_blocks()`.
- La API pública documentada de `VoxelStreamSQLite` expone la ruta de base de datos y parámetros del stream, no una interfaz general para añadir tablas personalizadas.

Referencias:
- [Voxel Tools — Streams](https://voxel-tools.readthedocs.io/en/latest/streams/)
- [Voxel Tools — VoxelStreamSQLite API](https://voxel-tools.readthedocs.io/en/latest/api/VoxelStreamSQLite/)
- [Godot — Guardar partidas](https://docs.godotengine.org/es/4.x/tutorials/io/saving_games.html)

### Recomendaciones de seguridad

1. No guardar el inventario en `deepstar_settings.cfg`: las preferencias y el progreso de partida tienen ciclos de vida distintos.
2. No escribir tablas propias directamente en `deepstar_prototype_world.sqlite` desde una segunda conexión hasta comprobar el esquema, el modo de acceso y la compatibilidad con Voxel Tools. No debemos arriesgar el terreno persistente por compartir archivo sin contrato público.
3. No guardar solo en memoria ni confiar únicamente en el temporizador de 20 segundos.
4. Todo guardado debe incluir un número de versión de esquema y validación de datos al cargar.
5. El guardado debe pertenecer a un mundo/partida, no a una única mochila global del dispositivo.
6. La implementación debe comprobar interrupciones durante la operación de minería, guardado, salida y carga.

### Prueba técnica obligatoria antes de fijar el formato final

La extracción modifica el terreno y añade recursos al inventario. Si se guardan en sistemas distintos, una interrupción entre ambas escrituras podría hacer desaparecer el bloque sin entregar el objeto, o entregar el objeto y conservar el bloque.

Antes de aprobar la arquitectura de guardado se debe probar una de estas estrategias:
- Un repositorio de partida unificado que guarde terreno y estado del jugador bajo una coordinación transaccional compatible.
- Un archivo de estado auxiliar versionado, más un registro de operaciones de minería idempotentes y un proceso de recuperación, validando cortes entre cada etapa.

No seleccionar una estrategia solo por comodidad. Se debe construir una prueba acotada que demuestre que cerrar o interrumpir la aplicación en cada punto no duplica ni pierde recursos y que el mundo carga correctamente.

Godot documenta JSON como una opción legible para estados sencillos y serialización binaria mediante `FileAccess.store_var/get_var` para estructuras más complejas; ello no resuelve por sí solo la consistencia con el archivo de terreno. La elección del formato debe seguir la prueba técnica, no precederla.

---

## 6. Interfaz inicial — alcance recomendado

El primer inventario debe ser claro y cómodo en la pantalla Android de referencia. No se necesita una interfaz definitiva de gran complejidad para probar la mecánica.

Debe permitir:
- Abrir/cerrar el inventario desde el menú sin interferir con el joystick ni con la minería por contacto.
- Ver cada objeto con icono, nombre localizado y cantidad.
- Distinguir ranuras vacías, pilas parciales e inventario lleno.
- Recibir una indicación breve de recursos recogidos y de sobrantes que quedaron en el mundo.
- Cerrar la interfaz sin perder cambios.

No incluir todavía:
- Arrastrar y soltar avanzado, división manual de pilas o clasificación compleja.
- Papelera o destrucción de objetos.
- Peso, volumen, sobrecarga o penalizaciones de movimiento.
- Atajos/hotbar de herramientas convencionales: las herramientas iniciales son módulos integrados al robot, no picos o hachas de inventario.
- Mejoras de mochila, almacenamiento remoto, filtros o categorías múltiples sin necesidad demostrada.

La interfaz se refinará con la prueba Android, con áreas táctiles suficientemente grandes y sin cubrir permanentemente la vista de juego.

---

## 7. Pruebas de aceptación de M1

### Lógica de inventario
- Insertar un objeto en inventario vacío.
- Añadir al mismo tipo de pila sin superar su límite.
- Crear una nueva pila cuando la anterior esté llena.
- Rechazar un objeto desconocido sin alterar el inventario.
- Añadir parcialmente un lote cuando no quepa todo.
- Comprobar que nunca se mezclan tipos distintos en una ranura.
- Comprobar que nunca existen cantidades cero o negativas en pilas ocupadas.

### Integración con recogida
- Roca común genera Piedra.
- Mineral de hierro, Mineral de cobre y Carbón generan sus objetos aprobados.
- El resultado solo se concede cuando un ciclo de extracción realmente se completa.
- Los bloques mineralizados siguen presentes mientras su contenido restante sea positivo y desaparecen al llegar a cero.
- Cada lote reduce el contenido una sola vez; reintentar, recargar o duplicar un evento no repite la recompensa.
- El avance parcial de un ciclo respeta los cinco segundos de retención D-057.
- Al llenar parcialmente la mochila, el sobrante se conserva como recogible.
- Acercarse al recogible transfiere lo posible; el sobrante sigue existiendo.
- No se generan dos recogibles ni se concede dos veces el mismo lote ante eventos duplicados.

### Persistencia
- Guardar y cargar conserva el mismo contenido de inventario y cantidad.
- Guardar y cargar conserva los cambios del terreno.
- Después de reiniciar, un bloque agotado no reaparece ni concede su lote otra vez.
- Recogibles que forman parte del progreso del mundo se conservan de forma coherente.
- Interrumpir cada etapa de la operación no produce duplicaciones ni pérdidas.
- Un esquema antiguo, incompleto o corrupto se maneja sin borrar silenciosamente el progreso.

### Integración y calidad
- Minería, retención táctil D-057, movimiento, controles, terreno y localización no sufren regresiones.
- Toda nueva etiqueta está en español latinoamericano e inglés.
- Las pruebas corren en CI y la experiencia táctil se comprueba en Android.
- La documentación distingue claramente valores aprobados, candidatos y provisionales.

---

## 8. Decisiones que requieren cierre antes de producción

| Tema | Recomendación | Estado |
|---|---|---|
| Modelo de capacidad | Ranuras con pilas; no peso/volumen | Recomendado; pendiente de aprobación |
| Número de ranuras | Determinar con una prueba del primer arco y espacio real de UI | Abierto |
| Máximo de pila | Configurable por objeto; no fijar valores antes de probar | Abierto |
| Contenido restante y lote manual | Ciclos/lotes D-021; desaparición del bloque al agotarse; valores pendientes | Abierto |
| Piedra de roca común | Definir cantidad conforme a D-045, sin extrapolar sin más D-021 | Abierto |
| Inventario parcialmente lleno | Añadir lo que cabe y dejar el resto en el mundo | Recomendado |
| Recogibles cercanos | Una pila lógica por tipo/cantidad, con fusión controlada | Recomendado |
| Persistencia | Prueba técnica de consistencia entre terreno y estado de partida antes de elegir formato | Bloqueador técnico de M1-C |
| Interfaz | Pantalla mínima con icono, nombre y cantidad; sin drag/drop avanzado todavía | Recomendado |

## 9. Conclusión

La recomendación es comenzar con una estructura de inventario por ranuras, pilas, IDs estables y recogida parcial con sobrantes en el mundo. Mantiene la mecánica ya aprobada, es familiar para un juego de construcción/automatización y puede reutilizarse en recetas, cofres y buffers sin introducir peso o sistemas artificiales.

La parte que no debe improvisarse es la persistencia: el terreno ya tiene su propio stream SQLite y la extracción no puede producir un estado donde el bloque y el inventario se contradigan. M1 debe demostrar primero esa consistencia antes de considerarse terminado.

Esta propuesta no aprueba valores numéricos, cantidad de ranuras, recetas, componentes nuevos ni ningún otro contenido del catálogo.
