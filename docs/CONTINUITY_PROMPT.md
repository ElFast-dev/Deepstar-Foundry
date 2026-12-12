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

## 2. Estado documental y técnico verificado al 11 de diciembre de 2026 (hora de Panamá)

**Rama de trabajo de este estado:** `feature/visual-slice-040`. No asumir que estos cambios ya están integrados en `main`; comprobar la rama y el estado de la PR antes de continuar.

Archivos principales verificados en esta rama:

- `README.md`: GDD 1.66.0.
- `docs/GDD.md`: versión 1.66.0.
- `docs/GAMEPLAY_LOOP.md`: versión 1.40.0; las descripciones operativas nuevas usan Yacimiento mineral según D-071 y los nombres de recursos de D-070. Las secciones históricas conservan sus términos anteriores cuando documentan alternativas y decisiones pasadas.
- `docs/DECISIONS.md`: decisiones confirmadas hasta D-072; D-072 establece calidad antes que cantidad; R-021 recibió una evaluación técnica preliminar y sigue pendiente de aprobación.
- `docs/WORKFLOW.md`: incorpora D-072 al criterio de entregables, al control del alcance y a la distinción entre prototipos provisionales y rebanadas representativas con calidad objetivo.
- `docs/RESOURCE_AND_MATERIAL_CATALOG.md`: catálogo de trabajo para R-021, con evaluación técnica preliminar de siete familias funcionales, prioridad de recursos, cadenas de cemento/sílice/aluminio/níquel, comprobación de dependencias del primer ciclo y evaluación D-072 de componentes mínimos para Horno de piedra y Perforadora minera de combustión. Placa de hierro, Engranaje y Circuito electrónico siguen siendo candidatos; no hay recetas ni cantidades aprobadas.
- `docs/TERMINOLOGY_AND_LOCALIZATION.md`: glosario bilingüe con catorce nombres canónicos aprobados por D-068, D-069 y D-070; R-019 se aprobó en nomenclatura con D-070 y D-071: Mineral de hierro / Iron ore, Mineral de cobre / Copper ore, Carbón / Coal, Roca común / Common rock, Piedra / Stone y Madera / Wood. Las claves existentes `BLOCK_STONE_NAME` y `ORE_COAL_NAME` muestran Roca común y Carbón; las 118 claves y sus IDs se mantienen. D-071 aprueba «Yacimiento mineral / Mineral deposit» como nombre visible general (con «depósito mineral» como sinónimo técnico/histórico), «veta» para una morfología alargada, «manto de carbón» para capas tabulares, «afloramiento» para la parte expuesta, «indicio geológico» para pistas superficiales y «anomalía de prospección» para la señal indirecta del escáner. D-046 usa «depósito mineral» como término general; D-019, D-038 y D-047 y textos explicativos anteriores usan «veta» de forma amplia. La anomalía no confirma por sí sola un yacimiento ni debe revelar coordenadas, profundidad o reserva con el primer sensor. D-071 aprueba «Contenido restante / Remaining contents» como etiqueta UI del contador por bloque, dejando «reserva interna» como término técnico. D-071 aprueba esta convención y no cambia las decisiones históricas.
- `docs/ASSET_PRODUCTION_PIPELINE.md`: flujo profesional de producción de assets.
- `docs/FIRST_MINING_DRILL_PROPOSAL.md`: propuesta de la primera perforadora; el reparto rotativo de cuatro columnas está confirmado por D-066.
- `docs/GAMEPLAY_LOOP.md`: ciclo de juego y progresión; revisar su versión actual al iniciar.
- `docs/WORKFLOW.md`: desarrollo incremental; primera rebanada visual jugable como entregable activo.
- `docs/LOGISTICS_ARCHITECTURE.md`: arquitectura logística y reglas aprobadas D-048 a D-054.
- `docs/ENGINE_EVALUATION.md`: motor elegido para el prototipo, riesgos y criterios técnicos.
- `docs/PROTOTYPE_TESTING.md`: validaciones físicas 0.1.0–0.3.7, CI 0.4.0 bilingüe y prueba física 0.4.0 pendiente.
- `docs/ART_DIRECTION.md`: guía aprobada de dirección voxel industrial estilizada D-063.
- `docs/ANDROID_CONTROLS_AND_DEBUG.md`: esquema de controles, perfiles de minería y límites del informe técnico.
- `prototypes/godot_android/`: proyecto Godot inicial y scripts del prototipo.
- Este archivo: `docs/CONTINUITY_PROMPT.md`.

