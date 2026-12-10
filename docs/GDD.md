# Deepstar Foundry — Game Design Document

> **Versión:** 1.11.0  
> **Estado:** Documento fundacional en desarrollo  
> **Plataforma de lanzamiento:** Android  
> **Nombre del proyecto:** Deepstar Foundry  
> **Última actualización:** 10 de diciembre de 2026

## 1. Visión del juego

**Deepstar Foundry** es un juego de exploración, construcción voxel y automatización industrial en primera persona. El jugador comienza explorando y trabajando manualmente en un mundo tridimensional modificable; descubre recursos, construye instalaciones, investiga tecnologías y desarrolla una infraestructura industrial cada vez más compleja.

Una tecnología construida por el propio jugador —el **escáner**— abre progresivamente una segunda forma de interactuar con el mismo mundo: un mapa con perspectiva estratégica que evoluciona desde la observación hasta la gestión y, finalmente, la construcción y el control remoto de instalaciones.

La experiencia se inspira en la libertad de exploración y construcción de Minecraft y en la profundidad logística e industrial de Factorio, pero debe desarrollar reglas, identidad, progresión y soluciones propias. Estas referencias describen aspiraciones de diseño; no son especificaciones para copiar sistemas o contenido.

## 2. Fantasía y experiencia del jugador

El jugador controla a un robot humanoide de dos metros de altura, enviado a un planeta para explorar, extraer recursos y desarrollar una infraestructura industrial. Comienza trabajando de forma manual y puede convertirse progresivamente en el ingeniero que diseña, conecta y administra una enorme fábrica.

La experiencia debe combinar:
- La cercanía e inmersión de recorrer el mundo en primera persona.
- La satisfacción de modificar el terreno y construir en él.
- La planificación espacial y logística de una fábrica.
- La progresión mediante descubrimientos, investigación y nuevas capacidades.
- La posibilidad de seguir jugando después de completar los objetivos finales.

### 2.1 Lore y premisa del universo

En una galaxia muy lejana a la galaxia donde transcurre la partida existe un planeta controlado únicamente por una inteligencia artificial llamada **Madre**. Madre envió robots humanoides —a quienes considera sus **Hijos**— a distintas galaxias con el objetivo de conseguir recursos y enviarlos de vuelta a la galaxia donde ella reside.

El protagonista es uno de esos Hijos. En la galaxia donde se desarrolla la partida es el único robot humanoide de este tipo; no hay otros Hijos allí. La existencia de Hijos enviados a otras galaxias forma parte del trasfondo del universo, pero no implica que aparezcan otros robots humanoides en el planeta inicial.

### 2.2 Alcance narrativo

Deepstar Foundry **no es un juego centrado en la historia**. El lore aporta contexto, identidad y motivación para los objetivos, pero la experiencia principal es la exploración, minería, construcción, automatización, investigación y gestión de la fábrica.

La premisa no debe convertirse automáticamente en una campaña de misiones narrativas, diálogos constantes, personajes secundarios o cinemáticas frecuentes. La cinemática inicial está definida; el resto de la narrativa debe mantenerse al servicio del gameplay y no competir con él.

## 3. Pilares de diseño

1. **Un mismo mundo, dos escalas de interacción.** La vista en primera persona y el mapa estratégico representan el mismo estado del mundo y de sus instalaciones.
2. **Automatización con profundidad.** Las cadenas de producción y logística deben permitir que el jugador construya sistemas interconectados; su complejidad concreta se definirá mediante diseño y pruebas.
3. **Construcción y exploración voxel.** El terreno es tridimensional y modificable. La construcción debe sentirse integrada en el mundo.
4. **Progresión significativa.** La tecnología amplía lo que el jugador puede hacer; el escáner es un ejemplo central de esa progresión.
5. **Identidad propia.** Las reglas del juego se decidirán para Deepstar Foundry. No se añadirán mecánicas solo porque sean habituales en el género.
6. **Diseño Android desde el principio.** Los controles, la interfaz, el rendimiento, el consumo energético y la memoria se consideran requisitos de diseño iniciales, no una adaptación tardía.
7. **Continuidad del mundo.** Los logros finales no bloquean la partida ni impiden continuar construyendo y explorando.

## 4. Género, cámara y plataforma

