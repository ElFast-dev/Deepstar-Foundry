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

En la rama `main`, los archivos relevantes se verificaron y sincronizaron:

- `README.md`: GDD 1.45.0.
- `docs/GDD.md`: versión 1.45.0.
- `docs/GAMEPLAY_LOOP.md`: versión 1.37.0.
- `docs/DECISIONS.md`: decisiones aprobadas hasta D-059; contiene además recomendaciones y requisitos pendientes.
- `docs/WORKFLOW.md`: desarrollo incremental; prototipos tempranos y un único entregable activo.
- `docs/LOGISTICS_ARCHITECTURE.md`: arquitectura logística y reglas aprobadas D-048 a D-054.
- `docs/ENGINE_EVALUATION.md`: motor elegido para el prototipo, riesgos y criterios técnicos.
- `docs/PROTOTYPE_TESTING.md`: pruebas físicas 0.1.0–0.3.1 y artefactos/criterios de 0.3.2 y 0.3.3.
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

**Estado real:** D-056 aprueba Godot 4.7.2-stable oficial + Voxel Tools 1.7 GDExtension (`v1.7x`) como base del prototipo; Unity 6.7 LTS + URP queda como respaldo. El propietario probó físicamente 0.1.0–0.3.1. La 0.3.2 añade respuesta táctil inmediata y cinco modos AA; la 0.3.3 añade un laboratorio automático de benchmark con 15 combinaciones + 2 controles, cinco capturas, JSON/CSV y ZIP exportable. CI Linux y Android ARM64 pasaron en run 48751485250; artefacto 16503333407; la prueba física del laboratorio queda pendiente.

Al iniciar el nuevo chat, consulta primero README, GDD, DECISIONS, GAMEPLAY_LOOP, WORKFLOW, LOGISTICS_ARCHITECTURE, ENGINE_EVALUATION, ANDROID_CONTROLS_AND_DEBUG y PROTOTYPE_TESTING en GitHub. Comprueba sus versiones, decisiones y posibles contradicciones. No asumas que el contexto de este prompt sustituye la revisión de los archivos actuales.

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

El protagonista es un robot humanoide modular de 2 metros de altura.

- No utiliza picos ni hachas convencionales.
- Sus extremidades cambian automáticamente al realizar tareas compatibles.
- Empieza con un módulo básico de picar/minería y un módulo básico de tala.
- El módulo inicial de picar puede extraer hierro, cobre, carbón y piedra.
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

## 8. Decisiones aprobadas D-001 a D-059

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
- **D-024:** robot humanoide de 2 metros.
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
- insertador de combustión como único modelo inicial de insertador.

Las cintas sin energía ya están aprobadas (D-048), y el combustible de insertadores está aprobado (D-049), pero R-007 sigue pendiente de integración en la arquitectura logística completa. No la declares una decisión completa hasta resolver las dependencias e interacciones.

---

## 10. Preguntas y trabajo pendiente

El proyecto no debe paralizarse mientras se resuelven todas las preguntas de diseño. Las cuestiones de arquitectura se mantienen visibles y se cierran cuando toque construirlas o cuando un prototipo pueda aportar evidencia.

### Entregable activo: prueba física del laboratorio automático de la APK 0.3.3

CI Linux y exportación ARM64 de 0.3.3 están aprobados (run 48751485250; artefacto 16503333407). El siguiente hito es actualizar la app paralela 0.3.2 a la APK 0.3.3 en el Samsung SM-A035M y ejecutar el laboratorio automático:

