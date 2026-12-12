# Gameplay loop — Deepstar Foundry

> **Versión:** 1.41.0
> **Estado:** documento de diseño del ciclo de juego y progresión; el estado de las builds y la tarea técnica activa se rastrean en `docs/WORKFLOW.md`.  
> **Fecha:** 11 de diciembre de 2026  
> **Entregable activo:** M1 — recolección manual e inventario persistente; consultar `docs/DEVELOPMENT_ROADMAP.md`. La rebanada visual 0.4.0 está aceptada y cerrada.
> **Convención terminológica vigente — D-071:** en el texto de diseño nuevo, **Yacimiento mineral / Mineral deposit** es el término general; **Veta / Vein** se reserva para una morfología alargada asociada a fracturas. Se utilizan también **Manto de carbón / Coal seam**, **Afloramiento / Outcrop**, **Indicio geológico / Geological clue** y **Anomalía de prospección / Prospecting anomaly** con los alcances del glosario. Algunas secciones históricas de alternativas conservan «veta» en su sentido amplio original para no reescribir el registro de diseño; no deben copiarse como nomenclatura nueva de interfaz.

## 1. Objetivo

El ciclo general de Deepstar Foundry ya tiene una dirección aprobada: progresión híbrida entre exploración e industria (D-016). Este documento conserva la investigación y las decisiones históricas que llevaron a esa dirección.

La arquitectura global de exploración, recursos, extracción, fabricación, logística, procesamiento, energía, construcción, progresión y objetivos finales seguirá definiéndose a medida que avance el proyecto. Esa visión debe evitar contradicciones, pero no bloquea los prototipos: las primeras pruebas del motor, el mundo y el personaje empezarán pronto. La primera cadena industrial será un objetivo jugable posterior que integrará y validará esas piezas.

La especificación debe evitar dependencias circulares y debe justificar cada material por una función real. Las recetas, ingredientes, cantidades y máquinas que todavía no hayan sido aprobados se mantendrán como propuestas.

## 2. Hallazgos de la investigación

### 2.1 Factorio

El inicio de Factorio muestra una transición clara desde la recolección manual hacia la automatización: el jugador obtiene recursos, coloca un taladro de minería y un horno, organiza su alimentación y empieza a producir materiales automáticamente. Su guía de primeros pasos enfatiza la necesidad de contar con recursos iniciales relativamente próximos para que las primeras cadenas logísticas sean comprensibles. El tutorial progresa después hacia energía, investigación y transporte automatizado.

**Lección para Deepstar Foundry:** la primera automatización debe llegar pronto y resolver una tarea que el jugador ya experimentó manualmente. El jugador debe percibir por qué la máquina es útil.

Fuentes:
- https://wiki.factorio.com/Quick_Start_Guide
- https://wiki.factorio.com/Tutorial

### 2.2 Satisfactory

Satisfactory organiza gran parte de su progresión a través de hitos. Entregar piezas fabricadas desbloquea edificios, recetas, equipos y mejoras del escáner. Entre sus primeros hitos se encuentran nuevas estaciones de fabricación, fundición, cables, cintas transportadoras y ampliaciones de la información de recursos que ofrece el escáner.

**Lección para Deepstar Foundry:** los avances deben traducirse en capacidades visibles y comprensibles, no solamente en números o niveles. El escáner puede evolucionar junto con la industria.

Fuentes:
- https://satisfactory.wiki.gg/wiki/Milestones
- https://satisfactory.wiki.gg/wiki/Progression

### 2.3 Techtonica

Techtonica integra la exploración en primera persona con excavación, descubrimiento de depósitos, instalaciones de investigación, artefactos escaneables, maquinaria especializada y fábricas automatizadas. La exploración subterránea puede revelar recursos y tecnologías; la maquinaria permite profundizar y transformar el entorno.

**Lección para Deepstar Foundry:** explorar debe ofrecer recompensas funcionales y abrir nuevas posibilidades industriales. Las fábricas, a su vez, deben facilitar expediciones más ambiciosas.

Fuente:
- https://store.steampowered.com/app/1457320/Techtonica/

### 2.4 Restricciones reales de Android

La documentación oficial de Android recomienda medir rendimiento por escena, comprobar si el límite está en CPU o GPU, optimizar el cuello de botella y validar los cambios mediante pruebas, incluyendo parámetros térmicos.

**Implicación:** el gameplay loop puede ser ambicioso, pero su implementación deberá poder escalarse y probarse en dispositivos reales. No se asumirá que las fábricas, el mapa y las máquinas pueden actualizarse sin límite.

Fuente:
- https://developer.android.com/games/optimize/gameperformance

## 3. Tres modelos posibles para impulsar la progresión

La decisión sobre el modelo principal de progresión ya está tomada. Esta sección conserva la comparación como registro de las alternativas consideradas.

### Opción A — Progresión industrial

El jugador desbloquea tecnologías principalmente fabricando componentes o productos de investigación en su fábrica.

**Ventajas**
- Refuerza la automatización como actividad central.
- Ofrece objetivos de producción claros.
- Hace que ampliar y optimizar la fábrica tenga valor constante.
- Es fácil de comunicar mediante recetas, laboratorios y requisitos visibles.

**Desventajas**
- La exploración puede convertirse en una actividad secundaria dedicada solamente a encontrar más minerales.
- Puede sentirse demasiado cercano a una progresión industrial tradicional.
- Si no se diseña bien, puede producir cadenas de requisitos repetitivas.

### Opción B — Progresión por descubrimiento

El jugador desbloquea tecnologías principalmente explorando, escaneando lugares, encontrando muestras, instalaciones, artefactos o fenómenos del planeta.

**Ventajas**
- Da una razón directa para explorar.
- El mundo puede revelar sorpresas y tecnologías.
- El escáner tiene una función muy importante desde el principio.
- Puede dar una identidad de descubrimiento y misterio al juego.

**Desventajas**
- La fábrica puede convertirse en un medio secundario para conseguir recursos.
- El avance puede depender demasiado de encontrar lugares concretos.
- Hay que diseñar suficientes descubrimientos significativos para sostener toda la progresión.

### Opción C — Progresión híbrida: descubrimiento + capacidad industrial

El jugador descubre información, muestras, instalaciones o fenómenos en el mundo, pero necesita una fábrica para analizar, procesar o construir los componentes que convierten ese descubrimiento en una nueva capacidad.

**Ventajas**
- La exploración y la automatización se necesitan mutuamente.
- El escáner tiene una función natural dentro de la progresión.
- La fábrica no es solo un requisito de fabricación: permite aprovechar lo descubierto.
- La exploración no es solo buscar más mineral: permite encontrar oportunidades y conocimientos nuevos.
- Puede conectar de forma coherente la superficie, las profundidades y las dos rutas finales.

**Desventajas**
- Requiere más diseño y equilibrio que las otras opciones.
- Debemos evitar pedir dos veces lo mismo o crear requisitos artificiales.
- Si cada tecnología exige demasiados hallazgos y componentes, la progresión puede volverse lenta.

## 4. Recomendación del equipo

**Recomiendo la opción C: progresión híbrida.**

Es la que mejor conecta los pilares aprobados de Deepstar Foundry: exploración voxel, automatización industrial y escáner progresivo.

Para evitar que se convierta en un sistema complicado, propongo una regla sencilla:

- La exploración proporciona descubrimientos y datos que el jugador no consigue simplemente quedándose en la fábrica.
- La industria produce los materiales, herramientas y equipos necesarios para investigar y aprovechar esos descubrimientos.
- La investigación transforma ambos en nuevas capacidades.

No propongo que todas las tecnologías tengan que usar exactamente la misma receta. Los requisitos pueden variar según la tecnología, siempre que la lógica sea comprensible y el jugador tenga objetivos claros.

**Estado:** Decisión aprobada por el propietario. La opción C queda adoptada como modelo de progresión de Deepstar Foundry.

## 5. Borrador del ciclo principal

El ciclo principal acordado para continuar desarrollando es:

1. **Explorar:** recorrer el mundo en primera persona como el robot humanoide de 1,85 metros.
2. **Descubrir:** localizar yacimientos minerales, recursos, muestras, indicios geológicos y puntos de interés.
3. **Extraer:** minar manualmente por ciclos/lotes o construir maquinaria que excava físicamente por etapas.
4. **Recoger:** los recursos manuales entran directamente al inventario si hay espacio; los que no caben quedan como objetos en el mundo y se recogen al acercarse cuando exista espacio.
5. **Transportar:** las máquinas acumulan producción en un buffer y la transfieren automáticamente al conectar logística compatible.
6. **Procesar y fabricar:** convertir recursos en materiales y componentes útiles.
7. **Construir y automatizar:** conectar extracción, transporte, procesamiento y almacenamiento.
8. **Investigar:** combinar descubrimientos de campo con capacidad industrial para desbloquear nuevas tecnologías.
9. **Ampliar capacidades:** mejorar herramientas, maquinaria y escáner para acceder a nuevas zonas y posibilidades.
10. **Explorar más lejos o más profundo:** utilizar la tecnología conseguida para encontrar recursos y descubrimientos nuevos.
11. **Repetir a mayor escala:** construir una infraestructura más avanzada y preparar los dos objetivos finales del planeta.

## 6. Primer arco jugable ilustrativo

### Inicio de partida aprobado

La partida comienza con una cinemática: una cápsula aterriza en el planeta, se abre y de ella sale el robot humanoide de 1,85 metros. En cuanto el robot sale de la cápsula, la cámara pasa al control del jugador y comienza el gameplay.

La cinemática presenta la premisa sin convertir el comienzo en una secuencia larga de historia. No se han definido diálogos ni personajes adicionales.

### Primer arco jugable ilustrativo

1. Tras salir de la cápsula, el robot toma control y explora el área inmediata.
2. Encuentra madera, piedra, indicios geológicos y yacimientos accesibles; aprende a extraer manualmente.
3. Si el inventario tiene espacio, los recursos extraídos se guardan automáticamente. Si no, quedan en el suelo como objetos recogibles.
4. Obtiene o construye una fundición básica que no dependa de lingotes que todavía no puede producir; la alimenta con madera y obtiene los primeros lingotes.
5. Fabrica manualmente los elementos necesarios para su primera máquina de extracción: la perforadora minera de combustión (D-043).
6. Coloca y abastece la perforadora sobre una zona geológica objetivo, que puede estar cubierta por roca. La máquina retira piedra de cobertura y, si alcanza bloques mineralizados, extrae mena; ambos productos llegan a su buffer.
7. Retira manualmente el contenido del buffer. La conexión logística automática queda para una etapa posterior; no es un requisito para experimentar la primera automatización.
8. Utiliza los primeros lingotes de cobre en la electrónica del sensor de prospección o en componentes de módulos del robot, de acuerdo con D-040 y D-047; sus recetas concretas y su interfaz siguen pendientes.
9. Repite y amplía la extracción, liberando tiempo de la minería manual para explorar y preparar nuevas instalaciones.

Este arco ya tiene elegidas la máquina inicial, su orientación vertical, la capacidad de atravesar roca común y la prospección híbrida inicial (D-047). Siguen en especificación las recetas, la huella, la profundidad máxima, el buffer mixto, los valores de producción y los detalles funcionales del sensor. El modelo de tamaño y riqueza de los yacimientos está aprobado por D-046; faltan sus parámetros numéricos.


### Propuesta de logística inicial — R-007, pendiente de aprobación

El propietario propone que el menú de fabricación manual muestre desde el comienzo las recetas de perforadoras mineras de combustión, hornos de piedra, cintas transportadoras básicas e insertadores a combustión. El jugador podría fabricar tantas perforadoras como permitan sus materiales. El Insertador a combustión sería el único modelo disponible al principio: orientación fija, recogida por detrás, entrega delante, uso de combustible y velocidad más lenta que los insertadores futuros.

Esta propuesta permitiría experimentar una cadena temprana de perforadora → insertador → cinta → insertador → horno, manteniendo el buffer interno de la máquina para permitir que siga operando sin logística conectada. Las cintas básicas sin electricidad ni combustible están aprobadas en D-048 y la alimentación de los insertadores está definida en D-049. Siguen pendientes los valores de consumo/capacidad del insertador, la selección de materiales y la clasificación de la piedra y las menas que salen de una misma perforadora.



**Arquitectura logística global:** consultar [`LOGISTICS_ARCHITECTURE.md`](LOGISTICS_ARCHITECTURE.md). D-050 confirma dos carriles independientes por cinta; D-051 establece conexiones híbridas; D-052 fija puertos específicos y visibles por máquina; D-053 define que cada puerto conecta la cinta completa y ambos carriles transfieren al mismo inventario lógico, manteniendo el tipo y cantidad del artículo pero no su identidad de carril dentro de la máquina; D-054 aprueba arbitraje rotativo inteligente entre carriles en ambos sentidos. Siguen pendientes el caudal/capacidad de los puertos y la competencia entre puertos directos e insertadores, no el arbitraje básico de carriles.

**Divisor de cintas — requisito R-009:** deberá dividir una cinta en dos, unir dos en una y equilibrar el flujo 1:1. Debe ofrecer filtros y prioridades de entrada/salida. Su configuración exacta, comportamiento ante bloqueos, relación entre filtro y prioridad, carriles y capacidad se resolverán como parte de la arquitectura logística completa; no se ha asignado a una versión.

**Alimentación de insertadores — decisión D-049:** cada insertador tiene reserva interna y una entrada de combustible separada del flujo de objetos. Al principio se recarga manualmente; más adelante, otro insertador puede abastecerlo desde una cinta exclusiva de combustible. No consume combustible en reposo y se detiene de forma segura al agotarse, conservando cualquier objeto que lleve sujeto. Siguen pendientes la capacidad, los combustibles aceptados, el consumo por movimiento y la especificación física de la entrada.

### 6.1 Primer ciclo industrial — estado tras D-047

**Decisión confirmada:** la primera máquina de extracción automatizada será una perforadora minera de combustión alimentada inicialmente con madera. Se instala sobre la vertical de una zona geológica objetivo, aunque la mena esté enterrada bajo roca normal, y excava físicamente en vertical descendente por etapas; guarda piedra y menas en un buffer interno. Puede operar sin logística conectada y se detiene cuando se queda sin combustible, no encuentra un objetivo válido o llena su buffer. La dirección vertical está aprobada (D-044). También puede perforar roca normal y producir piedra antes de alcanzar mena (D-045); el diámetro/huella, profundidad máxima y organización del buffer mixto siguen pendientes.

**Precedentes estudiados:** la perforadora de combustión de Factorio trabaja sobre una pequeña huella mineral debajo de la máquina; Satisfactory sitúa sus mineros sobre nodos de recursos y conecta energía y cintas. Deepstar Foundry toma como referencia la claridad de colocación y el uso temprano de combustible, pero mantiene su regla propia: la máquina debe consumir reservas de bloques voxel y hacerlos desaparecer físicamente al agotarlos.
- Factorio, perforadora de combustión: https://wiki.factorio.com/Burner_mining_drill
- Satisfactory, mineros y colocación sobre nodos: https://satisfactory.wiki.gg/wiki/Miner_MK1
- Satisfactory, extracción y depósitos: https://satisfactory.wiki.gg/wiki/Resource_Node

**Secuencia de experiencia prevista:**

- **Comprender el mundo:** salir de la cápsula, explorar y localizar madera, piedra e indicios de yacimientos de hierro y cobre.
- **Trabajar manualmente:** talar y extraer con los dos módulos iniciales; recoger materiales directamente en el inventario cuando haya espacio.
- **Crear la primera transformación:** construir o disponer de una fundición que no dependa de metales que ella misma debe producir; alimentarla con madera y obtener lingotes.
- **Fabricar la primera máquina:** utilizar la fabricación básica del robot para preparar lo que requiera la perforadora, evitando componentes intermedios que no tengan una función demostrada.
- **Automatizar la extracción:** situar la perforadora sobre la vertical de una zona geológica objetivo, cargar madera y dejar que retire **Roca común**, que produce **Piedra**, y después **Mineral de hierro** o **Mineral de cobre** si alcanza esos bloques mineralizados, agotándolos por etapas.
- **Cerrar el circuito de salida:** retirar manualmente el mineral del buffer hasta que exista una solución logística posterior. El buffer lleno debe detener la máquina y mostrar el motivo.
- **Repetir y ampliar:** usar el tiempo liberado de la extracción manual para explorar otros yacimientos, preparar nuevas ubicaciones y ampliar la producción.