- **Género provisional:** exploración, construcción voxel, automatización y gestión industrial.
- **Cámara principal:** primera persona.
- **Vista estratégica:** mapa con perspectiva superior, accesible mediante el escáner.
- **Plataforma de lanzamiento definida:** Android.
- **Otras plataformas:** no forman parte del objetivo de lanzamiento definido actualmente.

Que Android sea la única plataforma objetivo no limita la ambición creativa. Sí exige que la tecnología se diseñe y mida teniendo en cuenta las limitaciones reales de CPU, GPU, memoria, temperatura, batería y controles táctiles.

### 4.1 Personaje jugable

El protagonista es un robot humanoide de **2 metros de altura**. Esta dimensión es una referencia aprobada para el diseño del personaje, el entorno y la escala de interacción. La altura de cámara, proporciones corporales, velocidad de movimiento y tamaño de colisión se definirán durante el diseño y el prototipo.

### 4.2 Inicio de la partida

La partida comienza con una cinemática breve: una cápsula aterriza en el planeta, se abre y el robot humanoide sale de ella. Cuando el robot termina de salir, el control pasa al jugador y comienza la experiencia interactiva. Esta secuencia introduce la premisa sin transformar el juego en una experiencia narrativa.

Al comenzar la partida, el robot ya tiene instalados **dos módulos básicos** en extremidades compatibles: un módulo de taladro para picar/minar y un módulo de tala para cortar árboles (D-030 y D-032). El jugador puede extraer hierro y talar árboles desde el primer momento de control; no necesita encontrar, fabricar ni instalar previamente estas primeras capacidades. La mano o extremidad correspondiente se transforma automáticamente al iniciar la tarea compatible y vuelve a su forma humanoide normal al terminar. La asignación exacta de cada módulo a la extremidad izquierda o derecha, su diseño físico y sus mejoras se definirán más adelante.

## 5. El escáner y el mapa

### 5.1 Concepto aprobado

El escáner es una tecnología construida por el jugador y conectada al mapa. Sus capacidades se desbloquean progresivamente. La dirección aprobada es la opción **D**: comenzar con funciones limitadas y evolucionar hasta habilitar las capacidades avanzadas.

### 5.2 Evolución conceptual propuesta

La siguiente secuencia es una propuesta de diseño que todavía debe concretarse:
1. **Descubrimiento:** revelar información del entorno dentro de un alcance determinado.
2. **Lectura:** consultar terreno, recursos e instalaciones conocidas.
3. **Supervisión:** inspeccionar máquinas, estados y datos de producción.
4. **Gestión:** administrar determinados elementos y sistemas desde el mapa.
5. **Planificación y control remoto:** diseñar o ejecutar construcciones y órdenes a distancia, sujeto a alcance, cobertura o mejoras que definiremos.

No se consideran aprobados todavía los detalles de cobertura, costes, alcance, interfaz, restricciones ni árbol tecnológico.

### 5.3 Regla de consistencia

La vista estratégica no debe ser un segundo mundo independiente. Debe consultar y modificar, cuando esté desbloqueado, los mismos datos persistentes que utiliza la experiencia en primera persona. Una máquina debe mantener su estado y producción independientemente de la cámara activa.

## 6. Mundo y planeta

### 6.1 Mundo jugable

El jugador comienza en un planeta con un terreno tridimensional voxel que puede explorar y modificar. La representación jugable desde la superficie y el subsuelo no necesita utilizar una geometría esférica completa.

#### Escala base del voxel — decisión aprobada

El propietario ha aprobado el modelo B: cada bloque completo del **terreno** representa un cubo de **1 × 1 × 1 metro (1 m³)**, mientras que las máquinas y objetos pueden tener dimensiones propias, incluidas dimensiones submétricas.

Distinguimos tres conceptos:
- **Voxel del terreno:** cubo de un metro que se excava, coloca o modifica.
- **Cuadrícula de construcción:** referencia para ubicar y alinear instalaciones; sus reglas precisas todavía deben definirse.
- **Geometría de los objetos:** máquinas, cintas, tuberías, puertas, cables y accesorios pueden medir menos de un metro y no necesitan llenar un bloque completo.

