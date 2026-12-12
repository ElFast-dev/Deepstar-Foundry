# Mapa maestro de desarrollo — Deepstar Foundry

> **Versión del proceso:** 1.0  
> **Actualizado:** 12 de diciembre de 2026 (hora de Panamá)  
> **Hito 0.4.0:** aceptado por el propietario.  
> **Hito activo:** M1 — recolección manual e inventario persistente.  
> **Regla principal:** un solo hito activo y un resultado verificable a la vez.

Este documento es el tablero rector del orden de desarrollo. Evita que ideas, investigaciones o sistemas futuros desplacen el trabajo que se está terminando.

No sustituye al resto de la documentación:
- **GDD:** define qué juego estamos construyendo.
- **DECISIONS:** conserva lo que el propietario aprobó y lo que sigue siendo propuesta.
- **Documentos de sistema:** especifican cómo debe funcionar cada sistema.
- **Este mapa:** establece qué se trabaja ahora, qué depende de qué y qué debe cumplirse para avanzar.
- **PROTOTYPE_TESTING y CI:** registran lo que realmente se comprobó.

Una conversación puede orientar el trabajo, pero una decisión o un cambio de estado importante debe quedar reflejado en el repositorio.

---

## 1. Estado real del proyecto

### Hito 0 — Primera rebanada visual y base bilingüe 0.4.0

**Estado: ACEPTADO Y CERRADO.**

El propietario confirmó que la versión 0.4.0 está bien el 11 de diciembre de 2026. No se debe volver a solicitar su validación ni repetir su checklist como condición para continuar.

- Incluye la primera escena visual de referencia, la escala del robot de 1,85 m y la base inicial español latinoamericano/inglés.
- La CI de Linux y Android ARM64 pasó. La ejecución de sincronización más reciente registrada es `48918537768`, sobre el HEAD `6679eb82b326bfa6432a16fde5f20fc49d7d0966`.
- El APK seleccionado para la versión aceptada procede del run `48918284273`, artefacto `16592347461`.
- La escena procedural del robot, el árbol y la silueta industrial sigue siendo material visual provisional, no assets finales ni sistemas de juego implementados.
- Las 118 claves constituyen una base bilingüe inicial, no la localización completa de sistemas que todavía no existen.

La aceptación de 0.4.0 cierra el entregable visual. No implica que la PR #1 deba fusionarse: permanece abierta en borrador y `main` no debe modificarse sin autorización expresa.

### Situación técnica comprobada

El prototipo cuenta con movimiento en primera persona, controles táctiles, minería manual por contacto, progreso temporal por bloque, excavación voxel y persistencia del terreno en SQLite. Sin embargo, el flujo de minería actual termina al eliminar el bloque: todavía no genera un objeto de inventario ni persiste una mochila de recursos.

Comprobación del código de esta rama:
- `prototypes/godot_android/scripts/main.gd`, función `_finish_mining_block()`: elimina el voxel, registra el evento y guarda los bloques modificados.
- Todavía no transfiere el resultado de esa operación a un inventario del jugador.
- La muestra de árbol y los modelos decorativos de la escena visual no constituyen un sistema jugable de tala.

Esta diferencia define el siguiente paso. No necesitamos añadir más máquinas para demostrar progreso; primero el jugador debe poder obtener, conservar y utilizar los recursos que ya extrae.

---

## 2. Orden de desarrollo

El orden sigue las dependencias del primer arco jugable del GDD y de `GAMEPLAY_LOOP.md`. Es una secuencia de hitos, no una promesa de fechas ni una aprobación anticipada de recetas, cantidades o sistemas pendientes.

| Orden | Hito | Resultado que debe existir | Estado |
|---|---|---|---|
| M0 | Rebanada visual 0.4.0 y localización inicial | Referencia visual jugable y base bilingüe inicial | **Aceptado** |
| M1 | Recolección manual e inventario persistente | Extraer recursos, recibir los objetos correctos y conservarlos al guardar/cargar | **Activo** |
| M2 | Tala, fabricación básica y Horno de piedra | Obtener Madera, fabricar elementos básicos y procesar los primeros minerales | Siguiente |
| M3 | Primera Perforadora minera de combustión | Construirla, colocarla, alimentarla y extraer sobre un Yacimiento mineral con buffer persistente | Después de M2 |
| M4 | Electrónica temprana y prospección | Usar los primeros lingotes de cobre en el sensor, respetando D-040 y D-047 | Después de M3 |
| M5 | Logística inicial | Mover materiales automáticamente con reglas aprobadas | Requiere cerrar la integración de R-007 |
| M6 | Expansión del mundo y progresión | Ampliar geología, profundidad, biomas, tecnologías y objetivos con calidad y rendimiento coherentes | Por definir cuando el núcleo lo sostenga |

