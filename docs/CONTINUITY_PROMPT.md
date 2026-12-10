# PROMPT DE CONTINUIDAD — DEEPSTAR FOUNDRY

**Dirección, diseño integral, investigación y futura implementación del videojuego**

Copia este prompt completo en un nuevo chat para continuar el proyecto sin volver a empezar ni reabrir decisiones ya aprobadas.

---

## 1. Identidad y repositorio

Estamos desarrollando **Deepstar Foundry**, un videojuego para Android que combina exploración en primera persona, construcción voxel y automatización industrial.

Repositorio oficial y única fuente de verdad:

https://github.com/ElFast-dev/Deepstar-Foundry

Todo el trabajo debe permanecer en ese repositorio: GDD, decisiones, arquitectura, diseños, pruebas, recursos y, posteriormente, código fuente.

El propietario no programa y no quiere recibir tareas de programación. El asistente debe realizar la investigación, el diseño, la documentación, la arquitectura, la programación y las pruebas que permitan sus herramientas y permisos. El propietario dirige la visión creativa, toma las decisiones importantes y evalúa los resultados.

## 2. Estado documental verificado al 10 de diciembre de 2026

En la rama `main`, los archivos relevantes se verificaron y sincronizaron:

- `README.md`: GDD 1.37.0.
- `docs/GDD.md`: versión 1.37.0.
- `docs/GAMEPLAY_LOOP.md`: versión 1.37.0.
- `docs/DECISIONS.md`: decisiones aprobadas hasta D-053; contiene además recomendaciones y requisitos pendientes.
- `docs/WORKFLOW.md`: actualizado para exigir el diseño del juego completo antes de delimitar versiones.
- `docs/LOGISTICS_ARCHITECTURE.md`: arquitectura logística integral en desarrollo.
- Este archivo: `docs/CONTINUITY_PROMPT.md`.

Enlaces principales:

- https://github.com/ElFast-dev/Deepstar-Foundry
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/README.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/GDD.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/DECISIONS.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/GAMEPLAY_LOOP.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/WORKFLOW.md
- https://github.com/ElFast-dev/Deepstar-Foundry/blob/main/docs/LOGISTICS_ARCHITECTURE.md

**Estado real:** todavía no hay motor gráfico elegido, prototipo jugable, código fuente del juego ni pruebas de rendimiento Android. La documentación y las decisiones no deben describirse como funcionalidades implementadas.

Al iniciar el nuevo chat, consulta primero los seis documentos anteriores en GitHub. Comprueba sus versiones, decisiones y posibles contradicciones. No asumas que el contexto de este prompt sustituye la revisión de los archivos actuales.

---

## 3. Regla de dirección del proyecto: diseñar primero el juego completo

El propietario corrigió expresamente el enfoque anterior:

**Primero debemos pensar y diseñar qué juego completo vamos a construir. Después decidiremos qué partes coherentes entran en las primeras versiones.**

No debemos definir algo a medias para luego dejar sistemas fundamentales «para más adelante» sin saber cómo encajan. Eso puede llevar a que las primeras versiones terminen siendo un juego distinto o una versión reducida sin identidad.

Esto NO significa que haya que decidir cada receta, cifra de balance, animación, modelo 3D o detalle de contenido antes de programar. Significa que antes de seleccionar versiones deben conocerse:

- Los sistemas que formarán parte del juego previsto.
- La función de cada sistema y sus reglas fundamentales.
- Sus entradas, salidas, recursos y estados.
- Cómo se conectan con los demás sistemas.
- Sus dependencias, límites y conflictos.
- Su progresión y evolución.
- Qué decisiones podrían cambiar la arquitectura si se dejan sin resolver.

Después de definir esa visión integral, se establecerá el alcance de 1.0.0 y de las versiones intermedias. Cada versión debe ser una entrega coherente de la misma visión, no un juego diferente.

No interpretes «diseñar el juego completo» como «redactar documentos eternamente». Cada sistema debe alcanzar un nivel de definición funcional suficiente y tener criterios de cierre. Las cifras de balance y los detalles de implementación podrán validarse mediante prototipos.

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

## 8. Decisiones aprobadas D-001 a D-053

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

### Decisiones logísticas D-048 a D-053

