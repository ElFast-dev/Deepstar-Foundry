# Deepstar Foundry — Game Design Document

> **Versión:** 1.68.0  
> **Estado:** GDD vivo; visión global y sistemas principales definidos progresivamente mediante prototipos y pruebas  
> **Plataforma de lanzamiento:** Android  
> **Nombre del proyecto:** Deepstar Foundry  
> **Última actualización:** 11 de diciembre de 2026  
> **Entregable activo:** M1 — recolección manual e inventario persistente. La rebanada visual y la base bilingüe inicial 0.4.0 ya fueron aceptadas; el orden de los siguientes hitos está en `docs/DEVELOPMENT_ROADMAP.md`.

## 1. Visión del juego

**Deepstar Foundry** es un juego de exploración, construcción voxel y automatización industrial en primera persona. El jugador comienza explorando y trabajando manualmente en un mundo tridimensional modificable; descubre recursos, construye instalaciones, investiga tecnologías y desarrolla una infraestructura industrial cada vez más compleja.

Una tecnología construida por el propio jugador —el **escáner**— abre progresivamente una segunda forma de interactuar con el mismo mundo: un mapa con perspectiva estratégica que evoluciona desde la observación hasta la gestión y, finalmente, la construcción y el control remoto de instalaciones.

La experiencia se inspira en la libertad de exploración y construcción de Minecraft y en la profundidad logística e industrial de Factorio, pero debe desarrollar reglas, identidad, progresión y soluciones propias. Estas referencias describen aspiraciones de diseño; no son especificaciones para copiar sistemas o contenido.

## 2. Fantasía y experiencia del jugador

El jugador controla a un robot humanoide de 1,85 metros de altura, enviado a un planeta para explorar, extraer recursos y desarrollar una infraestructura industrial. Comienza trabajando de forma manual y puede convertirse progresivamente en el ingeniero que diseña, conecta y administra una enorme fábrica.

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

### 2.3 Principio rector: calidad antes que cantidad — decisión D-072

**Deepstar Foundry prioriza poco contenido bien diseñado, integrado y terminado por encima de una gran cantidad de contenido superficial, repetitivo o incompleto.** La calidad es un criterio de selección y producción para todo el juego: sistemas, mecánicas, recursos, materiales, recetas, máquinas, construcciones, exploración, interfaz, arte, audio y progresión.

Este principio no impone un número máximo de elementos ni reduce la ambición a largo plazo. Significa que cada incorporación debe merecer su complejidad y alcanzar el nivel de calidad apropiado para su etapa.

#### Qué significa calidad en este proyecto

Un elemento que forme parte del juego debe:
1. **Tener un propósito claro:** resolver una necesidad del jugador, crear una decisión interesante o ampliar una capacidad importante.
2. **Aportar identidad o profundidad:** no ser una copia redundante de algo que ya existe ni un paso añadido solo para aumentar el catálogo.
3. **Integrarse con coherencia:** respetar el mundo, la progresión, los sistemas relacionados, las reglas y la nomenclatura bilingüe.
4. **Ser comprensible y satisfactorio:** comunicar su función, ofrecer respuesta visual/sonora adecuada y resultar cómodo de utilizar, especialmente en pantalla táctil.
5. **Alcanzar calidad de presentación apropiada:** silueta, proporción, lectura, animación, materiales, interfaz y feedback deben funcionar como conjunto; el microdetalle no sustituye un diseño débil.
6. **Ser técnicamente fiable:** funcionar de forma consistente, guardar y recuperar su estado cuando corresponda, integrarse con otros sistemas y respetar los objetivos de rendimiento, memoria, temperatura y batería de Android.
7. **Poder verificarse:** tener criterios de aceptación y pruebas proporcionales al riesgo y a su importancia.

#### Regla para decidir qué contenido entra

Antes de añadir un recurso, material, componente, receta, máquina, mecánica o sistema, se debe explicar qué valor nuevo ofrece, por qué no basta lo existente, qué dependencias introduce y qué coste supone en diseño, arte, programación, interfaz, localización, pruebas, balance y mantenimiento. Si no justifica ese coste, se debe fusionar con otra cosa, simplificar, posponer o descartar.

Cuando una idea nueva amenaza la calidad del entregable activo, la estabilidad, el rendimiento o la coherencia, se priorizará reducir o aplazar alcance antes que rebajar indiscriminadamente la calidad del conjunto. Las incorporaciones que amplíen el alcance de forma considerable deben evaluarse como un intercambio explícito de prioridades.

#### Calidad por etapa, no perfeccionismo

- **Prototipo:** puede usar arte provisional, sistemas simples o elementos incompletos cuando eso permita probar una hipótesis concreta con rapidez. Debe quedar claro qué se está probando y qué no representa el resultado final.
- **Rebanada representativa:** debe demostrar una pequeña porción integrada con un nivel de calidad creíble para el juego, de modo que establezca un estándar visual, técnico y de experiencia sostenible.
- **Producción:** el contenido debe cumplir sus criterios de aceptación, integrarse con los sistemas existentes y superar las pruebas correspondientes antes de considerarse terminado.

La calidad no significa pulir indefinidamente una parte ni impedir que el proyecto avance. Significa probar pronto, aprender, corregir los problemas importantes y ampliar el contenido cuando podamos mantener un estándar coherente. No se fijan cuotas arbitrarias de máquinas, recursos, recetas o biomas; se fijan criterios para que cada elemento merezca estar en el juego.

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

El protagonista es un robot humanoide de **1,85 metros de altura**. Esta dimensión es una referencia aprobada para el diseño del personaje, el entorno y la escala de interacción. La altura de cámara, proporciones corporales, velocidad de movimiento y tamaño de colisión se definirán durante el diseño y el prototipo.

### 4.2 Inicio de la partida

La partida comienza con una cinemática breve: una cápsula aterriza en el planeta, se abre y el robot humanoide sale de ella. Cuando el robot termina de salir, el control pasa al jugador y comienza la experiencia interactiva. Esta secuencia introduce la premisa sin transformar el juego en una experiencia narrativa.

Al comenzar la partida, el robot ya tiene instalados **dos módulos básicos** en extremidades compatibles: el **Módulo de minería**, que despliega un taladro compacto al minar, y un módulo para la tala de árboles (D-030, D-032 y D-068). El jugador puede extraer Mineral de hierro, Mineral de cobre, Carbón y Roca común, además de talar árboles, desde el primer momento de control; no necesita encontrar, fabricar ni instalar previamente estas primeras capacidades. La mano o extremidad correspondiente se transforma automáticamente al iniciar la tarea compatible y vuelve a su forma humanoide normal al terminar. La asignación exacta de cada módulo a la extremidad izquierda o derecha, su diseño físico y sus mejoras se definirán más adelante.

### 4.3 Dirección visual — D-063

**Estado: aprobada.** Deepstar Foundry utilizará una dirección **voxel industrial estilizada**. El terreno conservará una lectura voxel clara y modificable con bloques base de 1 × 1 × 1 m; el robot, las herramientas y la maquinaria podrán utilizar geometría submétrica más elaborada, placas, biseles y piezas mecánicas, con siluetas limpias, robustas y reconocibles. El entorno natural y los objetos industriales deben contrastar, pero parecer parte del mismo universo.

La dirección incorpora una influencia moderada de ciencia ficción industrial, sin perseguir el semi-realismo completo. La hoja de ocho vistas aportada por el propietario se conserva como referencia conceptual para el robot de 1,85 m. Su paleta amarilla/naranja, grafito, grises y acentos azul/cian es provisional; no se considera todavía el diseño final del personaje ni una paleta definitiva de todo el juego.

Las reglas de geometría, silueta, color, materiales, iluminación, animación y rendimiento quedan descritas en [docs/ART_DIRECTION.md](ART_DIRECTION.md). Los tonos exactos, los biomas, los materiales definitivos, las proporciones finales del robot y la apariencia de cada máquina se validarán mediante la primera rebanada visual jugable, no se fijan por anticipado.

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

#### Escala base del voxel y cuadrícula universal de construcción — decisiones aprobadas

El propietario ha aprobado el modelo B: cada bloque completo del **terreno** representa un cubo de **1 × 1 × 1 metro (1 m³)**. Por D-064, todas las máquinas, construcciones e instalaciones colocables utilizan una cuadrícula universal formada por celdas de 1 × 1 × 1 m, alineada con el origen y los ejes del mundo establecidos en D-041.

Distinguimos tres conceptos:
- **Voxel del terreno:** cubo de un metro que se excava, coloca o modifica dentro del terreno.
- **Cuadrícula de construcción universal (D-064):** referencia compartida de colocación; cada objeto colocable reserva un conjunto de celdas completas, con cantidades enteras en cada eje. Puede ocupar varias celdas y no necesita ser cúbico.
- **Geometría de los objetos:** la forma visible de máquinas, cintas, tuberías, puertas, cables y accesorios puede ser submétrica, escalonada, cilíndrica o irregular y no necesita llenar todas las celdas reservadas. Un componente que solo existe en el inventario no se convierte por ello en un bloque colocable.

La cuadrícula determina la posición y el volumen reservado, no la forma visual de la instalación. La geometría visible, la huella reservada, la colisión física, los puertos logísticos y las zonas de acceso son conceptos separados. Sus detalles concretos (celdas de huella, anclaje, apoyos, colisiones y accesos) se definirán por familia de objeto.

Por D-065, las máquinas y construcciones normales rotan horizontalmente en incrementos de 90 grados (norte, este, sur y oeste). El metro es la resolución base del terreno y de la cuadrícula de colocación; no impide que los modelos, componentes, efectos y detalles visuales utilicen geometría más fina.

#### Extracción uniforme de la primera perforadora — D-066

La primera perforadora minera de combustión distribuye el trabajo mediante turnos rotativos deterministas entre las cuatro columnas verticales de su área 2×2. Tras completar una unidad de extracción, selecciona la siguiente columna con un bloque accesible y compatible. Las columnas agotadas o bloqueadas por dureza se omiten. Si ninguna columna tiene un objetivo válido, la máquina se detiene por falta de recurso.

La velocidad 0,25 es el caudal total de referencia cuando el recurso tiene un tiempo base de minería de 1 segundo; no es una tasa independiente por columna. El progreso parcial y el índice de la siguiente columna deben persistir al guardar y cargar la partida.

#### Nomenclatura canónica aprobada — D-068 y D-069

Los ocho nombres canónicos iniciales son:

- **Módulo de minería / Mining module**.
- **Perforadora minera de combustión / Combustion mining drill**.
- **Horno de piedra / Stone furnace**.
- **Cinta transportadora / Conveyor belt**.
- **Insertador / Inserter**.
- **Divisor de cintas / Conveyor splitter**.
- **Carril / Lane**.
- **Insertador a combustión / Burner inserter**.

«Taladro» describe la herramienta física compacta que despliega el Módulo de minería; no es el nombre del módulo ni el de la máquina industrial. «Brazo articulado» describe el mecanismo del Insertador, no una categoría de objeto distinta. La geometría, recetas, puertos y reglas funcionales de cada máquina continúan sujetos a sus decisiones y propuestas técnicas. La fuente central de términos es `docs/TERMINOLOGY_AND_LOCALIZATION.md`.

#### Idiomas iniciales — D-067

El juego tendrá español latinoamericano e inglés como idiomas iniciales. La localización debe cubrir los nombres y descripciones de máquinas, módulos, recursos, bloques, objetos, recetas, menús, interfaz, tutoriales, avisos y demás textos de juego. El glosario y las reglas de nomenclatura se mantienen en `docs/TERMINOLOGY_AND_LOCALIZATION.md`. D-068 aprueba los tres primeros nombres canónicos y D-069 aprueba cinco términos logísticos; el resto del catálogo sigue siendo candidato.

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

Los recursos minerales aparecen físicamente como bloques voxel que forman parte de yacimientos minerales dentro de la roca. Cada bloque mineralizado posee una reserva interna. La morfología concreta puede ser una veta, una formación estratiforme u otra geometría geológica. La cantidad de 100 unidades se ha utilizado como ejemplo conceptual, pero no es un valor de balance aprobado.

- **Extracción manual:** el jugador extrae recursos por ciclos o lotes mientras mantiene la acción de minería. No se exige que cada toque extraiga exactamente una unidad.
- **Extracción industrial:** las perforadoras y máquinas mineras trabajan continuamente y extraen a una tasa superior, pudiendo procesar bloques sucesivos o varios bloques según su diseño.
- **Agotamiento:** cuando la reserva de un bloque llega a cero, el bloque mineral desaparece y deja espacio excavado (aire); no se convierte automáticamente en roca normal.
- **Permanencia:** el bloque agotado no reaparece ni regenera su reserva. El cambio debe conservarse al guardar/cargar la partida y al descargar/recargar regiones.
- **Yacimiento mineral:** su reserva agregada es la suma de las reservas internas de sus bloques mineralizados; al agotarse los bloques, disminuye la cantidad disponible. Una veta es una posible morfología específica del yacimiento.
- **Excavación industrial:** las máquinas modifican físicamente el terreno voxel por etapas, agrupando modificaciones para limitar el coste de actualizar mallas y colisiones. El rendimiento debe validarse en Android.

El contenido restante por bloque, la reserva agregada del yacimiento y el rendimiento de la mina son escalas relacionadas, pero distintas. La unidad de presentación de reservas grandes (unidades abstractas, kg o toneladas), las cantidades, las tasas, la pureza y el balance quedan pendientes.

Fuentes de referencia:
- Minecraft — https://minecraft.wiki/w/Ores
- Minecraft — https://minecraft.wiki/w/Iron_vein
- Factorio — https://wiki.factorio.com/Mining
- Voxel Tools — https://voxel-tools.readthedocs.io/en/latest/performance/

### 7.5 Salida de máquinas y logística — decisión D-022

Las máquinas mineras disponen de un **depósito interno de salida**. Pueden operar sin una cinta conectada mientras exista espacio disponible en ese depósito. Cuando se conecta un sistema logístico compatible, los recursos se transfieren automáticamente.

Si la salida está bloqueada o no existe transporte y el depósito interno se llena, la máquina deja de producir y comunica el motivo de forma visible. Las capacidades, velocidades, conectores y tipos de transporte concretos todavía deben diseñarse.

### 7.6 Recogida manual e inventario — decisiones D-023 y D-073

Cuando el jugador extrae manualmente recursos:
- Si tiene espacio en el inventario, los recursos se incorporan directamente.
- Cada ranura contiene un solo tipo de objeto y una cantidad apilada de ese objeto.
- Primero se completa una pila existente del mismo objeto; después se utilizan ranuras vacías.
- Si solo cabe una parte del lote, esa cantidad se incorpora y el sobrante permanece como objeto recogible en el mundo.
- Cuando el robot se acerca a los objetos y vuelve a tener espacio, los recoge automáticamente; si solo cabe una parte, conserva el resto.
- Los objetos que no puedan recogerse por falta de espacio permanecen en el mundo hasta que puedan recogerse.

El inventario inicial no utiliza peso ni volumen como límite. El número de ranuras, el máximo de pila por objeto y las mejoras de capacidad quedan pendientes de prueba y balance (D-073).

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
- **Módulo de minería — D-039 (nombre canónico D-068; la decisión histórica utiliza «módulo de picar»):** al tener instalado el módulo básico, una de las manos puede transformarse automáticamente en un pequeño taladro cuando el jugador extrae **Mineral de hierro**, **Mineral de cobre**, **Carbón** o **Roca común**.
- **Configuración inicial — D-030, D-032 y D-039:** al tomar el control después de la cinemática, el robot ya tiene instalado un Módulo de minería y un módulo para la tala. Puede picar hierro, cobre, carbón y piedra, y cortar árboles desde el comienzo.
- **Módulo para la tala — D-032:** una extremidad compatible despliega automáticamente el módulo para la tala cuando el jugador realiza la acción de cortar un árbol y vuelve a su forma normal al terminar.
- **Transformación automática:** el jugador no tiene que seleccionar manualmente un pico ni activar el taladro cada vez. El sistema detecta la acción y despliega el módulo instalado; al terminar la tarea, la extremidad vuelve automáticamente a su forma humanoide normal.
- **Identidad visual y funcional:** las herramientas forman parte del propio robot. La progresión de herramientas se expresa mediante módulos corporales, no mediante una colección convencional de picos y hachas.

La regla automática está confirmada para el **Módulo de minería** al extraer hierro, cobre, carbón y piedra (D-039 y D-068). La compatibilidad con minerales avanzados y las funciones de futuros módulos se decidirán por separado.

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

