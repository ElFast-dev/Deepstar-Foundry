# Registro de decisiones — Deepstar Foundry

Este documento distingue decisiones confirmadas, recomendaciones pendientes y preguntas abiertas. Una recomendación del equipo no se convierte en decisión aprobada hasta que el propietario la acepta.

## Decisiones confirmadas

| ID | Decisión | Estado |
|---|---|---|
| D-001 | El nombre elegido para el proyecto es **Deepstar Foundry**. | Confirmada por el propietario; comprobación legal de marca pendiente antes de comercializar. |
| D-002 | La plataforma de lanzamiento será Android. | Confirmada. |
| D-003 | La experiencia principal será en primera persona. | Confirmada. |
| D-004 | El juego combinará exploración y construcción voxel con automatización industrial. | Confirmada como concepto; reglas concretas pendientes. |
| D-005 | El jugador podrá construir un escáner conectado a un mapa estratégico. | Confirmada. |
| D-006 | Las funciones del escáner se desbloquearán progresivamente: desde revelar información hasta llegar a gestión y construcción/control remoto. | Confirmada como dirección de diseño; etapas y reglas pendientes. |
| D-007 | El terreno jugable del planeta no necesita ser esférico, pero el planeta se verá esférico desde el espacio. | Confirmada como requisito conceptual; implementación pendiente. |
| D-008 | La versión 1.0.0 tendrá dos rutas finales: enviar recursos a Madre o rechazar el encargo, llegar al núcleo del planeta y construir una máquina para extraer su energía. | Confirmada; especificada por D-026. |
| D-009 | Los dos finales serán independientes y se podrá continuar jugando después de completar uno o ambos. | Confirmada. |
| D-010 | El sistema solar y los planetas adicionales son una ampliación futura, no un requisito de la versión 1.0.0. | Confirmada como prioridad de alcance. |
| D-011 | El desarrollo y la documentación se mantendrán en el repositorio GitHub Deepstar-Foundry. | Confirmada. |
| D-012 | El GDD formará parte del repositorio desde su inicio. | Confirmada. |
| D-013 | El propietario no quiere trabajar con código; el asistente se encarga del trabajo técnico dentro de las herramientas y permisos disponibles. | Confirmada como forma de colaboración. |
| D-014 | No se deben abrir trabajos secundarios por ideas nuevas antes de cerrar el entregable activo. | Confirmada. |
| D-015 | Las decisiones importantes se tomarán mediante opciones investigadas y comparadas; el asistente recomendará una y el propietario elegirá. | Confirmada. |
| D-016 | La progresión de Deepstar Foundry será híbrida: la exploración aporta descubrimientos y la industria permite analizarlos, procesarlos y convertirlos en nuevas capacidades. | Confirmada por el propietario; 10 de diciembre de 2026. |
| D-018 | La distribución y extracción de minerales seguirá un modelo combinado: minerales físicos en bloques y vetas voxel, extracción manual y explotación mediante maquinaria industrial. | Confirmada por el propietario; 10 de diciembre de 2026. |
| D-017 | Cada bloque completo del terreno voxel representa 1 × 1 × 1 metro (1 m³). Los objetos industriales y elementos construibles pueden tener geometría y dimensiones submétricas; esto no subdivide automáticamente el terreno. | Confirmada por el propietario; 10 de diciembre de 2026. |

| D-019 | Las vetas voxel contienen reservas agregadas grandes; al extraer manualmente un bloque mineral se obtiene una o varias unidades de mineral, mientras que las máquinas extraen recursos de la veta a una tasa de producción. La unidad de masa o presentación de las reservas (unidades abstractas, kg o toneladas) sigue pendiente. | Confirmada como aclaración del modelo combinado por el propietario; 10 de diciembre de 2026. |

| D-020 | La minería industrial excava físicamente el terreno voxel por etapas, agrupando modificaciones para evitar actualizaciones costosas por cada fragmento individual. | Confirmada por el propietario; 10 de diciembre de 2026. El rendimiento debe validarse con prototipos en Android. |