**Perforación de roca — D-045:** el depósito puede estar cubierto. La perforadora retira **Roca común** y genera **Piedra**; cuando alcanza bloques mineralizados, extrae el **Mineral de hierro**, el **Mineral de cobre** u otro recurso compatible que corresponda. El jugador no necesita ver un afloramiento en la superficie, pero debe contar con indicios o información para elegir el punto de perforación. La combinación de indicios físicos y sensor de prospección está aprobada en D-047; su dispositivo, receta, alcance e interfaz siguen pendientes de especificación.

**Papel del cobre:** se funde desde el primer ciclo, pero no se fuerza dentro de la perforadora mecánica. Su primer uso debe materializar D-040 mediante sensores del escáner o componentes electrónicos de módulos del robot. La función inicial del sensor queda definida a nivel de diseño por D-047; su receta, dispositivo físico e integración concreta en el escáner todavía se deben definir.

**Modelo geológico confirmado:** D-046 define tamaños por reserva total y riqueza esperada creciente con distancia, sin crecimiento estrictamente monotónico.

**Prospección aprobada — D-047:** los indicios geológicos visibles ayudan desde el inicio y un sensor con electrónica basada en cobre indica dirección/zona probable e intensidad aproximada de anomalías, sin mostrar coordenadas, profundidad ni reservas exactas. Las mejoras del escáner aportarán más precisión y representación en el mapa.

**Geometría confirmada:** perforación vertical descendente (D-044). No se han decidido todavía el diámetro del pozo, la profundidad máxima ni la organización del buffer mixto.

**Generación de yacimientos — D-046:** los depósitos pequeños, medianos y grandes se clasifican por su reserva total recuperable. El afloramiento visible es una pista independiente. La reserva total esperada y la probabilidad de depósitos grandes aumentan gradualmente con la distancia desde el punto de aparición, pero cada yacimiento conserva variación individual. Frecuencia, volumen del cuerpo y reserva por bloque se generan como parámetros separados y deterministas por semilla/coordenadas.

**Cierre del entregable:** el primer ciclo estará definido cuando la receta de la fundición no sea circular, se conozcan los materiales y pasos de fabricación de la perforadora, esté elegida su geometría de trabajo, y queden especificados entrada de combustible, extracción física, buffer, recogida manual y estados de bloqueo. Después podrá construirse un prototipo mínimo para comprobar el bucle en Android.

## 7. Reglas de diseño que deben proteger el ciclo

- No obligar al jugador a repetir tareas manuales que ya puede automatizar de forma razonable.
- Cada nueva máquina debe resolver un problema o abrir una posibilidad reconocible.
- La exploración debe ofrecer algo más que depósitos de mayor tamaño.
- La fábrica debe tener objetivos más interesantes que producir materiales sin propósito.
- El escáner debe evolucionar de forma útil y visible.
- La progresión debe ofrecer objetivos cercanos y objetivos de largo plazo.
- No introducir enemigos, hambre, combate, multijugador u otros sistemas sin una decisión de diseño específica.
- No definir cantidades, tiempos de fabricación ni balance antes de probar el ciclo.

## 8. Criterios para cerrar el primer ciclo industrial

El entregable activo se considerará cerrado cuando:
1. Los recursos naturales del inicio y sus funciones estén definidos sin añadir materiales superfluos.
2. Se conozcan los primeros productos procesados y por qué son necesarios.
3. La secuencia desde la extracción manual hasta la primera fundición y la fabricación manual sea viable y no tenga dependencias circulares.
4. La primera máquina industrial tenga una finalidad clara, coste justificable, entradas, combustible o energía, salida, buffer y comportamiento ante bloqueos definidos.
5. La máquina produzca una ventaja real frente al trabajo manual y permita repetir el ciclo a mayor escala.
6. El primer arco tenga objetivos inmediatos, una razón para explorar, una razón para ampliar la fábrica y un siguiente objetivo.
7. Las decisiones aprobadas se registren y los documentos reflejen el estado real, sin presentar propuestas como implementaciones.

## 9. Decisiones fundacionales registradas

**Elegida: opción C — progresión híbrida.**

El propietario confirmó que el progreso debe surgir de la combinación entre descubrimientos de exploración y capacidad industrial para convertirlos en nuevas tecnologías.

La decisión queda registrada como D-016 en `docs/DECISIONS.md` y se incorpora al GDD.

La escala del terreno también está aprobada: cada bloque de terreno mide 1 × 1 × 1 metro. Las máquinas y otros objetos pueden utilizar geometría submétrica. Esta decisión está registrada como D-017.


## 10. Historial de decisiones: distribución y extracción de minerales

La forma en que aparecen los minerales condiciona la exploración, la excavación, la ubicación de fábricas, la automatización minera y el mapa estratégico. Esta decisión conecta directamente el voxel de terreno de un metro con la progresión híbrida aprobada.

### Investigación y precedentes

- **Minecraft:** los minerales aparecen como bloques dentro del terreno y pueden formar agrupaciones o vetas. El jugador extrae los bloques directamente; la geología visible y la excavación son parte de la exploración. Fuentes: https://minecraft.wiki/w/Ore y https://minecraft.wiki/w/Ore_%28feature%29
- **Factorio:** los recursos aparecen en parches de celdas con cantidad y rendimiento. Las perforadoras pueden trabajar un área que toque esos recursos y automatizar la extracción; los parches se pueden agotar. Fuente: https://wiki.factorio.com/Drill
- **Satisfactory:** hay nodos de recursos definidos que se pueden localizar con el escáner. Algunos depósitos superficiales se extraen manualmente y los mineros se colocan sobre nodos para automatizar la producción. En el juego actual, los nodos principales son inagotables. Fuente: https://satisfactory.wiki.gg/wiki/Resource_Node

Los tres modelos resuelven problemas diferentes. No debemos copiarlos literalmente; sirven para entender las consecuencias de cada enfoque.

### Opción A — Minerales como bloques y vetas voxel

Los minerales aparecen como bloques individuales o agrupaciones de bloques dentro de la roca. El jugador excava y recoge el mineral directamente.

**Ventajas**
- La geología forma parte directa del mundo voxel.
- Excavar produce un cambio físico visible.
- Encontrar vetas recompensa observar el terreno y explorar cuevas.
- Es intuitivo para quien disfruta la minería de Minecraft.

**Desventajas**
- Para automatizar, las máquinas tendrían que detectar y extraer bloques dentro de un área o frente de excavación.
- Sin buenas máquinas, el jugador podría verse obligado a excavar manualmente demasiado tiempo.
- Gestionar cambios continuos del terreno por muchas máquinas puede ser más exigente técnica y visualmente.

### Opción B — Yacimientos o nodos definidos

Los minerales aparecen en ubicaciones concentradas y reconocibles. El jugador encuentra el yacimiento y coloca una extractora o perforadora que produce recursos con una tasa determinada.

**Ventajas**
- Es fácil entender dónde construir una mina.
- La producción resulta predecible y fácil de consultar desde el mapa.
- Las máquinas pueden extraer sin tener que modificar visualmente cada bloque.
- Es un modelo directo para escáneres, planificación y automatización.

**Desventajas**
- La minería puede sentirse separada del terreno voxel.
- El jugador podría limitarse a buscar puntos de colocación en lugar de descubrir la geología excavando.
- Modificar el terreno tendría menos relación con conseguir minerales.

### Opción C — Modelo combinado: vetas voxel y explotación industrial

Los minerales existen físicamente como bloques y vetas dentro del terreno. El jugador puede descubrirlos y extraerlos manualmente. Cuando encuentra una concentración adecuada, puede preparar una explotación industrial mediante perforadoras, extractoras o maquinaria que trabaje una zona o depósito y alimente la fábrica.

**Ventajas**
- Conserva la exploración y excavación voxel.
- Da a las fábricas una función minera clara y escalable.
- Encontrar un yacimiento puede convertirse en una oportunidad para construir una nueva instalación.
- El escáner puede localizar y analizar yacimientos conocidos y ayudar a planificar redes mineras.
- La progresión pasa de minería manual a operaciones industriales sin separar ambos sistemas.

**Desventajas**
- Hay que definir la relación entre los bloques visibles, la reserva de mineral y la tasa de extracción de las máquinas.
- Es más complejo que usar nodos sencillos.
- Debemos evitar que la automatización obligue al jugador a excavar manualmente grandes cantidades antes de poder instalar maquinaria.

### Recomendación del equipo

**Recomiendo C: modelo combinado.**

Es el enfoque que mejor encaja con la identidad de Deepstar Foundry: el terreno voxel hace que la búsqueda y extracción de mineral sea tangible, mientras que la fábrica permite explotar depósitos a mayor escala.