### 7.13 Metales principales y recursos del planeta — D-036 y D-037

El propietario ha definido **hierro y cobre como los dos metales principales** de Deepstar Foundry (D-036). El catálogo complementario seguirá la opción B: un conjunto equilibrado de recursos de apoyo, con descubrimiento y aprovechamiento progresivos (D-037).

#### Roles principales

- **Hierro:** base mecánica y estructural. Debe alimentar estructuras, soportes, maquinaria, mecanismos y, más adelante, aleaciones resistentes.
- **Cobre:** base conductora y electrónica. Debe alimentar cableado, bobinas, sensores, componentes del escáner, módulos del robot y futuros sistemas eléctricos, motores y electrónica.

El cobre tendrá dos usos tempranos complementarios antes de desbloquear la red eléctrica (D-040): sensores y sistemas de percepción del escáner, y componentes electrónicos internos para fabricar o mejorar módulos corporales. Más adelante, esta misma rama evolucionará hacia cableado, circuitos, motores y redes eléctricas. Esta decisión fija las funciones de diseño, no aprueba todavía recetas ni componentes específicos.

#### Catálogo de recursos del planeta — dirección aprobada

| Etapa de descubrimiento/uso | Recursos | Función propuesta |
|---|---|---|
| Base inicial | Mineral de hierro, Mineral de cobre, Madera y Roca común (produce Piedra al extraerse) | Construcción, mecánica, electrónica básica y combustible inicial. |
| Primera expansión industrial | Carbón, caliza y agua | Combustible y carbono metalúrgico; cemento/concreto; lavado, refrigeración y otros procesos. |
| Intermedia | Cuarzo/sílice y azufre | Vidrio, óptica, sensores y química industrial. |
| Avanzada | Hidrocarburos/petróleo, bauxita/aluminio, níquel y otros materiales especiales | Polímeros, lubricantes, combustibles procesados, estructuras ligeras y aleaciones especiales. |

Esta tabla establece una dirección de catálogo, no obliga a implementar todos los candidatos en la versión 1.0.0. Cada recurso debe justificar su lugar mediante una función industrial, una mecánica o una necesidad de progresión.

D-070 aprueba los nombres visibles Mineral de hierro / Iron ore, Mineral de cobre / Copper ore, Carbón / Coal, Roca común / Common rock, Piedra / Stone y Madera / Wood. La distinción es funcional: el bloque del terreno Roca común produce el objeto Piedra; los bloques metálicos entregan Mineral de hierro o Mineral de cobre; el carbón natural entrega Carbón; y los árboles producen Madera. La palabra técnica «mena» puede aparecer en documentación geológica, pero no sustituye los nombres de interfaz aprobados.

#### Nomenclatura de recursos, bloques y materiales — R-019, aprobada parcialmente por D-070

El catálogo distingue cuatro niveles:

1. **Depósito geológico:** formación tridimensional que contiene recursos y reservas.
2. **Bloque voxel:** celda del mundo que representa roca común o material mineralizado y conserva la reserva interna prevista por D-021.
3. **Objeto extraído:** recurso que entra al inventario, almacenamiento de salida o cinta.
4. **Material procesado o componente:** resultado de fundición, refinado o fabricación.

D-070 aprueba los nombres Mineral de hierro / Iron ore, Mineral de cobre / Copper ore, Carbón / Coal, Roca común / Common rock, Piedra / Stone y Madera / Wood. La Roca común es el bloque de terreno no mineralizado y produce Piedra al extraerse. Mineral de hierro y Mineral de cobre son los recursos metálicos sin procesar. El carbón es un combustible fósil, no una mena metálica. Madera es el recurso vegetal obtenido al talar árboles. Las claves de inventario que aún no tienen una interfaz no se añaden anticipadamente al CSV.

El Servicio Geológico Mexicano distingue recursos metálicos, rocas/minerales industriales y combustibles fósiles; define la mena como el mineral del que se extrae un elemento útil y clasifica el carbón dentro de combustibles fósiles. La RAE/ASALE también define «mena» como el mineral del que se extrae un metal tal y como aparece en el yacimiento. Por claridad de interfaz, la propuesta prefiere «Mineral de hierro/cobre» y reserva «mena» para texto técnico. «Carbón» no debe llamarse «mineral de carbón» en contenido nuevo.

D-071 establece **Yacimiento mineral / Mineral deposit** como nombre visible general en español latinoamericano e inglés para el cuerpo geológico que contiene mineralización. El Servicio Geológico Mexicano reconoce «depósito de minerales» y «yacimiento mineral» como denominaciones equivalentes; Codelco también usa «yacimiento» en su glosario, por lo que se adopta «Yacimiento mineral» en la interfaz. Se reserva **Veta / Vein** para una morfología alargada relacionada con fracturas, **Manto de carbón / Coal seam** para una formación tabular y **Afloramiento / Outcrop** para la parte expuesta.

D-071 también establece **Indicio geológico / Geological clue** para las pistas visibles del terreno y **Anomalía de prospección / Prospecting anomaly** para la señal indirecta del escáner. De acuerdo con D-047, la primera señal solo indica una zona/dirección probable e intensidad aproximada; no debe presentarse como «Yacimiento encontrado» ni revelar coordenadas exactas, profundidad o reserva. Una anomalía puede orientar la búsqueda, pero no confirma por sí sola la presencia, composición ni cantidad de un depósito.

La propuesta distingue ocurrencia mineral, yacimiento, recurso mineral, reserva mineral en sentido económico, reserva interna del bloque (contador de juego según D-021) y cantidad accesible. La reserva interna por bloque es una abstracción de jugabilidad y no una certificación minera profesional. Para la interfaz se utiliza «Contenido restante / Remaining contents» al mostrar el contador de un bloque, evitando que el jugador confunda ese valor con una reserva minera económicamente recuperable. D-046 ya utiliza «depósito mineral» como término general. D-019, D-038, D-047 y parte del texto explicativo anterior usaron «veta» con un alcance más amplio. D-071 aprueba esta convención visible y armoniza la nomenclatura futura sin cambiar las mecánicas de D-046/D-047 ni reescribir decisiones históricas.

También deben mantenerse diferenciados:
- Roca común / piedra extraída.
- Bloque mineralizado / objeto de mena o mineral extraído.
- Carbón / carbón vegetal / coque / carbono.
- Cuarzo / sílice / silicio.
- Bauxita / alúmina / aluminio.
- Caliza / cal / cemento / concreto.
- Recurso / reserva / veta / depósito / afloramiento.

La nomenclatura aprobada está documentada en `docs/TERMINOLOGY_AND_LOCALIZATION.md`. El CSV conserva sus 118 claves e IDs; D-070 solo modifica las etiquetas visibles existentes de la celda de roca común y la celda de carbón, y las pruebas de localización comprueban esos nombres. R-020 queda aprobada por D-071 y no modifica las mecánicas de D-046/D-047.


#### Tamaño de los depósitos y progresión por distancia — decisión D-046

El propietario ha aprobado el modelo D-046: depósitos tridimensionales pequeños, medianos y grandes, con una reserva total definida por sus bloques mineralizados y una progresión probabilística de riqueza conforme aumenta la distancia desde la aparición. El afloramiento visible se trata como una pista, no como una medida exacta del depósito.

**Modelo de depósito tridimensional**

- Un depósito mineral es un cuerpo geológico tridimensional formado por bloques mineralizados y, cuando corresponda, roca normal o material de relleno. Puede ramificarse, estrecharse, cambiar de grosor o quedar parcialmente enterrado. Su morfología se describirá con un término específico cuando se defina (por ejemplo, veta, estratiforme, masiva o diseminada).
- Cada bloque mineralizado conserva su propia reserva interna, como ya establecen D-019 y D-021.
- La reserva total del depósito es la suma de las reservas de todos sus bloques mineralizados. No se crea una segunda reserva abstracta desconectada del terreno.
- Las categorías **pequeña, mediana y grande** se clasifican por la reserva total recuperable del cuerpo geológico, no por el área que se ve en la superficie.
- El **afloramiento** es únicamente la parte del depósito que queda expuesta. Su tamaño visible puede ofrecer una pista sobre la formación, pero no garantiza por sí solo cuánto mineral continúa bajo tierra.
- La profundidad de la cobertura de roca, la forma del depósito y su continuidad deben ser características independientes del tamaño. Un depósito grande y profundo puede requerir más trabajo de acceso que uno mediano y superficial.

La razón para separar afloramiento y reserva es importante para D-045: la perforadora puede retirar roca común antes de alcanzar mena. Por tanto, un depósito enterrado puede ser explotable aunque no se vea mineral en la superficie, siempre que el jugador tenga indicios suficientes para elegir dónde perforar o pueda realizar una prospección.

**Progresión espacial aprobada por D-046**

D-046 establece un gradiente radial **probabilístico y gradual** medido horizontalmente en X/Z desde la posición real de aparición del jugador, no desde el origen matemático del planeta. El punto de aparición puede estar desplazado hasta 1.000 bloques del centro según D-041.

- La zona inicial debe contener suficientes recursos pequeños y medianos de hierro y cobre, además de piedra y madera disponibles, para que el jugador pueda completar la primera fundición y perforadora sin emprender una expedición extensa.
- A mayor distancia, aumenta la reserva total esperada y la probabilidad de encontrar formaciones grandes.
- No se garantiza que cada yacimiento más lejano sea mayor que el anterior. Seguirán apareciendo depósitos pequeños en regiones remotas y, ocasionalmente, depósitos grandes relativamente cerca.
- Los depósitos siguen una distribución determinista basada en la semilla y las coordenadas del mundo (D-038). El gradiente se aplica desde la generación; no genera yacimientos minerales nuevos por progreso.
- La frecuencia de depósitos, el volumen del cuerpo y la reserva de cada bloque son parámetros de generación distintos. No deben crecer todos automáticamente al mismo ritmo.

**Qué aporta cada referente**

- Factorio separa explícitamente la frecuencia de los parches, el tamaño físico de cada parche y la riqueza por bloque. Su documentación indica que la riqueza aumenta con la distancia desde el área inicial y que la zona inicial garantiza parches de carbón, hierro, cobre y piedra. Es un precedente útil para un gradiente de riqueza que no exige que cada parche individual sea mayor.
- Minecraft muestra que una veta puede formar una red tridimensional ramificada mezclada con roca de relleno y quedar expuesta solo donde cruza una cueva. Es una referencia útil para separar el afloramiento visible del cuerpo subterráneo completo.
- El USGS modela tamaño (tonelaje) y ley/concentración de los depósitos como variables estadísticas. Sus investigaciones muestran que su relación depende del tipo de depósito: no es correcto asumir que todos los depósitos grandes son automáticamente de menor ley o que todos son más ricos por bloque.

Referencias:
- Factorio — Map generator: https://wiki.factorio.com/Map_generator
- Minecraft — Ore veins: https://minecraft.wiki/w/Ore_vein
- USGS — Statistical approaches for modeling correlated grade and tonnage distributions (2025): https://www.usgs.gov/publications/statistical-approaches-modeling-correlated-grade-and-tonnage-distributions-and
- USGS — Grade and Tonnage Relationships Among Copper Deposits: https://www.usgs.gov/publications/grade-and-tonnage-relationships-among-copper-deposits

**Estado:** modelo aprobado por D-046. No se fijan todavía umbrales de reserva, distancias, porcentajes ni cantidades por bloque; esos valores se determinarán mediante especificación y balance.

#### Existencia física y generación del mundo — decisión D-038

**Los recursos no aparecen cuando el jugador desbloquea una tecnología.** Los depósitos minerales y recursos aprobados para el planeta forman parte de su distribución geológica determinada desde la generación de la partida (D-038).

- Los yacimientos de hierro, cobre, carbón y otros recursos tienen ubicaciones establecidas por las reglas de generación del planeta.
- Un recurso puede estar enterrado, cubierto por roca, en otra región, en una capa profunda o en una zona difícil de alcanzar. Que el jugador no lo haya descubierto no significa que no exista.
- El recurso se vuelve visible cuando el jugador expone el depósito mediante exploración o excavación, o cuando un sistema de información/escáner permite localizarlo.
- Los desbloqueos tecnológicos pueden mejorar la información del escáner, revelar datos de composición o pureza, aumentar el alcance, permitir llegar a nuevas zonas o hacer viable el procesamiento industrial. **Nunca crean un yacimiento que antes no existía.**
- Si el mundo utiliza generación de regiones bajo demanda para ahorrar memoria, la ubicación de sus recursos debe derivarse de forma determinista de los parámetros y la semilla del mundo. Al visitar una región por primera vez se calcula su contenido previsto; no se genera un depósito como recompensa de una tecnología.
- Los cambios que realice el jugador —bloques agotados, túneles y excavaciones— deben persistir, de acuerdo con la decisión D-021.

Por tanto, “descubrimiento progresivo” significa que el jugador conoce, localiza, alcanza y aprende a aprovechar los recursos gradualmente. No significa que el planeta vaya creando depósitos nuevos a medida que avanza la partida.

#### Distribución espacial y acceso

La propuesta es que hierro, cobre, madera y piedra sean localizables en la región inicial o en sus alrededores. El carbón y otros recursos también existirán desde el principio, pero podrán encontrarse en zonas más alejadas, yacimientos enterrados o mantos/capas geológicas diferentes. La geografía debe ofrecer indicios físicos —formaciones rocosas, afloramientos, coloración, cuevas y otros— para que la exploración tenga valor además del escáner.

No se debe garantizar que el jugador vea todos los recursos al salir de la cápsula: los depósitos enterrados o lejanos no son visibles desde la superficie. Pero su presencia y ubicación potencial ya forman parte de la geología del planeta.

#### Separación de conceptos

El GDD distinguirá:
1. **Recursos naturales:** lo que existe en el planeta y puede extraerse (menas, madera, roca, agua, carbón y otros).
2. **Materiales procesados:** resultados de transformar recursos (lingotes, vidrio, cemento, combustibles preparados, aleaciones).
3. **Componentes fabricados:** piezas usadas para construir máquinas, módulos e infraestructura (placas, barras, conductores, engranajes, carcasas, circuitos y otros).

No se aprobarán placas, barras, engranajes ni otras recetas hasta saber qué máquinas, módulos e instalaciones requiere la progresión inicial.

#### Fuentes de referencia

- Factorio: la semilla y los parámetros de generación determinan el terreno y la distribución de parches de recursos: https://wiki.factorio.com/Map_generator
- Satisfactory: los nodos de recursos tienen localizaciones en el mundo; el escáner puede descubrir/indicar determinados tipos de recursos tras desbloquear capacidades, aunque los nodos ya forman parte del mapa: https://satisfactory.wiki.gg/wiki/Resource_Node ; https://satisfactory.wiki.gg/wiki/Resource_Scanner
- Minecraft: las vetas minerales se generan como agrupaciones de bloques durante la generación del terreno: https://minecraft.wiki/w/Ore_(feature)
- USGS: usos del cobre, caliza y sílice en aplicaciones eléctricas, cemento y vidrio: https://www.usgs.gov/centers/national-minerals-information-center/copper-statistics-and-information/ ; https://www.usgs.gov/programs/mineral-resources-program/do-we-take-minerals-granted



### 7.13.1 Taxonomía de materiales y cadenas industriales — R-021, propuesta

R-021 propone ordenar el catálogo en familias funcionales que describen la procedencia y el papel de cada objeto o material. Las familias son una clasificación, **no una secuencia obligatoria**: una cadena puede saltarse etapas cuando no aporten una decisión útil.

| Grupo | Familia funcional | Ejemplos actuales o candidatos | Función |
|---|---|---|---|
| 1 | Fuentes naturales del mundo | Yacimientos minerales, vetas, mantos, árboles, cuerpos de agua y depósitos de fluidos | Entidades y formaciones que existen en el planeta antes de ser extraídas o recolectadas. No son necesariamente objetos de inventario. |
| 2 | Recursos extraídos o recolectados | Mineral de hierro, Mineral de cobre, Carbón, Piedra, Madera y, si se incorpora, Agua | Productos que el jugador obtiene del mundo y puede almacenar, transportar o consumir. Los nombres iniciales aprobados se rigen por D-070. |
| 3 | Productos de preparación o beneficio (opcionales) | Mineral triturado, material lavado, fracciones clasificadas o concentrado | Preparar el recurso, separar mena de ganga, mejorar la ley o habilitar una ruta alternativa. No se exige por realismo ni para cada recurso. |
| 4 | Materiales industriales procesados | Lingotes, metales refinados, aleaciones, vidrio, cemento, concreto, polímeros y combustibles preparados | Sustancias obtenidas mediante procesos térmicos, químicos o físicos con una propiedad o uso distinto al recurso original. |
| 5 | Materiales semielaborados | Placas, barras o varillas, alambres, cables, tubos y perfiles | Formas de material que facilitan fabricación, montaje o construcción. Cada forma debe tener una diferencia funcional o física clara. |
| 6 | Componentes fabricados | Engranajes, bobinas, circuitos electrónicos, carcasas y mecanismos | Piezas con una función mecánica, eléctrica, electrónica o estructural definida. |
| 7 | Conjuntos, equipos y máquinas | Módulos del robot, sensores ensamblados, unidades de control, máquinas e infraestructura | Productos integrados que cumplen una función completa; una máquina colocable no es lo mismo que un componente de inventario. |