| D-021 | Cada bloque mineral tiene una reserva interna; la extracción manual se realiza por ciclos/lotes y las máquinas extraen continuamente a una tasa superior. Cuando la reserva llega a cero, el bloque desaparece y deja un espacio excavado. El bloque agotado no reaparece ni regenera su reserva; el cambio debe persistir al guardar/cargar y al descargar/recargar regiones. | Confirmada por el propietario; 10 de diciembre de 2026. Los valores de reserva y tasas quedan pendientes de balance. |
| D-022 | Las máquinas tienen un buffer interno de salida y transfieren recursos automáticamente al conectar un sistema logístico compatible. Si el buffer se llena porque no existe salida o está bloqueada, la máquina se detiene y comunica el motivo. | Confirmada por el propietario. |
| D-023 | Los recursos extraídos manualmente entran directamente al inventario si hay espacio. Si no hay espacio, quedan como objetos sueltos en el mundo y se recogen automáticamente cuando el robot se acerca y tiene espacio disponible. | Confirmada por el propietario. El manejo de lotes parcialmente compatibles con el espacio restante queda por concretar. |
| D-024 | El protagonista es un robot humanoide de 2 metros de altura. | Confirmada por el propietario. |
| D-025 | El trasfondo presenta a Madre, una IA que controla únicamente un planeta en una galaxia muy lejana y envía robots humanoides llamados sus Hijos a distintas galaxias para reunir y enviar recursos. En la galaxia de la partida, el protagonista es el único Hijo. El juego no está centrado en la historia; el lore aporta contexto y el inicio incluye una cinemática de aterrizaje de cápsula, salida del robot y entrega del control. | Confirmada por el propietario. |
| D-026 | La ruta final A consiste en enviar recursos a Madre; la ruta B consiste en rechazar el envío, alcanzar el núcleo del planeta y construir una máquina para extraer su energía. En una expansión futura, la tecnología de cohetes podrá usarse para viajar a otros planetas del mismo sistema solar. | Confirmada como dirección de diseño por el propietario. El mecanismo de envío intergaláctico y el viaje planetario se definirán más adelante. |

| D-027 | El procesamiento de minerales comienza con procesos básicos y añade etapas especializadas a medida que el jugador descubre materiales y tecnologías. | Confirmada por el propietario; 10 de diciembre de 2026. Los procesos concretos quedan pendientes de diseño. |
| D-028 | El robot humanoide está formado por módulos corporales modificables y no utiliza picos ni hachas como herramientas convencionales. Sus manos tienen forma humanoide por defecto; al instalar un módulo de taladro, una mano se transforma automáticamente en taladro pequeño cuando el jugador inicia la minería de hierro y vuelve automáticamente a su forma normal al terminar. | Confirmada por el propietario; 10 de diciembre de 2026. Tipos de módulos, partes compatibles y otras tareas compatibles quedan pendientes; la gestión e instalación se especifican en D-029. |

| D-029 | La instalación, retirada y cambio de módulos corporales se realiza desde un menú accesible en cualquier lugar, siempre que el módulo correspondiente esté en el inventario. No se requiere una estación física. Una vez instalado, el módulo se despliega automáticamente al realizar una tarea compatible. | Confirmada por el propietario; 10 de diciembre de 2026. |

| D-030 | Al terminar la cinemática inicial y tomar el control, el robot ya tiene instalado un módulo básico de taladro en una mano y puede minar hierro desde el inicio; no necesita encontrar, fabricar ni instalar previamente su primera herramienta minera. | Confirmada por el propietario. |

| D-031 | La primera fundición y la etapa industrial inicial funcionan con combustible; la electricidad, los generadores y las redes eléctricas se desbloquean más adelante como progresión tecnológica. | Confirmada por el propietario; 10 de diciembre de 2026. Los combustibles concretos y el sistema energético completo quedan pendientes. |
| D-032 | Al inicio de la partida el robot tiene dos módulos básicos instalados: uno de taladro para picar/minar y otro de tala para cortar árboles. Las extremidades compatibles se transforman automáticamente al realizar cada tarea. | Confirmada por el propietario; 10 de diciembre de 2026. La asignación izquierda/derecha, el diseño exacto del módulo de tala y sus mejoras quedan pendientes. |

