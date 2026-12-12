# PROMPT DE CONTINUIDAD — DEEPSTAR FOUNDRY

**Dirección, diseño integral y desarrollo incremental del videojuego**

Copia este prompt completo en un nuevo chat para continuar el proyecto sin volver a empezar ni reabrir decisiones ya aprobadas.

---

## 1. Identidad y repositorio

Estamos desarrollando **Deepstar Foundry**, un videojuego para Android que combina exploración en primera persona, construcción voxel y automatización industrial.

Repositorio oficial y única fuente de verdad:

https://github.com/ElFast-dev/Deepstar-Foundry

Todo el trabajo debe permanecer en ese repositorio: GDD, decisiones, arquitectura, diseños, pruebas, recursos y, posteriormente, código fuente.

El propietario no programa y no quiere recibir tareas de programación. El asistente debe realizar la investigación, el diseño, la documentación, la arquitectura, la programación y las pruebas que permitan sus herramientas y permisos. El propietario dirige la visión creativa, toma las decisiones importantes y evalúa los resultados.

## 2. Estado documental y técnico verificado al 12 de diciembre de 2026 (hora de Panamá)

**Rama de trabajo de este estado:** `feature/visual-slice-040`. La versión 0.4.0 fue aceptada por el propietario el 11 de diciembre de 2026; ya no está pendiente de validación. El HEAD verificado de esta tanda es `13abacc5fabbba3c2a2816aba8fc194fcac53b20`; CI Linux y Android ARM64 pasaron en el run `48935906661`. Consultar el HEAD real antes de continuar. No asumir que los cambios están integrados en `main`: la PR #1 permanece abierta en borrador y no se debe fusionar sin autorización.

Archivos principales verificados en esta rama:

- `README.md`: estado del proyecto y enlace al mapa maestro.
- `docs/GDD.md`: versión 1.68.0.
- `docs/GAMEPLAY_LOOP.md`: versión 1.41.0; las descripciones operativas nuevas usan Yacimiento mineral según D-071 y los nombres de recursos de D-070. Las secciones históricas conservan sus términos anteriores cuando documentan alternativas y decisiones pasadas.
- `docs/DECISIONS.md`: decisiones confirmadas hasta D-073; D-072 establece calidad antes que cantidad; D-073 aprueba el inventario por ranuras/pilas y recogida parcial; R-021 sigue pendiente de aprobación.
- `docs/WORKFLOW.md`: reglas para ejecutar un único hito activo; remite el orden y los criterios al mapa maestro.
- `docs/DEVELOPMENT_ROADMAP.md`: mapa rector de hitos, prioridades, Definition of Ready/Done, alcance y secuencia de implementación.
- `docs/INVENTORY_DESIGN_PROPOSAL.md`: especificación del inventario aprobado por D-073, el diario transaccional M1-C1 y la integración M1-C2 pendiente.
- `prototypes/godot_android/scripts/mining_transaction_journal.gd`: máquina de estados pura para preparar, recuperar y finalizar una operación de minería sin duplicar recompensas; todavía no está conectada al terreno real.
- `prototypes/godot_android/scripts/ci_mining_transaction_journal_test.gd`: prueba CI de preparación, bloqueo, recuperación, finalización idempotente y agotamiento del voxel.
- `docs/RESOURCE_AND_MATERIAL_CATALOG.md`: catálogo de trabajo para R-021, con evaluación técnica preliminar de siete familias funcionales, prioridad de recursos, cadenas de cemento/sílice/aluminio/níquel, comprobación de dependencias del primer ciclo y evaluación D-072 de componentes mínimos para Horno de piedra y Perforadora minera de combustión. Placa de hierro, Engranaje y Circuito electrónico siguen siendo candidatos; no hay recetas ni cantidades aprobadas.
- `docs/TERMINOLOGY_AND_LOCALIZATION.md`: glosario bilingüe con catorce nombres canónicos aprobados por D-068, D-069 y D-070; R-019 se aprobó en nomenclatura con D-070 y D-071: Mineral de hierro / Iron ore, Mineral de cobre / Copper ore, Carbón / Coal, Roca común / Common rock, Piedra / Stone y Madera / Wood. Las claves existentes `BLOCK_STONE_NAME` y `ORE_COAL_NAME` muestran Roca común y Carbón; las 118 claves y sus IDs se mantienen. D-071 aprueba «Yacimiento mineral / Mineral deposit» como nombre visible general (con «depósito mineral» como sinónimo técnico/histórico), «veta» para una morfología alargada, «manto de carbón» para capas tabulares, «afloramiento» para la parte expuesta, «indicio geológico» para pistas superficiales y «anomalía de prospección» para la señal indirecta del escáner. D-046 usa «depósito mineral» como término general; D-019, D-038 y D-047 y textos explicativos anteriores usan «veta» de forma amplia. La anomalía no confirma por sí sola un yacimiento ni debe revelar coordenadas, profundidad o reserva con el primer sensor. D-071 aprueba «Contenido restante / Remaining contents» como etiqueta UI del contador por bloque, dejando «reserva interna» como término técnico. D-071 aprueba esta convención y no cambia las decisiones históricas.
- `docs/ASSET_PRODUCTION_PIPELINE.md`: flujo profesional de producción de assets.
- `docs/FIRST_MINING_DRILL_PROPOSAL.md`: propuesta de la primera perforadora; el reparto rotativo de cuatro columnas está confirmado por D-066.
- `docs/GAMEPLAY_LOOP.md`: versión 1.41.0; ciclo de juego y primer arco industrial. El hito activo se consulta en `DEVELOPMENT_ROADMAP.md`.
- `docs/WORKFLOW.md`: desarrollo incremental; rebanada visual 0.4.0 cerrada; M1 (inventario persistente) como hito activo.
- `docs/LOGISTICS_ARCHITECTURE.md`: arquitectura logística y reglas aprobadas D-048 a D-054.
- `docs/ENGINE_EVALUATION.md`: motor elegido para el prototipo, riesgos y criterios técnicos.
- `docs/PROTOTYPE_TESTING.md`: historial de pruebas 0.1.0–0.4.0; el hito 0.4.0 está aceptado y su checklist se conserva como referencia histórica, no como pendiente.
- `docs/ART_DIRECTION.md`: guía aprobada de dirección voxel industrial estilizada D-063.
- `docs/ANDROID_CONTROLS_AND_DEBUG.md`: esquema de controles, perfiles de minería y límites del informe técnico.
- `prototypes/godot_android/`: proyecto Godot inicial y scripts del prototipo.
- Este archivo: `docs/CONTINUITY_PROMPT.md`.