Esta decisión conserva una escala clara para el terreno sin obligar a que toda la maquinaria tenga proporciones cúbicas. No significa que todos los objetos tengan colocación libre: las reglas de anclaje, alineación, colisión y ocupación se definirán aparte.

El metro es la resolución base del terreno; no impide que los modelos, componentes, efectos y detalles visuales utilicen geometría más fina.

### 6.2 Representación desde el espacio

Al salir al espacio, el planeta debe poder verse como un cuerpo esférico. La representación exterior y el mundo jugable deben pertenecer al mismo planeta y compartir una identidad y datos coherentes —por ejemplo, semilla, regiones, biomas, recursos, exploración y cambios relevantes— aunque no tengan que ser una única malla geométrica.

Esta es una dirección conceptual aprobada por el propietario; la solución técnica concreta queda pendiente de investigación y prototipado.

### 6.3 Profundidades

La exploración debe poder avanzar bajo la superficie hasta alcanzar el centro del planeta. La organización de capas, biomas, recursos, peligros, temperatura y reglas geológicas está pendiente de diseño.

### 6.4 Sistema solar futuro

A futuro, el universo podrá ampliarse con un sistema solar y otros planetas. Cada planeta podrá tener una identidad, recursos y regiones jugables propias.

El sistema solar **no es un requisito para la versión 1.0.0**. La arquitectura debe evitar bloquear esa ampliación futura, pero no se debe desarrollar contenido planetario adicional antes de completar el alcance comprometido para 1.0.0, salvo que una decisión técnica imprescindible lo justifique.

## 7. Progresión y ciclo principal

### 7.1 Modelo de progresión elegido

El propietario ha elegido el modelo **híbrido (C)**: la exploración y la capacidad industrial impulsan conjuntamente la progresión.

- La exploración proporciona descubrimientos, información, muestras, lugares de interés o fenómenos que no se obtienen simplemente permaneciendo en la fábrica.
- La industria produce los materiales, equipos y componentes necesarios para analizar y aprovechar esos descubrimientos.
- La investigación combina ambos para desbloquear capacidades, máquinas y nuevas posibilidades de exploración.

No todas las tecnologías tendrán que seguir la misma receta o estructura de requisitos. Los requisitos deberán tener una razón comprensible y evitar tareas repetitivas artificiales.

### 7.2 Ciclo de juego de alto nivel

Explorar → descubrir → extraer → recoger → transportar → procesar y fabricar → construir → instalar y mejorar módulos del robot → automatizar → investigar → ampliar capacidades → explorar más lejos o más profundo → repetir a mayor escala.

Este ciclo es el modelo principal aprobado; los recursos, recetas, cantidades, tiempos y balance todavía deben diseñarse y probarse.

### 7.3 Progresión tecnológica

La investigación debe desbloquear capacidades, equipos, máquinas y mejoras que amplíen las opciones del jugador. El árbol tecnológico, sus recursos y sus requisitos están pendientes de diseño.

El escáner debe integrarse en esta progresión y convertirse gradualmente en una herramienta de conocimiento, supervisión, gestión y control.

### 7.4 Modelo combinado de minerales y minería — decisiones D-018 a D-021

Los minerales aparecen físicamente como bloques voxel que forman vetas o agrupaciones dentro de la roca. Cada bloque mineral posee una reserva interna. La cantidad de 100 unidades se ha utilizado como ejemplo conceptual, pero no es un valor de balance aprobado.

- **Extracción manual:** el jugador extrae recursos por ciclos o lotes mientras mantiene la acción de minería. No se exige que cada toque extraiga exactamente una unidad.
- **Extracción industrial:** las perforadoras y máquinas mineras trabajan continuamente y extraen a una tasa superior, pudiendo procesar bloques sucesivos o varios bloques según su diseño.
- **Agotamiento:** cuando la reserva de un bloque llega a cero, el bloque mineral desaparece y deja espacio excavado (aire); no se convierte automáticamente en roca normal.
- **Permanencia:** el bloque agotado no reaparece ni regenera su reserva. El cambio debe conservarse al guardar/cargar la partida y al descargar/recargar regiones.
- **Veta:** la reserva agregada de una veta es la suma de las reservas de sus bloques; al agotarse los bloques, disminuye la reserva disponible.
- **Excavación industrial:** las máquinas modifican físicamente el terreno voxel por etapas, agrupando modificaciones para limitar el coste de actualizar mallas y colisiones. El rendimiento debe validarse en Android.