| D-033 | La madera será el combustible disponible al inicio. Otros combustibles, como el carbón, se descubrirán más adelante mediante exploración y minería; sus depósitos ya existen en el mundo desde su generación y no aparecen al desbloquear una tecnología. | Confirmada por el propietario; precisada por D-038. |
| D-034 | La madera cruda puede introducirse directamente en la primera fundición. Más adelante se desbloquearán procesos y máquinas para convertir madera en combustibles preparados, que deberán aportar una ventaja industrial tangible. | Confirmada por el propietario. Recetas, máquinas y beneficio exacto quedan pendientes. |
| D-035 | Opción C aprobada: el robot fabrica componentes básicos desde su menú con materiales de su inventario; las máquinas se encargan de la fabricación avanzada, continua y a gran escala. No se requiere una estación física obligatoria para las primeras recetas. | Confirmada por el propietario. Catálogo, límites, tiempos y primer componente quedan pendientes. |

| D-036 | Los dos metales principales del planeta inicial y de la progresión industrial serán hierro y cobre. El hierro será la base mecánica/estructural; el cobre será la base conductora/electrónica. Sus usos exactos y las recetas se definirán a partir de la arquitectura completa de recursos. | Confirmada por el propietario. |
| D-037 | Se elige el catálogo equilibrado de recursos (opción B): hierro, cobre, madera y piedra como base; carbón, caliza y agua como primera expansión industrial; cuarzo/sílice y azufre como recursos intermedios; hidrocarburos/petróleo, bauxita/aluminio, níquel y otros materiales especiales como candidatos avanzados. Cada recurso debe tener una función y no todos son obligatorios para 1.0.0. | Confirmada por el propietario. |
| D-038 | Los depósitos minerales y recursos del planeta forman parte de la distribución geológica desde la generación del mundo. No aparecen al desbloquear tecnologías. Pueden estar expuestos, enterrados, lejos o en capas profundas. El progreso permite conocerlos, localizarlos, alcanzarlos o procesarlos, no crear vetas nuevas. La generación de regiones bajo demanda debe ser determinista a partir de las reglas y semilla del mundo. | Confirmada por el propietario al aclarar que las vetas no deben aparecer mágicamente durante la progresión. |
| D-039 | El módulo básico de picar permite desde el comienzo extraer mena de hierro, mena de cobre, carbón y piedra común. No necesita una mejora para estos cuatro recursos. Los minerales avanzados y depósitos especiales quedan fuera de esta capacidad hasta que se diseñen módulos o procesos compatibles. La madera se obtiene mediante el módulo de tala. | Confirmada por el propietario. |
  