Una regla inicial que propongo: la minería manual sirve para obtener recursos, muestras y descubrir la composición del terreno; la minería industrial sirve para sostener una producción continua y ampliar la fábrica. No todos los yacimientos tienen que convertirse automáticamente en minas industriales: debe haber espacio para depósitos pequeños, recursos raros y hallazgos especiales.

Esta recomendación no decide todavía:
- Si las reservas de los yacimientos son finitas, regenerables o tienen excepciones.
- Si las máquinas perforan verticalmente, horizontalmente o en ambas direcciones.
- Si una máquina modifica físicamente todos los bloques que extrae o utiliza una representación visual simplificada.
- Cuánto rinde cada depósito ni si hay diferentes niveles de pureza.
- Si existen fluidos, contaminación, estabilidad del terreno o riesgos mineros.

### Criterio para elegir

- **A:** prioriza excavación voxel y minería manual.
- **B:** prioriza yacimientos claros y automatización directa.
- **C:** combina descubrimiento geológico y explotación industrial.

**Decisión tomada: C — modelo combinado.** El propietario aprobó esta opción; queda registrada como D-018 en `docs/DECISIONS.md` y reflejada en el GDD.

### Consecuencias para el ciclo principal

La minería debe cumplir dos funciones complementarias:

1. **Exploración y obtención manual:** el jugador descubre vetas, excava, obtiene recursos iniciales y recoge muestras para comprender qué ha encontrado.
2. **Explotación industrial:** el jugador convierte un hallazgo geológico adecuado en una fuente de producción mediante maquinaria, transporte y procesamiento.

La progresión resultante es: detectar indicios → investigar el terreno → descubrir un yacimiento → extraer una muestra o cantidad inicial → evaluar su utilidad → instalar una explotación → transportar y procesar el mineral → utilizar la producción para ampliar la industria y desbloquear nuevas capacidades.

No todos los descubrimientos tienen que justificar una mina. Un yacimiento pequeño o raro puede ser valioso por sus muestras o por una receta concreta; una concentración abundante puede justificar una instalación permanente.

### Siguiente decisión: cómo interactúa la minería industrial con el terreno voxel

La decisión combinada define que existen vetas físicas y maquinaria industrial. El propietario añadió una precisión importante: una veta se compone de bloques voxel; al extraer manualmente un bloque, este entrega una o varias unidades de mineral, mientras que el yacimiento completo puede contener una reserva agregada enorme para la producción industrial.

La unidad exacta de esa reserva todavía no está fijada. Factorio utiliza cantidades de recurso por terreno y tasas de producción de unidades por segundo, mientras Minecraft asigna diferentes cantidades de objetos a bloques minerales concretos. Para Deepstar Foundry podemos conservar ambos niveles: objetos/unidades en la extracción manual y reservas agregadas en las explotaciones industriales.

Referencias: https://minecraft.wiki/w/Ores ; https://minecraft.wiki/w/Iron_vein ; https://wiki.factorio.com/Mining

La decisión que queda ahora es qué ocurre visualmente y mecánicamente cuando una máquina trabaja una veta. Esto afecta al atractivo de la minería, a la lectura del mundo y al rendimiento en Android.

**Opción A — Excavación física bloque a bloque**

La máquina rompe y retira físicamente los voxels que contienen mineral. El terreno cambia de forma visible y la excavación genera un túnel o una cavidad real.

- Ventajas: máxima coherencia con el mundo voxel; la mina deja una huella permanente; el jugador entiende exactamente qué está extrayendo.
- Desventajas: puede exigir muchas modificaciones del terreno, cálculos de colisión, actualización de mallas y guardado; múltiples máquinas podrían ser costosas en dispositivos móviles.

**Opción B — Extracción abstracta desde el depósito**

La máquina se conecta a una veta o zona mineral y produce recursos sin retirar visiblemente los bloques del terreno. La reserva puede disminuir internamente.

- Ventajas: simulación más sencilla y predecible; menor coste de modificación del terreno; facilita escalar la cantidad de máquinas.
- Desventajas: la máquina puede parecer desconectada del mundo físico; el depósito no muestra claramente qué parte se ha extraído; puede debilitar la fantasía de minería voxel.

**Opción C — Excavación física por etapas, con simulación optimizada**

La máquina trabaja una zona definida y el terreno muestra el avance de la excavación mediante cambios voxel reales, pero agrupados y actualizados por lotes. No es necesario recalcular el terreno después de cada pequeño fragmento: se pueden agrupar operaciones, limitar la frecuencia de actualización y representar el frente de excavación de forma eficiente.

- Ventajas: mantiene una consecuencia física visible; permite que la mina transforme el mundo; ofrece margen para optimizar el coste en Android.
- Desventajas: es más compleja que la extracción abstracta; requiere prototipos de rendimiento; habrá que definir límites de tamaño y ritmo de excavación.

**Recomendación del equipo: C.** Es la opción que mejor conserva la identidad voxel sin exigir que cada fragmento extraído provoque una actualización costosa inmediata. La recomendación es conceptual, no una afirmación de rendimiento probado: habrá que validarla con un prototipo en dispositivos Android representativos.

La decisión también debe considerar que el jugador pueda intervenir manualmente en una mina industrial: ampliar un túnel, retirar un bloque que obstruye una máquina o abrir acceso a una veta. No se decide todavía el diseño concreto de las máquinas ni sus controles.

### Nota técnica de viabilidad

Voxel Tools documenta operaciones de edición de voxeles individuales y operaciones por lotes. Su documentación advierte que modificar muchos voxeles mediante llamadas individuales puede ser menos eficiente, porque cada cambio puede generar notificaciones y tareas de actualización de malla/colisión; para excavar áreas completas recomienda operaciones especializadas por lotes como cajas, esferas o copiar y pegar buffers. Esto respalda la posibilidad de probar una excavación física por etapas, pero no demuestra por sí mismo que una escala concreta funcione en todos los teléfonos Android.

Fuentes:
- https://voxel-tools.readthedocs.io/en/latest/performance/
- https://voxel-tools.readthedocs.io/en/latest/api/VoxelTool/
- https://voxel-tools.readthedocs.io/en/latest/api/VoxelTerrain/

**Decisión tomada: C — excavación física por etapas.** El propietario la aprobó y queda registrada como D-020 en `docs/DECISIONS.md`. La máquina modifica el terreno en operaciones agrupadas; el rendimiento real deberá comprobarse con prototipos Android.

## 11. Siguiente decisión: reserva por bloque y extracción manual

La minería combinada ya está aprobada: los minerales forman vetas de bloques voxel y pueden explotarse industrialmente. También está aprobada la excavación física industrial por etapas (D-020). Falta concretar qué ocurre con la cantidad de mineral que contiene cada bloque y cómo se extrae manualmente.

La duda planteada por el propietario es válida: si cada bloque almacena, por ejemplo, 100 unidades de hierro y cada golpe manual extrae solo 1, el bloque seguiría en el mundo hasta agotar sus 100 unidades. Una perforadora podría extraer más rápido. Es un modelo viable, pero 100 golpes por bloque podrían convertir la minería manual en una tarea repetitiva.

### Investigación y precedentes

- **Minecraft:** normalmente el bloque mineral se rompe y produce un lote de objetos. Por ejemplo, el hierro entrega una unidad de hierro en bruto y el cobre entrega entre 2 y 5 unidades antes de aplicar Fortuna. La extracción manual no deja el bloque mineral intacto con una reserva visible que disminuye por cada golpe. Fuentes: https://minecraft.wiki/w/Iron_Ore ; https://minecraft.wiki/w/Raw_Copper
- **Factorio:** la extracción manual y las perforadoras tienen velocidades de producción diferentes. La producción se expresa como recursos por segundo en función de la velocidad de minería y del tiempo de extracción del recurso. Las perforadoras pueden operar sobre una zona y sumar la producción de varios tiles. Fuentes: https://wiki.factorio.com/Mining ; https://wiki.factorio.com/Drill
- **Voxel Tools:** las ediciones individuales de voxeles son adecuadas para pequeños cambios, pero las ediciones grandes se benefician de operaciones por lotes para reducir el coste repetido de acceso y actualización del terreno. Fuente: https://voxel-tools.readthedocs.io/en/latest/performance/

### Opción A — El bloque entrega un lote y desaparece