- Pulsar una sola vez **INICIAR PRUEBA AUTOMÁTICA**; no se deben cambiar manualmente escala ni AA.
- Confirmar las 17 muestras: 15 combinaciones + 2 controles, con cinco capturas comparables al 85 %.
- Exportar `Deepstar_Benchmark_*.zip` mediante el selector nativo a Descargas y adjuntarlo al chat.
- Comprobar JSON/CSV, dispositivo, configuraciones, FPS, p95/p99, VRAM, muestras de física y avisos de deriva.
- Confirmar que el juego restaura la escala y el AA originales y que personaje/cámara vuelven a responder.
- Verificar que el mundo voxel y SQLite no se modificaron.
- Confirmar que el botón de copiar resumen al portapapeles funciona.
- Tocar un bloque del mundo 3D inicia la minería; no limitar la selección a la antigua zona derecha.
- Arrastrar el mismo dedo gira la cámara y permite cambiar de bloque sin soltar ni cancelar el contacto de minería.
- Cada bloque conserva su propio avance durante cinco segundos; volver dentro del plazo lo reanuda, incluso después de soltar temporalmente.
- Pasados más de cinco segundos sin trabajarlo, ese bloque reinicia su avance.
- La rotura actualiza la colisión y SQLite conserva el cambio al cerrar/reabrir.
- El joystick provisional, salto, panel DBG, copiar/guardar informe y estabilidad siguen funcionando.
- Comparar escalas de resolución 3D 100 %, 85 % y 70 % en una escena equivalente, registrando FPS y sensación visual. La interfaz 2D debe seguir nítida.

Instalación: 0.3.3 mantiene `org.deepstarfoundry.prototype.touchdebug031` y la misma firma estable que la app 0.3.2; debe actualizar esa aplicación. No desinstalar 0.3.2, 0.3.1, 0.3.0 ni la original 0.1.0.

Guía, hash, dispositivo y criterios completos: `docs/PROTOTYPE_TESTING.md`. Diseño técnico: `docs/ANDROID_CONTROLS_AND_DEBUG.md`.

### Después de validar 0.3.3 físicamente

- Analizar las métricas y capturas del benchmark 0.3.3; determinar qué escala/AA ofrece mejor equilibrio en SM-A035M y repetir si aparece una deriva superior al 10 %.
- Mantener el benchmark reutilizable cuando se añadan máquinas, vetas y contenido.
- Rediseñar progresivamente el joystick; su aspecto actual es provisional y el propietario ya indicó que todavía no es el diseño definitivo.
- Validar streaming y persistencia con sesiones más largas.
- Probar coordenadas globales enteras, origen desplazable y regiones alejadas.
- Integrar progresivamente recogida, extracción manual e inventario.
- Añadir la primera cadena industrial y sus reglas logísticas aprobadas cuando la base del mundo/personaje sea estable.

Los sistemas completos de supervivencia, combate, multijugador, electricidad, fluidos, vehículos, progresión tecnológica, mapa y objetivos finales siguen en el mapa global. No son requisitos para validar los controles y la minería de esta APK.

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

### Hito 5 — Selección por contorno, minería persistente y laboratorio de pruebas

**APK 0.3.0 y 0.3.1 validadas físicamente:** minería, selección bajo el dedo, arrastre y controles confirmados. **APK 0.3.2:** refresco táctil inmediato y cinco modos AA implementados; su prueba física no se ha comunicado. **APK 0.3.3:** laboratorio automático de benchmarks con 15 combinaciones + 2 controles, cinco capturas, JSON/CSV y ZIP exportable. CI Linux y Android ARM64 superada; prueba física pendiente.

### Hito 6 — Mundo y primera cadena industrial

Después de validar controles y minería se ampliarán generación geológica, regiones, vetas y persistencia; luego fabricación, fundición, perforadora y logística integrada.

### Hito 7 — Producción incremental

Ampliar el juego mediante entregas jugables verificables. Cambiar de motor o integración voxel solo ante bloqueos reproducibles que justifiquen el coste.

**Estado honesto:** 0.3.1 pasó CI y prueba física. Sus tres capturas muestran 56–59 FPS, pero no identifican la escala en pantalla y no son un benchmark controlado. La APK 0.3.3 pasó CI Linux y Android ARM64 (run 48751485250; artefacto 16503333407); el laboratorio aún requiere prueba física.

## 12. Primera acción en el nuevo chat