Los **estados físicos y el tipo de transporte** son atributos transversales, no etapas de producción: un recurso o producto puede ser sólido, líquido o gaseoso y requerir inventarios, depósitos, tuberías o recipientes distintos. La energía es un flujo o reserva cuantificada del sistema, no un objeto material que deba entrar automáticamente en el inventario. Los fluidos y productos químicos —agua, petróleo crudo, ácidos y soluciones— solo se incorporarán cuando una función de proceso concreta los justifique. Los subproductos y residuos —por ejemplo, escoria, relaves o chatarra— también son salidas laterales y solo se representarán como objetos si tienen una función jugable, ambiental o de reciclaje.

#### Convenciones para distinguir objeto, material, bloque y máquina

- **Bloque voxel:** celda espacial del mundo que ocupa una posición de la cuadrícula de 1 m y puede ser parte del terreno o de una construcción.
- **Objeto de inventario:** unidad transportable, apilable o consumible en inventario, cinta o almacenamiento. Un lingote, una placa, un alambre o un engranaje son objetos, no bloques voxel por defecto.
- **Material:** sustancia representada por un objeto o empleada como ingrediente de una receta; puede ser sólido, fluido o combustible.
- **Componente:** pieza fabricada que cumple una función mecánica, eléctrica, electrónica o estructural.
- **Máquina o construcción:** entidad colocada en el mundo con una huella definida por la cuadrícula y una geometría visual que puede ocupar uno o varios bloques de altura/anchura. Su aspecto no tiene que ser un cubo perfecto. No se debe convertir cada placa, lingote o componente en una construcción voxel.

Esta separación conserva la lógica del mundo voxel y evita que los nombres de los ítems determinen automáticamente la forma física de las máquinas.

#### Primera cadena industrial: qué está fijado y qué sigue siendo candidato

El GDD ya establece que la primera fundición convierte mineral metálico en lingotes (D-027), que el Horno de piedra utiliza madera como combustible inicial (D-031/D-033/D-034), y que hierro y cobre tienen funciones principales diferentes (D-036/D-040).

| Cadena | Estructura de diseño | Estado |
|---|---|---|
| Hierro | Mineral de hierro → fundición → Lingote de hierro → materiales/componentes mecánicos | El paso a lingote está previsto en D-027. Placa, barra/varilla y engranaje son candidatos de R-021; recetas y orden no aprobados. |
| Cobre | Mineral de cobre → fundición → Lingote de cobre → conductor/componente electrónico → sensor y módulos del robot | El cobre tiene función temprana en sensores y módulos (D-040). Placa, alambre, cable, bobina y circuito son candidatos, no una lista obligatoria. |
| Madera | Madera → combustible directo de la primera fundición y perforadora | Uso directo inicial aprobado por D-034. Tablones, carbón vegetal o biomasa quedan para etapas posteriores si aportan ventajas reales. |
| Piedra | Roca común → Piedra → material de construcción o componente | La salida Roca común → Piedra está aprobada por D-045/D-070. Bloques/ladrillos de piedra solo se añadirán si existe una función de construcción específica. |
| Carbón | Carbón → combustible de expansión; futuros productos de carbono solo si desbloquean una función | El carbón es extraíble desde el comienzo, pero su aprovechamiento industrial es posterior (D-033/D-039). Coque, carbón vegetal y carbono no son equivalentes y no están aprobados como cadena. |

La matriz de prioridades de `docs/RESOURCE_AND_MATERIAL_CATALOG.md` recomienda mantener hierro, cobre, madera y piedra como núcleo; carbón como expansión por descubrimiento; caliza y agua como condicionales; y los recursos avanzados solo cuando una cadena los necesite. Esta es una recomendación R-021, no una nueva aprobación de recursos ni un cambio a D-037.

La primera perforadora debe poder construirse antes de que la minería industrial esté operativa y sin recetas circulares. Ningún material candidato de R-021 se debe introducir como requisito del primer ciclo hasta verificar que el jugador puede obtenerlo antes de necesitarlo.

**Comprobación de dependencias — propuesta R-021:** el primer ciclo debe poder comenzar con recolección manual de madera, piedra y minerales accesibles; un Horno de piedra alimentado directamente con madera; fundición inicial a lingotes; fabricación manual de los componentes estrictamente necesarios para la perforadora; y puesta en marcha de esta con combustible disponible desde el inicio. La perforadora debe mantener la extracción y el buffer mixto sin exigir una red logística para la primera demostración de automatización. Estos límites protegen D-027, D-033 a D-045 y D-035; las recetas exactas y sus cantidades siguen pendientes.

El carbón existe desde la generación y el módulo inicial puede extraerlo si el jugador lo encuentra (D-033, D-038 y D-039). Su posición en una «primera expansión» describe el ritmo de descubrimiento, no un bloqueo tecnológico. El uso electrónico del cobre para sensores y módulos debe avanzar antes de la red eléctrica (D-040/D-047). Como recomendación de progresión aún no aprobada, conviene que la rama del primer sensor sea paralela a la fabricación de la perforadora, salvo que se justifique expresamente que el sensor sea un requisito para una mejora posterior.

#### Formas de materiales y nomenclatura candidata

- **Placa / Plate:** pieza metálica plana fabricada. «Placa de hierro / Iron plate» y «Placa de cobre / Copper plate» son candidatos para construcción y fabricación; son objetos de inventario, no bloques.
- **Barra / Bar o varilla / Rod:** pieza sólida alargada. Elegir el nombre según la geometría del modelo. No crear una barra y una varilla como ítems distintos si solo cambia la palabra.
- **Alambre / Wire:** conductor metálico fino. **Cable / Cable:** conjunto de conductores preparado o aislado. Si el juego no necesita distinguirlos por aspecto, función o receta, usar un solo producto y evitar un paso artificial.
- **Tubo / Pipe:** pieza hueca para conducir fluidos; no es una barra sólida. Solo incorporarla cuando exista un sistema de fluidos.
- **Engranaje / Gear:** pieza dentada de transmisión, no sinónimo de mecanismo completo.
- **Circuito electrónico / Electronic circuit:** componente funcional. «Placa de circuito / Circuit board» será otro término solo si el soporte físico se representa como objeto separado.
- **Fundición / Smelting:** proceso de extraer/transformar el metal por calor. **Refinado / Refining**, **aleación / Alloying**, **fabricación / Fabrication** y **ensamblaje / Assembly** son procesos diferentes. «Horno» nombra una máquina; «fundición» nombra el proceso o, si el contexto lo requiere, la instalación industrial.

#### Criterio para admitir un nuevo material o componente

Cada candidato debe justificar su presencia en todos estos aspectos antes de aprobarse:
1. **Función:** qué problema resuelve o qué capacidad habilita.
2. **Recetas:** qué entradas y salidas utiliza y por qué no puede resolverse con un objeto existente.
3. **Progresión:** en qué etapa aparece y qué desbloqueo justifica.
4. **Máquinas:** qué equipo lo produce o consume y por qué necesita una máquina nueva o un proceso distinto.
5. **Logística:** volumen, apilamiento, almacenamiento, flujo y transporte que introduce.
6. **Visual:** silueta, materialidad e icono reconocibles respecto a otros ítems.
7. **Localización:** nombre natural y consistente en español latinoamericano e inglés.
8. **Complejidad:** coste adicional de inventario, recetas, traducción, pruebas y balance comparado con el beneficio jugable.

Un candidato debe descartarse o fusionarse con otro si su única función es añadir un paso a una receta. Las etapas de trituración, lavado, concentración, refinado, aleación o moldeo solo se incorporarán si crean una elección significativa, una alternativa de rendimiento/consumo, un subproducto útil o un requisito tecnológico justificable.

#### Referentes y alcance

Factorio presenta cadenas básicas legibles como mineral → lingote/placa → componente, y Satisfactory muestra la importancia de tasas de entrada/salida y proporciones entre máquinas. Son precedentes de claridad, no recetas para copiar. La metalurgia real incluye preparación/beneficio para separar mineral útil de ganga, pero no todos los minerales ni todas las rutas necesitan el mismo tratamiento.

Referencias de consulta:
- Factorio — Iron plate: https://wiki.factorio.com/Iron_plate
- Factorio — Copper plate: https://wiki.factorio.com/Copper_plate
- Factorio — Electronic circuit: https://wiki.factorio.com/Electronic_circuit
- Satisfactory — Production line: https://satisfactory.wiki.gg/wiki/Production_line
- Satisfactory — Iron Rod (localización española «Barra de hierro»): https://satisfactory.wiki.gg/wiki/Iron_Rod/es
- Satisfactory — Wire: https://satisfactory.wiki.gg/wiki/Wire
- Copper Development Association — Product Forms (plate, rod, sheet, tube, wire): https://www.copper.org/resources/suppliers/product_forms.php

**Estado de R-021:** propuesta de taxonomía y criterios de aprobación. No aprueba nuevos minerales, materiales, componentes, recetas, cantidades, tiempos, máquinas ni tecnologías.


### 7.14 Dimensiones del mundo y sistema de coordenadas — decisión D-041

El mundo del planeta principal es **finito**, aunque lo bastante grande como para que en la práctica parezca casi inabarcable.

#### Dimensiones horizontales

- El límite horizontal es una **circunferencia centrada en el origen X=0, Z=0**, con un radio aproximado de **30.000.000 de bloques (30.000 km)**.
- La frontera se determina por la distancia horizontal al origen en el plano X/Z. La altura Y no modifica la distancia horizontal; los límites verticales son independientes y todavía deben definirse.
- Un punto pertenece al mundo si su distancia horizontal al origen no supera el radio establecido. Por tanto, el borde no forma un cuadrado: las posiciones diagonales alcanzan el límite cuando su distancia radial total llega a 30.000.000 de bloques.
- El tratamiento visual y físico de la frontera todavía debe concretarse.

#### Origen y ejes

El origen horizontal del mundo es X=0, Z=0, y el origen completo de coordenadas es **(0, 0, 0)**.

| Eje | Significado | Sentido positivo | Sentido negativo |
|---|---|---|---|
| X | Este / oeste | Este (+) | Oeste (-) |
| Y | Altura | Arriba (+) | Abajo (-) |
| Z | Sur / norte | Sur (+) | Norte (-) |

El nivel del mar está fijado en **Y=63**. Y representa altura, no una distancia horizontal desde el centro.

Ejemplo aprobado: **X=100, Y=70, Z=-200** significa 100 bloques al este del origen, una altura de 70 y 200 bloques al norte del origen.

#### Zona de inicio

El jugador comienza dentro de un radio de **1.000 bloques alrededor del origen (0, 0, 0)**. Para el diseño inicial se interpreta como un radio horizontal medido en el plano X/Z; la coordenada Y del punto de aparición corresponde a la altura válida del terreno donde se coloca al robot. La zona inicial deberá proporcionar acceso razonable a los recursos básicos y permitir que el jugador aprenda el ciclo industrial.

#### Forma de la frontera horizontal — decisión D-042

El propietario ha elegido la **opción B: frontera circular**. El mundo tiene un límite horizontal circular centrado en el origen, con un radio aproximado de 30.000.000 de bloques en el plano X/Z. La distancia se mide desde (X=0, Z=0), independientemente de la altura Y. No se utiliza un límite cuadrado alineado con los ejes ni una esfera tridimensional.

Los límites verticales mínimo y máximo de Y quedan fuera de esta decisión y deben definirse por separado.

#### Implicaciones técnicas para Android

Un mundo con coordenadas globales de ±30 millones de bloques no debe representarse utilizando directamente coordenadas globales de coma flotante de precisión simple para todos los objetos y cálculos físicos.

La arquitectura debe evaluar:
- **Coordenadas globales enteras:** guardar posiciones de bloques y regiones mediante coordenadas enteras con margen suficiente (preferiblemente enteros de 64 bits para la capa lógica y de guardado).
- **Regiones/chunks:** dividir el terreno en regiones identificadas por coordenadas globales y generar/cargar solo las cercanas al jugador.
- **Posiciones locales:** representar los objetos activos en un sistema local cercano al origen de escena, evitando pérdida de precisión lejos del centro.
- **Desplazamiento del origen (origin shifting):** mover el origen local de la escena cuando el jugador recorre grandes distancias, sin alterar las coordenadas globales ni los datos persistentes del mundo.
- **Generación determinista:** el contenido de las regiones se calcula usando la semilla de la partida y las coordenadas globales de la región. Cargar una región por primera vez no debe crear recursos según el progreso del jugador.
- **Persistencia por región:** los bloques agotados, excavaciones, construcciones y otras modificaciones se guardan asociadas a sus coordenadas/regiones globales.
- **Pruebas de precisión y rendimiento:** validar movimiento, colisiones, cámara, minería, streaming y guardado a distancias progresivas, incluyendo pruebas cercanas al límite del mundo y en dispositivos Android reales.

Godot documenta que los vectores de precisión simple pueden representar exactamente todos los enteros solo hasta ±16.777.216, por debajo de la distancia nominal del borde de Deepstar Foundry. También indica que su modo de coordenadas globales dobles tiene coste de memoria/rendimiento y puede no ser adecuado para móviles de gama baja; como alternativa menciona el desplazamiento del origen. La documentación de rendimiento recomienda cargar grandes mundos por regiones/tile bajo demanda.

Por tanto, si se utiliza Godot, no se debe asumir automáticamente que activar coordenadas dobles sea la solución adecuada para Android. La recomendación de arquitectura es mantener coordenadas globales enteras y transformar a coordenadas locales cercanas al jugador para física y renderizado. El motor concreto y la implementación deberán validarse mediante un prototipo.

Fuentes técnicas:
- Godot — Large world coordinates: https://docs.godotengine.org/en/stable/tutorials/physics/large_world_coordinates.html
- Godot — Optimizing 3D performance, large worlds: https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html
- Voxel Tools — Streams y persistencia: https://voxel-tools.readthedocs.io/en/latest/streams/
- Voxel Tools — VoxelLodTerrain: https://voxel-tools.readthedocs.io/en/latest/api/VoxelLodTerrain/



### 7.15 Primer ciclo industrial inicial — selección de la máquina D-043

El propietario ha elegido la **opción A: perforadora minera de combustión** como primera máquina de extracción automatizada (D-043). Esta elección cierra el tipo de máquina, pero no aprueba todavía su receta, dimensiones ni balance.

#### Recursos y productos del arranque

La base natural del primer ciclo se mantiene deliberadamente pequeña:

- **Mineral de hierro:** se extrae con el Módulo de minería y se funde para obtener lingotes de hierro, destinados a la construcción mecánica y estructural.
- **Mineral de cobre:** se extrae con el Módulo de minería y se funde para obtener lingotes de cobre, destinados a sensores del escáner y componentes electrónicos de módulos del robot (D-040).
- **Madera:** se obtiene con el módulo para la tala y sirve como combustible inicial, sin procesamiento previo (D-033 y D-034).
- **Roca común:** bloque natural del terreno que el Módulo de minería puede extraer desde el comienzo; al agotarse, produce el objeto **Piedra**, que podrá emplearse en construcción cuando se definan sus usos.
- **Carbón:** el Módulo de minería también puede extraerlo (D-039), pero no es requisito para arrancar la primera cadena; su uso como combustible de expansión llegará después de su descubrimiento y aprovechamiento.

No se añaden nuevos minerales al primer ciclo. Los yacimientos existen desde la generación del mundo (D-038), aunque el jugador tenga que encontrarlos o exponerlos.

#### Cadena de progresión propuesta