El jugador mantiene la acción de minar hasta romper el bloque. Al romperse, el bloque desaparece y entrega una o varias unidades de mineral. La reserva de una veta grande es la suma de los bloques minerales que la componen.

**Ventajas**
- Muy fácil de entender: romper bloque, recoger recursos.
- Se parece a la experiencia familiar de Minecraft.
- Evita almacenar y actualizar una reserva interna para cada bloque.
- La perforadora puede excavar varios bloques en secuencia y ser más productiva por segundo.

**Desventajas**
- El agotamiento no se representa gradualmente dentro de un mismo bloque.
- El modelo de una reserva interna por bloque no existe; cada bloque es una unidad de extracción.
- Si se quiere mostrar una veta con concentración variable, habrá que expresarlo mediante tipos de bloque o datos adicionales.

### Opción B — Cada bloque almacena una reserva y el jugador extrae 1 unidad por golpe

Cada bloque contiene una cantidad interna (por ejemplo, 100 unidades). Cada golpe extrae una unidad y el bloque permanece hasta que llega a cero. Una perforadora puede extraer más unidades por segundo y agotar bloques mucho más rápido.

**Ventajas**
- Representa literalmente la idea de que cada bloque contiene una reserva.
- Permite mostrar desgaste o cambios graduales en el mineral.
- Es fácil explicar que una máquina es más productiva que el jugador.

**Desventajas**
- Si el bloque contiene 100 unidades y cada golpe solo extrae una, se necesitan 100 golpes para agotarlo.
- Puede resultar tedioso, especialmente en pantalla táctil.
- Hay que guardar y actualizar la reserva individual de cada bloque minado.
- Necesita una representación visual que comunique claramente cuánto mineral queda.

### Opción C — Reserva interna por bloque, extracción por lotes y por velocidad

Cada bloque tiene una reserva interna (el ejemplo de 100 unidades es ilustrativo, no un valor aprobado). El jugador extrae una cantidad por ciclo de minería, que depende de la herramienta, su mejora y el tipo de mineral. La acción puede mantenerse para extraer continuamente, sin exigir un toque independiente por unidad.

La perforadora extrae a una tasa claramente superior por segundo y puede trabajar varios bloques en una zona. Cuando un bloque se agota, su voxel se convierte en roca normal o se retira como parte del proceso de excavación física por etapas.

**Ventajas**
- Conserva la idea de una reserva real dentro de cada bloque.
- El jugador puede minar manualmente sin tener que pulsar cien veces.
- Las herramientas mejoradas pueden extraer lotes mayores.
- La perforadora tiene una ventaja industrial clara: velocidad continua y trabajo sobre varios bloques.
- Permite representar el agotamiento de forma gradual y mantener el efecto físico de la excavación.

**Desventajas**
- Es más compleja que el modelo clásico de Minecraft.
- Hay que diseñar visualmente los estados de desgaste y agotamiento.
- Requiere controlar bien la cantidad de datos por bloque y la frecuencia de actualización.

### Recomendación del equipo

**Recomiendo C: reserva interna por bloque, extracción por lotes y por velocidad.**

Es la opción que mejor recoge tu idea de que un bloque contiene una cantidad de mineral, pero evita que la experiencia manual se convierta en cien golpes por bloque.

Ejemplo puramente ilustrativo:
- Bloque de hierro: reserva inicial de 100 unidades.
- Pico básico: extrae un lote pequeño por ciclo de minería.
- Pico mejorado: extrae un lote mayor por ciclo.
- Perforadora: extrae continuamente, a una tasa mayor y sobre varios bloques.
- Bloque agotado: cambia a roca normal o se retira cuando el avance de excavación lo alcanza.

Los números, las velocidades, la herramienta y la apariencia no están definidos. Primero elegimos el modelo; después diseñaremos cantidades y balance cuando tengamos un prototipo que permita probar la sensación de minería.

### Decisión registrada — D-021

El propietario eligió **C: reserva interna por bloque con extracción manual por ciclos/lotes y extracción industrial continua a mayor tasa**.

También confirmó la regla de agotamiento permanente:
- Cada bloque mineral mantiene su reserva propia.
- El jugador extrae una cantidad por ciclo de minería; no está limitado a una unidad por golpe.
- Las máquinas extraen continuamente a una tasa superior.
- Al llegar a cero, el bloque desaparece y deja un espacio excavado (aire).
- El bloque agotado no reaparece ni regenera recursos en esa posición.
- La modificación queda guardada y se conserva aunque se descargue y vuelva a cargar la región del mundo.

El valor de 100 unidades por bloque sigue siendo un ejemplo conceptual. Las reservas, lotes manuales y tasas industriales deberán balancearse más adelante.

## 12. Siguiente decisión del gameplay loop: salida y transporte del mineral

Una vez extraído el mineral, debe llegar desde el jugador o la máquina minera hasta el procesamiento. Esta conexión es esencial: sin ella, el ciclo de minería no llega a convertirse en una cadena industrial.

### Investigación y precedentes

- **Factorio:** las perforadoras colocan sus recursos en la casilla de salida, que puede estar cubierta por una cinta transportadora, una máquina o un cofre. La perforadora también tiene un área de minería que puede cubrir varios tiles. Fuente: https://wiki.factorio.com/Electric_mining_drill
- **Satisfactory:** los mineros extraen del nodo y entregan el resultado a una cinta transportadora conectada. La tasa depende del tipo de minero y de la pureza del nodo. Fuente: https://satisfactory.wiki.gg/wiki/Miner
- **Lección para Deepstar Foundry:** la salida de una máquina debe ser visible y comprensible, pero no conviene obligar al jugador a conectar logística avanzada antes de que haya aprendido a extraer y procesar.

### Opción A — Almacenamiento interno y descarga manual

La máquina acumula el mineral en un depósito propio. El jugador debe acercarse y retirar los recursos para transportarlos o almacenarlos.

**Ventajas**
- Es muy sencillo de entender y construir.
- Funciona para la primera máquina de extracción.
- Puede reforzar una etapa inicial de progresión manual.

**Desventajas**
- La producción se detiene cuando el depósito interno se llena.
- Obliga al jugador a realizar viajes y descargas.
- No permite una cadena industrial plenamente automática sin añadir otro sistema.

### Opción B — Salida directa a cintas transportadoras

La máquina expulsa los recursos directamente a una cinta conectada. Si no hay una cinta o el transporte está bloqueado, la máquina se detiene o acumula una cantidad mínima.

**Ventajas**
- La automatización es clara y visible.
- Facilita conectar minas con fundiciones y almacenes.
- Hace que la logística sea una parte importante de la fábrica.

**Desventajas**
- Puede exigir infraestructura de transporte desde el primer momento.
- Un bloqueo de la cinta puede detener la producción inmediatamente.
- Ofrece menos flexibilidad cuando el jugador aún está construyendo una instalación pequeña.

### Opción C — Depósito interno más salida logística

La máquina dispone de un pequeño buffer interno. Puede trabajar aunque todavía no tenga una cinta conectada, siempre que tenga espacio en su buffer. Cuando se conecta una cinta, tubería o sistema logístico compatible, transfiere automáticamente el contenido.

Si el buffer se llena porque la salida está bloqueada o no existe transporte, la máquina se detiene de forma visible e informa del motivo.

**Ventajas**
- Permite empezar con instalaciones sencillas y evolucionar hacia automatización completa.
- Evita perder producción por no haber conectado la logística en el mismo momento de construir la máquina.
- Hace legibles los bloqueos y permite al jugador resolverlos.
- Facilita integrar la minería, el procesamiento y el almacenamiento en una misma red.

**Desventajas**
- Requiere una interfaz para mostrar el contenido y el estado del buffer.
- Hay que definir capacidad, velocidad de transferencia y compatibilidad de conexiones.
- Puede añadir reglas si cada máquina tiene demasiados tipos de salida diferentes.

### Recomendación del equipo

**Recomiendo C: depósito interno más salida logística.**

Permite que el juego empiece con máquinas simples y que el jugador automatice progresivamente el transporte sin cambiar las reglas fundamentales de producción. También evita que una máquina pierda recursos cuando el jugador todavía está construyendo la fábrica.

D-051 resuelve que las máquinas tendrán puertos directos y también podrán recibir/entregar objetos mediante insertadores, ambos sobre los mismos buffers lógicos. Otros medios de transporte (tuberías, vehículos, drones y rutas especiales) forman parte del diseño integral pendiente.

### Decisión registrada — D-022