No se asignan números de versión a M1–M6 todavía. El número de una APK se decide cuando el alcance real de ese incremento esté implementado y comprobado; una etiqueta de versión nunca sustituye a los criterios de aceptación.

### M1 — Recolección manual e inventario persistente (hito activo)

La especificación técnica está en [INVENTORY_DESIGN_PROPOSAL.md](INVENTORY_DESIGN_PROPOSAL.md). D-073 ya aprobó el modelo base de inventario; los números de capacidad y la arquitectura de guardado siguen abiertos a pruebas y balance.

**Objetivo:** cerrar el primer ciclo real entre el terreno y los recursos del jugador:

`bloque extraíble → operación de minería → recurso obtenido → inventario → guardado → carga`

No se trata de crear de una vez la mochila definitiva con todos sus menús y mejoras. Se construirá una base de datos de objetos e inventario fiable, ampliable y bilingüe que pueda sostener la fabricación y las máquinas posteriores.

**Alcance de M1:**
1. Definir identificadores internos estables para los objetos; no deben depender de sus nombres traducidos ni de los IDs voxel.
2. Definir la relación entre los bloques aprobados y los productos que obtiene el jugador:
   - Roca común → Piedra.
   - Mineral de hierro → Mineral de hierro.
   - Mineral de cobre → Mineral de cobre.
   - Carbón → Carbón.
3. Implementar D-073: ranuras con pilas; cada ranura contiene un tipo de objeto; completar primero pilas existentes y después ranuras vacías; aceptar lo que quepa y dejar el sobrante como recogible. No usar peso/volumen inicial.
4. Implementar las reservas internas y la extracción manual por ciclos/lotes de D-021 para bloques mineralizados. Cada ciclo reduce el contenido restante; el voxel se retira solo cuando se agota. La cantidad por ciclo y los valores de reserva siguen pendientes de balance.
5. Integrar el lote obtenido con el inventario, manteniendo la retención de progreso parcial de D-057 y sin conceder dos veces una misma extracción.
6. Guardar y cargar contenido restante, inventario y recogibles en un estado de partida versionado; reconciliar la geometría de Voxel Tools con dicho estado para evitar duplicaciones o pérdidas.
7. Mostrar el inventario con nombres y mensajes en español latinoamericano e inglés.
8. Añadir pruebas automatizadas para reservas, ciclos, extracción, cantidades, límites, persistencia, errores y traducciones; exportar y comprobar en Android.

**Reglas de alcance de M1:**
- No añadir minerales ni materiales nuevos.
- No convertir tierra o grava de la escena de referencia en objetos definitivos por el mero hecho de existir como IDs de prueba.
- No dar por jugable la tala: el árbol 0.4.0 es decorativo. La obtención de Madera y el módulo de tala se incorporan en M2.
- No asumir que cada bloque produce una unidad fija. D-021 establece reservas internas y extracción por ciclos/lotes: un bloque mineralizado debe poder entregar varios lotes y desaparecer solo al agotarse. Los valores de reserva y de producto por ciclo siguen pendientes.
- No confundir el contenido restante de un bloque mineralizado con el número de objetos del inventario. D-021 controla el recurso; D-023 controla dónde va el lote producido.
- La cantidad de Piedra obtenida de Roca común también necesita una regla clara conforme a D-045; no extrapolar automáticamente la reserva mineral de D-021 a toda roca sin especificarlo.
- No implementar todavía hornos, recetas, perforadoras, cintas, insertadores, tecnologías ni el escáner como parte de M1.
- No cambiar el funcionamiento aprobado de D-057 ni la persistencia de terreno validada para introducir el inventario.