1. **Desembarco y exploración:** la cápsula aterriza, el robot sale con sus módulos básicos de picar y tala y el jugador toma el control.
2. **Obtención manual:** el jugador consigue Madera, Piedra, Mineral de hierro y Mineral de cobre mediante los módulos instalados. La recogida respeta el inventario y las reglas D-023.
3. **Primera fundición:** el jugador obtiene o fabrica una fundición básica y la alimenta con madera para transformar mena en lingotes.
4. **Fabricación manual:** el robot utiliza su menú para fabricar los elementos básicos necesarios para construir la primera perforadora, sin exigir una estación de fabricación previa (D-035).
5. **Primera automatización:** el jugador coloca la perforadora de combustión en un depósito accesible, la abastece de madera y observa cómo extrae mineral y modifica físicamente el terreno.
6. **Recogida de producción:** el mineral llega al buffer interno. Antes de disponer de logística, el jugador lo retira manualmente; una conexión logística futura permitirá la transferencia automática conforme a D-022.
7. **Ampliación:** la producción sostenida reduce el trabajo manual repetitivo y permite dedicar más tiempo a explorar, preparar nuevas ubicaciones y ampliar la extracción.

Esta cadena es la estructura de diseño del primer ciclo, no una afirmación de que ya esté implementada en un prototipo.

**Aplicación de D-072 al contenido del primer ciclo:** el Horno de piedra y la Perforadora minera de combustión deben construirse con una selección reducida de materiales y componentes que justifiquen su función. Las piezas visibles de sus modelos no se convertirán automáticamente en objetos de inventario. Placa de hierro, Engranaje y Circuito electrónico se mantienen como candidatos sujetos a demostrar usos concretos y reutilización; no son ingredientes aprobados. La evaluación preliminar está en `docs/RESOURCE_AND_MATERIAL_CATALOG.md`, sección 8.

#### Geometría de la primera perforadora — decisiones D-044 y D-045

La primera perforadora trabaja en **vertical descendente**. Se instala sobre la vertical de una zona geológica objetivo; el yacimiento puede estar enterrado bajo roca normal y no necesita estar completamente expuesta en la superficie. La cabeza de perforación avanza hacia abajo y modifica físicamente el terreno. Si el objetivo no contiene mena dentro de la profundidad operativa, la perforadora solo habrá extraído roca común; la profundidad máxima y la señal de final de perforación todavía deben especificarse.


Consecuencias de diseño:

- La colocación se realiza sobre la vertical de una zona objetivo. Esa zona puede estar indicada por un afloramiento, señales geológicas o el sensor de prospección inicial (D-047), que comunica dirección/zona probable e intensidad aproximada de una anomalía. No se exige que la mena esté expuesta ni se muestran coordenadas, profundidad o reserva exactas; el jugador interpreta la señal y confirma el objetivo mediante la perforación.
- La máquina no crea un depósito ni convierte roca común en mineral.
- **Perforación de roca normal — D-045:** la máquina puede retirar roca común/estéril para alcanzar depósitos enterrados. La roca normal extraída produce piedra; los bloques de mena producen el mineral correspondiente. Ambas salidas van al buffer interno. La máquina no convierte roca en mineral ni crea yacimientos.
- **Objetivo geológico — D-047:** el jugador debe tener un motivo para instalar la perforadora en un punto concreto. Desde el inicio puede interpretar indicios físicos; el primer sensor de cobre añade orientación hacia anomalías probables, sin garantizar que el depósito esté justo en el centro de la señal.
- Cada bloque mineral agotado desaparece y se convierte en espacio excavado, conservando D-020 y D-021.
- La excavación forma un pozo vertical cuyo diámetro/huella todavía no está decidido.
- No se exige una cinta transportadora ni una red logística para comenzar; la piedra de la roca de cobertura y las menas extraídas llegan al buffer interno.
- La orientación vertical y la perforación a través de roca común están aprobadas; el tamaño de la huella, la sujeción al terreno, la profundidad máxima y la organización del buffer mixto siguen pendientes.

Como referencia de legibilidad, Factorio utiliza una perforadora de combustión que trabaja sobre un área pequeña de recursos bajo la máquina. Deepstar Foundry adopta la claridad de esa relación espacial, pero no su extracción abstracta: aquí el pozo debe corresponder a bloques voxel concretos que se agotan y desaparecen. Satisfactory es un contraste útil porque su minero se instala sobre un nodo y descarga a cintas, pero sus nodos son fijos e inagotables; esa regla no se traslada a Deepstar Foundry.

Referencias:
- Factorio — Burner mining drill: https://wiki.factorio.com/Burner_mining_drill
- Factorio — Mining: https://wiki.factorio.com/Mining
- Satisfactory — Miner Mk.1: https://satisfactory.wiki.gg/wiki/Miner_MK1
- Satisfactory — Resource Node: https://satisfactory.wiki.gg/wiki/Resource_Node

#### Reglas de coherencia que protegen el arranque

- **Sin receta circular:** la primera fundición no puede exigir lingotes de hierro o cobre para existir. Su construcción inicial debe poder resolverse con recursos disponibles antes de la primera fundición —la piedra es el candidato natural— o debe estar disponible como instalación inicial. La receta exacta sigue pendiente.
- **Cobre con función, no como impuesto:** la perforadora de combustión es, en su versión inicial, una máquina mecánica. No se añadirá cobre a su receta salvo que una función sensora/electrónica concreta lo justifique. El primer cobre debe tener una salida temprana y comprensible en el escáner y en los módulos del robot, según D-040.
- **Combustible directo:** la madera cruda alimenta tanto la fundición inicial como la primera perforadora, sin exigir carbón vegetal, biomasa ni otra cadena previa.
- **Extracción persistente:** la perforadora agota reservas de bloques; los bloques agotados desaparecen y sus cambios sobreviven a guardado, carga y streaming (D-020 y D-021).
- **Sin logística obligatoria:** la primera perforadora puede producir usando su buffer interno aunque no haya cintas ni red logística. Si el buffer se llena, se detiene; la recogida manual permite completar el ciclo antes de desbloquear transporte.
- **Automatización real:** la perforadora debe extraer a una tasa superior a la minería manual y liberar al jugador de mantener la acción de picar. No se fijan aún valores numéricos.

#### Detalles todavía no aprobados

- La receta y los componentes exactos de la fundición básica y de la perforadora.
- La huella, el alcance y la forma de seleccionar el punto de perforación.
- La separación o prioridad de los espacios del buffer para piedra y varios tipos de mena.
- La capacidad y organización del buffer mixto (piedra y menas), el consumo de madera, la tasa de extracción y la presentación de sus estados.
- El dispositivo físico, la receta, el alcance, la interfaz, la resolución y el comportamiento cuantitativo del sensor inicial de prospección.
- La división de lotes y los valores de inventario, reservas y balance.

La especificación de estos detalles debe continuar dentro del mismo entregable. No se abrirán sistemas de electricidad, cintas transportadoras, tecnologías avanzadas ni otros recursos para resolver artificialmente el primer ciclo.



### 7.16 Prospección y selección de objetivos de perforación — decisión D-047

D-044 y D-045 permiten que la primera perforadora alcance un yacimiento enterrado bajo roca común. Para que esta capacidad sea jugable, el jugador necesita motivos para escoger un punto de perforación; no debe colocar máquinas al azar ni recibir coordenadas perfectas de todos los depósitos desde el comienzo.

**Hechos y precedentes de investigación**

- La exploración geológica real combina varios tipos de indicios. El USGS distingue información geológica (tipo de roca, estratigrafía y estructuras), geoquímica (muestras de suelo, roca y agua) y geofísica (respuestas magnéticas, gravitacionales, eléctricas y sísmicas). Estas señales permiten identificar zonas favorables y anomalías, pero no equivalen por sí solas a conocer con certeza la ubicación, el volumen y la ley de un depósito.
- El USGS explica que los estudios geofísicos pueden identificar contrastes y estructuras bajo la superficie, y que los estudios geoquímicos de sedimentos pueden ayudar a dirigir la exploración hacia la fuente de una anomalía. Son indicios que reducen la incertidumbre, no una garantía automática de mineral explotable.
- Satisfactory usa un escáner que señala la dirección y distancia de los tres nodos o grupos de recursos más cercanos del tipo seleccionado. La disponibilidad de tipos de recurso se amplía mediante hitos. Es un buen ejemplo de información direccional progresiva, aunque sus nodos no se agotan como los bloques mineralizados que componen los yacimientos voxel de Deepstar Foundry.
- El radar de Factorio revela terreno y zonas del mapa por etapas de exploración, pero no funciona como detector exacto de mineral enterrado. Esto muestra la diferencia entre conocer el territorio y conocer el subsuelo.

**Alternativas**

1. **Solo indicios de superficie:** afloramientos, capas visibles, fragmentos minerales, coloraciones y formaciones geológicas permiten inferir dónde podría haber mineral. Es inmersivo y no exige crear una herramienta temprana, pero ofrece poca ayuda para depósitos totalmente enterrados.
2. **Escaneo exacto desde el comienzo:** un sensor señala directamente la ubicación del yacimiento, su tipo y quizá su profundidad. Es cómodo y claro, pero puede convertir la exploración en seguir marcadores y reducir la incertidumbre geológica.
3. **Método híbrido progresivo — opción C elegida (D-047):** los indicios físicos ayudan desde el inicio; un primer sensor con componentes electrónicos basados en cobre informa de la dirección o zona probable y de la intensidad aproximada de una anomalía, sin revelar coordenadas exactas, volumen ni profundidad. Las mejoras posteriores del escáner añaden precisión, estimaciones y representación estratégica en el mapa.

**Recomendación**

La alternativa 3 queda aprobada como D-047. Encaja con D-005, D-006 y D-040: el cobre obtiene una función temprana en la electrónica del sensor, la exploración sigue siendo relevante y el escáner evoluciona desde información limitada hasta capacidades estratégicas. También ofrece una salida jugable para orientar la perforadora vertical hacia depósitos enterrados.

La señal representa una anomalía geológica, no una identificación infalible de mena. En la prospección real, los métodos geofísicos miden propiedades físicas —por ejemplo, magnetismo, conductividad, polarizabilidad o densidad— que pueden señalar contrastes en el subsuelo, pero una anomalía no identifica por sí sola qué roca o mineral la produce. Deepstar Foundry simplificará esos datos para ofrecer una lectura jugable; el tipo de señal y los materiales detectables deberán tener coherencia interna.

El primer sensor no debe garantizar que exista un yacimiento mineral justo en el centro de la anomalía. Podría señalar una zona geológica probable; el jugador tendría que interpretar la señal, elegir dónde perforar y confirmar el hallazgo al excavar. La señal debe derivarse de los datos geológicos generados desde el inicio del mundo (D-038 y D-046), no de yacimientos creados al activar el escáner.

**Estado:** decisión D-047 aprobada por el propietario (opción C) el 10 de diciembre de 2026. La dirección de diseño está cerrada; siguen pendientes el dispositivo físico, su receta, alcance, interfaz, resolución, tipos de señal, precisión cuantitativa y capacidades concretas de las mejoras. Estos detalles se definirán dentro del primer ciclo industrial y no deberán revelar coordenadas, profundidad ni reserva exacta en la etapa inicial.

Referencias:
- USGS — Assessing Mineral Resources: https://www.usgs.gov/programs/mineral-resources-program/science/assessing-mineral-resources
- USGS — Geophysical Mapping: https://www.usgs.gov/special-topics/earth-mri/geophysical-mapping
- USGS — Stream sediment geochemistry in mineral exploration: https://pubs.usgs.gov/publication/70279228
- Satisfactory — Resource Scanner: https://satisfactory.wiki.gg/wiki/Resource_Scanner
- Geological Survey of Ireland — Geophysical Methods: https://gsi.ie/programmes-projects/minerals/minerals-activities/mineral-exploration-how-its-done/geophysical-methods/
- Minnesota Department of Natural Resources — Exploring for Nonferrous Metallic Minerals: https://www.dnr.state.mn.us/lands_minerals/metallic_nf/explore.html
- Society of Economic Geologists — Mineral Exploration: Discovering and Defining Ore Deposits: https://pubs.geoscienceworld.org/segweb/books/book/2814/chapter/152886898/Mineral-Exploration-Discovering-and-Defining-Ore
- Factorio — Radar: https://wiki.factorio.com/Radar


### 7.17 Catálogo de fabricación inicial y logística temprana — propuesta R-007

Esta propuesta describe una posible etapa temprana de progresión dentro del juego completo. No decide por sí misma qué contenido entrará en la primera versión comercial, demo o acceso anticipado; esa selección se realizará después del diseño integral de sistemas.

El propietario propone que el jugador pueda fabricar desde las primeras etapas, mediante el menú de fabricación básica del robot, los siguientes elementos industriales:

- **Perforadora minera de combustión:** el jugador puede fabricar una o varias; no existe un límite artificial de una sola máquina. La cantidad estará limitada por los materiales, el espacio disponible, el combustible, los yacimientos y la capacidad de gestionar sus salidas. La máquina mantiene la geometría vertical y las reglas de excavación voxel aprobadas en D-043, D-044 y D-045.
- **Horno de piedra:** primera instalación de fundición, alimentada con madera. Su receta debe poder fabricarse antes de disponer de lingotes de hierro o cobre; la piedra es el material base candidato para evitar una dependencia circular.
- **Cinta transportadora básica:** permite mover objetos entre puntos de la fábrica sin exigir que el jugador los transporte uno por uno.
- **Insertador a combustión:** único modelo de Insertador disponible en esta etapa y el más lento de la familia. Tendrá orientación fija, recogerá objetos desde su lado posterior y los colocará delante. Podrá transferir artículos entre cintas, extraerlos de máquinas o almacenamientos e introducirlos en máquinas o almacenamientos.

La disponibilidad temprana de estas recetas no significa que el jugador pueda fabricarlas gratuitamente ni que todas se construyan antes de fundir mineral. Las recetas aparecerán desde el comienzo, pero requerirán los materiales adecuados. La primera fundición debe poder construirse con recursos previos a los lingotes; las piezas mecánicas de la perforadora, las cintas y los insertadores podrán aprovechar el hierro ya fundido. El cobre se reservará para electrónica/sensores y otras funciones justificadas, no se añadirá a piezas puramente mecánicas sin motivo.

**Cadena logística ilustrativa que permitiría esta propuesta:** almacenamiento de salida de la perforadora → Insertador a combustión → Cinta transportadora → Insertador → Horno de piedra. La salida del horno podría transferirse a otra cinta o almacenamiento mediante otro insertador. Esta secuencia es un ejemplo de uso, no una configuración obligatoria ni una decisión definitiva de conexión.

La propuesta conserva el buffer interno aprobado en D-022 y D-045: la perforadora puede trabajar sin cintas ni insertadores conectados, y el buffer evita que la máquina dependa de una logística perfecta para operar. Cuando haya logística, los insertadores podrán retirar el contenido del buffer. La producción deberá detenerse de forma legible si el buffer se llena.

**Puntos de diseño que requieren cierre antes de aprobar R-007:**

- **Cintas sin consumo energético — D-048:** las cintas transportadoras básicas funcionan continuamente sin electricidad ni combustible. Esto permite construir transporte desde la primera etapa industrial sin introducir una red eléctrica ni una cadena de combustible para mover las cintas. Su velocidad, capacidad, coste y posibles versiones mejoradas siguen pendientes de balance.
- **Alimentación del insertador — D-049:** la reserva interna y la entrada de combustible independiente ya están aprobadas. Siguen pendientes su capacidad, tipos de combustible, consumo y especificación física.
- **Salida mixta de piedra y menas — R-009:** el divisor con filtros se incorpora como herramienta de clasificación en la arquitectura propuesta. Aún hay que diseñar la secuencia de divisores, el comportamiento ante bloqueos y la interacción con los buffers e insertadores.
- Si los insertadores pueden reconocer los tipos de objetos aceptados por una máquina y dejar pasar los demás, evitando atascos innecesarios.
- Las recetas, cantidades, velocidad y alcance de las cintas e insertadores.

**Precedentes de investigación:** la documentación de Factorio describe los insertadores con orientación fija que recogen por detrás y depositan delante, y su uso para mover objetos entre cintas, máquinas y almacenamientos. Su modelo Burner inserter es el inicial más lento, emplea combustible y no consume mientras está inactivo; tiene además comportamientos propios de autoabastecimiento que Deepstar Foundry no necesita copiar literalmente. Las cintas de Factorio funcionan sin energía, lo que demuestra una forma de introducir logística antes de una red eléctrica. Su guía de inicio presenta la combinación de perforadora de combustión y horno de piedra como una primera cadena de producción.

Referencias:
- Factorio — Inserters: https://wiki.factorio.com/Inserters
- Factorio — Burner inserter: https://wiki.factorio.com/Burner_inserter
- Factorio — Belt transport system: https://wiki.factorio.com/Belt_transport_system
- Factorio — Quick Start Guide: https://wiki.factorio.com/Quick_Start_Guide
- Factorio — Stone furnace: https://wiki.factorio.com/Stone_furnace