El propietario eligió **C: depósito interno más salida logística**. La máquina puede producir sin conexión hasta que se llene su buffer. Al conectarse una salida compatible, transfiere recursos automáticamente. Si el buffer se llena, se detiene e informa del motivo.

## 13. Recogida manual e inventario — D-023

Al picar manualmente, los recursos se añaden directamente al inventario cuando hay espacio. Si no hay espacio, el material queda suelto en el mundo. Cuando el robot vuelve a tener espacio y se acerca, el objeto se recoge automáticamente.

La regla concreta para un lote que excede parcialmente la capacidad disponible (llenar el espacio restante y dejar el sobrante, o dejar el lote completo en el suelo) sigue pendiente de concretar en el diseño del inventario.

## 14. Personaje, introducción y lore — D-024 y D-025

El personaje jugable es un robot humanoide de 1,85 metros. La partida comienza con una cinemática corta: una cápsula aterriza, se abre y el robot sale; a continuación el jugador toma el control.

El trasfondo es el siguiente: Madre es una inteligencia artificial que controla un planeta en una galaxia muy lejana. Envió a sus Hijos —robots humanoides— a numerosas galaxias para reunir recursos y enviarlos a la galaxia donde ella vive. En la galaxia de la partida, el protagonista es el único Hijo.

Deepstar Foundry no es un juego centrado en la historia. Esta premisa explica el propósito inicial y da contexto a las dos rutas finales, pero el núcleo de la experiencia sigue siendo explorar, extraer, construir y automatizar.

## 15. Dos objetivos finales — D-026

- **Ruta A:** cumplir el encargo de Madre y enviarle recursos. El cohete/cargamento forma parte de esta ruta, pero la tecnología exacta para hacer llegar recursos a otra galaxia aún no está definida.
- **Ruta B:** rechazar el encargo, no enviar recursos a Madre, llegar al núcleo del planeta y construir una máquina capaz de extraer su energía.

Las rutas son independientes. Completar una no bloquea la otra ni termina la partida de forma obligatoria. En una expansión futura, la tecnología de cohetes podrá reutilizarse o evolucionar para viajar a otros planetas del mismo sistema solar.

## 16. Procesamiento de minerales — decisión registrada D-027

El propietario eligió la **opción C: procesamiento progresivo**.

- Al inicio, los minerales metálicos pueden transformarse mediante procesos sencillos, como una fundición básica.
- A medida que se descubren nuevos materiales y tecnologías, se incorporan procesos especializados, máquinas adicionales y cadenas de refinamiento cuando aporten valor.
- No se añadirá complejidad por el simple hecho de aumentar la cantidad de pasos. Cada etapa debe tener una función jugable.

La decisión fija la curva de complejidad; las máquinas, minerales, recetas, combustibles, energías, tiempos y cantidades siguen pendientes.

### Siguiente decisión: sistema modular del robot — D-028

El propietario ha definido que el robot está formado por módulos corporales y no utiliza picos ni hachas convencionales. La mano tiene forma humanoide por defecto y, si se instala el Módulo de minería, se transforma automáticamente al iniciar la minería de hierro.

### Investigación y precedentes

- **Reboop:** su página de Steam presenta robots a los que se les pueden intercambiar brazos especializados para tareas como cortar, perforar o agarrar. Es un precedente de que el jugador entienda las extremidades como equipamiento y especialización. Fuente: https://store.steampowered.com/app/3211730/Reboop/
- **Diferencia para Deepstar Foundry:** en nuestro diseño, el módulo instalado no obliga a llevar una herramienta en la mano ni a seleccionarla manualmente. La extremidad humanoide despliega el módulo automáticamente cuando detecta una acción compatible.
- **Viabilidad técnica:** Godot ofrece Skeleton3D para jerarquías y animaciones esqueléticas, y BoneAttachment3D para adjuntar objetos a un hueso y seguir su transformación. Si elegimos Godot, estos mecanismos pueden servir de base para animar el taladro que sale de la mano. Fuentes: https://docs.godotengine.org/en/4.7/classes/class_skeleton3d.html ; https://docs.godotengine.org/en/stable/classes/class_boneattachment3d.html

### Propuesta de funcionamiento

1. El jugador instala un módulo en una parte compatible del robot.
2. El robot conserva la mano humanoide en su estado normal para interacciones comunes.
3. Al iniciar una tarea compatible —por ahora, minar hierro con el Módulo de minería instalado— la mano cambia automáticamente a la forma funcional del módulo.
4. La animación muestra el despliegue y funcionamiento de la herramienta integrada.
5. Al terminar la tarea, la mano vuelve automáticamente a su forma humanoide.

La instalación, retirada, almacenamiento, compatibilidad entre módulos, mejoras y posibles limitaciones todavía deben definirse.

### Recomendación del equipo

Recomiendo tratar los módulos como **equipamiento corporal instalado**, no como herramientas intercambiables que el robot sostiene. El cambio de forma debe ser automático cuando la acción y el módulo sean compatibles. Esto mantiene la identidad del protagonista y evita añadir al control táctil un botón para cambiar entre pico, hacha y taladro.

Esta recomendación coincide con la regla aprobada: la extremidad despliega el taladro compacto mediante el Módulo de minería cuando comienza una tarea compatible. Los detalles de gestión de módulos siguen abiertos.

### Gestión de módulos — decisión registrada D-029

El propietario eligió la **opción B: gestión desde un menú en cualquier lugar**.

- El jugador puede abrir el menú de módulos donde se encuentre.
- Puede instalar, retirar o cambiar módulos que tenga en el inventario, sin desplazarse hasta una estación física.
- Los módulos ya instalados siguen desplegándose automáticamente cuando el robot inicia una tarea compatible; no hace falta seleccionar la herramienta para cada acción.
- La compatibilidad entre módulos, las ranuras corporales, la obtención/fabricación y las mejoras siguen pendientes.

Esta decisión reduce las interrupciones del ciclo de exploración y construcción y evita exigir una estación especializada solo para reorganizar el equipamiento. El menú no crea módulos: el jugador debe haber conseguido previamente el módulo que quiere instalar.

### Decisión registrada — D-030: módulo inicial de minería

El propietario eligió **A: módulo básico de taladro preinstalado**.

Al terminar la cinemática de aterrizaje, el robot sale de la cápsula con un módulo básico de taladro instalado en una mano. Cuando el jugador toma el control, puede empezar a minar hierro inmediatamente. No hay que fabricar, encontrar ni instalar una herramienta minera antes de la primera extracción.

Esta decisión permite presentar la minería y el sistema modular desde el comienzo, sin bloquear el primer tramo del gameplay loop.

## 17. Energía de la primera fundición — decisión registrada D-031

El propietario eligió **C: combustible al principio y electricidad más adelante**.

- La primera fundición funciona con combustible.
- El jugador puede alcanzar la primera producción de lingotes sin construir antes una red eléctrica.
- La electricidad, los generadores y las redes eléctricas aparecen más adelante como una mejora tecnológica de la industria.

La elección define el orden de progresión, pero no decide todavía los tipos de combustible, su obtención, almacenamiento, eficiencia ni el diseño de la red eléctrica.

### Investigación y precedentes

- **Factorio:** su guía inicial presenta una perforadora de minería y un horno de piedra que funcionan con combustible. La guía explica que ambos pueden alimentarse con madera o carbón. Es un comienzo comprensible porque la primera cadena industrial no exige construir una red eléctrica. Fuente: https://wiki.factorio.com/Quick_Start_Guide
- **Satisfactory:** el fundidor básico consume electricidad y se integra en una red energética. La energía se produce mediante generadores, como el quemador de biomasa, y se distribuye por conexiones eléctricas. Este modelo introduce pronto el diseño de una red energética. Fuentes: https://satisfactory.wiki.gg/wiki/Smelter ; https://satisfactory.wiki.gg/wiki/Power

### Referencias y lecciones

- **Factorio:** su guía inicial comienza con un horno de piedra y una perforadora de minería de combustible. Ambos pueden alimentarse con madera o carbón, y el jugador puede talar árboles o extraer carbón para abastecerlos. Es una referencia especialmente pertinente ahora que Deepstar Foundry comienza con un módulo de tala y otro de minería. Fuente: https://wiki.factorio.com/Quick_Start_Guide
- **Satisfactory:** introduce una fundición eléctrica conectada a una red que puede alimentarse inicialmente mediante generadores de biomasa. Muestra una ruta alternativa en la que la energía eléctrica llega pronto y exige construir conexiones. Fuente: https://satisfactory.wiki.gg/wiki/Tutorial:How_to_play