| D-040 | El cobre tendrá dos usos tempranos antes de la red eléctrica: sensores/sistemas de percepción del escáner y componentes electrónicos internos para fabricar o mejorar módulos del robot. Más adelante esta rama crece hacia cableado, circuitos, motores y redes eléctricas. | Confirmada por el propietario. Los componentes y recetas específicas quedan pendientes. |
| D-041 | El mundo es finito, con un límite horizontal a unos 30.000.000 de bloques del centro. El origen es (0,0,0); X positivo este y negativo oeste; Y es altura; Z positivo sur y negativo norte. El nivel del mar es Y=63. El jugador comienza dentro de un radio de 1.000 bloques del origen. | Confirmada por el propietario. La forma circular de la frontera se concreta en D-042; los límites verticales siguen pendientes. El radio de inicio se interpreta provisionalmente como horizontal en X/Z, con Y ajustada al terreno. |
| D-042 | La frontera horizontal del mundo es circular, centrada en el origen X=0, Z=0, con un radio aproximado de 30.000.000 de bloques medido en el plano X/Z. La altura Y no interviene en el cálculo de la distancia horizontal; los límites verticales son independientes. | Confirmada por el propietario (opción B). |
| D-043 | La primera máquina de extracción automatizada será una **perforadora minera de combustión** (opción A): máquina fija alimentada inicialmente con madera, sin conexión eléctrica obligatoria, que excava físicamente el terreno por etapas y deposita el mineral extraído en un buffer interno. Puede trabajar sin una red logística conectada; al llenarse su buffer se detiene y comunica el bloqueo. | Confirmada por el propietario; 10 de diciembre de 2026. La receta de construcción, diámetro/huella del pozo, alcance, capacidad, consumo y tasa de extracción siguen pendientes de especificación y balance. |
| D-044 | La primera perforadora minera automatizada será de **perforación vertical descendente**: se instala sobre la vertical de una zona geológica objetivo y excava hacia abajo. La veta puede estar enterrada bajo roca normal; no necesita estar completamente expuesta en la superficie. | Confirmada por el propietario; 10 de diciembre de 2026. El área de perforación, el sistema de anclaje/colocación y la profundidad máxima siguen pendientes. |
| D-045 | La primera perforadora vertical también puede perforar roca común/estéril para alcanzar depósitos enterrados. La roca común extraída produce piedra; cuando la perforadora alcanza bloques de mena, produce el mineral correspondiente. Ambas salidas se guardan en el buffer interno, sin exigir logística conectada. | Confirmada por el propietario (opción B); 10 de diciembre de 2026. La capacidad y organización del buffer mixto, el tratamiento de bloques no excavables y la profundidad máxima siguen pendientes. |
| D-046 | Los depósitos minerales del planeta serán cuerpos geológicos voxel tridimensionales clasificados en pequeños, medianos y grandes según su reserva total recuperable (suma de las reservas de sus bloques mineralizados). El tamaño del afloramiento visible es una pista independiente y no determina por sí solo la reserva subterránea. La generación aplicará un gradiente radial probabilístico desde la posición de aparición: al aumentar la distancia, aumenta la reserva total esperada y la probabilidad de depósitos grandes, pero no se garantiza que cada depósito individual sea mayor que el anterior. La zona inicial debe contener recursos suficientes para iniciar la industria. La frecuencia de depósitos, el volumen del cuerpo y la reserva por bloque se gestionan como parámetros distintos; todos los depósitos se determinan desde la generación mediante semilla y coordenadas, nunca aparecen por progreso. | Confirmada por el propietario; 10 de diciembre de 2026. Los umbrales numéricos de tamaño, curvas de distancia, variación por región/profundidad y densidad de mena quedan pendientes de balance y especificación técnica. |
| D-047 | Se aprueba el descubrimiento geológico híbrido y progresivo propuesto en R-006: desde el inicio, el jugador puede interpretar indicios geológicos visibles; un primer sensor de prospección que utiliza componentes electrónicos basados en cobre indica la dirección o zona probable y la intensidad aproximada de una anomalía, sin revelar coordenadas exactas, profundidad ni reserva. La señal es una pista, no una garantía de que la veta esté justo en su centro. Las mejoras posteriores del escáner podrán aportar información más precisa y representarla en el mapa. Toda señal debe derivarse de la geología que ya existe desde la generación del mundo (D-038 y D-046). | Confirmada por el propietario; opción C; 10 de diciembre de 2026. Quedan pendientes el diseño físico, la receta, el alcance, la interfaz, la resolución y la progresión exacta de las mejoras. |
| D-048 | Las cintas transportadoras básicas funcionarán continuamente sin consumir electricidad ni combustible. Por tanto, podrán transportar objetos desde la primera etapa industrial sin que el jugador construya una red eléctrica ni abastezca combustible a las cintas. Su velocidad, capacidad, coste de fabricación y posibles versiones mejoradas quedan pendientes. | Confirmada por el propietario; opción A; 10 de diciembre de 2026. | 
| D-049 | Cada insertador de combustión tendrá una reserva interna de combustible y una entrada de combustible independiente del flujo normal de objetos. Al principio el jugador podrá cargarlo manualmente desde su inventario; más adelante podrá abastecerse automáticamente mediante otro insertador que introduzca combustible desde una cinta dedicada. No consumirá combustible mientras esté inactivo. Si se agota durante el trabajo, se detendrá, mostrará un aviso y conservará el objeto que tenga sujeto, sin destruirlo ni soltarlo. No robará combustible del flujo normal de objetos como comportamiento predeterminado. | Confirmada por el propietario; opción C; 10 de diciembre de 2026. Capacidad de reserva, combustibles aceptados, consumo por movimiento, forma física de la entrada y reglas de conexión quedan pendientes de balance y especificación. |
| D-050 | Todas las cintas transportadoras de Deepstar Foundry tendrán **dos carriles longitudinales independientes**. Cada carril podrá transportar artículos del mismo tipo o de tipos distintos, lo que permite transportar flujos separados o materiales mezclados por una misma cinta. La red logística, los divisores y los insertadores deberán diseñarse teniendo en cuenta ambos carriles. Esta decisión no fija todavía la capacidad, velocidad, espaciado, posición física izquierda/derecha, reglas de cambio de carril en curvas, criterios de colocación de insertadores ni el comportamiento interno de cada configuración de divisor. | Confirmada por el propietario; opción B; 10 de diciembre de 2026. Los detalles de implementación y balance quedan pendientes. |
| D-051 | El sistema logístico utilizará una **arquitectura híbrida** para conectar máquinas y cintas. Las máquinas tendrán puertos físicos y lógicos explícitos de entrada y salida para conexión directa de cintas; también podrán recibir y entregar objetos mediante insertadores cuando la posición y el acceso físico lo permitan. Ambos métodos accederán a los mismos buffers/inventarios lógicos de la máquina, no a inventarios paralelos. Las transferencias deberán respetar tipo de artículo, capacidad disponible y estado de la máquina, sin duplicar ni perder objetos. Los puertos directos son una vía de transporte de alto caudal; los insertadores conservan flexibilidad para transferencias selectivas, entre cintas, máquinas y almacenamientos. | Confirmada por el propietario; opción C; 10 de diciembre de 2026. Geometría y número de puertos, compatibilidad de conexiones, arbitraje de transferencias simultáneas, límites de caudal y reglas de colocación siguen pendientes de especificación. |
| D-052 | Los puertos de conexión directa de cada máquina serán **fijos y específicos para ese modelo de máquina**. Cada puerto tendrá una posición, una dirección y una función logística definidas por el diseño de la máquina; no se podrá conectar una cinta a cualquier cara libre por defecto ni habrá que fabricar conectores modulares para habilitarlo. Al rotar la máquina, las posiciones y orientaciones de sus puertos rotarán con ella. Los puertos serán visibles y las cintas deberán encajar en el puerto compatible correspondiente. Los insertadores podrán seguir accediendo a los buffers por zonas de transferencia propias, cuando exista acceso físico, sin exigir que haya un puerto directo en esa cara. | Confirmada por el propietario; opción A; 10 de diciembre de 2026. El número de puertos por máquina, sus ubicaciones exactas, el ancho/capacidad de cada conexión y las dimensiones/tolerancias de encaje siguen pendientes. La relación entre los dos carriles y cada puerto queda resuelta por D-053. |
| D-053 | Cada puerto fijo de cinta de una máquina (D-052) representa **la cinta completa de dos carriles** (D-050). Ambos carriles pueden transferir artículos al mismo inventario lógico del puerto; cada artículo conserva su tipo y cantidad, pero la identidad del carril no continúa dentro del proceso/receta de la máquina. En salida, el puerto puede utilizar los dos carriles para transportar los productos disponibles. | Confirmada por el propietario; opción A; 10 de diciembre de 2026. Las políticas exactas de admisión, arbitraje, orden de salida y comportamiento ante un carril bloqueado se especificarán en la implementación del transporte. |
| D-054 | Los puertos de máquina aplicarán **arbitraje rotativo inteligente (*round-robin*)** entre los dos carriles de la cinta conectada, tanto al admitir artículos como al entregar productos. Si ambos carriles pueden transferir, las oportunidades se alternan de forma justa; si uno está vacío o bloqueado, se omite temporalmente y se utiliza el otro; si ninguno puede transferir, el puerto se detiene sin pérdida ni duplicación. El arbitraje será determinista y su estado se conservará al guardar/cargar. Cuando el puerto pueda transferir varios artículos en un intervalo, no se impondrá artificialmente un límite de uno por intervalo. | Confirmada por el propietario; opción C; 10 de diciembre de 2026. El caudal máximo y la duración/agrupación de intervalos quedan pendientes de balance y especificación. |
| D-055 | Deepstar Foundry se desarrollará de forma incremental e iterativa: se mantendrá una visión global suficiente para preservar la identidad y las dependencias del juego, pero no será necesario diseñar exhaustivamente todos los sistemas antes de comenzar a crear prototipos. La selección del motor, las pruebas técnicas tempranas y las primeras partes jugables deberán comenzar pronto. Las incertidumbres relevantes se resolverán mediante prototipos acotados, pruebas en Android y evaluación del propietario; cada hito deberá producir un resultado jugable o técnicamente verificable. | Dirección confirmada por el propietario; 10 de diciembre de 2026. |