**Estado:** propuesta R-007 presentada por el propietario el 10 de diciembre de 2026; describe una etapa de progresión temprana, pero su integración en la arquitectura logística completa sigue en evaluación. D-048 define el funcionamiento energético de las cintas básicas y D-049 define la alimentación de insertadores. Recetas, cantidades, velocidades, capacidades y la cadena logística completa siguen pendientes.

---

### 7.18 Alimentación de los insertadores a combustión — decisión D-049

El insertador inicial funciona con combustible, por lo que la fábrica necesita una forma clara de suministrarlo. Se estudiaron tres alternativas:

1. **Recarga manual permanente:** el jugador abre cada insertador y carga su reserva interna a mano. Es sencilla, pero convierte el crecimiento de la fábrica en una tarea repetitiva y no aprovecha la automatización que el propio juego ofrece.
2. **Autoabastecimiento desde el flujo normal:** cuando se queda sin combustible, el insertador toma un objeto combustible del mismo punto por donde recoge los productos. Es cómodo y tiene un precedente en Factorio, pero puede consumir por error materiales que el jugador pretendía transportar. Además, un insertador que retira lingotes de un horno no encontrará combustible en la salida del horno.
3. **Reserva interna con entrada de combustible separada — aprobada en D-049:** cada insertador tiene una reserva interna y una entrada de combustible independiente de la pinza que mueve productos. Al principio el jugador puede cargarlo manualmente desde su inventario. Después, otro insertador puede introducir combustible en esa entrada desde una cinta dedicada. Esto permite automatizar el abastecimiento sin que los insertadores consuman objetos del flujo principal.

**Comportamiento energético aprobado en D-049:** el insertador no consume combustible mientras está inactivo. La reserva se utiliza para realizar los movimientos de trabajo. Si se agota, el brazo se detiene y muestra un estado de falta de combustible; conserva el objeto que tenga sujeto, sin perderlo ni destruirlo. La capacidad de la reserva, los tipos de combustible aceptados y el coste de energía por ciclo se ajustarán durante el balance.

**Arranque de la automatización de combustible:** según D-049, al comienzo el jugador carga manualmente los insertadores que coloca. Cuando quiera automatizar el suministro, construye una línea específica de madera (y otros combustibles cuando estén disponibles) y un Insertador a combustión abastece la entrada de combustible de los demás. El primer insertador de esa cadena se carga manualmente para evitar una dependencia circular. Un insertador que descarga lingotes del horno también recibe combustible por su entrada separada, no desde los lingotes.

**Relación con D-048:** las cintas básicas no consumen energía ni combustible. La línea dedicada de combustible transporta objetos combustibles, pero la cinta no los quema; cada insertador los consume únicamente al incorporarlos a su reserva interna y usarlos para trabajar.

**Precedente investigado:** en Factorio, el insertador de combustión no consume combustible cuando está inactivo y puede obtener combustible desde su punto de entrada. Sin embargo, esta conducta puede apropiarse de objetos del flujo de materiales y no permite obtener combustible desde el inventario de combustible de un horno. Deepstar Foundry puede conservar la eficiencia de uso de combustible en reposo sin copiar esas limitaciones: una entrada diferenciada evita la sustracción accidental y funciona también al descargar productos metálicos.

Referencias:
- Factorio — Burner inserter: https://wiki.factorio.com/Burner_inserter
- Factorio — Inserters: https://wiki.factorio.com/Inserters
- Factorio — Burner devices: https://wiki.factorio.com/Burner_devices

**Estado:** D-049 aprobada por el propietario (opción C) el 10 de diciembre de 2026. La arquitectura de alimentación queda cerrada; siguen pendientes la capacidad de reserva, combustibles aceptados, consumo por movimiento, interfaz, tamaño de la entrada y velocidades.

---



### 7.19 Divisor de cintas — requisito funcional R-009

La arquitectura completa de cintas, insertadores, divisores, puertos, buffers, conexiones tridimensionales, bloqueos, persistencia y requisitos de Android se desarrolla en [`LOGISTICS_ARCHITECTURE.md`](LOGISTICS_ARCHITECTURE.md).

El propietario ha definido la necesidad de un **divisor** como dispositivo de manipulación del flujo de objetos en cintas. Su función no se limita a bifurcar: debe poder dividir una cinta en dos, combinar dos cintas en una y equilibrar dos cintas entre sí con una relación de reparto 1:1.

El divisor debe contemplar:
- **División:** distribuir los objetos de una cinta entre dos cintas de salida, normalmente en proporción 1:1.
- **Unión:** combinar el flujo de dos cintas de entrada en una cinta de salida.
- **Equilibrado:** repartir de forma equitativa el flujo disponible entre las salidas conectadas.
- **Filtro:** dirigir un tipo de objeto seleccionado hacia una salida y el resto hacia la otra, permitiendo separar materiales mezclados.
- **Prioridad de entrada:** preferir una de las cintas de entrada cuando ambas intentan alimentar el divisor.
- **Prioridad de salida:** preferir una de las cintas de salida y utilizar la otra cuando la prioritaria no pueda aceptar más objetos.

**Aplicación a la extracción mixta:** una cinta que transporte piedra, hierro y cobre podrá pasar por divisores sucesivos con filtros diferentes. Por ejemplo, el primer divisor puede separar piedra del resto; un segundo puede separar hierro del cobre restante. Este ejemplo explica una posibilidad de la arquitectura, no fija todavía una configuración obligatoria de la perforadora.

**Reglas que deben investigarse y cerrarse antes de aprobar la arquitectura logística:** geometría y número de puertos; compatibilidad entre filtros y prioridades; comportamiento cuando una salida filtrada está bloqueada; reparto cuando una salida queda llena; tratamiento y conservación de carriles; buffer interno si lo necesita; capacidad máxima respecto a la velocidad de cinta; señalización visual de conexiones y bloqueos. El diseño debe impedir que los objetos desaparezcan o cambien de material por un atasco.

**Referencia técnica:** Factorio documenta un divisor de hasta dos entradas y dos salidas, capaz de dividir, unir y equilibrar flujos; admite un filtro y prioridades de entrada/salida. Su implementación indica que el filtro ocupa el selector de prioridad de salida, mientras la prioridad de entrada es independiente. Es un precedente útil para estudiar, no una especificación que Deepstar Foundry deba copiar automáticamente. Referencias: https://wiki.factorio.com/Splitter y https://wiki.factorio.com/Transport_network.

**Estado:** R-009 es un requisito funcional aportado por el propietario. La integración en el sistema logístico completo está en diseño. No se ha decidido aún el alcance de ninguna versión ni todos los comportamientos de bloqueo.



### 7.20 Arquitectura integral de transporte

Se ha creado docs/LOGISTICS_ARCHITECTURE.md como referencia viva para mantener coherentes las cintas, insertadores, divisores, buffers, conexiones físicas, transporte tridimensional, reglas de bloqueo, persistencia y rendimiento Android. El documento no constituye una barrera que impida desarrollar el mundo o el personaje: fija las reglas fundacionales y las dependencias importantes, mientras los detalles de capacidad, geometría y comportamiento se concretan cuando los prototipos y las cadenas industriales los necesitan. D-050 a D-054 ya definen dos carriles por cinta, conexiones híbridas, puertos fijos, inventario lógico compartido y arbitraje rotativo inteligente. La capacidad de puertos, la competencia entre transferencias directas e insertadores y el transporte tridimensional siguen abiertos.



### 7.21 Cintas de dos carriles independientes — decisión D-050

Todas las cintas transportadoras tendrán dos carriles longitudinales independientes. Cada carril podrá transportar objetos del mismo tipo o de tipos distintos. Esto permite llevar dos flujos de materiales por una misma cinta o dedicar ambos carriles al mismo material. Los divisores, insertadores y conexiones deberán respetar esta arquitectura. La decisión no fija todavía velocidad, capacidad, espaciado, orientación física de los carriles ni reglas de cambio de carril en curvas, uniones o divisores; estos detalles se especifican en `docs/LOGISTICS_ARCHITECTURE.md`.

### 7.22 Conexión híbrida de cintas y máquinas — decisión D-051

El propietario ha elegido la opción C: **arquitectura logística híbrida**. Las máquinas dispondrán de puertos físicos/lógicos explícitos de entrada y salida para conectar cintas directamente y, cuando la posición y el acceso lo permitan, también podrán recibir y entregar artículos mediante insertadores.

**Regla central:** los puertos directos y los insertadores acceden a los mismos buffers/inventarios lógicos de la máquina. No existen inventarios paralelos por método de transferencia. Así, una máquina puede recibir parte de sus ingredientes por una cinta conectada directamente y otros mediante insertadores, siempre que sus puertos, capacidad y geometría lo permitan.

Los puertos directos son la vía de mayor caudal prevista porque no requieren un ciclo mecánico de brazo; los insertadores mantienen utilidad para transferencias cortas y selectivas entre cintas, máquinas y almacenamientos. Esta distinción es funcional, no un valor numérico de velocidad ya balanceado.

Reglas de integridad:
- Cada puerto tendrá una dirección explícita (entrada o salida) y una función definida; el combustible se manejará mediante una entrada separada cuando la máquina lo requiera.
- Los artículos recibidos deben ser compatibles con la receta, el inventario y el estado de la máquina.
- Las transferencias directas e indirectas deben actualizar el mismo inventario de forma atómica.
- Ningún objeto se duplica, desaparece, se sobrescribe ni excede la capacidad del inventario.
- Los insertadores no pueden retirar ingredientes que la máquina necesita como insumos; solo acceden a lo que esté disponible en el inventario lógico correspondiente.
- Los bloqueos se reflejan en la máquina/puerto y se propagan sin pérdida de objetos; el buffer lleno detiene la producción conforme a D-022.
- Una cinta conectada a un puerto no ocupa automáticamente todas las zonas físicas en las que podría trabajar un insertador; las colisiones y zonas de acceso se validan por separado.

Las reglas de arbitraje cuando varios puertos e insertadores acceden al mismo buffer, la geometría y número de puertos, los límites de transferencia, el caudal y la configuración exacta permanecen pendientes y se desarrollan en `docs/LOGISTICS_ARCHITECTURE.md`.

Referentes:
- Factorio utiliza insertadores para transferir objetos entre cintas, máquinas y almacenes, y aplica límites de inserción para evitar sobrellenar inventarios: https://wiki.factorio.com/Inserters
- Satisfactory utiliza puertos directos: las cintas introducen objetos en inventarios de entrada o retiran productos de inventarios de salida, deteniéndose si el destino está lleno o no acepta el artículo: https://satisfactory.wiki.gg/wiki/Belts

### 7.23 Geometría física de los puertos directos — decisión D-052

El propietario ha elegido puertos **fijos y específicos para cada modelo de máquina**. Cada máquina define de antemano las posiciones de entrada y salida y la función logística de cada puerto. Las posiciones pertenecen al espacio local de la máquina: al rotar el edificio, sus puertos rotan con él. Serán visibles antes y después de la colocación; las cintas solo podrán conectarse mediante ajuste a un puerto compatible. No se podrá conectar una cinta en cualquier cara libre por defecto ni será necesario fabricar conectores modulares.

Los insertadores seguirán pudiendo acceder a los inventarios lógicos compartidos de D-051 por zonas de transferencia apropiadas, aunque esas zonas no tengan que coincidir con los puertos directos. Esto conserva la flexibilidad del modelo híbrido.

D-052 no fija todavía cuántos puertos tendrá cada modelo, en qué cara o coordenada exacta estarán ni sus dimensiones/tolerancias. D-053 ya establece que cada puerto conecta una cinta completa de dos carriles con el inventario lógico correspondiente. La arquitectura completa está en `docs/LOGISTICS_ARCHITECTURE.md`.


### 7.24 Conexión de puertos con los dos carriles — decisión D-053

Cada puerto fijo de máquina representa la cinta completa de dos carriles (D-050 y D-052). Ambos carriles entregan artículos al mismo inventario lógico del puerto. Cada objeto conserva su tipo y cantidad, pero pierde su identidad de carril al entrar en el inventario y en el proceso de la máquina. La máquina acepta materiales según sus reglas y recetas, no según el carril de procedencia.

En sentido de salida, el puerto utiliza la cinta completa y puede colocar los productos disponibles en cualquiera de los dos carriles. Los divisores e insertadores permiten clasificar materiales antes de la entrada o después de la salida. No se requieren conectores independientes por carril ni un modo configurable de puerto.

El orden básico y el arbitraje entre carriles quedaron resueltos por D-054. Siguen pendientes el caudal y la capacidad del puerto, la agrupación temporal de transferencias y la competencia entre puertos directos e insertadores. Estos detalles no reabren D-053 ni D-054. El análisis completo está en docs/LOGISTICS_ARCHITECTURE.md.


### 7.25 Arbitraje rotativo de los dos carriles — decisión D-054

Los puertos de máquina utilizan arbitraje rotativo inteligente (*round-robin*) entre los dos carriles, tanto al recibir materiales como al entregar productos. Si ambos pueden transferir, las oportunidades se alternan de forma justa. Si uno está vacío o bloqueado, se omite temporalmente y se utiliza el otro; si ambos están bloqueados, se detiene la transferencia sin perder ni duplicar objetos. El orden será determinista y persistirá al guardar/cargar. El arbitraje no limita artificialmente el puerto a un único artículo por intervalo cuando su caudal admita varios.

D-054 resuelve la competencia entre carriles de un mismo puerto, pero no la competencia entre varios puertos directos e insertadores que comparten un buffer (pendiente bajo D-051). Velocidad y caudal siguen pendientes.

### 7.26 Desarrollo iterativo del videojuego — decisión D-055

La visión global de Deepstar Foundry debe ser coherente, pero no es necesario diseñar exhaustivamente cada sistema, receta, cifra o contenido antes de construir el juego. Los prototipos son una herramienta de diseño y validación: permiten comprobar si una idea funciona, si es divertida, si es viable en Android y si debe cambiarse o descartarse.

El desarrollo avanza de forma incremental. La arquitectura general orienta las decisiones y evita contradicciones; el detalle de cada sistema se concreta cuando se acerca su implementación o cuando una prueba lo necesita. Cada hito debe producir algo jugable o técnicamente verificable y generar aprendizaje para el siguiente. La documentación debe mantenerse sincronizada con el código y nunca convertirse en una condición indefinida que retrase el desarrollo.

### 7.27 Base técnica del primer prototipo — decisión D-056

Se aprueba **Godot Engine 4.7.2-stable + Voxel Tools 1.7 GDExtension (tag v1.7x)** como base del primer prototipo para Android ARM64. **Unity 6.7 LTS + URP** queda como alternativa de respaldo si las pruebas revelan un bloqueo técnico real.

Esta elección sirve para prototipar y no obliga a mantener Godot como motor definitivo de producción. Su continuidad depende de pruebas reales de carga de la extensión, exportación Android, terreno cúbico editable, colisiones, generación, excavación, persistencia, streaming y rendimiento. La evaluación y el estado comprobado están en docs/ENGINE_EVALUATION.md; el artefacto y su guía de prueba física están en docs/PROTOTYPE_TESTING.md.


### 7.28 Controles móviles visibles, minería mantenida y diagnóstico técnico

La primera prueba física del APK fue confirmada por el propietario: instalación, arranque, cielo/terreno, colisión, movimiento, cámara, salto, excavación, guardado y estabilidad básica funcionaron. El desplazamiento, la cámara y el salto necesitan controles visibles y mejorables; no se considera cerrado el diseño de controles.

La siguiente iteración del prototipo introduce:
- Joystick dibujado y visible para el desplazamiento.
- En la zona derecha, mantener quieto el dedo para minar; arrastrar para controlar la cámara y cancelar la minería.
- Botón visible MINAR como alternativa, con barra de progreso.
- Botón visible SALTAR y botón DBG.
- Panel técnico con opciones de depuración e informe de dispositivo copiable/guardable.

La minería manual se parametriza por ID de bloque mediante perfiles con nombre, dureza/tiempo base, herramienta requerida y perfil de recurso. Los tiempos iniciales son provisionales, no balance final. En esta escena solo aparece piedra ID 1; los perfiles de tierra, grava y menas quedan preparados, pero no están disponibles en el terreno ni validados hasta que se incorporen sus modelos/generación.