### Recomendación de diseño

El orden aprobado permite que el jugador use materiales obtenidos con sus dos módulos iniciales para iniciar una industria sencilla. No debemos fijar aún que toda máquina funcione con combustible: la fuente energética será una propiedad de cada máquina y se decidirá cuando diseñemos su función.

## 18. Combustible inicial — decisión registrada D-033

El propietario eligió **C: madera al principio; otros combustibles se descubren después**.

- La madera es el combustible disponible al comenzar la primera etapa industrial.
- El módulo de tala inicial permite obtenerla desde el principio.
- Otros combustibles, como el carbón, se descubren posteriormente mediante exploración y minería.
- La llegada de nuevos combustibles debe ampliar las opciones y la escala industrial.

Esta decisión conecta los dos módulos iniciales del robot con la primera fundición: el Módulo de minería permite extraer minerales y el módulo de tala permite obtener el combustible inicial.

### Referencias y lecciones

- **Factorio:** permite utilizar madera directamente como combustible en hornos y máquinas iniciales. La extracción de madera puede alimentar la primera producción sin una etapa intermedia obligatoria. Fuente: https://wiki.factorio.com/Fuel
- **Satisfactory:** permite utilizar madera como combustible y también transformarla en biomasa, que ofrece una forma refinada y más eficiente de aprovechar recursos orgánicos. Fuentes: https://satisfactory.wiki.gg/wiki/Wood ; https://satisfactory.wiki.gg/wiki/Biomass
- **Lección para Deepstar Foundry:** el combustible puede tener tanto una función inmediata como una progresión industrial posterior. No debemos obligar a procesar la madera antes de que el jugador pueda producir sus primeros lingotes, salvo que esa transformación aporte una mecánica esencial.

## 19. Uso de la madera y combustibles procesados — decisión registrada D-034

El propietario eligió **C: madera directa al principio y combustibles procesados más adelante**.

- La madera cruda puede introducirse directamente en la primera fundición.
- No hay que construir una máquina de procesamiento de combustible antes de producir los primeros lingotes.
- Más adelante se desbloquean máquinas o recetas que convierten madera en combustibles preparados, como carbón vegetal, biomasa u otros materiales originales.
- El combustible preparado debe ofrecer una ventaja práctica y medible para justificar la nueva cadena: por ejemplo, mejor rendimiento energético, mayor densidad de almacenamiento o suministro automatizado. El beneficio definitivo todavía debe diseñarse.

### Referencias y lecciones

- **Factorio:** permite utilizar madera directamente como combustible en hornos y máquinas iniciales. Esto permite que la extracción de madera alimente la primera producción sin una etapa intermedia obligatoria. Fuente: https://wiki.factorio.com/Fuel
- **Satisfactory:** permite usar madera y hojas para obtener biomasa y, posteriormente, biomasa sólida. Esto muestra cómo un recurso orgánico inicial puede adquirir un procesamiento industrial posterior. Fuentes: https://satisfactory.wiki.gg/wiki/Wood ; https://satisfactory.wiki.gg/wiki/Biomass
- **Lección para Deepstar Foundry:** la primera fundición debe ser accesible desde el inicio. El procesamiento de combustibles será una mejora opcional o progresiva que aporte valor cuando crezca la escala de producción.

## 20. Fabricación básica del robot y fabricación industrial — decisión registrada D-035

El propietario eligió **C: fabricación básica desde el robot y fabricación avanzada/automatizada en máquinas**.

- El robot puede fabricar componentes básicos desde su propio menú, siempre que tenga los materiales necesarios en el inventario.
- No necesita una estación física obligatoria para fabricar las primeras piezas.
- Las máquinas industriales se encargan de la producción continua, los grandes volúmenes y las recetas o procesos especializados.
- La fabricación manual no debe ser tan rápida ni tan ilimitada que vuelva innecesaria la automatización.
- La interfaz deberá diseñarse para controles táctiles de Android.

### Referencias y lecciones

- **Factorio:** permite fabricar manualmente muchos objetos básicos y posteriormente automatizar recetas mediante máquinas de ensamblaje. Fuente: https://wiki.factorio.com/Crafting
- **Satisfactory:** combina una mesa de fabricación manual para los primeros pasos con máquinas Constructor y Assembler para automatizar producción. Fuentes: https://satisfactory.wiki.gg/wiki/Craft_Bench ; https://satisfactory.wiki.gg/wiki/Constructor
- **Lección para Deepstar Foundry:** el jugador debe poder iniciar la fabricación de componentes esenciales sin construir primero una infraestructura que depende de esos mismos componentes. La fabricación manual resuelve el arranque; la automatización resuelve la escala.

### Límites que quedan por diseñar

La decisión no determina todavía:
- El catálogo exacto de recetas manuales.
- Si fabricar consume tiempo de juego, requiere mantener pulsado o se ejecuta al confirmar.
- La cantidad máxima por lote.
- Qué recetas quedan reservadas exclusivamente a máquinas.
- El primer componente fabricable y su función dentro de la progresión.

## 21. Catálogo y generación de recursos del planeta — decisiones D-036 a D-039

El propietario ha elegido **B: catálogo equilibrado con descubrimiento progresivo**. También ha aclarado que la progresión no crea recursos nuevos: los depósitos ya forman parte de la distribución del planeta.

### 21.1 Los dos metales principales — D-036

- **Hierro:** base mecánica y estructural: estructuras, soportes, maquinaria y mecanismos.
- **Cobre:** base conductora y electrónica: sensores, bobinas, cableado, escáner, módulos y futuros sistemas eléctricos.

El cobre debe tener usos antes de la red eléctrica. Sus primeras recetas se diseñarán tras definir los sistemas que necesita el juego.

### 21.2 Catálogo equilibrado aprobado — D-037

| Etapa de descubrimiento/uso | Recursos | Función propuesta |
|---|---|---|
| Base inicial | Hierro, cobre, madera, piedra | Construcción, mecánica, electrónica básica y combustible inicial. |
| Primera expansión industrial | Carbón, caliza, agua | Combustible/carbono, cemento/concreto y procesos con fluidos. |
| Intermedia | Cuarzo/sílice, azufre | Vidrio, óptica, sensores y química. |
| Avanzada | Hidrocarburos/petróleo, bauxita/aluminio, níquel y otros especiales | Polímeros, lubricantes, combustibles procesados, estructuras ligeras y aleaciones especiales. |

La clasificación indica cuándo el jugador probablemente descubrirá o empezará a aprovechar cada recurso en el ciclo industrial. No representa el momento en el que el recurso aparece en el mundo. Tampoco obliga a que todos los candidatos formen parte de 1.0.0: cada uno debe justificar su función.

### 21.3 Recursos presentes desde la generación — D-038

**Todos los recursos del catálogo que se incluyan en el planeta forman parte de su distribución geológica desde la generación del mundo. No aparecen cuando el jugador desbloquea una tecnología.**

- Las ubicaciones de los yacimientos y sus morfologías se determinan por las reglas geológicas del planeta y los parámetros/semilla de la partida.
- Los depósitos pueden estar expuestos, enterrados bajo roca, en cuevas, en regiones lejanas o en capas profundas.
- El jugador no tiene que ver todos los recursos al salir de la cápsula. Un depósito enterrado o remoto existe aunque todavía no sea visible ni conocido.
- La exploración, la excavación y el escáner permiten revelar, localizar o conocer mejor depósitos que ya existen.
- La progresión tecnológica puede mejorar el escáner, ampliar el alcance de la información, facilitar el acceso a regiones/capas o permitir procesar nuevos materiales; nunca crea yacimientos de la nada.
- Si las regiones se calculan bajo demanda para ahorrar memoria, su contenido se determina de forma consistente a partir de las reglas y semilla del mundo. La generación técnica diferida de un chunk no equivale a hacer aparecer un depósito por progreso.
- Los bloques agotados por el jugador permanecen agotados (D-021).

### 21.4 Capacidad del módulo básico de picar — D-039

El módulo básico de picar puede extraer desde el principio, sin mejora adicional:
- Mineral de hierro (bloques mineralizados).
- Mineral de cobre (bloques mineralizados).
- Carbón.
- Roca común (que produce el objeto Piedra al agotarse).

No requiere una mejora para esos cuatro materiales. El módulo de tala inicial se encarga de cortar árboles. La progresión de módulos podrá añadir nuevas funciones, materiales o mayor eficiencia, pero no bloqueará estos cuatro recursos básicos tras un nivel tecnológico.