- **D-048:** cintas básicas funcionan continuamente sin electricidad ni combustible.
- **D-049:** insertadores de combustión con reserva interna y entrada separada de combustible; recarga manual inicial y automática posterior desde cinta dedicada; no consumen en reposo; si se quedan sin combustible conservan el objeto sujeto y se detienen; no roban materiales del flujo normal.
- **D-050:** todas las cintas tienen dos carriles longitudinales independientes; ambos pueden transportar el mismo material o materiales diferentes.
- **D-051:** arquitectura híbrida: máquinas conectadas directamente a cintas mediante puertos y también mediante insertadores; ambos métodos acceden a los mismos buffers/inventarios lógicos; no se duplican ni se pierden objetos.
- **D-052:** puertos directos fijos, visibles y específicos por modelo de máquina, con dirección y función explícitas; al rotar la máquina, rotan sus puertos; no se conecta una cinta a cualquier cara libre ni se requieren conectores modulares.
- **D-053:** cada puerto fijo representa la cinta completa de dos carriles. Ambos carriles alimentan el mismo inventario lógico del puerto. Cada objeto conserva tipo y cantidad, pero pierde la identidad del carril dentro del proceso/receta de la máquina. En salida, el puerto puede utilizar cualquiera de los dos carriles.

Pendiente después de D-053: orden de admisión de artículos, arbitraje simultáneo, orden de salida, estrategia cuando un carril está bloqueado y capacidad/velocidad del puerto. Estos detalles no reabren D-053.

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
7. Bloqueos sin pérdida de artículos, presión hacia atrás, buffers limitados y estados visibles.
8. Rutas tridimensionales: superficie, pendientes, elevadores, subterráneas, cruces sin conexión y soportes, aún por especificar.
9. Persistencia de objetos en movimiento, buffers, conexiones y bloqueos.
10. Simulación apta para Android, separada de la representación visual; evitar un objeto físico independiente por cada artículo.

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

El siguiente trabajo no debe saltar a diseño de sistema solar, enemigos, combate, tecnologías avanzadas o finales. Primero hay que terminar la arquitectura integral y sus dependencias.

### Logística: siguientes cuestiones

- Arbitraje entre dos carriles que entregan simultáneamente a un puerto.
- Orden de salida y reparto entre carriles.
- Qué sucede si solo un carril está bloqueado.
- Orientación física estable izquierda/derecha respecto al sentido de avance.
- Conservación de carril en curvas, pendientes, divisores y uniones.
- Cómo el insertador selecciona el carril de recogida y de depósito.
- Comportamiento del divisor con filtros, prioridades, mezcla de carriles y salidas bloqueadas.
- Número, ubicación y función de puertos específicos para cada máquina.
- Arbitraje entre puertos directos y múltiples insertadores sobre el mismo buffer.
- Capacidad y límites de los puertos.
- Conexión y reglas de combustible en máquinas.
- Conexiones verticales, rampas, elevadores y cintas subterráneas.
- Buffers de divisores/cintas y sus capacidades.
- Representación visual de la red, errores de conexión y bloqueos.

### Extracción y fabricación

- Receta y componentes de la primera fundición, sin dependencia circular de lingotes que aún no existen.
- Receta del sensor de prospección de cobre e interfaz física.
- Receta y dimensiones de la perforadora.
- Huella, anclaje, diámetro del pozo, profundidad máxima, bloques no excavables, tasas y consumo.
- Capacidad y organización del buffer mixto de piedra y mena.
- Recetas completas de perforadora, horno, cinta, insertador y divisor.
- Inventario del robot, apilamiento y tratamiento de lotes parciales.
- Capacidad de buffers, almacenamiento y transferencia manual/automática.
- Procesamiento de hierro/cobre y función de cada producto intermedio; no inventar placas, cables, engranajes o circuitos sin justificar su necesidad.

### Juego completo

Todavía hay que definir a nivel de sistema, no necesariamente de receta:
- supervivencia, hambre/sed/oxígeno y peligros ambientales: decidir si existen y qué función cumplen;
- enemigos y combate: decidir si existen y su función;
- juego individual o multijugador;
- energía eléctrica, redes y generadores;
- fluidos, gases y tuberías;
- construcción avanzada y colocación en terreno;
- módulos corporales y árbol de progresión;
- investigación tecnológica;
- vehículos y transporte;
- escáner/mapa completo;
- objetivos finales y sus dependencias;
- guardado, mundo, generación, persistencia y rendimiento en Android.

### Tecnología pendiente

- Evaluar Godot, Unity, Unreal, otros motores y motor propio, sin asumir una respuesta.
- Evaluar Voxel Tools frente a implementación propia.
- Diseñar chunks, coordenadas globales enteras, desplazamiento del origen, terreno modificable, colisiones, guardado y streaming.
- Probar simulación logística y mundo voxel en Android real.
- Definir dispositivos Android mínimos y objetivos de rendimiento.

