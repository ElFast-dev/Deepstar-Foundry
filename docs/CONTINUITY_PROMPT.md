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

**Estado real:** todavía no hay motor gráfico elegido, prototipo jugable ni código fuente de producción. No se han validado el rendimiento ni el terreno voxel en Android. El entregable activo es comparar los motores y crear una prueba técnica temprana. D-054 está registrada y D-055 confirma un método de desarrollo incremental. La documentación y las decisiones no deben describirse como funcionalidades implementadas.

Al iniciar el nuevo chat, consulta primero los seis documentos anteriores en GitHub. Comprueba sus versiones, decisiones y posibles contradicciones. No asumas que el contexto de este prompt sustituye la revisión de los archivos actuales.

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

El proyecto no debe quedar paralizado mientras se resuelven todas las preguntas de diseño. Las preguntas que afecten a la arquitectura se mantienen visibles y se cierran cuando toque construirlas o cuando un prototipo pueda aportar evidencia.

### Entregable activo: motor y primera prueba técnica

- Comparar Godot, Unity y Unreal según el terreno voxel cúbico editable, Android, rendimiento, streaming, persistencia, herramientas y riesgos de dependencias.
- Evaluar Voxel Tools para Godot frente a una solución voxel propia u otra opción viable.
- Probar cámara y movimiento en primera persona, escala del robot de 2 metros y controles táctiles.
- Generar chunks voxel cúbicos, excavar al menos un bloque, actualizar malla/colisión y guardar/cargar la modificación.
- Ejecutar y medir una build en un dispositivo Android real. No afirmar rendimiento satisfactorio sin esa prueba.

### Después de la validación inicial

- Integrar mundo y personaje en una pequeña experiencia jugable.
- Probar extracción manual, inventario y primeras interacciones.
- Incorporar gradualmente la cadena industrial inicial y las reglas logísticas ya aprobadas.
- Continuar cerrando las reglas de puertos, divisores, insertadores, buffers y transporte tridimensional a medida que sean necesarias para integrar la cadena.

Los sistemas completos de supervivencia, combate, multijugador, electricidad, fluidos, vehículos, progresión tecnológica, mapa y objetivos finales siguen formando parte del mapa global de diseño. No deben convertirse en requisitos para empezar el prototipo del personaje y el mundo.

### Tecnología

- Motor pendiente de decisión; la recomendación actual debe surgir de la comparación técnica y la prueba en Android.
- Evaluar Godot 4.7.x estable + Voxel Tools frente a Unity 6.7 LTS + terreno voxel propio; Unreal 5.9 se mantiene como alternativa de comparación, pero tiene riesgos importantes para el objetivo actual.
- No construir un motor propio salvo que las pruebas demuestren que los motores existentes no satisfacen los requisitos esenciales.
- Mantener simulación del mundo y representación gráfica separadas para permitir optimización y futuras vistas.

## 11. ¿Cuándo comienza el desarrollo?

El propietario ha señalado que el proyecto no puede quedar atrapado en una etapa interminable de diseño. La respuesta correcta distingue entre empezar a construir prototipos y comenzar la producción a gran escala.

**El desarrollo técnico debe comenzar ahora con la selección del motor y una prueba de viabilidad.** No hay que esperar a que el diseño completo del videojuego esté terminado.

### Hito 1 — Selección del motor

Comparar las alternativas más viables para Android y voxel cúbico editable. La decisión se basará en evidencia, compatibilidad de plugins y una prueba de exportación; no en popularidad. El candidato recomendado inicialmente es Godot con Voxel Tools, con Unity como alternativa de respaldo que debe considerarse seriamente.

### Hito 2 — Primer prototipo técnico en Android

Demostrar:
- movimiento en primera persona y cámara táctil;
- personaje provisional a escala de 2 metros;
- terreno voxel cúbico dividido en chunks;
- excavación y actualización de geometría/colisión;
- guardado y carga de una modificación;
- streaming básico de regiones;
- mediciones de CPU, GPU, memoria, temperatura y estabilidad en Android.

### Hito 3 — Primer prototipo jugable

Integrar el personaje con un pequeño entorno explorable y recursos extraíbles. Evaluar el control, la escala, la lectura visual, la sensación de movimiento y la diversión. El robot puede comenzar con un modelo provisional; el diseño artístico definitivo puede evolucionar después.

### Hito 4 — Primera experiencia industrial integrada

Añadir fabricación básica, primera fundición y logística de forma que el jugador pueda realizar un ciclo sencillo y automatizar una parte de él. La primera versión jugable se delimitará a partir de lo aprendido y de la visión global, no a partir de una lista arbitraria.

### Hito 5 — Producción incremental

Expandir el mundo, sistemas, recursos y progresión en entregas verificables. Cada etapa debe ser jugable, probarse y no introducir sistemas incompatibles con la visión del juego.

**No existe una fecha de calendario fiable para la publicación**, pero ya no es correcto decir que debemos esperar a terminar todos los diseños. El siguiente paso de desarrollo es la selección técnica del motor y su prototipo. Aún no se ha creado ese prototipo ni se debe afirmar que el juego está programado.

## 12. Primera acción en el nuevo chat

1. Consulta en GitHub `README.md`, `GDD.md`, `DECISIONS.md`, `GAMEPLAY_LOOP.md`, `WORKFLOW.md` y `LOGISTICS_ARCHITECTURE.md`.
2. Verifica D-048 a D-055; D-054 debe reflejar el arbitraje rotativo inteligente y D-055 el desarrollo iterativo.
3. Comprueba que no haya textos que vuelvan a exigir completar todo el diseño antes de construir prototipos.
4. Reconoce como entregable activo la comparación y selección del motor, seguida de la primera prueba técnica para Android.
5. Compara Godot 4.7.x estable con Voxel Tools, Unity 6.7 LTS con solución voxel propia y Unreal 5.9; analiza riesgos y recomienda una ruta.
6. Define una prueba pequeña con criterios de cierre: personaje en primera persona, terreno voxel cúbico editable, chunks, guardado/carga y exportación/ejecución Android.
7. Presenta una recomendación clara al propietario antes de comprometer el motor. Tras su aprobación, crea el proyecto y el prototipo en el repositorio.
8. Mantén la arquitectura logística como trabajo pendiente que se reanudará después de validar la base técnica; no reabras D-048 a D-054.

No vuelvas a explicar desde cero qué es Deepstar Foundry. No vuelvas a preguntar decisiones ya aprobadas. No pidas al propietario que programe. No añadas sistemas secundarios ni investigues indefinidamente cuando una prueba pequeña pueda resolver la incertidumbre.

## REGLA FINAL

El objetivo es construir Deepstar Foundry, no crear documentos indefinidamente.

Diseña el juego completo con coherencia. Comprueba las dependencias. Registra las decisiones. Delimita versiones coherentes. Valida la tecnología. Comienza el prototipo y desarrolla el videojuego real.

El propietario dirige la visión y las decisiones importantes. El asistente ejecuta la investigación, diseño, documentación, arquitectura, programación y pruebas posibles, informando honestamente de lo realizado y de lo que aún no está implementado.