El informe DBG recopila la información accesible mediante Godot: modelo y versión del sistema, procesador y núcleos lógicos, pantalla, DPI, frecuencia, adaptador gráfico, renderer, FPS, tiempos de fotograma/física, memoria del proceso y gráfica, contadores disponibles, estado del jugador, terreno y eventos del propio juego. Excluye identificadores sensibles, número de serie, IMEI, contactos y ubicación. La API utilizada no da acceso portable a RAM física total ni a temperaturas del SoC/batería; el informe no es equivalente a Android `logcat`.

Los controles, gestos y panel pasaron CI en Linux y la APK Android ARM64 se exportó correctamente en el run 48692719610. La prueba CI también simula la pulsación derecha para minar, el arrastre para mirar y la generación/guardado del JSON. Sigue pendiente la segunda prueba física en Android; el CI no sustituye la verificación táctil ni el portapapeles real.

### 7.29 Minería táctil dirigida por contorno y memoria de avance — decisión D-057

La extracción manual en Android se controla directamente desde la vista en primera persona, no mediante un botón separado. El contorno identifica el bloque objetivo y el contacto continuo lo extrae. El mismo dedo puede arrastrarse para girar la cámara y cambiar de bloque sin soltar la acción. La posición del dedo que determina el bloque objetivo se concreta en D-058.

Cada bloque conserva su propio avance de trabajo durante cinco segundos desde la última interacción de minería. Cambiar el objetivo no transfiere ni borra el trabajo anterior; volver a ese bloque dentro de la ventana temporal reanuda su avance. Pasados cinco segundos sin trabajarlo, el avance se reinicia. Soltar el contacto detiene la extracción activa, pero no borra de inmediato el trabajo guardado. No habrá botón MINAR ni barra de progreso permanente.

El contorno se puede activar/desactivar en el panel DBG. El joystick de movimiento continúa siendo provisional y su diseño visual/físico final queda pendiente de iteración.

Los perfiles de extracción siguen proporcionando tiempos base por tipo de voxel. La integración real de minerales distintos, drops, herramientas, niveles de herramientas, inventario y modificadores se realizará cuando existan sus sistemas; los perfiles de bloques aún no generados son datos preparados y no contenido jugable implementado.

La primera prueba física de la APK 0.3.0 en el Samsung SM-A035M confirmó minería mantenida, cambio de objetivo, retención de cinco segundos, colisión, persistencia, salto, controles y estabilidad. La observación pendiente fue que el contorno seguía el centro de la cámara en vez del punto tocado por el dedo. La comparación de escala 3D registró 60 FPS al 70 %, 56 FPS al 85 % y 40 FPS al 100 % en capturas puntuales; las escenas y orientaciones no fueron idénticas, por lo que la tendencia es orientativa, no una medición controlada.

### 7.30 Selección desde la posición táctil real y suavizado de bordes — decisión D-058

En Android, el rayo de selección parte de la coordenada de pantalla donde el dedo toca el mundo. El contorno debe aparecer en el bloque bajo ese punto de contacto, no en el centro de la cámara. La posición seleccionada sigue al dedo al arrastrar; el gesto conserva la rotación de cámara y la continuidad de la minería. El joystick y los controles de interfaz retienen sus zonas de interacción y no deben iniciar minería.

Para reducir los dientes de sierra visibles en los bordes de la geometría 3D se activa inicialmente MSAA 2× en el renderer Mobile. En la APK 0.3.1 el propietario confirmó su activación, pero observó escalonado residual en el horizonte. La APK 0.3.2 permite comparar MSAA 2×/4×, SMAA 1×, FXAA y desactivado; el método definitivo se elegirá después de probarlos en el dispositivo. Estos ajustes son independientes de las escalas de resolución 3D 100/85/70 %.

### 7.31 Laboratorio de benchmark gráfico reproducible — decisión D-059

El panel DBG incorpora un laboratorio de diagnóstico para evitar que el propietario tenga que cambiar manualmente cada escala y método de antialiasing. La prueba recorre las 15 combinaciones posibles:

- Resolución 3D: 100 %, 85 % y 70 %.
- Antialiasing: MSAA 2×, MSAA 4×, SMAA 1×, FXAA y desactivado.

El orden de las combinaciones se aleatoriza con una semilla registrada en el informe. Se ejecuta una medición de control a 85 % + MSAA 2× antes y después de la matriz, para advertir de una posible deriva durante la sesión. Cada configuración se estabiliza durante 2 segundos y se mide durante 5 segundos. El personaje y la cámara quedan temporalmente bloqueados para conservar el mismo encuadre; al terminar se restauran sus controles y las preferencias gráficas originales.

La prueba no mueve al jugador, no excava, no crea bloques y no escribe en la base de datos SQLite del mundo. Se capturan imágenes comparables de los cinco métodos de antialiasing con escala 3D de 85 %, usando la misma cámara congelada. Los datos de rendimiento cubren las 15 combinaciones.

Cada muestra calcula FPS con el delta de Engine.get_frames_drawn() dividido por el tiempo monotónico. Los callbacks de SceneTree.process_frame se registran aparte y no se presentan como FPS dibujados. Se recopilan tiempos de fotograma de Performance.TIME_PROCESS, física, intervalos de un segundo, draw calls, objetos, memoria gráfica y memoria estática consultable. La herramienta activa RenderingServer.viewport_set_measure_render_time() y guarda tiempos de renderizado CPU/GPU cuando el dispositivo/controlador los devuelve; los valores cero se tratan como no disponibles. La temperatura física del SoC y la RAM total no se afirman si Android no las expone.

El laboratorio produce results.json, results.csv y cinco capturas PNG sin pérdida dentro de un ZIP. En Android, el selector nativo de archivos permite guardarlo en una carpeta compartida, por ejemplo Descargas, de modo que el propietario pueda adjuntar un único archivo al chat. También permite copiar un resumen textual al portapapeles.

La primera implementación se realizó en APK 0.3.3. El primer benchmark físico en el SM-A035M completó las 17 muestras, pero reveló una deriva de −9,96 % entre controles y una diferencia entre los callbacks de proceso y los fotogramas que se debían contar como dibujados. La corrección metodológica está en APK 0.3.4: usa Engine.get_frames_drawn(), separa la tasa de callbacks, habilita medición CPU/GPU del viewport cuando está disponible y utiliza capturas PNG sin pérdida. CI Linux y Android ARM64 superada en run 48817461275 (artefacto 16540506613); falta validar físicamente la nueva medición.

### 7.32 Corrección de la medición del benchmark — análisis de APK 0.3.3 y corrección 0.3.4

El primer benchmark físico del Samsung SM-A035M (Mali-G57, Android 13, Vulkan/Mobile) terminó correctamente con 17 muestras. Los controles de referencia registraron 60,07 FPS al inicio y 54,09 FPS al final (−9,96 %). Es una deriva cercana al umbral del 10 % y puede reflejar cambios de carga o rendimiento durante la ejecución; no demuestra por sí sola calentamiento ni identifica su causa.

El análisis del CSV detectó que la primera versión calculaba FPS mediante la cantidad de señales/callbacks SceneTree.process_frame, mientras que el monitor TIME_PROCESS registraba tiempos de fotograma que no concordaban de forma estable con ese promedio en varias configuraciones. La comparación visual también mostró dos capturas JPEG (MSAA 2× y desactivado) idénticas píxel por píxel; debido a la compresión JPEG y a la geometría muy sencilla de la escena, esa observación no basta para declarar que MSAA 2× carezca de efecto.

La APK 0.3.4 corrige el procedimiento:
- Usa el delta de Engine.get_frames_drawn() dividido por el tiempo monotónico para calcular FPS realmente dibujados.
- Registra por separado los callbacks process_frame y su frecuencia, de modo que no se confundan con FPS mostrados.
- Activa RenderingServer.viewport_set_measure_render_time() y recopila tiempo de renderizado CPU/GPU del viewport cuando el controlador los proporciona; cero se informa como no disponible.
- Mantiene TIME_PROCESS como monitor separado de tiempo por fotograma, junto a física, draw calls, objetos y memoria.
- Guarda las cinco capturas de antialiasing en PNG sin pérdida, para comparar píxeles sin artefactos de compresión JPEG.
- Advierte tanto de deriva igual/superior al 10 % como de una deriva cercana al umbral (8–10 %).

La 0.3.4 conserva las 15 combinaciones, dos controles, 2 s de estabilización y 5 s de medida por configuración; el personaje y la cámara siguen bloqueados y SQLite permanece fuera de las operaciones de benchmark. El dispositivo puede no ofrecer tiempos GPU; la disponibilidad se decide por los datos recibidos, no se presupone.

No se ha elegido todavía una escala ni un método de antialiasing definitivo. En la 0.3.3, 70 % produjo alrededor de 59,5–60,1 FPS con todos los métodos excepto SMAA (50,1 FPS); 85 % y 100 % mostraron resultados irregulares. La deriva y la discrepancia de medición impiden convertir esas diferencias en una conclusión de rendimiento. En 0.3.4 se repetirá el ensayo antes de escoger ajustes predeterminados.

CI Linux y Android ARM64 de 0.3.4 superada en el run 48817461275, artefacto 16540506613. La validación física del nuevo procedimiento queda pendiente.

### 7.33 Resultados físicos del benchmark 0.3.4 y cierre de la comparación inicial

El propietario ejecutó físicamente la APK 0.3.4 en el Samsung SM-A035M (Android 13, Mali-G57, Vulkan/Mobile, pantalla 1600×720 a 60 Hz, viewport 1280×720). Informe: `Deepstar_Benchmark_20261211_160824.zip`, run `20261211_160824`, generado el 11 de diciembre de 2026 a las 16:10:28 UTC.

**Integridad de la ejecución:** 17 de 17 muestras completadas; 15 combinaciones y dos controles; cinco capturas PNG de 1280×720; JSON, CSV y README presentes. El benchmark informa que el mundo/SQLite no fue modificado. Los tiempos de renderizado CPU y GPU estuvieron disponibles en las 17 muestras.

**Estabilidad de referencia:** 59,0545 FPS antes y 59,6590 FPS después; variación +1,0236 %. La ejecución queda dentro del umbral y no emite aviso de deriva. Esto demuestra estabilidad de rendimiento entre controles durante esa sesión, no una lectura de temperatura del SoC.

| Escala 3D | Antialiasing | FPS promedio | GPU media (ms) | GPU p95 (ms) | Memoria vídeo media (MiB) |
|---:|---|---:|---:|---:|---:|
| 70 % | Desactivado | 54,09 | 11,84 | 17,11 | 63,78 |
| 70 % | FXAA | 59,24 | 12,85 | 13,84 | 65,54 |
| 70 % | MSAA 2× | 60,26 | 10,48 | 10,91 | 67,35 |
| 70 % | MSAA 4× | 60,07 | 11,70 | 12,10 | 77,78 |
| 70 % | SMAA 1× | 56,07 | 14,61 | 15,11 | 71,79 |
| 85 % | Desactivado | 60,06 | 12,45 | 12,86 | 65,95 |
| 85 % | FXAA | 40,18 | 17,19 | 21,00 | 68,57 |
| 85 % | MSAA 2× | 50,08 | 13,77 | 17,24 | 71,69 |
| 85 % | MSAA 4× | 56,86 | 13,96 | 15,47 | 86,67 |
| 85 % | SMAA 1× | 40,17 | 18,40 | 19,91 | 78,39 |
| 100 % | Desactivado | 40,11 | 21,96 | 23,99 | 67,86 |
| 100 % | FXAA | 40,11 | 18,99 | 21,03 | 67,86 |
| 100 % | MSAA 2× | 55,27 | 14,71 | 16,10 | 75,50 |
| 100 % | MSAA 4× | 43,11 | 16,14 | 17,47 | 95,98 |
| 100 % | SMAA 1× | 39,81 | 22,08 | 24,16 | 81,01 |

Los tiempos medios de renderizado CPU se situaron aproximadamente entre 0,90 y 1,43 ms, mientras que los tiempos GPU medios variaron entre 10,48 y 22,08 ms. Esto apunta a presión principalmente del lado GPU en las configuraciones más costosas, pero no constituye una medición del tiempo total de scripts/simulación CPU. La documentación de RenderingServer distingue tiempo CPU dedicado al renderizado de tiempo GPU; no se deben confundir con el tiempo total de proceso del juego.

El presupuesto teórico para un fotograma a 60 Hz es 16,67 ms. A 100 %, FXAA, SMAA y antialiasing desactivado rondaron 40 FPS; MSAA 4× alcanzó 43,11 FPS y MSAA 2× 55,27 FPS. A 70 %, MSAA 2× y 4× alcanzaron prácticamente 60 FPS, con GPU p95 de 10,91 y 12,10 ms respectivamente.

### Análisis de capturas

Las cinco capturas son PNG sin pérdida y muestran la misma cámara y escala 85 %. La imagen de MSAA 2× es idéntica byte por byte a la de antialiasing desactivado (cero píxeles distintos). MSAA 4× modifica 9.157 de 921.600 píxeles (0,994 %), concentrados en bordes de geometría/horizonte. SMAA modifica 81.937 píxeles (8,89 %) y FXAA 90.090 (9,78 %), con cambios más extendidos propios del postprocesado. Estos porcentajes cuantifican diferencias entre imágenes, no calidad perceptual; la escena actual es simple y no basta para declarar que MSAA 2× esté roto ni que el filtrado de pantalla sea visualmente mejor.

### Conclusión y perfil provisional

- **Mejor rendimiento medido:** 70 % + MSAA 2×: 60,26 FPS, GPU media 10,48 ms y p95 10,91 ms.
- **Candidato de mayor suavizado geométrico:** 70 % + MSAA 4×: 60,07 FPS y GPU p95 12,10 ms, con mayor memoria de vídeo media (77,78 MiB frente a 67,35 MiB en MSAA 2×). Aún falta una captura visual a 70 % para comparar directamente.
- **85 %:** sin AA alcanzó 60,06 FPS; MSAA 4× 56,86 FPS; SMAA y FXAA alrededor de 40 FPS. La muestra de 85 % + MSAA 2× dentro de la matriz dio 50,08 FPS, a pesar de que los dos controles de la misma configuración dieron aproximadamente 59 FPS. Ese valor se conserva como variabilidad no resuelta y no se promedia con los controles.
- **100 %:** no es un objetivo fiable de 60 FPS en este dispositivo con esta escena y los modos probados.
- **No se fija todavía el ajuste gráfico definitivo.** El juego necesita una escena visualmente representativa con el robot y el entorno inicial. Se conservarán las opciones DBG; el benchmark se repetirá cuando haya cambiado suficientemente la carga gráfica, no como una tarea recurrente sobre el mismo escenario vacío.

El monitor `Performance.TIME_PROCESS` presentó p95 de 18–43 ms incluso en muestras cuyo contador de fotogramas dibujados indicó cerca de 60 FPS. Godot documenta que algunos monitores de Performance pueden no actualizarse en tiempo real y sufrir retrasos de hasta un segundo. Por ello, el FPS basado en `Engine.get_frames_drawn()` y los tiempos CPU/GPU de `RenderingServer` se usan como indicadores principales; los percentiles derivados de muestrear `TIME_PROCESS` en cada callback no se interpretan como una distribución fiable de intervalos de presentación. En una futura revisión del benchmark se podrá añadir una serie explícita de intervalos entre incrementos del contador de fotogramas.

**Cierre:** el laboratorio 0.3.4 queda validado físicamente y la comparación inicial de rendimiento se considera suficiente para orientar el siguiente prototipo. No se requiere otra ejecución inmediata del mismo benchmark. El siguiente objetivo pasa al mundo y al robot jugable.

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
- Geometría, colocación, alcance, buffer, consumo y tasa de la primera perforadora D-043; automatización de construcción y máquinas mineras posteriores.
- Huella exacta en celdas, anclaje, colisión, apoyos y zonas de acceso específicas de cada familia de máquinas y construcciones, partiendo de la cuadrícula universal D-064 y la orientación D-065.
- Unidad de presentación de las reservas minerales (unidades abstractas, kg o toneladas).
- Valores de reserva inicial por tipo de bloque y unidades de presentación de reservas (unidades abstractas, kg o toneladas).
- Cantidad extraída por ciclo de minería manual y tasas de extracción de cada máquina.
- Forma visual de mostrar el desgaste y el agotamiento de los bloques.
- Capacidad, alcance y patrones de trabajo de las máquinas mineras.
- Límites verticales mínimo y máximo de Y.
- Confirmar si el radio inicial de 1.000 bloques se mide solo en X/Z o en distancia 3D.
- Implementación final de coordenadas globales, chunks, desplazamiento del origen y persistencia para Android.
- Tecnología exacta que permite enviar el cargamento desde la galaxia del jugador hasta la galaxia de Madre.
- Estilo artístico, interfaz definitiva y dirección sonora.
- Modelo comercial, precio y monetización.
- Lista de dispositivos Android mínimos y objetivo de rendimiento.