**Subentregas internas, en este orden:**
- **M1-A — Contrato de recursos, objetos e inventario:** IDs estables, mapeo bloque→producto, contenido restante y ciclos/lotes D-021, cantidad de Piedra según D-045 y aplicación D-073. Modelo de ranuras/pilas y recogida parcial ya aprobado; cantidades y capacidad siguen abiertas.
- **M1-A2 — Contrato de guardado y recuperación:** metadata por voxel para reservas (si pasa la prueba SQLite), archivo auxiliar para inventario/recogibles y protocolo write-ahead para cada ciclo de extracción.
- **M1-B — Modelo de datos:** catálogo de objetos e inventario independientes de la interfaz; API para añadir, retirar y consultar lotes.
- **M1-C — Integración de minería:** extracción repetible por ciclos, consumo del contenido restante, bloque agotado, concesión idempotente y recogibles del mundo.
- **M1-D — Persistencia:** implementar el contrato de M1-A2 y validar metadata por voxel, inventario, recogibles, journal de extracción y recuperación frente a interrupciones en cada fase.
- **M1-E — Interfaz y localización:** visualización mínima utilizable, textos bilingües y estados claros.
- **M1-F — Verificación:** pruebas CI, exportación Android y aceptación de las interacciones en el dispositivo objetivo.

M1-B puede comenzar con el catálogo estable y el modelo abstracto de ranuras/pilas, usando límites inyectados únicamente en pruebas; esto no fija la capacidad jugable ni el balance. La integración con M1-C/M1-D y la configuración final de partida sí quedan bloqueadas hasta cerrar las reglas de extracción, la cantidad de Piedra y los límites definitivos. Los detalles técnicos reversibles se resolverán durante la implementación.

**Criterios de cierre de M1:**
- Los bloques mineralizados entregan lotes de acuerdo con sus reservas; permanecen mientras tengan contenido y desaparecen al agotarse.
- La extracción manual conserva el avance parcial D-057 y no entrega dos veces un mismo ciclo.
- Roca común produce Piedra con la cantidad definida para ese material, sin confundirla con la reserva de mena.
- Cada lote entrega el objeto correcto y la cantidad determinada por las reglas aprobadas.
- No se crean objetos duplicados ni se pierden objetos al guardar/cargar o repetir una acción.
- El inventario conserva su estado entre sesiones.
- Los casos de capacidad completa tienen un comportamiento definido y comprobado.
- La minería táctil, el movimiento, los controles y la persistencia del terreno no sufren regresiones.
- La interfaz nueva está completa en español latinoamericano e inglés.
- CI pasa; se genera una APK; se comprueban en Android las interacciones que dependan de pantalla, controles o experiencia táctil.
- El resultado y los límites conocidos quedan reflejados en la documentación.

### M2 — Tala, fabricación básica y Horno de piedra

**Objetivo:** permitir que el jugador obtenga Madera, fabrique con materiales de su inventario y procese los primeros minerales sin depender de productos que todavía no puede fabricar.

Orden interno:
1. Implementar el módulo inicial de tala aprobado en D-032/D-039 y convertir la madera obtenida en el objeto Madera.
2. Implementar el menú de fabricación básica del robot conforme a D-035.
3. Definir y aprobar una receta inicial del Horno de piedra que no dependa de lingotes ni componentes que solo puedan producirse después.
4. Construir, colocar e interactuar con el horno.
5. Añadir la alimentación inicial con Madera y un proceso de fundición básico para hierro y cobre.
6. Guardar/cargar inventarios, estado del horno, combustible, progreso y productos.
7. Verificar textos, iconos, accesibilidad táctil y rendimiento Android.

No se introducen Placa de hierro, Engranaje, Circuito electrónico u otros componentes de R-021 como ingredientes obligatorios hasta que cada uno tenga una función demostrable y su propuesta se apruebe. Tampoco se inventan cantidades, tiempos o capacidades finales.

### M3 — Primera Perforadora minera de combustión

**Objetivo:** realizar la primera automatización de extracción real, conforme a D-043, D-045 y D-066.

Debe incluir, en el orden que determine su especificación:
1. Especificación de geometría, colocación, acceso, combustible, capacidad y salida.
2. Reglas mínimas de Yacimiento mineral para probar una máquina sobre terreno estratificado, sin exigir todavía el sistema completo de generación planetaria.
3. Construcción y colocación usando materiales disponibles antes de ponerla en marcha; evitar recetas circulares.
4. Simulación de trabajo, extracción vertical y reparto determinista entre las cuatro columnas de D-066.
5. Buffer mixto, bloqueo por capacidad, falta de combustible y persistencia.
6. Interfaz de máquina, feedback visual/sonoro y localización.
7. Pruebas de integración, rendimiento y Android.

`FIRST_MINING_DRILL_PROPOSAL.md` sigue siendo una propuesta por completar. No tratar como aprobados los valores, dimensiones, recetas, consumo o tasas que todavía estén marcados como recomendación.

### M4 — Electrónica temprana y prospección