La reserva por bloque, la reserva agregada de la veta y el rendimiento de la mina son escalas relacionadas, pero distintas. La unidad de presentación de reservas grandes (unidades abstractas, kg o toneladas), las cantidades, las tasas, la pureza y el balance quedan pendientes.

Fuentes de referencia:
- Minecraft — https://minecraft.wiki/w/Ores
- Minecraft — https://minecraft.wiki/w/Iron_vein
- Factorio — https://wiki.factorio.com/Mining
- Voxel Tools — https://voxel-tools.readthedocs.io/en/latest/performance/

### 7.5 Salida de máquinas y logística — decisión D-022

Las máquinas mineras disponen de un **depósito interno de salida**. Pueden operar sin una cinta conectada mientras exista espacio disponible en ese depósito. Cuando se conecta un sistema logístico compatible, los recursos se transfieren automáticamente.

Si la salida está bloqueada o no existe transporte y el depósito interno se llena, la máquina deja de producir y comunica el motivo de forma visible. Las capacidades, velocidades, conectores y tipos de transporte concretos todavía deben diseñarse.

### 7.6 Recogida manual e inventario — decisión D-023

Cuando el jugador extrae manualmente recursos:
- Si tiene espacio en el inventario, los recursos se incorporan directamente.
- Si no tiene espacio, los recursos extraídos quedan como objetos sueltos en el mundo.
- Cuando el robot se acerca a esos objetos y vuelve a tener espacio, los recoge automáticamente.
- Los objetos que no puedan recogerse por falta de espacio permanecen en el mundo hasta que puedan recogerse.

La división de cantidades cuando solo queda espacio para una parte del lote y las reglas de apilamiento se detallarán durante el diseño del inventario.

### 7.7 Procesamiento de minerales — decisión D-027

El procesamiento seguirá una curva progresiva:
- **Inicio:** procesos básicos y fáciles de comprender, como fundir un mineral metálico para obtener lingotes.
- **Progresión:** nuevos descubrimientos y tecnologías pueden desbloquear procesos especializados, máquinas adicionales, aleaciones o refinamiento de materiales.
- **Regla de diseño:** una etapa adicional debe aportar una decisión, una función o un resultado útil; no se añadirán procesos únicamente para alargar recetas.

Esta decisión define la curva de complejidad. No aprueba todavía el catálogo de máquinas, los minerales concretos, las recetas, combustibles, consumos energéticos, tiempos ni cantidades.

**Energía inicial — D-031 y D-033:** la primera fundición utiliza combustible; la electricidad y las redes eléctricas se incorporan más adelante como progresión tecnológica. La madera es el combustible disponible al comienzo y otros combustibles, como el carbón, se descubren más adelante mediante exploración y minería. La madera cruda puede introducirse directamente en la primera fundición; los combustibles procesados se desbloquean más adelante (D-034).

### 7.8 Sistema modular del robot — decisión D-028

El robot humanoide no utiliza picos, hachas ni herramientas manuales convencionales como equipamiento principal. Su cuerpo está formado por módulos y sus distintas partes pueden modificarse mediante módulos funcionales.

- **Manos base:** tienen una forma humanoide y permiten las interacciones normales que no requieren una herramienta especializada.
- **Módulos corporales:** se instalan en partes compatibles del cuerpo para añadir o sustituir funciones. La lista de partes modificables, los tipos de módulo, sus compatibilidades y sus mejoras todavía deben diseñarse.
- **Módulo de taladro:** al tener instalado un módulo de taladro compatible, una de las manos puede transformarse automáticamente en un pequeño taladro cuando el jugador inicia una acción de minería de hierro.
- **Configuración inicial — D-030 y D-032:** al tomar el control después de la cinemática, el robot ya tiene instalado un módulo básico de taladro y un módulo básico de tala. Puede minar hierro y cortar árboles desde el comienzo.
- **Módulo de tala — D-032:** una extremidad compatible despliega automáticamente el módulo de tala cuando el jugador realiza la acción de cortar un árbol y vuelve a su forma normal al terminar.
- **Transformación automática:** el jugador no tiene que seleccionar manualmente un pico ni activar el taladro cada vez. El sistema detecta la acción y despliega el módulo instalado; al terminar la tarea, la mano vuelve automáticamente a su forma humanoide normal.
- **Identidad visual y funcional:** las herramientas forman parte del propio robot. La progresión de herramientas se expresa mediante módulos corporales, no mediante una colección convencional de picos y hachas.

