# Propuesta de diseño — inventario y recogida de recursos

> **Estado:** el modelo base de ranuras, pilas, recogida parcial y ausencia de peso/volumen está aprobado por D-073. La especificación técnica de persistencia, los números de balance y la interfaz siguen en desarrollo.  
> **Fecha:** 11 de diciembre de 2026 (hora de Panamá).  
> **Hito:** M1 — recolección manual e inventario persistente.  
> **Decisiones que gobiernan el diseño:** D-021, D-023, D-035, D-039, D-068, D-070, D-072 y D-073.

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
- D-073: inventario inicial por ranuras y pilas; inserción parcial de lotes; sobrantes recogibles; sin peso ni volumen.

### Lo que todavía no está decidido

Número de ranuras, tamaño máximo de cada pila, mejoras de capacidad, división exacta de lotes, interfaz definitiva, clasificación de objetos, persistencia de los objetos sueltos y formato final del guardado. El peso/volumen no forma parte del inventario inicial aprobado por D-073; solo podría reconsiderarse con una justificación jugable y una nueva decisión.

---

## 2. Alternativas de capacidad

### A. Inventario por ranuras con pilas — modelo aprobado (D-073)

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

### B. Inventario por peso o volumen — descartado para el inventario inicial

Cada objeto añade peso o volumen y la capacidad total limita lo que el robot puede cargar.

**Ventajas**
- Puede representar diferencias físicas entre materiales.
- Permite una progresión basada en capacidad de carga y módulos del robot.

**Desventajas**
- Añade valores de masa/volumen a cada objeto, cálculos, interfaz y decisiones de balance.
- El jugador necesita entender por qué una cantidad concreta no cabe.
- Se superpone con el problema de ordenar y encontrar recursos.
- No existe ahora mismo una decisión de diseño que haga necesario simular peso o volumen.

No se utilizará en el inventario inicial. Solo se podría reconsiderar para un sistema futuro si el peso del robot se convierte en una decisión jugable central y el propietario aprueba expresamente una nueva regla.

### C. Almacenamiento prácticamente ilimitado — descartado para el inventario inicial

Los recursos se guardan sin un límite práctico o se separan de la mochila en una reserva abstracta.

**Ventajas**
- Es muy fácil recoger materiales y mantener la interfaz simple.
- Reduce la fricción de gestión inicial.

**Desventajas**
- Elimina la tensión de capacidad prevista en D-023.
- Debilita la diferencia entre inventario del robot, recogibles del mundo y almacenes de fábrica.
- Facilita acumular materiales sin tener que preparar almacenamiento o transporte.

No recomiendo esta alternativa para el inventario principal. Puede existir en el futuro un sistema especial de almacenamiento remoto o de red, pero debe ser una tecnología independiente y no reemplazar el inventario inicial.

### Modelo aprobado y parámetros pendientes

D-073 confirma el modelo por ranuras con pilas, inserción parcial y sobrantes recogibles en el mundo, sin peso ni volumen en el inventario inicial. Se implementará este modelo como base, manteniendo configurables los límites. La decisión no establece el número de ranuras, los máximos de pila, las mejoras de capacidad ni los valores de producción de minería.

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
- La versión exacta fijada en el proyecto (`v1.7x`, commit oficial `75d3c6d996ed2331c80edcd8c3ebc947afc0f041`) implementa `get_voxel_metadata()` y `set_voxel_metadata()` en `VoxelToolTerrain`. El código del tag llama al almacenamiento del terreno, marca el área como editada y guarda metadatos `Variant` dentro de `VoxelBuffer`.
- El `VoxelBlockSerializer` del mismo tag serializa los metadatos por voxel junto con los canales del bloque; `VoxelStreamSQLite` usa ese serializador al guardar los bloques voxel. Esto permite asociar el contenido restante de un mineral al propio voxel y mantener esa información incluso si el tipo del voxel cambia a aire, siempre que la prueba de integración lo confirme.
- La CI se amplía para escribir metadatos con `resource_id`, `remaining` y `cycle_index`, convertir el voxel a aire, guardar, recargar y verificar que la metadata continúa intacta. Hasta que esa prueba pase, se trata como una capacidad confirmada en el código fuente, pero no como una integración probada en el juego.
- `VoxelTerrain.save_modified_blocks()` realiza el guardado en segundo plano y devuelve un `VoxelSaveCompletionTracker`; hay que comprobar `is_complete()` y `is_aborted()` antes de considerar durable una modificación del terreno.