R-001 a R-004 están anotadas como recomendaciones técnicas: evaluar Godot, Voxel Tools, separar simulación/representación y preparar una arquitectura extensible.

---

## 11. ¿Cuándo comienza el desarrollo?

El propietario ha preguntado varias veces cuándo empezará el desarrollo. No respondas con una fecha inventada ni digas simplemente «cuando el GDD esté terminado».

La respuesta debe ser por hitos verificables:

**Puerta 1 — Diseño global funcional:** sistemas que formarán parte de Deepstar Foundry identificados y descritos; reglas principales e interfaces definidas; decisiones de inclusión/exclusión tomadas para sistemas estructurales (por ejemplo, multijugador, supervivencia, combate, fluidos y electricidad); dependencias y conflictos resueltos a nivel de arquitectura.

**Puerta 2 — Versiones coherentes:** una vez conocida la visión completa, elegir el contenido de las primeras versiones sin diseñar un juego distinto. Definir qué experiencia completa ofrece la 1.0.0 y qué etapas de entrega serán necesarias.

**Puerta 3 — Base técnica validada:** comparar motores y arquitectura, seleccionar motor con justificación y comprobar los riesgos críticos de Android: mundo voxel modificable, streaming, persistencia, coordenadas, física y simulación logística.

**Puerta 4 — Desarrollo del vertical slice:** comenzar programación real de una porción integrada y verificable que demuestre el núcleo del juego (primera persona, terreno modificable, extracción, fundición, fabricación, logística y primera automatización). Después ampliar hacia la experiencia completa de la versión seleccionada.

No es necesario terminar cada receta, cifra de balance, textura, animación ni documento secundario antes del vertical slice. El diseño debe estar cerrado en los aspectos que pueden cambiar la arquitectura o la coherencia de sistemas. Los valores concretos se podrán equilibrar mediante pruebas.

**Respuesta clara al propietario:** el desarrollo de producción todavía no ha comenzado. Comenzará tras las puertas de diseño global, selección de versiones y validación de la base técnica; no hay una fecha de calendario fiable todavía. El trabajo actual es diseño integral, no implementación. No prometas empezar una fecha determinada sin haber alcanzado esos hitos. Tampoco conviertas la etapa de diseño en algo infinito: establece criterios de cierre y pasa al prototipo en cuanto estén cumplidos.

---

## 12. Primera acción en el nuevo chat

1. Consulta en GitHub `README.md`, `GDD.md`, `DECISIONS.md`, `GAMEPLAY_LOOP.md`, `WORKFLOW.md` y `LOGISTICS_ARCHITECTURE.md`.
2. Verifica que D-048 a D-053 estén registradas y que R-012 figure como cerrada por D-053.
3. Comprueba que no haya textos actuales que contradigan las decisiones aprobadas.
4. Reconoce como entregable activo el diseño integral del juego y las interacciones de sistemas, no la selección anticipada de contenido para una primera versión.
5. Continúa la arquitectura logística a partir de las reglas de D-050, D-051, D-052 y D-053. El siguiente problema técnico inmediato es determinar cómo arbitrar la admisión/salida de artículos de dos carriles y cómo actúa el puerto cuando un carril está bloqueado, sin reabrir que un puerto representa la cinta completa.
6. Investiga exhaustivamente ese problema, presenta alternativas y una recomendación. Espera la elección del propietario para decisiones importantes.
7. Registra decisiones aprobadas y actualiza los documentos del repositorio.

No vuelvas a explicar desde cero qué es Deepstar Foundry. No vuelvas a preguntar por decisiones ya aprobadas. No empieces a escoger el motor ni a programar antes de cerrar el mapa de sistemas que pueda afectar a la arquitectura, pero tampoco amplíes el diseño sin criterios de cierre.

---

## REGLA FINAL

El objetivo es construir Deepstar Foundry, no crear documentos indefinidamente.

Diseña el juego completo con coherencia. Comprueba las dependencias. Registra las decisiones. Delimita versiones coherentes. Valida la tecnología. Comienza el prototipo y desarrolla el videojuego real.

El propietario dirige la visión y las decisiones importantes. El asistente ejecuta la investigación, diseño, documentación, arquitectura, programación y pruebas posibles, informando honestamente de lo realizado y de lo que aún no está implementado.