## Protocolo de decisiones compartidas

Para cada decisión importante, el asistente presentará el problema, las alternativas viables, sus ventajas y desventajas, los riesgos y su recomendación justificada. El propietario conservará la elección final. Los detalles técnicos pequeños, reversibles y de bajo riesgo podrán resolverse autónomamente.

La investigación será profunda cuando el impacto lo justifique, pero se limitará a la decisión activa para evitar desviaciones. Normalmente se tratará una decisión principal por turno. Las decisiones aceptadas se registrarán aquí y se reflejarán en el GDD cuando afecten al diseño.

## Recomendaciones, propuestas y requisitos pendientes de integración

| ID | Recomendación | Motivo |
|---|---|---|
| R-001 | Evaluar Godot como motor principal antes de decidir un motor propio desde cero. | Reducir el coste de infraestructura sin renunciar a sistemas propios y capacidad de modificación. |
| R-002 | Prototipar Voxel Tools y compararlo con una implementación voxel propia. | Validar edición del terreno, rendimiento, guardado y compatibilidad Android antes de adoptar una dependencia. |
| R-003 | Separar simulación del mundo y representación gráfica. | Mantener coherencia entre primera persona y mapa y permitir optimización. |
| R-004 | Preparar la arquitectura para mundos/regiones adicionales sin desarrollar el sistema solar antes de 1.0.0. | Mantener opciones futuras sin ampliar el alcance activo. |
| R-007 | Incorporar desde el inicio del juego un catálogo de fabricación manual compuesto por la perforadora minera de combustión (el jugador podrá fabricar varias según sus recursos), el horno de piedra, la cinta transportadora básica y el insertador de combustión como único modelo inicial de insertador. Este último tendrá dirección fija, tomará objetos por detrás y los colocará delante, transfiriéndolos entre cintas, máquinas y almacenamientos; será el modelo más lento y utilizará combustible. Las recetas estarán disponibles desde el comienzo, aunque su fabricación dependerá de reunir los ingredientes. Las cintas básicas sin consumo energético quedan resueltas por D-048. La integración de la cadena y la clasificación de salidas mixtas siguen pendientes; el sistema de combustible del insertador se desarrolla en R-008. | Propuesta del propietario presentada el 10 de diciembre de 2026; integración global pendiente de cerrar y aprobar. |
| R-008 | Reserva interna y entrada independiente de combustible para insertadores de combustión; recarga manual inicial y abastecimiento automático posterior desde una cinta dedicada. | **Aprobada y convertida en D-049** el 10 de diciembre de 2026. |
| R-009 | Incorporar un **divisor de cintas** como dispositivo logístico capaz de dividir una cinta en dos salidas, combinar dos cintas en una y repartir el flujo equitativamente en relación 1:1. Debe contemplar filtros de materiales y prioridades de entrada y salida. La geometría de puertos, la interacción entre filtro y prioridad, el comportamiento ante salidas bloqueadas, las reglas de carriles y el rendimiento deben definirse dentro de la arquitectura logística completa. | Requisito funcional aportado por el propietario el 10 de diciembre de 2026; integración y reglas detalladas pendientes. No determina todavía la versión en la que se implementará. |
| R-010 | Definir el número de carriles longitudinales de las cintas. | **Aprobada y convertida en D-050:** dos carriles independientes por cinta, el 10 de diciembre de 2026. Los detalles de funcionamiento siguen en especificación. |
| R-011 | Definir la geometría de los puertos directos de las máquinas bajo D-051: puertos fijos por máquina (A), conexión en cualquier lado compatible (B) o conectores modulares (C). | **Aprobada y convertida en D-052:** puertos fijos y específicos por modelo de máquina, con dirección y función explícitas, visibles y con encaje compatible. El 10 de diciembre de 2026. La geometría numérica sigue pendiente. |
| R-012 | Definir cómo se conecta una cinta de dos carriles (D-050) a los puertos fijos de máquinas (D-052). | **Aprobada y convertida en D-053:** cada puerto representa la cinta completa; ambos carriles transfieren al mismo inventario lógico, conservando tipo y cantidad del artículo pero no su identidad de carril dentro de la máquina. Confirmada el 10 de diciembre de 2026. |