Enlaces principales:

- https://github.com/ElFast-dev/Deepstar-Foundry
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/README.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/GDD.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/DECISIONS.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/GAMEPLAY_LOOP.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/WORKFLOW.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/LOGISTICS_ARCHITECTURE.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/ENGINE_EVALUATION.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/PROTOTYPE_TESTING.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/ART_DIRECTION.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/TERMINOLOGY_AND_LOCALIZATION.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/ASSET_PRODUCTION_PIPELINE.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/feature/visual-slice-040/docs/FIRST_MINING_DRILL_PROPOSAL.md

**Estado real:** D-056 mantiene Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (`v1.7x`) como base del prototipo; Unity 6.7 LTS + URP queda como respaldo. La APK 0.3.7 fue aceptada físicamente por el propietario el 11 de diciembre de 2026. D-062 fija el robot en 1,85 m; D-063 aprueba la dirección voxel industrial estilizada; D-064 y D-065 establecen la cuadrícula universal de 1 m y rotación en pasos de 90°; D-066 confirma extracción rotativa en cuatro columnas; D-067 define español latinoamericano e inglés; D-068 aprueba Módulo de minería / Mining module, Perforadora minera de combustión / Combustion mining drill y Horno de piedra / Stone furnace; D-069 aprueba Cinta transportadora / Conveyor belt, Insertador / Inserter, Divisor de cintas / Conveyor splitter, Carril / Lane e Insertador a combustión / Burner inserter. D-070 aprueba Mineral de hierro, Mineral de cobre, Carbón, Roca común, Piedra y Madera; D-071 aprueba Yacimiento mineral, Veta, Manto de carbón, Afloramiento, Indicio geológico, Anomalía de prospección y Contenido restante. D-072 establece la prioridad de calidad sobre cantidad para todo el contenido y sistemas del juego. Las etiquetas de Roca común y Carbón están en el CSV y CI las verifica. R-021 recibió una evaluación técnica preliminar que refina familias funcionales, prioridades de recursos, rutas minerales y nombres candidatos; también verifica el primer ciclo para evitar prerequisitos circulares. Sigue pendiente de aprobación y no añade materiales, máquinas ni recetas. D-072 exige que cada candidato aporte valor distintivo y alcance el estándar de calidad antes de ampliar el catálogo. La evaluación inicial de componentes recomienda no convertir cada pieza visible en un ítem y mantener reducida la lista de candidatos hasta verificar usos compartidos. La rama `feature/visual-slice-040` contiene la primera rebanada visual 0.4.0 y una base de localización de 118 claves. GitHub Actions run `48904108942` pasó CI Linux y Android ARM64 con el CSV y las pruebas actualizadas por D-070; artefacto [APK 0.4.0 bilingüe más reciente](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48904108942/artifacts/16585885532), ID `16585885532`, 31.664.681 bytes, creado el 11 de diciembre de 2026 a las 19:14:50 y caduca el 25 de diciembre de 2026 a las 19:14:48, hora de Panamá. La prueba física en Samsung SM-A035M sigue pendiente. PR #1 permanece abierta en borrador y `main` sigue intacta.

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

## 8. Decisiones aprobadas D-001 a D-071

No reabras estas decisiones salvo que aparezca una razón técnica o creativa importante, explicando por qué debe revisarse.

### Fundacionales D-001 a D-042