Referencias:
- [Voxel Tools — Streams](https://voxel-tools.readthedocs.io/en/latest/streams/)
- [Voxel Tools — VoxelStreamSQLite API](https://voxel-tools.readthedocs.io/en/latest/api/VoxelStreamSQLite/)
- [Voxel Tools — VoxelTool metadata](https://voxel-tools.readthedocs.io/en/latest/api/VoxelTool/)
- [Voxel Tools v1.7x — implementación oficial de VoxelToolTerrain](https://github.com/Zylann/godot_voxel/blob/v1.7x/edition/voxel_tool_terrain.cpp)
- [Voxel Tools v1.7x — serializador de bloques](https://github.com/Zylann/godot_voxel/blob/v1.7x/streams/voxel_block_serializer.cpp)
- [Voxel Tools v1.7x — stream SQLite](https://github.com/Zylann/godot_voxel/blob/v1.7x/streams/sqlite/voxel_stream_sqlite.cpp)
- [Voxel Tools — VoxelSaveCompletionTracker](https://voxel-tools.readthedocs.io/en/latest/api/VoxelSaveCompletionTracker/)
- [Godot — Guardar partidas](https://docs.godotengine.org/es/4.x/tutorials/io/saving_games.html)

### Recomendaciones de seguridad

1. No guardar el inventario en `deepstar_settings.cfg`: las preferencias y el progreso de partida tienen ciclos de vida distintos.
2. No escribir tablas propias directamente en `deepstar_prototype_world.sqlite`: la base pertenece a `VoxelStreamSQLite`, cuyo esquema y conexiones son administrados por Voxel Tools.
3. Mantener un archivo de estado de partida separado y versionado, asociado al mismo mundo/slot. Debe incluir inventario, objetos recogibles y una operación de minería pendiente cuando exista. No copiar el contenido restante de cada voxel al archivo auxiliar si puede guardarse de forma fiable como metadato del propio voxel.
4. Utilizar metadatos `VoxelToolTerrain` para guardar por voxel `resource_id`, `remaining`, `cycle_index` y versión del formato. La metadata se guarda con el bloque SQLite; el tipo visual del voxel puede convertirse en aire al agotarse, conservando un registro de agotamiento. Su uso en producción depende de que pase la prueba de CI que verifica metadata tras guardar y recargar un voxel de aire.
5. Mantener un archivo auxiliar como fuente de verdad de inventario, recogibles y transacciones de extracción pendientes. Para evitar perder el recurso o duplicar el lote entre dos archivos no atómicos, utilizar un protocolo write-ahead:
   - **Preparar:** escribir y verificar en el estado auxiliar una intención con ID único, coordenada, ID del recurso, ciclo, nuevo contenido restante, objeto/lote resultante y destino provisional (inventario o recogible). Todavía no cambiar el terreno ni conceder el lote.
   - **Aplicar terreno:** escribir la nueva metadata del voxel y ponerlo en aire si su contenido llega a cero; llamar a `save_modified_blocks()` y esperar a que su `VoxelSaveCompletionTracker` termine sin aborto.
   - **Confirmar recompensa:** guardar una nueva generación auxiliar que aplica exactamente una vez el lote al inventario o crea/actualiza el recogible, y elimina la intención pendiente en la misma instantánea.
   - **Recuperar:** si se cierra la aplicación entre preparación y confirmación, la intención sigue en el estado anterior. Al cargar, aplicar de forma idempotente el mismo valor final de metadata/voxel y después confirmar la recompensa una sola vez.
6. Utilizar dos copias alternas de estado auxiliar con versión de esquema, número de generación y SHA-256. Escribir y verificar la copia nueva antes de considerar confirmada la instantánea; conservar siempre la última copia válida. No asumir que `FileAccess.flush()` o un renombrado proporcionan atomicidad universal sin prueba en Android.
7. No escribir tablas propias directamente en `deepstar_prototype_world.sqlite`: su esquema y conexiones pertenecen a `VoxelStreamSQLite`.
8. No guardar solo en memoria ni confiar únicamente en el temporizador de 20 segundos. Toda transacción debe soportar cierre durante extracción, guardado, salida y carga.

### Prueba técnica obligatoria antes de fijar el formato final

La extracción modifica el terreno y añade recursos al inventario. Si se guardan en sistemas distintos, una interrupción entre ambas escrituras podría hacer desaparecer el bloque sin entregar el objeto, o entregar el objeto y conservar el bloque.

La recomendación es usar **metadata del propio voxel para el contenido restante** y un estado auxiliar versionado para inventario, recogibles y transacciones pendientes. Un ciclo se confirma mediante el protocolo write-ahead anterior: primero se guarda una intención durable, después se aplica y guarda el nuevo estado voxel, finalmente se actualiza el inventario/recogible y se elimina la intención en una misma nueva instantánea auxiliar. Al recuperar, repetir la operación de terreno debe ser idempotente y la recompensa debe finalizarse exactamente una vez.

La CI está extendiéndose para probar por separado que Voxel Tools `v1.7x` guarda metadata con `resource_id`, `remaining` y `cycle_index` incluso después de convertir el tipo de voxel en aire. La prueba técnica de copias alternas del archivo auxiliar está en `world_state_store.gd`; su integración con el protocolo de minería todavía no está implementada.

Antes de conectar este diseño al juego real, se debe comprobar:
- La metadata del voxel sobrevive a guardar, descargar y recargar el bloque, incluso cuando el tipo es aire.
- Un guardado abortado no permite conceder la recompensa.
- Un cierre entre cada fase recupera la misma cantidad y no duplica ni pierde objetos.
- Dos o más guardados consecutivos no sobrescriben una copia válida con una incompleta.
- Los recogibles que forman parte del progreso del mundo persisten de forma coherente.

No escribir tablas propias ni datos arbitrarios directamente en el SQLite de Voxel Tools.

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
| Modelo de capacidad | Ranuras con pilas; no peso/volumen en el inventario inicial | **Aprobado por D-073** |
| Número de ranuras | Determinar con una prueba del primer arco y espacio real de UI | Abierto |
| Máximo de pila | Configurable por objeto; no fijar valores antes de probar | Abierto |
| Contenido restante y lote manual | Ciclos/lotes D-021; desaparición del bloque al agotarse; valores pendientes | Abierto |
| Piedra de roca común | Definir cantidad conforme a D-045, sin extrapolar sin más D-021 | Abierto |
| Inventario parcialmente lleno | Añadir lo que cabe y dejar el resto en el mundo | **Aprobado por D-073** |
| Recogibles cercanos | Una pila lógica por tipo/cantidad, con fusión controlada | Recomendado |
| Persistencia | Metadata por voxel + snapshot auxiliar versionado + diario write-ahead | **Piezas aisladas probadas; integración de runtime pendiente** |
| Interfaz | Pantalla mínima con icono, nombre y cantidad; sin drag/drop avanzado todavía | Recomendado |

## 9. Conclusión

El modelo por ranuras con pilas y recogida parcial ya está aprobado por D-073. Se implementará con IDs estables y sin peso/volumen inicial; los límites se configurarán tras pruebas del primer arco. El modelo puede reutilizarse más adelante en recetas, cofres y buffers, manteniendo las reglas específicas de capacidad de cada contenedor.

La parte que no debe improvisarse es la persistencia: el terreno ya tiene su propio stream SQLite y la extracción no puede producir un estado donde el bloque y el inventario se contradigan. M1 debe demostrar primero esa consistencia antes de considerarse terminado.

Esta decisión no aprueba valores numéricos, cantidad de ranuras, máximos de pila, recetas, componentes nuevos ni ningún otro contenido del catálogo.


### Pruebas técnicas incorporadas a CI

Se incorpora `scripts/world_state_store.gd` como una primera base reutilizable para guardar el estado por mundo en dos copias alternas. Cada copia contiene una instantánea JSON con versión de esquema, generación, ID del mundo y estado, dentro de una envoltura SHA-256.

La prueba `scripts/ci_world_state_store_test.gd` comprueba:
- primera y segunda generación;
- lectura del estado más reciente;
- detección de una copia truncada;
- recuperación de la otra copia válida;
- posibilidad de guardar una nueva generación tras recuperar;
- rechazo de un archivo perteneciente a otro mundo.

La prueba del almacén auxiliar no demuestra todavía la consistencia completa entre la minería, Voxel Tools y el inventario, ni sustituye los ensayos en Android. La prueba de integración voxel/SQLite se amplía para verificar metadata en un bloque agotado. Ambas son pruebas de infraestructura; la integración transaccional de M1 sigue pendiente.


### M1-B — catálogo estable y modelo de inventario (11 de diciembre de 2026)

La implementación de datos se separa deliberadamente del balance:

- El catálogo inicial contiene los IDs técnicos **stone**, **coal**, **copper_ore** e **iron_ore**, cada uno asociado a una clave de localización (ITEM_STONE_NAME, ITEM_COAL_NAME, ITEM_COPPER_ORE_NAME, ITEM_IRON_ORE_NAME).
- El mapeo inicial permitido es voxel 1 → stone, 4 → coal, 5 → copper_ore y 6 → iron_ore. Los voxeles 2 (Tierra) y 3 (Grava) no se convierten en objetos jugables por ahora.
- El modelo opera con ranuras y pilas, completa primero pilas del mismo objeto y ocupa después ranuras vacías. Las inserciones parciales devuelven exactamente la cantidad aceptada y el sobrante.
- Las retiradas son atómicas: si no existe toda la cantidad solicitada, no se modifica ninguna ranura.
- La restauración de un snapshot valida su versión, número de ranuras, IDs conocidos, cantidades enteras y máximo de pila; un snapshot inválido no puede sobrescribir parcialmente el inventario activo.
- El modelo no elige número de ranuras ni máximos de pila. Ambos se inyectan al configurarlo; los números usados por CI son fixtures de pruebas, no balance de juego.
- El snapshot del inventario usa una versión de modelo propia para poder evolucionar sin confundirlo con la versión de la envoltura genérica de guardado por mundo.

La prueba automatizada ci_inventory_model_test.gd se incorpora a CI para comprobar el catálogo, el mapeo voxel→objeto, la exclusión de Tierra/Grava, apilamiento, inserción parcial, retirada atómica, normalización de números enteros procedentes de JSON y rechazo de datos corruptos. Su aprobación no implica todavía que el inventario esté conectado a la minería, a la interfaz ni al guardado real de una partida.

**Estado:** catálogo e inventario base implementados; pruebas funcionales y casos reforzados de restauración aprobados en CI, run `48931223082` (Linux y Android ARM64 SUCCESS). La prueba cubre rechazo de valores fraccionarios, IDs no registrados y pilas por encima del límite. Los valores de balance, la conexión al juego y la persistencia de partida integrada siguen pendientes.


### M1-A — modelo aislado de reservas por voxel (11 de diciembre de 2026)

Se añade el modelo mineral_deposit_state.gd como modelo de datos independiente de la minería visible. El estado versionado contiene resource_id, remaining y cycle_index. Solo admite los recursos mineralizados registrados para esta fase: coal, copper_ore e iron_ore; la Piedra de roca común no utiliza este sistema.

La operación consume_cycle(state, reserve_cost) recibe el coste de reserva como parámetro, consume el menor valor entre el coste y el remanente, incrementa el índice del ciclo y marca el depósito agotado cuando llega a cero. No decide cuánto producto recibe el jugador: esa equivalencia requiere reglas de extracción aprobadas y se resolverá en el coordinador transaccional. La unidad de reserva no se presupone igual a la unidad de objeto.

El estado puede convertirse en metadata bajo el namespace deepstar y restaurarse después de pasar por JSON. El formato conserva incluso un depósito agotado (remaining = 0) para que su metadata pueda acompañar al voxel en aire y evitar regenerar reservas.

La prueba ci_mineral_deposit_state_test.gd usa cantidades ficticias únicamente como fixtures y comprueba ciclos sucesivos, ciclo final parcial, agotamiento, rechazo de una extracción posterior, round-trip de metadata, normalización de números integrales desde JSON y rechazo de reservas/costes fraccionarios o recursos no admitidos.

**Prueba CI:** la prueba del modelo D-021 pasó en `48931585673`, con Linux y Android ARM64 SUCCESS. **No implementado todavía:** asignación de reservas en generación del mundo, tiempos/progreso de ciclos D-057, fórmula de producto por ciclo, transacción con el inventario, persistencia real por coordenada ni integración a la interfaz. No se ha fijado ningún valor de balance.


### M1-B — planificador de recompensa y sobrantes (11 de diciembre de 2026)

Se añade mining_reward_planner.gd para preparar la distribución de un lote de objetos sin modificar el inventario activo. Recibe explícitamente ID de operación, ID de objeto, cantidad de producto, snapshot del inventario, capacidad/configuración de pilas y coordenada del voxel.

El plan aplica el modelo de D-073 sobre una copia: primero completa pilas compatibles, ocupa ranuras vacías si quedan, registra cuánto entró y guarda el resto como un futuro recogible. El ID del recogible se deriva de la operación de origen, por lo que repetir la planificación de la misma operación genera la misma identidad. El plan incluye el snapshot anterior y el propuesto del inventario para que el coordinador transaccional pueda preparar y confirmar un cambio exacto.

Este script solo produce datos. No crea todavía un nodo físico, no hace que el robot recoja objetos, no guarda el plan ni cambia el terreno. La cantidad de producto es una entrada y no fija el balance de extracción. La prueba ci_mining_reward_planner_test.gd cubre inserción parcial, inventario lleno, lote que cabe entero, identidad determinista del sobrante y ausencia de mutación del inventario activo.

**Estado:** planificador de recompensa en CI; integración write-ahead, persistencia de recogibles y recogida automática siguen pendientes.


### M1-C1 — diario transaccional puro (12 de diciembre de 2026)

Se incorpora `mining_transaction_journal.gd` como máquina de estados pura. Recibe una operación que ya contiene los estados anterior/siguiente del yacimiento y un plan de recompensa previamente calculado; no decide cantidades, recetas, tiempos ni balance.

El diario:
- Deriva un ID de operación determinista a partir de mundo, coordenada voxel y nuevo índice de ciclo.
- Valida que el cambio de reserva avance exactamente un ciclo, no aumente el contenido restante y mantenga el mismo recurso.
- Comprueba que el plan de recompensa se haya calculado sobre el snapshot de inventario vigente.
- Permite solo una operación pendiente, evitando que dos recompensas basadas en el mismo inventario se pisen.
- Conserva el estado preparado sin modificar el inventario activo.
- Devuelve instrucciones para recuperar el voxel con su metadata objetivo; si el contenido restante es cero, ordena establecer el voxel como aire.
- Finaliza el inventario y añade el recogible determinista una sola vez; repetir la finalización devuelve `already_completed`.
- Mantiene una ventana acotada de IDs completados para reconocer reintentos recientes.

La prueba `ci_mining_transaction_journal_test.gd` verifica la preparación, el bloqueo de un segundo ciclo, las instrucciones de recuperación, el cierre con inventario y recogible, los reintentos y el caso final de agotamiento. Está aprobada dentro del run `48935906661` (Linux y Android ARM64 SUCCESS).

**Límite importante:** el diario aún es un modelo de estado y no un servicio conectado al mundo. El runtime deberá persistir primero el estado pendiente con `world_state_store.gd`, aplicar después el cambio del voxel, esperar a `VoxelSaveCompletionTracker` sin aborto y solo entonces guardar el inventario/recogible final. Si la aplicación se cierra con una operación pendiente, esa recuperación debe ejecutarse antes de habilitar otra extracción.

### M1-C2 — integración pendiente y contrato de extracción abierto

Antes de usar el diario desde `main.gd`, hay que especificar sin inventar valores:
- tiempo de cada ciclo manual por material;
- unidades de reserva consumidas por ciclo;
- objetos producidos por ciclo y tratamiento del último ciclo parcial;
- cantidad de Piedra obtenida de Roca común, separada de las reservas de mena;
- interacción de los ciclos repetidos con la retención táctil de 5 segundos D-057.

Hasta cerrar esas reglas, el catálogo, inventario, yacimiento, planificador y diario siguen siendo componentes comprobables por separado; no se les atribuye todavía comportamiento visible de minería.