## Preguntas abiertas

- ¿Habrá enemigos, combate o peligros ambientales?
- ¿Habrá necesidades de supervivencia?
- ¿Será individual o tendrá multijugador?
- ¿Cómo funcionarán en detalle la generación, el almacenamiento y la distribución de electricidad, los combustibles avanzados, los fluidos y la logística vertical?
- ¿Qué libertad tendrá la colocación de máquinas y cintas?
- ¿Qué reglas de colocación, colisión y ajuste a cuadrícula deben tener los objetos y máquinas submétricos?
- ¿Qué partes del cuerpo admitirán módulos, qué tipos existirán y cómo se mejorarán?
- ¿Qué sucede si el jugador intenta realizar una tarea para la que no tiene instalado un módulo compatible?
- ¿Qué minerales avanzados y tareas especializadas requerirán módulos adicionales o mejoras?
- ¿Qué otros tipos de módulos corporales existirán y qué partes podrán equiparlos?
- ¿Cuál será el nombre y diseño físico definitivo del módulo de tala?
- ¿Qué estilo visual y sonoro tendrá?
- ¿Qué dispositivos Android serán el mínimo objetivo?
- ¿Qué nombre, estructura y reglas tendrá cada ruta tecnológica?
- ¿Qué tecnología permitirá enviar recursos a Madre desde otra galaxia?
- ¿Cómo se divide un lote minado cuando solo cabe una parte en el inventario?
- ¿Qué recetas, máquinas y ventajas concretas tendrán los combustibles procesados que se desbloquean después de la etapa inicial?
- ¿Cuáles de los recursos avanzados candidatos de D-037 se incluirán finalmente en la versión 1.0.0 y qué función justifica cada uno?
- ¿Qué recursos avanzados, depósitos especiales o materiales requerirán módulos de picar adicionales o mejoras especializadas?
- ¿Qué componentes básicos podrá fabricar manualmente el robot una vez definida la base de recursos y sus funciones?