- **D-001:** nombre Deepstar Foundry.
- **D-002:** plataforma de lanzamiento Android.
- **D-003:** cámara principal en primera persona.
- **D-004:** combinación de exploración, construcción voxel y automatización industrial.
- **D-005:** escáner conectado a un mapa estratégico del mismo mundo.
- **D-006:** capacidades del escáner progresivas.
- **D-007:** planeta visualmente esférico desde el espacio, sin exigir mundo jugable esférico.
- **D-008:** objetivo final de enviar recursos a Madre.
- **D-009:** objetivo de Madre y objetivo del núcleo independientes; se puede continuar después.
- **D-010:** otros planetas del sistema solar como expansión futura.
- **D-011:** desarrollo y documentación en GitHub.
- **D-012:** GDD dentro del repositorio.
- **D-013:** el asistente se encarga del trabajo técnico que pueda ejecutar; el propietario no programa.
- **D-014:** un único entregable principal activo y sin desviaciones.
- **D-015:** decisiones importantes compartidas.
- **D-016:** progresión híbrida entre exploración e industria.
- **D-017:** bloque completo de terreno = 1 m³.
- **D-018:** minería combinada de bloques voxel y vetas industriales.
- **D-020:** excavación industrial física por etapas.
- **D-021:** reserva interna por bloque; al agotarse desaparece permanentemente.
- **D-022:** máquinas con buffer interno y salida logística cuando exista conexión compatible; se detienen con buffer lleno.
- **D-023:** recogida manual va al inventario si cabe; si no, los recursos quedan en el mundo y se recogen al acercarse cuando exista espacio.
- **D-024:** decisión histórica de 2 m, sustituida por D-062: robot humanoide de 1,85 m.
- **D-025:** lore de Madre y sus Hijos; no es un juego centrado en historia.
- **D-026:** dos objetivos finales independientes.
- **D-027:** procesamiento progresivo.
- **D-028:** cuerpo modular y transformación automática de extremidades.
- **D-029:** cambios de módulos desde menú en cualquier lugar con módulos disponibles.
- **D-030:** módulo básico de picar/minería al inicio.
- **D-031:** combustible primero, electricidad después.
- **D-032:** dos módulos iniciales: picar y tala.
- **D-033:** madera como combustible inicial.
- **D-034:** madera cruda directamente en la primera fundición; no requiere procesarse antes.
- **D-035:** fabricación básica desde el robot; producción avanzada y continua en máquinas.
- **D-036:** hierro y cobre como metales principales.
- **D-037:** catálogo de recursos organizado según la opción B aprobada.
- **D-038:** los recursos existen desde la generación del mundo y no aparecen por desbloqueos.
- **D-039:** el módulo inicial extrae hierro, cobre, carbón y piedra.
- **D-040:** cobre utilizado tempranamente en el escáner/sensores y electrónica de módulos.
- **D-041:** aparición en un radio horizontal de 1.000 bloques alrededor del origen; detalles verticales pendientes.
- **D-042:** frontera horizontal circular de radio aproximado de 30 millones de bloques.

### Decisiones industriales y geológicas D-043 a D-047

- **D-043:** primera máquina automática de extracción = perforadora minera de combustión, alimentada inicialmente con madera, sin electricidad obligatoria, excava físicamente y almacena mineral en buffer.
- **D-044:** perforación vertical descendente sobre la vertical de una zona geológica objetivo; la veta puede estar enterrada.
- **D-045:** puede atravesar roca común/estéril para alcanzar depósitos enterrados; la roca extraída produce piedra y los bloques de mena producen su mineral.
- **D-046:** depósitos pequeños/medianos/grandes por reserva total, afloramiento independiente y gradiente probabilístico de riqueza por distancia.
- **D-047:** prospección híbrida con indicios físicos y sensor de cobre que indica anomalías sin revelar posición/profundidad/reserva exactas.

### Decisiones logísticas D-048 a D-054