Después de la primera extracción automatizada y de producir los primeros lingotes de cobre, implementar el uso temprano del cobre y el sensor inicial conforme a D-040 y D-047. El primer sensor debe señalar zona/dirección probable e intensidad aproximada, no revelar coordenadas, profundidad ni reservas ocultas. El sensor no debe retrasar la primera perforadora ni exigir implementar el mapa estratégico completo.

### M5 — Logística inicial

Las decisiones D-048 a D-054 proporcionan una base para cintas, puertos y arbitraje. Sin embargo, R-007 sigue pendiente de integración/aprobación. La primera perforadora debe poder funcionar con su buffer y recogida manual; no debe quedar bloqueada por la logística.

Antes de implementar la cadena automática se cierra su alcance: qué máquinas entran, qué transferencias se prueban y qué queda aplazado. No es necesario implementar toda la arquitectura logística de una vez.

### M6 — Expansión

Solo después de demostrar un ciclo sólido de extracción, fabricación y automatización se amplían de forma priorizada los sistemas de mundo, profundidad, biomas, energía, tecnologías, mapa estratégico, objetivos finales y producción de assets a gran escala. La visión completa permanece en el GDD; no se construye toda simultáneamente.

---

## 3. Sistema de control del trabajo

### 3.1 Estados oficiales

Todo trabajo relevante usa uno de estos estados:

- **Idea:** capturada, todavía no evaluada.
- **En espera:** tiene valor posible, pero no pertenece a los hitos inmediatos.
- **Candidato:** tiene justificación inicial y puede competir por prioridad.
- **Listo:** tiene objetivo, alcance, dependencias y criterios de aceptación claros.
- **Activo:** único trabajo principal en ejecución.
- **Validando:** implementación completa; se comprueban los criterios.
- **Aceptado:** el propietario o la validación correspondiente confirma el resultado.
- **Bloqueado:** una dependencia concreta impide avanzar; se registra cuál.
- **Descartado:** no aporta suficiente valor o crea más complejidad que beneficio.

No utilizar “casi terminado” como estado. Si falta un criterio, se indica exactamente cuál.

### 3.2 Prioridades

- **P0 — Bloqueo:** pérdida de datos, build rota, regresión grave o problema que impide el hito activo.
- **P1 — Actual:** tareas necesarias para cerrar el hito activo.
- **P2 — Siguiente:** dependencias que preparan directamente el siguiente hito.
- **P3 — Futuro:** mejoras e ideas útiles sin dependencia inmediata.
- **Aparcado/descartado:** ideas sin valor suficiente o sin evidencia.

Solo P0 interrumpe P1 automáticamente. Para cambiar el hito activo por otra razón se explica el beneficio, el coste y qué se pospone. No se amplía el alcance sin intercambio explícito.

### 3.3 Entrada de ideas nuevas

Cuando aparece una idea:
1. Registrar su propósito en el backlog o en el apartado de preguntas del documento de sistema correspondiente.
2. Comprobar si es una dependencia real del hito activo.
3. Si lo desbloquea o evita una decisión arquitectónica costosa, incorporar solo el análisis necesario.
4. Si no lo desbloquea, aparcarla con prioridad y motivo.
5. No iniciar código, investigación extensa ni assets solo porque la idea resulte interesante.

Las ideas no se pierden, pero tampoco se convierten automáticamente en trabajo.

### 3.4 Puerta de entrada — Definition of Ready

Una tarea está lista cuando puede responderse:
- ¿Qué problema o necesidad del jugador resuelve?
- ¿Por qué corresponde al hito activo?
- ¿Qué incluye y qué excluye?
- ¿Qué decisiones aprobadas la gobiernan?
- ¿Qué dependencias deben resolverse antes?
- ¿Cómo se demostrará que funciona?
- ¿Qué pruebas, localización, persistencia y coste de rendimiento requiere?
- ¿Qué no se va a construir todavía?

Si una decisión importante no está aprobada, primero se resuelve esa decisión y después se implementa.

### 3.5 Puerta de salida — Definition of Done

Una tarea no se marca como terminada solo porque el código compile. Debe:
- Cumplir sus criterios de aceptación.
- Integrarse con el comportamiento existente sin duplicaciones ni pérdidas de datos.
- Tener pruebas apropiadas y CI correcta.
- Tener traducciones en español latinoamericano e inglés cuando exponga texto al jugador.
- Ser viable en Android; comprobar en dispositivo las interacciones visuales/táctiles que CI no puede validar.
- Registrar limitaciones y riesgos conocidos.
- Actualizar el documento de sistema y el estado del roadmap.
- Distinguir lo implementado, lo probado por CI y lo aceptado por el propietario.