- ¿Qué valores de reserva inicial, unidades de presentación y tasas de extracción tendrá cada bloque, herramienta y máquina?
- ¿Cómo se representará visualmente el desgaste y agotamiento de los bloques minerales?
- ¿Qué área o diámetro de terreno abarcará la perforadora vertical D-044 y cómo se representa el borde del pozo?
- ¿Cómo se conectarán desde el principio la perforadora, las cintas, los insertadores y los hornos de piedra en una cadena industrial mínima?
- ¿Qué velocidad, capacidad y coste de fabricación tendrá la cinta transportadora básica aprobada en D-048?
- ¿Qué capacidad tendrá la reserva interna de los insertadores y qué combustibles aceptarán en cada etapa?
- ¿Qué consumo de combustible tendrá cada movimiento y qué velocidad de trabajo tendrá el insertador básico?
- ¿Qué forma física e interfaz tendrá la entrada independiente de combustible y cómo se conectará al sistema de abastecimiento?
- ¿Cómo se separarán la piedra de cobertura y las distintas menas cuando salgan mezcladas del buffer de la perforadora usando insertadores, divisores, filtros u otros elementos de la logística completa?
- ¿Qué geometría y número de entradas/salidas tendrá el divisor y cómo se conectará físicamente a las cintas?
- ¿Cuántos puertos directos necesitará cada máquina y en qué caras/posiciones estarán ubicados?
- ¿Qué geometría, posición y número de puertos tendrá cada familia de máquinas y almacenes?
- ¿Qué reglas de arbitraje se aplicarán cuando un puerto directo y uno o varios insertadores intenten leer o escribir el mismo buffer?
- ¿Qué caudal máximo permitirán los puertos directos y cómo se relacionará con la velocidad de cinta y con los insertadores?
- ¿Cuándo se permitirá que una máquina use simultáneamente puertos directos e insertadores y cómo se evitarán conflictos físicos entre ambos?
- ¿Cómo se combinarán los modos de reparto 1:1, prioridad de salida y filtrado sin crear órdenes contradictorias?
- ¿Qué ocurrirá con los objetos si la salida asignada por un filtro está bloqueada: esperar, detener el flujo o disponer de una ruta de desbordamiento?
- ¿Cómo se conservarán o reorganizarán los carriles de una cinta al dividir, unir o filtrar materiales?
- ¿Qué capacidad de procesamiento tendrá un divisor respecto a las velocidades de las cintas y cómo se evitarán cuellos de botella?
- ¿Qué umbrales numéricos de reserva total definirán las vetas pequeñas, medianas y grandes?
- ¿Qué intensidad tendrá el gradiente de riqueza por distancia y cómo variará por tipo de mineral?
- ¿Cómo variarán la forma, densidad de mena, profundidad y frecuencia de depósitos entre regiones geológicas?
- ¿Cómo debe organizarse el buffer para almacenar piedra de sobrecarga y distintos minerales sin que un material secundario bloquee injustamente la extracción?
- ¿Qué indicios geológicos visuales concretos distinguirán regiones y posibles zonas mineralizadas sin revelar directamente la ubicación de cada veta?
- ¿Qué diseño físico, alcance, interfaz y precisión tendrá el primer sensor de prospección aprobado en D-047, y cómo mejorará con las siguientes etapas del escáner?
- ¿Qué alcance, huella de trabajo, capacidad de buffer, consumo de madera y tasa de extracción tendrá la primera perforadora?

## Nota de planificación y desarrollo incremental

La visión global y las dependencias principales de los sistemas deben conocerse antes de fijar el alcance de las versiones, pero esto **no bloquea la creación temprana de prototipos**. No es necesario definir cada regla, receta o cifra antes de construir y probar. La selección del motor y la validación técnica del mundo voxel, el personaje y Android deben comenzar pronto. Las decisiones de detalle se podrán cerrar con evidencia obtenida en prototipos y builds jugables. Las versiones posteriores deberán ampliar una experiencia coherente, no posponer indefinidamente el comienzo del desarrollo.

## Cómo modificar este registro

Añadir una decisión con:
1. Un identificador nuevo.
2. La decisión en lenguaje claro.
3. Quién la aprobó y cuándo.
4. Su impacto en el GDD o en el plan.
5. Las alternativas descartadas, cuando sea útil.

No sobrescribir silenciosamente una decisión anterior. Si cambia, registrar el nuevo acuerdo y explicar el motivo.