- **D-048:** cintas básicas funcionan continuamente sin electricidad ni combustible.
- **D-049:** insertadores de combustión con reserva interna y entrada separada de combustible; recarga manual inicial y automática posterior desde cinta dedicada; no consumen en reposo; si se quedan sin combustible conservan el objeto sujeto y se detienen; no roban materiales del flujo normal.
- **D-050:** todas las cintas tienen dos carriles longitudinales independientes; ambos pueden transportar el mismo material o materiales diferentes.
- **D-051:** arquitectura híbrida: máquinas conectadas directamente a cintas mediante puertos y también mediante insertadores; ambos métodos acceden a los mismos buffers/inventarios lógicos; no se duplican ni se pierden objetos.
- **D-052:** puertos directos fijos, visibles y específicos por modelo de máquina, con dirección y función explícitas; al rotar la máquina, rotan sus puertos; no se conecta una cinta a cualquier cara libre ni se requieren conectores modulares.
- **D-053:** cada puerto fijo representa la cinta completa de dos carriles. Ambos carriles alimentan el mismo inventario lógico del puerto. Cada objeto conserva tipo y cantidad, pero pierde la identidad del carril dentro del proceso/receta de la máquina. En salida, el puerto puede utilizar cualquiera de los dos carriles.
- **D-054:** arbitraje rotativo inteligente (*round-robin*) de los dos carriles, tanto al admitir como al entregar artículos. Si ambos pueden transferir, se alternan oportunidades de forma justa; si uno está vacío o bloqueado, se omite temporalmente; si ninguno puede transferir, se detiene sin pérdidas ni duplicados. El estado del arbitraje es determinista y se conserva al guardar/cargar.
- **D-055:** desarrollo incremental; la visión global guía el juego, pero no es necesario diseñar exhaustivamente todos los sistemas antes de prototipar. Los hitos deben producir resultados jugables o técnicamente verificables y probarse en Android.
- **D-056:** Godot 4.7.2-stable oficial + Voxel Tools 1.7 GDExtension (`v1.7x`) es la base aprobada del primer prototipo Android ARM64; Unity 6.7 LTS + URP queda como alternativa de respaldo. La selección para prototipo está condicionada a pruebas, no es irreversible para producción.
- **D-057:** minería táctil mantenida, sin botón MINAR ni barra; cada voxel conserva el progreso cinco segundos. El mismo dedo arrastra la cámara y cambia de bloque sin interrumpir la minería.
- **D-058:** el bloque se selecciona en la coordenada real donde toca el dedo, no desde el centro de cámara. El contorno sigue esa posición durante el arrastre; HUD y joystick conservan prioridad. MSAA 2× se añade para suavizar aristas 3D.
- **D-059:** laboratorio de benchmark integrado en DBG: 15 combinaciones de escala 3D/AA en orden aleatorio, dos controles 85 % + MSAA 2× antes/después, bloqueo de personaje/cámara, sin modificar SQLite, cinco capturas AA a 85 %, JSON/CSV/ZIP exportable por SAF; sin afirmar medidas de GPU/temperatura que no estén disponibles.

Pendiente después de D-054: caudal y capacidad de los puertos, agrupación temporal de transferencias y competencia entre puertos directos e insertadores. D-054 no reabre D-053.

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

El proyecto no debe paralizarse mientras se resuelven todas las preguntas de diseño. Las cuestiones de arquitectura se mantienen visibles y se cierran cuando toque construirlas o cuando un prototipo pueda aportar evidencia.

### Entregable activo: primera rebanada visual jugable

La dirección visual ya fue elegida por el propietario y está registrada en D-063: **voxel industrial estilizado**, con terreno voxel claramente reconocible y elementos construidos de formas más elaboradas, limpias y robustas. Se incorpora una influencia de ciencia ficción industrial moderada, sin perseguir el semi-realismo completo.

La guía de trabajo es **docs/ART_DIRECTION.md**. La hoja de ocho vistas del robot aportada por el propietario sigue siendo una referencia conceptual, no un modelo definitivo. La paleta amarilla/naranja, grafito, grises y azul/cian es provisional.

El protagonista mide **1,85 m** (D-062); el terreno conserva bloques de 1 × 1 × 1 m. La primera escena debe comprobar conjuntamente terreno, roca/mineral, vegetación, robot, módulos de taladro/tala y un objeto industrial sencillo. La escena inicial será pequeña, aproximadamente 16 × 16 m, y se evaluará en el SM-A035M.