1. Consulta README, GDD, DECISIONS, WORKFLOW, ENGINE_EVALUATION, ANDROID_CONTROLS_AND_DEBUG y PROTOTYPE_TESTING en GitHub.
2. Comprueba D-054 a D-059 y las propuestas R-013/R-014: minería continua, selección táctil, respuesta inmediata del contorno, comparación AA y laboratorio automático.
3. Reconoce que la APK 0.3.3 pasó CI Linux y Android ARM64; artefacto: https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48751485250/artifacts/16503333407.
4. El siguiente entregable es ejecutar el laboratorio de la APK 0.3.3 en el Samsung SM-A035M, exportar el ZIP a Descargas y compartirlo. Comprobar 17 muestras, cinco capturas, restauración de ajustes y que el mundo SQLite no cambia.
5. Comparar las escalas 3D 100/85/70 % con el mismo lugar/ángulo y registrar FPS, frame time y percepción visual. No afirmar que una escala mejora rendimiento hasta medirlo.
6. Mantener instalada la aplicación original 0.1.0 y la app de pruebas 0.3.0. La instalación paralela que comenzó como 0.3.1 y ahora está en 0.3.2 se actualiza a 0.3.3 con el mismo ID `org.deepstarfoundry.prototype.touchdebug031` y firma estable; no desinstalarla ni borrar sus datos.
7. Tras completar esta validación, continuar ampliando la experiencia jugable, el mundo y la primera cadena industrial, sin convertir la documentación en bloqueo.
8. Informar siempre qué está probado en CI y qué está probado físicamente; no confundir ambos.

## 13. Estado de la iteración Android, minería y diagnóstico (11 de diciembre de 2026, Panamá)

### Pruebas físicas comunicadas por el propietario

**APK 0.1.0:** instalación/arranque, terreno, colisiones, controles básicos, excavación, guardado/persistencia y estabilidad inicial aprobados.

**APK 0.2.0:** joystick visible (funcional, pero provisional), cámara fluida, minería mantenida, salto, panel DBG, copiar/guardar informe y estabilidad confirmados.

**APK 0.3.0:** minería mantenida, cambio de objetivo sin levantar el dedo, progreso por voxel con retención de cinco segundos, colisión, persistencia SQLite, salto, DBG, informe JSON y estabilidad confirmados.

**APK 0.3.1:** selección bajo el dedo y arrastre confirmados; joystick, salto, DBG, guardado y minería sin regresiones. El propietario considera que respuesta del contorno y suavizado pueden mejorarse. Los tres informes confirman MSAA 2× activo; las capturas todavía muestran escalonado residual.

**APK 0.3.2:** implementó refresco táctil inmediato y selector de MSAA 2×/4×, SMAA, FXAA y desactivado. No se ha registrado una prueba física separada de esta versión.

### APK 0.3.3 — laboratorio automático de benchmark

CI Linux y Android ARM64 superada en el run **48751485250**. Artefacto: [APK 0.3.3](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48751485250/artifacts/16503333407).

- Versión `0.3.3`, versionCode `6`.
- Package ID `org.deepstarfoundry.prototype.touchdebug031`; actualiza la app de prueba 0.3.2 con la misma firma estable.
- Nombre visible: `Deepstar Foundry — Prueba 0.3.3`.
- Artefacto ID `16503333407`, ZIP de 31.609.051 bytes.
- Creado el 11 de diciembre de 2026 a las 04:11:09 y expira el 25 de diciembre de 2026 a las 04:11:07, hora de Panamá.

El DBG añade **INICIAR PRUEBA AUTOMÁTICA**, **EXPORTAR ZIP A DESCARGAS** y **COPIAR RESUMEN PARA EL CHAT**. El laboratorio ejecuta 15 combinaciones (3 escalas 3D × 5 métodos AA) en orden aleatorio registrado, con una referencia 85 % + MSAA 2× antes y después. Cada configuración tiene 2 s de estabilización y 5 s de medición. Congela personaje/cámara, oculta el HUD y no modifica terreno ni SQLite. Captura cinco imágenes comparables a escala 85 %. El paquete ZIP contiene `results.json`, `results.csv`, `captures/` con cinco JPG y `README.txt`.