### 3.6 Investigación con límite útil

La profundidad depende del riesgo:
- **Alta:** arquitectura, persistencia, rendimiento, dependencias difíciles de revertir o decisiones centrales del gameplay. Comparar alternativas y preferir pruebas reproducibles.
- **Media:** reglas que afectan varios sistemas. Investigar las consecuencias relevantes y formular una recomendación.
- **Baja:** ajustes locales y reversibles. Resolverlos sin abrir una investigación paralela.

Toda investigación acaba con una decisión, una prueba pequeña o una pregunta concreta. Si la información deja de cambiar la recomendación, se detiene. No se investiga un sistema futuro completo para justificar una tarea que puede probarse de forma acotada.

---

## 4. Reglas técnicas para no acumular deuda ni rehacer el juego

1. **No crecer el controlador central:** `prototypes/godot_android/scripts/main.gd` concentra escena, minería, menús, ajustes, localización, benchmark y diagnóstico. Los sistemas nuevos de inventario, fabricación, hornos y máquinas deben vivir en scripts/componentes propios, con una interfaz de integración pequeña.
2. **No hacer una reescritura grande:** extraer o refactorizar una parte cuando el hito lo necesite, conservando el comportamiento y añadiendo pruebas.
3. **Separar datos y presentación:** IDs internos, cantidades, reglas de simulación y persistencia no dependen de textos, iconos ni nodos visuales.
4. **Persistencia explícita:** cada sistema que cambie el mundo o el estado del jugador define qué guarda, cómo carga, cómo evoluciona el formato y cómo evita duplicar o perder datos.
5. **Simulación antes que multitud de nodos:** no crear un nodo físico por cada unidad de mineral u objeto si un buffer o estructura de datos puede representar el flujo.
6. **Determinismo:** generación, minería industrial y transferencias se deben poder probar con los mismos datos y producir el mismo resultado.
7. **Localización desde el inicio:** claves nuevas en el CSV cuando se implementen interfaces; no traducir al final ni mezclar texto visible con identificadores.
8. **Pruebas por capas:** lógica aislada, integración Godot/voxel/SQLite, CI Linux, exportación Android ARM64 y validación en dispositivo cuando corresponda.
9. **Evitar dependencias circulares:** ningún objeto, máquina o combustible exige algo que solo se produce después de construirlo u operarlo.
10. **No versionar dependencias ni assets improvisados:** fijar versiones y verificar su integridad; no incorporar iconos, modelos o sonidos provisionales como si fueran finales.

### Arquitectura mínima esperada para los próximos sistemas

La estructura concreta se decidirá al implementar M1, pero la separación funcional será:

- **Catálogo de objetos:** IDs estables, categoría, nombre localizado y parámetros pertinentes.
- **Inventario:** cantidades, apilamiento, capacidad, altas/bajas y serialización.
- **Recolección/minería:** detecta el resultado de la operación y solicita añadir el producto; no implementa UI ni textos.
- **Persistencia:** carga/guarda el estado del jugador y del mundo con reglas consistentes.
- **Interfaz:** presenta los datos y envía acciones; no es la fuente de verdad de las cantidades.

No se construirá un framework genérico para sistemas futuros. Se implementa lo mínimo reutilizable que M1 necesita y se amplía cuando M2/M3 aporten requisitos reales.

---

## 5. Control de versiones, ramas y entregas

- El repositorio GitHub es la fuente de verdad.
- La rama de trabajo actual es `feature/visual-slice-040`; la PR #1 permanece abierta en borrador.
- No modificar `main`, fusionar, cerrar la PR ni cambiarla a “ready for review” sin autorización expresa del propietario.
- Cada cambio debe tener un propósito identificable y un conjunto de archivos coherente.
- Una PR indica objetivo, alcance/no alcance, decisiones relacionadas, pruebas, artefactos y limitaciones.
- Si CI falla, primero identificar si el fallo es de código, entorno, caché o herramienta. No alterar el juego para ocultar un problema de infraestructura.
- No generar APKs por cada cambio documental o ajuste trivial; crear una build cuando el cambio afecte al prototipo o el hito necesite validar una versión integrada.
- Los artefactos CI caducan. Conservar referencias a run, commit, tamaño y hash cuando una APK sea candidata o aceptada.

---

## 6. Cuándo revisar y avanzar