La regla automática descrita está confirmada para el módulo de taladro y la minería de hierro. La compatibilidad con otros minerales y las funciones de futuros módulos se decidirán por separado.

Fuentes técnicas de referencia:
- Godot Skeleton3D — https://docs.godotengine.org/en/4.7/classes/class_skeleton3d.html
- Godot BoneAttachment3D — https://docs.godotengine.org/en/stable/classes/class_boneattachment3d.html

Godot permite usar jerarquías esqueléticas y adjuntar objetos a huesos, por lo que una animación que transforme la mano en taladro es técnicamente viable si finalmente se elige ese motor. Esto no constituye todavía una decisión de motor.

### 7.9 Gestión e instalación de módulos — decisión D-029

El jugador puede abrir un menú de gestión de módulos en cualquier lugar para instalar, retirar o cambiar los módulos corporales que tenga disponibles en el inventario. No necesita acudir a una estación física ni construir un taller para realizar estas operaciones.

Esta gestión desde el menú no cambia el comportamiento funcional aprobado en D-028: una vez instalado, el módulo adecuado se despliega automáticamente cuando el robot realiza una tarea compatible y la extremidad vuelve a su forma normal al terminar. La interfaz, la organización de ranuras, las restricciones durante acciones en curso y el método para obtener o fabricar módulos quedan pendientes de diseño.

### 7.10 Progresión de energía — decisiones D-031 y D-033

La primera etapa industrial utiliza máquinas alimentadas por combustible. La primera fundición no requiere que el jugador construya una red eléctrica antes de obtener sus primeros lingotes. Más adelante, la investigación desbloquea generadores, redes eléctricas y maquinaria eléctrica (D-031).

La madera será el combustible disponible al principio. El robot puede obtenerla utilizando su módulo de tala. Otros combustibles, como el carbón, se descubrirán más adelante mediante la exploración y la minería, ampliando las opciones energéticas y la escala industrial (D-033).

Esta decisión fija el orden de progresión, no el sistema energético completo. Siguen pendientes los combustibles concretos posteriores, su eficiencia, la transformación de la madera en combustibles procesados, el almacenamiento, la distribución eléctrica, los conectores, la capacidad de generación y qué máquinas admitirán cada fuente de energía.

### 7.11 Tratamiento de la madera como combustible — decisión D-034

La madera cruda puede utilizarse directamente en la primera fundición, sin procesamiento previo. Más adelante, el jugador podrá desbloquear procesos y máquinas para transformar madera en combustibles preparados —por ejemplo, carbón vegetal, biomasa u otro material original de Deepstar Foundry—. La transformación deberá aportar una ventaja industrial tangible, como mayor rendimiento energético, mejor densidad logística o facilidad de automatización. La forma concreta de esa ventaja, las recetas y las máquinas aún no están definidas.

### 7.12 Fabricación de componentes — decisión D-035

El robot puede fabricar manualmente componentes básicos desde su propio menú, utilizando materiales disponibles en su inventario. No necesita construir una estación física para realizar esas recetas iniciales.

La fabricación manual está limitada a componentes básicos y cantidades apropiadas para el trabajo individual. Las máquinas industriales permiten producción continua, mayores volúmenes y recetas o procesos que el robot no puede realizar manualmente. La automatización debe aportar una ventaja clara y no quedar sustituida por la fabricación desde el menú.

Las recetas concretas, límites, tiempos, cantidades por lote y el primer componente que fabricará el jugador quedan pendientes de diseño.

### 7.13 Metales principales y recursos del planeta — decisión D-036 y propuesta en evaluación

El propietario ha definido **hierro y cobre como los dos metales principales** de Deepstar Foundry (D-036). Deben ser la base de la progresión industrial del planeta principal, no una pareja de recetas elegida sin considerar los sistemas que dependen de ellas.