Las métricas incluyen FPS calculados por frames/duración monotónica, FPS mínimo por intervalos aproximados de un segundo, distribución de frame time (media, mediana, p95, p99 y máximo), tiempo de física, draw calls, objetos renderizados, memoria gráfica y memoria estática disponible. No informa tiempo GPU dedicado, temperatura física ni RAM total si la plataforma no las expone.

**CI:** la suite Linux validó carga de escena, DBG, matriz de 15 configuraciones, semilla reproducible, estadísticas, CSV, empaquetado ZIP y persistencia voxel/SQLite. El job Android exportó ARM64 y verificó la biblioteca nativa Voxel Tools. La prueba real en el teléfono sigue pendiente.

### Siguiente prueba física — APK 0.3.3

1. Actualizar la app de prueba 0.3.2 con la 0.3.3. No desinstalar ninguna aplicación.
2. Abrir el mundo en una zona representativa, esperar a que se estabilice y dejar el teléfono quieto.
3. Abrir DBG y pulsar **INICIAR PRUEBA AUTOMÁTICA**. No hay que cambiar manualmente resolución ni AA. Duración nominal de unos 2 minutos más capturas/ZIP; se puede cancelar, pero el resultado quedará marcado como parcial.
4. Al terminar, elegir Descargas en el selector nativo y guardar el ZIP.
5. Adjuntar el ZIP al chat. Alternativamente, usar COPIAR RESUMEN PARA EL CHAT, aunque el resumen no incluye capturas.
6. Revisar que hay 17 filas de resultados (15 configuraciones + 2 controles), cinco capturas JPG, preferencias originales restauradas y mundo/SQLite intacto.

**No desinstalar:** la 0.3.3 actualiza `org.deepstarfoundry.prototype.touchdebug031`, que es la app paralela de prueba. Mantener instaladas la original 0.1.0 y las apps históricas 0.3.0/0.3.1; no borrar sus datos.

### Historial de validación gráfica 0.3.1

Las tres capturas compartidas mostraron 56–59 FPS, tiempos HUD de 30,4–32,4 ms, VRAM de 57,9–66,1 MiB y memoria estática de app cercana a 49,5 MiB. Los informes JSON registraron escalas 100/85/70 % con 54/60/59 FPS, pero las capturas no mostraban la escala activa; no vincularlas como si el emparejamiento estuviera confirmado. Los tiempos de frame y FPS provienen de ventanas de medida distintas y no son recíprocos exactos.

## REGLA FINAL

El objetivo es construir Deepstar Foundry, no crear documentos indefinidamente.

Diseña el juego completo con coherencia. Comprueba las dependencias. Registra las decisiones. Delimita versiones coherentes. Valida la tecnología. Comienza el prototipo y desarrolla el videojuego real.

El propietario dirige la visión y las decisiones importantes. El asistente ejecuta la investigación, diseño, documentación, arquitectura, programación y pruebas posibles, informando honestamente de lo realizado y de lo que aún no está implementado.

### Historial de validación 0.3.0 y corrección 0.3.1

El propietario confirmó físicamente en 0.3.0 joystick, cámara, minería mantenida, cambio de objetivo sin levantar, progreso por voxel con retención de cinco segundos, expiración, colisión, persistencia SQLite, salto, DBG, copia/guardado JSON y estabilidad sin calentamiento excesivo. El contorno, sin embargo, se dibujaba desde el centro de la cámara, mientras que el requisito real es seleccionar en la coordenada de toque. Se registró D-058.

Las muestras 3D de 0.3.0 fueron 60 FPS al 70 %, 56 al 85 % y 40 al 100 %; posiciones y orientaciones variaron, así que no se deben presentar como benchmark controlado. Hubo dientes de sierra en las tres escalas.

La APK 0.3.1 cambia el raycast a la coordenada táctil, actualiza el punto durante arrastre, conserva la rotación de cámara y contacto de minería, y activa MSAA 2×. La CI completa pasó en run 48722868112; artefacto ID 16490852901. Usa un package ID paralelo para preservar los datos de 0.3.0 y una firma estable de depuración para futuras actualizaciones. Esta firma no es de producción.