Estas decisiones se tomarán cuando sean relevantes para el siguiente entregable, evitando abrir discusiones prematuras.

**Estado del diseño global:** la visión y los pilares principales se mantienen como guía del proyecto, mientras el detalle de los sistemas continúa evolucionando junto con los prototipos. No es necesario cerrar todo el diseño antes de avanzar. La primera cadena industrial seguirá siendo una prueba importante de coherencia —desde recursos y extracción hasta procesamiento, almacenamiento y logística—, y se construirá después de validar la base del personaje y el mundo.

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

### Revisión 1.68.0 — 11 de diciembre de 2026

- Se registra D-073: inventario inicial por ranuras y pilas, inserción parcial de lotes, sobrantes recogibles y ausencia de peso/volumen inicial.
- Se actualiza D-023 para definir qué ocurre cuando solo cabe una parte del lote.
- Se mantiene abierto el balance del número de ranuras, máximos de pila y cantidades de extracción.
- Se refina M1 para separar el modelo aprobado del inventario de la prueba técnica de guardado y recuperación.

### Revisión 1.67.0 — 11 de diciembre de 2026

- Se registra que el propietario aceptó la APK 0.4.0 y la primera rebanada visual/bilingüe inicial; deja de figurar como trabajo pendiente.
- Se establece M1 — recolección manual e inventario persistente — como siguiente hito activo, conforme a `docs/DEVELOPMENT_ROADMAP.md`.
- Se documenta que el prototipo actual elimina y persiste el bloque, pero todavía no concede objetos al inventario; esta dependencia debe cerrarse antes de fabricación, fundición y maquinaria.
- Se enlaza la propuesta técnica de inventario y recogida; sus alternativas y recomendaciones no modifican las decisiones aprobadas ni fijan cantidades, ranuras o tamaños de pila.
- Se conserva la separación entre la visión completa del juego, las decisiones aprobadas y el trabajo que debe ejecutarse ahora.

### Revisión 1.66.0 — 11 de diciembre de 2026

- Se registra D-072: calidad antes que cantidad como principio rector del diseño y de la producción.
- Se definen criterios para aceptar contenido, reducir redundancias, comprobar integración y calidad técnica, y distinguir prototipos de entregables representativos.
- Se establece que el alcance se reduce o aplaza antes de rebajar el estándar del conjunto cuando una incorporación amenaza la calidad, el rendimiento o la coherencia.
- Se evalúan los componentes del Horno de piedra y la Perforadora minera de combustión para evitar transformar cada pieza visual en un ítem o ingrediente; Placa de hierro, Engranaje y Circuito electrónico siguen siendo candidatos sujetos a prueba de reutilización.

### Revisión 1.65.0 — 11 de diciembre de 2026

- Se refina la taxonomía R-021 para distinguir fuente natural del mundo, recurso extraído/recolectado, preparación/beneficio opcional, materiales procesados, semielaborados, componentes y equipos.
- Se aclara que el estado físico, la logística, la energía y los subproductos son atributos o salidas transversales, no etapas obligatorias.
- Se corrige la propuesta de cemento: la cal es una ruta independiente y el clínker puede quedar abstraído dentro del proceso de cemento.
- Se añade una matriz preliminar de prioridades de recursos y una comprobación de dependencias con el primer ciclo industrial, sin aprobar nuevos recursos ni recetas.
- Se armonizan las descripciones del arranque con D-070: Mineral de hierro/Mineral de cobre como recursos y Roca común (bloque) → Piedra (producto).
- Se afinan candidatos bilingües para cobre, circuitos electrónicos, alambres/cables, barras/varillas, perfiles y níquel. R-021 sigue pendiente de aprobación; no se aprueban materiales ni recetas nuevas.

### Revisión 1.64.0 — 11 de diciembre de 2026

- Se armonizan los textos descriptivos actuales con D-071: «Yacimiento mineral» es el término general y «Veta» se reserva para una morfología concreta.
- Se actualiza R-021 con una taxonomía operativa: recursos naturales, preparación opcional, materiales primarios, formas industriales, componentes y conjuntos/sistemas.
- Se añaden criterios para aceptar materiales nuevos y se distinguen placa, barra/varilla, alambre/cable, tubo, componente y máquina.
- Se documentan cadenas candidatas del primer ciclo sin aprobar todavía recetas ni cantidades; se protege la ausencia de etapas artificiales y de recetas circulares.
- Se añaden referencias de Factorio, Satisfactory y Copper Development Association. R-021 sigue pendiente de aprobación.

### Revisión 1.63.0 — 11 de diciembre de 2026

- El propietario aprueba R-020 y se formaliza D-071 con la nomenclatura geológica, de prospección y la etiqueta «Contenido restante / Remaining contents».
- Se separan explícitamente «Veta / Vein» (morfología alargada asociada a fracturas) y «Manto de carbón / Coal seam» (formación tabular).
- Se incorpora R-021 como propuesta para organizar recursos naturales, materiales procesados, componentes y sistemas sin añadir etapas artificiales.
- Se actualiza el prompt de continuidad, el glosario bilingüe y el registro de decisiones; no se modifican las mecánicas ni los datos de D-046/D-047.

### Revisión 1.62.0 — 11 de diciembre de 2026

- Se amplía R-020 con «Yacimiento mineral / Mineral deposit» como nombre visible recomendado para el cuerpo geológico.
- Se distinguen indicios geológicos visibles, anomalías indirectas de prospección y yacimientos confirmados.
- Se aclara la diferencia entre ocurrencia mineral, recurso, reserva económica, reserva interna por bloque y cantidad accesible; se propone «Contenido restante / Remaining contents» como etiqueta clara del contador de un bloque.

### Revisión 1.61.0 — 11 de diciembre de 2026

- Se registra D-070 y se aprueban seis nombres de recursos y materiales en español latinoamericano e inglés.
- Se distingue el bloque Roca común del producto extraído Piedra, y el recurso combustible Carbón de las menas metálicas.
- Se actualiza el catálogo inicial y la nomenclatura vigente para reflejar D-070.
- El CSV conserva sus 118 claves e IDs técnicos; se corrigen las etiquetas existentes de roca común y carbón y se amplía su prueba de localización.

### Revisión 1.60.0 — 11 de diciembre de 2026

- Se amplía la taxonomía terminológica de recursos: depósito, veta, manto, afloramiento, bloque, objeto extraído, material procesado y componente.
- Se incorpora R-019 como propuesta pendiente, apoyada por RAE/ASALE, Servicio Geológico Mexicano, Codelco y National Park Service.
- Se distinguen carbón, carbón vegetal, coque y carbono; cuarzo, sílice y silicio; bauxita, alúmina y aluminio; caliza, cal, cemento y concreto.
- No se modifica el CSV de 118 claves ni las decisiones históricas sobre vetas; cualquier normalización visible requiere aprobación y pruebas coordinadas.

### Revisión 1.59.0 — 11 de diciembre de 2026

- Se amplía la propuesta de nomenclatura para distinguir depósito geológico, veta, afloramiento, bloque voxel, objeto extraído y material procesado.
- Se documenta la recomendación de usar «Carbón / Coal» para el recurso combustible, en lugar de «Mineral de carbón / Coal ore», sin cambiar todavía el CSV.
- Se distingue «Roca común / Common rock» como material del terreno de «Piedra / Stone» como producto extraído, siguiendo D-045.
- Se corrige una referencia accidental que atribuía «Módulo de minería» a la decisión histórica D-039; el nombre histórico era «módulo de picar».
- No se aprueban nuevos términos ni se modifican las 118 claves del prototipo.

### Revisión 1.58.0 — 11 de diciembre de 2026

- Se consolida D-069 en el GDD y se establecen los ocho nombres canónicos iniciales aprobados por D-068 y D-069.
- Se armoniza la redacción descriptiva vigente para utilizar «Módulo de minería» en lugar de los nombres históricos «módulo de picar» y «módulo de taladro».
- Se distingue el nombre de la máquina «Insertador» de su mecanismo físico, descrito como brazo articulado.
- Se amplía el glosario bilingüe con términos candidatos de recursos, bloques, procesos, energía y logística, sin aprobarlos automáticamente.

### Revisión 1.57.0 — 11 de diciembre de 2026

- Se registra D-069: quedan aprobados Cinta transportadora / Conveyor belt, Insertador / Inserter, Divisor de cintas / Conveyor splitter, Carril / Lane e Insertador a combustión / Burner inserter.
- Se amplía el glosario para diferenciar términos aprobados de candidatos pendientes.

### Revisión 1.56.0 — 11 de diciembre de 2026

- La primera base de localización bilingüe se validó en CI Linux: importación del CSV, 118 claves únicas, locales `es`/`en`, nombres canónicos aprobados, cambio de idioma desde Ajustes y persistencia de la preferencia `es-419`.
- La exportación Android ARM64 0.4.0 se completó con Voxel Tools nativo incluido en el APK. La prueba física en el Samsung SM-A035M continúa pendiente.
- El artefacto actualizado es el run `48897520489`, ID `16580512451`; contiene la primera base bilingüe y sustituye como descarga recomendada al artefacto anterior de 0.4.0.

### Revisión 1.55.0 — 11 de diciembre de 2026

- Se incorpora una primera base real de localización en `prototypes/godot_android/translations/game.csv`, con 118 claves bilingües.
- Se conecta el selector Automático / Español (Latinoamérica) / English en Ajustes, con preferencia persistente y cambio inmediato de textos.
- Se localizan el menú, controles, opciones gráficas, HUD, panel DBG, benchmark, informes y nombres de bloques minables; los sistemas futuros deberán añadir sus propias claves antes de considerarse localizados.
- Godot 4.7.2 carga recursos `es` y `en`; el juego conserva `es-419` como preferencia semántica de español latinoamericano y lo mapea al locale interno `es`.
- CI importa las traducciones, comprueba claves duplicadas/vacías y referencias ausentes, valida los nombres aprobados y prueba el cambio de idioma en la interfaz.

### Revisión 1.54.0 — 11 de diciembre de 2026

- Se registra D-068: quedan aprobados los nombres bilingües Módulo de minería / Mining module, Perforadora minera de combustión / Combustion mining drill y Horno de piedra / Stone furnace.
- Se actualiza `docs/TERMINOLOGY_AND_LOCALIZATION.md` para separar términos aprobados del resto del glosario candidato.

### Revisión 1.53.0 — 11 de diciembre de 2026

- Se registra D-066: la perforadora inicial reparte su trabajo entre las cuatro columnas mediante turnos rotativos deterministas, con un caudal total de referencia de 0,25 ítems/s para recursos con 1 s de tiempo base.
- Se registra D-067: el juego tendrá español latinoamericano e inglés como idiomas iniciales.
- Se incorpora `docs/TERMINOLOGY_AND_LOCALIZATION.md` como glosario central propuesto y guía de nomenclatura, claves estables, localización y control de calidad. En ese momento los nombres individuales estaban pendientes; D-068 aprobó posteriormente los tres nombres iniciales.

### Revisión 1.52.0 — 11 de diciembre de 2026

- Se registran D-064 y D-065: cuadrícula universal de colocación de 1 m alineada con el mundo y rotación horizontal en incrementos de 90 grados.
- Se aclara que el volumen reservado por una instalación es independiente de su geometría visible, colisión, puertos y zonas de acceso.
- Se añade el flujo profesional de producción de assets: Blender como herramienta principal, Godot/glTF para escenas completas, OBJ/MeshResource para modelos voxel de celda y Material Maker como herramienta opcional.
- Se especifica que los elementos naturales voxel y las máquinas completas siguen flujos geométricos distintos.

### Revisión 1.51.0 — 11 de diciembre de 2026

- Se registra D-063: el propietario aprueba la dirección voxel industrial estilizada para Deepstar Foundry.
- Se crea **docs/ART_DIRECTION.md** como guía de aplicación para terreno, vegetación, robot, maquinaria, color, materiales, iluminación, animación y rendimiento Android.
- La hoja del robot se mantiene como referencia conceptual; la paleta del personaje es provisional y no define los colores de todo el planeta.
- El siguiente entregable pasa a ser la primera rebanada visual jugable del planeta y el robot de 1,85 m, según la dirección aprobada.

### Revisión 1.50.0 — 11 de diciembre de 2026

- Se cierra la validación física de la APK 0.3.7: el propietario confirmó que la barra fija de acciones del menú está bien.
- D-062 sustituye la altura histórica de 2 m de D-024 por una altura de referencia de **1,85 m** para el robot protagonista.
- Se incorpora la hoja de vistas del robot aportada por el propietario como referencia conceptual provisional, no como diseño definitivo.
- Se declara explícitamente que la dirección visual global aún no está elegida; el siguiente trabajo es comparar y aprobar un lenguaje coherente para planeta, robot y maquinaria antes de la primera rebanada artística.

### Revisión 1.49.0 — 11 de diciembre de 2026

- Se registra D-061 a partir de la prueba física 0.3.6: las acciones importantes no deben quedar al final de un panel desplazable.
- En APK 0.3.7, salir, volver, restablecer controles y TERMINAR Y GUARDAR pasan a una barra fija inferior separada del contenido de `ScrollContainer`.
- El contenido extenso conserva el desplazamiento táctil vertical, pero la barra inferior permanece en su sitio. Al abrir otra página, el desplazamiento vuelve al inicio.
- El editor de posiciones deja de utilizar el contenedor desplazable y muestra TERMINAR Y GUARDAR de forma permanente en la barra fija.
- CI Linux y Android ARM64 superadas en run 48860585793; artefacto 16560684865. La verificación física de la nueva distribución queda pendiente.
- La APK 0.3.6 se considera validada físicamente en el SM-A035M en los puntos informados por el propietario; la única mejora pendiente de validar es la navegación fija de 0.3.7.

### Revisión 1.48.0 — 11 de diciembre de 2026

- Se registra D-060: menú principal provisional al iniciar, pausa/reanudación y ajustes para tamaño/posición del joystick y del botón cuadrado SALTAR, sensibilidad de cámara y restauración de controles; preferencias guardadas localmente.
- La APK 0.3.5 implementa el primer menú y los controles editables. CI Linux y Android ARM64 pasó en run 48836290566; validación física pendiente.
- La APK 0.3.6 configura `canvas_items + expand` para admitir relaciones de aspecto panorámicas y evitar las franjas laterales observadas en 1600×720; amplía las pruebas automáticas para 16:9 y 20:9, ambos controles, persistencia y sensibilidad.
- CI Linux y Android ARM64 de 0.3.6 superada en run 48839651406; artefacto 16553457355. La validación física en el Samsung SM-A035M queda pendiente.
- El menú y el diseño actual son provisionales: no definen todavía ranuras de guardado, selección de partidas ni la interfaz artística final.
- En esta revisión histórica, el siguiente entregable se describía con un robot de 2 m; D-062 sustituyó después esa referencia por 1,85 m y D-063 aprobó la dirección voxel industrial estilizada.

### Revisión 1.47.0 — 11 de diciembre de 2026

- Se incorpora el benchmark físico 0.3.4 del SM-A035M: 17/17 muestras, cinco PNG y métricas CPU/GPU disponibles; la referencia pasó de 59,05 a 59,66 FPS (+1,02 %).
- Se observa mejor rendimiento en 70 % + MSAA 2× (60,26 FPS, GPU p95 10,91 ms) y 70 % + MSAA 4× (60,07 FPS, GPU p95 12,10 ms); 100 % no mantiene 60 FPS.
- MSAA 2× y antialiasing desactivado generaron capturas idénticas a 85 % en la escena actual; no se fija un preset definitivo hasta probar el mundo y el robot con geometría representativa.
- Se documenta la limitación observada en el monitor TIME_PROCESS y se priorizan fotogramas dibujados y tiempos CPU/GPU de RenderingServer.
- Se cierra la validación del laboratorio 0.3.4; el siguiente entregable pasa a la primera rebanada visual jugable del planeta y el robot.

### Revisión 1.46.0 — 11 de diciembre de 2026