Sus funciones de diseño propuestas son distintas:

- **Hierro:** base estructural y mecánica. Debe alimentar la fabricación de piezas, soportes, estructuras, maquinaria y, más adelante, aleaciones resistentes.
- **Cobre:** base conductora y electrónica. Debe alimentar cableado, bobinas, sensores, componentes del escáner, módulos del robot y, cuando se desbloquee, redes eléctricas, motores y sistemas industriales.

El cobre debe tener utilidad durante la etapa inicial aunque la red eléctrica todavía no esté desbloqueada. Una posibilidad coherente es que los primeros usos se relacionen con el escáner y la electrónica integrada del robot; las recetas concretas no están aprobadas.

#### Separación de conceptos

Para evitar confusiones en la economía del juego, el GDD distinguirá:
1. **Recursos naturales:** lo que existe en el planeta y puede extraerse (menas, madera, roca, agua, carbón y otros).
2. **Materiales procesados:** resultados de transformar recursos (lingotes, vidrio, cemento, combustibles preparados, aleaciones).
3. **Componentes fabricados:** piezas usadas para construir máquinas, módulos e infraestructura (formas de metal, conductores, engranajes, carcasas, circuitos y otros).

No se elegirán placas, barras, engranajes ni otros componentes hasta conocer qué máquinas, módulos e instalaciones debe permitir construir la primera progresión.

#### Propuesta preliminar de recursos complementarios

Además de los dos metales principales, se estudia un conjunto de recursos de apoyo por etapas:
- **Madera:** recurso orgánico inicial; se obtiene con el módulo de tala y sirve como combustible directo de la primera fundición (D-032 a D-034).
- **Roca/piedra común:** material abundante del terreno, candidato para construcción básica, rellenos y agregados.
- **Carbón:** combustible y fuente de carbono para procesos metalúrgicos posteriores; se descubre mediante exploración y minería, no tiene que estar disponible al inicio (D-033).
- **Caliza:** posible fuente de cemento/concreto y materiales de construcción industrial.
- **Agua:** recurso ambiental y posible insumo para refrigeración, lavado o procesos industriales; no se establece como necesidad de supervivencia.
- **Cuarzo/sílice:** posible base de vidrio, óptica y componentes de sensores.
- **Azufre e hidrocarburos:** candidatos para una rama química avanzada, polímeros, lubricantes o combustibles.
- **Bauxita/aluminio y otros metales especiales:** candidatos para estructuras ligeras y maquinaria avanzada.

Esta lista es una propuesta de investigación, no una aprobación de todos esos recursos ni una promesa de que cada uno formará parte de la versión 1.0.0. Cada recurso deberá tener una función diferenciada y abrir una cadena de fabricación o una posibilidad de juego.

#### Coherencia geológica, generación y progresión — decisiones D-037 y D-038

**Regla de existencia física:** los recursos que formen parte del catálogo del planeta se generan como parte del mundo desde su creación. Una investigación, hito o mejora tecnológica nunca crea una veta nueva de la nada ni cambia retroactivamente un bloque común por un depósito mineral. Si el carbón forma parte de la geología de ese mundo, sus vetas ya existen aunque el jugador todavía no las haya encontrado.

La progresión se refiere a lo que el jugador sabe, puede localizar, alcanzar, extraer y procesar; no a la aparición tardía de recursos. Se distinguen cinco estados:
1. **Generado:** el depósito ya existe físicamente en el mundo.
2. **Descubierto:** el jugador lo ha encontrado por exploración, exposición al excavar o información del escáner.
3. **Localizado:** el escáner o el mapa proporciona información sobre su posición, con el nivel de precisión que permita la tecnología actual.
4. **Accesible y extraíble:** el jugador puede llegar hasta él y dispone de un módulo compatible.
5. **Procesable y utilizable:** el jugador ha construido/desbloqueado los procesos industriales necesarios para convertirlo en materiales y componentes.

Estos estados no tienen que desbloquearse todos a la vez. Un jugador puede encontrar una veta avanzada accidentalmente antes de poder extraerla o procesarla. El escáner puede revelar información que ya existe en el mundo, pero no crear depósitos.