No usar sprints ni calendarios artificiales mientras el trabajo dependa principalmente de un único propietario. La revisión ocurre cuando:
- el hito satisface sus criterios;
- una dependencia externa bloquea el avance;
- aparece evidencia que invalida una decisión;
- el propietario pide cambiar prioridades.

Al cerrar cada hito:
1. Comparar el resultado con sus criterios.
2. Registrar qué quedó aceptado, qué no y por qué.
3. Cerrar la rama/PR correspondiente solo con autorización.
4. Actualizar este documento y el prompt de continuidad.
5. Activar un solo siguiente hito.

---

## 7. Próximo paso concreto

D-073 y los modelos aislados de M1-A/M1-B ya están probados. El próximo trabajo es **M1-C2 — integrar el diario con el guardado real y VoxelTerrain**: guardar primero la operación pendiente mediante `world_state_store.gd`; aplicar después metadata y, si el yacimiento se agota, convertir el voxel en aire; llamar a `save_modified_blocks()` y esperar a que `VoxelSaveCompletionTracker` indique finalización sin aborto; solo entonces confirmar inventario y recogibles en una nueva instantánea. Al cargar, cualquier operación pendiente debe recuperarse antes de permitir otra extracción.

Esta integración no debe conectarse a la minería visible hasta cerrar las reglas de juego que siguen abiertas: coste de reserva por ciclo, cantidad de producto por ciclo, tiempo de ciclo y cantidad de Piedra obtenida de Roca común. No se fijan valores de balance ni se adelanta el Horno de piedra o la Perforadora.

---

## Referencias metodológicas

Estas prácticas se adaptan de referencias establecidas; no se impone Scrum ni una estructura empresarial:
- [Scrum Guide — Increment y Definition of Done](https://scrumguides.org/scrum-guide.html): un incremento debe ser utilizable y cumplir una definición de terminado compartida.
- [Architecture Decision Records](https://github.com/architecture-decision-record/architecture-decision-record): registrar contexto, una decisión concreta, alternativas y consecuencias sin reescribir silenciosamente la historia.
- [GitHub Projects — backlog, tablero y roadmap](https://docs.github.com/en/issues/planning-and-tracking-with-projects/learning-about-projects/about-projects): herramientas posibles para visualizar trabajo vinculado a issues y PRs. Por ahora, este documento Markdown será el único roadmap para no mantener dos tableros desincronizados.


### Avance técnico de M1 (12 de diciembre de 2026)

- **M1-A — estado de yacimiento:** el modelo `mineral_deposit_state.gd` está implementado y probado. Conserva `resource_id`, `remaining` y `cycle_index`; cada ciclo consume la reserva indicada por configuración y el último consume solo el remanente. La equivalencia reserva→objetos sigue abierta.
- **M1-A2 — persistencia base:** la metadata por voxel sobrevive a guardar SQLite incluso cuando el voxel pasa a aire; el almacén auxiliar alterna dos snapshots versionados con SHA-256 y recupera la copia válida ante una truncación. Estas piezas están probadas por separado.
- **M1-B — catálogo e inventario:** IDs estables, catálogo, ranuras/pilas, inserción parcial, retirada atómica y snapshots validados están implementados y probados. El planificador de recompensa separa unidades aceptadas y sobrantes, con IDs deterministas de recogibles.
- **M1-C1 — diario transaccional puro:** `mining_transaction_journal.gd` valida la operación, permite una sola extracción pendiente, devuelve instrucciones de recuperación del voxel y finaliza el inventario/recogible una sola vez. El test demuestra prepare idempotente, bloqueo de operaciones simultáneas, recuperación del estado y ausencia de recompensas duplicadas.
- **CI del HEAD `13abacc5fabbba3c2a2816aba8fc194fcac53b20`:** run [48935906661](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48935906661), Linux y Android ARM64 SUCCESS. Linux completó 22 comprobaciones; Android exportó el APK y verificó la biblioteca nativa.
- **Protección contra bloqueos:** cada comando headless de prueba tiene un límite individual de 60 s y una gracia de terminación de 5 s. Los límites generales de los jobs permanecen como salvaguarda adicional.

**No afirmar como implementado:** la minería actual en `main.gd` todavía elimina bloques sin conceder objetos; el diario aún no está conectado al `VoxelTerrain`, no invoca/espera el guardado asíncrono del terreno, no genera nodos físicos de recogibles y no hay interfaz de inventario visible. El paso siguiente es la integración real una vez definidos los parámetros de extracción que afectan al gameplay.