- Se analiza el primer benchmark físico 0.3.3 en el SM-A035M: 17/17 muestras, pero controles 60,07→54,09 FPS (−9,96 %) y discrepancias entre señales de proceso y tiempo de fotograma.
- Se registra R-015 para corregir el método sin elegir todavía una escala ni un AA predeterminados.
- La APK 0.3.4 calcula FPS con fotogramas realmente dibujados (Engine.get_frames_drawn()), separa la frecuencia de callbacks, activa medición CPU/GPU de RenderingServer cuando está disponible y sustituye capturas JPG por PNG sin pérdida.
- El aviso de deriva distingue umbral alcanzado (10 %) y proximidad al umbral (8–10 %).
- CI Linux y exportación Android ARM64 0.3.4 superadas en run 48817461275; artefacto 16540506613. La validación física de la nueva medición queda pendiente.
### Revisión 1.45.0 — 11 de diciembre de 2026

- Se registra D-059: laboratorio automático integrado en DBG para comparar las 15 combinaciones de resolución 3D y antialiasing, con orden aleatorio registrado y referencia de control antes/después.
- La prueba congela temporalmente personaje/cámara, deja intactos el terreno voxel y SQLite, mide 2 segundos de estabilización y 5 segundos por configuración, y toma cinco capturas comparables al 85 %.
- Se generan JSON, CSV y capturas JPG dentro de un ZIP; Android permite guardarlo mediante el selector nativo de archivos (Storage Access Framework).
- Se especifican límites honestos: no se informará tiempo GPU dedicado ni temperatura física si no están disponibles por las API utilizadas.
- La implementación inicial está en APK 0.3.3; CI Linux y exportación Android ARM64 superadas en run 48751485250 (artefacto 16503333407). La validación física del benchmark queda pendiente.

### Revisión 1.44.0 — 11 de diciembre de 2026

- Se actualiza el objetivo técnico a la prueba física de la APK 0.3.2; conserva la selección táctil directa aprobada en D-058.
- La APK 0.3.2 recalcula el voxel objetivo inmediatamente al tocar, arrastrar y soltar, en lugar de depender de la actualización temporizada de 0,06 s.
- DBG incorpora comparación seleccionable de MSAA 2×, MSAA 4×, SMAA 1×, FXAA y desactivado, con persistencia del ajuste y registro en JSON.
- La CI Linux y la exportación Android ARM64 de 0.3.2 pasan en el run 48741809855; artefacto 16499032861. La validación física de estas mejoras sigue pendiente.

### Revisión 1.43.0 — 11 de diciembre de 2026

- Se registra la prueba física de la APK 0.3.1 en el Samsung SM-A035M: selección bajo el dedo y arrastre funcionan, aunque todavía requieren pulido; joystick, salto, DBG, JSON, guardado y minería no presentan regresiones reportadas.
- Los informes confirman MSAA 2× activo. Las capturas todavía muestran algo de escalonado en el horizonte; sin una captura de control sin antialiasing no se cuantifica la mejora aislada.
- Se identifica que el contorno se recalculaba mediante un temporizador de 0,06 s. La APK 0.3.2 cambia a actualización inmediata impulsada por los eventos de toque y arrastre.
- Se añaden en DBG modos comparables: MSAA 2×, MSAA 4×, SMAA 1×, FXAA y desactivado. La elección final dependerá de la calidad y el rendimiento físicos, no de una suposición.
- La APK 0.3.2 se mantiene como siguiente iteración técnica; CI y prueba física pendientes.

### Revisión 1.42.0 — 11 de diciembre de 2026

- Se registra D-058: el rayo de selección y el contorno deben seguir la coordenada real del dedo, mientras el mismo gesto continúa girando la cámara y minando.
- Se corrige el comportamiento para que el objetivo táctil no dependa del centro de la cámara y los eventos de joystick/HUD mantengan prioridad.
- Se incorpora MSAA 2× en el renderer Mobile para reducir dientes de sierra geométricos, con validación física pendiente.
- Se documenta la prueba física 0.3.0: minería, retención, colisión, persistencia y estabilidad aprobadas; las capturas de 70/85/100 % registran 60/56/40 FPS pero no son una comparación controlada.
- Se registra la APK 0.3.1 con instalación paralela, firma estable de depuración, CI Linux y Android ARM64 superadas; queda pendiente validar en el Samsung SM-A035M la selección bajo el dedo y el efecto visual/coste de MSAA 2×.

### Revisión 1.41.0 — 10 de diciembre de 2026

- Se registra D-057: contorno opcional del bloque apuntado, minería por contacto continuo, cambio de objetivo mientras se mantiene el dedo y retención independiente de avance por bloque durante cinco segundos.
- Se elimina el botón MINAR y la barra de progreso de la interfaz táctil; se conserva la minería interna progresiva.
- Se incorpora en DBG la opción de contorno y escalas de resolución 3D de 100/85/70 % para medir rendimiento en dispositivos modestos.
- Se registra el primer perfil de rendimiento comunicado por el propietario para Samsung SM-A035M: muestras de 31 y 37 FPS, renderer Mobile/Vulkan y Mali-G57; aún no es una media de sesión.
- Se amplían las pruebas CI para cubrir el contacto simultáneo con el giro de cámara, la retención y caducidad de avance, la presencia del contorno y la ausencia del botón/barra.
- El workflow 48716651901 pasa en Linux y Android ARM64 y genera el APK 0.3.0; queda pendiente la segunda prueba física con las nuevas reglas de minería.

### Revisión 1.40.0 — 10 de diciembre de 2026

- Se registra la prueba física inicial reportada por el propietario: instalación, arranque, terreno, colisiones, movimiento, cámara, salto, excavación, persistencia y estabilidad básica correctos; los controles necesitan mejoras visibles.
- Se incorpora una iteración de controles Android visibles, minería mantenida con perfiles de dureza por voxel y panel DBG con informe JSON del dispositivo.
- Se actualiza el entregable activo a CI, exportación y segunda prueba física de esta iteración.
- Se documentan los límites de las métricas del dispositivo y las funciones todavía pendientes de integrar (otros materiales, drops, herramientas e inventario).
- El workflow CI 48692719610 pasa en Linux y Android ARM64, incluida la simulación de los gestos derecha-minar/derecha-mirar y el informe DBG en JSON; la segunda validación física queda como siguiente entregable.

### Revisión 1.39.0 — 10 de diciembre de 2026

- Se integra D-055: el diseño global orienta el juego, pero el desarrollo avanza mediante prototipos y pruebas; no se espera a diseñar exhaustivamente todos los sistemas.
- Se integra D-056: Godot 4.7.2-stable + Voxel Tools 1.7 GDExtension (v1.7x) como base del primer prototipo Android ARM64; Unity 6.7 LTS + URP queda como respaldo.
- Se cambia el entregable activo del GDD a la validación física del primer APK Android ARM64.
- Se actualiza el estado técnico: CI valida arranque, generación, excavación, persistencia SQLite y exportación Android; la ejecución y el rendimiento en teléfono real siguen pendientes.
- Se aclara que la arquitectura logística es una referencia viva y no una barrera que posponga el desarrollo.

### Revisión 1.38.0 — 10 de diciembre de 2026

- Se registra D-054: arbitraje rotativo inteligente y justo entre los dos carriles en puertos de máquina, tanto en admisión como en salida. Los carriles vacíos o bloqueados se omiten; el estado de turno es determinista y persistente.
- Se cierra la política básica de selección de carril de D-053 sin fijar caudal ni velocidades. La competencia entre puertos directos e insertadores permanece abierta bajo D-051.

### Revisión 1.37.0 — 10 de diciembre de 2026

- Se sincroniza el resumen del ciclo de juego con D-053 y se elimina la referencia a R-012 como decisión abierta.
- Se añade a la arquitectura logística una prueba de aceptación para comprobar la conexión de la cinta completa de dos carriles a un único puerto y la conservación del tipo/cantidad de los artículos.

### Revisión 1.36.0 — 10 de diciembre de 2026

- Se aprueba D-053: cada puerto representa la cinta completa de dos carriles; ambos carriles alimentan el mismo inventario lógico y los materiales conservan tipo/cantidad, pero no identidad de carril dentro de la máquina.
- Se cierra R-012 y se actualizan la arquitectura logística y el GDD.
- Se mantienen pendientes únicamente las políticas concretas de orden, arbitraje y salida, sin reabrir el modelo de conexión aprobado.

### Revisión 1.35.0 — 10 de diciembre de 2026

- Se registra R-012: definir la relación entre los dos carriles de una cinta y los puertos fijos de las máquinas.
- Se documentan tres alternativas y se recomienda provisionalmente que un puerto reciba la cinta completa y ambos carriles alimenten un mismo inventario lógico.

### Revisión 1.34.0 — 10 de diciembre de 2026

- Se registra D-052: cada máquina tendrá puertos directos fijos, visibles y específicos por modelo; la rotación del edificio transforma la orientación de sus puertos.
- Se cierra R-011 y se mantiene el acceso de insertadores a los mismos buffers mediante zonas físicas propias.
- Se deja como cuestión siguiente la relación entre puertos fijos y los dos carriles de cada cinta (R-012).

### Revisión 1.33.0 — 10 de diciembre de 2026

- Se incorpora R-011: alternativas para definir la geometría física de los puertos directos de las máquinas.
- Se recomienda provisionalmente usar puertos fijos, visibles y específicos por máquina, con conectores que encajen mediante ajuste; la elección queda pendiente del propietario.

### Revisión 1.32.0 — 10 de diciembre de 2026

- Se aprueba D-051: conexión híbrida de máquinas mediante puertos directos y transferencias por insertadores sobre los mismos buffers lógicos.
- Se especifican reglas de integridad para validar tipo de artículo, capacidad, transferencias atómicas, puertos separados para combustible y bloqueo sin pérdida.
- Se documentan en `LOGISTICS_ARCHITECTURE.md` las interfaces compartidas y los casos que requieren pruebas de arbitraje.

### Revisión 1.31.0 — 10 de diciembre de 2026

- Se registra D-050: todas las cintas tendrán dos carriles longitudinales independientes.
- Se cierra R-010 y se incorpora la decisión al GDD y a la arquitectura logística.

### Revisión 1.30.0 — 10 de diciembre de 2026

- Se incorpora `docs/LOGISTICS_ARCHITECTURE.md` como documento de arquitectura integral de transporte.
- Se registra R-010 para decidir entre cintas de uno o dos carriles; se recomienda provisionalmente el modelo de dos carriles.
- Se documentan puertos, conexiones físicas, bloqueos, buffers, transferencia, transporte tridimensional, persistencia y requisitos de rendimiento móvil.

### Revisión 1.29.0 — 10 de diciembre de 2026

- Se cambia el entregable activo: primero se definirá la arquitectura integral de los sistemas del juego y sus interacciones; la selección de versiones se hará después.
- Se incorpora R-009 al GDD como requisito funcional del divisor: división, unión, reparto 1:1, filtros y prioridades de cintas.
- Se amplía el análisis de salida mixta de la perforadora mediante cadenas de divisores con filtros, sin decidir aún su configuración final.
- Se alinea la redacción de la sección D-049 con su estado aprobado.

### Revisión 1.28.0 — 10 de diciembre de 2026

- Se aprueba R-008 como D-049: reserva interna de combustible y entrada independiente del flujo de objetos en los insertadores de combustión.
- Se establece recarga manual inicial y abastecimiento automático posterior mediante otro insertador desde una cinta dedicada.
- Se define que no habrá consumo en reposo y que el objeto sujeto se conservará si el insertador se queda sin combustible.

### Revisión 1.27.0 — 10 de diciembre de 2026

- Se incorpora R-008 como recomendación pendiente para los insertadores: reserva interna, entrada de combustible independiente y recarga manual al principio con abastecimiento automático posterior.
- Se documentan los riesgos del autoabastecimiento desde el flujo normal y la necesidad de alimentar por separado los insertadores que descargan productos de hornos.

### Revisión 1.26.0 — 10 de diciembre de 2026

- Se registra D-048: las cintas transportadoras básicas funcionan continuamente sin electricidad ni combustible.
- Se actualiza R-007 para reflejar que la energía de las cintas está resuelta, mientras siguen pendientes el combustible de insertadores y la integración de la cadena logística inicial.

### Revisión 1.25.0 — 10 de diciembre de 2026

- Se incorpora R-007 como propuesta pendiente: catálogo de fabricación inicial con perforadoras, hornos de piedra, cintas básicas e insertador de combustión.
- Se analizan las consecuencias logísticas de la propuesta: combustible de insertadores, buffer de perforadoras y separación de salidas mixtas.

### Revisión 1.24.0 — 10 de diciembre de 2026

- Se aprueba R-006 como D-047: prospección híbrida mediante indicios físicos iniciales y un sensor de cobre que orienta hacia anomalías sin revelar la ubicación, profundidad ni reserva exactas.
- Se aclara que una anomalía del sensor es una pista geofísica y no una identificación infalible de mena.
- Se amplían las referencias de métodos geofísicos y prospección minera.

### Revisión 1.23.0 — 10 de diciembre de 2026

- Se refleja D-046 como modelo aprobado de tamaño y riqueza de depósitos minerales; algunas explicaciones históricas usaban «veta» en sentido amplio.
- Se incorpora R-006 como propuesta de descubrimiento de depósitos enterrados mediante indicios físicos y prospección progresiva, antes de su aprobación como D-047.
- Se añaden referencias del USGS sobre cartografía geológica, estudios geoquímicos y geofísicos, y precedentes de escáner en juegos de automatización.

### Revisión 1.22.0 — 10 de diciembre de 2026

- Se aprueba R-005 y se registra como D-046: depósitos pequeños, medianos y grandes clasificados por reserva total, afloramiento visible independiente y gradiente probabilístico de riqueza por distancia.
- Se aclara que el gradiente se determina desde la posición de aparición y desde la generación del mundo; no garantiza depósitos estrictamente crecientes ni crea vetas durante la progresión.
- Se separan frecuencia, volumen del depósito y reserva por bloque como parámetros geológicos distintos; los valores numéricos quedan pendientes de balance.

### Revisión 1.21.0 — 10 de diciembre de 2026

- Se armoniza D-044 con D-045: la perforadora se coloca sobre la vertical de una zona objetivo y puede llegar a una veta enterrada bajo roca común; no exige un afloramiento expuesto.
- Se explicita que la piedra de cobertura y las menas obtenidas comparten el buffer interno; su organización y capacidad siguen pendientes.
- Se corrigen referencias antiguas que trataban la perforación de roca estéril como una pregunta sin resolver.

### Revisión 1.20.0 — 10 de diciembre de 2026

- Se incorpora D-045: la primera perforadora puede retirar roca común y producir piedra antes de alcanzar y extraer mena.
- Se aclara que la veta no necesita estar expuesta; basta con que la perforación vertical se sitúe sobre una zona objetivo.
- Se añade R-005 como recomendación pendiente: clases de tamaño basadas en reserva total y gradiente probabilístico de riqueza por distancia.
- Se separan el afloramiento visible y la reserva subterránea del depósito.

### Revisión 1.19.0 — 10 de diciembre de 2026

- Se registra D-044: la primera perforadora se instala sobre una veta accesible desde arriba y trabaja en vertical descendente.
- Se documenta que el pozo debe representar bloques voxel reales agotados, no un depósito abstracto.
- Se mantiene pendiente el diámetro/huella del pozo y el tratamiento de roca estéril.

### Revisión 1.18.0 — 10 de diciembre de 2026

- Se registra D-043: la primera máquina automática de extracción será una perforadora minera de combustión alimentada inicialmente con madera, con excavación voxel por etapas y buffer interno.
- Se concreta la estructura del primer ciclo desde la cápsula hasta la extracción automatizada.
- Se aclara que la primera fundición debe evitar dependencias circulares y que la perforadora mecánica no debe consumir cobre sin una función electrónica justificada.
- Se mantienen abiertas la receta y geometría de las máquinas, el primer uso práctico del sensor del escáner y los valores de balance.

### Revisión 1.17.0 — 10 de diciembre de 2026

### Revisión 1.17.0 — 10 de diciembre de 2026

- Se actualiza el entregable activo al cierre del primer ciclo industrial.
- Se elimina la frontera horizontal de la lista de decisiones pendientes porque D-042 ya aprobó la forma circular.
- Se aclara que D-040 ya define los usos funcionales tempranos del cobre; sus componentes y recetas concretas siguen pendientes.

Este documento evoluciona con el proyecto. Las decisiones aprobadas deben registrarse en `docs/DECISIONS.md`. Las ideas no aprobadas deben identificarse como propuestas o preguntas abiertas.

Cada revisión importante debe indicar:
- Qué cambió.
- Por qué cambió.
- Qué decisión o evidencia lo respalda.
- Qué partes del diseño se ven afectadas.

No se debe presentar una hipótesis como una característica definitiva.