Que el robot pueda picar carbón desde el inicio no significa que el carbón esté necesariamente cerca de la cápsula: el yacimiento existe en el planeta, pero el jugador tendrá que localizarlo mediante exploración y excavación.

### 21.5 Lecciones de los referentes

- **Satisfactory:** los nodos de recursos ocupan ubicaciones del mundo; algunas capacidades del Resource Scanner se desbloquean más tarde. Esto demuestra la diferencia entre que un nodo exista y que el jugador pueda localizarlo fácilmente. Fuentes: https://satisfactory.wiki.gg/wiki/Resource_Node ; https://satisfactory.wiki.gg/wiki/Resource_Scanner
- **Minecraft:** las vetas de mineral se colocan como agrupaciones de bloques durante la generación del terreno. Fuente: https://minecraft.wiki/w/Ore_(feature)
- **Factorio:** los parámetros y la semilla de generación afectan la distribución de parches de recursos. Fuente: https://wiki.factorio.com/Map_generator

### 21.6 Consecuencias para el diseño de Deepstar Foundry

La progresión pasa a funcionar así:

1. El planeta contiene los recursos desde su generación.
2. El jugador comienza en una región donde puede encontrar Mineral de hierro, Mineral de cobre, Madera y Roca común (que produce Piedra) sin bloquear el ciclo inicial.
3. El carbón, caliza, agua y otros depósitos también existen, pero sus ubicaciones pueden estar más alejadas, enterradas o en distintas capas geológicas.
4. El jugador los descubre mediante exploración, exposición física y capacidades de información del escáner.
5. Las nuevas tecnologías permiten extraer, procesar o transportar esos recursos de formas más eficientes.
6. Los recursos descubiertos se integran en cadenas industriales para construir nuevas capacidades.

Por tanto, la progresión no consiste en “desbloquear que exista carbón”; consiste en descubrir dónde está, alcanzar el yacimiento, extraer el recurso y aprender a aprovecharlo.

### Decisiones que siguen pendientes

- Distribución concreta de los depósitos por bioma, región y profundidad.
- Composición y tamaño de los yacimientos iniciales y remotos.
- Recetas concretas de componentes de cobre para el sensor y los módulos del robot.
- Alcance, resolución, interfaz y precisión cuantitativa del sensor inicial y de las mejoras del escáner.
- Cuáles de los recursos candidatos avanzados entrarán realmente en 1.0.0.
- Qué formas visuales concretas tendrán los indicios geológicos y cómo variarán por región/mineral, manteniendo su función de pista y no de localizador exacto.

### 21.7 Primer uso del cobre antes de la electricidad — decisión D-040

El propietario eligió **C: utilizar el cobre tanto en el escáner/sensores como en los módulos del robot**.

- El cobre interviene tempranamente en los componentes electrónicos del sensor de prospección del escáner (D-047).
- También interviene en componentes electrónicos internos que permiten fabricar o mejorar módulos corporales.
- Cuando se desbloquee la industria eléctrica, la misma rama de materiales y tecnologías podrá ampliarse a cables, circuitos, motores y redes eléctricas.

Esto da al cobre una función propia antes de que existan generadores o redes eléctricas. La función inicial del sensor está aprobada en D-047; no se aprueban todavía placas, cable, bobinas, circuitos ni recetas concretas. Cada componente deberá corresponder a una función definida del sensor o de los módulos.

## 22. Mundo finito, dimensiones y coordenadas — decisión D-041

El propietario ha definido que el mundo no es infinito. Es un mundo de tamaño enorme, con una **frontera horizontal circular de radio aproximado de 30 millones de bloques**, centrada en el origen X=0, Z=0 (D-042).

### 22.1 Sistema de coordenadas

El centro del mundo es (0, 0, 0). Cada bloque de terreno representa un metro cúbico.

| Eje | Significado | Positivo | Negativo |
|---|---|---|---|
| X | Horizontal este/oeste | Este | Oeste |
| Y | Altura | Arriba | Abajo |
| Z | Horizontal sur/norte | Sur | Norte |

El nivel del mar está en **Y=63**.

Ejemplo: X=100, Y=70, Z=-200 significa 100 bloques al este del origen, altura 70 y 200 bloques al norte del origen.

### 22.2 Zona inicial

El jugador comienza dentro de un radio de **1.000 bloques alrededor de (0, 0, 0)**. Para diseñar el punto de aparición se interpreta provisionalmente que el radio se calcula en el plano horizontal X/Z y que Y corresponde a la elevación válida de la superficie donde se coloca el robot.

La región de inicio debe ofrecer una oportunidad razonable de localizar Mineral de hierro, Mineral de cobre, Madera y Roca común (que produce Piedra) sin revelar desde la superficie todos los recursos enterrados o remotos.

### 22.3 Implicaciones para el tamaño del mundo

Con bloques de un metro, el mundo tiene un radio horizontal aproximado de 30.000 km. La frontera es circular y se calcula en el plano X/Z: cualquier punto cuya distancia horizontal desde (0,0) supere el radio queda fuera del mundo. Por ejemplo, los límites diagonales no forman esquinas cuadradas; se alcanza el borde cuando la distancia radial total llega a 30.000.000 de bloques.

La altura Y no interviene en este cálculo. Los límites verticales mínimo y máximo de Y quedan pendientes; por ahora solo está fijado el nivel del mar Y=63.

### 22.4 Diseño técnico recomendado para Android

No cargaremos ni renderizaremos el mundo completo. La arquitectura debe separar coordenadas globales y posiciones locales:

- Coordenadas globales de bloques/regiones guardadas como enteros (preferiblemente 64 bits para la capa lógica y persistencia).
- Terreno dividido en chunks/regiones identificados por coordenadas globales.
- Generación determinista por semilla y coordenadas de región; cargar un chunk bajo demanda calcula un contenido que ya estaba determinado por el mundo, no crea yacimientos por progreso.
- Solo los chunks cercanos al jugador se mantienen cargados y con detalle completo.
- Objetos activos, física y renderizado trabajan en coordenadas locales próximas al origen de escena.
- El origen local se desplaza periódicamente (origin shifting) al viajar grandes distancias; las coordenadas globales del jugador, depósitos y construcciones no cambian.
- Las modificaciones del terreno y estructuras se guardan por coordenadas globales para conservarlas al descargar y volver a cargar chunks.

La documentación de Godot indica que los vectores de precisión simple pierden la capacidad de representar cada entero por encima de ±16.777.216, y recomienda no usar coordenadas dobles en móviles sin evaluar su coste: pueden aumentar memoria y reducir rendimiento, especialmente en CPU de 32 bits. También recomienda considerar origin shifting y cargar mundos grandes por tiles/regiones. Por ello la recomendación para Deepstar Foundry es **coordenadas globales enteras + chunks + posiciones locales con desplazamiento del origen**, no depender de coordenadas flotantes globales de precisión simple.

Esto es una recomendación técnica independiente del motor; no supone que Godot haya sido elegido. Habrá que validar la arquitectura con un prototipo de terreno, movimiento, física, cámara, minería, guardado y streaming en Android, incluyendo posiciones alejadas del centro.

Referencias:
- Godot — Large world coordinates: https://docs.godotengine.org/en/stable/tutorials/physics/large_world_coordinates.html
- Godot — Optimizing 3D performance: https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html
- Voxel Tools — Streams y persistencia: https://voxel-tools.readthedocs.io/en/latest/streams/
- Minecraft — World boundary (referente de un mundo finito de aproximadamente 30 millones de bloques por eje): https://minecraft.wiki/w/World_boundary

### 22.5 Aspectos que siguen pendientes

- Límites verticales mínimo y máximo de Y.
- Confirmar si el radio de inicio de 1.000 bloques se mide en el plano X/Z o en distancia tridimensional.
- Tamaño de chunk, radio de carga, niveles de detalle y frecuencia de desplazamiento del origen.
- Prototipo y pruebas de rendimiento en dispositivos Android reales.


## 23. Decisiones para una etapa posterior

La visión global también contempla el catálogo de combustibles procesados, la fabricación avanzada, la red eléctrica completa, los módulos corporales y las recetas específicas. Sus funciones y dependencias principales se mantendrán coherentes, pero los detalles de cada sistema se especificarán y probarán cuando se acerque su implementación. No son requisitos para detener el prototipo actual.