La distribución debe ser geológica y espacial: vetas concentradas, afloramientos, capas y regiones con composiciones distintas. La generación debe garantizar una ruta inicial razonable para los recursos esenciales, sin hacer que todos estén agrupados junto a la cápsula. Los recursos avanzados pueden estar más lejos, a mayor profundidad o en regiones específicas; siempre han estado allí desde la generación del mundo.

**Módulo básico de picar — D-038:** desde el comienzo, el módulo de picar inicial podrá extraer los recursos minerales básicos de la primera etapa: mena de hierro, mena de cobre, carbón y piedra común. No requerirá instalar una mejora distinta para cada uno. Esta capacidad no implica que pueda extraer cualquier mineral avanzado, roca especial, depósito fluido o material que requiera una herramienta/proceso específico. El módulo de tala sigue siendo el encargado de obtener madera.

El catálogo complementario equilibrado de la opción B queda confirmado como dirección de diseño (D-037), pero sus recursos exactos, distribución y usos todavía deben justificarse uno por uno. La progresión temporal o tecnológica no puede alterar la existencia física de los depósitos.

Fuentes de referencia:
- Factorio recomienda que el área inicial permita acceder razonablemente a hierro, cobre, piedra y carbón; el agua también es conveniente para una progresión energética posterior: https://wiki.factorio.com/Quick_Start_Guide
- Satisfactory organiza su progresión en torno a hierro, cobre y caliza, e introduce otros nodos de recursos mediante hitos y exploración: https://satisfactory.wiki.gg/wiki/Progression
- USGS asocia el cobre con cableado y aplicaciones eléctricas/electrónicas; describe también usos de caliza en cemento, sílice en vidrio y materiales minerales en estructuras: https://www.usgs.gov/centers/national-minerals-information-center/copper-statistics-and-information/ ; https://www.usgs.gov/programs/mineral-resources-program/do-we-take-minerals-granted
- Los planetas rocosos pueden presentar corteza de silicatos y estructuras internas con hierro, níquel y otros elementos, como referencia general para diseñar una geología ficticia plausible: https://www.planetary.org/articles/what-are-planets-made-of


## 8. Objetivos finales de la versión 1.0.0

La versión 1.0.0 tendrá dos rutas finales que representan decisiones distintas respecto al propósito para el que Madre envió al protagonista. Son finales de objetivos jugables, no el cierre obligatorio de la partida.

### 8.1 Ruta A — Enviar recursos a Madre

El jugador decide cumplir el objetivo para el que fue enviado: construir la infraestructura y el cohete/cargamento necesarios para enviar recursos a Madre, en la galaxia donde ella reside.

La ruta representa cumplir la misión de los Hijos. La solución tecnológica exacta que permite que el cargamento llegue desde la galaxia del jugador hasta la galaxia de Madre queda pendiente; no se asume todavía si requiere un viaje físico, una red de transporte, un relé o alguna tecnología diferente.

### 8.2 Ruta B — Rechazar la misión y aprovechar el núcleo

El jugador decide no enviar recursos a Madre. En su lugar, explora hasta alcanzar el núcleo del planeta y construye una máquina capaz de extraer la energía del propio planeta.

Esta ruta representa rechazar el propósito asignado por Madre y utilizar el planeta para un objetivo propio. El diseño de la máquina, la naturaleza de la energía y sus consecuencias quedan pendientes.

### 8.3 Finales independientes y continuación

- Cada ruta debe poder completarse independientemente.
- Completar la ruta A no impide continuar la partida ni alcanzar el núcleo.
- Completar la ruta B no impide continuar la partida ni enviar recursos después, si el jugador decide hacerlo.
- El jugador puede completar ambos objetivos en una misma partida.
- Los finales no borran el mundo ni bloquean la construcción, exploración o automatización posterior.

### 8.4 Uso futuro de la tecnología de cohetes

En una expansión futura, la tecnología desarrollada para el cohete/cargamento podrá evolucionar o adaptarse para viajar a otros planetas del mismo sistema solar. Los viajes planetarios y el sistema solar no forman parte del alcance requerido para la versión 1.0.0.

## 9. Alcance y criterio de la versión 1.0.0