Enlaces principales:

- https://github.com/ElFast-dev/Deepstar-Foundry
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/README.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/GDD.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/DECISIONS.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/GAMEPLAY_LOOP.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/WORKFLOW.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/LOGISTICS_ARCHITECTURE.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/ENGINE_EVALUATION.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/PROTOTYPE_TESTING.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/ART_DIRECTION.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/TERMINOLOGY_AND_LOCALIZATION.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/ASSET_PRODUCTION_PIPELINE.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/FIRST_MINING_DRILL_PROPOSAL.md

**Estado real:** D-056 mantiene Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`) como base del prototipo; Unity 6.7 LTS + URP queda como respaldo. La APK 0.3.7 fue aceptada físicamente por el propietario el 11 de diciembre de 2026. D-062 fija el robot en 1,85 m; D-063 aprueba la dirección voxel industrial estilizada; D-064 y D-065 establecen la cuadrícula universal de 1 m y rotación en pasos de 90°; D-066 confirma extracción rotativa en cuatro columnas; D-067 define español latinoamericano e inglés; D-068 aprueba Módulo de minería / Mining module, Perforadora minera de combustión / Combustion mining drill y Horno de piedra / Stone furnace; D-069 aprueba Cinta transportadora / Conveyor belt, Insertador / Inserter, Divisor de cintas / Conveyor splitter, Carril / Lane e Insertador a combustión / Burner inserter. D-070 aprueba Mineral de hierro, Mineral de cobre, Carbón, Roca común, Piedra y Madera; D-071 aprueba Yacimiento mineral, Veta, Manto de carbón, Afloramiento, Indicio geológico, Anomalía de prospección y Contenido restante. D-072 establece la prioridad de calidad sobre cantidad para todo el contenido y sistemas del juego. Las etiquetas de Roca común y Carbón están en el CSV y CI las verifica. R-021 recibió una evaluación técnica preliminar que refina familias funcionales, prioridades de recursos, rutas minerales y nombres candidatos; también verifica el primer ciclo para evitar prerequisitos circulares. Sigue pendiente de aprobación y no añade materiales, máquinas ni recetas. D-072 exige que cada candidato aporte valor distintivo y alcance el estándar de calidad antes de ampliar el catálogo. La evaluación inicial de componentes recomienda no convertir cada pieza visible en un ítem y mantener reducida la lista de candidatos hasta verificar usos compartidos. La rama `feature/visual-slice-040` contiene la primera rebanada visual 0.4.0 y una base de localización de 118 claves. La ejecución CI `48917909636` pasó ambos trabajos después de corregir la caché; la ejecución de sincronización final `48918284273`, asociada al HEAD `0e238e11732016a06e21b2e93096de9acfee79a0`, también terminó con éxito en Linux y Android ARM64. La ejecución intermedia `48917455034` falló antes de instalar Godot porque el instalador forzó una consulta a la API pública de GitHub y recibió HTTP 403 por límite de solicitudes, a pesar de que la caché se había restaurado. Se eliminó `--force` del job Linux: ahora el instalador reutiliza la caché solo cuando el marcador coincide con el SHA completo fijado; una caché ausente o con marcador distinto sigue obligando a consultar la metadata oficial y verificar el SHA-256 de los bytes descargados. Los dos runs posteriores confirmaron el cache hit y pasaron los tests de escena, UI, localización, DBG, benchmark y SQLite; Android exportó el APK y comprobó la biblioteca nativa. Artefacto [APK 0.4.0 bilingüe asociado a la versión aceptada](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48918284273/artifacts/16592347461), ID `16592347461`, 31.665.642 bytes, SHA-256 `3f095dec02649c649ca8155ea1f60efe28f25805b8d7c081d3d5d37516e3e5e6`, creado el 11 de diciembre de 2026 a las 21:19:18 y caduca el 25 de diciembre de 2026 a las 21:19:16, hora de Panamá. El propietario confirmó que 0.4.0 está bien; el hito está aceptado y cerrado. PR #1 permanece abierta en borrador y `main` sigue intacta.

Al iniciar el nuevo chat, consulta primero README, GDD 1.66.0, DECISIONS, TERMINOLOGY_AND_LOCALIZATION, FIRST_MINING_DRILL_PROPOSAL, GAMEPLAY_LOOP, WORKFLOW, LOGISTICS_ARCHITECTURE, ENGINE_EVALUATION, ART_DIRECTION, ASSET_PRODUCTION_PIPELINE, ANDROID_CONTROLS_AND_DEBUG y PROTOTYPE_TESTING en la rama de trabajo vigente. Comprueba sus versiones, decisiones y posibles contradicciones. No asumas que el contexto de este prompt sustituye la revisión de los archivos actuales.

---

## 3. Dirección del proyecto: visión clara, desarrollo incremental

La visión de Deepstar Foundry debe ser coherente a largo plazo, pero **no vamos a diseñar cada detalle de todos los sistemas antes de empezar el desarrollo**. El propietario ha aclarado expresamente que no quiere que el proyecto quede detenido en documentos mientras las ideas siguen creciendo.

La regla ahora es:
- Mantener claros los pilares, la fantasía, los sistemas principales y las dependencias que podrían obligar a rehacer el juego.
- Elegir pronto el motor y validar la tecnología crítica mediante prototipos.
- Construir partes reales del juego desde temprano: primero base del personaje y del mundo, luego interacción y minería, y después la primera cadena industrial.
- Probar regularmente en Android, evaluar el resultado y decidir qué conservar, modificar o descartar.
- Diseñar el detalle de cada sistema cuando se acerque su implementación o cuando una prueba lo necesite.

No es necesario conocer desde ahora cada receta, cifra, animación, estructura de bioma, vehículo o tecnología avanzada. Tampoco se debe posponer el trabajo técnico hasta terminar la arquitectura logística completa. La visión global guía el desarrollo; los prototipos y las builds permiten aprender y concretarla.

Cada investigación debe tener un objetivo, una hipótesis y criterios de cierre. Si la documentación no puede resolver una cuestión, se construye una prueba acotada. No se permite convertir el diseño en una fase interminable.

## 4. Cómo trabajar

Estas reglas son obligatorias:

1. Mantén un único entregable principal activo.
2. Investiga antes de decisiones importantes y utiliza documentación oficial, juegos comparables, fuentes técnicas y pruebas cuando sea posible.
3. Distingue hechos, hipótesis, recomendaciones y decisiones aprobadas.
4. Presenta alternativas reales, ventajas, desventajas, riesgos y una recomendación.
5. El propietario conserva las decisiones creativas importantes.
6. No vuelvas a preguntar por decisiones ya registradas.
7. Una vez elegida una opción, registra la decisión en `docs/DECISIONS.md` y actualiza los documentos afectados.
8. No afirmes que algo está programado, probado o funcionando si solo está diseñado.
9. Los detalles técnicos pequeños y reversibles pueden resolverse autónomamente.
10. No abras sistemas secundarios sin relación con el entregable activo.
11. No elijas el motor por popularidad. Evalúa viabilidad real en Android.
12. No entregues al propietario tareas de programación.

Normalmente presenta una sola decisión importante por turno.

---

## 5. Visión e identidad del juego

Deepstar Foundry combina:

**Exploración y construcción voxel:**
- Cámara principal en primera persona.
- Mundo tridimensional modificable.
- Excavación y construcción.
- Exploración de superficie, cuevas y profundidades.
- Cada bloque completo de terreno representa 1 × 1 × 1 metro.

**Automatización industrial:**
- Máquinas y cadenas de fabricación.
- Cintas transportadoras.
- Insertadores.
- Divisores.
- Fundición y procesamiento.
- Buffers, almacenamiento y logística.
- Optimización y expansión de fábricas.

**Escáner y mapa estratégico:**
El jugador construye un escáner conectado al mismo mundo. Sus capacidades evolucionan desde información geológica básica hasta supervisión, gestión y control remoto de instalaciones. La progresión exacta sigue pendiente, pero el mundo del mapa y el mundo en primera persona deben ser el mismo, no dos simulaciones separadas.

No copiar automáticamente Minecraft, Factorio o Satisfactory. Debemos estudiar sus soluciones y crear reglas propias.

## 6. Protagonista y lore

El protagonista es un robot humanoide modular de 1,85 metros de altura.

- No utiliza picos ni hachas convencionales.
- Sus extremidades cambian automáticamente al realizar tareas compatibles.
- Empieza con un módulo básico de picar/minería y un módulo básico de tala.
- El Módulo de minería puede extraer hierro, cobre, carbón y piedra.
- Los módulos pueden instalarse, retirarse y cambiarse desde un menú en cualquier lugar si están disponibles en el inventario; no se requiere una estación física.

Lore:
- Una inteligencia artificial llamada Madre controla un planeta lejano.
- Madre envió robots humanoides, llamados sus Hijos, a distintas galaxias para conseguir recursos y enviárselos.
- En la galaxia del protagonista solo está presente un Hijo: el jugador.
- La partida comienza con una cápsula que aterriza, se abre y deja salir al robot.

El lore da contexto, pero el juego no es una aventura narrativa. El núcleo es explorar, construir, extraer, fabricar y automatizar.

### Objetivos finales previstos para 1.0.0

Dos rutas independientes, ambas completables en una misma partida:

- **Ruta A:** construir lo necesario para enviar recursos a Madre, en su galaxia.
- **Ruta B:** rechazar el encargo, alcanzar el núcleo del planeta y construir una máquina para extraer su energía.

Completar una ruta no impide completar la otra ni continuar jugando. Los detalles tecnológicos exactos de ambos objetivos siguen pendientes.

---

## 7. Mundo y generación geológica

- El mundo es finito.
- La frontera horizontal es circular, centrada en X=0, Z=0, con un radio aproximado de 30.000.000 de bloques.
- La distancia al límite se calcula en el plano horizontal X/Z.
- Coordenadas: X este/oeste, Y altura, Z sur/norte.
- Nivel del mar: Y=63.
- El jugador aparece dentro de un radio horizontal de 1.000 bloques alrededor del origen; los límites verticales aún no se han decidido.
- Cada bloque completo mide un metro cúbico.
- El mundo no se carga entero: se requiere generación determinista, chunks/regiones, carga/descarga bajo demanda, persistencia y coordenadas locales próximas al jugador.
- Las vetas existen desde la generación del mundo; no aparecen al desbloquear tecnologías.
- Las reservas de los bloques agotados no regeneran. Cuando un bloque mineral llega a cero, desaparece y deja espacio excavado. Debe persistir tras guardar, cargar y descargar regiones.

### Recursos

Metales principales:
- **Hierro:** estructuras, mecánica, maquinaria y componentes resistentes.
- **Cobre:** sensores, electrónica, escáner y componentes de módulos del robot. Debe tener utilidad temprana, antes de la electricidad.

Catálogo aprobado a nivel de organización:
- Iniciales: hierro, cobre, madera y piedra.
- Primera expansión: carbón, caliza y agua.
- Intermedios: cuarzo/sílice y azufre.
- Avanzados/candidatos: hidrocarburos/petróleo, bauxita/aluminio, níquel y otros materiales especiales.

No añadir minerales por cantidad. Cada recurso debe tener un uso real.

El módulo inicial puede extraer carbón desde el comienzo, aunque la madera sigue siendo el combustible inicial. No confundir poder extraer un recurso con el momento en que se aprovecha industrialmente.

### Decisión D-046: tamaño y distribución de depósitos

Aprobada:
- Los depósitos son cuerpos voxel tridimensionales irregulares, pequeños, medianos o grandes.
- Se clasifican por reserva total recuperable: suma de las reservas de sus bloques mineralizados.
- El afloramiento superficial es una pista independiente y no determina por sí solo la reserva subterránea.
- Mayor distancia horizontal desde la posición real de aparición implica mayor reserva total esperada y mayor probabilidad de depósitos grandes.
- No se garantiza que cada depósito lejano sea mayor que el anterior; hay excepciones.
- La zona inicial debe contener suficientes recursos para comenzar la industria.
- Frecuencia, volumen del cuerpo y reserva por bloque son variables de generación distintas.
- Todo se determina por semilla y coordenadas desde la generación. No aparecen depósitos por progreso.

Los umbrales, densidades, curvas de distancia, variación regional y de profundidad quedan pendientes de balance.

### Decisión D-047: prospección geológica híbrida

Aprobada:
- Desde el inicio el jugador puede interpretar indicios geológicos visibles.
- Un primer sensor con componentes electrónicos basados en cobre indica una dirección/zona probable y la intensidad aproximada de una anomalía.
- No revela coordenadas exactas, profundidad ni reservas.
- La anomalía es una pista, no garantía de que la veta esté en el centro de la señal.
- Las mejoras del escáner añaden precisión e información en el mapa.
- Las señales derivan de la geología ya generada; el escáner no crea depósitos.

Siguen pendientes dispositivo físico, receta, alcance, interfaz, resolución, tipos de señal y progresión exacta.

---

## 8. Decisiones aprobadas y registro canónico — D-001 a D-073

La fuente completa y autoritativa de las decisiones es `docs/DECISIONS.md`. No mantener aquí una copia abreviada de D-001 a D-059 que pueda quedar desactualizada; consultar ese registro antes de proponer cambios y respetar las decisiones confirmadas.

Decisiones recientes que condicionan directamente el trabajo actual:

- **D-060:** menú principal provisional al iniciar; acceso al mundo, ajustes y salida; pausa y reanudación durante la partida; controles táctiles configurables.
- **D-061:** acciones principales de navegación, salida, restablecimiento y confirmación siempre visibles en una barra fija, fuera del contenido desplazable.
- **D-062:** robot humanoide de referencia de 1,85 m.
- **D-063:** dirección visual voxel industrial estilizada.
- **D-064:** cuadrícula universal de colocación alineada al mundo, con celdas de 1 × 1 × 1 m.
- **D-065:** rotación horizontal normal en pasos de 90°.
- **D-066:** primera Perforadora minera de combustión reparte turnos de forma rotativa y determinista entre las cuatro columnas del área 2 × 2.
- **D-067:** idiomas iniciales: español latinoamericano (`es-419`) e inglés (`en`).
- **D-068:** nombres canónicos de Módulo de minería / Mining module, Perforadora minera de combustión / Combustion mining drill y Horno de piedra / Stone furnace.
- **D-069:** nombres canónicos de Cinta transportadora / Conveyor belt, Insertador / Inserter, Divisor de cintas / Conveyor splitter, Carril / Lane e Insertador a combustión / Burner inserter.
- **D-070:** nombres canónicos de Mineral de hierro / Iron ore, Mineral de cobre / Copper ore, Carbón / Coal, Roca común / Common rock, Piedra / Stone y Madera / Wood.
- **D-071:** convención geológica y de prospección: Yacimiento mineral, Veta, Manto de carbón, Afloramiento, Indicio geológico, Anomalía de prospección y Contenido restante, con sus nombres ingleses en el glosario.
- **D-072:** calidad antes que cantidad: cada sistema o contenido debe justificar su valor, complejidad, integración y nivel de calidad.
- **D-073:** inventario inicial por ranuras y pilas; inserción parcial de lotes y sobrantes recogibles; sin peso ni volumen inicial.

R-021 continúa pendiente de aprobación. Su evaluación preliminar no aprueba recursos, materiales, componentes, máquinas, recetas ni cantidades. D-072 se aplica al evaluar todos esos candidatos.

---
 
## 9. Arquitectura logística actual

Documento principal: `docs/LOGISTICS_ARCHITECTURE.md`.

La arquitectura debe tratar como un único sistema:

1. Cintas de dos carriles sin consumo energético básico.
2. Insertadores de combustión, con dirección fija, recogida por detrás y entrega delante; reserva y entrada de combustible independiente (D-049).
3. Divisores (R-009): dividir una cinta en dos, combinar dos en una, equilibrar 1:1, filtrar materiales y prioridades de entrada/salida.
4. Máquinas y almacenes con inventarios/buffers lógicos compartidos entre conexión directa e insertadores (D-051).
5. Puertos fijos por máquina (D-052).
6. Cada puerto conecta la cinta completa de dos carriles a un único inventario lógico (D-053).
7. Arbitraje rotativo inteligente entre carriles en ambos sentidos de transferencia (D-054).
8. Bloqueos sin pérdida de artículos, presión hacia atrás, buffers limitados y estados visibles.
9. Rutas tridimensionales: superficie, pendientes, elevadores, subterráneas, cruces sin conexión y soportes, aún por especificar.
10. Persistencia de objetos en movimiento, buffers, conexiones y bloqueos.
11. Simulación apta para Android, separada de la representación visual; evitar un objeto físico independiente por cada artículo.

### Requisito R-009: divisor

Debe dividir, unir, equilibrar 1:1, filtrar y priorizar. Las reglas exactas de interacción entre filtro y prioridades, bloqueos, carriles, capacidad y geometría siguen pendientes.

### Propuesta R-007: catálogo temprano

El propietario propuso que estén disponibles desde el principio para fabricación manual:
- perforadora minera de combustión (se pueden fabricar tantas como permitan materiales);
- horno de piedra;
- cinta transportadora básica;
- Insertador a combustión como único modelo inicial de Insertador.

Las cintas sin energía ya están aprobadas (D-048), y el combustible de insertadores está aprobado (D-049), pero R-007 sigue pendiente de integración en la arquitectura logística completa. No la declares una decisión completa hasta resolver las dependencias e interacciones.

---

## 10. Preguntas y trabajo pendiente

El proyecto no debe paralizarse mientras se resuelven todas las preguntas del juego. El orden vinculante y el estado de cada hito están en `docs/DEVELOPMENT_ROADMAP.md`.

### Estado de 0.4.0: aceptado y cerrado

El propietario confirmó el 11 de diciembre de 2026 que la versión 0.4.0 está bien. La primera rebanada visual y la base bilingüe inicial se consideran aceptadas. No volver a solicitar pruebas ni tratar la aceptación como pendiente.

Los meshes procedurales del robot, árbol y máquina son referencias provisionales, no assets finales ni sistemas con gameplay. La localización de 118 claves es una base inicial que se ampliará al implementar sistemas.

### Hito activo: M1 — recolección manual e inventario persistente

El prototipo elimina el voxel al completar una única barra de progreso y guarda el terreno, pero no entrega objetos al jugador ni dispone de un inventario persistente. También falta aplicar D-021: contenido restante por bloque mineralizado y extracción manual por ciclos/lotes. M1 debe corregir ese comportamiento aprobado, no limitarse a añadir una mochila. La investigación sobre Voxel Tools `v1.7x` confirma metadata por voxel en el `VoxelBuffer`; CI está probando su persistencia incluso al agotar un bloque y convertirlo en aire.

Objetivo de M1:
`bloque extraíble → operación de minería → recurso obtenido → inventario → guardado → carga`

El alcance se limita a recursos y nombres aprobados. Roca común produce Piedra; Mineral de hierro, Mineral de cobre y Carbón producen sus respectivos objetos. Tierra y grava de la escena 0.4.0 continúan como muestras visuales/técnicas hasta que exista una decisión que les asigne un papel. La Madera se implementará con la tala en M2.

D-021 exige contenido restante en cada bloque mineralizado y extracción manual por ciclos/lotes: el bloque permanece mientras tenga contenido y desaparece al agotarse. No asumir cantidades finales ni convertir automáticamente cada bloque en una unidad. La cantidad de Piedra de Roca común se debe especificar según D-045. Los límites, apilamiento y comportamiento de inventario lleno también deben definirse antes de codificar el modelo final.

### Tecnología y arquitectura

- Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension `v1.7x` (D-056).
- No reescribir todo `main.gd`; los sistemas nuevos deben vivir en componentes propios y conectarse con una integración pequeña.
- Separar datos/IDs de objetos, simulación, persistencia y presentación.
- Mantener español latinoamericano e inglés desde el comienzo de cada interfaz.
- Probar lógica aislada, persistencia SQLite, CI y Android; no afirmar que una prueba automatizada sustituye la evaluación táctil real.

## 11. ¿Cuándo comenzó el desarrollo y cuál es el estado?

El desarrollo técnico ya está iniciado con proyecto, escenas, scripts y APKs Android ARM64 probadas. No es una fase futura ni debe esperar a que se diseñen todos los sistemas.

### Hito 1 — Proyecto, motor y plugin

**Superado:** Godot 4.7.2-stable y Voxel Tools 1.7 GDExtension, carga de clases nativas y arranque de escena Linux.

### Hito 2 — Exportación Android ARM64

**Superado:** exportación de APK de depuración ARM64 y empaquetado de la biblioteca nativa Voxel Tools.

### Hito 3 — Primera validación física

**Superado en APK 0.1.0:** instalación, terreno, colisiones, movimiento, cámara, salto, excavación, guardado y estabilidad básica.

### Hito 4 — Controles visibles y diagnóstico

**Superado en APK 0.2.0, según el propietario:** joystick (funcional, pero provisional), cámara fluida, minería mantenida, salto, panel DBG, copia/guardado del informe y estabilidad.

### Hito 5 — Selección táctil, minería persistente y benchmark

**0.3.0 y 0.3.1:** minería, selección bajo el dedo, arrastre y controles validados físicamente. **0.3.2:** respuesta táctil inmediata y cinco modos AA implementados. **0.3.3:** laboratorio automático integrado y probado físicamente, aunque el primer informe reveló la necesidad de corregir el método. **0.3.4:** benchmark corregido y validado físicamente (17/17 muestras; deriva +1,02 %; cinco PNG; tiempos CPU/GPU disponibles). La comparación inicial está cerrada; no hay preset gráfico definitivo.

### Hito 6 — Menú provisional y controles táctiles personalizables

**0.3.5:** menú principal, pausa/reanudación, tamaños, sensibilidad y edición de posiciones implementados; CI pasó. **0.3.6:** añade aspecto horizontal `expand` y pruebas CI para 1280×720/1600×720, persistencia, sensibilidad y ambos tiradores. El propietario validó físicamente la 0.3.6 en el SM-A035M: los puntos funcionales se confirmaron y se detectó una mejora pendiente en la ubicación de acciones al final de algunos menús.

**0.3.7:** las acciones de salida, navegación, restablecimiento y confirmación pasan a una barra inferior fija fuera del contenido desplazable. CI Linux y Android ARM64 superadas en run 48860585793; el propietario aceptó físicamente la versión el 11 de diciembre de 2026.

### Hito 7 — Primera rebanada visual del planeta y el robot

**Aceptado y cerrado en 0.4.0** el 11 de diciembre de 2026. La build CI y la base bilingüe inicial están documentadas en `docs/PROTOTYPE_TESTING.md`. No repetir la validación de este hito.

### Hito 8 — Primer ciclo industrial

Se divide por dependencias, siguiendo el mapa maestro:
- M1: recolección manual e inventario persistente.
- M2: tala, fabricación básica y Horno de piedra.
- M3: Perforadora minera de combustión y yacimiento mínimo para probarla.
- M4: electrónica temprana y prospección tras la primera perforadora.
- M5: logística inicial, cuando la integración de R-007 esté aprobada.

No implementar todos los sistemas como una sola entrega.

### Hito 9 — Expansión incremental

Ampliar generación geológica, profundidad, biomas, energía, tecnologías, escáner, mapa y objetivos cuando la base de extracción/fabricación/automatización lo justifique. No construir de golpe el planeta completo ni todo el catálogo de recursos.

**Estado honesto:** 0.3.7 y 0.4.0 están aceptadas por el propietario. M1 es el único hito activo. Ya existe catálogo, modelo de inventario, planificador de recompensas y diario transaccional, todos probados aisladamente; todavía no hay inventario visible ni integración con la minería real. `main.gd::_finish_mining_block()` aún retira el voxel y guarda el terreno sin conceder objetos.

## 12. Primera acción en el nuevo chat

1. Consultar primero `README.md`, `docs/DEVELOPMENT_ROADMAP.md`, `docs/DECISIONS.md`, `docs/GDD.md`, `docs/WORKFLOW.md`, `docs/GAMEPLAY_LOOP.md`, `docs/PROTOTYPE_TESTING.md` y la especificación del sistema que se vaya a tocar.
2. No repetir la aceptación de 0.3.7 ni de 0.4.0. Ambas versiones están aceptadas por el propietario.
3. Continuar con M1-C2: integrar el diario con `world_state_store.gd` y `VoxelTerrain`, con la secuencia preparar→guardar intención→aplicar metadata/aire→esperar `VoxelSaveCompletionTracker` sin aborto→confirmar inventario/recogibles→guardar estado final. Antes de activar esa integración en gameplay, cerrar el tiempo/coste de ciclo y la cantidad de producto por ciclo, incluida la Piedra de Roca común. No fijar cifras por conveniencia.
4. No adelantar horno, recetas, perforadora, cintas, insertadores ni recursos candidatos mientras M1 siga activo.
5. Mantener los nombres canónicos D-068/D-069/D-070/D-071 y ambos idiomas. No convertir tierra/grava de la escena de muestra en recursos jugables sin justificación.
6. Mantener PR #1 abierta en borrador y `main` intacta hasta recibir autorización expresa para cambiar el estado o fusionar.
7. Distinguir siempre diseño, implementación, CI, prueba Android y aceptación del propietario.

## 13. Estado Android, minería, benchmark y comienzo del mundo/personaje

### Pruebas físicas históricas

- **0.1.0:** instalación/arranque, mundo, colisiones, movimiento, cámara, salto, excavación, guardado y estabilidad básica confirmados.
- **0.2.0:** joystick visible (diseño provisional), cámara, minería mantenida, salto, DBG, copia/guardado y estabilidad confirmados.
- **0.3.0:** minería mantenida, cambio de objetivo sin levantar, retención de cinco segundos por voxel, colisión, persistencia SQLite, salto, DBG y estabilidad confirmados.
- **0.3.1:** selección bajo el dedo, arrastre y controles sin regresiones confirmados.
- **0.3.2:** refinamiento táctil y selector de cinco métodos AA; no consta prueba física separada.
- **0.3.3:** primer benchmark físico completado, pero con deriva −9,96 % y cálculo de FPS por callbacks.
- **0.3.4:** benchmark corregido y validado físicamente; 17/17 muestras, cinco PNG, tiempos CPU/GPU disponibles y deriva +1,02 %.
- **0.3.5:** menú principal provisional, pausa/reanudación, ajustes y controles personalizables; CI pasada, prueba física pendiente.
- **0.3.6:** adaptación horizontal `expand` y pruebas ampliadas; CI Linux/Android ARM64 y validación física en SM-A035M superadas.
- **0.3.7:** barra fija para acciones de navegación/confirmación; CI Linux/Android ARM64 pasada y validación física aceptada por el propietario.

### Resultados físicos del benchmark 0.3.4

SM-A035M, Mali-G57, Android 13, Vulkan/Mobile, pantalla 1600×720 a 60 Hz y viewport 1280×720. Control inicial 59,05 FPS; control final 59,66 FPS (+1,02 %).

Mejor resultado de rendimiento: **70 % + MSAA 2×**, 60,26 FPS, GPU media 10,48 ms, GPU p95 10,91 ms y VRAM media 67,35 MiB. **70 % + MSAA 4×**: 60,07 FPS, GPU p95 12,10 ms y VRAM media 77,78 MiB. A 100 %, FXAA/SMAA/desactivado rondaron 40 FPS; MSAA 2× alcanzó 55,27 FPS.

Las capturas de MSAA 2× y AA desactivado a 85 % son idénticas byte por byte; MSAA4 cambia 0,994 % de píxeles y SMAA/FXAA cambian cerca del 9 %. El entorno visual todavía es demasiado sencillo para declarar un preset definitivo. `TIME_PROCESS` presenta percentiles que no concuerdan siempre con el FPS dibujado; usar como referencias principales `Engine.get_frames_drawn` y los tiempos de renderizado CPU/GPU. No se mide temperatura física.

### APK 0.3.4

- CI Linux y Android ARM64 superada en run `48817461275`.
- Artefacto Android ARM64: [APK 0.3.4](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48817461275/artifacts/16540506613).
- Versión `0.3.4`, versionCode `7`, package ID `org.deepstarfoundry.prototype.touchdebug031`.
- Actualiza la aplicación de prueba 0.3.3 con la misma firma; no desinstalar la aplicación original 0.1.0 ni borrar los datos de prueba.

### APK 0.3.6 — validación física completada

CI Linux y Android ARM64 superada en run `48839651406`; artefacto [APK 0.3.6](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48839651406/artifacts/16553457355). Versión `0.3.6`, versionCode `9`, package ID `org.deepstarfoundry.prototype.touchdebug031`. El propietario confirmó menú, pausa, controles personalizables, persistencia, pantalla completa 1600×720, minería y sistemas principales. Identificó la necesidad de fijar las acciones inferiores del menú.

### APK 0.3.7 — barra fija de acciones, validación física completada

CI Linux y Android ARM64 superada en run `48860585793`; artefacto [APK 0.3.7](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48860585793/artifacts/16560684865). Versión `0.3.7`, versionCode `10`, mismo package ID. El propietario aceptó físicamente la barra fija de acciones el 11 de diciembre de 2026.

### Próximo entregable: M1-C2 — integración del diario y la minería persistente

La rebanada visual 0.4.0 está aceptada. El catálogo, inventario por ranuras, modelo de reservas, planificador de recompensa y diario transaccional ya tienen pruebas aisladas aprobadas. El siguiente resultado será que una extracción manual real actualice el contenido restante del voxel y entregue una sola vez el lote al inventario o al recogible persistente. Antes de conectarlo al gameplay hay que cerrar los parámetros de ciclo D-021/D-057 y la producción de Piedra D-045. No empezar fabricación ni el Horno de piedra antes de cerrar M1.