#### Criterios de aceptación

- Terreno voxel legible, excavable y con bloques de 1 m³.
- Robot de 1,85 m con silueta industrial clara y módulos iniciales comprensibles.
- Contraste coherente entre mundo natural y tecnología construida.
- Lectura correcta de rocas/recursos y vegetación en la pantalla del teléfono.
- Revisión de materiales, luces, efectos y rendimiento con geometría representativa. El 70 % + MSAA 2× permanece como referencia, no como ajuste definitivo.

No se debe producir un planeta completo ni una colección grande de assets antes de comprobar esta primera rebanada.

### Tecnología aprobada

- Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension `v1.7x` (D-056).
- Unity 6.7 LTS + URP como alternativa de respaldo.
- GDScript inicial, generación voxel por CPU y renderizador Mobile.
- No actualizar dependencias automáticamente ni usar builds de desarrollo sin prueba de regresión.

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

Dirección visual aprobada en D-063. Crear la primera rebanada jugable con una pequeña región de superficie y el robot humanoide de 1,85 m, manteniendo minería/controles táctiles y módulos preinstalados de taladro y tala. Empezar con greybox y assets iterables; validar coherencia visual y rendimiento antes de ampliar el contenido.

### Hito 8 — Primera cadena industrial

Integrar gradualmente la perforadora, horno de piedra, cintas y el Insertador a combustión inicial, respetando las decisiones logísticas aprobadas.

### Hito 9 — Producción incremental

Ampliar el juego mediante entregas jugables verificables. Cambiar de motor o integración voxel solo ante bloqueos reproducibles que justifiquen el coste.


**Estado honesto:** la APK 0.3.6 fue validada físicamente en el SM-A035M y el propietario confirmó que la APK 0.3.7 está bien el 11 de diciembre de 2026; la validación física de la barra fija se considera cerrada.

## 12. Primera acción en el nuevo chat

1. Consulta README, GDD 1.60.0, DECISIONS hasta D-069, TERMINOLOGY_AND_LOCALIZATION, FIRST_MINING_DRILL_PROPOSAL, ASSET_PRODUCTION_PIPELINE, LOGISTICS_ARCHITECTURE, GAMEPLAY_LOOP, WORKFLOW, ART_DIRECTION y PROTOTYPE_TESTING.
2. No repitas la prueba física de APK 0.3.7: ya fue aceptada por el propietario.
3. La rebanada visual 0.4.0 y la base bilingüe inicial ya están implementadas y pasaron CI Linux/Android ARM64 en run 48904108942; no presentarlas como probadas físicamente.
4. Próximo paso: instalar la APK 0.4.0 más reciente (run 48904108942) como actualización sobre 0.3.7 en Samsung SM-A035M, sin borrar datos; comprobar cambio de idioma, reinicio, guardado, legibilidad y controles a 1600×720.
5. Mantén los límites documentados: robot/árbol/máquina son placeholders y la cobertura de localización es parcial; no afirmar que todos los sistemas futuros están traducidos.
6. Mantén PR #1 en borrador hasta recibir validación física. No fusionar a `main` sin autorización.
7. Distingue siempre qué está validado por CI y qué se ha probado físicamente.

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

### Próximo entregable: primera rebanada visual del planeta y robot humanoide

Construir una primera región de superficie reconocible, con voxel de terreno 1×1×1 m, y el primer robot humanoide de 1,85 m siguiendo la dirección visual aprobada en D-063. Comenzar con un greybox pequeño; mantener módulos preinstalados de taladro/tala y despliegue automático de extremidades. No abarcar todavía múltiples biomas, sistema solar, todo el subsuelo, inventario/drops completos o fábrica avanzada.

Usar 70 % + MSAA 2× como referencia inicial de rendimiento, sin bloquear el ajuste ni fijar preset final. Repetir benchmark solo cuando la geometría y carga visual cambien de forma sustancial.