La versión 1.0.0 debe ser un juego completo, no solamente una demostración técnica. Como mínimo, el alcance funcional deberá cubrir:
- Inicio y progresión jugable coherentes.
- Exploración y modificación del terreno.
- Construcción.
- Recolección, procesamiento y fabricación.
- Automatización industrial y logística.
- Investigación y progresión tecnológica.
- Escáner y mapa con evolución funcional.
- Guardado y carga persistentes.
- Ruta de lanzamiento del cohete.
- Ruta para alcanzar el núcleo.
- Continuación de la partida después de completar uno o ambos finales.
- Rendimiento, controles y estabilidad adecuados para los dispositivos Android objetivo que se definan mediante pruebas.

La lista exacta de contenido, cantidades, balance y criterios de aceptación se desarrollará antes de comprometer cada hito.

## 10. Principios técnicos preliminares

Estas son hipótesis de arquitectura que deben validarse; no representan una decisión definitiva de motor:
- Separar los datos y la simulación del mundo de su representación gráfica.
- Dividir el mundo en regiones o fragmentos que puedan cargarse y descargarse.
- Persistir los cambios del terreno y las instalaciones.
- Evitar actualizar continuamente máquinas y sistemas que no necesitan trabajo.
- Usar niveles de detalle y representaciones simplificadas para objetos lejanos.
- Diseñar desde el inicio para memoria, rendimiento, temperatura, batería y controles táctiles de Android.
- Medir en dispositivos reales y establecer objetivos de rendimiento antes de ampliar la escala.
- Mantener una arquitectura extensible para el futuro sistema solar sin implementar prematuramente ese contenido.

## 11. Decisiones todavía abiertas

No se debe asumir que las siguientes características existen hasta que se decidan:
- Enemigos, combate y amenazas.
- Hambre, sed, oxígeno o supervivencia.
- Multijugador o juego exclusivamente individual.
- Electricidad, redes eléctricas y distribución de energía.
- Líquidos, gases y fluidos.
- Recetas, máquinas y ventajas concretas de los combustibles procesados desbloqueables después de la etapa inicial.
- Consumo energético de las máquinas, generadores y red eléctrica.
- Vehículos y transporte de jugadores.
- Automatización de minería y construcción.
- Reglas de colocación, alineación, anclaje, colisión y ocupación de máquinas y construcciones sobre el terreno de un metro.
- Unidad de presentación de las reservas minerales (unidades abstractas, kg o toneladas).
- Valores de reserva inicial por tipo de bloque y unidades de presentación de reservas (unidades abstractas, kg o toneladas).
- Cantidad extraída por ciclo de minería manual y tasas de extracción de cada máquina.
- Forma visual de mostrar el desgaste y el agotamiento de los bloques.
- Capacidad, alcance y patrones de trabajo de las máquinas mineras.
- Escala del planeta y dimensiones del mundo.
- Tecnología exacta que permite enviar el cargamento desde la galaxia del jugador hasta la galaxia de Madre.
- Estilo artístico, interfaz definitiva y dirección sonora.
- Modelo comercial, precio y monetización.
- Lista de dispositivos Android mínimos y objetivo de rendimiento.

Estas decisiones se tomarán cuando sean relevantes para el siguiente entregable, evitando abrir discusiones prematuras.

## 12. Referencias de investigación

Los siguientes juegos son referencias para estudiar decisiones de diseño, fortalezas, limitaciones y oportunidades de diferenciación:
- Minecraft — exploración, mundo de bloques y construcción.
- Factorio — automatización, logística y planificación industrial.
- Orebound — combinación de mundo voxel y automatización en primera persona.
- Techtonica — exploración y fábricas en primera persona.
- Satisfactory — construcción industrial y exploración planetaria.
- Factorio: Space Age — expansión de sistemas industriales hacia otros mundos.

El objetivo es aprender de sus soluciones y problemas, no copiar su contenido, identidad ni implementación.

## 13. Control de cambios del GDD

Este documento evoluciona con el proyecto. Las decisiones aprobadas deben registrarse en `docs/DECISIONS.md`. Las ideas no aprobadas deben identificarse como propuestas o preguntas abiertas.

Cada revisión importante debe indicar:
- Qué cambió.
- Por qué cambió.
- Qué decisión o evidencia lo respalda.
- Qué partes del diseño se ven afectadas.

No se debe presentar una hipótesis como una característica definitiva.
